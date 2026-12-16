//! Archive formats: ZIP, TAR and the one-entry stream view of a bare compressed file
//! (docs/M1.md §3.4), 7z and RAR (docs/M3.md), cpio, ar, deb, RPM, CAB and LHA, and the disk
//! images ISO, squashfs and DMG (docs/M5.md §5), ARJ, ACE, ZOO and ARC, XAR and macOS packages
//! (docs/M6.md §4, §5), the formats 7-Zip reads for BeeZip (docs/M6.md §3), and of those, the
//! disks, file systems and installers BeeZip now reads itself (docs/M7.md).

pub mod ace;
pub mod ar;
pub mod arc;
pub mod arj;
pub mod bhive;
pub mod cab;
pub mod chm;
pub mod cpio;
pub mod cramfs;
pub mod deb;
pub mod dmg;
pub mod iso;
pub mod lzh;
pub mod lzx;
pub mod msi;
pub mod nsis;
pub mod pbzx;
pub mod pkg;
pub mod rar;
pub mod reparse;
pub mod rpm;
pub mod sevenz;
pub mod sevenz_header;
pub mod squashfs;
pub mod stream;
pub mod tar;
pub mod udif;
pub mod volume;
pub mod wim;
pub mod xar;
pub mod xpress;
pub mod zip;
pub mod zip_edit;
pub mod zoo;

use std::{
    any::Any, borrow::Cow, collections::BTreeSet, fmt, io::Read, path::PathBuf, time::SystemTime,
};

use globset::{GlobBuilder, GlobSet, GlobSetBuilder};

use crate::{
    CodecId, Ctx, Error, Result,
    backend::External,
    detect::{Confidence, Probe},
};

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord)]
pub enum FormatId {
    /// BeeZip's own format (docs/M13.md, docs/bhive.md).
    Bhive,
    Zip,
    Tar,
    SevenZ,
    Rar,
    Cpio,
    Ar,
    /// A Debian package: an ar whose first member is `debian-binary`.
    Deb,
    Rpm,
    Cab,
    /// LHA, also called LZH.
    Lzh,
    /// An ISO 9660 image, with Joliet and Rock Ridge, or UDF.
    Iso,
    Squashfs,
    /// An Apple disk image (UDIF), listed by the HFS+ or APFS volume inside.
    Dmg,
    Arj,
    Ace,
    Zoo,
    /// SEA's ARC, and PAK's archives in ARC's methods.
    Arc,
    /// A macOS flat package: a XAR listed as `pkgutil --expand-full` unpacks it.
    Pkg,
    Xar,
    /// A bare compressed file, seen as an archive with one entry.
    Stream,
    /// A format the installed 7-Zip reads (docs/M6.md §3).
    External(External),
}

impl FormatId {
    /// BeeZip's own formats first, so they win a tie with a 7-Zip one.
    pub const ALL: [FormatId; 38] = [
        Self::Bhive,
        Self::Zip,
        Self::Tar,
        Self::SevenZ,
        Self::Rar,
        Self::Cpio,
        Self::Deb,
        Self::Ar,
        Self::Rpm,
        Self::Cab,
        Self::Lzh,
        Self::Iso,
        Self::Squashfs,
        Self::Dmg,
        Self::Arj,
        Self::Ace,
        Self::Zoo,
        Self::Arc,
        // Before XAR: a package is a XAR, and sniffs as both.
        Self::Pkg,
        Self::Xar,
        Self::Stream,
        Self::External(External::Wim),
        Self::External(External::Chm),
        Self::External(External::Msi),
        Self::External(External::Nsis),
        Self::External(External::Vhdx),
        Self::External(External::Vhd),
        Self::External(External::Vmdk),
        Self::External(External::Qcow2),
        Self::External(External::Vdi),
        Self::External(External::Fat),
        Self::External(External::Ntfs),
        Self::External(External::Ext),
        Self::External(External::Hfs),
        Self::External(External::Apfs),
        Self::External(External::Cramfs),
        Self::External(External::Gpt),
        Self::External(External::Mbr),
    ];

    pub const fn name(self) -> &'static str {
        match self {
            Self::Bhive => "bhive",
            Self::Zip => "zip",
            Self::Tar => "tar",
            Self::Stream => "stream",
            Self::SevenZ => "7z",
            Self::Rar => "rar",
            Self::Cpio => "cpio",
            Self::Ar => "ar",
            Self::Deb => "deb",
            Self::Rpm => "rpm",
            Self::Cab => "cab",
            Self::Lzh => "lzh",
            Self::Iso => "iso",
            Self::Squashfs => "squashfs",
            Self::Dmg => "dmg",
            Self::Arj => "arj",
            Self::Ace => "ace",
            Self::Zoo => "zoo",
            Self::Arc => "arc",
            Self::Pkg => "pkg",
            Self::Xar => "xar",
            Self::External(k) => k.name(),
        }
    }

    pub const fn display_name(self) -> &'static str {
        match self {
            Self::Bhive => "BeeZip",
            Self::Zip => "ZIP",
            Self::Tar => "TAR",
            Self::Stream => "compressed file",
            Self::SevenZ => "7z",
            Self::Rar => "RAR",
            Self::Cpio => "cpio",
            Self::Ar => "ar",
            Self::Deb => "Debian package",
            Self::Rpm => "RPM package",
            Self::Cab => "Cabinet",
            Self::Lzh => "LHA",
            Self::Iso => "ISO image",
            Self::Squashfs => "squashfs image",
            Self::Dmg => "Apple disk image",
            Self::Arj => "ARJ",
            Self::Ace => "ACE",
            Self::Zoo => "ZOO",
            Self::Arc => "ARC",
            Self::Pkg => "macOS package",
            Self::Xar => "XAR",
            Self::External(k) => k.display_name(),
        }
    }

    pub fn from_name(name: &str) -> Option<Self> {
        Self::ALL.into_iter().find(|f| f.name() == name)
    }

    pub fn format(self) -> &'static dyn ArchiveFormat {
        match self {
            Self::Bhive => &bhive::Bhive,
            Self::Zip => &zip::Zip,
            Self::Tar => &tar::Tar,
            Self::Stream => &stream::Stream,
            Self::SevenZ => &sevenz::SevenZ,
            Self::Rar => &rar::Rar,
            Self::Cpio => &cpio::Cpio,
            Self::Ar => &ar::Ar,
            Self::Deb => &deb::Deb,
            Self::Rpm => &rpm::Rpm,
            Self::Cab => &cab::Cab,
            Self::Lzh => &lzh::Lzh,
            Self::Iso => &iso::Iso,
            Self::Squashfs => &squashfs::Squashfs,
            Self::Dmg => &dmg::Dmg,
            Self::Arj => &arj::Arj,
            Self::Ace => &ace::Ace,
            Self::Zoo => &zoo::Zoo,
            Self::Arc => &arc::Arc,
            Self::Pkg => &pkg::Pkg,
            Self::Xar => &xar::Xar,
            Self::External(k) => k.format(),
        }
    }

    /// The 7-Zip format, when the installed 7-Zip reads it for BeeZip.
    pub const fn external(self) -> Option<External> {
        match self {
            Self::External(k) => Some(k),
            _ => None,
        }
    }
}

impl fmt::Display for FormatId {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(self.name())
    }
}

/// What BeeZip offers for a format in this milestone, not what the crate could do.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct FormatCaps {
    pub list: bool,
    pub extract: bool,
    pub create: bool,
    pub append: bool,
    pub delete: bool,
    pub rename: bool,
    pub encrypt: bool,
    pub encrypt_headers: bool,
    pub solid: bool,
    /// The format has volume sets of its own, each part an archive with its own headers (RAR's,
    /// ARJ's, ACE's). A numbered split (`a.7z.001`, `a.zip.001`) is a plain cut of the bytes,
    /// which works for every format regardless.
    pub volumes: bool,
    /// An entry can be read without decoding the ones before it.
    pub random_access: bool,
}

pub trait ArchiveFormat: Sync {
    fn id(&self) -> FormatId;
    /// Lowercase, with the dot.
    fn extensions(&self) -> &'static [&'static str];
    fn sniff(&self, probe: &Probe<'_>) -> Option<Confidence>;
    /// The caps of the plain format; [`caps_for`] adjusts them for a codec chain.
    fn caps(&self) -> FormatCaps;
}

/// Every format, in [`FormatId::ALL`] order.
pub fn formats() -> impl Iterator<Item = &'static dyn ArchiveFormat> {
    FormatId::ALL.into_iter().map(FormatId::format)
}

/// The caps of `format` under `codecs`: a compressed tar or cpio must be decoded from the start
/// to reach an entry, so it has no random access.
pub fn caps_for(format: FormatId, codecs: &[CodecId]) -> FormatCaps {
    let mut caps = format.format().caps();
    if !codecs.is_empty() && matches!(format, FormatId::Tar | FormatId::Cpio | FormatId::Ar) {
        caps.random_access = false;
    }
    caps
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum EntryKind {
    File,
    Dir,
    Symlink {
        target: String,
    },
    /// A hard link to an earlier entry, by its archive path.
    Hardlink {
        target: String,
    },
    /// Devices, FIFOs and the like. Extraction skips them with a warning.
    Other,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Entry {
    /// Index in archive order.
    pub id: usize,
    /// `/`-separated and decoded, but otherwise exactly as stored. Sanitising happens in
    /// `FsSink`.
    pub path: String,
    pub raw_path: Vec<u8>,
    pub kind: EntryKind,
    pub size: Option<u64>,
    pub packed_size: Option<u64>,
    pub modified: Option<SystemTime>,
    /// When the file was created, for the formats that say (`.bhive`).
    pub created: Option<SystemTime>,
    pub crc32: Option<u32>,
    /// The compression method's name. 7-Zip's (`LZX:15`) are owned, the rest static.
    pub method: Option<Cow<'static, str>>,
    pub encrypted: bool,
    pub unix_mode: Option<u32>,
    pub dos_attrs: Option<u32>,
}

impl Entry {
    pub fn new(id: usize, path: String, kind: EntryKind) -> Self {
        Self {
            id,
            raw_path: path.as_bytes().to_vec(),
            path,
            kind,
            size: None,
            packed_size: None,
            modified: None,
            created: None,
            crc32: None,
            method: None,
            encrypted: false,
            unix_mode: None,
            dos_attrs: None,
        }
    }

    pub fn is_dir(&self) -> bool {
        self.kind == EntryKind::Dir
    }
}

/// How many entries are encrypted.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub enum Encryption {
    #[default]
    None,
    Some,
    All,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ArchiveInfo {
    pub format: FormatId,
    pub codecs: Vec<CodecId>,
    /// Compression methods used by the entries, e.g. `["Deflate", "Store"]`.
    pub methods: Vec<Cow<'static, str>>,
    pub comment: Option<String>,
    pub encryption: Encryption,
    pub solid: bool,
    /// A self-extracting archive (an archive inside an executable).
    pub sfx: bool,
    /// How many files the archive is split across (1 when it isn't).
    pub volumes: usize,
    /// 7z: blocks that hold more than one entry.
    pub solid_blocks: Option<u64>,
    /// Entry names are encrypted too (7z `-mhe`, RAR `-hp`).
    pub encrypted_headers: bool,
    /// RAR: locked against changes.
    pub locked: bool,
    /// RAR: has a recovery record.
    pub recovery_record: bool,
    /// What the 7-Zip backend adds, for the formats it reads.
    pub external: Option<crate::backend::ExternalInfo>,
}

/// Which entries an operation applies to (docs/M1.md §4.3). Paths use `/`, and a directory
/// selects its whole subtree. A pattern without `/` matches a name at any depth (`*.txt`); one
/// with `/` matches the whole path (`docs/**/*.md`). Matching ignores case on Windows.
#[derive(Debug, Clone, Default)]
pub struct Selection {
    ids: Option<BTreeSet<usize>>,
    paths: Vec<String>,
    include: Option<GlobSet>,
    exclude: Option<GlobSet>,
}

impl Selection {
    pub fn all() -> Self {
        Self::default()
    }

    pub fn ids(ids: impl IntoIterator<Item = usize>) -> Self {
        Self {
            ids: Some(ids.into_iter().collect()),
            ..Self::default()
        }
    }

    /// Entries under any of `paths` or matching any of `include` (all entries when both are
    /// empty), minus those matching `exclude`. Bad patterns are `InvalidArgs`.
    pub fn new(paths: &[String], include: &[String], exclude: &[String]) -> Result<Self> {
        Ok(Self {
            ids: None,
            paths: paths
                .iter()
                .map(|p| fold_case(&normalize(p)))
                .filter(|p| !p.is_empty())
                .collect(),
            include: globs(include)?,
            exclude: globs(exclude)?,
        })
    }

    pub fn is_all(&self) -> bool {
        self.ids.is_none()
            && self.paths.is_empty()
            && self.include.is_none()
            && self.exclude.is_none()
    }

    pub fn matches(&self, entry: &Entry) -> bool {
        if let Some(ids) = &self.ids
            && !ids.contains(&entry.id)
        {
            return false;
        }
        let path = normalize(&entry.path);
        let included = if self.paths.is_empty() && self.include.is_none() {
            true
        } else {
            let folded = fold_case(&path);
            self.paths
                .iter()
                .any(|p| folded == *p || folded.starts_with(&format!("{p}/")))
                || self
                    .include
                    .as_ref()
                    .is_some_and(|g| matches_tree(g, &path))
        };
        included
            && !self
                .exclude
                .as_ref()
                .is_some_and(|g| matches_tree(g, &path))
    }
}

/// `\` → `/`, without leading `./` or `/` and trailing `/`.
pub fn normalize(path: &str) -> String {
    let p = path.replace('\\', "/");
    let mut p = p.as_str();
    loop {
        if let Some(rest) = p.strip_prefix("./") {
            p = rest;
        } else if let Some(rest) = p.strip_prefix('/') {
            p = rest;
        } else {
            break;
        }
    }
    p.trim_end_matches('/').to_owned()
}

fn fold_case(path: &str) -> String {
    if cfg!(windows) {
        path.to_lowercase()
    } else {
        path.to_owned()
    }
}

/// The path or any of its parent directories matches, so a directory pattern takes its subtree.
fn matches_tree(set: &GlobSet, path: &str) -> bool {
    let mut prefix = path;
    loop {
        if set.is_match(prefix) {
            return true;
        }
        match prefix.rfind('/') {
            Some(i) => prefix = &path[..i],
            None => return false,
        }
    }
}

fn globs(patterns: &[String]) -> Result<Option<GlobSet>> {
    if patterns.is_empty() {
        return Ok(None);
    }
    let mut set = GlobSetBuilder::new();
    for pat in patterns {
        let pat = pat.replace('\\', "/");
        let pat = pat.trim_start_matches("./");
        let full = if pat.contains('/') {
            vec![pat.trim_start_matches('/').to_owned()]
        } else {
            vec![pat.to_owned(), format!("**/{pat}")]
        };
        for p in full {
            let glob = GlobBuilder::new(&p)
                .literal_separator(true)
                .case_insensitive(cfg!(windows))
                .backslash_escape(false)
                .build()
                .map_err(|e| Error::invalid_args(format!("bad pattern `{pat}`: {e}")))?;
            set.add(glob);
        }
    }
    set.build()
        .map(Some)
        .map_err(|e| Error::invalid_args(format!("bad patterns: {e}")))
}

/// Receives entries from [`ArchiveReader::extract`]. Readers call it in archive order; `data`
/// is empty for directories and links.
pub trait EntrySink {
    fn entry(&mut self, entry: &Entry, data: &mut dyn Read, cx: &mut dyn Ctx) -> Result<()>;

    /// `entry` holds the same bytes as `earlier`, which this pass handed over in full: a cabinet
    /// file that shares its data with another. A sink that can take it from what it made of
    /// `earlier` does, and says so (`FsSink` copies the file it wrote, `TestSink` counts it);
    /// otherwise the reader hands the data over as usual. `decoded` says the reader still holds
    /// those bytes decoded, so handing them over costs no decoding: `FsSink` then writes them
    /// rather than copy a file it has just written, which Windows may scan before it can be
    /// read (docs/M8.md §16).
    fn same_as(
        &mut self,
        _entry: &Entry,
        _earlier: &Entry,
        _decoded: bool,
        _cx: &mut dyn Ctx,
    ) -> Result<bool> {
        Ok(false)
    }

    /// The sink, when it writes files to disk: a reader that can extract on several threads
    /// then plans and writes through it (zip, docs/M6.md §6.3).
    fn as_fs_sink(&mut self) -> Option<&mut crate::FsSink> {
        None
    }
}

/// An open archive.
pub trait ArchiveReader: Send {
    fn format(&self) -> FormatId;

    /// The reader itself, so a writer of the same format can find its own reader behind the
    /// trait object and copy entries without decoding them ([`ArchiveWriter::copy_from`]).
    fn as_any_mut(&mut self) -> &mut dyn Any;

    /// The entry index. Zip reads it from the central directory when it opens; tar, behind a
    /// codec, has to decode the whole stream once, so it builds it on first use.
    fn entries(&mut self, cx: &mut dyn Ctx) -> Result<&[Entry]>;

    /// The entries read before `cx` said stop, and whether that was all of them: the preview
    /// pane's listing, which has a time limit (docs/M16.md §3). Formats that build the index by
    /// decoding keep what they read; the rest list in full or fail, as this default does.
    fn entries_partial(&mut self, cx: &mut dyn Ctx) -> Result<(&[Entry], bool)> {
        self.entries(cx).map(|e| (e, true))
    }

    fn info(&mut self, cx: &mut dyn Ctx) -> Result<ArchiveInfo>;

    /// Streams the selected entries to `sink` in archive order, in a single pass. It doesn't
    /// need the index first, so extracting a `tar.zst` decodes it once.
    fn extract(
        &mut self,
        sel: &Selection,
        sink: &mut dyn EntrySink,
        cx: &mut dyn Ctx,
    ) -> Result<()>;

    /// One entry's data, by id. Entries of formats without random access are reached by
    /// decoding from the start.
    fn open_entry(&mut self, id: usize, cx: &mut dyn Ctx) -> Result<Box<dyn Read + '_>>;

    /// Tests the archive its own way, when it has one: the 7-Zip backend runs `7z t`
    /// (docs/M6.md §3.5). `None`, the default, has `archive.test` read every entry through a
    /// [`crate::TestSink`].
    fn test(&mut self, cx: &mut dyn Ctx) -> Option<Result<crate::TestReport>> {
        let _ = cx;
        None
    }
}

/// An entry to add to a new archive.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NewEntry {
    /// `/`-separated archive path, without a trailing `/`.
    pub path: String,
    pub kind: NewKind,
    /// The data size, for files; tar writes it up front and fails if the file changes size.
    pub size: u64,
    pub modified: Option<SystemTime>,
    /// When the file was created, where the system says; only `.bhive` stores it.
    pub created: Option<SystemTime>,
    pub unix_mode: Option<u32>,
    pub dos_attrs: Option<u32>,
    /// The file on disk the entry comes from, when there is one (`ops::plan`'s); `None` for
    /// entries decoded from another archive. Writers that take files by path read it themselves
    /// ([`ArchiveWriter::reads_sources`]).
    pub source: Option<PathBuf>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum NewKind {
    File,
    Dir,
    Symlink { target: String },
}

/// An entry of the source archive to keep in the one being written, under `path`: its own, or
/// a new name (docs/M5.md §3.2).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Keep {
    pub id: usize,
    pub path: String,
}

/// What [`ArchiveWriter::copy_from`] did with the entries it was given.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Copied {
    /// The ids it didn't copy, in the order given: the caller decodes them and adds them.
    pub rest: Vec<usize>,
    /// Entries copied as they were, without decoding.
    pub copied: u64,
    /// Entries the writer decoded and encoded again itself: the kept entries of a 7z block that
    /// lost one, or a compressed tar's.
    pub recompressed: u64,
}

impl Copied {
    /// Nothing copied: every entry is left to the caller.
    pub fn nothing(keep: &[Keep]) -> Self {
        Self {
            rest: keep.iter().map(|k| k.id).collect(),
            ..Self::default()
        }
    }
}

/// The entry a hard link's data is: the last file before it with the target's path, as tar
/// links point back, else the first after it, since a newc cpio carries a group's data in its
/// last member (docs/M5.md §5.2).
pub fn link_target<'a>(entries: &'a [Entry], link: &Entry) -> Option<&'a Entry> {
    let EntryKind::Hardlink { target } = &link.kind else {
        return None;
    };
    let t = normalize(target);
    let at = link.id.min(entries.len());
    let is_it = |e: &&Entry| e.kind == EntryKind::File && normalize(&e.path) == t;
    entries[..at]
        .iter()
        .rev()
        .find(is_it)
        .or_else(|| entries[at..].iter().find(is_it))
}

/// Writes a new archive. `finish` must be called; until it succeeds the output is incomplete.
pub trait ArchiveWriter {
    /// Every entry the archive will hold, in order, kept ones under their new paths, before
    /// the first is copied or added. A writer refuses here what it can't store, before anything
    /// is written (a cpio's files of 4 GiB), and ar writes its table of long names. The default
    /// does nothing.
    fn expect(&mut self, entries: &[NewEntry]) -> Result<()> {
        let _ = entries;
        Ok(())
    }

    /// Whether the format stores this kind of entry. ar and CAB hold only files, their folders
    /// coming from their paths, so folders and links are left out of them, the links reported.
    fn holds(&self, kind: &NewKind) -> bool {
        let _ = kind;
        true
    }

    /// The writer reads each file from its [`NewEntry::source`] itself, when it has one, so
    /// [`ArchiveWriter::add`] is given an empty reader for those: ISO and squashfs, whose
    /// libraries read every file only when the image is written (docs/M5.md §5.9, §5.10).
    fn reads_sources(&self) -> bool {
        false
    }

    fn add(&mut self, entry: &NewEntry, data: &mut dyn Read, cx: &mut dyn Ctx) -> Result<()>;

    /// Copies whichever of `keep` it can without decoding them, from `source` when that is a
    /// reader of its own format, in the order given and before anything is added. The rest are
    /// returned for the caller to decode and add. The default copies nothing.
    fn copy_from(
        &mut self,
        source: &mut dyn ArchiveReader,
        keep: &[Keep],
        cx: &mut dyn Ctx,
    ) -> Result<Copied> {
        let _ = (source, cx);
        Ok(Copied::nothing(keep))
    }

    /// For a writer that packs files into solid blocks: the most bytes one block holds.
    /// `ops::create` then hands it files in groups through [`ArchiveWriter::add_solid`].
    fn solid_block_limit(&self) -> Option<u64> {
        None
    }

    /// Adds `entries` (non-empty files) as one solid block. `open(i)` opens entry `i`'s data
    /// when the writer reaches it. The default adds them one by one.
    fn add_solid(
        &mut self,
        entries: &[NewEntry],
        open: &mut dyn FnMut(usize) -> Result<Box<dyn Read>>,
        cx: &mut dyn Ctx,
    ) -> Result<()> {
        for (i, e) in entries.iter().enumerate() {
            let mut data = open(i)?;
            self.add(e, &mut data, cx)?;
        }
        Ok(())
    }

    /// How many entries the writer compresses at once. Above one, `ops` hands it every entry
    /// through [`ArchiveWriter::add_all`] (zip, docs/M6.md §6.2).
    fn workers(&self) -> usize {
        1
    }

    /// Adds `entries`, in order. `open(k)` opens entry `k`'s data (a file's), from any
    /// thread. The default adds them one by one.
    fn add_all(&mut self, entries: &[NewEntry], open: &Opener<'_>, cx: &mut dyn Ctx) -> Result<()> {
        for (k, e) in entries.iter().enumerate() {
            let mut data: Box<dyn Read + Send> = match e.kind {
                NewKind::File => open(k)?,
                _ => Box::new(std::io::empty()),
            };
            self.add(e, &mut data, cx)?;
        }
        Ok(())
    }

    /// Completes the archive. The disk images do most of their work here, reporting progress
    /// and checking for cancellation through `cx`.
    fn finish(self: Box<Self>, cx: &mut dyn Ctx) -> Result<()>;
}

/// Opens entry `k`'s data for [`ArchiveWriter::add_all`], on whichever thread asks.
pub type Opener<'a> = dyn Fn(usize) -> Result<Box<dyn Read + Send + 'a>> + Sync + 'a;

#[cfg(test)]
mod tests {
    use super::*;

    fn entry(path: &str) -> Entry {
        Entry::new(0, path.into(), EntryKind::File)
    }

    fn sel(paths: &[&str], include: &[&str], exclude: &[&str]) -> Selection {
        let v = |s: &[&str]| s.iter().map(|x| (*x).to_owned()).collect::<Vec<_>>();
        Selection::new(&v(paths), &v(include), &v(exclude)).unwrap()
    }

    #[test]
    fn selection_rules() {
        assert!(Selection::all().matches(&entry("a/b.txt")));

        let s = sel(&["docs"], &[], &[]);
        assert!(s.matches(&entry("docs/a.md")));
        assert!(s.matches(&entry("./docs/")));
        assert!(!s.matches(&entry("docsx/a.md")));

        let s = sel(&[], &["*.txt"], &[]);
        assert!(s.matches(&entry("a.txt")));
        assert!(s.matches(&entry("deep/er/b.txt")));
        assert!(!s.matches(&entry("c.md")));

        let s = sel(&[], &["docs/**/*.md"], &[]);
        assert!(s.matches(&entry("docs/x/y.md")));
        assert!(!s.matches(&entry("other/docs/y.md")));

        let s = sel(&[], &[], &["build"]);
        assert!(!s.matches(&entry("src/build/out.o")));
        assert!(s.matches(&entry("src/main.rs")));

        assert!(Selection::new(&[], &["[".into()], &[]).is_err());
        assert!(Selection::ids([2]).matches(&Entry::new(2, "x".into(), EntryKind::File)));
        assert!(!Selection::ids([2]).matches(&entry("x")));
    }

    #[test]
    #[cfg(windows)]
    fn selection_ignores_case_on_windows() {
        assert!(sel(&["Docs"], &[], &[]).matches(&entry("docs/A.md")));
        assert!(sel(&[], &["*.TXT"], &[]).matches(&entry("a.txt")));
    }

    #[test]
    fn compressed_tar_has_no_random_access() {
        assert!(caps_for(FormatId::Tar, &[]).random_access);
        assert!(!caps_for(FormatId::Tar, &[CodecId::Zstd]).random_access);
    }
}
