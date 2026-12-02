//! Finding a file's recovery blocks (docs/bhive.md §14.2, "Finding the blocks").
//!
//! 1. **From the end:** the 64 bytes before the last index block are the last part's head; its
//!    start, unless 0, is the end of the footer before it, whose index has the part before's
//!    block before it, and so on. An archive whose parts all have blocks is found this way in
//!    two reads a part.
//! 2. **Walking the blocks** from the first, by the lengths their heads give, as the record
//!    scan does (§8): a part without a block (an edit by a writer without recovery data) breaks
//!    the chain from the end, and the walk finds the blocks before it. It reads one head a
//!    block, and needs no key.
//! 3. **Scanning,** when the walk stops before the end of the file (damage, or a cut): every
//!    `BHRC` in the file is tried as either head.
//!
//! The parts are then chosen from the end: the block that ends last, then the one that ends
//! last at or before its start, and so on. A block inside a part another covers (recovery data
//! added again, over the whole file) is that part's data.

use std::ops::Range;

use super::{
    block::{HEAD_LEN, Head, TAG},
    media::ReadAt,
};
use crate::{
    Ctx, Result,
    format::bhive::layout::{
        self, CELL_TAG, FEATURE_ENCRYPTED, FOOTER_LEN, HEADER_LEN, INDEX_HEAD_LEN, INDEX_TAG,
        IndexHead, KEY_BLOCK_HEAD_LEN, KEY_TAG, MAGIC, RECORD_LEN, Record, SEALED_CELL_HEAD_LEN,
        SEALED_CELL_TAG, SEALED_INDEX_HEAD_LEN, SEALED_INDEX_TAG,
    },
};

/// What a scan reads at once.
const WINDOW: usize = 1 << 20;

/// A file's recovery blocks: the parts, first first, and the bytes none covers.
#[derive(Debug, Clone, PartialEq, Eq)]
pub(super) struct Found {
    pub heads: Vec<Head>,
    pub uncovered: Vec<Range<u64>>,
    pub len: u64,
}

fn read(src: &dyn ReadAt, len: u64, at: u64, n: usize) -> Option<Vec<u8>> {
    let end = at.checked_add(n as u64)?;
    if end > len {
        return None;
    }
    let mut buf = vec![0u8; n];
    src.read_exact_at(at, &mut buf).ok()?;
    Some(buf)
}

fn u32_at(b: &[u8], at: usize) -> u64 {
    u64::from(u32::from_le_bytes([b[at], b[at + 1], b[at + 2], b[at + 3]]))
}

fn u64_at(b: &[u8], at: usize) -> u64 {
    let mut w = [0u8; 8];
    w.copy_from_slice(&b[at..at + 8]);
    u64::from_le_bytes(w)
}

/// The recovery blocks of the `len` bytes of `src`, `None` when it has none.
pub(super) fn find(src: &dyn ReadAt, len: u64, cx: &mut dyn Ctx) -> Result<Option<Found>> {
    let (mut heads, whole) = from_the_end(src, len);
    if !whole {
        let (walked, stop) = walk(src, len, cx)?;
        heads.extend(walked);
        if stop < len {
            heads.extend(scan(src, len, cx)?);
        }
    }
    let heads = choose(heads);
    if heads.is_empty() {
        return Ok(None);
    }
    let mut uncovered = Vec::new();
    let mut at = 0;
    for h in &heads {
        if h.start > at {
            uncovered.push(at..h.start.min(len));
        }
        at = h.end;
    }
    if at < len {
        uncovered.push(at..len);
    }
    uncovered.retain(|r| r.start < r.end);
    Ok(Some(Found {
        heads,
        uncovered,
        len,
    }))
}

/// The parts found from the end of the file, last first, and whether they reach its start.
fn from_the_end(src: &dyn ReadAt, len: u64) -> (Vec<Head>, bool) {
    let mut heads = Vec::new();
    let mut end = len;
    while end >= (HEADER_LEN + HEAD_LEN + FOOTER_LEN) as u64 {
        let Some(index) = read(src, len, end - FOOTER_LEN as u64, FOOTER_LEN)
            .and_then(|f| layout::parse_footer(&f))
        else {
            break;
        };
        if index < (HEADER_LEN + HEAD_LEN) as u64 || index >= end {
            break;
        }
        let Some(head) = read(src, len, index - HEAD_LEN as u64, HEAD_LEN)
            .and_then(|h| Head::at(&h, index - HEAD_LEN as u64))
        else {
            break;
        };
        if head.end != end || head.block_end() != index {
            break;
        }
        heads.push(head);
        if head.start == 0 {
            return (heads, true);
        }
        end = head.start;
    }
    (heads, false)
}

/// The blocks a walk from the first cell block reaches by the lengths their heads give (one
/// read a block), and where it stopped: the file's length, or what isn't a block that fits.
fn walk(src: &dyn ReadAt, len: u64, cx: &mut dyn Ctx) -> Result<(Vec<Head>, u64)> {
    let mut found = Vec::new();
    let Some(header) = read(src, len, 0, HEADER_LEN) else {
        return Ok((found, 0));
    };
    if header[..8] != MAGIC {
        return Ok((found, 0));
    }
    let mut pos = HEADER_LEN as u64;
    // An encrypted archive's key block, by its lengths: no key is needed to step over it.
    if u32_at(&header, 12) as u32 & FEATURE_ENCRYPTED != 0 {
        let Some(head) = read(src, len, pos, KEY_BLOCK_HEAD_LEN) else {
            return Ok((found, pos));
        };
        if head[..4] != KEY_TAG {
            return Ok((found, pos));
        }
        pos += (KEY_BLOCK_HEAD_LEN + 32) as u64 + u32_at(&head, 8);
    }
    loop {
        cx.check()?;
        if pos == len {
            return Ok((found, pos));
        }
        let Some(next) = step(src, len, pos, &mut found) else {
            return Ok((found, pos));
        };
        pos = next;
    }
}

/// Where the block at `pos` ends, when it is one and fits in the file; a recovery block whose
/// head checks out goes into `found`.
fn step(src: &dyn ReadAt, len: u64, pos: u64, found: &mut Vec<Head>) -> Option<u64> {
    let tag: [u8; 4] = read(src, len, pos, 4)?.try_into().ok()?;
    let next = match tag {
        CELL_TAG => {
            let mut h = [0u8; RECORD_LEN];
            h.copy_from_slice(&read(src, len, pos, RECORD_LEN)?);
            let (record, _) = Record::parse(&h).ok()?;
            pos.checked_add(
                RECORD_LEN as u64 + u64::from(record.journal_stored) + u64::from(record.stored),
            )?
        }
        SEALED_CELL_TAG => {
            let h = read(src, len, pos, SEALED_CELL_HEAD_LEN)?;
            pos.checked_add(SEALED_CELL_HEAD_LEN as u64 + u32_at(&h, 4) + u32_at(&h, 8))?
        }
        INDEX_TAG => {
            let head = IndexHead::parse(&read(src, len, pos, INDEX_HEAD_LEN)?).ok()?;
            pos.checked_add((INDEX_HEAD_LEN + FOOTER_LEN) as u64)?
                .checked_add(head.stored)?
        }
        SEALED_INDEX_TAG => {
            let h = read(src, len, pos, SEALED_INDEX_HEAD_LEN)?;
            pos.checked_add((SEALED_INDEX_HEAD_LEN + FOOTER_LEN) as u64)?
                .checked_add(u64_at(&h, 8))?
        }
        TAG => {
            let head = Head::parse(&read(src, len, pos, HEAD_LEN)?)?;
            if head.offset != pos {
                return None;
            }
            found.push(head);
            head.block_end()
        }
        _ => return None,
    };
    (next <= len).then_some(next)
}

/// Every head in the file that checks out where it lies, either copy.
fn scan(src: &dyn ReadAt, len: u64, cx: &mut dyn Ctx) -> Result<Vec<Head>> {
    let mut found = Vec::new();
    let finder = memchr::memmem::Finder::new(&TAG);
    let mut buf = vec![0u8; WINDOW + HEAD_LEN];
    let mut at = 0u64;
    while at < len {
        cx.check()?;
        // Each window reaches a head's length past the next, so no head is cut in two.
        let take = (len - at).min((WINDOW + HEAD_LEN) as u64) as usize;
        let window = &mut buf[..take];
        if src.read_exact_at(at, window).is_ok() {
            for i in finder.find_iter(window) {
                if i >= WINDOW {
                    break;
                }
                let pos = at + i as u64;
                let head = match window.get(i..i + HEAD_LEN) {
                    Some(h) => Head::at(h, pos),
                    None => read(src, len, pos, HEAD_LEN).and_then(|h| Head::at(&h, pos)),
                };
                found.extend(head);
            }
        }
        at += WINDOW as u64;
    }
    Ok(found)
}

/// The parts, chosen from the end, first first: each the block that ends last at or before the
/// start of the one after it, the larger of two that end together.
fn choose(mut heads: Vec<Head>) -> Vec<Head> {
    heads.sort_by_key(|h| (h.end, std::cmp::Reverse(h.start), h.offset));
    heads.dedup_by_key(|h| h.raw);
    let mut chosen: Vec<Head> = Vec::new();
    let mut limit = u64::MAX;
    for h in heads.iter().rev() {
        if h.end <= limit && chosen.last().is_none_or(|c| c.end != h.end) {
            limit = h.start;
            chosen.push(*h);
        }
    }
    chosen.reverse();
    chosen
}
