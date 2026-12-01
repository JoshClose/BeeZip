//! A `.bhive`'s versions, file hashes, compacting and repair (docs/M15.md §3–§5; docs/bhive.md
//! §3.3, §6.1, §6.3): the shapes the commands and the app use. M15's PRs fill them in:
//! `m15-append` the versions, cut-short edits, `compact` and `repair`; the file hashes are
//! section 4's (`hashes.rs`). Until then they say an archive has one version and nothing cut
//! short.

use std::path::Path;
use std::time::SystemTime;

use super::read::BhiveReader;
use crate::{Ctx, Error, OpenOptions, Result};

/// One version of a `.bhive`: an index the file has ended with (docs/bhive.md §3.3).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Version {
    /// From 1, the first; the current one's is the count.
    pub number: u32,
    /// When it was written, as section 7 says; `None` for a version without it (the first).
    pub written: Option<SystemTime>,
    /// Its entries.
    pub entries: u64,
    /// Where its index block starts.
    pub index_offset: u64,
    /// The file's length up to the end of its footer.
    pub length: u64,
    /// Its index carries signatures (section 3), checked or not.
    pub signed: bool,
}

/// Where the open version stands in the file's history.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct History {
    /// The version open, from 1.
    pub version: u32,
    /// How many versions the file has.
    pub versions: u32,
    /// Bytes only earlier versions use: what compacting without keeping versions drops.
    pub earlier_bytes: u64,
    /// Bytes after the last complete version, left by an edit cut short; `repair` cuts them.
    pub cut_short: Option<u64>,
}

impl Default for History {
    fn default() -> Self {
        Self {
            version: 1,
            versions: 1,
            earlier_bytes: 0,
            cut_short: None,
        }
    }
}

impl BhiveReader {
    /// Where the open version stands in the file's history.
    pub fn history(&self) -> History {
        History::default()
    }

    /// Every version, the first first, from the chain of section 7 (docs/bhive.md §6.3).
    pub fn versions(&mut self, _cx: &mut dyn Ctx) -> Result<Vec<Version>> {
        Err(Error::unsupported(
            "listing a .bhive's versions isn't built yet",
        ))
    }

    /// The SHA-256 section 4 gives entry `id`'s bytes, when it has one (docs/bhive.md §6.1).
    pub fn sha256(&self, id: usize) -> Option<[u8; 32]> {
        self.hashes.get(id).copied().flatten()
    }
}

/// How to compact (`archive.compact`).
#[derive(Debug, Clone, Default)]
pub struct CompactOptions {
    pub open: OpenOptions,
    /// The earlier versions to keep, the latest of them; 0 keeps only the current one.
    pub keep_versions: u32,
    /// Workers, as for writing: 0 is one per core.
    pub threads: u32,
}

/// What compacting did.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct CompactReport {
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The versions the file has afterwards, the current one included.
    pub versions: u32,
}

/// Writes `path` again without the bytes only the dropped versions used, and swaps it in, as
/// an edit that can't be in place does (docs/bhive.md §10).
pub fn compact(_path: &Path, _opts: &CompactOptions, _cx: &mut dyn Ctx) -> Result<CompactReport> {
    Err(Error::unsupported("compacting a .bhive isn't built yet"))
}

/// What repairing did.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct RepairReport {
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The version the file ends with afterwards.
    pub version: u32,
}

/// Cuts `path` back to its last complete version, after an edit in place was cut short
/// (docs/bhive.md §3.3). A file that ends in a complete version is left as it is.
pub fn repair(_path: &Path, _cx: &mut dyn Ctx) -> Result<RepairReport> {
    Err(Error::unsupported("repairing a .bhive isn't built yet"))
}
