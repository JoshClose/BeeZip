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
//! The functions here give the bytes of the plain definitions (the tests hold them), fast:
//!
//! - **Kernels** (`kernel.rs`): the best the CPU has, chosen when the program runs, since BeeZip
//!   ships for any x86-64: GFNI with AVX-512, GFNI with AVX2, AVX2, SSSE3; NEON on ARM64; scalar
//!   otherwise. They keep a few outputs' sums in registers while many inputs go past.
//! - **The engine** (`engine.rs`) shares the bytes of the blocks out between threads, and the
//!   inputs into rounds whose tables the threads make together.

mod engine;
mod kernel;
#[cfg(all(target_arch = "aarch64", target_feature = "neon"))]
#[allow(unsafe_code)]
mod neon;
#[cfg(test)]
mod tests;
#[cfg(target_arch = "x86_64")]
#[allow(unsafe_code)]
mod x86;

use std::sync::OnceLock;

pub use kernel::Kernel;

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

/// Adds `c × src` to `dst`. Both are the same length, a multiple of [`CHUNK`]. On the calling
/// thread, with the fastest kernel.
pub fn mul_add(c: u16, src: &[u8], dst: &mut [u8]) {
    assert_eq!(src.len(), dst.len(), "slices of different lengths");
    assert_eq!(src.len() % CHUNK, 0, "a slice that isn't whole chunks");
    if c == 0 {
        return;
    }
    let kernel = Kernel::best();
    let mut table = [0u8; kernel::MAX_TABLE];
    kernel.table(c, &mut table);
    kernel.dot(&table, 0, &[src], 0, &mut [dst], 0, src.len());
}

/// Adds data blocks into recovery blocks: `acc[r] += Σ coef(rows[r], j) × d` over `data`'s
/// `(j, d)`. Every slice is the same window of its block, all the same length, a multiple of
/// [`CHUNK`]. Encoding is this over every data block with `rows` `0..k` and `acc` zeroed;
/// rebuilding uses it to take the good data blocks out of the recovery blocks it uses.
///
/// On every core: [`Engine::encode`] takes a thread count.
pub fn encode(rows: &[u32], data: &[(u32, &[u8])], acc: &mut [&mut [u8]]) {
    Engine::new(0).encode(rows, data, acc);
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
    let xs: Vec<u16> = rows.iter().map(|&i| 0xFFFF - i as u16).collect();
    let ys: Vec<u16> = cols.iter().map(|&j| j as u16).collect();
    // With every x and y different, the matrix is a Cauchy matrix and its inverse has a closed
    // form, e² steps instead of e³. Otherwise elimination finds what is wrong with it.
    let mut seen = vec![0u64; 65_536 / 64];
    let apart = xs.iter().chain(&ys).all(|&v| {
        let (w, bit) = (usize::from(v / 64), 1u64 << (v % 64));
        let fresh = seen[w] & bit == 0;
        seen[w] |= bit;
        fresh
    });
    if !apart {
        return eliminate(rows, cols);
    }
    debug_assert!(
        rows.iter()
            .all(|&i| cols.iter().all(|&j| u64::from(i) + u64::from(j) < 65_535)),
        "a recovery block and a data block meet"
    );
    Ok(cauchy_inverse(&xs, &ys))
}

/// The inverse of `1 / (xs[r] + ys[c])`, as `m[c][r]`, every x and y different:
/// `m[c][r] = u_c · v_r / (x_r + y_c)`, with `u_c = Π_k (y_c + x_k) / Π_{k≠c} (y_c + y_k)` and
/// `v_r = Π_k (x_r + y_k) / Π_{k≠r} (x_r + x_k)`.
fn cauchy_inverse(xs: &[u16], ys: &[u16]) -> Vec<Vec<u16>> {
    // a's factor: Π_k (a + across_k) / Π_{k≠own} (a + alike_k).
    let factor = |a: u16, own: usize, across: &[u16], alike: &[u16]| {
        let num = across.iter().fold(1, |p, &b| mul(p, a ^ b));
        let den = alike
            .iter()
            .enumerate()
            .filter(|&(k, _)| k != own)
            .fold(1, |p, (_, &b)| mul(p, a ^ b));
        mul(num, inv(den))
    };
    let u: Vec<u16> = ys
        .iter()
        .enumerate()
        .map(|(c, &y)| factor(y, c, xs, ys))
        .collect();
    let v: Vec<u16> = xs
        .iter()
        .enumerate()
        .map(|(r, &x)| factor(x, r, ys, xs))
        .collect();
    ys.iter()
        .zip(&u)
        .map(|(&y, &uc)| {
            xs.iter()
                .zip(&v)
                .map(|(&x, &vr)| mul(mul(uc, vr), inv(x ^ y)))
                .collect()
        })
        .collect()
}

/// [`invert`] by Gauss–Jordan elimination: the plain way, for any rows and columns.
fn eliminate(rows: &[u32], cols: &[u32]) -> Result<Vec<Vec<u16>>> {
    let e = rows.len();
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
///
/// On every core: [`Engine::apply`] takes a thread count.
pub fn apply(m: &[Vec<u16>], inputs: &[&[u8]], out: &mut [&mut [u8]]) {
    Engine::new(0).apply(m, inputs, out);
}

/// How [`encode`] and [`apply`] run: the kernel, and how many threads they may start. The free
/// functions use the fastest kernel on every core; a writer passes its `threads` setting.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Engine {
    plan: engine::Plan,
}

impl Engine {
    /// The fastest kernel, on up to `threads` threads; 0 is one for each logical core. Work
    /// too small to share takes fewer; one thread is the calling thread.
    pub fn new(threads: u32) -> Self {
        static CORES: OnceLock<usize> = OnceLock::new();
        let threads = match threads {
            0 => *CORES.get_or_init(|| crate::codec::resolve_threads(0) as usize),
            n => n as usize,
        };
        Self {
            plan: engine::Plan {
                kernel: Kernel::best(),
                threads,
                min_range: engine::MIN_RANGE,
                min_work: engine::MIN_WORK,
                slice: 0,
                batch: 0,
                round: 0,
                pieces: 0,
            },
        }
    }

    /// The same, with `kernel`.
    pub fn with_kernel(mut self, kernel: Kernel) -> Self {
        self.plan.kernel = kernel;
        self
    }

    pub fn kernel(&self) -> Kernel {
        self.plan.kernel
    }

    /// [`encode`], on this engine.
    pub fn encode(&self, rows: &[u32], data: &[(u32, &[u8])], acc: &mut [&mut [u8]]) {
        assert_eq!(rows.len(), acc.len(), "a row for each recovery slice");
        let inputs: Vec<&[u8]> = data.iter().map(|&(_, d)| d).collect();
        same_lengths(&inputs, acc);
        engine::run(
            &self.plan,
            &inputs,
            acc,
            &|r, j| coef(rows[r], data[j].0),
            false,
        );
    }

    /// [`apply`], on this engine.
    pub fn apply(&self, m: &[Vec<u16>], inputs: &[&[u8]], out: &mut [&mut [u8]]) {
        assert_eq!(m.len(), out.len(), "a row of the matrix for each output");
        same_lengths(inputs, out);
        // A row shorter than the inputs leaves the rest out, as a zip would.
        engine::run(
            &self.plan,
            inputs,
            out,
            &|c, r| m[c].get(r).copied().unwrap_or(0),
            true,
        );
    }
}

/// What [`mul_add`] asks of each pair, asked of them all at once.
fn same_lengths(inputs: &[&[u8]], outputs: &[&mut [u8]]) {
    let Some(len) = outputs.first().map(|o| o.len()) else {
        return;
    };
    if inputs.is_empty() {
        return;
    }
    assert!(
        inputs.iter().all(|s| s.len() == len) && outputs.iter().all(|s| s.len() == len),
        "slices of different lengths"
    );
    assert_eq!(len % CHUNK, 0, "a slice that isn't whole chunks");
}
