//! A `.bhive`'s versions, file hashes, compacting and repair (docs/M15.md §3–§5; docs/bhive.md
//! §3.3, §6.1, §6.3). The file hashes are section 4's (`hashes.rs`).
//!
//! - **Versions:** each index the file has ended with is one. Section 7 links each to the one
//!   before it, and following that chain from the current one numbers them (§6.3).
//! - **An edit cut short** leaves a file that doesn't end in a complete version: the reader looks
//!   back for the last one that is ([`last_complete`]), and [`repair`] cuts the file back to it.
//! - **Unused bytes** are the cell blocks the open version's entries don't use and the earlier
//!   index blocks: what [`compact`] drops.

use std::{
    fs::File,
    io::{Read, Seek, SeekFrom},
    path::Path,
    time::SystemTime,
};

use super::{
    crypt::envelope::{KeyBlock, Unlocked},
    layout::{
        self, CELL_TAG, Cell, FOOTER_LEN, HEADER_LEN, INDEX_HEAD_LEN, INDEX_TAG, Index, IndexHead,
        MAGIC, RECORD_LEN, Record, SEALED_CELL_HEAD_LEN, SEALED_CELL_TAG, SEALED_INDEX_HEAD_LEN,
        SEALED_INDEX_TAG, SECTION_PREVIOUS, SECTION_SIGNATURES, Stamp, sealed_len,
    },
    parity,
    read::{BhiveReader, Found, Frame, Place, read_index},
};
use crate::{
    Ctx, Error, ErrorKind, OpenOptions, Result,
    format::Keep,
    io::read_error,
    source::{Input, Source},
    time::from_unix,
};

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

/// A version in the chain, as much of it as listing the versions needs.
#[derive(Debug, Clone, PartialEq, Eq)]
pub(super) struct Link {
    pub place: Place,
    pub written: Option<Stamp>,
    pub entries: u64,
    pub signed: bool,
}

impl Link {
    fn of(found: &Found) -> Self {
        Self {
            place: found.place,
            written: previous(&found.index).map(|(_, t)| t),
            entries: found.index.items.items.len() as u64,
            signed: found.index.section(SECTION_SIGNATURES).is_some(),
        }
    }
}

/// An index's section 7, when it has one that parses.
fn previous(index: &Index) -> Option<(u64, Stamp)> {
    index
        .section(SECTION_PREVIOUS)
        .and_then(layout::parse_previous)
}

/// What the reader tells the user of a file whose last edit was cut short (docs/bhive.md §3.3).
pub(super) fn cut_short_note(after: u64) -> String {
    format!(
        "the archive's last edit was cut short: the {after} bytes after its last complete \
         version aren't part of it, and this is the archive as it was before that edit. \
         Repairing it (`repair`) cuts them off."
    )
}

fn read_at(input: &mut Input, offset: u64, len: usize) -> Result<Vec<u8>> {
    let mut buf = vec![0u8; len];
    input
        .seek(SeekFrom::Start(offset))
        .and_then(|_| input.read_exact(&mut buf))
        .map_err(|e| read_error(&e))?;
    Ok(buf)
}

fn u32_of(b: &[u8], at: usize) -> u32 {
    u32::from_le_bytes([b[at], b[at + 1], b[at + 2], b[at + 3]])
}

fn u64_of(b: &[u8], at: usize) -> u64 {
    let mut w = [0u8; 8];
    w.copy_from_slice(&b[at..at + 8]);
    u64::from_le_bytes(w)
}

/// A block of the file, as a walk from the first cell block finds it (docs/bhive.md §8).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(super) enum Block {
    /// A cell block: where it starts and ends, and where its cell's data starts.
    Cell { start: u64, data: u64, end: u64 },
    /// An index block and the 16 bytes after it: where they start and end, and whether those
    /// bytes are a footer that points to it.
    Index { start: u64, end: u64, footed: bool },
    /// A recovery block (docs/bhive.md §14) whose head checks out: where it starts and ends.
    Recovery { start: u64, end: u64 },
}

impl Block {
    fn end(&self) -> u64 {
        match *self {
            Self::Cell { end, .. } | Self::Index { end, .. } | Self::Recovery { end, .. } => end,
        }
    }
}

/// Walks the file's blocks from the first cell block up to `end` by the lengths their heads
/// give, as recovery does (docs/bhive.md §8). With `verify` each record is checked too (its
/// checksum, or its seal), so that damage stops the walk instead of sending it astray. Returns
/// the blocks and where the walk stopped: at `end`, or at a block that doesn't fit before it,
/// isn't one, fails its check, or can't be read (a volume set's missing bytes).
pub(super) fn walk(
    input: &mut Input,
    frame: &Frame<'_>,
    end: u64,
    verify: bool,
    cx: &mut dyn Ctx,
) -> Result<(Vec<Block>, u64)> {
    let end = end.min(input.len());
    let mut blocks = Vec::new();
    let mut pos = frame.start();
    loop {
        cx.check()?;
        match step(input, frame, pos, end, verify) {
            Ok(Some(block)) => {
                pos = block.end();
                blocks.push(block);
            }
            Ok(None) => return Ok((blocks, pos)),
            Err(e) if e.kind == ErrorKind::Corrupt => return Ok((blocks, pos)),
            Err(e) => return Err(e),
        }
    }
}

/// The block at `pos`, when one lies whole before `end` (and passes its check, with `verify`).
fn step(
    input: &mut Input,
    frame: &Frame<'_>,
    pos: u64,
    end: u64,
    verify: bool,
) -> Result<Option<Block>> {
    let fits = |n: u64| pos.checked_add(n).filter(|&e| e <= end);
    if fits(4).is_none() {
        return Ok(None);
    }
    let tag = read_at(input, pos, 4)?;
    // A recovery block, plain or in an encrypted archive: stepped over by its head.
    if tag == parity::block::TAG {
        if fits(parity::block::HEAD_LEN as u64).is_none() {
            return Ok(None);
        }
        let head = read_at(input, pos, parity::block::HEAD_LEN)?;
        return Ok(parity::block_at(&head, pos)
            .and_then(fits)
            .map(|end| Block::Recovery { start: pos, end }));
    }
    // An index block runs to `block_end`; a footer may follow it.
    let index = |block_end: Option<u64>, input: &mut Input| -> Result<Option<Block>> {
        let Some(after) = block_end
            .and_then(|e| e.checked_add(FOOTER_LEN as u64))
            .filter(|&a| a <= end)
        else {
            return Ok(None);
        };
        let footer = read_at(input, after - FOOTER_LEN as u64, FOOTER_LEN)?;
        Ok(Some(Block::Index {
            start: pos,
            end: after,
            footed: layout::parse_footer(&footer) == Some(pos),
        }))
    };
    match frame.unlocked {
        None if tag == INDEX_TAG => {
            if fits(INDEX_HEAD_LEN as u64).is_none() {
                return Ok(None);
            }
            let Ok(head) = IndexHead::parse(&read_at(input, pos, INDEX_HEAD_LEN)?) else {
                return Ok(None);
            };
            let block_end = (INDEX_HEAD_LEN as u64)
                .checked_add(head.stored)
                .and_then(fits);
            index(block_end, input)
        }
        None if tag == CELL_TAG => {
            if fits(RECORD_LEN as u64).is_none() {
                return Ok(None);
            }
            let mut head = [0u8; RECORD_LEN];
            head.copy_from_slice(&read_at(input, pos, RECORD_LEN)?);
            let Ok((record, sum)) = Record::parse(&head) else {
                return Ok(None);
            };
            let data = pos + RECORD_LEN as u64 + u64::from(record.journal_stored);
            let Some(block_end) = fits(
                RECORD_LEN as u64 + u64::from(record.journal_stored) + u64::from(record.stored),
            ) else {
                return Ok(None);
            };
            if verify {
                if u64::from(record.journal_stored) > frame.limits.decoder_memory {
                    return Ok(None);
                }
                let journal = read_at(
                    input,
                    pos + RECORD_LEN as u64,
                    record.journal_stored as usize,
                )?;
                if layout::record_checksum(&head, &journal) != sum
                    || record.cell(data).check().is_err()
                {
                    return Ok(None);
                }
            }
            Ok(Some(Block::Cell {
                start: pos,
                data,
                end: block_end,
            }))
        }
        Some(_) if tag == SEALED_INDEX_TAG => {
            if fits(SEALED_INDEX_HEAD_LEN as u64).is_none() {
                return Ok(None);
            }
            let head = read_at(input, pos, SEALED_INDEX_HEAD_LEN)?;
            let block_end = (SEALED_INDEX_HEAD_LEN as u64)
                .checked_add(u64_of(&head, 8))
                .and_then(fits);
            index(block_end, input)
        }
        Some(unlocked) if tag == SEALED_CELL_TAG => {
            if fits(SEALED_CELL_HEAD_LEN as u64).is_none() {
                return Ok(None);
            }
            let head = read_at(input, pos, SEALED_CELL_HEAD_LEN)?;
            let (r, c) = (u64::from(u32_of(&head, 4)), u64::from(u32_of(&head, 8)));
            let data = pos + SEALED_CELL_HEAD_LEN as u64 + r;
            let Some(block_end) = fits(SEALED_CELL_HEAD_LEN as u64 + r + c) else {
                return Ok(None);
            };
            if verify {
                if r > frame.limits.decoder_memory {
                    return Ok(None);
                }
                let block = read_at(input, pos, SEALED_CELL_HEAD_LEN + r as usize)?;
                let Ok((_, record, _)) = unlocked.open_record(pos, &block) else {
                    return Ok(None);
                };
                let stored = u64::from(u32_of(&record, 12));
                if record[..4] != CELL_TAG || c != sealed_len(stored) {
                    return Ok(None);
                }
            }
            Ok(Some(Block::Cell {
                start: pos,
                data,
                end: block_end,
            }))
        }
        _ => Ok(None),
    }
}

/// The last complete version of a file whose end doesn't check out (docs/bhive.md §3.3): the
/// largest `p` at which a footer's magic lies, whose index block ends at the footer and passes
/// every check. The index blocks a walk from the start reaches are tried, and the bytes after
/// where it stopped are searched for footers, so damage before the end doesn't hide what lies
/// beyond it. `None` when no version is complete.
pub(super) fn last_complete(
    input: &mut Input,
    frame: &Frame<'_>,
    cx: &mut dyn Ctx,
) -> Result<Option<Found>> {
    let len = input.len();
    let (blocks, stop) = walk(input, frame, len, true, cx)?;
    let mut ends: Vec<u64> = blocks
        .iter()
        .filter_map(|b| match *b {
            Block::Index {
                end, footed: true, ..
            } => Some(end),
            _ => None,
        })
        .collect();
    ends.reverse();
    // Footers in what the walk didn't reach, searched from the end back, a MiB at a time,
    // past a volume set's missing bytes.
    const STEP: u64 = 1 << 20;
    let holes = input.holes();
    let mut tail = Vec::new();
    let mut hi = len;
    while hi > stop {
        cx.check()?;
        if let Some(h) = holes.iter().find(|h| h.start < hi && hi <= h.end) {
            hi = h.start;
            continue;
        }
        let lo = hi.saturating_sub(STEP).max(stop);
        let lo = holes
            .iter()
            .filter(|h| h.end < hi)
            .map(|h| h.end)
            .fold(lo, u64::max);
        // The window reaches a magic's length less one past `hi`, so none is missed.
        let to = (hi + MAGIC.len() as u64 - 1).min(len);
        let to = holes
            .iter()
            .filter(|h| h.start >= hi)
            .map(|h| h.start)
            .fold(to, u64::min);
        let window = read_at(input, lo, (to - lo) as usize)?;
        let mut found: Vec<u64> = window
            .windows(MAGIC.len())
            .enumerate()
            .filter(|(_, w)| *w == MAGIC)
            .map(|(i, _)| lo + i as u64)
            .filter(|&p| p < hi && p >= stop + 8 && p + 8 <= len)
            .map(|p| p + 8)
            .collect();
        found.reverse();
        tail.extend(found);
        hi = lo;
    }
    for end in tail.into_iter().chain(ends) {
        cx.check()?;
        match read_index(input, frame, end) {
            Ok(found) => return Ok(Some(found)),
            Err(e) if e.kind == ErrorKind::Corrupt => {}
            Err(e) => return Err(e),
        }
    }
    Ok(None)
}

/// Where the version whose index block starts at `at` ends: its index block and footer, which
/// must lie before `limit`. `None` when they don't.
fn version_end(input: &mut Input, frame: &Frame<'_>, at: u64, limit: u64) -> Result<Option<u64>> {
    let (head_len, body) = match frame.unlocked {
        None => {
            if at + INDEX_HEAD_LEN as u64 > limit {
                return Ok(None);
            }
            let Ok(head) = IndexHead::parse(&read_at(input, at, INDEX_HEAD_LEN)?) else {
                return Ok(None);
            };
            (INDEX_HEAD_LEN, head.stored)
        }
        Some(_) => {
            if at + SEALED_INDEX_HEAD_LEN as u64 > limit {
                return Ok(None);
            }
            let head = read_at(input, at, SEALED_INDEX_HEAD_LEN)?;
            if head[..4] != SEALED_INDEX_TAG {
                return Ok(None);
            }
            (SEALED_INDEX_HEAD_LEN, u64_of(&head, 8))
        }
    };
    Ok(at
        .checked_add((head_len + FOOTER_LEN) as u64)
        .and_then(|n| n.checked_add(body))
        .filter(|&end| end <= limit))
}

/// Every version from `found` back to the first, the first first (docs/bhive.md §6.3). The chain
/// stops at a version without section 7, at an offset that isn't before the index that names
/// it, or at an index that doesn't check out: the versions it reached are the whole history.
pub(super) fn chain(
    input: &mut Input,
    frame: &Frame<'_>,
    found: &Found,
    cx: &mut dyn Ctx,
) -> Result<Vec<Link>> {
    chain_from(input, frame, Link::of(found), previous(&found.index), cx)
}

fn chain_from(
    input: &mut Input,
    frame: &Frame<'_>,
    first: Link,
    mut prev: Option<(u64, Stamp)>,
    cx: &mut dyn Ctx,
) -> Result<Vec<Link>> {
    let mut at = first.place.index;
    let mut links = vec![first];
    while let Some((offset, _)) = prev {
        cx.check()?;
        if offset >= at {
            break;
        }
        let Some(end) = version_end(input, frame, offset, at)? else {
            break;
        };
        let earlier = match read_index(input, frame, end) {
            Ok(f) if f.place.index == offset => f,
            Ok(_) => break,
            Err(e) if e.kind == ErrorKind::Corrupt => break,
            Err(e) => return Err(e),
        };
        prev = previous(&earlier.index);
        at = offset;
        links.push(Link::of(&earlier));
    }
    links.reverse();
    Ok(links)
}

/// The bytes of a version that only earlier ones use: the cell blocks before its index whose
/// cells none of its entries use, and every index block and footer before its own. `blocks` is
/// a walk up to its end; when that doesn't match the version's table, only the unused cells'
/// data is counted.
pub(super) fn earlier_bytes(
    blocks: &[Block],
    cells: &[Cell],
    len_in_file: impl Fn(&Cell) -> u64,
    used: &[bool],
    place: Place,
) -> u64 {
    let mut n = 0;
    let mut earlier = 0u64;
    let mut matches = true;
    for b in blocks {
        match *b {
            Block::Index { start, end, .. } if start < place.index => earlier += end - start,
            // Recovery blocks aren't unused bytes: they are counted as recovery data.
            Block::Index { .. } | Block::Recovery { .. } => {}
            Block::Cell { start, data, end } => {
                if cells.get(n).is_none_or(|c| c.offset != data) {
                    matches = false;
                    break;
                }
                if !used[n] {
                    earlier += end - start;
                }
                n += 1;
            }
        }
    }
    if matches && n == cells.len() {
        return earlier;
    }
    cells
        .iter()
        .zip(used)
        .filter(|(_, u)| !**u)
        .map(|(c, _)| len_in_file(c))
        .sum()
}

impl BhiveReader {
    /// What reading another version takes, owned, so the input can be borrowed beside it.
    pub(super) fn frame_parts(
        &self,
    ) -> (
        [u8; HEADER_LEN],
        crate::Limits,
        Option<std::sync::Arc<Unlocked>>,
    ) {
        (
            self.header,
            self.source.limits.clone(),
            self.crypt.unlocked.clone(),
        )
    }

    /// Every version from the current one back to the first, the first first: followed once,
    /// then kept. An archive listed from its records has none.
    pub(super) fn links(&mut self, cx: &mut dyn Ctx) -> Result<&[Link]> {
        if self.chain.is_none() {
            let Some(place) = self.place() else {
                return Ok(&[]);
            };
            let first = Link {
                place,
                written: self.previous.map(|(_, t)| t),
                entries: self.entries.len() as u64,
                signed: !self.signatures().signatures.is_empty(),
            };
            let (header, limits, unlocked) = self.frame_parts();
            let frame = Frame {
                header: &header,
                limits: &limits,
                unlocked: unlocked.as_deref(),
                key_block_len: self.key_block_len,
            };
            let previous = self.previous;
            let links = chain_from(self.input()?, &frame, first, previous, cx)?;
            self.number = Some(links.len() as u32);
            self.chain = Some(links);
        }
        Ok(self.chain.as_deref().unwrap_or(&[]))
    }

    /// Whether the open version follows another: the file was added to in place.
    pub fn has_earlier_versions(&self) -> bool {
        self.previous.is_some()
    }

    /// The bytes after the last complete version, when the last edit was cut short and the
    /// archive was opened at the version before it (docs/bhive.md §3.3).
    pub fn cut_short(&self) -> Option<u64> {
        self.cut_short
    }

    /// Where the open version stands in the file's history: its number and how many there are
    /// (from the chain of section 7, read once), the bytes only earlier versions use, and what
    /// an edit cut short left after it. An archive listed from its records has one version.
    pub fn history(&mut self, cx: &mut dyn Ctx) -> Result<History> {
        let Some(place) = self.place() else {
            return Ok(History::default());
        };
        let versions = self.links(cx)?.len().max(1) as u32;
        let version = self.number.unwrap_or(versions);
        Ok(History {
            version,
            versions,
            earlier_bytes: self.earlier_bytes(place, cx)?,
            cut_short: self.cut_short,
        })
    }

    /// The bytes of the open version that only earlier versions use ([`earlier_bytes`]).
    fn earlier_bytes(&mut self, place: Place, cx: &mut dyn Ctx) -> Result<u64> {
        let mut used = vec![false; self.cells.len()];
        for x in &self.extents {
            used[x.cell as usize] = true;
        }
        let (header, limits, unlocked) = self.frame_parts();
        let frame = Frame {
            header: &header,
            limits: &limits,
            unlocked: unlocked.as_deref(),
            key_block_len: self.key_block_len,
        };
        let (blocks, _) = walk(self.input()?, &frame, place.end, false, cx)?;
        let crypt = &self.crypt;
        Ok(earlier_bytes(
            &blocks,
            &self.cells,
            |c| crypt.len_in_file(c),
            &used,
            place,
        ))
    }

    /// The bytes only earlier versions use in the version the file ends with now, read with
    /// this reader's keys: after an edit in place, what the new version leaves to compact.
    pub(crate) fn earlier_bytes_now(&self, cx: &mut dyn Ctx) -> Result<u64> {
        let mut input = self.source.input()?;
        let (header, limits, unlocked) = self.frame_parts();
        let frame = Frame {
            header: &header,
            limits: &limits,
            unlocked: unlocked.as_deref(),
            key_block_len: self.key_block_len,
        };
        let len = input.len();
        let found = read_index(&mut input, &frame, len)?;
        let mut used = vec![false; found.index.cells.len()];
        for x in &found.index.items.extents {
            used[x.cell as usize] = true;
        }
        let (blocks, _) = walk(&mut input, &frame, found.place.end, false, cx)?;
        let len_in_file = |c: &Cell| match unlocked {
            Some(_) => sealed_len(u64::from(c.stored)),
            None => u64::from(c.stored),
        };
        Ok(earlier_bytes(
            &blocks,
            &found.index.cells,
            len_in_file,
            &used,
            found.place,
        ))
    }

    /// Every version, the first first, from the chain of section 7 (docs/bhive.md §6.3).
    pub fn versions(&mut self, cx: &mut dyn Ctx) -> Result<Vec<Version>> {
        if let Some(why) = self.recovered() {
            return Err(Error::unsupported(format!(
                "the archive is listed from its records ({why}): without an index it has no \
                 versions"
            )));
        }
        Ok(self
            .links(cx)?
            .iter()
            .enumerate()
            .map(|(i, l)| Version {
                number: i as u32 + 1,
                written: l.written.and_then(|(secs, nanos)| from_unix(secs, nanos)),
                entries: l.entries,
                index_offset: l.place.index,
                length: l.place.end,
                signed: l.signed,
            })
            .collect())
    }

    /// Whether a copy of the open version keeps every cell as it is stored, in order: each one
    /// used, at least half of it (docs/bhive.md §10). Its signatures then carry over.
    pub(super) fn copies_whole(&self) -> bool {
        let mut runs: Vec<Vec<(u32, u32)>> = vec![Vec::new(); self.cells.len()];
        for x in &self.extents {
            runs[x.cell as usize].push((x.offset, x.offset + x.len));
        }
        self.cells.iter().zip(runs).all(|(cell, mut runs)| {
            runs.sort_unstable();
            let (mut left, mut last) = (0u64, 0u32);
            for (start, end) in runs {
                left += u64::from(end.saturating_sub(start.max(last)));
                last = last.max(end);
            }
            left > 0 && left * 2 >= u64::from(cell.raw)
        })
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
    /// The recovery data the new file gets: `None` keeps the archive's amount (docs/M17.md §4).
    pub recovery_data: Option<super::parity::Setting>,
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
/// an edit that can't be in place does (docs/bhive.md §10). Keeping no earlier version, every
/// entry of the current one is written, its cells copied as they are stored while at least half
/// of each is used. Keeping some, they and the current one are written as a chain of their own,
/// every cell one of them uses copied as it is stored (`compact.rs`). A file with nothing to drop
/// is left as it is.
pub fn compact(path: &Path, opts: &CompactOptions, cx: &mut dyn Ctx) -> Result<CompactReport> {
    use crate::{
        edit::{Item, file_writer, rewrite, swap::Target},
        format::bhive::BhiveWriteOptions,
        ops::WriteSpec,
    };
    let target = Target::check(path)?;
    let name = target.name.clone();
    // Nobody appends to it while it is read; the lock goes before the swap, which checks that
    // the file is still what it was.
    let lock = super::append::lock(&target.path, &name)?;
    let open = OpenOptions {
        version: None,
        recover: false,
        ..opts.open.clone()
    };
    let mut opened = crate::source::open(&target.path, &open, cx)?;
    let Some(r) = opened.reader.as_any_mut().downcast_mut::<BhiveReader>() else {
        return Err(Error::invalid_args(format!(
            "{name} isn't a .bhive: only a .bhive has versions to compact"
        )));
    };
    let history = r.history(cx)?;
    let before = target.stamp.size;
    // The recovery data the new file gets: the archive's amount, unless told otherwise.
    let kept = super::parity::kept_by(r, &target.path);
    let recovery = match opts.recovery_data {
        None => kept,
        Some(setting) => setting.amount(),
    };
    if history.versions == 1
        && history.earlier_bytes == 0
        && history.cut_short.is_none()
        && recovery == kept
    {
        return Ok(CompactReport {
            bytes_before: before,
            bytes_after: before,
            versions: 1,
        });
    }
    // Earlier versions kept: written again as a chain of their own (`compact.rs`).
    if opts.keep_versions > 0 && history.versions > 1 {
        let partial = target.partial()?;
        let kept = super::compact::write_kept(
            r,
            opts.keep_versions,
            partial.try_clone()?,
            recovery,
            opts.threads,
            cx,
        )?;
        if !kept.unsigned.is_empty() {
            let which: Vec<String> = kept.unsigned.iter().map(u32::to_string).collect();
            cx.warn(format!(
                "{name}'s signed versions {} lose their signatures: compacting drops cells \
                 before their indexes. Sign the archive again (`sign`) if it matters",
                which.join(", ")
            ));
        }
        drop(opened);
        drop(lock);
        target.swap(partial, cx)?;
        return Ok(CompactReport {
            bytes_before: before,
            bytes_after: std::fs::metadata(&target.path)
                .map(|m| m.len())
                .unwrap_or(0),
            versions: kept.versions,
        });
    }
    // Signatures survive only when every cell is copied as it is, in order (docs/M14.md §11).
    let signed = r.signatures().signatures.len();
    if signed > 0 && !r.copies_whole() {
        let them = match signed {
            1 => "its signature".to_owned(),
            n => format!("its {n} signatures"),
        };
        cx.warn(format!(
            "{name} is signed, and {them} won't survive compacting, which drops cells: sign it \
             again (`sign`, or `archive.sign`)"
        ));
    }
    let spec = WriteSpec::Bhive(BhiveWriteOptions {
        level: r.level().unwrap_or_default(),
        threads: opts.threads,
        inherit: true,
        protection: r
            .unlocked()
            .map(|u| super::crypt::Protection::Keep(u.clone())),
        recovery_data: recovery,
        ..BhiveWriteOptions::default()
    });
    let items: Vec<Item> = r
        .entries
        .iter()
        .map(|e| {
            Item::Keep(Keep {
                id: e.id,
                path: e.path.clone(),
            })
        })
        .collect();
    let partial = target.partial()?;
    let writer = file_writer(&spec, partial.try_clone()?, &target.path)?;
    rewrite(&mut *opened.reader, &items, writer, true, cx)?;
    drop(opened);
    drop(lock);
    target.swap(partial, cx)?;
    Ok(CompactReport {
        bytes_before: before,
        bytes_after: std::fs::metadata(&target.path)
            .map(|m| m.len())
            .unwrap_or(0),
        versions: 1,
    })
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
/// (docs/bhive.md §3.3). A file that ends in a complete version is left as it is. An encrypted
/// archive is opened first, as any reader opens it, so that its index can be checked.
pub fn repair(path: &Path, open: &OpenOptions, cx: &mut dyn Ctx) -> Result<RepairReport> {
    let target = crate::edit::swap::Target::check(path)?;
    let name = target.name.clone();
    let file = super::append::lock(&target.path, &name)?;
    let source = Source::new(&target.path, Vec::new(), open)?;
    let mut input = source.input()?;
    let len = input.len();
    let mut header = [0u8; HEADER_LEN];
    if len < HEADER_LEN as u64 || {
        header.copy_from_slice(&read_at(&mut input, 0, HEADER_LEN)?);
        !header.starts_with(&MAGIC)
    } {
        return Err(Error::invalid_args(format!(
            "{name} isn't a .bhive: only a .bhive is repaired"
        )));
    }
    let features = layout::check_header(&header)?;
    let (unlocked, key_block_len) = if features & layout::FEATURE_ENCRYPTED != 0 {
        input
            .seek(SeekFrom::Start(HEADER_LEN as u64))
            .map_err(|e| read_error(&e))?;
        let block = KeyBlock::read(&header, &mut input)?;
        let unlocked = Unlocked::open(&block, cx)?;
        (Some(unlocked), block.len() as u64)
    } else {
        (None, 0)
    };
    let frame = Frame {
        header: &header,
        limits: &source.limits,
        unlocked: unlocked.as_ref(),
        key_block_len,
    };
    let (found, cut) = match read_index(&mut input, &frame, len) {
        Ok(found) => (found, false),
        Err(e) if e.kind == ErrorKind::Corrupt => match last_complete(&mut input, &frame, cx)? {
            Some(found) => (found, true),
            None => {
                return Err(Error::corrupt(format!(
                    "{name} has no complete version to go back to ({}). {}, to extract.",
                    e.message,
                    super::OPENS_WITH_RECOVER
                )));
            }
        },
        Err(e) => return Err(e),
    };
    let version = chain(&mut input, &frame, &found, cx)?.len() as u32;
    drop(input);
    if cut {
        cx.check()?;
        cut_back(&file, found.place.end)
            .map_err(|e| Error::io(format!("cutting {name} back"), &e))?;
    }
    Ok(RepairReport {
        bytes_before: len,
        bytes_after: found.place.end,
        version,
    })
}

/// Cuts `file` back to `len` bytes, on the disk before it returns.
pub(super) fn cut_back(file: &File, len: u64) -> std::io::Result<()> {
    file.set_len(len)?;
    file.sync_all()
}
