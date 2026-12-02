//! Code 1 of docs/bhive.md §14: Reed–Solomon over GF(2^16), with a Cauchy matrix.
//!
//! - **The field:** polynomial x^16 + x^12 + x^3 + x + 1 (`0x1100B`), generator 2.
//! - **Symbols:** blocks are multiples of 64 bytes, and each 64 bytes are 32 symbols: symbol `s`
//!   is byte `s` plus 256 times byte `32 + s` (docs/M17.md S2: faster than little-endian pairs).
//! - **Recovery block `i`** is the sum over data blocks `j` of `d_j / (x_i + y_j)`, with
//!   `x_i = 65,535 − i` and `y_j = j`. The two never meet while `n + k ≤ 65,536`, and every square
//!   part of a Cauchy matrix is invertible: any `e` damaged data blocks come back from any `e`
//!   good recovery blocks.
//!
//! This file is the plain reference. The kernels (SSSE3, AVX2, GFNI, NEON) and the engine that
//! shares the work out between threads give the same bytes through the same functions.

use std::sync::OnceLock;

use crate::{Error, Result};

/// The field's polynomial.
pub const POLY: u32 = 0x1_100B;
/// Data and recovery blocks together, at most.
pub const MAX_BLOCKS: u32 = 65_536;
/// Blocks, and the slices of them that are worked on, are multiples of this.
pub const CHUNK: usize = 64;

struct Tables {
    /// `2^i`, twice over, so that a sum of two logs needs no reduction.
    exp: Vec<u16>,
    /// `log2(v)` for `v` from 1; `log[0]` is never used.
    log: Vec<u16>,
}

fn tables() -> &'static Tables {
    static TABLES: OnceLock<Tables> = OnceLock::new();
    TABLES.get_or_init(|| {
        let mut exp = vec![0u16; 2 * 65_535];
        let mut log = vec![0u16; 65_536];
        let mut x: u32 = 1;
        for i in 0..65_535 {
            exp[i] = x as u16;
            exp[i + 65_535] = x as u16;
            log[x as usize] = i as u16;
            x <<= 1;
            if x & 0x1_0000 != 0 {
                x ^= POLY;
            }
        }
        Tables { exp, log }
    })
}

/// `a × b` in the field.
pub fn mul(a: u16, b: u16) -> u16 {
    if a == 0 || b == 0 {
        return 0;
    }
    let t = tables();
    t.exp[usize::from(t.log[usize::from(a)]) + usize::from(t.log[usize::from(b)])]
}

/// `1 / a`; `a` must not be 0.
pub fn inv(a: u16) -> u16 {
    assert_ne!(a, 0, "0 has no inverse");
    let t = tables();
    t.exp[65_535 - usize::from(t.log[usize::from(a)])]
}

/// The coefficient of data block `j` in recovery block `i`: `1 / (x_i + y_j)`. Needs
/// `i + j < 65,535`, which `n + k ≤ 65,536` makes so.
pub fn coef(i: u32, j: u32) -> u16 {
    debug_assert!(i + j < 65_535, "recovery block {i} and data block {j} meet");
    inv((0xFFFF - i as u16) ^ j as u16)
}

/// Adds `c × src` to `dst`. Both are the same length, a multiple of [`CHUNK`].
pub fn mul_add(c: u16, src: &[u8], dst: &mut [u8]) {
    assert_eq!(src.len(), dst.len(), "slices of different lengths");
    assert_eq!(src.len() % CHUNK, 0, "a slice that isn't whole chunks");
    if c == 0 {
        return;
    }
    let t = tables();
    let lc = usize::from(t.log[usize::from(c)]);
    for (s, d) in src
        .as_chunks::<CHUNK>()
        .0
        .iter()
        .zip(dst.as_chunks_mut::<CHUNK>().0)
    {
        for i in 0..CHUNK / 2 {
            let v = u16::from(s[i]) | (u16::from(s[32 + i]) << 8);
            if v != 0 {
                let p = t.exp[lc + usize::from(t.log[usize::from(v)])];
                d[i] ^= p as u8;
                d[32 + i] ^= (p >> 8) as u8;
            }
        }
    }
}

/// Adds data blocks into recovery blocks: `acc[r] += Σ coef(rows[r], j) × d` over `data`'s
/// `(j, d)`. Every slice is the same window of its block, all the same length, a multiple of
/// [`CHUNK`]. Encoding is this over every data block with `rows` `0..k` and `acc` zeroed;
/// rebuilding uses it to take the good data blocks out of the recovery blocks it uses.
pub fn encode(rows: &[u32], data: &[(u32, &[u8])], acc: &mut [&mut [u8]]) {
    assert_eq!(rows.len(), acc.len(), "a row for each recovery slice");
    for (&i, out) in rows.iter().zip(acc.iter_mut()) {
        for &(j, d) in data {
            mul_add(coef(i, j), d, out);
        }
    }
}

/// The inverse of the square matrix `coef(rows[r], cols[c])`, as `m[c][r]`: what rebuilds data
/// block `cols[c]` from what is left of recovery blocks `rows` once the good data blocks are
/// taken out of them ([`apply`]).
pub fn invert(rows: &[u32], cols: &[u32]) -> Result<Vec<Vec<u16>>> {
    let e = rows.len();
    if cols.len() != e {
        return Err(Error::invalid_args(format!(
            "{e} recovery blocks for {} damaged ones",
            cols.len()
        )));
    }
    // [A | I], reduced to [I | A⁻¹] (Gauss–Jordan), rows of A indexed by `rows`.
    let mut m: Vec<Vec<u16>> = rows
        .iter()
        .enumerate()
        .map(|(r, &i)| {
            let mut row: Vec<u16> = cols.iter().map(|&j| coef(i, j)).collect();
            row.extend((0..e).map(|x| u16::from(x == r)));
            row
        })
        .collect();
    for c in 0..e {
        let p = (c..e).find(|&r| m[r][c] != 0).ok_or_else(|| {
            Error::corrupt("the recovery blocks chosen don't determine the damaged ones")
        })?;
        m.swap(c, p);
        let ic = inv(m[c][c]);
        for v in &mut m[c] {
            *v = mul(ic, *v);
        }
        let pivot = m[c].clone();
        for (r, row) in m.iter_mut().enumerate() {
            let f = row[c];
            if r != c && f != 0 {
                for (v, &w) in row.iter_mut().zip(&pivot) {
                    *v ^= mul(f, w);
                }
            }
        }
    }
    // [I | A⁻¹]: row c of A⁻¹ gives data block cols[c] from what is left of each rows[r].
    Ok(m.into_iter().map(|row| row[e..].to_vec()).collect())
}

/// `out[c] = Σ_r m[c][r] × inputs[r]`, every slice the same length, a multiple of [`CHUNK`].
pub fn apply(m: &[Vec<u16>], inputs: &[&[u8]], out: &mut [&mut [u8]]) {
    assert_eq!(m.len(), out.len(), "a row of the matrix for each output");
    for (row, o) in m.iter().zip(out.iter_mut()) {
        o.fill(0);
        for (&c, input) in row.iter().zip(inputs) {
            mul_add(c, input, o);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A small, fixed random source, so that a failure repeats.
    fn bytes(seed: u64, n: usize) -> Vec<u8> {
        let mut x = seed.wrapping_mul(0x9E37_79B9_7F4A_7C15) | 1;
        (0..n)
            .map(|_| {
                x ^= x << 13;
                x ^= x >> 7;
                x ^= x << 17;
                x as u8
            })
            .collect()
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

    /// Encodes, damages up to `k` data blocks, and rebuilds them from as many recovery blocks.
    fn round_trip(n: u32, k: u32, b: usize, damaged: &[u32], rows: &[u32]) {
        let data: Vec<Vec<u8>> = (0..n).map(|j| bytes(u64::from(j) + 7, b)).collect();
        let mut rec = vec![vec![0u8; b]; k as usize];
        {
            let pairs: Vec<(u32, &[u8])> = data
                .iter()
                .enumerate()
                .map(|(j, d)| (j as u32, d.as_slice()))
                .collect();
            let mut acc: Vec<&mut [u8]> = rec.iter_mut().map(Vec::as_mut_slice).collect();
            encode(&(0..k).collect::<Vec<_>>(), &pairs, &mut acc);
        }
        // What is left of the chosen recovery blocks once the good data blocks are taken out.
        let mut left: Vec<Vec<u8>> = rows.iter().map(|&i| rec[i as usize].clone()).collect();
        {
            let good: Vec<(u32, &[u8])> = data
                .iter()
                .enumerate()
                .filter(|(j, _)| !damaged.contains(&(*j as u32)))
                .map(|(j, d)| (j as u32, d.as_slice()))
                .collect();
            let mut acc: Vec<&mut [u8]> = left.iter_mut().map(Vec::as_mut_slice).collect();
            encode(rows, &good, &mut acc);
        }
        let m = invert(rows, damaged).unwrap();
        let mut rebuilt = vec![vec![0xAAu8; b]; damaged.len()];
        {
            let inputs: Vec<&[u8]> = left.iter().map(Vec::as_slice).collect();
            let mut out: Vec<&mut [u8]> = rebuilt.iter_mut().map(Vec::as_mut_slice).collect();
            apply(&m, &inputs, &mut out);
        }
        for (c, &j) in damaged.iter().enumerate() {
            assert_eq!(rebuilt[c], data[j as usize], "data block {j} of {n}, k {k}");
        }
    }

    #[test]
    fn damaged_blocks_come_back() {
        round_trip(1, 1, 64, &[0], &[0]);
        round_trip(10, 4, 128, &[0, 3, 9, 5], &[3, 1, 0, 2]);
        round_trip(37, 8, 192, &[36], &[7]);
        round_trip(200, 16, 64, &[1, 2, 3, 50, 199], &[0, 4, 8, 12, 15]);
    }

    #[test]
    fn the_last_blocks_the_field_allows_still_meet_nothing() {
        // n + k = 65,536: the closest x and y are 65,535 − (k − 1) and n − 1, one apart.
        let (n, k) = (65_520u32, 16u32);
        assert_ne!(0xFFFF - (k - 1), n - 1);
        let _ = coef(k - 1, n - 1);
    }
}
