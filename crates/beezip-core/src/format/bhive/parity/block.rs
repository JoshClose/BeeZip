//! The recovery block (docs/bhive.md §14.2): a head at each end, a copy of the checksums inside
//! each head, and the recovery blocks between them.
//!
//! ```text
//! head                64
//! checksums           8 × (n + k): each data block's, then each recovery block's
//! recovery blocks     k × B
//! checksums, again    8 × (n + k)
//! head, again         64
//! ```
//!
//! A head says everything else: the part it covers, the block's shape, where it starts and the
//! checksum of one copy of the checksums. So either copy finds the block, and either copy of
//! the checksums tells a good block from a damaged one.

use std::ops::Range;

use super::{Amount, MAX_PERCENT, Part, Shape, code};
use crate::format::bhive::layout::{checksum, sums};

/// The block's tag.
pub const TAG: [u8; 4] = *b"BHRC";
/// A head's length.
pub const HEAD_LEN: usize = 64;
/// Code 1: Reed–Solomon over GF(2^16), Cauchy matrix (§14.3).
pub const CODE: u8 = 1;

/// A head that checks out (§14.2).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Head {
    /// What the writer was asked for, in hundredths of a percent; 0 for a size.
    pub amount: u16,
    pub shape: Shape,
    /// The part: from `start` to `end`, less the block.
    pub start: u64,
    pub end: u64,
    /// Where the block starts.
    pub offset: u64,
    /// The checksum of one copy of the checksums.
    pub table_sum: u64,
    /// The head's bytes as they are in the file: mending writes them back as they were.
    pub raw: [u8; HEAD_LEN],
}

fn u32_at(b: &[u8], at: usize) -> u32 {
    u32::from_le_bytes([b[at], b[at + 1], b[at + 2], b[at + 3]])
}

fn u64_at(b: &[u8], at: usize) -> u64 {
    let mut w = [0u8; 8];
    w.copy_from_slice(&b[at..at + 8]);
    u64::from_le_bytes(w)
}

impl Head {
    /// A head for a block not written yet: its checksums and its bytes come with [`Head::seal`].
    pub fn new(amount: Option<Amount>, shape: Shape, start: u64, offset: u64, after: u64) -> Self {
        let amount = match amount {
            Some(Amount::Percent(h)) => h,
            _ => 0,
        };
        let mut head = Self {
            amount,
            shape,
            start,
            end: 0,
            offset,
            table_sum: 0,
            raw: [0; HEAD_LEN],
        };
        head.end = offset + head.block_len() + after;
        head
    }

    /// The head with its table's checksum, and its bytes.
    pub fn seal(mut self, table: &[u8]) -> Self {
        self.table_sum = checksum(table);
        let mut h = [0u8; HEAD_LEN];
        h[..4].copy_from_slice(&TAG);
        h[4] = CODE;
        h[6..8].copy_from_slice(&self.amount.to_le_bytes());
        h[8..12].copy_from_slice(&self.shape.block_size.to_le_bytes());
        h[12..16].copy_from_slice(&self.shape.data_blocks.to_le_bytes());
        h[16..20].copy_from_slice(&self.shape.recovery_blocks.to_le_bytes());
        h[24..32].copy_from_slice(&self.start.to_le_bytes());
        h[32..40].copy_from_slice(&self.end.to_le_bytes());
        h[40..48].copy_from_slice(&self.offset.to_le_bytes());
        h[48..56].copy_from_slice(&self.table_sum.to_le_bytes());
        let sum = checksum(&h[..56]);
        h[56..].copy_from_slice(&sum.to_le_bytes());
        self.raw = h;
        self
    }

    /// The head `h` is, when it checks out on its own: its checksum, tag, code, and fields that
    /// agree with each other. Where it lies is [`Head::at`]'s to check.
    pub fn parse(h: &[u8]) -> Option<Self> {
        let h: &[u8; HEAD_LEN] = h.try_into().ok()?;
        if h[..4] != TAG || h[4] != CODE || !sums(checksum(&h[..56]), u64_at(h, 56)) {
            return None;
        }
        let shape = Shape {
            block_size: u32_at(h, 8),
            data_blocks: u32_at(h, 12),
            recovery_blocks: u32_at(h, 16),
        };
        let head = Self {
            amount: u16::from_le_bytes([h[6], h[7]]),
            shape,
            start: u64_at(h, 24),
            end: u64_at(h, 32),
            offset: u64_at(h, 40),
            table_sum: u64_at(h, 48),
            raw: *h,
        };
        let (b, n, k) = (
            u64::from(shape.block_size),
            u64::from(shape.data_blocks),
            u64::from(shape.recovery_blocks),
        );
        if b == 0 || b % code::CHUNK as u64 != 0 || n == 0 || k == 0 {
            return None;
        }
        if n + k > u64::from(code::MAX_BLOCKS) {
            return None;
        }
        if !(head.start <= head.offset && head.offset < head.end) {
            return None;
        }
        // The block lies within its part, and n is the fewest blocks that hold the rest.
        let block_end = head.offset.checked_add(head.try_len()?)?;
        if block_end > head.end {
            return None;
        }
        let covered = (head.offset - head.start) + (head.end - block_end);
        if covered == 0 || (n - 1) * b >= covered || n * b < covered {
            return None;
        }
        Some(head)
    }

    /// The head `h`, read at `pos`, when it checks out and lies where it says: the first copy at
    /// the block's offset, the second 64 bytes before its end.
    pub fn at(h: &[u8], pos: u64) -> Option<Self> {
        let head = Self::parse(h)?;
        (pos == head.offset || pos == head.block_end() - HEAD_LEN as u64).then_some(head)
    }

    fn try_len(&self) -> Option<u64> {
        let (b, n, k) = (
            u64::from(self.shape.block_size),
            u64::from(self.shape.data_blocks),
            u64::from(self.shape.recovery_blocks),
        );
        // n + k ≤ 65,536 and B < 2^32: no product overflows, the sum only past 2^63.
        (2 * HEAD_LEN as u64 + 16 * (n + k)).checked_add(k * b)
    }

    /// The block's length: 128 + 16 × (n + k) + k × B.
    pub fn block_len(&self) -> u64 {
        self.try_len().unwrap_or(u64::MAX)
    }

    /// One copy of the checksums: 8 × (n + k).
    pub fn table_len(&self) -> u64 {
        8 * (u64::from(self.shape.data_blocks) + u64::from(self.shape.recovery_blocks))
    }

    pub fn block_end(&self) -> u64 {
        self.offset + self.block_len()
    }

    /// The part's bytes before the block.
    pub fn before(&self) -> u64 {
        self.offset - self.start
    }

    /// The part's bytes, less the block: what the data blocks hold, before their padding.
    pub fn covered(&self) -> u64 {
        self.before() + (self.end - self.block_end())
    }

    pub fn block_size(&self) -> u64 {
        u64::from(self.shape.block_size)
    }

    pub fn data_blocks(&self) -> usize {
        self.shape.data_blocks as usize
    }

    pub fn recovery_blocks(&self) -> usize {
        self.shape.recovery_blocks as usize
    }

    /// Where the first copy of the checksums starts; the second is [`Head::table2`].
    pub fn table1(&self) -> u64 {
        self.offset + HEAD_LEN as u64
    }

    pub fn table2(&self) -> u64 {
        self.recovery_at(self.shape.recovery_blocks as usize)
    }

    /// Where recovery block `i` starts.
    pub fn recovery_at(&self, i: usize) -> u64 {
        self.table1() + self.table_len() + i as u64 * self.block_size()
    }

    /// Where the second head starts.
    pub fn tail(&self) -> u64 {
        self.block_end() - HEAD_LEN as u64
    }

    /// The covered bytes of data block `j`, before its padding.
    pub fn data_range(&self, j: usize) -> Range<u64> {
        let b = self.block_size();
        let from = j as u64 * b;
        from.min(self.covered())..(from + b).min(self.covered())
    }

    /// Where the covered bytes `c` lie in the file: one run, or two when they reach across the
    /// block.
    pub fn runs(&self, c: Range<u64>) -> impl Iterator<Item = Range<u64>> {
        let before = self.before();
        let first =
            (c.start < before).then(|| self.start + c.start..self.start + c.end.min(before));
        let after = self.block_end() - before;
        let second = (c.end > before).then(|| after + c.start.max(before)..after + c.end);
        first.into_iter().chain(second)
    }

    /// The part as the public API gives it.
    pub fn part(&self) -> Part {
        Part {
            start: self.start,
            end: self.end,
            offset: self.offset,
            len: self.block_len(),
            amount: (self.amount != 0).then_some(Amount::Percent(self.amount)),
            shape: self.shape,
        }
    }

    /// The amount an edit keeps (docs/bhive.md §14.4): the percentage the head records, or, for
    /// a part written with a size, the share of it its recovery blocks are, rounded up to a
    /// hundredth of a percent.
    pub fn kept_amount(&self) -> Amount {
        if self.amount != 0 {
            return Amount::Percent(self.amount.min(MAX_PERCENT));
        }
        let bytes = u128::from(self.shape.recovery_bytes()) * 10_000;
        let share = bytes.div_ceil(u128::from(self.covered().max(1)));
        Amount::Percent(share.clamp(1, u128::from(MAX_PERCENT)) as u16)
    }
}

/// The checksums as a copy holds them.
pub fn table(data: &[u64], recovery: &[u64]) -> Vec<u8> {
    data.iter()
        .chain(recovery)
        .flat_map(|s| s.to_le_bytes())
        .collect()
}

/// Whether a block whose checksum is `computed` matches an entry. Under a fuzzer an entry of 0
/// matches any block too, so that a fuzzer can make blocks good and reach the mending.
pub fn matches(entry: Option<u64>, computed: u64) -> bool {
    entry.is_some_and(|e| e == computed || (cfg!(fuzzing) && e == 0))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::format::bhive::parity::{Amount, shape};

    #[test]
    fn a_head_round_trips_and_checks_where_it_lies() {
        let s = shape(10_000, Amount::Percent(300));
        let head = Head::new(Some(Amount::Percent(300)), s, 16, 5_000, 5_016).seal(&[1, 2, 3]);
        let parsed = Head::parse(&head.raw).unwrap();
        assert_eq!(parsed, head);
        assert_eq!(parsed.covered(), 4_984 + 5_016);
        assert!(Head::at(&head.raw, head.offset).is_some());
        assert!(Head::at(&head.raw, head.tail()).is_some());
        assert!(Head::at(&head.raw, head.offset + 1).is_none());
        // The checksum catches any change, reserved bytes too.
        for i in 0..HEAD_LEN {
            let mut bad = head.raw;
            bad[i] ^= 1;
            assert!(Head::parse(&bad).is_none(), "byte {i}");
        }
    }

    #[test]
    fn covered_bytes_map_around_the_block() {
        let s = Shape {
            block_size: 64,
            data_blocks: 3,
            recovery_blocks: 1,
        };
        // 100 bytes before the block, 50 after it.
        let head = Head::new(None, s, 0, 100, 50).seal(&[]);
        assert_eq!(head.covered(), 150);
        let after = head.block_end();
        let runs: Vec<_> = head.runs(0..150).collect();
        assert_eq!(runs, vec![0..100, after..after + 50]);
        let runs: Vec<_> = head.runs(64..128).collect();
        assert_eq!(runs, vec![64..100, after..after + 28]);
        let runs: Vec<_> = head.runs(128..150).collect();
        assert_eq!(runs, vec![after + 28..after + 50]);
        assert_eq!(head.data_range(2), 128..150);
    }

    #[test]
    fn a_size_is_kept_as_its_share() {
        let s = shape(1 << 20, Amount::Bytes(100_000));
        let head = Head::new(None, s, 0, (1 << 20) - 48, 48).seal(&[]);
        let Amount::Percent(h) = head.kept_amount() else {
            unreachable!()
        };
        assert!(u64::from(h) * (1 << 20) >= s.recovery_bytes() * 10_000);
        assert!(u64::from(h - 1) * (1 << 20) < s.recovery_bytes() * 10_000);
    }
}
