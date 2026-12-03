//! A `.bhive` edited in place (docs/M15.md §3; docs/bhive.md §3.3): the new version's cells, its
//! index and its footer are appended to the file, by the writer of `write.rs` started from the
//! archive's own cell table and length.
//!
//! - **The file is locked** while it is edited: on Windows no other program may open it to write
//!   or to delete it; elsewhere an exclusive advisory lock is taken.
//! - **Nothing is left half written:** the cells and the index are made durable before the
//!   footer, and an edit that fails or is cancelled cuts the file back to its length before it
//!   ([`Append`]'s drop).
//! - **A changed file dedups against its old version** (docs/M15.md §5, decision 8): the old
//!   one's bytes are cut into chunks and hashed before the new one is placed, so the chunks that
//!   didn't change become extents into the cells that hold them.

use std::{
    fs::{File, OpenOptions},
    io::{self, Seek, SeekFrom, Write},
    path::Path,
    sync::{
        Arc, Condvar, Mutex, PoisonError,
        atomic::{AtomicBool, AtomicUsize, Ordering},
    },
    time::SystemTime,
};

use super::{
    chunk::{self, Chunk, MIN_SHARED, SEGMENT},
    crypt::envelope::Envelope,
    history,
    layout::Extent,
    parity,
    read::{BhiveReader, CellIo, KEEP, POLL, lock as lock_of},
    sign,
    write::{Base, BhiveWriteOptions, BhiveWriter},
};
use crate::{
    Ctx, Error, ErrorKind, Meter, Result, edit::swap::Stamp, format::ArchiveWriter, io::Counter,
};

/// Opens `path` to write, locked against other writers while the handle is open: on Windows it
/// may be read, but not opened to write or deleted (renamed over); elsewhere an exclusive
/// advisory lock is taken, where the file system has them.
pub(super) fn lock(path: &Path, name: &str) -> Result<File> {
    let mut o = OpenOptions::new();
    o.read(true).write(true);
    #[cfg(windows)]
    {
        use std::os::windows::fs::OpenOptionsExt;
        o.share_mode(1); // FILE_SHARE_READ
    }
    let busy = || {
        Error::new(
            ErrorKind::Io,
            format!("{name} is open in another program that may change it; nothing was changed"),
        )
    };
    // ERROR_SHARING_VIOLATION: another handle may write it, or this one would.
    let file = o.open(path).map_err(|e| match e.raw_os_error() {
        Some(32) if cfg!(windows) => busy(),
        _ => Error::io(format!("opening {name}"), &e),
    })?;
    // A program another thread of this process starts shares every open file with it until it
    // runs, locks included: an edit just finished can still look locked for a moment, by no one
    // who writes. So a held lock is tried again for about a second before the file is busy.
    #[cfg(not(windows))]
    for tries in 0.. {
        match file.try_lock() {
            Ok(()) => break,
            Err(std::fs::TryLockError::WouldBlock) if tries < 20 => {
                std::thread::sleep(std::time::Duration::from_millis(50));
            }
            Err(std::fs::TryLockError::WouldBlock) => return Err(busy()),
            // A file system without locks: the edit goes on, as an edit that swaps does.
            Err(std::fs::TryLockError::Error(_)) => break,
        }
    }
    Ok(file)
}

/// The archive's file as the writer writes it: a flush makes what was written durable, so the
/// footer goes on the disk after the index it points to (docs/bhive.md §3.3).
struct Durable(File);

impl Write for Durable {
    fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
        self.0.write(buf)
    }

    fn flush(&mut self) -> io::Result<()> {
        self.0.sync_data()
    }
}

impl Seek for Durable {
    fn seek(&mut self, pos: SeekFrom) -> io::Result<u64> {
        self.0.seek(pos)
    }
}

/// An append under way. Until [`Append::done`], dropping it cuts the file back to its length
/// before the edit: an edit that failed, was cancelled or panicked leaves the archive as it was.
pub(crate) struct Append {
    file: File,
    len: u64,
    done: bool,
}

impl Append {
    /// Locks `path` to add a version to `r`, the archive opened from it, and checks that the
    /// file is still what was read: `stamp` as it was when the edit began, and ending in the
    /// version `r` holds.
    pub(crate) fn start(path: &Path, name: &str, stamp: &Stamp, r: &BhiveReader) -> Result<Self> {
        let file = lock(path, name)?;
        let changed = || {
            Error::new(
                ErrorKind::Conflict,
                format!("{name} changed while BeeZip was editing it; nothing was changed"),
            )
        };
        if Stamp::of(path).ok().as_ref() != Some(stamp) {
            return Err(changed());
        }
        let len = file
            .metadata()
            .map_err(|e| Error::io(format!("reading {name}"), &e))?
            .len();
        if r.place().is_none_or(|p| p.end != len) {
            return Err(changed());
        }
        Ok(Self {
            file,
            len,
            done: false,
        })
    }

    /// The writer that appends the next version of `r`'s archive with `opts`, its level and
    /// signing; an encrypted archive keeps its key block and archive id
    /// ([`Envelope::in_place`]). `replaced` are entries of `r` that the edit replaces with new
    /// files: their chunks are what new files dedup against (from Fast up).
    pub(crate) fn writer(
        &self,
        r: &mut BhiveReader,
        opts: &BhiveWriteOptions,
        replaced: &[usize],
        cx: &mut dyn Ctx,
    ) -> Result<Box<dyn ArchiveWriter>> {
        let Some(place) = r.place() else {
            return Err(Error::new(ErrorKind::Io, "bhive: no version to add to"));
        };
        let envelope = match r.unlocked() {
            Some(u) => Some(Arc::new(Envelope::in_place(u)?)),
            None => None,
        };
        // A signed new index needs every cell's digest (docs/bhive.md §13.2): a new signature
        // vouches for the bytes in the file, so each cell is read, and checked against the
        // digest the archive has for it, if any, as it is.
        let signing = opts.signing.as_ref().is_some_and(|s| !s.is_empty());
        let mut digests = Vec::new();
        if signing {
            for n in 0..r.cells.len() {
                cx.check()?;
                digests.push(sign::cell_digest(&r.stored(n)?)?);
            }
        }
        // The new part gets recovery data when the last one has some, at its amount
        // (docs/bhive.md §14.4), the archive read back through another handle. Read before
        // the writer's handle is placed: on Windows a clone's reads move it.
        let recovery = match parity::kept_amount(&self.file, place.index, place.end) {
            Some(amount) => {
                let back = self
                    .file
                    .try_clone()
                    .map_err(|e| Error::io("opening the archive to read", &e))?;
                Some((amount, Box::new(back) as Box<dyn parity::ReadAt>))
            }
            None => None,
        };
        let mut out = Durable(
            self.file
                .try_clone()
                .map_err(|e| Error::io("opening the archive to write", &e))?,
        );
        out.seek(SeekFrom::Start(self.len))
            .map_err(|e| Error::io("opening the archive to write", &e))?;
        let base = Base {
            cells: r.cells.clone(),
            ids: r.cell_ids().to_vec(),
            digests,
            end: place.end,
            previous: place.index,
            written: SystemTime::now(),
            recovery,
        };
        let mut w = BhiveWriter::appending(Box::new(out), opts, envelope, base)?;
        if w.shares() {
            seed(&mut w, r, replaced, cx)?;
        }
        // Whole-file dedup ((size, SHA-256) → extents) is seeded from the kept entries in
        // `BhiveWriter::keep_in_place`, with their hashes, as the rewrite path seeds it.
        Ok(Box::new(w))
    }

    /// The new version is written: the file keeps it. Returns the file's length.
    pub(crate) fn done(mut self) -> Result<u64> {
        self.done = true;
        self.file
            .metadata()
            .map(|m| m.len())
            .map_err(|e| Error::io("reading the archive", &e))
    }
}

impl Drop for Append {
    fn drop(&mut self) {
        let grown = self.file.metadata().map_or(true, |m| m.len() != self.len);
        if !self.done && grown {
            // Nothing to tell anyone if this fails too: the file then ends in a partial append,
            // which readers look back past (docs/bhive.md §3.3) and `repair` cuts off.
            let _ = history::cut_back(&self.file, self.len);
        }
    }
}

/// Seeds `w`'s chunk table with the chunks of entries `ids` of `r`, as they are stored: each
/// file's bytes are cut in segments from its start, as the writer cuts a new file's, and each
/// chunk that lies within one extent is remembered there (docs/M15.md §5). The segments are
/// decoded, cut and hashed on every core, and their chunks remembered in order, so the table is
/// the same however many threads work; a cell leaves the cache with its last segment. A segment
/// in a damaged cell is left out: it is only what new files might have shared.
fn seed(w: &mut BhiveWriter, r: &mut BhiveReader, ids: &[usize], cx: &mut dyn Ctx) -> Result<()> {
    // Each segment of each file, as the runs of stored bytes it is made of.
    let mut jobs: Vec<Vec<Extent>> = Vec::new();
    for &id in ids {
        let (mut runs, mut len) = (Vec::new(), 0usize);
        for x in r.extents_of(id) {
            let (mut offset, mut left) = (x.offset, x.len);
            while left > 0 {
                let take = left.min((SEGMENT - len) as u32);
                runs.push(Extent {
                    cell: x.cell,
                    offset,
                    len: take,
                });
                (offset, left, len) = (offset + take, left - take, len + take as usize);
                if len == SEGMENT {
                    jobs.push(std::mem::take(&mut runs));
                    len = 0;
                }
            }
        }
        // A file's last segment ends with it: the next file is cut from its own start.
        if !runs.is_empty() {
            jobs.push(runs);
        }
    }
    if jobs.is_empty() {
        return Ok(());
    }
    let total = jobs.iter().flatten().map(|x| u64::from(x.len)).sum();
    let seeded = Counter::new();
    let meter = Meter::new(seeded.clone(), Some(total));
    let threads = r.threads().min(jobs.len()).max(1);
    let next = AtomicUsize::new(0);
    let finished = AtomicUsize::new(0);
    let stop = AtomicBool::new(false);
    let failure: Mutex<Option<Error>> = Mutex::new(None);
    let found: Mutex<Vec<Vec<Found>>> = Mutex::new(vec![Vec::new(); jobs.len()]);
    let tick = (Mutex::new(()), Condvar::new());
    let (source, cells, cache, crypt) = (&r.source, &r.cells[..], &r.cache, &r.crypt);
    // Each run is a visit to its cell, which goes after the last one.
    let mut planned = vec![0u32; cells.len()];
    for x in jobs.iter().flatten() {
        planned[x.cell as usize] += 1;
    }
    let _planned = cache.plan(planned);
    let read = Counter::new();
    let work = || -> Result<()> {
        let mut input = source.input()?;
        let (mut data, mut runs, mut chunks) =
            (Vec::with_capacity(SEGMENT), Vec::new(), Vec::new());
        loop {
            let j = next.fetch_add(1, Ordering::Relaxed);
            if j >= jobs.len() || stop.load(Ordering::Relaxed) {
                return Ok(());
            }
            data.clear();
            runs.clear();
            let mut gathered = Ok(());
            for &x in &jobs[j] {
                let mut io = CellIo {
                    input: &mut input,
                    limits: &source.limits,
                    progress: &read,
                    crypt,
                };
                match cache.get(cells, x.cell, &mut io) {
                    Ok(cell) => {
                        join_run(&mut runs, data.len(), x);
                        data.extend_from_slice(
                            &cell[x.offset as usize..(x.offset + x.len) as usize],
                        );
                        cache.release(x.cell, cell);
                    }
                    Err(e) => {
                        gathered = Err(e);
                        break;
                    }
                }
            }
            match gathered {
                Ok(()) => {
                    let mine = chunks_within(&data, &runs, &mut chunks);
                    lock_of(&found)[j] = mine;
                }
                Err(e) if e.kind == ErrorKind::Corrupt => {}
                Err(e) => return Err(e),
            }
            seeded.add(jobs[j].iter().map(|x| u64::from(x.len)).sum());
            finished.fetch_add(1, Ordering::Relaxed);
            drop(lock_of(&tick.0));
            tick.1.notify_all();
        }
    };
    std::thread::scope(|s| {
        for _ in 0..threads {
            s.spawn(|| {
                if let Err(e) = work() {
                    lock_of(&failure).get_or_insert(e);
                    stop.store(true, Ordering::Relaxed);
                    drop(lock_of(&tick.0));
                    tick.1.notify_all();
                }
            });
        }
        while finished.load(Ordering::Relaxed) < jobs.len() && !stop.load(Ordering::Relaxed) {
            if cx.is_cancelled() {
                stop.store(true, Ordering::Relaxed);
            }
            cx.progress(&meter.snapshot());
            let waiting = lock_of(&tick.0);
            if finished.load(Ordering::Relaxed) < jobs.len() && !stop.load(Ordering::Relaxed) {
                drop(tick.1.wait_timeout(waiting, POLL));
            }
        }
    });
    r.cache.shrink(KEEP);
    if let Some(e) = failure.into_inner().unwrap_or_else(PoisonError::into_inner) {
        return Err(e);
    }
    cx.check()?;
    for (hash, at) in found
        .into_inner()
        .unwrap_or_else(PoisonError::into_inner)
        .into_iter()
        .flatten()
    {
        w.remember(hash, at);
    }
    Ok(())
}

/// A chunk's BLAKE3, and where it is stored.
type Found = ([u8; 32], Extent);

/// Adds `x`, whose bytes start at `at` in a segment, to the segment's runs: joined to the last
/// when it goes on where that ends, in its cell and in the segment.
fn join_run(runs: &mut Vec<(usize, Extent)>, at: usize, x: Extent) {
    match runs.last_mut() {
        Some((start, last))
            if last.cell == x.cell
                && last.offset + last.len == x.offset
                && *start + last.len as usize == at =>
        {
            last.len += x.len;
        }
        _ => runs.push((at, x)),
    }
}

/// The chunks of `segment` that lie within one of its `runs`, each with its BLAKE3 and where it
/// is stored.
fn chunks_within(segment: &[u8], runs: &[(usize, Extent)], chunks: &mut Vec<Chunk>) -> Vec<Found> {
    chunks.clear();
    chunk::chunks(segment, chunks);
    let mut out = Vec::new();
    let (mut start, mut i) = (0usize, 0usize);
    for c in chunks.iter() {
        let len = c.end - start;
        while i < runs.len() && runs[i].0 + runs[i].1.len as usize <= start {
            i += 1;
        }
        if len >= MIN_SHARED
            && let Some(&(at, run)) = runs.get(i)
            && start + len <= at + run.len as usize
        {
            // Both fit: a run lies in one cell, of at most 256 MiB.
            let x = Extent {
                cell: run.cell,
                offset: run.offset + (start - at) as u32,
                len: len as u32,
            };
            out.push((c.hash, x));
        }
        start = c.end;
    }
    out
}
