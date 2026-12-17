//! `.bhive`, BeeZip's own archive format (docs/M13.md). docs/bhive.md is its specification, and
//! `layout.rs` is that specification as code.
//!
//! - **Cells:** the files' bytes are packed in the order given into cells of a few MiB, each
//!   compressed alone (stored, zstd or LZMA2) and checked by an XXH3-64. Any file comes out by
//!   decoding the cells it has bytes in, and every core works in both directions.
//! - **Extents:** a file is a list of runs, each in one cell. A chunk of content that was
//!   stored before becomes an extent into the cell that holds it (`chunk.rs`, `write.rs`).
//! - **The index** comes last, with a footer that points to it; a record before each cell
//!   repeats enough to list and extract the cells before a cut (`read.rs`).
//! - **An edit appends** a new version: its cells, a new index and a footer, the earlier
//!   versions kept readable (`append.rs`, `history.rs`; docs/M15.md §3).
//! - **Recovery data,** when asked for, is a block before an index that rebuilds damaged parts
//!   of the file (`parity/`; docs/M17.md).

pub(crate) mod append;
#[doc(hidden)]
pub mod build;
mod check;
mod chunk;
mod coder;
mod compact;
pub mod crypt;
pub mod hashes;
mod history;
pub mod layout;
mod mem;
mod par;
pub mod parity;
mod read;
pub mod sign;
#[cfg(test)]
mod tests;
mod write;

pub use coder::Level;

/// What the error of an archive that opens with `recover` ([`crate::OpenOptions::recover`])
/// says: opened so, it lists what is left of it (docs/bhive.md §8).
pub const OPENS_WITH_RECOVER: &str = "Opened with `recover`, it lists what is left of it";
pub use history::{CompactOptions, CompactReport, History, RepairReport, Version, compact, repair};
pub use read::BhiveReader;
pub use write::{BhiveWriteOptions, BhiveWriter};

use super::{ArchiveFormat, FormatCaps, FormatId};
use crate::detect::{Confidence, Probe};

pub struct Bhive;

impl ArchiveFormat for Bhive {
    fn id(&self) -> FormatId {
        FormatId::Bhive
    }

    fn extensions(&self) -> &'static [&'static str] {
        &[".bhive"]
    }

    /// The magic, and a version that is one: the eight bytes are BeeZip's alone, with a high
    /// bit and a line ending that no text has.
    fn sniff(&self, probe: &Probe<'_>) -> Option<Confidence> {
        if !probe.head.starts_with(&layout::MAGIC) {
            return None;
        }
        match probe.head.get(8..10) {
            Some(v) if v != [0, 0] => Some(Confidence::Certain),
            _ => Some(Confidence::Likely),
        }
    }

    /// Everything, encryption included (docs/bhive.md §12): an encrypted `.bhive` seals its
    /// names too. An edit copies the cells it keeps as they are.
    fn caps(&self) -> FormatCaps {
        FormatCaps {
            list: true,
            extract: true,
            create: true,
            append: true,
            delete: true,
            rename: true,
            encrypt: true,
            encrypt_headers: true,
            random_access: true,
            ..FormatCaps::default()
        }
    }
}
