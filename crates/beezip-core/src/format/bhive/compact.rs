//! Compacting that keeps earlier versions (`archive.compact --keep-versions N`, docs/M15.md §5,
//! decision 9; docs/bhive.md §10): the current version and the latest `N` before it are written
//! again as a chain of their own, without the cells only the dropped versions used.
//!
//! - **Cells are copied as they are stored,** each behind a new record, in the order the kept
//!   versions first use them: the first kept version's cells, then the cells the next one added,
//!   and so on. So each version's index names only cells before it (§6.3). None is decoded or
//!   stored again: a cell some kept version uses is copied whole, and so is an empty one (a
//!   journal's) in a kept version's table.
//! - **Each kept version's index is written again** with its entries' extents renumbered, its
//!   own sections (level, file hashes, comment, slot descriptions), and section 7 linking it to
//!   the version before it in the new file, with the time it was first written. The first kept
//!   version's section 7, when it had one, keeps its time and points at its own index, which ends
//!   the chain (§6.3).
//! - **Records list each version's new entries,** each in the journal of a cell of its version's
//!   group no earlier than its bytes, as an edit in place writes them (§7, §8); a version with
//!   no cells of its own (a rename, a remove) writes only its index, as it did in place.
//! - **Signatures** stay on a version whose cell table and entries come out the same (§13.1):
//!   when no cell before its index is dropped or moved. Otherwise its sections 2 and 3 go, and
//!   the caller is told which versions lost them.

use std::{
    collections::HashMap,
    io::{BufWriter, Write},
    sync::Arc,
};

use super::{
    crypt::{Protection, envelope::Envelope},
    history::Link,
    layout::{
        self, Cell, Extent, Index, IndexHead, ItemRef, Record, SECTION_DIGESTS, SECTION_PREVIOUS,
        SECTION_SIGNATURES, checksum,
    },
    parity::{self, Amount},
    read::{BhiveReader, Frame, read_index},
    write::pack_small,
};
use crate::{
    Ctx, Error, ErrorKind, Meter, MeteredCtx, Result,
    io::{Counter, write_error},
};

/// What writing the kept versions did: how many there are, and the numbers (in the new file) of
/// those whose signatures were dropped.
pub(super) struct Kept {
    pub versions: u32,
    pub unsigned: Vec<u32>,
}

/// One kept version, read: its index, and the time its section 7 gave it.
struct Old {
    index: Index,
    written: Option<layout::Stamp>,
}

/// Writes the current version of `r` and the latest `keep` before it to `out` as a chain of their
/// own. `r` is open at the archive's current version.
pub(super) fn write_kept(
    r: &mut BhiveReader,
    keep: u32,
    out: std::fs::File,
    recovery: Option<Amount>,
    threads: u32,
    cx: &mut dyn Ctx,
) -> Result<Kept> {
    let links: Vec<Link> = r.links(cx)?.to_vec();
    let first = links.len().saturating_sub(keep as usize + 1);
    let level = r.level().unwrap_or_default();
    // Each kept version's index, the first first.
    let (header, limits, unlocked) = r.frame_parts();
    let frame = Frame {
        header: &header,
        limits: &limits,
        unlocked: unlocked.as_deref(),
        key_block_len: r.key_block_len,
    };
    let mut old = Vec::with_capacity(links.len() - first);
    {
        let input = r.input()?;
        for link in &links[first..] {
            cx.check()?;
            let found = read_index(input, &frame, link.place.end)?;
            old.push(Old {
                index: found.index,
                written: link.written,
            });
        }
    }

    // The cells each version first uses among the kept ones, in order: its group. An empty cell
    // in its table (one that carried only a journal) goes too, to carry its journal again.
    let cells = &old.last().map_or(&[][..], |v| &v.index.cells[..]);
    let mut grouped = vec![false; cells.len()];
    let mut groups: Vec<Vec<usize>> = Vec::with_capacity(old.len());
    for v in &old {
        let empty = (0..v.index.cells.len()).filter(|&c| cells[c].raw == 0);
        let mut used: Vec<usize> = v
            .index
            .items
            .extents
            .iter()
            .map(|x| x.cell as usize)
            .chain(empty)
            .filter(|&c| !grouped[c])
            .collect();
        used.sort_unstable();
        used.dedup();
        for &c in &used {
            grouped[c] = true;
        }
        groups.push(used);
    }

    let envelope = match unlocked.as_ref() {
        Some(u) => Some(Arc::new(Envelope::new(&Protection::Keep(u.clone()))?)),
        None => None,
    };
    let mut w = Out {
        out: BufWriter::new(out),
        pos: 0,
    };
    match &envelope {
        Some(env) => {
            w.put(&layout::header_encrypted())?;
            w.put(env.key_block())?;
        }
        None => w.put(&layout::header())?,
    }
    let total = groups
        .iter()
        .flatten()
        .map(|&c| r.crypt.len_in_file(&cells[c]))
        .sum();
    let copied = Counter::new();
    let meter = Meter::new(copied.clone(), Some(total));

    // The new table, where each of its cells came from (`None` for a journal's empty cell),
    // and each old cell's new number.
    let mut table: Vec<Cell> = Vec::new();
    let mut origin: Vec<Option<usize>> = Vec::new();
    let mut new_of: Vec<Option<u32>> = vec![None; cells.len()];
    let mut ids: Vec<[u8; 32]> = Vec::new();
    let mut before: HashMap<Vec<u8>, u32> = HashMap::new();
    let mut previous: Option<u64> = None;
    let mut unsigned = Vec::new();
    for (k, v) in old.iter().enumerate() {
        let group = &groups[k];
        let base = table.len() as u32;
        for (i, &c) in group.iter().enumerate() {
            new_of[c] = Some(base + i as u32);
        }
        // The entries, renumbered; those the version before didn't have go into the records.
        let mut items = Vec::new();
        let mut added: Vec<(u32, Vec<u8>)> = Vec::new();
        let mut now: HashMap<Vec<u8>, u32> = HashMap::new();
        let mut extents: Vec<Extent> = Vec::new();
        let mut at = table.len() as u32;
        for item in &v.index.items.items {
            extents.clear();
            for x in v.index.items.extents_of(item) {
                let cell = new_of[x.cell as usize]
                    .ok_or_else(|| Error::new(ErrorKind::Io, "bhive: an extent lost its cell"))?;
                extents.push(Extent { cell, ..*x });
            }
            let mut one = Vec::new();
            layout::put_item(
                &mut one,
                &ItemRef {
                    kind: item.kind,
                    path: &item.path,
                    modified: item.modified,
                    created: item.created,
                    mode: item.mode,
                    attrs: item.attrs,
                    extents: &extents,
                    target: &item.target,
                },
            );
            items.extend_from_slice(&one);
            *now.entry(one.clone()).or_default() += 1;
            match before.get_mut(&one) {
                Some(n) if *n > 0 => *n -= 1,
                _ => {
                    at = extents.iter().map(|x| x.cell).fold(at, u32::max);
                    added.push((at, one));
                }
            }
        }
        before = now;

        // The group's cells, each with the journal of the entries completed in it. A version
        // without cells of its own (a rename, a remove) has no journal, as when it was written
        // in place: its entries are in its index alone.
        let mut journals: HashMap<u32, (Vec<u8>, u32)> = HashMap::new();
        if let Some(last) = (base + group.len() as u32)
            .checked_sub(1)
            .filter(|&l| l >= base)
        {
            for (cell, item) in added {
                let j = journals.entry(cell.clamp(base, last)).or_default();
                j.0.extend_from_slice(&item);
                j.1 += 1;
            }
        }
        for (i, &c) in group.iter().enumerate() {
            let mut mcx = MeteredCtx::new(cx, &meter);
            mcx.report();
            mcx.check()?;
            let number = base + i as u32;
            let (journal, items_in) = journals.remove(&number).unwrap_or_default();
            let data = r.in_file(c)?;
            copied.add(data.len() as u64);
            let id = r.crypt.ids.get(c).copied();
            let cell = w.cell(
                &cells[c], number, journal, items_in, data, id, level, &envelope,
            )?;
            table.push(cell);
            origin.push(Some(c));
            if let Some(id) = id {
                ids.push(id);
            }
        }
        // Its index: its own sections, signatures only where nothing before it moved.
        let same = table.len() == v.index.cells.len()
            && origin.iter().enumerate().all(|(n, o)| *o == Some(n));
        let signed = v.index.section(SECTION_SIGNATURES).is_some();
        let index_at = w.pos;
        let mut sections: Vec<(u64, Vec<u8>)> = v
            .index
            .sections
            .iter()
            .filter(|s| s.id != SECTION_PREVIOUS)
            .filter(|s| same || (s.id != SECTION_DIGESTS && s.id != SECTION_SIGNATURES))
            .map(|s| (s.id, s.body.clone()))
            .collect();
        if signed && !same {
            unsigned.push(k as u32 + 1);
        }
        if let Some(written) = v.written {
            // The first kept version's link points at itself: the chain starts there (§6.3).
            // It is never the last, which a recovery block may move: at least two are kept.
            let to = previous.unwrap_or(index_at);
            sections.push((SECTION_PREVIOUS, layout::previous_section(to, written)));
        }
        sections.sort_by_key(|(id, _)| *id);
        let sections: Vec<(u64, &[u8])> = sections.iter().map(|(i, b)| (*i, &b[..])).collect();
        let row_ids = envelope.as_ref().map(|_| ids.as_slice());
        let entries = v.index.items.items.len() as u64;
        let raw = layout::encode_index_with(&table, row_ids, entries, &items, &sections);
        // The recovery data, one block for the whole file, before the last index.
        let last = k + 1 == old.len();
        let recovery = recovery.filter(|_| last).map(|a| (a, threads));
        let index_at = w.index(raw, level, &envelope, recovery, cx)?;
        previous = Some(index_at);
    }
    w.out.flush().map_err(|e| write_error(&e))?;
    w.out
        .get_ref()
        .sync_all()
        .map_err(|e| Error::io("writing the archive", &e))?;
    Ok(Kept {
        versions: old.len() as u32,
        unsigned,
    })
}

/// The new file, and how much of it is written.
struct Out {
    out: BufWriter<std::fs::File>,
    pos: u64,
}

impl Out {
    fn put(&mut self, bytes: &[u8]) -> Result<()> {
        self.out.write_all(bytes).map_err(|e| write_error(&e))?;
        self.pos += bytes.len() as u64;
        Ok(())
    }

    /// A cell block for `cell` as it was stored, numbered `number`, with `journal` (`items` of
    /// them): its record, then `data`, its bytes as they were in the file. Returns the cell as the
    /// new table lists it.
    #[allow(clippy::too_many_arguments)]
    fn cell(
        &mut self,
        cell: &Cell,
        number: u32,
        journal: Vec<u8>,
        items: u32,
        data: Vec<u8>,
        id: Option<[u8; 32]>,
        level: super::Level,
        envelope: &Option<Arc<Envelope>>,
    ) -> Result<Cell> {
        let journal_raw = journal.len();
        let (journal, journal_zstd) = pack_small(journal, level)?;
        let len =
            |n: usize| u32::try_from(n).map_err(|_| Error::limit("bhive: a journal too large"));
        let record = Record {
            number,
            raw: cell.raw,
            stored: cell.stored,
            coder: cell.coder,
            param: cell.param,
            journal_zstd,
            journal_items: items,
            journal_raw: len(journal_raw)?,
            journal_stored: len(journal.len())?,
            checksum: cell.checksum,
        };
        let head = record.encode(&journal);
        match (envelope, id) {
            (Some(env), Some(id)) => {
                let sealed = u32::try_from(data.len())
                    .map_err(|_| Error::limit("bhive: a sealed cell too large"))?;
                let block = env.record_block(self.pos, &id, &head, &journal, sealed)?;
                self.put(&block)?;
            }
            (Some(_), None) => {
                return Err(Error::new(
                    ErrorKind::Io,
                    "bhive: a sealed cell without its id",
                ));
            }
            (None, _) => {
                self.put(&head)?;
                self.put(&journal)?;
            }
        }
        let offset = self.pos;
        self.put(&data)?;
        Ok(record.cell(offset))
    }

    /// The index block for `raw`, sealed in an encrypted archive, and its footer; with
    /// `recovery`, a recovery block before them that covers the file (docs/bhive.md §14).
    /// Returns where the index block starts.
    fn index(
        &mut self,
        raw: Vec<u8>,
        level: super::Level,
        envelope: &Option<Arc<Envelope>>,
        recovery: Option<(Amount, u32)>,
        cx: &mut dyn Ctx,
    ) -> Result<u64> {
        let head = IndexHead {
            zstd: false,
            stored: 0,
            raw: raw.len() as u64,
            checksum: checksum(&raw),
        };
        let (stored, zstd) = pack_small(raw, level)?;
        let head = IndexHead {
            zstd,
            stored: stored.len() as u64,
            ..head
        };
        let block = match envelope {
            Some(env) => {
                let mut inner = head.encode().to_vec();
                inner.extend_from_slice(&stored);
                env.index_block(&inner)?
            }
            None => {
                let mut block = head.encode().to_vec();
                block.extend_from_slice(&stored);
                block
            }
        };
        if let Some((amount, threads)) = recovery {
            // Read back from the file: what the buffer holds goes first.
            self.out.flush().map_err(|e| write_error(&e))?;
            let file = self.out.get_mut();
            let back = file
                .try_clone()
                .map_err(|e| Error::io("opening the archive to read", &e))?;
            self.pos += parity::write_part(&back, file, 0, self.pos, &block, amount, threads, cx)?;
        }
        let offset = self.pos;
        self.put(&block)?;
        self.put(&layout::footer(offset))?;
        Ok(offset)
    }
}
