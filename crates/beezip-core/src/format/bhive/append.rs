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
    sync::Arc,
    time::SystemTime,
};

use super::{
    chunk::{self, Chunk, MIN_SHARED, SEGMENT},
    crypt::envelope::Envelope,
    history,
    layout::Extent,
    read::BhiveReader,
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
    #[cfg(not(windows))]
    match file.try_lock() {
        Ok(()) => {}
        Err(std::fs::TryLockError::WouldBlock) => return Err(busy()),
        // A file system without locks: the edit goes on, as an edit that swaps does.
        Err(std::fs::TryLockError::Error(_)) => {}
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
        };
        let mut w = BhiveWriter::appending(Box::new(out), opts, envelope, base)?;
        if w.shares() {
            seed(&mut w, r, replaced, cx)?;
        }
        // M15 PR `m15-hashes`: whole-file dedup ((size, SHA-256) → extents) is seeded from the
        // kept entries in `BhiveWriter::keep_in_place`, as the rewrite path seeds it in its copy.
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
        if !self.done {
            // Nothing to tell anyone if this fails too: the file then ends in a partial append,
            // which readers look back past (docs/bhive.md §3.3) and `repair` cuts off.
            let _ = history::cut_back(&self.file, self.len);
        }
    }
}

/// Seeds `w`'s chunk table with the chunks of entries `ids` of `r`, as they are stored: each
/// file's bytes are cut in segments from its start, as the writer cuts a new file's, and each
/// chunk that lies within one extent is remembered there (docs/M15.md §5).
fn seed(w: &mut BhiveWriter, r: &mut BhiveReader, ids: &[usize], cx: &mut dyn Ctx) -> Result<()> {
    let total = ids
        .iter()
        .map(|&id| {
            r.extents_of(id)
                .iter()
                .map(|x| u64::from(x.len))
                .sum::<u64>()
        })
        .sum();
    let counter = Counter::new();
    let mut meter = Meter::new(counter.clone(), Some(total));
    let mut segment = Segment::default();
    for &id in ids {
        meter.current = Some(r.entries[id].path.clone());
        let extents = r.extents_of(id).to_vec();
        for x in extents {
            let cell = r.raw(x.cell)?;
            let (mut offset, mut left) = (x.offset, x.len);
            while left > 0 {
                let take = left.min((SEGMENT - segment.data.len()) as u32);
                let run = Extent {
                    cell: x.cell,
                    offset,
                    len: take,
                };
                segment.push(run, &cell[offset as usize..(offset + take) as usize]);
                (offset, left) = (offset + take, left - take);
                if segment.data.len() == SEGMENT {
                    counter.add(segment.flush(w) as u64);
                    cx.check()?;
                    cx.progress(&meter.snapshot());
                }
            }
        }
        // A file's last segment ends with it: the next file is cut from its own start.
        counter.add(segment.flush(w) as u64);
        cx.check()?;
    }
    Ok(())
}

/// A segment of a file's stored bytes, being gathered, and where each run of them is stored: its
/// start in the segment and its extent.
#[derive(Default)]
struct Segment {
    data: Vec<u8>,
    runs: Vec<(usize, Extent)>,
    chunks: Vec<Chunk>,
}

impl Segment {
    /// Adds the bytes `data` of `run` (`run.len` of them).
    fn push(&mut self, run: Extent, data: &[u8]) {
        match self.runs.last_mut() {
            Some((at, last))
                if last.cell == run.cell
                    && last.offset + last.len == run.offset
                    && *at + last.len as usize == self.data.len() =>
            {
                last.len += run.len;
            }
            _ => self.runs.push((self.data.len(), run)),
        }
        self.data.extend_from_slice(data);
    }

    /// Cuts the segment into chunks, remembers in `w` those that lie within one run, and empties
    /// it. Returns its length.
    fn flush(&mut self, w: &mut BhiveWriter) -> usize {
        let len = self.data.len();
        remember(w, &self.data, &self.runs, &mut self.chunks);
        self.data.clear();
        self.runs.clear();
        len
    }
}

/// Remembers the chunks of `segment` that lie within one of its `runs`.
fn remember(
    w: &mut BhiveWriter,
    segment: &[u8],
    runs: &[(usize, Extent)],
    chunks: &mut Vec<Chunk>,
) {
    chunks.clear();
    chunk::chunks(segment, chunks);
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
            w.remember(
                c.hash,
                Extent {
                    cell: run.cell,
                    offset: run.offset + (start - at) as u32,
                    len: len as u32,
                },
            );
        }
        start = c.end;
    }
}
