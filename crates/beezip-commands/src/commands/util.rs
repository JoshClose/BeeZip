//! Helpers the commands share.

use std::path::{Path, PathBuf};

use std::sync::Arc;

use beezip_core::{NameDecoding, OpenOptions, Opened, safefs::Partial, source::open};

use crate::{
    CmdError, ErrorCode, JobCtx,
    cache::{ArchiveCache, Key, OpenArchive},
    codepages,
    wire::{NameEncoding, Secret},
};

/// `path` made absolute against the current directory, as the CLI's relative paths mean.
pub fn absolute(path: &Path) -> PathBuf {
    std::path::absolute(path).unwrap_or_else(|_| path.to_path_buf())
}

/// A volume set's parts named the way `given` (one of them) was: they all sit in its folder,
/// so a relative path gives relative parts (outputs show paths as people wrote them).
pub fn as_given(given: &Path, parts: &[PathBuf]) -> Vec<PathBuf> {
    let dir = given.parent().unwrap_or(Path::new(""));
    parts
        .iter()
        .map(|p| match p.file_name() {
            Some(name) => dir.join(name),
            None => p.clone(),
        })
        .collect()
}

/// How an input asks for its archive to be opened: how its names are read, whether a `.bhive`
/// without its index is opened from the records before its cells (docs/M13.md §7), and which
/// of a `.bhive`'s versions (docs/M15.md §5).
#[derive(Debug, Clone, Copy, Default)]
pub struct Opening {
    pub encoding: Option<NameEncoding>,
    pub recover: bool,
    pub version: Option<u32>,
}

impl Opening {
    pub fn new(encoding: Option<NameEncoding>, recover: Option<bool>) -> Self {
        Self {
            encoding,
            recover: recover.unwrap_or(false),
            version: None,
        }
    }

    /// The same, opening `version` of a `.bhive` instead of its current one.
    pub fn at(self, version: Option<u32>) -> Self {
        Self { version, ..self }
    }
}

impl From<Option<NameEncoding>> for Opening {
    fn from(encoding: Option<NameEncoding>) -> Self {
        Self {
            encoding,
            recover: false,
            version: None,
        }
    }
}

/// Opens an archive under the job's limits, with the input's password set.
pub fn open_archive(
    path: &Path,
    password: Option<&Secret>,
    opening: impl Into<Opening>,
    cx: &mut JobCtx,
) -> Result<Opened, CmdError> {
    let opts = open_options(opening, cx);
    open_archive_with(path, password, &opts, cx)
}

/// The job's open options, reading names in `encoding` (else the config's). Keep them to share
/// their budget with an `FsSink`.
pub fn open_options(opening: impl Into<Opening>, cx: &JobCtx) -> OpenOptions {
    let opening = opening.into();
    // A config that can't be read gives one per core, the default.
    let threads = cx.config().ok().map_or(0, |c| c.extract.threads);
    OpenOptions {
        recover: opening.recover,
        version: opening.version,
        ..OpenOptions::new(cx.policy().limits.clone())
            .with_names(names(opening.encoding, cx))
            .with_threads(threads)
    }
}

/// How names are read: in `encoding`, else in `[names] encoding`, on this system's code pages.
/// A config that can't be read gives "auto", as its limits give the defaults.
pub fn names(encoding: Option<NameEncoding>, cx: &JobCtx) -> NameDecoding {
    let encoding = encoding
        .or_else(|| cx.config().ok().map(|c| c.names.encoding))
        .unwrap_or_default();
    codepages::decoding(encoding.into())
}

pub fn open_archive_with(
    path: &Path,
    password: Option<&Secret>,
    opts: &OpenOptions,
    cx: &mut JobCtx,
) -> Result<Opened, CmdError> {
    cx.set_password(password);
    let path = absolute(path);
    cx.set_archive(&path);
    Ok(open(&path, opts, cx)?)
}

/// An archive lent from the engine's cache, or opened for this job. Dropped without going back,
/// it tells the cache, so a job waiting for it opens its own.
struct Lent {
    archive: Option<OpenArchive>,
    home: Option<(Arc<ArchiveCache>, Key)>,
}

impl Lent {
    /// Back to the cache, unless a password reached the reader, the job was cancelled, or it is
    /// an encrypted `.bhive`, which holds its file key (docs/M14.md §13).
    fn give_back(mut self, cx: &JobCtx) {
        let unlocked = self.archive.as_mut().is_some_and(|a| {
            a.opened
                .reader
                .as_any_mut()
                .downcast_mut::<beezip_core::format::bhive::BhiveReader>()
                .is_some_and(|r| r.unlocked().is_some())
        });
        if !cx.password_used()
            && !cx.is_cancelled()
            && !unlocked
            && let (Some((cache, key)), Some(archive)) = (self.home.take(), self.archive.take())
        {
            cache.give_back(key, archive);
        }
    }
}

impl Drop for Lent {
    fn drop(&mut self) {
        if let Some((cache, key)) = self.home.take() {
            cache.release(&key);
        }
    }
}

/// Runs `f` on the archive at `path`, lent from the engine's archive cache (docs/M3.md §4.2)
/// or opened. It goes back afterwards, unless the job was cancelled, a password reached the
/// reader, or `f` failed reading it; an error about the arguments keeps it.
pub fn with_archive<T>(
    path: &Path,
    password: Option<&Secret>,
    opening: impl Into<Opening>,
    cx: &mut JobCtx,
    f: impl FnOnce(&mut OpenArchive, &mut JobCtx) -> Result<T, CmdError>,
) -> Result<T, CmdError> {
    let mut lent = open_lent(path, password, opening.into(), cx)?;
    let Some(archive) = lent.archive.as_mut() else {
        return Err(CmdError::internal("the archive was lent twice"));
    };
    let result = f(archive, cx);
    let keep = match &result {
        Ok(_) => true,
        Err(e) => matches!(
            e.code,
            ErrorCode::InvalidArgs | ErrorCode::NotFound | ErrorCode::UnsupportedOperation
        ),
    };
    if keep {
        lent.give_back(cx);
    }
    result
}

fn open_lent(
    path: &Path,
    password: Option<&Secret>,
    opening: Opening,
    cx: &mut JobCtx,
) -> Result<Lent, CmdError> {
    cx.set_password(password);
    let path = absolute(path);
    let limits = cx.policy().limits.clone();
    let names = names(opening.encoding, cx);
    // An archive opened from its records, or at an earlier version, is this job's alone: the
    // cache keeps archives as they open without either.
    let cache = cx
        .cache()
        .filter(|_| !opening.recover && opening.version.is_none())
        .cloned();
    let canonical = std::fs::canonicalize(&path).ok();
    if let (Some(cache), Some(canonical)) = (&cache, &canonical)
        && let Some((archive, key)) = cache.lend(canonical, &limits, &names)
    {
        return Ok(Lent {
            archive: Some(archive),
            home: Some((Arc::clone(cache), key)),
        });
    }
    let opts = OpenOptions {
        recover: opening.recover,
        version: opening.version,
        ..OpenOptions::new(limits.clone()).with_names(names)
    };
    cx.set_archive(&path);
    let started = std::time::Instant::now();
    let opened = open(&path, &opts, cx)?;
    let opening = started.elapsed();
    let home = match (cache, canonical) {
        (Some(cache), Some(canonical)) => {
            Key::new(canonical, limits, names, &opened.detection.volumes).map(|key| (cache, key))
        }
        _ => None,
    };
    Ok(Lent {
        archive: Some(OpenArchive::new(opened, opts.budget, opening)),
        home,
    })
}

/// Writes `target` through `<name>.<random>.beezip-partial` in its directory and renames it into
/// place when `write` succeeds. On failure or cancellation the partial file is deleted.
pub fn write_atomically(
    target: &Path,
    write: impl FnOnce(&mut std::fs::File) -> Result<(), CmdError>,
) -> Result<(), CmdError> {
    let dir = match target.parent() {
        Some(p) if !p.as_os_str().is_empty() => p.to_path_buf(),
        _ => PathBuf::from("."),
    };
    let name = target
        .file_name()
        .map(|n| n.to_string_lossy().into_owned())
        .unwrap_or_default();
    let mut tmp = Partial::create(&dir, &format!(".{name}"))?;
    write(tmp.file_mut())?;
    tmp.persist(target)?;
    Ok(())
}

/// The archive's name without archive or codec extensions: `a.tar.zst` → `a`, `b.zip` → `b`,
/// `a.part1.rar` → `a`. The Explorer menu's titles use the same function (docs/M4.md §3.2).
pub fn archive_stem(path: &Path) -> String {
    let name = path
        .file_name()
        .map(|n| n.to_string_lossy().into_owned())
        .unwrap_or_default();
    beezip_menu::archive_stem(&name)
}

/// Fails with `Conflict` if `path` exists and `overwrite` isn't set.
pub fn check_output(path: &Path, overwrite: bool) -> Result<(), CmdError> {
    if !overwrite && std::fs::symlink_metadata(path).is_ok() {
        return Err(CmdError::new(
            ErrorCode::Conflict,
            format!(
                "`{}` already exists; set `overwrite` (--overwrite) to replace it",
                path.display()
            ),
        ));
    }
    Ok(())
}

/// A level for `name` (a codec or zip method): the input's, else the config's, else none.
pub fn level(input: Option<i32>, name: &str, cx: &JobCtx) -> Result<Option<i32>, CmdError> {
    Ok(match input {
        Some(l) => Some(l),
        None => cx.config()?.level(name),
    })
}

#[cfg(test)]
pub(crate) mod tests {
    use clap::{Args, FromArgMatches};
    use serde::{Serialize, de::DeserializeOwned};

    /// The CLI with only `args` and JSON with only `json` give the same input: the defaults on
    /// both sides agree (docs/M1.md §4.2).
    pub(crate) fn cli_matches_json<T>(args: &[&str], json: serde_json::Value)
    where
        T: Args + FromArgMatches + Serialize + DeserializeOwned,
    {
        let cmd = T::augment_args(clap::Command::new("t").no_binary_name(true));
        let matches = cmd.try_get_matches_from(args).expect("the CLI parses");
        let from_cli = T::from_arg_matches(&matches).expect("the CLI builds the input");
        let from_json: T = serde_json::from_value(json).expect("the JSON builds the input");
        assert_eq!(
            serde_json::to_value(&from_cli).unwrap(),
            serde_json::to_value(&from_json).unwrap()
        );
    }

    #[test]
    fn stems() {
        use std::path::Path;
        let s = |p: &str| super::archive_stem(Path::new(p));
        assert_eq!(s("a.tar.zst"), "a");
        assert_eq!(s("b.zip"), "b");
        assert_eq!(s("c.tgz"), "c");
        assert_eq!(s("notes.txt.gz"), "notes.txt");
        assert_eq!(s("d.e.zip"), "d.e");
        assert_eq!(s(".zip"), ".zip");
        assert_eq!(s("e.tar.zst.002"), "e");
        // A split ISO is an archive's set; a split file of anything else keeps its name.
        assert_eq!(s("big.iso.001"), "big");
        assert_eq!(s("big.img.001"), "big.img");
        assert_eq!(s("a.part1.rar"), "a");
    }

    /// beezip-menu knows extensions from a generated list (`cargo xtask codegen`), not from
    /// core. Every extension core reads must be an archive to the menu, and lose itself in a
    /// stem, so a stale list fails here as well as in `codegen --check`.
    #[test]
    fn the_menu_knows_every_extension_core_reads() {
        use beezip_core::{CodecId, codec::TAR_SHORTHANDS};
        // The formats the menu leaves out aren't in its list (`formats_list::in_menu`).
        let formats = beezip_core::format::formats()
            .filter(|f| crate::commands::formats_list::in_menu(f.id()))
            .flat_map(|f| f.extensions().iter());
        let codecs = CodecId::ALL
            .into_iter()
            .flat_map(|c| c.codec().extensions().iter());
        for ext in formats.chain(codecs).chain(TAR_SHORTHANDS.iter()) {
            let name = format!("name{ext}");
            assert!(beezip_menu::is_archive(&name), "{name}");
            assert_eq!(beezip_menu::archive_stem(&name), "name", "{name}");
        }
    }
}
