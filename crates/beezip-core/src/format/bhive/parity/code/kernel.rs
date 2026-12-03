//! The kernels: for a few outputs at a time, `out[o] += Σ_j c(j, o) × in[j]` over a range of
//! whole chunks. Each output's sum stays in registers while the inputs go past, so an output is
//! read and written once for all the inputs of a call rather than once for each.
//!
//! Multiplying by a constant `c` is linear over GF(2), so each kernel works from a table made
//! once for each constant:
//!
//! - **Scalar:** `log c`, for the field's log and exp tables.
//! - **SSSE3, AVX2, NEON:** each of a symbol's four nibbles picks one of 16 products from a
//!   16-byte table (PSHUFB, TBL): `c × v = Σ_q T_q[nibble q of v]`, `T_q[x] = c × (x << 4q)`,
//!   one table for the products' low bytes and one for their high bytes. 128 bytes.
//! - **GFNI:** `c ×` is a 16 × 16 bit matrix, and GF2P8AFFINEQB multiplies bytes by its four
//!   8 × 8 parts: `out_lo = A_ll·lo + A_lh·hi`, `out_hi = A_hl·lo + A_hh·hi`. 32 bytes.

use std::sync::OnceLock;

#[cfg(target_arch = "x86_64")]
use super::x86::Isa;
use super::{CHUNK, Tables, mul, tables};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Kind {
    Scalar,
    #[cfg(target_arch = "x86_64")]
    X86(super::x86::Has),
    #[cfg(all(target_arch = "aarch64", target_feature = "neon"))]
    Neon(super::neon::Has),
}

/// A way to multiply and add that this CPU has. The SIMD ones are only made once the CPU is
/// known to have their instructions (`x86::detect`, `neon::detect`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Kernel(Kind);

/// The longest table any kernel has.
pub(super) const MAX_TABLE: usize = 128;

/// The table of a scalar kernel for 0, which has no log.
const NO_LOG: u16 = 0xFFFF;

impl Kernel {
    /// Every kernel this CPU has, fastest first; scalar, last, is always there.
    pub fn all() -> Vec<Kernel> {
        #[cfg(target_arch = "x86_64")]
        let simd = super::x86::detect().into_iter().map(Kind::X86);
        #[cfg(all(target_arch = "aarch64", target_feature = "neon"))]
        let simd = [Kind::Neon(super::neon::detect())].into_iter();
        #[cfg(not(any(
            target_arch = "x86_64",
            all(target_arch = "aarch64", target_feature = "neon")
        )))]
        let simd = std::iter::empty();
        simd.chain([Kind::Scalar]).map(Kernel).collect()
    }

    /// The fastest kernel this CPU has.
    pub fn best() -> Kernel {
        static BEST: OnceLock<Kernel> = OnceLock::new();
        *BEST.get_or_init(|| Kernel::all()[0])
    }

    pub fn name(self) -> &'static str {
        match self.0 {
            Kind::Scalar => "scalar",
            #[cfg(target_arch = "x86_64")]
            Kind::X86(h) => match h.isa() {
                Isa::GfniAvx512 => "gfni-avx512",
                Isa::GfniAvx2 => "gfni-avx2",
                Isa::Avx2 => "avx2",
                Isa::Ssse3 => "ssse3",
            },
            #[cfg(all(target_arch = "aarch64", target_feature = "neon"))]
            Kind::Neon(_) => "neon",
        }
    }

    /// The bytes of one constant's table.
    pub(super) fn table_len(self) -> usize {
        match self.0 {
            Kind::Scalar => 2,
            #[cfg(target_arch = "x86_64")]
            Kind::X86(h) => match h.isa() {
                Isa::GfniAvx512 | Isa::GfniAvx2 => 32,
                Isa::Avx2 | Isa::Ssse3 => 128,
            },
            #[cfg(all(target_arch = "aarch64", target_feature = "neon"))]
            Kind::Neon(_) => 128,
        }
    }

    /// The most outputs one call of the kernel keeps in registers.
    fn width(self) -> usize {
        // 32 zmm registers hold 8 outputs' sums, two registers each; 16 hold 4.
        #[cfg(target_arch = "x86_64")]
        if let Kind::X86(h) = self.0
            && h.isa() == Isa::GfniAvx512
        {
            return 8;
        }
        4
    }

    /// Writes the table for `c` to `out`, [`Self::table_len`] bytes.
    pub(super) fn table(self, c: u16, out: &mut [u8]) {
        let out = &mut out[..self.table_len()];
        match self.0 {
            Kind::Scalar => {
                let log = if c == 0 {
                    NO_LOG
                } else {
                    tables().log[usize::from(c)]
                };
                out.copy_from_slice(&log.to_le_bytes());
            }
            #[cfg(target_arch = "x86_64")]
            Kind::X86(h) => match h.isa() {
                Isa::GfniAvx512 | Isa::GfniAvx2 => affine(c, out),
                Isa::Avx2 | Isa::Ssse3 => shuffle(c, out),
            },
            #[cfg(all(target_arch = "aarch64", target_feature = "neon"))]
            Kind::Neon(_) => shuffle(c, out),
        }
    }

    /// `outs[o][out_at..][..len] += Σ_j c(j, o) × ins[j][in_at..][..len]`, where the table of
    /// `c(j, o)` lies at `j × row + o × table_len` in `tabs`. `len` is whole chunks.
    #[allow(clippy::too_many_arguments)]
    pub(super) fn dot(
        self,
        tabs: &[u8],
        row: usize,
        ins: &[&[u8]],
        in_at: usize,
        outs: &mut [&mut [u8]],
        out_at: usize,
        len: usize,
    ) {
        assert_eq!(len % CHUNK, 0, "a slice that isn't whole chunks");
        let tl = self.table_len();
        let fits = |at: usize, s: usize| at.checked_add(len).is_some_and(|end| end <= s);
        assert!(
            ins.iter().all(|s| fits(in_at, s.len())) && outs.iter().all(|s| fits(out_at, s.len())),
            "a range past the end of a block"
        );
        if ins.is_empty() || outs.is_empty() || len == 0 {
            return;
        }
        // What the kernels read of `tabs`: for the last input, the tables of every output.
        let need = (ins.len() - 1)
            .checked_mul(row)
            .and_then(|r| r.checked_add(outs.len() * tl));
        assert!(
            need.is_some_and(|need| need <= tabs.len()),
            "fewer tables than inputs and outputs"
        );
        let mut first = 0;
        let mut rest = outs;
        while !rest.is_empty() {
            // 8, 4, 2 or 1 outputs a call, as many as there are, up to the kernel's width.
            let m = 1 << rest.len().min(self.width()).ilog2();
            let (now, later) = std::mem::take(&mut rest).split_at_mut(m);
            let t = &tabs[first * tl..];
            match self.0 {
                Kind::Scalar => scalar(t, row, ins, in_at, now, out_at, len),
                #[cfg(target_arch = "x86_64")]
                Kind::X86(h) => super::x86::dot(h, t, row, ins, in_at, now, out_at, len),
                #[cfg(all(target_arch = "aarch64", target_feature = "neon"))]
                Kind::Neon(h) => super::neon::dot(h, t, row, ins, in_at, now, out_at, len),
            }
            first += m;
            rest = later;
        }
    }
}

/// `c × x^m` for `m` from 0 to 15: what `c` makes of each bit of a symbol.
#[cfg(any(
    target_arch = "x86_64",
    all(target_arch = "aarch64", target_feature = "neon")
))]
fn basis(c: u16) -> [u16; 16] {
    std::array::from_fn(|m| mul(c, 1 << m))
}

/// The PSHUFB tables: `T0lo T1lo T2lo T3lo T0hi T1hi T2hi T3hi`, 16 bytes each.
#[cfg(any(
    target_arch = "x86_64",
    all(target_arch = "aarch64", target_feature = "neon")
))]
fn shuffle(c: u16, out: &mut [u8]) {
    let b = basis(c);
    for q in 0..4 {
        let mut t = [0u16; 16];
        for x in 1..16usize {
            // Each product is one more bit's on top of a product already made.
            t[x] = t[x & (x - 1)] ^ b[4 * q + x.trailing_zeros() as usize];
        }
        for (x, &p) in t.iter().enumerate() {
            out[16 * q + x] = p as u8;
            out[64 + 16 * q + x] = (p >> 8) as u8;
        }
    }
}

/// The GF2P8AFFINEQB matrices `A_ll, A_lh, A_hl, A_hh`, little-endian.
#[cfg(target_arch = "x86_64")]
fn affine(c: u16, out: &mut [u8]) {
    let b = basis(c);
    // rows[r], bit m: bit r of c × x^m. Output bit r is the parity of rows[r] & v.
    let mut rows = [0u16; 16];
    for (m, &v) in b.iter().enumerate() {
        for (r, row) in rows.iter_mut().enumerate() {
            *row |= ((v >> r) & 1) << m;
        }
    }
    // GF2P8AFFINEQB: bit i of a result byte is the parity of matrix byte 7 − i & the input byte.
    let mut m = [0u64; 4];
    for i in 0..8 {
        let at = 8 * (7 - i);
        m[0] |= u64::from(rows[i] & 0xFF) << at;
        m[1] |= u64::from(rows[i] >> 8) << at;
        m[2] |= u64::from(rows[8 + i] & 0xFF) << at;
        m[3] |= u64::from(rows[8 + i] >> 8) << at;
    }
    for (o, v) in out.as_chunks_mut::<8>().0.iter_mut().zip(m) {
        *o = v.to_le_bytes();
    }
}

/// The scalar kernel: the field's tables, symbol by symbol.
fn scalar(
    tabs: &[u8],
    row: usize,
    ins: &[&[u8]],
    in_at: usize,
    outs: &mut [&mut [u8]],
    out_at: usize,
    len: usize,
) {
    let t = tables();
    for (o, out) in outs.iter_mut().enumerate() {
        let out = &mut out[out_at..out_at + len];
        for (j, input) in ins.iter().enumerate() {
            let at = j * row + 2 * o;
            let log = u16::from_le_bytes([tabs[at], tabs[at + 1]]);
            if log != NO_LOG {
                scalar_mul_add(t, usize::from(log), &input[in_at..in_at + len], out);
            }
        }
    }
}

/// `dst += c × src` with `log c`: the plain reference.
pub(super) fn scalar_mul_add(t: &Tables, lc: usize, src: &[u8], dst: &mut [u8]) {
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
