//! The ARM64 kernel of `kernel.rs`: the SSSE3 one, with TBL for PSHUFB. Every load and store
//! lies in a slice checked here, as in `x86.rs`.

use std::arch::aarch64::*;

use super::CHUNK;

/// NEON, which this CPU has: only [`detect`] makes one.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(super) struct Has(());

/// NEON is part of every ARM64 target BeeZip builds for (this module is only built where the
/// target has it).
pub(super) fn detect() -> Has {
    Has(())
}

/// The NEON kernel, for as many outputs as `outs` has: 1, 2 or 4.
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
    let Has(()) = has;
    macro_rules! with {
        ($m:literal) => {
            // SAFETY: the target has NEON, as `detect` says.
            unsafe { neon_n::<$m>(tabs, row, ins, in_at, outs, out_at, len) }
        };
    }
    match outs.len() {
        4 => with!(4),
        2 => with!(2),
        1 => with!(1),
        m => unreachable!("NEON with {m} outputs at once"),
    }
}

/// Where each output's range starts, checked to hold `len` bytes, whole chunks: the loops below
/// read and write every chunk up to `len`.
fn starts<const M: usize>(outs: &mut [&mut [u8]], at: usize, len: usize) -> [*mut u8; M] {
    assert_eq!(len % CHUNK, 0, "a slice that isn't whole chunks");
    std::array::from_fn(|o| outs[o][at..at + len].as_mut_ptr())
}

/// TBL, 16 symbols at a time: a chunk is two halves of 16 low bytes, each with its 16 high bytes
/// 32 bytes on.
///
/// # Safety
/// The CPU has NEON. (Unsafe even though every ARM64 target enables NEON, so that the call needs
/// `unsafe` whether or not the compiler counts features a target enables by default.)
#[target_feature(enable = "neon")]
unsafe fn neon_n<const M: usize>(
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    outs: &mut [&mut [u8]],
    out_at: usize,
    len: usize,
) {
    let out = starts::<M>(outs, out_at, len);
    let mask = vdupq_n_u8(0x0F);
    for c in (0..len).step_by(CHUNK) {
        for at in [c, c + 16] {
            let mut lo = [vdupq_n_u8(0); M];
            let mut hi = [vdupq_n_u8(0); M];
            for o in 0..M {
                // SAFETY: `at + 48 ≤ len`, and each output holds `len` bytes from `out[o]`.
                unsafe {
                    lo[o] = vld1q_u8(out[o].add(at));
                    hi[o] = vld1q_u8(out[o].add(at + 32));
                }
            }
            for (j, input) in ins.iter().enumerate() {
                let s = &input[in_at + at..in_at + at + 48];
                let t = &tabs[j * row..][..M * 128];
                // SAFETY: `s` is 48 bytes.
                let (a, b) = unsafe { (vld1q_u8(s.as_ptr()), vld1q_u8(s.as_ptr().add(32))) };
                let n = [
                    vandq_u8(a, mask),
                    vshrq_n_u8::<4>(a),
                    vandq_u8(b, mask),
                    vshrq_n_u8::<4>(b),
                ];
                for o in 0..M {
                    let mut q = [mask; 8];
                    for (i, q) in q.iter_mut().enumerate() {
                        // SAFETY: `t` holds `M` tables of 128 bytes.
                        *q = unsafe { vld1q_u8(t.as_ptr().add(128 * o + 16 * i)) };
                    }
                    let l = veorq_u8(
                        veorq_u8(vqtbl1q_u8(q[0], n[0]), vqtbl1q_u8(q[1], n[1])),
                        veorq_u8(vqtbl1q_u8(q[2], n[2]), vqtbl1q_u8(q[3], n[3])),
                    );
                    let h = veorq_u8(
                        veorq_u8(vqtbl1q_u8(q[4], n[0]), vqtbl1q_u8(q[5], n[1])),
                        veorq_u8(vqtbl1q_u8(q[6], n[2]), vqtbl1q_u8(q[7], n[3])),
                    );
                    lo[o] = veorq_u8(lo[o], l);
                    hi[o] = veorq_u8(hi[o], h);
                }
            }
            for o in 0..M {
                // SAFETY: as the loads.
                unsafe {
                    vst1q_u8(out[o].add(at), lo[o]);
                    vst1q_u8(out[o].add(at + 32), hi[o]);
                }
            }
        }
    }
}
