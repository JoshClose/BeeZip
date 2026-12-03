//! The engine: `out[i] += Σ_j coef(i, j) × in[j]` over whole blocks, on threads.
//!
//! - **The bytes are cut into pieces,** one range of every block each, a few for each thread, so
//!   no two threads write the same bytes and every input byte is read once.
//! - **Inputs go in rounds.** The threads make a round's tables (one for each input and output)
//!   together, then add the round into the pieces. Two rounds' tables are kept, so a round's are
//!   made while the round before is still being added.
//! - **Work is taken, not given:** a thread takes the next part of a round's tables to make, or
//!   the next piece to add the round to, until there are none. Starting a thread can take a
//!   tenth of a millisecond, so the calling thread starts at once, and a thread that starts late
//!   or runs slowly takes less.
//! - **In a piece a thread works a slice at a time:** a batch of inputs into every output, a few
//!   outputs a kernel call, so the batch's slices stay in L1 and the outputs' in L2.

use std::{
    hint,
    sync::{
        Mutex, PoisonError, RwLock,
        atomic::{AtomicBool, AtomicUsize, Ordering},
    },
    thread,
};

use super::{CHUNK, kernel::Kernel};
use crate::threads::Carry;

/// Bytes of every block worked on at a time, by default.
const SLICE: usize = 512;
/// Inputs a kernel call adds, by default; also the inputs whose tables are made at a time.
const BATCH: usize = 16;
/// The tables of a round, at most, by default: `k × inputs × table_len`.
const ROUND_TABLES: usize = 4 << 20;
/// Pieces for each thread, by default.
const PIECES: usize = 2;
/// A thread's range of each block, at least: less, and starting threads costs more than they
/// save.
pub(super) const MIN_RANGE: usize = 1 << 10;
/// Bytes multiplied and added (outputs × inputs × block length) for each thread, at least.
pub(super) const MIN_WORK: u64 = 16 << 20;

/// How a call runs. `slice`, `batch`, `round` and `pieces` left 0 take their defaults.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(super) struct Plan {
    pub kernel: Kernel,
    /// At most: each takes at least `min_range` of every block and `min_work` to do.
    pub threads: usize,
    pub min_range: usize,
    pub min_work: u64,
    pub slice: usize,
    pub batch: usize,
    /// Inputs a round.
    pub round: usize,
    /// Pieces for each thread.
    pub pieces: usize,
}

/// A range of every output.
struct Piece<'a> {
    /// Where the range starts in the blocks.
    at: usize,
    outs: Vec<&'a mut [u8]>,
    /// Zeroed already, or not to be.
    zeroed: bool,
}

/// How far a round has got.
#[derive(Default)]
struct Progress {
    tables_taken: AtomicUsize,
    tables_made: AtomicUsize,
    pieces_taken: AtomicUsize,
    pieces_done: AtomicUsize,
}

/// `outputs[i] += Σ_j coef(i, j) × inputs[j]`, after zeroing the outputs when `zero`. Every
/// input and output is the same length, a multiple of [`CHUNK`].
pub(super) fn run(
    plan: &Plan,
    inputs: &[&[u8]],
    outputs: &mut [&mut [u8]],
    coef: &(dyn Fn(usize, usize) -> u16 + Sync),
    zero: bool,
) {
    let Some(len) = outputs.first().map(|o| o.len()) else {
        return;
    };
    let (k, n) = (outputs.len(), inputs.len());
    if n == 0 || len == 0 {
        if zero {
            outputs.iter_mut().for_each(|o| o.fill(0));
        }
        return;
    }
    debug_assert!(
        inputs
            .iter()
            .map(|i| i.len())
            .chain(outputs.iter().map(|o| o.len()))
            .all(|l| l == len)
    );
    let kernel = plan.kernel;
    let tl = kernel.table_len();
    let row = k * tl;
    let or = |v: usize, default: usize| if v == 0 { default } else { v };
    let threads = threads(plan, len, k, n);
    let slice = or(plan.slice, SLICE).next_multiple_of(CHUNK);
    let batch = or(plan.batch, BATCH);
    let round = or(plan.round, (ROUND_TABLES / row).max(batch)).min(n);
    let batch = batch.min(round);
    let pieces = if threads == 1 {
        1
    } else {
        threads * or(plan.pieces, PIECES)
    };
    let per = (len / CHUNK).div_ceil(pieces) * CHUNK;

    // Each piece's range of every output.
    let mut cut: Vec<Piece> = (0..len.div_ceil(per))
        .map(|p| Piece {
            at: p * per,
            outs: Vec::with_capacity(k),
            zeroed: !zero,
        })
        .collect();
    for o in outputs.iter_mut() {
        let mut rest: &mut [u8] = o;
        for piece in &mut cut {
            let take = per.min(rest.len());
            let (mine, after) = std::mem::take(&mut rest).split_at_mut(take);
            piece.outs.push(mine);
            rest = after;
        }
    }
    let pieces: Vec<Mutex<Piece>> = cut.into_iter().map(Mutex::new).collect();
    // Two rounds' tables, a batch of inputs to a part.
    let tables: [Vec<RwLock<Vec<u8>>>; 2] = [0, 1].map(|_| {
        (0..round.div_ceil(batch))
            .map(|_| RwLock::default())
            .collect()
    });
    let progress: Vec<Progress> = (0..n.div_ceil(round))
        .map(|_| Progress::default())
        .collect();
    let stop = Stop::default();

    let work = || {
        let _stops = stop.on_panic();
        for (r, now) in progress.iter().enumerate() {
            let j0 = r * round;
            let rl = round.min(n - j0);
            let parts = rl.div_ceil(batch);
            let set = &tables[r % 2];
            // That set held round r − 2's tables, done with once every piece has had them.
            if r >= 2 {
                stop.wait(&progress[r - 2].pieces_done, pieces.len());
            }
            loop {
                let p = now.tables_taken.fetch_add(1, Ordering::Relaxed);
                if p >= parts {
                    break;
                }
                let mut part = set[p].write().unwrap_or_else(PoisonError::into_inner);
                part.resize(batch * row, 0);
                let these = p * batch..rl.min((p + 1) * batch);
                for (j, tabs) in these.zip(part.chunks_exact_mut(row)) {
                    for (i, tab) in tabs.chunks_exact_mut(tl).enumerate() {
                        kernel.table(coef(i, j0 + j), tab);
                    }
                }
                drop(part);
                now.tables_made.fetch_add(1, Ordering::Release);
            }
            stop.wait(&now.tables_made, parts);
            let held: Vec<_> = set[..parts]
                .iter()
                .map(|p| p.read().unwrap_or_else(PoisonError::into_inner))
                .collect();
            loop {
                let p = now.pieces_taken.fetch_add(1, Ordering::Relaxed);
                if p >= pieces.len() {
                    break;
                }
                let mut guard = pieces[p].lock().unwrap_or_else(PoisonError::into_inner);
                let piece = &mut *guard;
                if !piece.zeroed {
                    piece.outs.iter_mut().for_each(|o| o.fill(0));
                    piece.zeroed = true;
                }
                let range = piece.outs[0].len();
                for off in (0..range).step_by(slice) {
                    let sl = slice.min(range - off);
                    for (b, tabs) in held.iter().enumerate() {
                        let jb = j0 + b * batch;
                        let ins = &inputs[jb..jb + batch.min(rl - b * batch)];
                        kernel.dot(tabs, row, ins, piece.at + off, &mut piece.outs, off, sl);
                    }
                }
                drop(guard);
                now.pieces_done.fetch_add(1, Ordering::Release);
            }
        }
    };

    if threads == 1 {
        work();
        return;
    }
    let carry = Carry::here();
    thread::scope(|s| {
        let (work, carry) = (&work, &carry);
        // One thread starts the others, so that this one gets to work at once.
        s.spawn(move || {
            let _as = carry.enter();
            for _ in 2..threads {
                s.spawn(move || {
                    let _as = carry.enter();
                    work();
                });
            }
            work();
        });
        work();
    });
}

/// Threads for a call: as many as the plan has, but each with enough to do.
fn threads(plan: &Plan, len: usize, k: usize, n: usize) -> usize {
    let work = (k as u64)
        .saturating_mul(n as u64)
        .saturating_mul(len as u64);
    let by_work = usize::try_from(work / plan.min_work.max(1)).unwrap_or(usize::MAX);
    let by_range = len / plan.min_range.max(CHUNK);
    plan.threads.min(by_range).min(by_work).max(1)
}

/// What the threads of a call wait on: a round's tables made, or a round done. A thread spins a
/// while, since the wait is usually short, then yields. When one panics, the others panic too
/// instead of waiting for it.
#[derive(Default)]
struct Stop(AtomicBool);

/// Stops the others when its thread panics.
struct OnPanic<'a>(&'a Stop);

impl Drop for OnPanic<'_> {
    fn drop(&mut self) {
        if thread::panicking() {
            self.0.0.store(true, Ordering::Release);
        }
    }
}

impl Stop {
    fn on_panic(&self) -> OnPanic<'_> {
        OnPanic(self)
    }

    /// Until `count` reaches `target`.
    fn wait(&self, count: &AtomicUsize, target: usize) {
        let mut spins = 0u32;
        while count.load(Ordering::Acquire) < target {
            assert!(
                !self.0.load(Ordering::Acquire),
                "another thread of the recovery code panicked"
            );
            if spins < 4_000 {
                hint::spin_loop();
                spins += 1;
            } else {
                thread::yield_now();
            }
        }
    }
}
