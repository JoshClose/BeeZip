//! Editing (docs/M5.md §3). An edit writes a new archive beside the old one and swaps it in
//! ([`swap`]), except a `.bhive`'s, which is added to in place when it keeps its level and its
//! keys (docs/M15.md §3). [`rewrite`] writes an archive from a source's entries, copied as they
//! are where the writer can ([`crate::ArchiveWriter::copy_from`]) and decoded otherwise
//! ([`generic`]), then new files from disk. [`edit`] adds, removes or renames entries of an
//! archive, or brings them up to date with files on disk ([`update`]); [`convert`] writes its
//! entries to another.

pub mod generic;
mod put;
pub mod sign;
pub mod swap;
mod update;

pub use put::PutOptions;

use std::{
    collections::{HashMap, HashSet},
    fs,
    path::{Path, PathBuf},
};

use crate::{
    CodecId, Ctx, Error, ErrorKind, Meter, MeteredCtx, OverwriteChoice, Result,
    format::{
        ArchiveReader, ArchiveWriter, Encryption, Entry, EntryKind, FormatId, Keep, NewEntry,
        NewKind, Selection,
        bhive::{BhiveReader, BhiveWriter, append::Append, parity},
        caps_for, link_target, normalize,
        sevenz::SevenZReader,
        zip::{ZipReader, ZipWriter},
    },
    io::{Counter, WriteSeek},
    ops::{ArchiveKind, CreateOptions, Planned, TAR_CODECS, WriteSpec, add_planned, create_writer},
    safefs::{OverwritePolicy, Partial},
    source::{OpenOptions, Opened, open},
    volume::VolumeWriter,
};

/// One entry of the archive being written (docs/M5.md §3.2).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Item {
    /// An entry of the source, under its own name or a new one.
    Keep(Keep),
    /// A file, folder or link from disk, as `ops::plan` finds them.
    New(Planned),
}

/// An entry that couldn't go into the new archive, and why.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Skipped {
    pub path: String,
    pub reason: String,
}

/// What [`rewrite`] wrote.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct RewriteReport {
    /// Source entries copied without decoding.
    pub copied: u64,
    /// Source entries decoded and encoded again: a changed 7z block's, a compressed tar's, or
    /// any the writer couldn't copy.
    pub recompressed: u64,
    /// Entries written of each kind, from the source and from disk.
    pub files: u64,
    pub dirs: u64,
    pub links: u64,
    /// New files' bytes, read from disk.
    pub bytes_in: u64,
    pub skipped: Vec<Skipped>,
}

/// Writes `items` to `writer` and finishes it: the kept entries in the source's order, copied
/// as they are when `raw` allows and the writer can, decoded otherwise; then the new ones, in
/// `ops::plan`'s order.
pub fn rewrite(
    source: &mut dyn ArchiveReader,
    items: &[Item],
    mut writer: Box<dyn ArchiveWriter>,
    raw: bool,
    cx: &mut dyn Ctx,
) -> Result<RewriteReport> {
    let keeps: Vec<Keep> = items
        .iter()
        .filter_map(|i| match i {
            Item::Keep(k) => Some(k.clone()),
            Item::New(_) => None,
        })
        .collect();
    let news: Vec<Planned> = items
        .iter()
        .filter_map(|i| match i {
            Item::New(p) => Some(p.clone()),
            Item::Keep(_) => None,
        })
        .collect();
    let counter = Counter::new();
    let new_bytes: u64 = news.iter().map(|p| p.entry.size).sum();
    let mut meter = Meter::new(counter.clone(), Some(new_bytes));
    meter.entries_total = Some(items.len() as u64);
    let mut report = RewriteReport::default();

    // The writer hears of every entry first, kept ones as what they'll be written as.
    let mut expected: Vec<NewEntry> = Vec::with_capacity(items.len());
    if !keeps.is_empty() {
        let entries = source.entries(cx)?;
        let by_id: HashMap<usize, &Entry> = entries.iter().map(|e| (e.id, e)).collect();
        for k in &keeps {
            let Some(e) = by_id.get(&k.id) else {
                continue;
            };
            let (kind, size) = match &e.kind {
                EntryKind::File => (NewKind::File, e.size.unwrap_or(0)),
                EntryKind::Hardlink { .. } => (
                    NewKind::File,
                    link_target(entries, e).and_then(|t| t.size).unwrap_or(0),
                ),
                EntryKind::Dir => (NewKind::Dir, 0),
                EntryKind::Symlink { target } => (
                    NewKind::Symlink {
                        target: target.clone(),
                    },
                    0,
                ),
                EntryKind::Other => continue,
            };
            expected.push(NewEntry {
                path: k.path.trim_end_matches('/').to_owned(),
                kind,
                size,
                modified: e.modified,
                created: e.created,
                unix_mode: e.unix_mode,
                dos_attrs: e.dos_attrs,
                source: None,
            });
        }
    }
    expected.extend(news.iter().map(|p| p.entry.clone()));
    expected.retain(|e| writer.holds(&e.kind));
    writer.expect(&expected)?;

    if !keeps.is_empty() {
        // How each kept entry counts, by the source's kinds.
        let kinds: HashMap<usize, EntryKind> = source
            .entries(cx)?
            .iter()
            .map(|e| (e.id, e.kind.clone()))
            .collect();
        let copied = if raw {
            let mut mcx = MeteredCtx::new(cx, &meter);
            writer.copy_from(source, &keeps, &mut mcx)?
        } else {
            crate::format::Copied::nothing(&keeps)
        };
        report.copied = copied.copied;
        report.recompressed = copied.recompressed;
        let rest: HashSet<usize> = copied.rest.iter().copied().collect();
        for k in keeps.iter().filter(|k| !rest.contains(&k.id)) {
            match kinds.get(&k.id) {
                Some(EntryKind::Dir) => report.dirs += 1,
                Some(EntryKind::Symlink { .. }) => report.links += 1,
                _ => report.files += 1,
            }
        }
        meter.entries_done = report.copied + report.recompressed;
        if !rest.is_empty() {
            let rest: Vec<Keep> = keeps.into_iter().filter(|k| rest.contains(&k.id)).collect();
            let decoded = generic::decode_into(source, &mut *writer, &rest, &mut meter, cx)?;
            report.recompressed += decoded.files + decoded.dirs + decoded.links;
            report.files += decoded.files;
            report.dirs += decoded.dirs;
            report.links += decoded.links;
            report.skipped = decoded.skipped;
        }
    }
    let first = meter.entries_done;
    let added = add_planned(&mut *writer, &news, &counter, &mut meter, first, cx)?;
    report.files += added.files;
    report.dirs += added.dirs;
    report.links += added.links;
    writer.finish(cx)?;
    meter.entries_done = items.len() as u64;
    MeteredCtx::new(cx, &meter).report();
    report.bytes_in = counter.get();
    Ok(report)
}

/// A writer for `spec` on `file`, which will become `output`. A zip written to a file can copy
/// another zip's entries byte for byte, since it reads its own output back (docs/M5.md §3.3);
/// a `.bhive` reads its own back for its recovery data (docs/bhive.md §14.4).
pub fn file_writer(
    spec: &WriteSpec,
    file: fs::File,
    output: &Path,
) -> Result<Box<dyn ArchiveWriter>> {
    match spec {
        WriteSpec::Zip(o) => Ok(Box::new(ZipWriter::editing(file, o.clone())?)),
        WriteSpec::Bhive(o) => Ok(Box::new(BhiveWriter::to_file(file, o)?)),
        other => create_writer(other, Box::new(file), output),
    }
}

/// What happens to an entry in an edit, for dry runs.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum Action {
    Add,
    Replace,
    Remove,
    Rename,
    Skip,
}

/// One change an edit makes: `path` is the entry's path afterwards (before, for a removal),
/// `from` its old path for a rename, or the file on disk for an add.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Change {
    pub action: Action,
    pub path: String,
    pub from: Option<String>,
}

/// What to add, and how (`archive.add`, docs/M5.md §7.1).
#[derive(Debug, Clone, Default)]
pub struct AddOptions {
    pub inputs: Vec<PathBuf>,
    /// The folder inside the archive to add into; empty for the top.
    pub dir: String,
    /// An entry with the same path (ignoring case on Windows): ask, replace it, keep it, replace
    /// it when the file is newer, or add the file as `a (1).txt`.
    pub overwrite: OverwritePolicy,
    /// `exclude` and `follow_links`, as for create.
    pub create: CreateOptions,
    /// Add the new files in the clear to an archive whose entries are encrypted.
    pub unencrypted: bool,
}

/// How `archive.update` tells a changed file from an unchanged one (docs/M15.md §2).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub enum Compare {
    /// A different size, or a modification time that differs beyond the format's precision.
    #[default]
    Time,
    /// Different bytes: against a `.bhive`'s file hash, zip's and 7z's CRC-32, or by decoding.
    Content,
}

/// What to bring up to date, and how (`archive.update`, docs/M15.md §2).
#[derive(Debug, Clone, Default)]
pub struct UpdateOptions {
    /// Files and folders on disk; each is stored under its own name, as `archive.add` stores it.
    pub inputs: Vec<PathBuf>,
    /// The folder inside the archive the inputs are stored in; empty for the top.
    pub dir: String,
    pub compare: Compare,
    /// Also take out entries under the inputs' paths whose files are gone.
    pub delete: bool,
    /// `exclude` and `follow_links`, as for create. Excluded paths are neither added nor taken
    /// out.
    pub create: CreateOptions,
    /// Add the new files in the clear to an archive whose entries are encrypted.
    pub unencrypted: bool,
}

/// An edit.
#[derive(Debug, Clone)]
pub enum EditOp {
    Add(AddOptions),
    /// Brings entries up to date with files on disk: adds new files, replaces changed ones, and
    /// with `delete` takes out those that are gone (docs/M15.md §2).
    Update(UpdateOptions),
    /// Removes what the selection matches; a folder takes everything under it.
    Remove(Selection),
    /// Renames an entry, or a folder and everything under it; `to` is the new full path.
    Rename {
        from: String,
        to: String,
    },
    /// Puts what changed in a folder the archive was open as into it (docs/M18.md §3.6).
    Put(PutOptions),
}

#[derive(Debug, Clone, Default)]
pub struct EditOptions {
    pub open: OpenOptions,
    /// Report what would change, and write nothing.
    pub dry_run: bool,
}

/// What an edit did.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct EditReport {
    /// The canonical path of the archive written.
    pub path: PathBuf,
    pub kind: Option<ArchiveKind>,
    pub added: u64,
    pub replaced: u64,
    pub removed: u64,
    pub renamed: u64,
    pub skipped: u64,
    /// The entries the archive has afterwards.
    pub entries: u64,
    pub copied: u64,
    pub recompressed: u64,
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// New files added in the clear to an archive whose entries are encrypted.
    pub unencrypted: u64,
    /// An update's files that hadn't changed, left as they were (docs/M15.md §2).
    pub unchanged: u64,
    /// The edit appended to the archive instead of writing a new one (a `.bhive`, docs/M15.md
    /// §3).
    pub in_place: bool,
    /// A `.bhive`'s bytes only earlier versions use afterwards, which compacting drops.
    pub earlier_bytes: Option<u64>,
    pub dry_run: bool,
    /// Every change, in order; filled for dry runs and for updates.
    pub plan: Vec<Change>,
}

/// `path` as selections compare it: `/`-separated, and folded to lower case on Windows.
fn key(path: &str) -> String {
    let p = normalize(path);
    if cfg!(windows) { p.to_lowercase() } else { p }
}

/// `parent/name`, without doubling the slash.
fn join(parent: &str, name: &str) -> String {
    if parent.is_empty() {
        name.to_owned()
    } else {
        format!("{parent}/{name}")
    }
}

/// The parent folders of a key: `a/b/c` → `a`, `a/b`.
fn parents(key: &str) -> impl Iterator<Item = &str> {
    key.match_indices('/').map(move |(i, _)| &key[..i])
}

/// A name as the archive's users see it, for messages.
fn shown(archive: &Path) -> String {
    archive
        .file_name()
        .map(|n| n.to_string_lossy().into_owned())
        .unwrap_or_else(|| archive.display().to_string())
}

/// The archive kind an edit writes back, or why the archive can't be edited (docs/M5.md
/// §3.7, §3.9).
pub fn editable(name: &str, opened: &mut Opened, cx: &mut dyn Ctx) -> Result<ArchiveKind> {
    let d = &opened.detection;
    let split = || {
        Error::unsupported(format!(
            "{name} is split into volumes, and BeeZip doesn't edit split archives. Convert it \
             to one file (`beezip convert`), or extract it and create it again."
        ))
    };
    if d.joined || d.volumes.len() > 1 {
        return Err(split());
    }
    let (format, codecs) = d.require_archive()?;
    let caps = caps_for(format, &codecs);
    if !(caps.append && caps.delete && caps.rename) {
        return Err(Error::unsupported(match format {
            FormatId::Rar => {
                format!("{name} is a RAR archive, which BeeZip reads but never writes")
            }
            FormatId::Stream => format!(
                "{name} is a compressed file, not an archive; there are no entries to change"
            ),
            FormatId::Deb => format!(
                "{name} is a Debian package, which BeeZip reads but doesn't write: building one is \
                 dpkg-deb's job"
            ),
            FormatId::Rpm => {
                format!("{name} is an RPM package, which BeeZip reads but doesn't write")
            }
            FormatId::Lzh => {
                format!("{name} is an LHA archive, which BeeZip reads but doesn't write")
            }
            FormatId::Arj | FormatId::Ace | FormatId::Arc => format!(
                "{name} is an {} archive, which BeeZip reads but doesn't write",
                format.display_name()
            ),
            FormatId::Zoo => {
                format!("{name} is a ZOO archive, which BeeZip reads but doesn't write")
            }
            FormatId::Xar => {
                format!("{name} is a XAR archive, which BeeZip reads but doesn't write")
            }
            FormatId::Pkg => format!(
                "{name} is a macOS package, which BeeZip reads but doesn't write: building one is \
                 pkgbuild's job"
            ),
            FormatId::Cab => format!(
                "{name} is a cabinet, which BeeZip creates but doesn't edit. Convert it \
                 (`beezip convert`), or extract it and create it again."
            ),
            FormatId::Iso | FormatId::Squashfs | FormatId::Dmg => format!(
                "{name} is a disk image, which BeeZip creates but doesn't edit: a change would \
                 rebuild the whole image. Convert it (`beezip convert`), or extract it and create \
                 it again."
            ),
            // Those BeeZip reads itself since M7 (docs/M7.md to docs/M11.md).
            FormatId::External(k) => format!(
                "BeeZip reads {name} ({}) but doesn't change it. Convert it (`beezip convert`), \
                 or extract it.",
                k.display_name()
            ),
            other => format!("BeeZip doesn't edit {} archives", other.display_name()),
        }));
    }
    let sfx = d.sfx || d.offset > 0;
    let info = opened.reader.info(cx)?;
    if sfx || info.sfx {
        return Err(Error::unsupported(format!(
            "{name} is a self-extracting archive, and BeeZip doesn't edit those: its program \
             would have to be kept. Convert it to an archive (`beezip convert`), or extract it \
             and create it again."
        )));
    }
    if info.volumes > 1 {
        return Err(split());
    }
    let kind = match (format, codecs.as_slice()) {
        (FormatId::Zip, []) => ArchiveKind::Zip,
        (FormatId::Bhive, []) => ArchiveKind::Bhive,
        (FormatId::SevenZ, []) => ArchiveKind::SevenZ,
        (FormatId::Tar, []) => ArchiveKind::Tar(None),
        (FormatId::Tar, [c]) if TAR_CODECS.contains(c) => ArchiveKind::Tar(Some(*c)),
        (FormatId::Cpio, []) => ArchiveKind::Cpio(None),
        (FormatId::Cpio, [c]) if TAR_CODECS.contains(c) => ArchiveKind::Cpio(Some(*c)),
        (FormatId::Ar, []) => ArchiveKind::Ar,
        (_, cs) => {
            let chain: Vec<&str> = cs.iter().map(|c: &CodecId| c.name()).collect();
            return Err(Error::unsupported(format!(
                "{name} is a {} inside {}, which BeeZip doesn't edit; convert it first",
                format.display_name(),
                chain.join(" inside ")
            )));
        }
    };
    if let Some(b) = opened.reader.as_any_mut().downcast_mut::<BhiveReader>() {
        if b.recovered().is_some() {
            return Err(Error::unsupported(format!(
                "{name} is incomplete: it is listed from what is left of it. Extract that, and \
                 create the archive again."
            )));
        }
        // What the cut-short edit left would be in the way of the next one (docs/M15.md §3).
        if b.cut_short().is_some() {
            return Err(Error::unsupported(format!(
                "{name}'s last edit was cut short. Repair it first (`repair`), which cuts off \
                 what that edit left, then edit it."
            )));
        }
    }
    if let Some(z) = opened.reader.as_any_mut().downcast_mut::<ZipReader>()
        && z.has_duplicate_names()
    {
        return Err(Error::unsupported(format!(
            "{name} holds two entries with the same name, and an edit would lose one of them. \
             Extract it and create it again."
        )));
    }
    Ok(kind)
}

/// Why `archive`, opened as `opened`, can't be edited, or `None` when it can: the checks
/// [`edit`] makes before it writes anything ([`editable`], then a read-only file), for front ends
/// that disable their edit commands up front (docs/M5.md §8.1, §9). Errors other than these
/// refusals, such as a password nobody could give, are returned as they are.
pub fn refusal(archive: &Path, opened: &mut Opened, cx: &mut dyn Ctx) -> Result<Option<String>> {
    let name = shown(archive);
    match editable(&name, opened, cx) {
        Ok(_) => {}
        Err(e) if e.kind == ErrorKind::UnsupportedOperation => return Ok(Some(e.message)),
        Err(e) => return Err(e),
    }
    let read_only = fs::metadata(archive).is_ok_and(|m| m.permissions().readonly());
    Ok(read_only.then(|| format!("{name} is read-only")))
}

/// The items and changes of an edit.
struct Plan {
    items: Vec<Item>,
    changes: Vec<Change>,
}

/// `name (1).ext`, `name (2).ext`… in `parent`, whichever isn't `taken`.
fn free_name(path: &str, taken: &HashSet<String>) -> String {
    let p = normalize(path);
    let (parent, name) = match p.rfind('/') {
        Some(i) => (&p[..i], &p[i + 1..]),
        None => ("", p.as_str()),
    };
    let (stem, ext) = match name.rfind('.') {
        Some(i) if i > 0 => (&name[..i], &name[i..]),
        _ => (name, ""),
    };
    (1..)
        .map(|n| join(parent, &format!("{stem} ({n}){ext}")))
        .find(|c| !taken.contains(&key(c)))
        .unwrap_or_else(|| join(parent, &format!("{stem} (copy){ext}")))
}

fn plan_add(archive: &Path, entries: &[Entry], add: &AddOptions, cx: &mut dyn Ctx) -> Result<Plan> {
    let dir = normalize(&add.dir);
    if dir.split('/').any(|c| c == "..") {
        return Err(Error::invalid_args("`dir` can't contain `..`"));
    }
    let mut planned = crate::ops::plan(&add.inputs, archive, &add.create)?;
    for p in &mut planned {
        p.entry.path = join(&dir, &p.entry.path);
    }
    place(
        archive,
        entries,
        planned,
        add.overwrite,
        HashSet::new(),
        Vec::new(),
        cx,
    )
}

/// Plans `planned`, each at its own path in the archive, among `entries` less those `removed`
/// already (whose removal `changes` holds): an entry of the same path is replaced, kept or
/// renamed as `overwrite` says.
fn place(
    archive: &Path,
    entries: &[Entry],
    planned: Vec<Planned>,
    overwrite: OverwritePolicy,
    mut removed: HashSet<usize>,
    mut changes: Vec<Change>,
    cx: &mut dyn Ctx,
) -> Result<Plan> {
    let name = shown(archive);
    let existing: HashMap<String, usize> = entries
        .iter()
        .filter(|e| !removed.contains(&e.id))
        .map(|e| (key(&e.path), e.id))
        .collect();
    // Folders that exist only as the parents of entries.
    let implied: HashSet<String> = entries
        .iter()
        .filter(|e| !removed.contains(&e.id))
        .flat_map(|e| {
            parents(&key(&e.path))
                .map(str::to_owned)
                .collect::<Vec<_>>()
        })
        .collect();
    let mut taken: HashSet<String> = existing.keys().cloned().collect();
    taken.extend(implied.iter().cloned());
    let mut news = Vec::new();
    let (mut replace_all, mut skip_all) = (false, false);
    for mut p in planned {
        cx.check()?;
        let path = p.entry.path.clone();
        let k = key(&path);
        let from = Some(p.source.display().to_string());
        let is_dir = p.entry.kind == NewKind::Dir;
        // A new path under something that is a file in the archive.
        if let Some(file) = parents(&k).find(|q| {
            existing
                .get(*q)
                .is_some_and(|&id| !entries[id].is_dir() && !removed.contains(&id))
        }) {
            return Err(Error::new(
                ErrorKind::Conflict,
                format!("`{file}` is a file in {name}, so `{path}` can't go under it"),
            ));
        }
        let Some(&id) = existing.get(&k) else {
            if implied.contains(&k) {
                if is_dir {
                    continue;
                }
                return Err(Error::new(
                    ErrorKind::Conflict,
                    format!("`{path}` is a folder in {name}"),
                ));
            }
            news.push(p);
            changes.push(Change {
                action: Action::Add,
                path,
                from,
            });
            continue;
        };
        let old = &entries[id];
        if old.is_dir() && is_dir {
            continue;
        }
        if old.is_dir() != is_dir {
            let what = if old.is_dir() { "a folder" } else { "a file" };
            return Err(Error::new(
                ErrorKind::Conflict,
                format!("`{}` is {what} in {name}", old.path.trim_end_matches('/')),
            ));
        }
        let choice = match overwrite {
            OverwritePolicy::Always => OverwriteChoice::Replace,
            OverwritePolicy::Never => OverwriteChoice::Skip,
            OverwritePolicy::Rename => OverwriteChoice::Rename,
            OverwritePolicy::Newer => match (p.entry.modified, old.modified) {
                (Some(new), Some(old)) if new <= old => OverwriteChoice::Skip,
                _ => OverwriteChoice::Replace,
            },
            OverwritePolicy::Ask if replace_all => OverwriteChoice::Replace,
            OverwritePolicy::Ask if skip_all => OverwriteChoice::Skip,
            OverwritePolicy::Ask => {
                let c = cx.overwrite_entry(archive, &old.path)?;
                replace_all |= c == OverwriteChoice::ReplaceAll;
                skip_all |= c == OverwriteChoice::SkipAll;
                c
            }
        };
        match choice {
            OverwriteChoice::Replace | OverwriteChoice::ReplaceAll => {
                removed.insert(id);
                news.push(p);
                changes.push(Change {
                    action: Action::Replace,
                    path,
                    from,
                });
            }
            OverwriteChoice::Skip | OverwriteChoice::SkipAll => changes.push(Change {
                action: Action::Skip,
                path,
                from,
            }),
            OverwriteChoice::Rename => {
                let renamed = free_name(&path, &taken);
                taken.insert(key(&renamed));
                p.entry.path = renamed.clone();
                news.push(p);
                changes.push(Change {
                    action: Action::Add,
                    path: renamed,
                    from,
                });
            }
        }
    }
    let mut items: Vec<Item> = entries
        .iter()
        .filter(|e| !removed.contains(&e.id))
        .map(|e| {
            Item::Keep(Keep {
                id: e.id,
                path: e.path.clone(),
            })
        })
        .collect();
    items.extend(news.into_iter().map(Item::New));
    Ok(Plan { items, changes })
}

/// Hard links among `kept` whose target is in `gone`, by the target's path: the last entry
/// before the link with that path (tar), else the file after it (a newc cpio's group carries
/// its data in its last member).
fn orphaned_links(entries: &[Entry], gone: &HashSet<usize>) -> Vec<(String, String)> {
    let mut out = Vec::new();
    for e in entries.iter().filter(|e| !gone.contains(&e.id)) {
        let EntryKind::Hardlink { target } = &e.kind else {
            continue;
        };
        let t = normalize(target);
        let at = e.id.min(entries.len());
        let to = entries[..at]
            .iter()
            .rev()
            .find(|x| normalize(&x.path) == t)
            .or_else(|| link_target(entries, e));
        if let Some(to) = to
            && gone.contains(&to.id)
        {
            out.push((t.clone(), e.path.clone()));
        }
    }
    out
}

fn plan_remove(archive: &Path, entries: &[Entry], sel: &Selection) -> Result<Plan> {
    let name = shown(archive);
    let gone: HashSet<usize> = entries
        .iter()
        .filter(|e| sel.matches(e))
        .map(|e| e.id)
        .collect();
    if gone.is_empty() {
        return Err(Error::new(
            ErrorKind::NotFound,
            format!("nothing in {name} matches"),
        ));
    }
    refuse_orphans(&name, entries, &gone)?;
    let mut items = Vec::new();
    let mut changes = Vec::new();
    for e in entries {
        if gone.contains(&e.id) {
            changes.push(Change {
                action: Action::Remove,
                path: e.path.clone(),
                from: None,
            });
        } else {
            items.push(Item::Keep(Keep {
                id: e.id,
                path: e.path.clone(),
            }));
        }
    }
    Ok(Plan { items, changes })
}

/// Refuses taking `gone` out of `name` when hard links that would stay point to them.
fn refuse_orphans(name: &str, entries: &[Entry], gone: &HashSet<usize>) -> Result<()> {
    let orphans = orphaned_links(entries, gone);
    if !orphans.is_empty() {
        let mut by_target: Vec<(String, Vec<String>)> = Vec::new();
        for (t, l) in orphans {
            match by_target.iter_mut().find(|(x, _)| *x == t) {
                Some((_, ls)) => ls.push(l),
                None => by_target.push((t, vec![l])),
            }
        }
        let list: Vec<String> = by_target
            .iter()
            .map(|(t, ls)| format!("`{t}` (from {})", ls.join(", ")))
            .collect();
        return Err(Error::new(
            ErrorKind::Conflict,
            format!(
                "hard links in {name} that would stay point to {}. Remove the links too, or \
                 extract the archive and create it again.",
                list.join("; ")
            ),
        ));
    }
    Ok(())
}

/// Checks a rename's new path (docs/M5.md §7.3): not empty or absolute, no `..`.
fn check_new_path(to: &str) -> Result<String> {
    let raw = to.replace('\\', "/");
    let drive = raw.len() >= 2 && raw.as_bytes()[1] == b':';
    if raw.starts_with('/') || drive {
        return Err(Error::invalid_args(format!(
            "`{to}` is absolute; give a path inside the archive"
        )));
    }
    let n = normalize(&raw);
    if n.is_empty() {
        return Err(Error::invalid_args("the new name is empty"));
    }
    if n.split('/').any(|c| c == ".." || c == "." || c.is_empty()) {
        return Err(Error::invalid_args(format!(
            "`{to}` can't contain `..`, `.` or empty parts"
        )));
    }
    Ok(n)
}

fn plan_rename(archive: &Path, entries: &[Entry], from: &str, to: &str) -> Result<Plan> {
    let name = shown(archive);
    let from = normalize(from);
    let to = check_new_path(to)?;
    let (fk, tk) = (key(&from), key(&to));
    if from.is_empty() {
        return Err(Error::invalid_args("say which entry to rename"));
    }
    if to == from {
        return Err(Error::invalid_args(format!(
            "`{from}` already has that name"
        )));
    }
    if tk.starts_with(&format!("{fk}/")) {
        return Err(Error::invalid_args(format!(
            "`{to}` is inside `{from}`, so it can't move there"
        )));
    }
    let under = |k: &str, root: &str| k == root || k.starts_with(&format!("{root}/"));
    let moving: HashSet<usize> = entries
        .iter()
        .filter(|e| under(&key(&e.path), &fk))
        .map(|e| e.id)
        .collect();
    if moving.is_empty() {
        return Err(Error::new(
            ErrorKind::NotFound,
            format!("`{from}` isn't in {name}"),
        ));
    }
    if tk != fk {
        let clash = entries
            .iter()
            .filter(|e| !moving.contains(&e.id))
            .find(|e| {
                let k = key(&e.path);
                under(&k, &tk) || (!e.is_dir() && parents(&tk).any(|p| p == k))
            });
        if let Some(e) = clash {
            let k = key(&e.path);
            let msg = if under(&k, &tk) {
                format!("`{to}` is already in {name}")
            } else {
                format!(
                    "`{}` is a file in {name}, so `{to}` can't go under it",
                    e.path
                )
            };
            return Err(Error::new(ErrorKind::Conflict, msg));
        }
    }
    let mut items = Vec::new();
    let mut changes = Vec::new();
    for e in entries {
        if !moving.contains(&e.id) {
            items.push(Item::Keep(Keep {
                id: e.id,
                path: e.path.clone(),
            }));
            continue;
        }
        let n = normalize(&e.path);
        let rest = &n[from.len().min(n.len())..];
        let mut path = format!("{to}{rest}");
        if e.path.ends_with('/') {
            path.push('/');
        }
        changes.push(Change {
            action: Action::Rename,
            path: path.clone(),
            from: Some(e.path.clone()),
        });
        items.push(Item::Keep(Keep { id: e.id, path }));
    }
    Ok(Plan { items, changes })
}

/// Edits `archive` in place (docs/M5.md §3.1): checks it, plans the change, writes the new
/// archive beside it and swaps it in. `spec` gives the write options for the archive's kind;
/// the encryption is then made to follow the archive's (§3.7).
pub fn edit(
    archive: &Path,
    op: &EditOp,
    spec: &mut dyn FnMut(ArchiveKind) -> Result<WriteSpec>,
    opts: &EditOptions,
    cx: &mut dyn Ctx,
) -> Result<EditReport> {
    if opts.open.version.is_some() {
        return Err(Error::invalid_args(
            "an earlier version of an archive can't be edited: only the current one",
        ));
    }
    let target = swap::Target::check(archive)?;
    let name = target.name.clone();
    let mut opened = open(&target.path, &opts.open, cx)?;
    let kind = editable(&name, &mut opened, cx)?;
    // The write options are checked before anything else, dry runs included.
    let mut spec = spec(kind)?;
    let entries = opened.reader.entries(cx)?.to_vec();
    let mut unchanged = 0;
    let plan = match op {
        EditOp::Add(add) => plan_add(&target.path, &entries, add, cx)?,
        EditOp::Update(up) => {
            let (plan, same) =
                update::plan_update(&target.path, kind, &mut *opened.reader, &entries, up, cx)?;
            unchanged = same;
            plan
        }
        EditOp::Remove(sel) => plan_remove(&target.path, &entries, sel)?,
        EditOp::Rename { from, to } => plan_rename(&target.path, &entries, from, to)?,
        EditOp::Put(put) => put::plan_put(&target.path, &entries, put, cx)?,
    };
    let count = |a: Action| plan.changes.iter().filter(|c| c.action == a).count() as u64;
    let mut report = EditReport {
        path: target.path.clone(),
        kind: Some(kind),
        added: count(Action::Add),
        replaced: count(Action::Replace),
        removed: count(Action::Remove),
        renamed: count(Action::Rename),
        skipped: count(Action::Skip),
        entries: plan.items.len() as u64,
        bytes_before: target.stamp.size,
        unchanged,
        dry_run: opts.dry_run,
        // An update says what it changed whether or not it's a dry run (docs/M15.md §2).
        plan: match op {
            EditOp::Update(_) => plan.changes.clone(),
            _ => Vec::new(),
        },
        ..EditReport::default()
    };
    if opts.dry_run {
        report.bytes_after = report.bytes_before;
        report.plan = plan.changes;
        return Ok(report);
    }
    let changed = plan.changes.iter().any(|c| c.action != Action::Skip);
    if !changed {
        // Everything was skipped: nothing to write.
        report.bytes_after = report.bytes_before;
        return Ok(report);
    }

    let new_files = plan
        .items
        .iter()
        .filter(|i| matches!(i, Item::New(p) if p.entry.kind == NewKind::File))
        .count() as u64;
    let unencrypted = match op {
        EditOp::Add(a) => a.unencrypted,
        EditOp::Update(u) => u.unencrypted,
        EditOp::Remove(_) | EditOp::Rename { .. } | EditOp::Put(_) => false,
    };
    let info = opened.reader.info(cx)?;
    let encrypted = info.encryption != Encryption::None;
    // A .bhive that keeps its level and its keys is added to in place (docs/M15.md §3).
    let mut in_place = false;
    match &mut spec {
        WriteSpec::Zip(o) => {
            if unencrypted {
                o.password = None;
            } else if encrypted && new_files > 0 && o.password.is_none() {
                o.password = Some(cx.password(None, 0)?);
            }
        }
        WriteSpec::SevenZ(o) => {
            let r = opened.reader.as_any_mut().downcast_mut::<SevenZReader>();
            let header = r.as_ref().is_some_and(|r| r.encrypted_header());
            o.encrypt_headers = header;
            if header {
                // The names stay encrypted, with the password that opened them; new blocks use it.
                o.password = r.and_then(|r| r.password().map(str::to_owned));
            } else if unencrypted {
                o.password = None;
            } else if encrypted && new_files > 0 && o.password.is_none() {
                o.password = Some(cx.password(None, 0)?);
            }
        }
        WriteSpec::Tar { .. }
        | WriteSpec::Cpio { .. }
        | WriteSpec::Ar
        | WriteSpec::Cab(_)
        | WriteSpec::Iso(_)
        | WriteSpec::Squashfs(_)
        | WriteSpec::Dmg(_) => {}
        WriteSpec::Bhive(o) => {
            // No level was chosen: the archive keeps the one it was made at.
            let r = opened.reader.as_any_mut().downcast_mut::<BhiveReader>();
            let own = r.as_ref().and_then(|r| r.level());
            in_place = r.is_some() && o.protection.is_none() && (o.inherit || own == Some(o.level));
            if let (true, Some(level)) = (o.inherit, own) {
                o.level = level;
            }
            // An encrypted archive keeps its file key and slots (docs/M14.md §3). It is sealed
            // whole, so `unencrypted` doesn't apply: new files are sealed with the rest.
            if o.protection.is_none() {
                o.protection = keep_protection(r.as_deref());
            }
            // And its comment, unless given one (docs/bhive.md §6.2).
            if o.comment.is_none() {
                o.comment = r.as_ref().and_then(|r| r.comment()).map(str::to_owned);
            }
            // And its recovery data, when it is written anew (docs/bhive.md §14.4); in place,
            // the new part takes the last one's.
            if o.recovery_data.is_none() {
                o.recovery_data = r.as_ref().and_then(|r| parity::kept_by(r, &target.path));
            }
            // An edit changes the contents, so their signatures drop unless it signs again:
            // said before anything is written (docs/M14.md §11). Read from the archive as it
            // was just opened, so an encrypted one isn't asked for its key twice.
            let signed = r.as_ref().map_or(0, |r| r.signatures().signatures.len());
            if signed > 0 && o.signing.is_none() {
                warn_signatures_dropped(&name, signed, cx);
            }
            // Written anew (a new level), the archive keeps only its current version.
            if !in_place && r.as_ref().is_some_and(|r| r.has_earlier_versions()) {
                cx.warn(format!(
                    "{name} was edited in place before, and its earlier versions won't be kept: \
                     a new level writes it anew"
                ));
            }
        }
    }
    if unencrypted && encrypted && !matches!(spec, WriteSpec::Bhive(_)) {
        report.unencrypted = new_files;
    }

    if let (true, WriteSpec::Bhive(o)) = (in_place, &spec) {
        let replaced = replaced(&entries, &plan.items);
        let Some(r) = opened.reader.as_any_mut().downcast_mut::<BhiveReader>() else {
            return Err(Error::new(ErrorKind::Io, "bhive: no archive to add to"));
        };
        let append = Append::start(&target.path, &name, &target.stamp, r)?;
        let writer = append.writer(r, o, &replaced, cx)?;
        let written = rewrite(&mut *opened.reader, &plan.items, writer, true, cx)?;
        report.bytes_after = append.done()?;
        report.copied = written.copied;
        report.recompressed = written.recompressed;
        report.in_place = true;
        report.earlier_bytes = opened
            .reader
            .as_any_mut()
            .downcast_mut::<BhiveReader>()
            .and_then(|r| r.earlier_bytes_now(cx).ok());
        return Ok(report);
    }

    let partial = target.partial()?;
    let writer = file_writer(&spec, partial.try_clone()?, &target.path)?;
    let written = rewrite(&mut *opened.reader, &plan.items, writer, true, cx)?;
    drop(opened);
    report.copied = written.copied;
    report.recompressed = written.recompressed;
    target.swap(partial, cx)?;
    report.bytes_after = fs::metadata(&target.path).map(|m| m.len()).unwrap_or(0);
    // A .bhive written anew has one version, and nothing only earlier ones use.
    if kind == ArchiveKind::Bhive {
        report.earlier_bytes = Some(0);
    }
    Ok(report)
}

/// The files of `entries` that `items` replace with new files of the same path: what a changed
/// file's new version dedups against when the archive is added to in place (docs/M15.md §5).
fn replaced(entries: &[Entry], items: &[Item]) -> Vec<usize> {
    let kept: HashSet<usize> = items
        .iter()
        .filter_map(|i| match i {
            Item::Keep(k) => Some(k.id),
            Item::New(_) => None,
        })
        .collect();
    let new: HashSet<String> = items
        .iter()
        .filter_map(|i| match i {
            Item::New(p) if p.entry.kind == NewKind::File => Some(key(&p.entry.path)),
            _ => None,
        })
        .collect();
    entries
        .iter()
        .filter(|e| e.kind == EntryKind::File && !kept.contains(&e.id))
        .filter(|e| new.contains(&key(&e.path)))
        .map(|e| e.id)
        .collect()
}

/// Warns that an edit of `name`, a `.bhive` with `signatures`, drops them (docs/M14.md §11).
fn warn_signatures_dropped(name: &str, signatures: usize, cx: &mut dyn Ctx) {
    let them = if signatures == 1 {
        "its signature".to_owned()
    } else {
        format!("its {signatures} signatures")
    };
    cx.warn(format!(
        "{name} is signed, and {them} won't survive this change to its contents: sign it again \
         (`sign`, or `archive.sign`)"
    ));
}

/// Warns before a conversion that a signed `.bhive`'s signatures won't come with it (docs/M14.md
/// §11). They come into a `.bhive` written with every entry and every cell copied as it is
/// stored (`whole_raw`), which keeps the contents they cover; any other conversion drops them,
/// unless it signs anew. Read from the source as it was just opened, so an encrypted one isn't
/// asked for its key twice.
fn warn_signatures_not_carried(
    name: &str,
    opened: &mut Opened,
    kind: ArchiveKind,
    spec: &WriteSpec,
    whole_raw: bool,
    cx: &mut dyn Ctx,
) {
    let signed = opened
        .reader
        .as_any_mut()
        .downcast_mut::<BhiveReader>()
        .map_or(0, |r| r.signatures().signatures.len());
    let (into_bhive, signs) = match spec {
        WriteSpec::Bhive(o) => (true, o.signing.is_some()),
        _ => (false, false),
    };
    if signed == 0 || signs || (into_bhive && whole_raw) {
        return;
    }
    let them = if signed == 1 {
        "its signature".to_owned()
    } else {
        format!("its {signed} signatures")
    };
    let why = if into_bhive {
        "won't carry over to the new archive, whose entries change: pass `sign` to sign it again"
            .to_owned()
    } else {
        format!("can't go into a {}", kind.name())
    };
    cx.warn(format!("{name} is signed, and {them} {why}"));
}

/// What an encrypted `.bhive` keeps through an edit or a conversion into a `.bhive`: its file
/// key and slots, byte for byte (docs/M14.md decision 7). `None` for any other archive.
fn keep_protection(r: Option<&BhiveReader>) -> Option<crate::format::bhive::crypt::Protection> {
    r.and_then(BhiveReader::unlocked)
        .map(|u| crate::format::bhive::crypt::Protection::Keep(u.clone()))
}

/// How to convert (docs/M5.md §7.5).
#[derive(Debug, Clone, Default)]
pub struct ConvertOptions {
    /// The entries to convert; all by default.
    pub selection: Selection,
    /// Copy entries as they are when the output's format is the source's. Off when an option
    /// asks for something else (a method, a level, a password).
    pub raw: bool,
    pub overwrite: bool,
    pub volume_size: Option<u64>,
    /// Write an encrypted source's entries in the clear.
    pub decrypt: bool,
    pub dry_run: bool,
}

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct ConvertReport {
    pub files: u64,
    pub dirs: u64,
    pub links: u64,
    pub copied: u64,
    pub recompressed: u64,
    pub skipped: Vec<Skipped>,
    /// The source's size.
    pub bytes_in: u64,
    pub bytes_out: u64,
    /// The volumes written, first part first, when the output was split.
    pub volumes: Vec<PathBuf>,
    /// For a dry run, the entries that would be written.
    pub plan: Vec<String>,
}

/// Writes `source`'s entries to a new archive at `output` as `spec` says, through a partial
/// file, as create does. The source isn't changed.
pub fn convert(
    source: &Path,
    output: &Path,
    kind: ArchiveKind,
    spec: &WriteSpec,
    opts: &ConvertOptions,
    open_opts: &OpenOptions,
    cx: &mut dyn Ctx,
) -> Result<ConvertReport> {
    let name = shown(source);
    let same = |a: &Path, b: &Path| match (fs::canonicalize(a), fs::canonicalize(b)) {
        (Ok(a), Ok(b)) => a == b,
        _ => false,
    };
    if same(source, output) {
        return Err(Error::invalid_args(format!(
            "the output is {name} itself; add, remove and rename change an archive in place"
        )));
    }
    if opts.volume_size.is_none() && !opts.overwrite && fs::symlink_metadata(output).is_ok() {
        return Err(Error::new(
            ErrorKind::Conflict,
            format!("`{}` already exists", output.display()),
        ));
    }
    let mut opened = open(source, open_opts, cx)?;
    let (format, codecs) = opened.detection.require_archive()?;
    let info = opened.reader.info(cx)?;
    let entries = opened.reader.entries(cx)?.to_vec();
    let selected: Vec<&Entry> = entries
        .iter()
        .filter(|e| opts.selection.matches(e))
        .collect();
    if selected.is_empty() && !opts.selection.is_all() {
        return Err(Error::new(
            ErrorKind::NotFound,
            format!("nothing in {name} matches"),
        ));
    }
    // Raw copies need the source's own format, as it is (a zip or 7z inside a codec is
    // spooled, and its copies would come from the spool).
    let same_format = kind.format() == format
        && (matches!(format, FormatId::Tar | FormatId::Cpio) || codecs.is_empty())
        && opened.detection.volumes.len() <= 1;
    let raw = opts.raw && same_format;
    // An encrypted .bhive converted into a .bhive keeps its file key and slots unless it is
    // given new ones, or asked to be decrypted (docs/M14.md §3).
    let kept;
    let spec = match spec {
        WriteSpec::Bhive(o) if o.protection.is_none() && !opts.decrypt => {
            let r = opened.reader.as_any_mut().downcast_mut::<BhiveReader>();
            match keep_protection(r.as_deref()) {
                Some(p) => {
                    kept = WriteSpec::Bhive(crate::format::bhive::BhiveWriteOptions {
                        protection: Some(p),
                        ..o.clone()
                    });
                    &kept
                }
                None => spec,
            }
        }
        _ => spec,
    };
    // A .bhive into a .bhive keeps its comment unless given one (docs/bhive.md §6.2), also
    // when its entries are decoded.
    let commented;
    let spec = match spec {
        WriteSpec::Bhive(o) if o.comment.is_none() => {
            let r = opened.reader.as_any_mut().downcast_mut::<BhiveReader>();
            match r.and_then(|r| r.comment()) {
                Some(c) => {
                    commented = WriteSpec::Bhive(crate::format::bhive::BhiveWriteOptions {
                        comment: Some(c.to_owned()),
                        ..o.clone()
                    });
                    &commented
                }
                None => spec,
            }
        }
        _ => spec,
    };
    let encrypts = match spec {
        WriteSpec::Zip(o) => o.password.is_some(),
        WriteSpec::SevenZ(o) => o.password.is_some(),
        WriteSpec::Bhive(o) => o.protection.is_some(),
        WriteSpec::Tar { .. }
        | WriteSpec::Cpio { .. }
        | WriteSpec::Ar
        | WriteSpec::Cab(_)
        | WriteSpec::Iso(_)
        | WriteSpec::Squashfs(_)
        | WriteSpec::Dmg(_) => false,
    };
    if info.encryption != Encryption::None && !raw && !encrypts && !opts.decrypt {
        return Err(Error::invalid_args(format!(
            "{name} is encrypted; pass `new_password` to encrypt the new archive, or `decrypt` to \
             write its entries in the clear"
        )));
    }
    if !opts.dry_run {
        let whole_raw = raw && opts.selection.is_all();
        warn_signatures_not_carried(&name, &mut opened, kind, spec, whole_raw, cx);
    }
    if opts.dry_run {
        return Ok(ConvertReport {
            files: selected
                .iter()
                .filter(|e| matches!(e.kind, EntryKind::File | EntryKind::Hardlink { .. }))
                .count() as u64,
            dirs: selected.iter().filter(|e| e.is_dir()).count() as u64,
            links: selected
                .iter()
                .filter(|e| matches!(e.kind, EntryKind::Symlink { .. }))
                .count() as u64,
            bytes_in: opened.size,
            plan: selected.iter().map(|e| e.path.clone()).collect(),
            ..ConvertReport::default()
        });
    }
    let items: Vec<Item> = selected
        .iter()
        .map(|e| {
            Item::Keep(Keep {
                id: e.id,
                path: e.path.clone(),
            })
        })
        .collect();
    let dir = match output.parent() {
        Some(p) if !p.as_os_str().is_empty() => p.to_path_buf(),
        _ => PathBuf::from("."),
    };
    let out_name = output
        .file_name()
        .map(|n| n.to_string_lossy().into_owned())
        .unwrap_or_default();
    let mut report = ConvertReport {
        bytes_in: opened.size,
        ..ConvertReport::default()
    };
    let written = match opts.volume_size {
        None => {
            let partial = Partial::create(&dir, &format!(".{out_name}"))?;
            let writer = file_writer(spec, partial.try_clone()?, output)?;
            let w = rewrite(&mut *opened.reader, &items, writer, raw, cx)?;
            drop(opened);
            partial.persist(output)?;
            report.bytes_out = fs::metadata(output).map(|m| m.len()).unwrap_or(0);
            w
        }
        Some(size) => {
            let volumes = VolumeWriter::create(output, size, opts.overwrite)?;
            let out: Box<dyn WriteSeek> = Box::new(volumes.clone());
            let writer = create_writer(spec, out, output)?;
            let w = rewrite(&mut *opened.reader, &items, writer, raw, cx)?;
            drop(opened);
            report.volumes = volumes.finish()?;
            report.bytes_out = report
                .volumes
                .iter()
                .filter_map(|p| fs::metadata(p).ok())
                .map(|m| m.len())
                .sum();
            w
        }
    };
    report.files = written.files;
    report.dirs = written.dirs;
    report.links = written.links;
    report.copied = written.copied;
    report.recompressed = written.recompressed;
    report.skipped = written.skipped;
    Ok(report)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn free_names_count_up() {
        let taken: HashSet<String> = ["docs/a.txt", "docs/a (1).txt"]
            .iter()
            .map(|s| key(s))
            .collect();
        assert_eq!(free_name("docs/a.txt", &taken), "docs/a (2).txt");
        assert_eq!(free_name("b", &taken), "b (1)");
        assert_eq!(free_name(".hidden", &taken), ".hidden (1)");
    }

    #[test]
    fn new_paths_are_checked() {
        assert_eq!(check_new_path("a\\b").unwrap(), "a/b");
        assert_eq!(check_new_path("./a/").unwrap(), "a");
        for bad in ["", "/a", "C:/a", "a/../b", "a//b", "../a"] {
            assert!(check_new_path(bad).is_err(), "{bad}");
        }
    }
}
