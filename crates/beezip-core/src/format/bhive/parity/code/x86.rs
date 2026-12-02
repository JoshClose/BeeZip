//! The x86-64 kernels of `kernel.rs`, each for a few outputs (its `M`) at once.
//!
//! - **They only run with a [`Has`],** which only [`detect`] makes, once the CPU was found to
//!   have their instructions: that is what makes calling them sound.
//! - **Every load and store lies in a slice checked here:** each output's range when a call
//!   starts, each input's range and each input's tables once a chunk.

use std::arch::x86_64::*;

use super::CHUNK;

/// The instructions a kernel uses.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(super) enum Isa {
    GfniAvx512,
    GfniAvx2,
    Avx2,
    Ssse3,
}

/// Instructions this CPU has: only [`detect`] makes one.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(super) struct Has(Isa);

impl Has {
    pub(super) fn isa(self) -> Isa {
        self.0
    }
}

/// The kernels this CPU has, fastest first.
pub(super) fn detect() -> Vec<Has> {
    let gfni = is_x86_feature_detected!("gfni");
    [
        (Isa::GfniAvx512, gfni && is_x86_feature_detected!("avx512f")),
        (Isa::GfniAvx2, gfni && is_x86_feature_detected!("avx2")),
        (Isa::Avx2, is_x86_feature_detected!("avx2")),
        (Isa::Ssse3, is_x86_feature_detected!("ssse3")),
    ]
    .into_iter()
    .filter_map(|(isa, here)| here.then_some(Has(isa)))
    .collect()
}

/// `has`'s kernel, for as many outputs as `outs` has: 1, 2 or 4, or 8 for GFNI with AVX-512.
#[allow(clippy::too_many_arguments)]
pub(super) fn dot(
    has: Has,
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    outs: &mut [&mut [u8]],
    out_at: usize,
    len: usize,
) {
    macro_rules! with {
        ($kernel:ident, $m:literal) => {
            // SAFETY: `has` comes from `detect`, which found the CPU has the instructions.
            unsafe { $kernel::<$m>(tabs, row, ins, in_at, outs, out_at, len) }
        };
    }
    match (has.0, outs.len()) {
        (Isa::GfniAvx512, 8) => with!(gfni_avx512_n, 8),
        (Isa::GfniAvx512, 4) => with!(gfni_avx512_n, 4),
        (Isa::GfniAvx512, 2) => with!(gfni_avx512_n, 2),
        (Isa::GfniAvx512, 1) => with!(gfni_avx512_n, 1),
        (Isa::GfniAvx2, 4) => with!(gfni_avx2_n, 4),
        (Isa::GfniAvx2, 2) => with!(gfni_avx2_n, 2),
        (Isa::GfniAvx2, 1) => with!(gfni_avx2_n, 1),
        (Isa::Avx2, 4) => with!(avx2_n, 4),
        (Isa::Avx2, 2) => with!(avx2_n, 2),
        (Isa::Avx2, 1) => with!(avx2_n, 1),
        (Isa::Ssse3, 4) => with!(ssse3_n, 4),
        (Isa::Ssse3, 2) => with!(ssse3_n, 2),
        (Isa::Ssse3, 1) => with!(ssse3_n, 1),
        (isa, m) => unreachable!("{isa:?} with {m} outputs at once"),
    }
}

/// Where each output's range starts, checked to hold `len` bytes, whole chunks: the loops below
/// read and write every chunk up to `len`.
fn starts<const M: usize>(outs: &mut [&mut [u8]], at: usize, len: usize) -> [*mut u8; M] {
    assert_eq!(len % CHUNK, 0, "a slice that isn't whole chunks");
    std::array::from_fn(|o| outs[o][at..at + len].as_mut_ptr())
}

/// PSHUFB, 16 symbols at a time: a chunk is two halves of 16 low bytes, each with its 16 high
/// bytes 32 bytes on.
#[target_feature(enable = "ssse3")]
fn ssse3_n<const M: usize>(
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    outs: &mut [&mut [u8]],
    out_at: usize,
    len: usize,
) {
    let out = starts::<M>(outs, out_at, len);
    let mask = _mm_set1_epi8(0x0F);
    for c in (0..len).step_by(CHUNK) {
        for at in [c, c + 16] {
            let mut lo = [_mm_setzero_si128(); M];
            let mut hi = [_mm_setzero_si128(); M];
            for o in 0..M {
                // SAFETY: `at + 48 ≤ len`, and each output holds `len` bytes from `out[o]`.
                unsafe {
                    lo[o] = _mm_loadu_si128(out[o].add(at).cast());
                    hi[o] = _mm_loadu_si128(out[o].add(at + 32).cast());
                }
            }
            for (j, input) in ins.iter().enumerate() {
                let s = &input[in_at + at..in_at + at + 48];
                let t = &tabs[j * row..][..M * 128];
                // SAFETY: `s` is 48 bytes.
                let (a, b) = unsafe {
                    (
                        _mm_loadu_si128(s.as_ptr().cast()),
                        _mm_loadu_si128(s.as_ptr().add(32).cast()),
                    )
                };
                let n = [
                    _mm_and_si128(a, mask),
                    _mm_and_si128(_mm_srli_epi64::<4>(a), mask),
                    _mm_and_si128(b, mask),
                    _mm_and_si128(_mm_srli_epi64::<4>(b), mask),
                ];
                for o in 0..M {
                    let mut q = [mask; 8];
                    for (i, q) in q.iter_mut().enumerate() {
                        // SAFETY: `t` holds `M` tables of 128 bytes.
                        *q = unsafe { _mm_loadu_si128(t.as_ptr().add(128 * o + 16 * i).cast()) };
                    }
                    let l = _mm_xor_si128(
                        _mm_xor_si128(_mm_shuffle_epi8(q[0], n[0]), _mm_shuffle_epi8(q[1], n[1])),
                        _mm_xor_si128(_mm_shuffle_epi8(q[2], n[2]), _mm_shuffle_epi8(q[3], n[3])),
                    );
                    let h = _mm_xor_si128(
                        _mm_xor_si128(_mm_shuffle_epi8(q[4], n[0]), _mm_shuffle_epi8(q[5], n[1])),
                        _mm_xor_si128(_mm_shuffle_epi8(q[6], n[2]), _mm_shuffle_epi8(q[7], n[3])),
                    );
                    lo[o] = _mm_xor_si128(lo[o], l);
                    hi[o] = _mm_xor_si128(hi[o], h);
                }
            }
            for o in 0..M {
                // SAFETY: as the loads.
                unsafe {
                    _mm_storeu_si128(out[o].add(at).cast(), lo[o]);
                    _mm_storeu_si128(out[o].add(at + 32).cast(), hi[o]);
                }
            }
        }
    }
}

/// PSHUFB, a chunk at a time: its 32 low bytes in one register and its 32 high bytes in another.
#[target_feature(enable = "avx2")]
fn avx2_n<const M: usize>(
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    outs: &mut [&mut [u8]],
    out_at: usize,
    len: usize,
) {
    let out = starts::<M>(outs, out_at, len);
    let mask = _mm256_set1_epi8(0x0F);
    for c in (0..len).step_by(CHUNK) {
        let mut lo = [_mm256_setzero_si256(); M];
        let mut hi = [_mm256_setzero_si256(); M];
        for o in 0..M {
            // SAFETY: `c + 64 ≤ len`, and each output holds `len` bytes from `out[o]`.
            unsafe {
                lo[o] = _mm256_loadu_si256(out[o].add(c).cast());
                hi[o] = _mm256_loadu_si256(out[o].add(c + 32).cast());
            }
        }
        for (j, input) in ins.iter().enumerate() {
            let s = &input[in_at + c..in_at + c + CHUNK];
            let t = &tabs[j * row..][..M * 128];
            // SAFETY: `s` is a chunk.
            let (a, b) = unsafe {
                (
                    _mm256_loadu_si256(s.as_ptr().cast()),
                    _mm256_loadu_si256(s.as_ptr().add(32).cast()),
                )
            };
            let n = [
                _mm256_and_si256(a, mask),
                _mm256_and_si256(_mm256_srli_epi64::<4>(a), mask),
                _mm256_and_si256(b, mask),
                _mm256_and_si256(_mm256_srli_epi64::<4>(b), mask),
            ];
            for o in 0..M {
                let mut q = [mask; 8];
                for (i, q) in q.iter_mut().enumerate() {
                    // SAFETY: `t` holds `M` tables of 128 bytes.
                    *q = _mm256_broadcastsi128_si256(unsafe {
                        _mm_loadu_si128(t.as_ptr().add(128 * o + 16 * i).cast())
                    });
                }
                let l = _mm256_xor_si256(
                    _mm256_xor_si256(
                        _mm256_shuffle_epi8(q[0], n[0]),
                        _mm256_shuffle_epi8(q[1], n[1]),
                    ),
                    _mm256_xor_si256(
                        _mm256_shuffle_epi8(q[2], n[2]),
                        _mm256_shuffle_epi8(q[3], n[3]),
                    ),
                );
                let h = _mm256_xor_si256(
                    _mm256_xor_si256(
                        _mm256_shuffle_epi8(q[4], n[0]),
                        _mm256_shuffle_epi8(q[5], n[1]),
                    ),
                    _mm256_xor_si256(
                        _mm256_shuffle_epi8(q[6], n[2]),
                        _mm256_shuffle_epi8(q[7], n[3]),
                    ),
                );
                lo[o] = _mm256_xor_si256(lo[o], l);
                hi[o] = _mm256_xor_si256(hi[o], h);
            }
        }
        for o in 0..M {
            // SAFETY: as the loads.
            unsafe {
                _mm256_storeu_si256(out[o].add(c).cast(), lo[o]);
                _mm256_storeu_si256(out[o].add(c + 32).cast(), hi[o]);
            }
        }
    }
}

/// The four matrices of the table at `t`.
///
/// # Safety
/// `t` points at 32 readable bytes.
#[inline(always)]
unsafe fn matrices(t: *const u8) -> [i64; 4] {
    let t = t.cast::<i64>();
    // SAFETY: the caller's.
    unsafe {
        [
            t.read_unaligned(),
            t.add(1).read_unaligned(),
            t.add(2).read_unaligned(),
            t.add(3).read_unaligned(),
        ]
    }
}

/// GF2P8AFFINEQB, a chunk at a time, its low and high bytes in a register each.
#[target_feature(enable = "gfni,avx2")]
fn gfni_avx2_n<const M: usize>(
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    outs: &mut [&mut [u8]],
    out_at: usize,
    len: usize,
) {
    let out = starts::<M>(outs, out_at, len);
    for c in (0..len).step_by(CHUNK) {
        let mut lo = [_mm256_setzero_si256(); M];
        let mut hi = [_mm256_setzero_si256(); M];
        for o in 0..M {
            // SAFETY: `c + 64 ≤ len`, and each output holds `len` bytes from `out[o]`.
            unsafe {
                lo[o] = _mm256_loadu_si256(out[o].add(c).cast());
                hi[o] = _mm256_loadu_si256(out[o].add(c + 32).cast());
            }
        }
        for (j, input) in ins.iter().enumerate() {
            let s = &input[in_at + c..in_at + c + CHUNK];
            let t = &tabs[j * row..][..M * 32];
            // SAFETY: `s` is a chunk.
            let (a, b) = unsafe {
                (
                    _mm256_loadu_si256(s.as_ptr().cast()),
                    _mm256_loadu_si256(s.as_ptr().add(32).cast()),
                )
            };
            for o in 0..M {
                // SAFETY: `t` holds `M` tables of 32 bytes.
                let [ll, lh, hl, hh] = unsafe { matrices(t.as_ptr().add(32 * o)) };
                let l = _mm256_xor_si256(
                    _mm256_gf2p8affine_epi64_epi8::<0>(a, _mm256_set1_epi64x(ll)),
                    _mm256_gf2p8affine_epi64_epi8::<0>(b, _mm256_set1_epi64x(lh)),
                );
                let h = _mm256_xor_si256(
                    _mm256_gf2p8affine_epi64_epi8::<0>(a, _mm256_set1_epi64x(hl)),
                    _mm256_gf2p8affine_epi64_epi8::<0>(b, _mm256_set1_epi64x(hh)),
                );
                lo[o] = _mm256_xor_si256(lo[o], l);
                hi[o] = _mm256_xor_si256(hi[o], h);
            }
        }
        for o in 0..M {
            // SAFETY: as the loads.
            unsafe {
                _mm256_storeu_si256(out[o].add(c).cast(), lo[o]);
                _mm256_storeu_si256(out[o].add(c + 32).cast(), hi[o]);
            }
        }
    }
}

/// GF2P8AFFINEQB, two chunks at a time: one register holds both chunks' low bytes and another
/// their high bytes, so each matrix is one 8-byte broadcast for the whole register.
#[target_feature(enable = "gfni,avx512f")]
fn gfni_avx512_n<const M: usize>(
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    outs: &mut [&mut [u8]],
    out_at: usize,
    len: usize,
) {
    let out = starts::<M>(outs, out_at, len);
    let mut c = 0;
    while c + 2 * CHUNK <= len {
        // SAFETY: both chunks lie in every output's range.
        unsafe { gfni_avx512_step::<M, true>(tabs, row, ins, in_at, &out, c) };
        c += 2 * CHUNK;
    }
    if c < len {
        // SAFETY: the last chunk lies in every output's range.
        unsafe { gfni_avx512_step::<M, false>(tabs, row, ins, in_at, &out, c) };
    }
}

/// Chunks `c` and, when `TWO`, `c + 64` of the call's range: [`gfni_avx512_n`]'s step.
///
/// # Safety
/// The CPU has GFNI and AVX-512; each `out[o]` holds the chunks from `c`.
#[target_feature(enable = "gfni,avx512f")]
#[inline]
unsafe fn gfni_avx512_step<const M: usize, const TWO: bool>(
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    out: &[*mut u8; M],
    c: usize,
) {
    let span = if TWO { 2 * CHUNK } else { CHUNK };
    let zero = _mm512_setzero_si512();
    // Chunks [lo | hi] and [lo' | hi'] to [lo | lo'] and [hi | hi'], and back.
    let pair = |a, b| {
        (
            _mm512_shuffle_i64x2::<0x44>(a, b),
            _mm512_shuffle_i64x2::<0xEE>(a, b),
        )
    };
    let mut lo = [zero; M];
    let mut hi = [zero; M];
    for o in 0..M {
        // SAFETY: each output holds the chunks from `out[o] + c`.
        let (a, b) = unsafe {
            let p = out[o].add(c);
            let b = if TWO {
                _mm512_loadu_si512(p.add(CHUNK).cast())
            } else {
                zero
            };
            (_mm512_loadu_si512(p.cast()), b)
        };
        (lo[o], hi[o]) = pair(a, b);
    }
    for (j, input) in ins.iter().enumerate() {
        let s = &input[in_at + c..in_at + c + span];
        let t = &tabs[j * row..][..M * 32];
        // SAFETY: `s` is `span` bytes.
        let (a, b) = unsafe {
            let b = if TWO {
                _mm512_loadu_si512(s.as_ptr().add(CHUNK).cast())
            } else {
                zero
            };
            (_mm512_loadu_si512(s.as_ptr().cast()), b)
        };
        let (l, h) = pair(a, b);
        for o in 0..M {
            // SAFETY: `t` holds `M` tables of 32 bytes.
            let [ll, lh, hl, hh] = unsafe { matrices(t.as_ptr().add(32 * o)) };
            lo[o] = _mm512_ternarylogic_epi64::<0x96>(
                lo[o],
                _mm512_gf2p8affine_epi64_epi8::<0>(l, _mm512_set1_epi64(ll)),
                _mm512_gf2p8affine_epi64_epi8::<0>(h, _mm512_set1_epi64(lh)),
            );
            hi[o] = _mm512_ternarylogic_epi64::<0x96>(
                hi[o],
                _mm512_gf2p8affine_epi64_epi8::<0>(l, _mm512_set1_epi64(hl)),
                _mm512_gf2p8affine_epi64_epi8::<0>(h, _mm512_set1_epi64(hh)),
            );
        }
    }
    for o in 0..M {
        let (a, b) = pair(lo[o], hi[o]);
        // SAFETY: as the loads.
        unsafe {
            let p = out[o].add(c);
            _mm512_storeu_si512(p.cast(), a);
            if TWO {
                _mm512_storeu_si512(p.add(CHUNK).cast(), b);
            }
        }
    }
}
