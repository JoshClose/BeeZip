//! Files checked against their SHA-256 (docs/bhive.md §6.1; docs/M15.md §4): when they are
//! extracted or read whole ([`Hashed`]), and when the archive is tested.
//!
//! - **A file whose bytes don't match** is damaged, as a file with bytes in a cell that fails
//!   its checksum is: it isn't written, and the rest of the archive is read.
//! - **Testing** still decodes every cell once, on every core. A file whose bytes all lie in
//!   one cell is hashed while that cell is decoded, and nothing is kept; files across cells are
//!   read after, through the cache, a file a thread, while the threads with none left decode
//!   cells ahead; a cell only such files use is left to them, so it is decoded once. The cache
//!   knows how often these files come to each cell, and lets a cell go after the last of them.
//! - **Files with the same extents and hash** are the same bytes checked against the same hash:
//!   one is checked for all of them, as whole-file dedup makes them (`hashes.rs`).

use std::{
    collections::HashMap,
    io::{self, Read},
    sync::{
        Condvar, Mutex, PoisonError,
        atomic::{AtomicBool, AtomicUsize, Ordering},
    },
};

use super::{
    hashes::{FileHasher, Sha, sha256},
    layout::Extent,
    read::{BhiveReader, CellIo, ExtentReader, KEEP, POLL, lock},
};
use crate::{
    Ctx, Error, ErrorKind, Meter, MeteredCtx, Result, TestReport,
    io::{Counter, read_error},
    limits::{Guarded, RatioGuard},
};

/// The error of a file whose bytes don't match the SHA-256 the archive has for them.
pub(super) fn mismatch() -> Error {
    Error::corrupt("bhive: its bytes don't match the SHA-256 the archive has for them")
}

/// A file's bytes, checked against its SHA-256 when they end: the read that finds the end fails
/// as damage when they don't match. Without a hash it reads as it is.
pub(super) struct Hashed<R> {
    inner: R,
    want: Option<Sha>,
    hasher: FileHasher,
}

impl<R> Hashed<R> {
    pub(super) fn new(inner: R, want: Option<Sha>) -> Self {
        Self {
            inner,
            want,
            hasher: FileHasher::default(),
        }
    }
}

impl<R: Read> Read for Hashed<R> {
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
        let n = self.inner.read(buf)?;
        if let Some(want) = self.want {
            if n > 0 {
                self.hasher.update(&buf[..n]);
            } else if !buf.is_empty() {
                self.want = None;
                if std::mem::take(&mut self.hasher).finish() != want {
                    return Err(mismatch().into_io());
                }
            }
        }
        Ok(n)
    }
}

/// Which files a test checks where.
#[derive(Default)]
struct Plan {
    /// By cell: the files whose bytes all lie in it, hashed when it is decoded.
    local: Vec<Vec<usize>>,
    /// Files across cells, read after the cells are decoded, in the order of their first cell.
    spread: Vec<usize>,
    /// Cells only `spread` files use: decoded by their reads, not before.
    deferred: Vec<bool>,
    /// A file with the extents and hash of an earlier one, and that one.
    twins: Vec<(usize, usize)>,
    /// Files of no bytes whose hash isn't the hash of nothing.
    empty_bad: Vec<usize>,
    /// The bytes hashed, each file once.
    bytes: u64,
}

impl Plan {
    fn of(r: &BhiveReader) -> Self {
        let n = r.cells.len();
        let mut plan = Self {
            local: vec![Vec::new(); n],
            deferred: vec![false; n],
            ..Self::default()
        };
        let mut spread_cells = vec![false; n];
        let mut other_cells = vec![false; n];
        let mut first: HashMap<(&[Extent], Sha), usize> = HashMap::new();
        let nothing = sha256(&[]);
        for id in 0..r.entries.len() {
            let extents = r.extents_of(id);
            let Some(want) = r.sha256(id) else {
                for x in extents {
                    other_cells[x.cell as usize] = true;
                }
                continue;
            };
            if let Some(&earlier) = first.get(&(extents, want)) {
                plan.twins.push((id, earlier));
                continue;
            }
            first.insert((extents, want), id);
            plan.bytes = plan.bytes.saturating_add(r.entries[id].size.unwrap_or(0));
            match extents.first() {
                None if want != nothing => plan.empty_bad.push(id),
                None => {}
                Some(x) if extents.iter().all(|y| y.cell == x.cell) => {
                    plan.local[x.cell as usize].push(id);
                    other_cells[x.cell as usize] = true;
                }
                Some(_) => {
                    plan.spread.push(id);
                    for y in extents {
                        spread_cells[y.cell as usize] = true;
                    }
                }
            }
        }
        for c in 0..n {
            plan.deferred[c] = spread_cells[c] && !other_cells[c];
        }
        plan.spread.sort_by_key(|&id| r.extents_of(id)[0].cell);
        plan
    }
}

impl BhiveReader {
    /// The SHA-256 of the bytes of `id`'s extents in `raw`, all of them in one decoded cell.
    fn hash_local(&self, id: usize, raw: &[u8]) -> Sha {
        let mut h = FileHasher::default();
        for x in self.extents_of(id) {
            h.update(&raw[x.offset as usize..(x.offset + x.len) as usize]);
        }
        h.finish()
    }

    /// Tests the whole archive (docs/bhive.md §9, §6.1): every cell decoded once and checked,
    /// and every file that has a hash checked against it. A file fails with the first of its
    /// cells that does, else with its hash; a damaged cell no file uses is damage too.
    pub(super) fn test_all(&mut self, cx: &mut dyn Ctx) -> Result<TestReport> {
        let plan = Plan::of(self);
        // Extents may share bytes: the files hashed are bounded as an extraction's are.
        self.check_expansion(plan.bytes)?;
        let bad: Mutex<HashMap<usize, Error>> = Mutex::new(HashMap::new());
        let check = |n: usize, raw: &[u8]| {
            for &id in &plan.local[n] {
                if self
                    .sha256(id)
                    .is_some_and(|want| want != self.hash_local(id, raw))
                {
                    lock(&bad).insert(id, mismatch());
                }
            }
        };
        let cells = self.test_cells(&plan.deferred, &check, cx)?;
        let mut bad = bad.into_inner().unwrap_or_else(PoisonError::into_inner);
        for &id in &plan.empty_bad {
            bad.insert(id, mismatch());
        }
        // The files across cells whose cells all decoded so far.
        let spread: Vec<usize> = plan
            .spread
            .iter()
            .copied()
            .filter(|&id| {
                self.extents_of(id)
                    .iter()
                    .all(|x| cells[x.cell as usize].is_none())
            })
            .collect();
        for (id, e) in self.test_spread(&spread, cx)? {
            bad.insert(id, e);
        }
        for &(later, earlier) in &plan.twins {
            if let Some(e) = bad.get(&earlier).cloned() {
                bad.insert(later, e);
            }
        }

        let mut report = TestReport::default();
        if let Some(why) = self.recovered() {
            report.record(
                "",
                &Error::corrupt(format!("{why}: the archive is incomplete")),
            );
        }
        for (id, entry) in self.entries.iter().enumerate() {
            report.entries += 1;
            report.bytes = report.bytes.saturating_add(entry.size.unwrap_or(0));
            let damaged = self
                .extents_of(id)
                .iter()
                .find_map(|x| cells[x.cell as usize].as_ref())
                .or_else(|| bad.get(&id));
            if let Some(e) = damaged {
                report.record(&entry.path, e);
            }
        }
        // A damaged cell no file uses is damage all the same.
        for (n, e) in cells.iter().enumerate() {
            if let Some(e) = e
                && !self.extents.iter().any(|x| x.cell as usize == n)
            {
                report.record("", e);
            }
        }
        Ok(report)
    }

    /// Reads each of `ids`, files across cells, through the cache and checks it against its
    /// hash, on every core: each thread takes the next file and reads it while asking for its
    /// cells ahead, and a thread with no file left decodes cells for the others, so one big file
    /// is hashed by one thread and decoded by all. Returns the files that are damaged: a cell
    /// that fails, or bytes that don't match.
    fn test_spread(&self, ids: &[usize], cx: &mut dyn Ctx) -> Result<Vec<(usize, Error)>> {
        if ids.is_empty() {
            return Ok(Vec::new());
        }
        let threads = self.threads();
        // A cell goes when the last of these files is done with it.
        let _planned = self.cache.plan(self.visits(ids.iter().copied()));
        let progress = Counter::new();
        let meter = Meter::new(progress.clone(), Some(self.source.size));
        let next = AtomicUsize::new(0);
        let done = AtomicUsize::new(0);
        let stop = AtomicBool::new(false);
        let damaged: Mutex<Vec<(usize, Error)>> = Mutex::new(Vec::new());
        let failure: Mutex<Option<Error>> = Mutex::new(None);
        // The job's thread waits here between looks; a worker that finishes a file wakes it.
        let tick = (Mutex::new(()), Condvar::new());
        let wake = || {
            drop(lock(&tick.0));
            tick.1.notify_all();
        };
        let work = || -> Result<()> {
            let mut input = self.source.input()?;
            let touched = Counter::new();
            let mut buf = vec![0u8; 1 << 20];
            loop {
                let i = next.fetch_add(1, Ordering::Relaxed);
                let Some(&id) = ids.get(i) else {
                    break;
                };
                touched.set(0);
                let reader = ExtentReader::new(
                    &self.cells,
                    self.extents_of(id),
                    &self.cache,
                    CellIo {
                        input: &mut input,
                        limits: &self.source.limits,
                        progress: &progress,
                        crypt: &self.crypt,
                    },
                    &touched,
                    threads,
                );
                let mut data = Guarded::new(
                    Hashed::new(reader, self.sha256(id)),
                    RatioGuard::new(&touched, &self.source.limits),
                    self.source.budget.clone(),
                );
                loop {
                    if stop.load(Ordering::Relaxed) {
                        return Ok(());
                    }
                    match data.read(&mut buf) {
                        Ok(0) => break,
                        Ok(_) => {}
                        Err(e) => {
                            let e = read_error(&e);
                            if e.kind != ErrorKind::Corrupt {
                                return Err(e);
                            }
                            lock(&damaged).push((id, e));
                            break;
                        }
                    }
                }
                done.fetch_add(1, Ordering::Relaxed);
                wake();
            }
            // No file left: decode ahead for the threads still reading.
            while !stop.load(Ordering::Relaxed) && done.load(Ordering::Relaxed) < ids.len() {
                let mut io = CellIo {
                    input: &mut input,
                    limits: &self.source.limits,
                    progress: &progress,
                    crypt: &self.crypt,
                };
                self.cache.help(&self.cells, &mut io);
            }
            Ok(())
        };
        let carry = crate::threads::Carry::here();
        std::thread::scope(|s| {
            for _ in 0..threads {
                s.spawn(|| {
                    let _as = carry.enter();
                    if let Err(e) = work() {
                        lock(&failure).get_or_insert(e);
                        stop.store(true, Ordering::Relaxed);
                        wake();
                    }
                });
            }
            while done.load(Ordering::Relaxed) < ids.len() && !stop.load(Ordering::Relaxed) {
                if cx.is_cancelled() {
                    stop.store(true, Ordering::Relaxed);
                }
                MeteredCtx::new(cx, &meter).report();
                let waiting = lock(&tick.0);
                if done.load(Ordering::Relaxed) < ids.len() && !stop.load(Ordering::Relaxed) {
                    drop(tick.1.wait_timeout(waiting, POLL));
                }
            }
            // Lets the threads that are waiting for cells to decode ahead go.
            stop.store(true, Ordering::Relaxed);
            self.cache.wake();
        });
        self.cache.shrink(KEEP);
        if let Some(e) = failure.into_inner().unwrap_or_else(PoisonError::into_inner) {
            return Err(e);
        }
        cx.check()?;
        Ok(damaged.into_inner().unwrap_or_else(PoisonError::into_inner))
    }
}
