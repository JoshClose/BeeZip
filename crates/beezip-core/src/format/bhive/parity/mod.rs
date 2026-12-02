//! Recovery data (docs/bhive.md §14; docs/M17.md): Reed–Solomon blocks inside a `.bhive` that
//! rebuild damaged parts of it byte for byte.
//!
//! - **One block, right before an index block,** covers its *part*: the file from `start` to the
//!   end of the footer after that index, less the block itself. An archive written at once is one
//!   part; an edit in place that keeps recovery data adds a part for what it appended.
//! - **Nothing points at it and no index changes,** so it is added without a key, signatures stay
//!   valid, and every version 1 reader reads the file as before (docs/M17.md S1).
//! - **Damage is found** by an XXH3-64 for every block, in two copies of the table; a block is
//!   good when it matches either. **Mending** rebuilds the damaged data blocks, then the block
//!   itself, so the file comes back byte for byte.
//!
//! [`code`] is the code; `block.rs` the block's layout, `scan.rs` finding it, `work.rs` checking,
//! encoding and mending a part, `media.rs` what they read and write through.

pub mod block;
pub mod code;
mod media;
mod scan;
mod work;

#[cfg(test)]
mod damage;

use std::{
    fmt,
    fs::File,
    io::{Cursor, Write},
    ops::Range,
    path::{Path, PathBuf},
    str::FromStr,
};

pub use media::{ReadAt, WriteAt};
use scan::Found;
use work::{Assessed, Covered};

use crate::{
    Ctx, Error, ErrorKind, Meter, Result, codec::resolve_threads, io::Counter, safefs::Partial,
};

/// The most recovery blocks BeeZip writes for a part: the work grows with them (docs/M17.md S2).
pub const MAX_RECOVERY_BLOCKS: u32 = 128;
/// The least recovery data for a part, or the whole part when it is smaller.
pub const FLOOR: u64 = 64 * 1024;
/// The most a percentage may ask for.
pub const MAX_PERCENT: u16 = 5_000;

/// How much recovery data to write for each part.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Amount {
    /// Hundredths of a percent of the part it covers: `300` is 3 %. From 1 to [`MAX_PERCENT`].
    Percent(u16),
    /// Bytes of recovery blocks, at least 1.
    Bytes(u64),
}

/// An amount, or none: what `--recovery-data` takes (`3%`, `0.5%`, `50MiB`, `off`).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Setting {
    Off,
    Amount(Amount),
}

impl Setting {
    pub fn amount(self) -> Option<Amount> {
        match self {
            Setting::Off => None,
            Setting::Amount(a) => Some(a),
        }
    }
}

impl FromStr for Amount {
    type Err = Error;

    fn from_str(s: &str) -> Result<Self> {
        let t = s.trim();
        let bad = || {
            Error::invalid_args(format!(
                "`{s}` isn't an amount of recovery data: give a percentage (`3%`) or a size (`50MiB`)"
            ))
        };
        if let Some(p) = t.strip_suffix('%') {
            let p = p.trim();
            let (whole, frac) = p.split_once('.').unwrap_or((p, ""));
            if whole.is_empty() && frac.is_empty()
                || frac.len() > 2
                || !whole
                    .chars()
                    .chain(frac.chars())
                    .all(|c| c.is_ascii_digit())
            {
                return Err(bad());
            }
            let whole: u32 = if whole.is_empty() {
                0
            } else {
                whole.parse().map_err(|_| bad())?
            };
            let frac: u32 = format!("{frac:0<2}").parse().map_err(|_| bad())?;
            let hundredths = whole
                .checked_mul(100)
                .and_then(|w| w.checked_add(frac))
                .ok_or_else(bad)?;
            if hundredths == 0 || hundredths > u32::from(MAX_PERCENT) {
                return Err(Error::invalid_args(format!(
                    "recovery data of {t}: give more than 0% and at most {}%",
                    MAX_PERCENT / 100
                )));
            }
            return Ok(Amount::Percent(hundredths as u16));
        }
        let split = t
            .find(|c: char| !c.is_ascii_digit() && c != '.')
            .unwrap_or(t.len());
        let (num, unit) = t.split_at(split);
        let unit = unit.trim().to_ascii_lowercase();
        let scale: u64 = match unit.as_str() {
            "" | "b" => 1,
            "kib" | "k" => 1 << 10,
            "mib" | "m" => 1 << 20,
            "gib" | "g" => 1 << 30,
            "tib" | "t" => 1 << 40,
            "kb" => 1_000,
            "mb" => 1_000_000,
            "gb" => 1_000_000_000,
            "tb" => 1_000_000_000_000,
            _ => return Err(bad()),
        };
        let value: f64 = num.parse().map_err(|_| bad())?;
        let bytes = (value * scale as f64).ceil();
        if !(bytes >= 1.0 && bytes < 2f64.powi(63)) {
            return Err(bad());
        }
        Ok(Amount::Bytes(bytes as u64))
    }
}

impl FromStr for Setting {
    type Err = Error;

    fn from_str(s: &str) -> Result<Self> {
        match s.trim().to_ascii_lowercase().as_str() {
            "off" | "none" | "no" | "0" | "0%" => Ok(Setting::Off),
            _ => s.parse().map(Setting::Amount),
        }
    }
}

impl fmt::Display for Amount {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match *self {
            Amount::Percent(h) if h % 100 == 0 => write!(f, "{}%", h / 100),
            Amount::Percent(h) if h % 10 == 0 => write!(f, "{}.{}%", h / 100, (h % 100) / 10),
            Amount::Percent(h) => write!(f, "{}.{:02}%", h / 100, h % 100),
            Amount::Bytes(b) => write!(f, "{b} B"),
        }
    }
}

impl fmt::Display for Setting {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Setting::Off => f.write_str("off"),
            Setting::Amount(a) => a.fmt(f),
        }
    }
}

/// The blocks of a part's recovery data: what [`shape`] chooses, and a block's head records.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Shape {
    /// B: a multiple of [`code::CHUNK`].
    pub block_size: u32,
    /// n, at least 1.
    pub data_blocks: u32,
    /// k, at least 1; `n + k ≤ 65,536`.
    pub recovery_blocks: u32,
}

impl Shape {
    /// The recovery blocks' bytes.
    pub fn recovery_bytes(&self) -> u64 {
        u64::from(self.block_size) * u64::from(self.recovery_blocks)
    }
}

/// The blocks BeeZip writes for a part of `covered` bytes (docs/M17.md §3.4): at most
/// [`MAX_RECOVERY_BLOCKS`], at least [`FLOOR`] of them or the whole part, never more than the
/// part, and blocks big enough that `n + k ≤ 65,536`.
pub fn shape(covered: u64, amount: Amount) -> Shape {
    let covered = covered.max(1);
    let asked = match amount {
        Amount::Percent(h) => covered.saturating_mul(u64::from(h)).div_ceil(10_000),
        Amount::Bytes(b) => b,
    };
    let want = asked.min(covered).max(covered.min(FLOOR)).max(1);
    let chunk = code::CHUNK as u64;
    let round = |v: u64| v.div_ceil(chunk) * chunk;
    let for_k = round(want.div_ceil(u64::from(MAX_RECOVERY_BLOCKS)));
    let for_n = round(covered.div_ceil(u64::from(code::MAX_BLOCKS - MAX_RECOVERY_BLOCKS)));
    let b = for_k
        .max(for_n)
        .max(chunk)
        .min(u64::from(u32::MAX) / chunk * chunk);
    Shape {
        block_size: b as u32,
        data_blocks: covered.div_ceil(b) as u32,
        recovery_blocks: want.div_ceil(b).clamp(1, u64::from(MAX_RECOVERY_BLOCKS)) as u32,
    }
}

/// One part and the block that covers it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Part {
    /// The part: from `start` to `end`, less the block.
    pub start: u64,
    pub end: u64,
    /// The block: where it starts, and its length.
    pub offset: u64,
    pub len: u64,
    /// What the writer was asked for; `None` when it was a size.
    pub amount: Option<Amount>,
    pub shape: Shape,
}

impl Part {
    /// Separate damaged places it mends: one block each.
    pub fn places(&self) -> u32 {
        self.shape.recovery_blocks
    }

    /// The longest run of damage it mends.
    pub fn run(&self) -> u64 {
        self.shape.recovery_bytes()
    }
}

/// The recovery data a file has.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct RecoveryInfo {
    /// First part first.
    pub parts: Vec<Part>,
    /// Bytes no block covers: what a writer without recovery data appended.
    pub uncovered: Vec<Range<u64>>,
    pub file_len: u64,
}

impl RecoveryInfo {
    /// The recovery blocks' bytes, every part's.
    pub fn bytes(&self) -> u64 {
        self.parts.iter().map(|p| p.len).sum()
    }

    /// The amount the last part was written with: what an edit in place keeps.
    pub fn amount(&self) -> Option<Amount> {
        self.parts.last().and_then(|p| p.amount)
    }
}

/// The damage found in a part.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PartDamage {
    pub part: Part,
    /// Data blocks that can't be read or match neither copy of their checksum.
    pub data_blocks: u32,
    /// Recovery blocks likewise: each is one block fewer to mend with.
    pub recovery_blocks: u32,
    /// The data blocks' bytes, as far as they lie in the file.
    pub bytes: u64,
    /// Copies of the block's head and of its checksums that aren't as written (at most 4):
    /// mending writes them again.
    pub copies: u32,
    /// Whether the good recovery blocks are enough.
    pub mendable: bool,
}

/// What [`check`] found.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CheckReport {
    pub info: RecoveryInfo,
    /// The parts with damage, data or recovery blocks.
    pub damage: Vec<PartDamage>,
}

impl CheckReport {
    pub fn damaged(&self) -> bool {
        !self.damage.is_empty()
    }

    /// Every damaged part can be mended.
    pub fn mendable(&self) -> bool {
        self.damage.iter().all(|d| d.mendable)
    }
}

/// Where [`mend`] writes.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum MendTo {
    /// Beside the archive: `name (repaired).bhive`, or `name (repaired 2).bhive`…
    Beside,
    /// This file, which must not exist.
    File(PathBuf),
    /// Over the archive.
    InPlace,
}

/// What [`mend`] did.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct MendReport {
    /// Where the mended archive is.
    pub out: PathBuf,
    /// The parts mended.
    pub mended: Vec<PartDamage>,
    /// The parts with more damage than their recovery data mends, left as they were.
    pub unmendable: Vec<PartDamage>,
}

/// What [`add`] did.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct AddReport {
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The part it added, covering the whole file.
    pub part: Part,
}

impl Found {
    fn info(&self) -> RecoveryInfo {
        RecoveryInfo {
            parts: self.heads.iter().map(block::Head::part).collect(),
            uncovered: self.uncovered.clone(),
            file_len: self.len,
        }
    }
}

fn open(path: &Path) -> Result<(File, u64)> {
    let file =
        File::open(path).map_err(|e| Error::io(format!("opening {}", path.display()), &e))?;
    let len = file
        .metadata()
        .map_err(|e| Error::io(format!("reading {}", path.display()), &e))?
        .len();
    Ok((file, len))
}

fn name_of(path: &Path) -> String {
    path.file_name().map_or_else(
        || path.display().to_string(),
        |n| n.to_string_lossy().into_owned(),
    )
}

/// The recovery data `path` has, found from its end (each part's block lies right before its
/// index) or, when the end is damaged, by scanning for heads that agree with where they lie.
/// `None` when it has none.
pub fn find(path: &Path) -> Result<Option<RecoveryInfo>> {
    let (file, len) = open(path)?;
    find_in(&file, len, &mut crate::SimpleCtx::new())
}

/// [`find`] in the `len` bytes of `src`.
#[doc(hidden)]
pub fn find_in(src: &dyn ReadAt, len: u64, cx: &mut dyn Ctx) -> Result<Option<RecoveryInfo>> {
    Ok(scan::find(src, len, cx)?.map(|f| f.info()))
}

/// Reads every byte the recovery data covers against its checksums, on every core. A range that
/// can't be read is damage, not an error. `None` when the file has no recovery data.
pub fn check(path: &Path, cx: &mut dyn Ctx) -> Result<Option<CheckReport>> {
    check_with(path, 0, cx)
}

/// [`check`] on up to `threads` threads: 0 is one for each logical core.
pub fn check_with(path: &Path, threads: u32, cx: &mut dyn Ctx) -> Result<Option<CheckReport>> {
    let (file, len) = open(path)?;
    check_in_with(&file, len, threads, cx)
}

/// [`check`] of the `len` bytes of `src`.
#[doc(hidden)]
pub fn check_in(src: &dyn ReadAt, len: u64, cx: &mut dyn Ctx) -> Result<Option<CheckReport>> {
    check_in_with(src, len, 0, cx)
}

fn check_in_with(
    src: &dyn ReadAt,
    len: u64,
    threads: u32,
    cx: &mut dyn Ctx,
) -> Result<Option<CheckReport>> {
    let Some(found) = scan::find(src, len, cx)? else {
        return Ok(None);
    };
    let assessed = assess_all(&found, src, threads, cx)?;
    Ok(Some(CheckReport {
        info: found.info(),
        damage: assessed
            .iter()
            .filter(|a| a.damaged())
            .map(Assessed::damage)
            .collect(),
    }))
}

/// Every part found, checked on up to `threads` threads (0 is every logical core).
fn assess_all(
    found: &Found,
    src: &dyn ReadAt,
    threads: u32,
    cx: &mut dyn Ctx,
) -> Result<Vec<Assessed>> {
    let done = Counter::new();
    let total = found.heads.iter().map(work::to_read).sum();
    let meter = Meter::new(done.clone(), Some(total));
    let threads = resolve_threads(threads) as usize;
    found
        .heads
        .iter()
        .map(|head| {
            let covered = Covered {
                head,
                src,
                len: found.len,
                after: None,
            };
            work::assess(&covered, threads, &done, &meter, cx)
        })
        .collect()
}

/// Mends every damaged part it can, rebuilding its data blocks and then its block, and writes the
/// result as `to` says. A part past its limit is left as it was and reported. `InvalidArgs` when
/// the file has no recovery data. When nothing could be mended (nothing was damaged, or nothing
/// damaged mends), nothing is written, and the report's `out` is the archive itself.
pub fn mend(path: &Path, to: &MendTo, cx: &mut dyn Ctx) -> Result<MendReport> {
    mend_with(path, to, 0, cx)
}

/// [`mend`] on up to `threads` threads: 0 is one for each logical core.
pub fn mend_with(path: &Path, to: &MendTo, threads: u32, cx: &mut dyn Ctx) -> Result<MendReport> {
    let engine = code::Engine::new(threads);
    let name = name_of(path);
    let (file, len) = open(path)?;
    let Some(found) = scan::find(&file, len, cx)? else {
        return Err(Error::invalid_args(format!(
            "{name} has no recovery data to mend it with"
        )));
    };
    let assessed = assess_all(&found, &file, threads, cx)?;
    let (mendable, unmendable): (Vec<&Assessed>, Vec<&Assessed>) = assessed
        .iter()
        .filter(|a| a.damaged())
        .partition(|a| a.mendable());
    let mut report = MendReport {
        out: path.to_path_buf(),
        mended: Vec::new(),
        unmendable: unmendable.iter().map(|a| a.damage()).collect(),
    };
    if mendable.is_empty() {
        return Ok(report);
    }
    let done = Counter::new();
    let total = len + mendable.iter().map(|a| work::to_read(&a.head)).sum::<u64>();
    let meter = Meter::new(done.clone(), Some(total));
    let mut mend_all = |out: &mut dyn WriteAt, cx: &mut dyn Ctx| -> Result<()> {
        for a in &mendable {
            let covered = Covered {
                head: &a.head,
                src: &file,
                len,
                after: None,
            };
            let mut mcx = crate::MeteredCtx::new(cx, &meter);
            if work::mend_part(a, &covered, out, &engine, &done, &mut mcx)? {
                report.mended.push(a.damage());
            } else {
                // A block that read before didn't now, or the result didn't check out.
                report.unmendable.push(PartDamage {
                    mendable: false,
                    ..a.damage()
                });
            }
        }
        Ok(())
    };
    let target = match to {
        MendTo::InPlace => {
            let target = crate::edit::swap::Target::check(path)?;
            let locked = super::append::lock(&target.path, &target.name)?;
            mend_all(&mut &locked, cx)?;
            locked
                .sync_all()
                .map_err(|e| Error::io(format!("writing {name}"), &e))?;
            drop(mend_all);
            return Ok(report);
        }
        MendTo::Beside => beside(path),
        MendTo::File(p) => p.clone(),
    };
    let taken = |p: &Path| {
        std::fs::symlink_metadata(p).is_ok().then(|| {
            Error::new(
                ErrorKind::Conflict,
                format!("`{}` already exists", p.display()),
            )
        })
    };
    if let Some(e) = taken(&target) {
        return Err(e);
    }
    let dir = match target.parent() {
        Some(p) if !p.as_os_str().is_empty() => p.to_path_buf(),
        _ => PathBuf::from("."),
    };
    let partial = Partial::create(&dir, &format!(".{}", name_of(&target)))?;
    let mut out = partial.try_clone()?;
    work::copy(&file, len, &mut out, &done, &meter, cx)?;
    mend_all(&mut out, cx)?;
    drop(mend_all);
    if report.mended.is_empty() {
        return Ok(report);
    }
    out.flush()
        .and_then(|()| out.sync_all())
        .map_err(|e| Error::io(format!("writing {}", target.display()), &e))?;
    drop(out);
    if let Some(e) = taken(&target) {
        return Err(e);
    }
    partial.persist(&target)?;
    report.out = target;
    Ok(report)
}

/// `name (repaired).bhive` beside `path`, or `name (repaired 2).bhive`, and so on: the first that
/// isn't taken.
fn beside(path: &Path) -> PathBuf {
    let dir = path.parent().unwrap_or(Path::new(""));
    let stem = path
        .file_stem()
        .map_or_else(String::new, |s| s.to_string_lossy().into_owned());
    let ext = path
        .extension()
        .map_or_else(String::new, |e| format!(".{}", e.to_string_lossy()));
    (1u32..)
        .map(|i| match i {
            1 => dir.join(format!("{stem} (repaired){ext}")),
            _ => dir.join(format!("{stem} (repaired {i}){ext}")),
        })
        .find(|p| std::fs::symlink_metadata(p).is_err())
        .unwrap_or_else(|| dir.join(format!("{stem} (repaired){ext}")))
}

/// [`mend`] of `src` in memory: the mended bytes, or `None` when nothing was mended. For
/// fuzzing and tests.
#[doc(hidden)]
pub fn mend_bytes(src: &[u8], cx: &mut dyn Ctx) -> Result<Option<(Vec<u8>, MendReport)>> {
    let len = src.len() as u64;
    let Some(found) = scan::find(&src, len, cx)? else {
        return Ok(None);
    };
    let assessed = assess_all(&found, &src, 0, cx)?;
    let engine = code::Engine::new(0);
    let mut out = Cursor::new(src.to_vec());
    let mut report = MendReport {
        out: PathBuf::new(),
        mended: Vec::new(),
        unmendable: Vec::new(),
    };
    let done = Counter::new();
    for a in assessed.iter().filter(|a| a.damaged()) {
        let covered = Covered {
            head: &a.head,
            src: &src,
            len,
            after: None,
        };
        if work::mend_part(a, &covered, &mut out, &engine, &done, cx)? {
            report.mended.push(a.damage());
        } else {
            report.unmendable.push(PartDamage {
                mendable: false,
                ..a.damage()
            });
        }
    }
    Ok((!report.mended.is_empty()).then(|| (out.into_inner(), report)))
}

/// The current version's index block: the bytes from the index offset the last footer gives up
/// to that footer, when they are one (a plain index that checks out, or a sealed one of the
/// length its head says). `None` when the file doesn't end in a complete version.
fn current_index_block(src: &dyn ReadAt, len: u64) -> Option<Vec<u8>> {
    use super::layout::{
        FOOTER_LEN, INDEX_HEAD_LEN, INDEX_TAG, IndexHead, SEALED_INDEX_HEAD_LEN, SEALED_INDEX_TAG,
        checksum, parse_footer,
    };
    let footer_at = len.checked_sub(FOOTER_LEN as u64)?;
    let mut footer = [0u8; FOOTER_LEN];
    src.read_exact_at(footer_at, &mut footer).ok()?;
    let at = parse_footer(&footer)?;
    if at >= footer_at || footer_at - at > (1 << 34) {
        return None;
    }
    let mut block = vec![0u8; (footer_at - at) as usize];
    src.read_exact_at(at, &mut block).ok()?;
    let tag: [u8; 4] = block.get(..4)?.try_into().ok()?;
    match tag {
        INDEX_TAG => {
            let head = IndexHead::parse(block.get(..INDEX_HEAD_LEN)?).ok()?;
            let stored = &block[INDEX_HEAD_LEN..];
            if stored.len() as u64 != head.stored {
                return None;
            }
            let raw = match head.zstd {
                true => super::coder::unzstd(stored, head.raw as usize, "the index").ok()?,
                false => stored.to_vec(),
            };
            (checksum(&raw) == head.checksum).then_some(block)
        }
        SEALED_INDEX_TAG => {
            let sealed = u64::from_le_bytes(block.get(8..16)?.try_into().ok()?);
            (block.len() as u64 == SEALED_INDEX_HEAD_LEN as u64 + sealed).then_some(block)
        }
        _ => None,
    }
}

/// Writes the recovery block of a writer's part (docs/bhive.md §14.4): the part from `start`,
/// its bytes up to `offset` read back through `back`, then `index`, the index block still to be
/// written, and its footer. The block goes at `offset` of `out`, which is left at its end.
/// Returns its length.
#[allow(clippy::too_many_arguments)]
pub(crate) fn write_part(
    back: &dyn ReadAt,
    out: &mut dyn WriteAt,
    start: u64,
    offset: u64,
    index: &[u8],
    amount: Amount,
    threads: u32,
    cx: &mut dyn Ctx,
) -> Result<u64> {
    use super::layout::{FOOTER_LEN, footer};
    let after_len = index.len() as u64 + FOOTER_LEN as u64;
    let covered = offset - start + after_len;
    let head = block::Head::new(
        Some(amount),
        shape(covered, amount),
        start,
        offset,
        after_len,
    );
    let mut after = index.to_vec();
    after.extend_from_slice(&footer(head.block_end()));
    let covered = Covered {
        head: &head,
        src: back,
        len: offset,
        after: Some(&after),
    };
    let engine = code::Engine::new(threads);
    Ok(work::write_block(&covered, out, &engine, cx)?.block_len())
}

/// The amount an edit keeps (docs/bhive.md §14.4): the last part's, when the version whose index
/// block lies at `index` and whose footer ends at `end` has a block before it.
pub(crate) fn kept_amount(src: &dyn ReadAt, index: u64, end: u64) -> Option<Amount> {
    let at = index.checked_sub(block::HEAD_LEN as u64)?;
    let mut h = [0u8; block::HEAD_LEN];
    src.read_exact_at(at, &mut h).ok()?;
    let head = block::Head::at(&h, at)?;
    (head.end == end && head.block_end() == index).then(|| head.kept_amount())
}

/// The amount an edit that writes `r`'s archive anew keeps (docs/bhive.md §14.4): its last
/// part's, read from `path`, the archive's file.
pub(crate) fn kept_by(r: &super::BhiveReader, path: &Path) -> Option<Amount> {
    let place = r.place()?;
    let file = File::open(path).ok()?;
    kept_amount(&file, place.index, place.end)
}

/// Bytes a reader steps over at `pos`: the length of the recovery block whose first head lies
/// there and checks out (docs/bhive.md §8).
pub(crate) fn block_at(head: &[u8], pos: u64) -> Option<u64> {
    block::Head::parse(head)
        .filter(|h| h.offset == pos)
        .map(|h| h.block_len())
}

/// Cuts the file back to its length before [`add`] began, unless it finished.
struct Grown<'a> {
    file: &'a File,
    len: u64,
    done: bool,
}

impl Drop for Grown<'_> {
    fn drop(&mut self) {
        if !self.done {
            // A file left longer ends in a partial append, which readers look back past and
            // `repair` cuts off (docs/bhive.md §3.3).
            let _ = super::history::cut_back(self.file, self.len);
        }
    }
}

/// What [`add`] appends to the `len` bytes of `src`: its block's head, and the copy of the
/// current index block and the footer that follow the block.
fn planned_add(
    src: &dyn ReadAt,
    len: u64,
    amount: Amount,
    name: &str,
    threads: u32,
    cx: &mut dyn Ctx,
) -> Result<(block::Head, Vec<u8>)> {
    use super::layout::{FOOTER_LEN, footer};
    let mut after = current_index_block(src, len).ok_or_else(|| {
        Error::corrupt(format!(
            "{name} doesn't end in a complete version of a .bhive: repair it first"
        ))
    })?;
    if let Some(found) = scan::find(src, len, cx)? {
        let assessed = assess_all(&found, src, threads, cx)?;
        if assessed.iter().any(Assessed::damaged) {
            return Err(Error::corrupt(format!(
                "{name} is damaged: repair it before adding recovery data, which would keep the                  damage"
            )));
        }
    }
    let after_len = after.len() as u64 + FOOTER_LEN as u64;
    let head = block::Head::new(
        Some(amount),
        shape(len + after_len, amount),
        0,
        len,
        after_len,
    );
    after.extend_from_slice(&footer(head.block_end()));
    Ok((head, after))
}

/// Adds recovery data covering the whole file: a block, a copy of the current index block and a
/// footer, appended as an edit in place is (docs/M17.md §4). Needs no key; keeps the signatures
/// and the versions. A file whose recovery data finds damage is refused: mend it first, or the
/// new block would keep the damage.
pub fn add(path: &Path, amount: Amount, cx: &mut dyn Ctx) -> Result<AddReport> {
    add_with(path, amount, 0, cx)
}

/// [`add`] on up to `threads` threads: 0 is one for each logical core.
pub fn add_with(path: &Path, amount: Amount, threads: u32, cx: &mut dyn Ctx) -> Result<AddReport> {
    use super::layout::FOOTER_LEN;
    let target = crate::edit::swap::Target::check(path)?;
    let name = target.name.clone();
    let file = super::append::lock(&target.path, &name)?;
    let len = file
        .metadata()
        .map_err(|e| Error::io(format!("reading {name}"), &e))?
        .len();
    let (head, after) = planned_add(&file, len, amount, &name, threads, cx)?;
    let mut grown = Grown {
        file: &file,
        len,
        done: false,
    };
    let covered = Covered {
        head: &head,
        src: &file,
        len,
        after: Some(&after),
    };
    let written = |e: &std::io::Error| Error::io(format!("writing {name}"), e);
    let mut out = &file;
    let head = work::write_block(&covered, &mut out, &code::Engine::new(threads), cx)?;
    // The block and the index on the disk before the footer that makes them the archive's
    // (docs/bhive.md §3.3).
    let (index, footer) = after.split_at(after.len() - FOOTER_LEN);
    out.write_all_at(head.block_end(), index)
        .and_then(|()| file.sync_data())
        .map_err(|e| written(&e))?;
    cx.check()?;
    out.write_all_at(head.block_end() + index.len() as u64, footer)
        .and_then(|()| file.sync_data())
        .map_err(|e| written(&e))?;
    grown.done = true;
    Ok(AddReport {
        bytes_before: len,
        bytes_after: head.end,
        part: head.part(),
    })
}

/// [`add`] to `src` in memory: the bytes with the recovery data added. For the fixtures and
/// tests.
#[doc(hidden)]
pub fn add_bytes(src: &[u8], amount: Amount, cx: &mut dyn Ctx) -> Result<Vec<u8>> {
    let len = src.len() as u64;
    let (head, after) = planned_add(&src, len, amount, "the archive", 0, cx)?;
    let mut out = Cursor::new(src.to_vec());
    let covered = Covered {
        head: &head,
        src: &src,
        len,
        after: Some(&after),
    };
    let head = work::write_block(&covered, &mut out, &code::Engine::new(0), cx)?;
    out.write_all_at(head.block_end(), &after)
        .map_err(|e| Error::io("writing the archive", &e))?;
    Ok(out.into_inner())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn amounts_parse_and_print() {
        let p = |s: &str| s.parse::<Amount>().unwrap();
        assert_eq!(p("3%"), Amount::Percent(300));
        assert_eq!(p("0.5%"), Amount::Percent(50));
        assert_eq!(p(" 12.25 % "), Amount::Percent(1_225));
        assert_eq!(p(".5%"), Amount::Percent(50));
        assert_eq!(p("50MiB"), Amount::Bytes(50 << 20));
        assert_eq!(p("1.5 GiB"), Amount::Bytes(3 << 29));
        assert_eq!(p("64k"), Amount::Bytes(64 << 10));
        assert_eq!(p("2MB"), Amount::Bytes(2_000_000));
        assert_eq!(p("4096"), Amount::Bytes(4096));
        for bad in [
            "", "%", "0%", "50.5%", "51%", "1.234%", "x%", "3 lots", "0", "-5MiB",
        ] {
            assert!(bad.parse::<Amount>().is_err(), "{bad} parsed");
        }
        assert_eq!("off".parse::<Setting>().unwrap(), Setting::Off);
        assert_eq!(
            "3%".parse::<Setting>().unwrap(),
            Setting::Amount(Amount::Percent(300))
        );
        for (h, s) in [(300, "3%"), (50, "0.5%"), (1_225, "12.25%"), (5, "0.05%")] {
            assert_eq!(Amount::Percent(h).to_string(), s);
        }
    }

    #[test]
    fn shapes_follow_the_rules() {
        let gib = 1u64 << 30;
        let s = shape(gib, Amount::Percent(300));
        assert_eq!(s.recovery_blocks, MAX_RECOVERY_BLOCKS);
        assert!(s.recovery_bytes() >= gib * 3 / 100);
        assert_eq!(s.block_size % 64, 0);
        // A small part gets the floor, or all of it.
        let s = shape(200 * 1024, Amount::Percent(100));
        assert!(s.recovery_bytes() >= FLOOR);
        let s = shape(3_000, Amount::Percent(100));
        assert!(s.recovery_bytes() >= 3_000);
        assert!(s.recovery_bytes() < 3_000 + 64 * u64::from(s.recovery_blocks));
        // A size bigger than the part is the part.
        let s = shape(10_000, Amount::Bytes(gib));
        assert!(s.recovery_bytes() < 10_000 + 64 * 128);
        // A huge part at a tiny amount still fits the field (up to 65,408 blocks of 4 GiB).
        for covered in [1, 63, 64, 65, 1 << 20, 1 << 40, (1u64 << 44) + 7] {
            for a in [
                Amount::Percent(1),
                Amount::Percent(5_000),
                Amount::Bytes(1),
                Amount::Bytes(u64::MAX / 4),
            ] {
                let s = shape(covered, a);
                assert!(
                    s.data_blocks >= 1 && s.recovery_blocks >= 1,
                    "{covered} {a:?}"
                );
                assert!(
                    s.data_blocks + s.recovery_blocks <= code::MAX_BLOCKS,
                    "{covered} {a:?} {s:?}"
                );
                assert!(u64::from(s.data_blocks) * u64::from(s.block_size) >= covered);
            }
        }
    }
}
