//! A solid archive's one decoding pass (docs/M18.md §3.5, S4). Tar under a codec, solid 7z and
//! RAR can't reach a file without decoding everything before it, so the first read starts one
//! pass through the archive that keeps every file it passes in a session spool,
//! `Open\.state\<name>.spool`. When nobody waits for a file the pass hasn't reached, it pauses;
//! the next read for a file further on resumes it, and a file already passed comes from the
//! spool. The spool goes when the folder closes.

use std::{
    collections::HashMap,
    fs::File,
    io::{self, Read},
    path::{Path, PathBuf},
    sync::{Condvar, Mutex, MutexGuard, PoisonError},
};

use beezip_core::{Error, ErrorKind, Result};

#[derive(Debug, Default)]
struct State {
    /// Entry id → (offset, length) in the spool.
    index: HashMap<usize, (u64, u64)>,
    /// Where the next entry goes.
    end: u64,
    /// Entries readers wait for that the pass hasn't reached, with how many wait for each.
    waiting: HashMap<usize, u32>,
    started: bool,
    /// The pass reached the end of the archive, or failed (`failed`).
    done: bool,
    failed: Option<Error>,
    /// The folder is closing: the pass stops, readers give up.
    stopping: bool,
}

/// The spool and its pass.
#[derive(Debug)]
pub struct Spool {
    path: PathBuf,
    file: File,
    state: Mutex<State>,
    changed: Condvar,
}

impl Spool {
    /// A new, empty spool at `path`.
    ///
    /// # Errors
    /// When the file can't be made.
    pub fn create(path: &Path) -> Result<Self> {
        let file = File::options()
            .read(true)
            .write(true)
            .create(true)
            .truncate(true)
            .open(path)
            .map_err(|e| Error::io(path.display(), &e))?;
        Ok(Self {
            path: path.to_path_buf(),
            file,
            state: Mutex::new(State::default()),
            changed: Condvar::new(),
        })
    }

    pub fn path(&self) -> &Path {
        &self.path
    }

    fn lock(&self) -> MutexGuard<'_, State> {
        self.state.lock().unwrap_or_else(PoisonError::into_inner)
    }

    /// Where `entry`'s data is in the spool: there already, or once the pass reaches it. The
    /// first call runs `start`, which starts the pass on a thread of its own.
    ///
    /// # Errors
    /// What the pass failed with; `NotFound` when it ended without the entry; `Cancelled`
    /// when the folder closes.
    pub fn wait_for(&self, entry: usize, start: impl FnOnce()) -> Result<(u64, u64)> {
        let mut st = self.lock();
        if let Some(&at) = st.index.get(&entry) {
            return Ok(at);
        }
        *st.waiting.entry(entry).or_default() += 1;
        if !st.started {
            st.started = true;
            drop(st);
            start();
            st = self.lock();
        }
        self.changed.notify_all();
        let result = loop {
            if let Some(&at) = st.index.get(&entry) {
                break Ok(at);
            }
            if st.stopping {
                break Err(Error::cancelled());
            }
            if let Some(e) = &st.failed {
                break Err(e.clone());
            }
            if st.done {
                break Err(Error::new(
                    ErrorKind::NotFound,
                    format!("entry {entry} wasn't in the archive's one pass"),
                ));
            }
            st = self
                .changed
                .wait(st)
                .unwrap_or_else(PoisonError::into_inner);
        };
        if let Some(n) = st.waiting.get_mut(&entry) {
            *n -= 1;
            if *n == 0 {
                st.waiting.remove(&entry);
            }
        }
        result
    }

    /// For the pass, before each entry: waits while nobody waits for an entry it hasn't
    /// reached. False once the folder is closing.
    pub fn go_on(&self) -> bool {
        let mut st = self.lock();
        while st.waiting.keys().all(|e| st.index.contains_key(e)) && !st.stopping {
            st = self
                .changed
                .wait(st)
                .unwrap_or_else(PoisonError::into_inner);
        }
        !st.stopping
    }

    /// For the pass: `data`, all of `entry`'s, goes into the spool.
    ///
    /// # Errors
    /// When reading the data or writing the spool fails.
    pub fn append(&self, entry: usize, data: &mut dyn Read) -> Result<()> {
        let start = self.lock().end;
        let mut buf = vec![0u8; 1 << 20];
        let mut pos = start;
        loop {
            let n = match data.read(&mut buf) {
                Ok(0) => break,
                Ok(n) => n,
                Err(e) if e.kind() == io::ErrorKind::Interrupted => continue,
                Err(e) => return Err(Error::from_io(&e)),
            };
            write_all_at(&self.file, &buf[..n], pos)
                .map_err(|e| Error::io(self.path.display(), &e))?;
            pos += n as u64;
        }
        let mut st = self.lock();
        st.index.insert(entry, (start, pos - start));
        st.end = pos;
        drop(st);
        self.changed.notify_all();
        Ok(())
    }

    /// For the pass: it has ended, at the archive's end or with an error.
    pub fn finish(&self, result: Result<()>) {
        let mut st = self.lock();
        st.done = true;
        if let Err(e) = result
            && st.failed.is_none()
        {
            st.failed = Some(e);
        }
        drop(st);
        self.changed.notify_all();
    }

    /// The folder is closing: the pass stops at its next entry, readers give up.
    pub fn stop(&self) {
        self.lock().stopping = true;
        self.changed.notify_all();
    }

    /// Reads spool bytes at `offset` into `buf`; fewer only at the spool's end.
    ///
    /// # Errors
    /// When the spool can't be read.
    pub fn read_at(&self, buf: &mut [u8], offset: u64) -> Result<usize> {
        let mut got = 0;
        while got < buf.len() {
            match read_at(&self.file, &mut buf[got..], offset + got as u64) {
                Ok(0) => break,
                Ok(n) => got += n,
                Err(e) if e.kind() == io::ErrorKind::Interrupted => {}
                Err(e) => return Err(Error::io(self.path.display(), &e)),
            }
        }
        Ok(got)
    }
}

#[cfg(windows)]
fn read_at(f: &File, buf: &mut [u8], offset: u64) -> io::Result<usize> {
    std::os::windows::fs::FileExt::seek_read(f, buf, offset)
}

#[cfg(unix)]
fn read_at(f: &File, buf: &mut [u8], offset: u64) -> io::Result<usize> {
    std::os::unix::fs::FileExt::read_at(f, buf, offset)
}

#[cfg(windows)]
fn write_all_at(f: &File, mut buf: &[u8], mut offset: u64) -> io::Result<()> {
    while !buf.is_empty() {
        let n = std::os::windows::fs::FileExt::seek_write(f, buf, offset)?;
        if n == 0 {
            return Err(io::ErrorKind::WriteZero.into());
        }
        buf = &buf[n..];
        offset += n as u64;
    }
    Ok(())
}

#[cfg(unix)]
fn write_all_at(f: &File, buf: &[u8], offset: u64) -> io::Result<()> {
    std::os::unix::fs::FileExt::write_all_at(f, buf, offset)
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use std::{
        sync::{
            Arc,
            atomic::{AtomicUsize, Ordering},
        },
        time::Duration,
    };

    use super::*;

    /// A pass over `n` entries of `size` bytes each, entry `i` filled with byte `i`, counting
    /// the entries it decoded.
    fn pass(spool: Arc<Spool>, n: usize, size: usize, decoded: Arc<AtomicUsize>) {
        std::thread::spawn(move || {
            for i in 0..n {
                if !spool.go_on() {
                    spool.finish(Err(Error::cancelled()));
                    return;
                }
                let data = vec![i as u8; size];
                spool.append(i, &mut data.as_slice()).unwrap();
                decoded.fetch_add(1, Ordering::SeqCst);
            }
            spool.finish(Ok(()));
        });
    }

    #[test]
    fn the_pass_decodes_up_to_what_is_read_and_keeps_what_it_passed() {
        let dir = tempfile::tempdir().unwrap();
        let spool = Arc::new(Spool::create(&dir.path().join("a.spool")).unwrap());
        let decoded = Arc::new(AtomicUsize::new(0));
        let starts = AtomicUsize::new(0);
        let start = || {
            starts.fetch_add(1, Ordering::SeqCst);
            pass(spool.clone(), 10, 3, decoded.clone());
        };

        let (off, len) = spool.wait_for(4, start).unwrap();
        assert_eq!(len, 3);
        let mut buf = [0u8; 3];
        assert_eq!(spool.read_at(&mut buf, off).unwrap(), 3);
        assert_eq!(buf, [4, 4, 4]);
        // It pauses after the entry asked for.
        std::thread::sleep(Duration::from_millis(50));
        assert_eq!(decoded.load(Ordering::SeqCst), 5);

        // An earlier entry comes from the spool without decoding.
        let (off, _) = spool.wait_for(1, || unreachable!()).unwrap();
        spool.read_at(&mut buf, off).unwrap();
        assert_eq!(buf, [1, 1, 1]);
        assert_eq!(decoded.load(Ordering::SeqCst), 5);

        // A later one resumes it.
        let (off, _) = spool.wait_for(9, || unreachable!()).unwrap();
        spool.read_at(&mut buf, off).unwrap();
        assert_eq!(buf, [9, 9, 9]);
        assert_eq!(starts.load(Ordering::SeqCst), 1);

        // Past the end: not found.
        let e = spool.wait_for(10, || unreachable!()).unwrap_err();
        assert_eq!(e.kind, ErrorKind::NotFound);
    }

    #[test]
    fn readers_waiting_on_several_threads_all_get_theirs() {
        let dir = tempfile::tempdir().unwrap();
        let spool = Arc::new(Spool::create(&dir.path().join("b.spool")).unwrap());
        let decoded = Arc::new(AtomicUsize::new(0));
        let handles: Vec<_> = (0..8usize)
            .map(|i| {
                let spool = spool.clone();
                let decoded = decoded.clone();
                std::thread::spawn(move || {
                    let s2 = spool.clone();
                    let (off, len) = spool
                        .wait_for(i * 7, move || pass(s2, 64, 100, decoded))
                        .unwrap();
                    let mut buf = vec![0u8; len as usize];
                    spool.read_at(&mut buf, off).unwrap();
                    assert!(buf.iter().all(|&b| b == (i * 7) as u8));
                })
            })
            .collect();
        for h in handles {
            h.join().unwrap();
        }
    }

    #[test]
    fn closing_stops_the_pass_and_wakes_readers() {
        let dir = tempfile::tempdir().unwrap();
        let spool = Arc::new(Spool::create(&dir.path().join("c.spool")).unwrap());
        let s2 = spool.clone();
        let waiter = std::thread::spawn(move || {
            // A pass that never delivers.
            s2.wait_for(3, || {})
        });
        std::thread::sleep(Duration::from_millis(50));
        spool.stop();
        assert_eq!(
            waiter.join().unwrap().unwrap_err().kind,
            ErrorKind::Cancelled
        );
        assert!(!spool.go_on());
    }

    #[test]
    fn a_failed_pass_fails_its_readers() {
        let dir = tempfile::tempdir().unwrap();
        let spool = Spool::create(&dir.path().join("d.spool")).unwrap();
        spool.finish(Err(Error::corrupt("bad block")));
        let e = spool.wait_for(0, || {}).unwrap_err();
        assert_eq!(e.kind, ErrorKind::Corrupt);
    }
}
