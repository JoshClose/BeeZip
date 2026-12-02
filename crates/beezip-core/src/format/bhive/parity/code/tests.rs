//! The code against its plain definitions: every kernel the CPU has against them, the engine on
//! random threads, slices, rounds and pieces, and damaged blocks rebuilt up to the limit.

use std::time::Instant;

use super::{engine::Plan, *};

/// A small, fixed random source, so that a failure repeats.
fn bytes(seed: u64, n: usize) -> Vec<u8> {
    Rng(seed).bytes(n)
}

struct Rng(u64);

impl Rng {
    fn next(&mut self) -> u64 {
        self.0 = self.0.wrapping_add(0x9E37_79B9_7F4A_7C15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
        z ^ (z >> 31)
    }

    /// From `lo` to `hi`, both included.
    fn within(&mut self, lo: usize, hi: usize) -> usize {
        lo + (self.next() % (hi - lo + 1) as u64) as usize
    }

    fn bytes(&mut self, n: usize) -> Vec<u8> {
        let mut v = vec![0u8; n];
        for c in v.chunks_mut(8) {
            c.copy_from_slice(&self.next().to_le_bytes()[..c.len()]);
        }
        v
    }

    /// `m` different values below `n`, in no order.
    fn some(&mut self, n: u32, m: usize) -> Vec<u32> {
        let mut all: Vec<u32> = (0..n).collect();
        for i in 0..m {
            let j = self.within(i, n as usize - 1);
            all.swap(i, j);
        }
        all.truncate(m);
        all
    }

    /// A constant, often one of the edges.
    fn constant(&mut self) -> u16 {
        const EDGES: [u16; 6] = [0, 1, 0xFFFF, 2, 0x8000, 0x100B];
        match self.within(0, 3) {
            0 => EDGES[self.within(0, EDGES.len() - 1)],
            _ => self.next() as u16,
        }
    }

    /// Any kernel this CPU has, threads, slices, batches, rounds and pieces, with no floor on the
    /// work a thread takes, so that small blocks still go to several threads.
    fn engine(&mut self) -> Engine {
        let all = Kernel::all();
        Engine {
            plan: Plan {
                kernel: all[self.within(0, all.len() - 1)],
                threads: self.within(1, 8),
                min_range: CHUNK,
                min_work: 0,
                slice: CHUNK * self.within(1, 40),
                batch: self.within(1, 20),
                round: self.within(1, 50),
                pieces: self.within(1, 4),
            },
        }
    }
}

/// The definitions, symbol by symbol.
mod plain {
    use super::super::{coef, mul};

    pub fn mul_add(c: u16, src: &[u8], dst: &mut [u8]) {
        assert_eq!(src.len(), dst.len());
        let chunks = src.as_chunks::<64>().0.iter();
        for (s, d) in chunks.zip(dst.as_chunks_mut::<64>().0) {
            for i in 0..32 {
                let p = mul(c, u16::from(s[i]) | u16::from(s[32 + i]) << 8);
                d[i] ^= p as u8;
                d[32 + i] ^= (p >> 8) as u8;
            }
        }
    }

    pub fn encode(rows: &[u32], data: &[(u32, &[u8])], acc: &mut [Vec<u8>]) {
        for (&i, out) in rows.iter().zip(acc.iter_mut()) {
            for &(j, d) in data {
                mul_add(coef(i, j), d, out);
            }
        }
    }

    pub fn apply(m: &[Vec<u16>], inputs: &[&[u8]], out: &mut [Vec<u8>]) {
        for (row, o) in m.iter().zip(out.iter_mut()) {
            o.fill(0);
            for (&c, input) in row.iter().zip(inputs) {
                mul_add(c, input, o);
            }
        }
    }
}

fn slices(v: &mut [Vec<u8>]) -> Vec<&mut [u8]> {
    v.iter_mut().map(Vec::as_mut_slice).collect()
}

#[test]
fn the_polynomial_is_primitive() {
    let t = tables();
    let mut seen = vec![false; 65_536];
    for &v in &t.exp[..65_535] {
        assert!(!seen[usize::from(v)], "2 has an order below 65,535");
        seen[usize::from(v)] = true;
    }
    assert!(!seen[0]);
}

#[test]
fn products_match_shift_and_add() {
    fn slow(mut a: u32, mut b: u32) -> u16 {
        let mut p = 0u32;
        while b != 0 {
            if b & 1 != 0 {
                p ^= a;
            }
            a <<= 1;
            if a & 0x1_0000 != 0 {
                a ^= POLY;
            }
            b >>= 1;
        }
        p as u16
    }
    let r = bytes(1, 40_000);
    for &[a0, a1, b0, b1] in r.as_chunks::<4>().0 {
        let a = u16::from_le_bytes([a0, a1]);
        let b = u16::from_le_bytes([b0, b1]);
        assert_eq!(mul(a, b), slow(u32::from(a), u32::from(b)));
        if a != 0 {
            assert_eq!(mul(a, inv(a)), 1);
        }
    }
}

#[test]
fn symbols_are_split_by_chunk() {
    // One symbol, 0x0201, at the start of a chunk: bytes 0 and 32.
    let mut src = vec![0u8; 64];
    src[0] = 0x01;
    src[32] = 0x02;
    let mut dst = vec![0u8; 64];
    mul_add(3, &src, &mut dst);
    let p = mul(3, 0x0201);
    assert_eq!((dst[0], dst[32]), (p as u8, (p >> 8) as u8));
    assert!(
        dst.iter()
            .enumerate()
            .all(|(i, &b)| b == 0 || i == 0 || i == 32)
    );
}

#[test]
fn every_kernel_matches_the_definition() {
    let mut rng = Rng(2);
    let all = Kernel::all();
    eprintln!(
        "kernels here: {}",
        all.iter().map(|k| k.name()).collect::<Vec<_>>().join(", ")
    );
    for kernel in all {
        let tl = kernel.table_len();
        for round in 0..300 {
            let (m, j) = (rng.within(1, 11), rng.within(1, 12));
            let len = CHUNK * rng.within(0, 24);
            let (in_at, out_at) = (CHUNK * rng.within(0, 3), CHUNK * rng.within(0, 3));
            // Every edge constant against every length class in the first rounds.
            let cs: Vec<Vec<u16>> = (0..j)
                .map(|_| {
                    (0..m)
                        .map(|_| match round {
                            0 => 0,
                            1 => 1,
                            2 => 0xFFFF,
                            _ => rng.constant(),
                        })
                        .collect()
                })
                .collect();
            // Rows of tables further apart than the outputs need, sometimes.
            let row = (m + rng.within(0, 2)) * tl;
            let mut tabs = rng.bytes(row * j);
            for (jj, cs) in cs.iter().enumerate() {
                for (o, &c) in cs.iter().enumerate() {
                    kernel.table(c, &mut tabs[jj * row + o * tl..]);
                }
            }
            let ins: Vec<Vec<u8>> = (0..j).map(|_| rng.bytes(in_at + len + 128)).collect();
            let outs: Vec<Vec<u8>> = (0..m).map(|_| rng.bytes(out_at + len + 128)).collect();
            let mut want = outs.clone();
            for (o, w) in want.iter_mut().enumerate() {
                for (jj, input) in ins.iter().enumerate() {
                    plain::mul_add(
                        cs[jj][o],
                        &input[in_at..in_at + len],
                        &mut w[out_at..out_at + len],
                    );
                }
            }
            let mut got = outs;
            let refs: Vec<&[u8]> = ins.iter().map(Vec::as_slice).collect();
            kernel.dot(&tabs, row, &refs, in_at, &mut slices(&mut got), out_at, len);
            assert!(
                got == want,
                "{} with {m} outputs, {j} inputs, {len} bytes",
                kernel.name()
            );
        }
    }
}

#[test]
fn mul_add_matches_the_definition() {
    let mut rng = Rng(3);
    for round in 0..200 {
        let len = CHUNK * rng.within(0, 30);
        let c = match round {
            0 => 0,
            1 => 1,
            2 => 0xFFFF,
            _ => rng.constant(),
        };
        let src = rng.bytes(len);
        let mut want = rng.bytes(len);
        let mut got = want.clone();
        plain::mul_add(c, &src, &mut want);
        mul_add(c, &src, &mut got);
        assert_eq!(got, want, "{c:#06x}, {len} bytes");
    }
}

#[test]
fn the_engine_matches_the_definitions() {
    let mut rng = Rng(4);
    for _ in 0..150 {
        let engine = rng.engine();
        let (n, k) = (rng.within(1, 40), rng.within(1, 20));
        let b = CHUNK * rng.within(1, 40);
        let what = format!("n {n}, k {k}, B {b}, {engine:?}");
        // Any recovery rows and data blocks, in any order, into recovery slices already holding
        // something.
        let rows = rng.some(130, k);
        let js = rng.some(60_000, n);
        let data: Vec<Vec<u8>> = (0..n).map(|_| rng.bytes(b)).collect();
        let pairs: Vec<(u32, &[u8])> = js
            .iter()
            .copied()
            .zip(data.iter().map(Vec::as_slice))
            .collect();
        let acc: Vec<Vec<u8>> = (0..k).map(|_| rng.bytes(b)).collect();
        let mut want = acc.clone();
        plain::encode(&rows, &pairs, &mut want);
        let mut got = acc;
        engine.encode(&rows, &pairs, &mut slices(&mut got));
        assert!(got == want, "encode: {what}");

        // A matrix with zeros, and rows that don't all reach every input.
        let m: Vec<Vec<u16>> = (0..k)
            .map(|_| {
                let w = if rng.within(0, 3) == 0 {
                    rng.within(0, n + 2)
                } else {
                    n
                };
                (0..w).map(|_| rng.constant()).collect()
            })
            .collect();
        let inputs: Vec<&[u8]> = data.iter().map(Vec::as_slice).collect();
        let garbage: Vec<Vec<u8>> = (0..k).map(|_| rng.bytes(b)).collect();
        let mut want = garbage.clone();
        plain::apply(&m, &inputs, &mut want);
        let mut got = garbage;
        engine.apply(&m, &inputs, &mut slices(&mut got));
        assert!(got == want, "apply: {what}");
    }
}

#[test]
fn nothing_to_add_still_zeroes_for_apply() {
    let mut out = vec![bytes(5, 128), bytes(6, 64)];
    apply(&[vec![], vec![7]], &[], &mut slices(&mut out));
    assert!(out.iter().all(|o| o.iter().all(|&b| b == 0)));
    let mut acc = vec![bytes(5, 128)];
    let before = acc.clone();
    encode(&[0], &[], &mut slices(&mut acc));
    assert_eq!(acc, before);
}

#[test]
fn the_closed_form_inverse_is_elimination_s() {
    let mut rng = Rng(5);
    for round in 0..80 {
        let e = if round < 4 { 128 } else { rng.within(0, 40) };
        let rows = rng.some(200, e);
        let cols = rng.some(60_000, e);
        let m = invert(&rows, &cols).unwrap();
        assert_eq!(m, eliminate(&rows, &cols).unwrap(), "e {e}");
        // m × A = I.
        for (c, mc) in m.iter().enumerate().take(12) {
            for (c2, &j) in cols.iter().enumerate() {
                let s = mc
                    .iter()
                    .zip(&rows)
                    .fold(0, |s, (&v, &i)| s ^ mul(v, coef(i, j)));
                assert_eq!(s, u16::from(c == c2));
            }
        }
    }
    // Rows or columns twice, and too few rows, are no system to solve.
    assert!(invert(&[3, 3], &[0, 1]).is_err());
    assert!(invert(&[0, 1], &[9, 9]).is_err());
    assert!(invert(&[0, 1], &[4, 5, 6]).is_err());
    assert_eq!(invert(&[], &[]).unwrap(), Vec::<Vec<u16>>::new());
}

/// Encodes `data` into `k` recovery blocks, damages the data blocks `damaged` and the recovery
/// blocks `lost`, and rebuilds the data blocks from the first good recovery blocks. Whether the
/// recovery blocks left were enough.
fn mend(engine: &Engine, data: &[Vec<u8>], k: u32, damaged: &[u32], lost: &[u32]) -> bool {
    let b = data[0].len();
    let mut rec = vec![vec![0u8; b]; k as usize];
    let pairs: Vec<(u32, &[u8])> = (0u32..).zip(data.iter().map(Vec::as_slice)).collect();
    engine.encode(&(0..k).collect::<Vec<_>>(), &pairs, &mut slices(&mut rec));
    let good: Vec<u32> = (0..k).filter(|i| !lost.contains(i)).collect();
    if good.len() < damaged.len() {
        assert!(invert(&good, damaged).is_err());
        return false;
    }
    let rows = &good[..damaged.len()];
    // What is left of the chosen recovery blocks once the good data blocks are taken out.
    let mut left: Vec<Vec<u8>> = rows.iter().map(|&i| rec[i as usize].clone()).collect();
    let whole: Vec<(u32, &[u8])> = pairs
        .iter()
        .filter(|(j, _)| !damaged.contains(j))
        .copied()
        .collect();
    engine.encode(rows, &whole, &mut slices(&mut left));
    let m = invert(rows, damaged).unwrap();
    let mut rebuilt = vec![vec![0xAAu8; b]; damaged.len()];
    let inputs: Vec<&[u8]> = left.iter().map(Vec::as_slice).collect();
    engine.apply(&m, &inputs, &mut slices(&mut rebuilt));
    for (r, &j) in rebuilt.iter().zip(damaged) {
        assert!(
            *r == data[j as usize],
            "data block {j} of {}, k {k}",
            data.len()
        );
    }
    true
}

#[test]
fn damaged_blocks_come_back() {
    let plain = Engine::new(1);
    let data =
        |n: u32, b: usize| -> Vec<Vec<u8>> { (0..n).map(|j| bytes(u64::from(j) + 7, b)).collect() };
    assert!(mend(&plain, &data(1, 64), 1, &[0], &[]));
    assert!(mend(&plain, &data(10, 128), 4, &[0, 3, 9, 5], &[]));
    assert!(mend(
        &plain,
        &data(37, 192),
        8,
        &[36],
        &[0, 1, 2, 3, 4, 5, 6]
    ));
    assert!(mend(
        &plain,
        &data(200, 64),
        16,
        &[1, 2, 3, 50, 199],
        &[3, 9]
    ));

    let mut rng = Rng(6);
    for _ in 0..120 {
        let engine = rng.engine();
        let n = rng.within(1, 60) as u32;
        let k = rng.within(1, 20) as u32;
        let b = CHUNK * rng.within(1, 16);
        let data: Vec<Vec<u8>> = (0..n).map(|_| rng.bytes(b)).collect();
        let lost = rng.within(0, k as usize);
        let lost = rng.some(k, lost);
        let limit = (k as usize - lost.len()).min(n as usize);
        // Within the limit, at it, and one past it.
        let some = rng.within(0, limit);
        assert!(mend(&engine, &data, k, &rng.some(n, some), &lost));
        assert!(mend(&engine, &data, k, &rng.some(n, limit), &lost));
        if limit < n as usize {
            assert!(!mend(&engine, &data, k, &rng.some(n, limit + 1), &lost));
        }
    }
}

#[test]
fn the_last_blocks_the_field_allows_still_meet_nothing() {
    // n + k = 65,536: the closest x and y are 65,535 − (k − 1) and n − 1, one apart.
    let (n, k) = (65_520u32, 16u32);
    assert_ne!(0xFFFF - (k - 1), n - 1);
    let _ = coef(k - 1, n - 1);

    let mut rng = Rng(7);
    let data: Vec<Vec<u8>> = (0..n).map(|_| rng.bytes(CHUNK)).collect();
    let pairs: Vec<(u32, &[u8])> = (0u32..).zip(data.iter().map(Vec::as_slice)).collect();
    let mut rec = vec![vec![0u8; CHUNK]; k as usize];
    encode(&(0..k).collect::<Vec<_>>(), &pairs, &mut slices(&mut rec));
    // The first and last symbols of the first and last recovery blocks, by the definition.
    for i in [0, k - 1] {
        for s in [0, 31] {
            let want = data.iter().zip(0u32..).fold(0, |a, (d, j)| {
                a ^ mul(coef(i, j), u16::from(d[s]) | u16::from(d[32 + s]) << 8)
            });
            let r = &rec[i as usize];
            assert_eq!(u16::from(r[s]) | u16::from(r[32 + s]) << 8, want);
        }
    }
    // Both ends and the middle, and as many more as there are recovery blocks; then one more.
    let mut damaged = vec![0, 1, n / 2, n - 2, n - 1];
    let more: Vec<u32> = rng
        .some(n, 40)
        .into_iter()
        .filter(|j| !damaged.contains(j))
        .take(11)
        .collect();
    damaged.extend(more);
    let all = Engine::new(0);
    assert!(mend(&all, &data, k, &damaged, &[]));
    damaged.push((2..n - 2).find(|j| !damaged.contains(j)).unwrap());
    assert!(!mend(&all, &data, k, &damaged, &[]));
}

#[test]
#[should_panic]
fn a_thread_that_panics_stops_the_others() {
    // Recovery block 0 and data block 65,535 meet: making their table panics in one thread,
    // and the others, waiting for it, must panic too rather than wait for ever.
    let mut engine = Engine::new(4);
    engine.plan.min_range = CHUNK;
    engine.plan.min_work = 0;
    engine.plan.round = 4;
    let d = vec![0u8; 4 * CHUNK];
    let data: Vec<(u32, &[u8])> = (65_532..65_536).map(|j| (j, d.as_slice())).collect();
    let mut acc = vec![vec![0u8; 4 * CHUNK]];
    engine.encode(&[0], &data, &mut slices(&mut acc));
}

/// GB/s of archive for each kernel, at k = 128 and 3 % of 256 MiB (docs/M17.md S2):
/// `cargo test --release -p beezip-core -- --ignored --nocapture recovery_throughput`.
#[test]
#[ignore = "a measurement, in release"]
fn recovery_throughput() {
    let size = 256usize << 20;
    let k = 128u32;
    let b = (size * 3 / 100 / k as usize).next_multiple_of(CHUNK);
    let n = size.div_ceil(b);
    let mut all = Rng(8).bytes(n * b);
    all[size..].fill(0);
    let pairs: Vec<(u32, &[u8])> = (0u32..).zip(all.chunks_exact(b)).collect();
    let rows: Vec<u32> = (0..k).collect();
    let mut rec = vec![vec![0u8; b]; k as usize];
    println!("{} MiB, k {k}, B {b}, n {n}", size >> 20);
    let mut first: Option<Vec<Vec<u8>>> = None;
    for kernel in Kernel::all() {
        let threads = [0u32, 1];
        for &t in if kernel == Kernel::best() {
            &threads[..]
        } else {
            &threads[..1]
        } {
            let engine = Engine::new(t).with_kernel(kernel);
            let mut best = f64::MAX;
            for _ in 0..3 {
                rec.iter_mut().for_each(|r| r.fill(0));
                let start = Instant::now();
                engine.encode(&rows, &pairs, &mut slices(&mut rec));
                best = best.min(start.elapsed().as_secs_f64());
            }
            let threads = if t == 0 {
                "all threads".to_owned()
            } else {
                format!("{t} thread")
            };
            println!(
                "{:>12}, {threads:>11}: {:6.2} GB/s ({:.1} ms)",
                kernel.name(),
                size as f64 / best / 1e9,
                best * 1e3
            );
            match &first {
                None => first = Some(rec.clone()),
                Some(f) => assert!(*f == rec, "{} gave other bytes", kernel.name()),
            }
        }
    }
    // The same with the data blocks in calls of 48 MiB, as a writer that reads them back in
    // batches gives them: each call makes its own tables and starts its own threads.
    let per = (48 << 20) / b;
    let mut best = f64::MAX;
    for _ in 0..3 {
        rec.iter_mut().for_each(|r| r.fill(0));
        let start = Instant::now();
        for batch in pairs.chunks(per) {
            encode(&rows, batch, &mut slices(&mut rec));
        }
        best = best.min(start.elapsed().as_secs_f64());
    }
    println!(
        "{:>12}, in 48 MiB calls: {:6.2} GB/s",
        Kernel::best().name(),
        size as f64 / best / 1e9
    );
    assert!(first.as_ref() == Some(&rec));
    // Mending as many data blocks as there are recovery blocks.
    let damaged: Vec<u32> = (0..k).map(|i| i * (n as u32 / k)).collect();
    let start = Instant::now();
    let mut left = rec.clone();
    let whole: Vec<(u32, &[u8])> = pairs
        .iter()
        .filter(|(j, _)| !damaged.contains(j))
        .copied()
        .collect();
    encode(&rows, &whole, &mut slices(&mut left));
    let m = invert(&rows, &damaged).unwrap();
    let mut rebuilt = vec![vec![0u8; b]; k as usize];
    let inputs: Vec<&[u8]> = left.iter().map(Vec::as_slice).collect();
    apply(&m, &inputs, &mut slices(&mut rebuilt));
    println!(
        "mending {k} blocks: {:.1} ms",
        start.elapsed().as_secs_f64() * 1e3
    );
    for (r, &j) in rebuilt.iter().zip(&damaged) {
        assert!(*r == pairs[j as usize].1);
    }
}
