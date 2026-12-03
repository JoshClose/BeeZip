//! A part's blocks, hashed, encoded and mended (docs/bhive.md §14.2, §14.3).
//!
//! - **Hashing** reads every block on every core, a MiB at a time: a block that can't be read
//!   whole is damaged, whatever the reason, and a sector that doesn't read is one such reason.
//! - **Encoding and mending** go a window of each block at a time: the recovery slices of the
//!   window are in memory, and the data blocks' slices are read in batches and added into them
//!   (`code::Engine::encode`). One window is the whole block unless the recovery blocks are larger than
//!   [`ACC_BUDGET`], so memory stays bounded whatever the archive's size.
//! - **Nothing mended is written unchecked:** the checksums of every block, mended or not, must
//!   hash to what the head says. With more than one window, a first pass only checks, and a
//!   second writes.

use std::{
    io,
    sync::{
        Condvar, Mutex,
        atomic::{AtomicBool, AtomicUsize, Ordering},
    },
};

use xxhash_rust::xxh3::Xxh3Default;

use super::{
    PartDamage,
    block::{self, HEAD_LEN, Head},
    code,
    media::{ReadAt, WriteAt},
};
use crate::{
    Ctx, Error, Meter, Result,
    format::bhive::{
        layout::{checksum, sums},
        read::{POLL, lock},
    },
    io::Counter,
};

/// The recovery slices (and rebuilt data slices) held at once. Tests take less, to go in
/// windows and batches with small archives.
const ACC_BUDGET: u64 = if cfg!(test) { 1 << 20 } else { 96 << 20 };
/// The data slices read for one call of the code: each call builds its tables and starts its
/// threads, so the fewer the better, within 256 MiB with the recovery slices.
const BATCH_BUDGET: u64 = if cfg!(test) { 256 << 10 } else { 128 << 20 };
/// What a hashing thread reads at once.
const READ: usize = 1 << 20;
/// The most blocks one part's mending rebuilds or computes again: a writer that follows §14.4
/// has at most 128 recovery blocks, and every square matrix of the code is inverted whole.
pub(super) const MAX_MEND: usize = 4096;

/// A part's covered bytes: from its start to its block, then from the block's end to its end
/// (docs/bhive.md §14.2), read from the archive or, after the block, from memory.
pub(super) struct Covered<'a> {
    pub head: &'a Head,
    pub src: &'a dyn ReadAt,
    /// The file's length, or what is written of it so far: nothing past it reads.
    pub len: u64,
    /// The part's bytes after the block, when they are only in memory (a writer's index block
    /// and footer, still to be written).
    pub after: Option<&'a [u8]>,
}

impl Covered<'_> {
    /// Fills `buf` with the covered bytes from `c`, and zeros past the last (the last data
    /// block's padding). An error when one can't be read.
    pub fn fill(&self, c: u64, buf: &mut [u8]) -> io::Result<()> {
        let covered = self.head.covered();
        let real = covered.saturating_sub(c).min(buf.len() as u64) as usize;
        buf[real..].fill(0);
        let before = self.head.before();
        let mut at = 0usize;
        if c < before && real > 0 {
            at = ((before - c) as usize).min(real);
            self.read(self.head.start + c, &mut buf[..at])?;
        }
        if at < real {
            let from = c + at as u64 - before;
            let dst = &mut buf[at..real];
            match self.after {
                Some(after) => {
                    let f = usize::try_from(from).unwrap_or(usize::MAX);
                    let src = f
                        .checked_add(dst.len())
                        .and_then(|e| after.get(f..e))
                        .ok_or(io::ErrorKind::UnexpectedEof)?;
                    dst.copy_from_slice(src);
                }
                None => self.read(self.head.block_end() + from, dst)?,
            }
        }
        Ok(())
    }

    /// Bytes of the file itself: of the block, or of a part without its bytes in memory.
    pub fn read(&self, offset: u64, buf: &mut [u8]) -> io::Result<()> {
        match offset.checked_add(buf.len() as u64) {
            Some(end) if end <= self.len => self.src.read_exact_at(offset, buf),
            _ => Err(io::ErrorKind::UnexpectedEof.into()),
        }
    }
}

/// How many bytes of each block a pass takes when `rows` slices of it are held at once.
fn window(b: u64, rows: u64) -> u64 {
    if b.saturating_mul(rows) <= ACC_BUDGET {
        return b;
    }
    let w = ACC_BUDGET / rows.max(1) / code::CHUNK as u64 * code::CHUNK as u64;
    w.clamp(code::CHUNK as u64, b)
}

/// Runs `job` for each of `0..count` on up to `threads` threads, each with a buffer of
/// [`READ`] bytes, while this thread reports `meter` and watches for cancelling.
fn on_every_core<T: Send>(
    count: usize,
    threads: usize,
    meter: &Meter,
    cx: &mut dyn Ctx,
    job: impl Fn(usize, &mut [u8]) -> T + Sync,
) -> Result<Vec<T>> {
    if count == 0 {
        return Ok(Vec::new());
    }
    /// Counts a worker out however it ends, a panic too: this thread then stops waiting, and
    /// the scope passes the panic on.
    struct Out<'a>(&'a AtomicUsize, &'a (Mutex<()>, Condvar));
    impl Drop for Out<'_> {
        fn drop(&mut self) {
            self.0.fetch_add(1, Ordering::Relaxed);
            drop(lock(&self.1.0));
            self.1.1.notify_all();
        }
    }
    let threads = threads.clamp(1, count);
    let next = AtomicUsize::new(0);
    let gone = AtomicUsize::new(0);
    let stop = AtomicBool::new(false);
    let out: Mutex<Vec<Option<T>>> = Mutex::new((0..count).map(|_| None).collect());
    let tick = (Mutex::new(()), Condvar::new());
    std::thread::scope(|s| {
        for _ in 0..threads {
            s.spawn(|| {
                let _out = Out(&gone, &tick);
                let mut buf = vec![0u8; READ];
                loop {
                    let i = next.fetch_add(1, Ordering::Relaxed);
                    if i >= count || stop.load(Ordering::Relaxed) {
                        return;
                    }
                    let r = job(i, &mut buf);
                    lock(&out)[i] = Some(r);
                }
            });
        }
        while gone.load(Ordering::Relaxed) < threads {
            if cx.is_cancelled() {
                stop.store(true, Ordering::Relaxed);
            }
            cx.progress(&meter.snapshot());
            let waiting = lock(&tick.0);
            if gone.load(Ordering::Relaxed) < threads {
                drop(tick.1.wait_timeout(waiting, POLL));
            }
        }
    });
    cx.check()?;
    out.into_inner()
        .unwrap_or_else(std::sync::PoisonError::into_inner)
        .into_iter()
        .map(|r| r.ok_or_else(Error::cancelled))
        .collect()
}

/// A part, checked: each block's checksum as read (`None` where it can't be read whole), which
/// blocks are damaged, and the copies of the head and the checksums that are.
#[derive(Debug, Clone)]
pub(super) struct Assessed {
    pub head: Head,
    pub data: Vec<Option<u64>>,
    pub recovery: Vec<Option<u64>>,
    pub bad_data: Vec<u32>,
    pub good_recovery: Vec<u32>,
    pub bad_recovery: Vec<u32>,
    /// Copies of the head and of the checksums that aren't as written.
    pub copies: u32,
    /// The file's length: a part that reaches far past it isn't mended.
    pub len: u64,
}

impl Assessed {
    pub fn damaged(&self) -> bool {
        !self.bad_data.is_empty() || !self.bad_recovery.is_empty() || self.copies > 0
    }

    /// Enough good recovery blocks; and within what BeeZip takes on: a crafted head can claim a
    /// part reaching far past the file, which no file cut short needs mended.
    pub fn mendable(&self) -> bool {
        self.bad_data.len() <= self.good_recovery.len()
            && self.bad_data.len() + self.bad_recovery.len() <= MAX_MEND
            && self.head.end <= self.len.saturating_mul(2).saturating_add(1 << 20)
    }

    pub fn damage(&self) -> PartDamage {
        PartDamage {
            part: self.head.part(),
            data_blocks: self.bad_data.len() as u32,
            recovery_blocks: self.bad_recovery.len() as u32,
            bytes: self
                .bad_data
                .iter()
                .map(|&j| {
                    let r = self.head.data_range(j as usize);
                    r.end - r.start
                })
                .sum(),
            copies: self.copies,
            mendable: self.mendable(),
        }
    }
}

/// The bytes a check of `head` reads.
pub(super) fn to_read(head: &Head) -> u64 {
    head.covered() + head.shape.recovery_bytes()
}

/// Reads every block of the part `covered` describes on `threads` threads, and both copies of
/// its head and its checksums, and says what is damaged (docs/bhive.md §14.2).
pub(super) fn assess(
    covered: &Covered<'_>,
    threads: usize,
    done: &Counter,
    meter: &Meter,
    cx: &mut dyn Ctx,
) -> Result<Assessed> {
    let head = *covered.head;
    let (n, k, b) = (
        head.data_blocks(),
        head.recovery_blocks(),
        head.block_size(),
    );
    let sums = on_every_core(n + k, threads, meter, cx, |i, buf| {
        let mut x = Xxh3Default::new();
        let mut at = 0u64;
        while at < b {
            let take = (b - at).min(buf.len() as u64) as usize;
            let read = if i < n {
                covered.fill(i as u64 * b + at, &mut buf[..take])
            } else {
                covered.read(head.recovery_at(i - n) + at, &mut buf[..take])
            };
            done.add(take as u64);
            if read.is_err() {
                done.add(b - at - take as u64);
                return None;
            }
            x.update(&buf[..take]);
            at += take as u64;
        }
        Some(x.digest())
    })?;
    let (data, recovery) = sums.split_at(n);
    let (t1, whole1) = read_table(covered, head.table1());
    let (t2, whole2) = read_table(covered, head.table2());
    let good = |i: usize, s: Option<u64>| {
        s.is_some_and(|s| block::matches(t1[i], s) || block::matches(t2[i], s))
    };
    let mut copies = u32::from(!whole1) + u32::from(!whole2);
    for at in [head.offset, head.tail()] {
        let mut h = [0u8; HEAD_LEN];
        if covered.read(at, &mut h).is_err() || h != head.raw {
            copies += 1;
        }
    }
    let bad_data = (0..n).filter(|&j| !good(j, data[j])).map(|j| j as u32);
    let (good_recovery, bad_recovery) = (0..k as u32).partition(|&i| {
        let i = i as usize;
        good(n + i, recovery[i])
    });
    Ok(Assessed {
        head,
        data: data.to_vec(),
        recovery: recovery.to_vec(),
        bad_data: bad_data.collect(),
        good_recovery,
        bad_recovery,
        copies,
        len: covered.len,
    })
}

/// A copy of the checksums at `at`: each entry, `None` where it can't be read, and whether the
/// copy is whole and hashes to what the head says.
fn read_table(covered: &Covered<'_>, at: u64) -> (Vec<Option<u64>>, bool) {
    const PIECE: usize = 64 << 10;
    let head = covered.head;
    let len = head.table_len() as usize;
    let mut bytes = vec![0u8; len];
    let mut entries = vec![None; len / 8];
    let mut whole = true;
    for (p, piece) in bytes.chunks_mut(PIECE).enumerate() {
        if covered.read(at + (p * PIECE) as u64, piece).is_ok() {
            for (e, slot) in piece.as_chunks::<8>().0.iter().enumerate() {
                entries[p * PIECE / 8 + e] = Some(u64::from_le_bytes(*slot));
            }
        } else {
            whole = false;
        }
    }
    (entries, whole && sums(checksum(&bytes), head.table_sum))
}

/// Computes the block for `covered.head` (its shape and its part; the checksums come from
/// here) and writes it at the head's offset in `out`, the second head last. Returns the head as
/// written.
pub(super) fn write_block(
    covered: &Covered<'_>,
    out: &mut dyn WriteAt,
    engine: &code::Engine,
    cx: &mut dyn Ctx,
) -> Result<Head> {
    let head = *covered.head;
    let (n, k, b) = (
        head.data_blocks(),
        head.recovery_blocks(),
        head.block_size(),
    );
    let w = window(b, k as u64);
    let windows = b.div_ceil(w);
    let rows: Vec<u32> = (0..k as u32).collect();
    let (mut data_sums, mut recovery_sums) = (vec![0u64; n], vec![0u64; k]);
    let streamed = |count: usize| -> Vec<Xxh3Default> {
        match windows {
            1 => Vec::new(),
            _ => (0..count).map(|_| Xxh3Default::new()).collect(),
        }
    };
    let (mut data_x, mut recovery_x) = (streamed(n), streamed(k));
    let per_batch = (BATCH_BUDGET / w).clamp(1, n as u64) as usize;
    let mut acc = vec![0u8; k * w as usize];
    let mut batch = vec![0u8; per_batch * w as usize];
    let written = |e: &io::Error| Error::io("writing recovery data", e);
    for win in 0..windows {
        let w0 = win * w;
        let wl = (b - w0).min(w) as usize;
        acc[..k * wl].fill(0);
        for j0 in (0..n).step_by(per_batch) {
            cx.check()?;
            let j1 = (j0 + per_batch).min(n);
            let filled = match windows {
                // The blocks lie end to end: one read for the batch.
                1 => covered.fill(j0 as u64 * b, &mut batch[..(j1 - j0) * wl]),
                _ => (j0..j1).try_for_each(|j| {
                    let at = (j - j0) * wl;
                    covered.fill(j as u64 * b + w0, &mut batch[at..at + wl])
                }),
            };
            filled.map_err(|e| Error::io("reading the archive back", &e))?;
            let pairs: Vec<(u32, &[u8])> = (j0..j1)
                .map(|j| (j as u32, &batch[(j - j0) * wl..][..wl]))
                .collect();
            for &(j, s) in &pairs {
                match windows {
                    1 => data_sums[j as usize] = checksum(s),
                    _ => data_x[j as usize].update(s),
                }
            }
            let mut outs: Vec<&mut [u8]> = acc[..k * wl].chunks_mut(wl).collect();
            engine.encode(&rows, &pairs, &mut outs);
        }
        for (i, s) in acc[..k * wl].chunks(wl).enumerate() {
            match windows {
                1 => recovery_sums[i] = checksum(s),
                _ => recovery_x[i].update(s),
            }
        }
        match windows {
            1 => out
                .write_all_at(head.recovery_at(0), &acc[..k * wl])
                .map_err(|e| written(&e))?,
            _ => {
                for (i, s) in acc[..k * wl].chunks(wl).enumerate() {
                    out.write_all_at(head.recovery_at(i) + w0, s)
                        .map_err(|e| written(&e))?;
                }
            }
        }
    }
    if windows > 1 {
        data_sums = data_x.iter().map(Xxh3Default::digest).collect();
        recovery_sums = recovery_x.iter().map(Xxh3Default::digest).collect();
    }
    let table = block::table(&data_sums, &recovery_sums);
    let head = head.seal(&table);
    write_ends(&head, &table, out).map_err(|e| written(&e))?;
    Ok(head)
}

/// Both copies of the checksums, then both heads: the second head ends the block.
fn write_ends(head: &Head, table: &[u8], out: &mut dyn WriteAt) -> io::Result<()> {
    out.write_all_at(head.offset, &head.raw)?;
    out.write_all_at(head.table1(), table)?;
    out.write_all_at(head.table2(), table)?;
    out.write_all_at(head.tail(), &head.raw)
}

/// One pass of mending: each window's rebuilt data slices and computed recovery slices, the
/// checksums of those blocks, and the buffers of the last window.
struct Pass {
    data_sums: Vec<u64>,
    recovery_sums: Vec<u64>,
    rebuilt: Vec<u8>,
    acc: Vec<u8>,
}

/// What mending a part uses: the damaged data blocks, the good recovery blocks it rebuilds
/// them from and the matrix that does, and the recovery blocks it computes again.
struct Plan<'a> {
    a: &'a Assessed,
    engine: &'a code::Engine,
    rows: Vec<u32>,
    m: Vec<Vec<u16>>,
    good_data: Vec<u32>,
    w: u64,
    windows: u64,
}

/// Mends the part `a` (from [`assess`]), reading the archive through `covered` and writing to
/// `out`: its damaged data blocks rebuilt, its damaged recovery blocks computed again, both
/// copies of its checksums and both heads (docs/bhive.md §14.3). Nothing is written unless the
/// result checks out. Returns whether it was written.
pub(super) fn mend_part(
    a: &Assessed,
    covered: &Covered<'_>,
    out: &mut dyn WriteAt,
    engine: &code::Engine,
    done: &Counter,
    cx: &mut dyn Ctx,
) -> Result<bool> {
    if !a.mendable() {
        return Ok(false);
    }
    let head = &a.head;
    let e = a.bad_data.len();
    let rows = a.good_recovery[..e].to_vec();
    let m = match e {
        0 => Vec::new(),
        _ => match code::invert(&rows, &a.bad_data) {
            Ok(m) => m,
            Err(_) => return Ok(false),
        },
    };
    let mut bad = vec![false; head.data_blocks()];
    for &j in &a.bad_data {
        bad[j as usize] = true;
    }
    let b = head.block_size();
    let w = window(b, (2 * e + a.bad_recovery.len()) as u64);
    let plan = Plan {
        a,
        engine,
        rows,
        m,
        good_data: (0..head.data_blocks() as u32)
            .filter(|&j| !bad[j as usize])
            .collect(),
        w,
        windows: b.div_ceil(w),
    };
    let Some(checked) = pass(&plan, covered, None, done, cx)? else {
        return Ok(false);
    };
    // Every block's checksum, as one copy of the checksums holds them, must hash to what the
    // head says: then each mended block is the one written.
    let mut data: Vec<u64> = a.data.iter().map(|s| s.unwrap_or(0)).collect();
    for (&j, &s) in a.bad_data.iter().zip(&checked.data_sums) {
        data[j as usize] = s;
    }
    let mut recovery: Vec<u64> = a.recovery.iter().map(|s| s.unwrap_or(0)).collect();
    for (&i, &s) in a.bad_recovery.iter().zip(&checked.recovery_sums) {
        recovery[i as usize] = s;
    }
    let table = block::table(&data, &recovery);
    if !sums(checksum(&table), head.table_sum) {
        return Ok(false);
    }
    let written = |e: &io::Error| Error::io("writing the mended archive", e);
    match plan.windows {
        // The one window is still in the buffers.
        1 => put(&plan, 0, b as usize, &checked.rebuilt, &checked.acc, out)
            .map_err(|e| written(&e))?,
        _ => {
            if pass(&plan, covered, Some(out), done, cx)?.is_none() {
                return Ok(false);
            }
        }
    }
    write_ends(head, &table, out).map_err(|e| written(&e))?;
    Ok(true)
}

/// One pass over every window of the part: the damaged data blocks rebuilt and the damaged
/// recovery blocks computed again, and with `out`, written. `None` when a block that read
/// before doesn't now, or a rebuilt block can't be the one written.
fn pass(
    plan: &Plan<'_>,
    covered: &Covered<'_>,
    mut out: Option<&mut dyn WriteAt>,
    done: &Counter,
    cx: &mut dyn Ctx,
) -> Result<Option<Pass>> {
    let a = plan.a;
    let head = &a.head;
    let b = head.block_size();
    let (e, q) = (a.bad_data.len(), a.bad_recovery.len());
    let all: Vec<u32> = plan.rows.iter().chain(&a.bad_recovery).copied().collect();
    let w = plan.w;
    let mut data_x: Vec<Xxh3Default> = (0..e).map(|_| Xxh3Default::new()).collect();
    let mut recovery_x: Vec<Xxh3Default> = (0..q).map(|_| Xxh3Default::new()).collect();
    let mut acc = vec![0u8; (e + q) * w as usize];
    let mut rebuilt = vec![0u8; e * w as usize];
    let per_batch = (BATCH_BUDGET / w).clamp(1, plan.good_data.len().max(1) as u64) as usize;
    let mut batch = vec![0u8; per_batch * w as usize];
    let mut wl = 0;
    for win in 0..plan.windows {
        let w0 = win * w;
        wl = (b - w0).min(w) as usize;
        // What is left of the recovery blocks used once the good data blocks are taken out of
        // them, and the damaged recovery blocks, from nothing.
        for (r, &i) in plan.rows.iter().enumerate() {
            let at = head.recovery_at(i as usize) + w0;
            if covered.read(at, &mut acc[r * wl..][..wl]).is_err() {
                return Ok(None);
            }
        }
        acc[e * wl..(e + q) * wl].fill(0);
        if !all.is_empty() {
            for group in plan.good_data.chunks(per_batch) {
                cx.check()?;
                for (x, &j) in group.iter().enumerate() {
                    let dst = &mut batch[x * wl..][..wl];
                    if covered.fill(u64::from(j) * b + w0, dst).is_err() {
                        return Ok(None);
                    }
                }
                done.add((group.len() * wl) as u64);
                let pairs: Vec<(u32, &[u8])> = group
                    .iter()
                    .enumerate()
                    .map(|(x, &j)| (j, &batch[x * wl..][..wl]))
                    .collect();
                let mut outs: Vec<&mut [u8]> = acc[..(e + q) * wl].chunks_mut(wl).collect();
                plan.engine.encode(&all, &pairs, &mut outs);
            }
        }
        if e > 0 {
            let (left, fresh) = acc[..(e + q) * wl].split_at_mut(e * wl);
            let inputs: Vec<&[u8]> = left.chunks(wl).collect();
            let mut outs: Vec<&mut [u8]> = rebuilt[..e * wl].chunks_mut(wl).collect();
            plan.engine.apply(&plan.m, &inputs, &mut outs);
            if q > 0 {
                let pairs: Vec<(u32, &[u8])> = a
                    .bad_data
                    .iter()
                    .zip(rebuilt[..e * wl].chunks(wl))
                    .map(|(&j, s)| (j, s))
                    .collect();
                let mut outs: Vec<&mut [u8]> = fresh.chunks_mut(wl).collect();
                plan.engine.encode(&a.bad_recovery, &pairs, &mut outs);
            }
        }
        // The last data block is padded with zeros, which aren't in the file: a rebuilt one with
        // anything else there isn't the block that was written (blocks taken for good that
        // aren't, as a fuzzer's checksums allow), and the part isn't mended.
        let last = head.data_blocks() as u64 - 1;
        let in_file = head.covered() - last * b;
        for (&j, s) in a.bad_data.iter().zip(rebuilt[..e * wl].chunks(wl)) {
            if u64::from(j) == last
                && w0 + wl as u64 > in_file
                && s[in_file.saturating_sub(w0) as usize..]
                    .iter()
                    .any(|&x| x != 0)
            {
                return Ok(None);
            }
        }
        for (x, s) in data_x.iter_mut().zip(rebuilt[..e * wl].chunks(wl)) {
            x.update(s);
        }
        for (x, s) in recovery_x
            .iter_mut()
            .zip(acc[e * wl..(e + q) * wl].chunks(wl))
        {
            x.update(s);
        }
        if let Some(out) = out.as_deref_mut() {
            put(plan, w0, wl, &rebuilt, &acc[e * wl..], out)
                .map_err(|err| Error::io("writing the mended archive", &err))?;
        }
    }
    // The last window's slices, at the front of the buffers: the batch goes first, so that
    // memory stays within its budget.
    drop(batch);
    rebuilt.truncate(e * wl);
    acc.truncate((e + q) * wl);
    acc.drain(..e * wl);
    Ok(Some(Pass {
        data_sums: data_x.iter().map(Xxh3Default::digest).collect(),
        recovery_sums: recovery_x.iter().map(Xxh3Default::digest).collect(),
        rebuilt,
        acc,
    }))
}

/// Writes one window's rebuilt data slices where their bytes lie in the file (not their
/// padding), and its computed recovery slices.
fn put(
    plan: &Plan<'_>,
    w0: u64,
    wl: usize,
    rebuilt: &[u8],
    fresh: &[u8],
    out: &mut dyn WriteAt,
) -> io::Result<()> {
    let head = &plan.a.head;
    let b = head.block_size();
    for (&j, slice) in plan.a.bad_data.iter().zip(rebuilt.chunks(wl)) {
        let from = u64::from(j) * b + w0;
        let c = from.min(head.covered())..(from + wl as u64).min(head.covered());
        let mut at = 0usize;
        for run in head.runs(c) {
            let len = (run.end - run.start) as usize;
            out.write_all_at(run.start, &slice[at..at + len])?;
            at += len;
        }
    }
    for (&i, slice) in plan.a.bad_recovery.iter().zip(fresh.chunks(wl)) {
        out.write_all_at(head.recovery_at(i as usize) + w0, slice)?;
    }
    Ok(())
}

/// Copies `len` bytes of `src` to `out`, a MiB at a time. A piece that can't be read is read
/// again in sectors of 4 KiB, and those that fail in sectors of 512 bytes; what still can't be
/// read is written as zeros, which mending writes again when its part mends.
pub(super) fn copy(
    src: &dyn ReadAt,
    len: u64,
    out: &mut dyn WriteAt,
    done: &Counter,
    meter: &Meter,
    cx: &mut dyn Ctx,
) -> Result<()> {
    const PIECES: [usize; 3] = [1 << 20, 4 << 10, 512];
    /// Reads `buf` from `at` in pieces of `PIECES[level]`, each that fails in smaller ones.
    fn read(src: &dyn ReadAt, at: u64, buf: &mut [u8], level: usize) {
        if src.read_exact_at(at, buf).is_ok() {
            return;
        }
        match PIECES.get(level + 1) {
            Some(&piece) => {
                for (i, part) in buf.chunks_mut(piece).enumerate() {
                    read(src, at + (i * piece) as u64, part, level + 1);
                }
            }
            None => buf.fill(0),
        }
    }
    let mut buf = vec![0u8; PIECES[0]];
    let mut at = 0u64;
    while at < len {
        cx.check()?;
        cx.progress(&meter.snapshot());
        let take = (len - at).min(PIECES[0] as u64) as usize;
        read(src, at, &mut buf[..take], 0);
        out.write_all_at(at, &buf[..take])
            .map_err(|e| Error::io("writing the mended archive", &e))?;
        done.add(take as u64);
        at += take as u64;
    }
    Ok(())
}
