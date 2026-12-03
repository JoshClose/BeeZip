//! The disk budget (docs/M18.md §3.5, decision 7). A file read is a full file on disk until
//! the folder closes (S3). Past the budget, 10 % of the disk's free space when the folder
//! opened and at least 2 GiB, the files read longest ago that nothing has open go back to
//! placeholders (`PrjDeleteFile`), and are decoded again if read again.

use std::collections::HashMap;

/// The smallest budget: 2 GiB.
pub const MIN_LIMIT: u64 = 2 << 30;

/// The budget for a disk with `free` bytes free.
pub fn limit(free: u64) -> u64 {
    (free / 10).max(MIN_LIMIT)
}

#[derive(Debug, Clone, Copy, Default)]
struct Held {
    /// Bytes on disk; 0 until its data has been written.
    size: u64,
    /// When it was last read or opened, on the budget's own clock.
    last: u64,
    /// Handles open on it, as ProjFS's notifications count them.
    open: u32,
}

/// The files of one folder on disk, by tree node.
#[derive(Debug, Clone)]
pub struct Budget {
    limit: u64,
    used: u64,
    clock: u64,
    files: HashMap<usize, Held>,
}

impl Budget {
    pub fn new(limit: u64) -> Self {
        Self {
            limit,
            used: 0,
            clock: 0,
            files: HashMap::new(),
        }
    }

    pub fn limit(&self) -> u64 {
        self.limit
    }

    /// Bytes of files read that are on disk now.
    pub fn used(&self) -> u64 {
        self.used
    }

    fn tick(&mut self) -> u64 {
        self.clock += 1;
        self.clock
    }

    /// `node`'s data, `size` bytes, has been written to disk.
    pub fn hydrated(&mut self, node: usize, size: u64) {
        let now = self.tick();
        let held = self.files.entry(node).or_default();
        if held.size == 0 {
            self.used += size;
            held.size = size;
        }
        held.last = now;
    }

    /// A handle was opened on `node`.
    pub fn opened(&mut self, node: usize) {
        let now = self.tick();
        let held = self.files.entry(node).or_default();
        held.open += 1;
        held.last = now;
    }

    /// A handle on `node` was closed.
    pub fn closed(&mut self, node: usize) {
        if let Some(held) = self.files.get_mut(&node) {
            held.open = held.open.saturating_sub(1);
            if held.open == 0 && held.size == 0 {
                self.files.remove(&node);
            }
        }
    }

    /// `node` is no longer on disk: deleted (by antimalware) or turned back into a placeholder.
    pub fn forget(&mut self, node: usize) {
        if let Some(held) = self.files.remove(&node) {
            self.used -= held.size;
        }
    }

    pub fn over(&self) -> bool {
        self.used > self.limit
    }

    /// The files to turn back into placeholders, oldest first, until what stays fits: only
    /// files nothing has open. They are forgotten; [`Budget::kept`] puts back one that couldn't
    /// be turned back.
    pub fn evictions(&mut self) -> Vec<(usize, u64)> {
        if !self.over() {
            return Vec::new();
        }
        let mut idle: Vec<(usize, Held)> = self
            .files
            .iter()
            .filter(|(_, h)| h.open == 0 && h.size > 0)
            .map(|(&n, &h)| (n, h))
            .collect();
        idle.sort_by_key(|(n, h)| (h.last, *n));
        let mut out = Vec::new();
        for (n, h) in idle {
            if !self.over() {
                break;
            }
            self.forget(n);
            out.push((n, h.size));
        }
        out
    }

    /// `node` couldn't be turned back into a placeholder (something had it open after all): it
    /// stays on disk, as if just read.
    pub fn kept(&mut self, node: usize, size: u64) {
        self.hydrated(node, size);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_limit_is_a_tenth_of_free_space_and_at_least_2_gib() {
        assert_eq!(limit(0), MIN_LIMIT);
        assert_eq!(limit(10 << 30), MIN_LIMIT);
        assert_eq!(limit(500 << 30), 50 << 30);
    }

    #[test]
    fn the_oldest_files_nothing_has_open_go_first() {
        let mut b = Budget::new(100);
        b.hydrated(1, 40);
        b.hydrated(2, 40);
        b.hydrated(3, 40);
        assert_eq!(b.used(), 120);
        assert!(b.over());
        // 1 is open, so 2 goes, the oldest of the rest.
        b.opened(1);
        assert_eq!(b.evictions(), [(2, 40)]);
        assert_eq!(b.used(), 80);
        assert!(!b.over());
        assert!(b.evictions().is_empty());

        // Read again: counted again.
        b.hydrated(2, 40);
        b.hydrated(4, 40);
        // 1 open; 3 is the oldest idle, then 2.
        assert_eq!(b.evictions(), [(3, 40), (2, 40)]);
        assert_eq!(b.used(), 80);
        b.closed(1);
        b.hydrated(5, 50);
        assert_eq!(b.evictions(), [(1, 40)]);
    }

    #[test]
    fn a_file_read_twice_counts_once_and_one_kept_comes_back() {
        let mut b = Budget::new(10);
        b.hydrated(1, 8);
        b.hydrated(1, 8);
        assert_eq!(b.used(), 8);
        b.hydrated(2, 8);
        let gone = b.evictions();
        assert_eq!(gone, [(1, 8)]);
        b.kept(1, 8);
        assert_eq!(b.used(), 16);
        b.forget(1);
        b.forget(1);
        assert_eq!(b.used(), 8);
    }

    #[test]
    fn opening_without_reading_holds_nothing() {
        let mut b = Budget::new(10);
        b.opened(7);
        b.closed(7);
        b.closed(7);
        assert_eq!(b.used(), 0);
        assert!(b.files.is_empty());
    }
}
