//! What `archive.add`, `archive.remove`, `archive.rename` and `archive.convert` share
//! (docs/M5.md §7): the write options for an archive kind, the per-archive edit lock, the
//! cache's eviction after a swap, and the edits' output.

use std::path::{Path, PathBuf};

use beezip_core::{
    Action, ArchiveKind, EditOp, EditOptions, EditReport, EncodeOpts, WriteSpec,
    format::{
        bhive::{
            BhiveWriteOptions, Level as BhiveLevel, crypt::Protection, parity::Setting,
            sign::Signing,
        },
        cab::{CabMethod, CabWriteOptions},
        sevenz::{SevenZMethod, SevenZWriteOptions},
        squashfs::{SquashfsMethod, SquashfsWriteOptions},
        zip::{ZipMethod, ZipWriteOptions},
    },
    ops,
};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    CmdError, JobCtx,
    commands::util::{absolute, open_options},
    config::Config,
    wire::{
        ArchiveFormatName, EncryptionName, LevelName, MethodName, NameEncoding, Secret,
        SevenZMethodName, ZipMethodName, human_size,
    },
};

/// The options a new archive or an edit is written with, as the inputs give them.
#[derive(Debug, Clone, Default)]
pub struct SpecArgs {
    pub method: Option<MethodName>,
    pub level: Option<i32>,
    /// A level given by name, which only a `.bhive` has.
    pub level_name: Option<LevelName>,
    pub threads: Option<u32>,
    pub password: Option<String>,
    pub encryption: Option<EncryptionName>,
    pub encrypt_headers: Option<bool>,
    pub solid: Option<bool>,
    /// A `.bhive`'s ways in, made from the input (docs/M14.md §8). `password` is then left out.
    pub protection: Option<Protection>,
    /// A `.bhive`'s signers (docs/M14.md §11).
    pub signing: Option<Signing>,
    /// A `.bhive`'s comment (docs/bhive.md §6.2); empty clears an edited archive's.
    pub comment: Option<String>,
    /// A new `.bhive`'s recovery data (docs/bhive.md §14): `None` takes `[bhive]
    /// recovery_data`, and `off` overrides it. An edit keeps the archive's own.
    pub recovery_data: Option<Setting>,
    /// An edit: `password` opens the archive. Core keeps an encrypted `.bhive`'s file key and
    /// slots through it (`Protection::Keep`, PR A); `protection` stays `None`.
    pub edit: bool,
}

/// A level for `name` (a codec or zip method): the input's, else the config's, else none.
fn level(input: Option<i32>, name: &str, config: &Config) -> Option<i32> {
    input.or_else(|| config.level(name))
}

/// How to write `kind` with `args`, checked before anything is touched. `what` names the
/// archive in messages about options that don't fit its format.
pub fn spec_for(
    kind: ArchiveKind,
    args: &SpecArgs,
    config: &Config,
) -> Result<WriteSpec, CmdError> {
    let threads = args.threads.unwrap_or(config.create.threads);
    let only_7z = |what: &str, set: bool| -> Result<(), CmdError> {
        if set && kind != ArchiveKind::SevenZ {
            return Err(CmdError::invalid_args(format!("`{what}` is for 7z")));
        }
        Ok(())
    };
    // `off` suits any format; an amount only a .bhive.
    let recovery_data = matches!(args.recovery_data, Some(Setting::Amount(_)));
    if kind != ArchiveKind::Bhive
        && (args.protection.is_some()
            || args.signing.is_some()
            || args.comment.is_some()
            || recovery_data)
    {
        let what = if args.signing.is_some() {
            "sign"
        } else if args.comment.is_some() {
            "comment"
        } else if recovery_data {
            "recovery_data"
        } else {
            "protection"
        };
        return Err(CmdError::invalid_args(format!(
            "`{what}` is for a .bhive; a {} can't hold it",
            kind.name()
        )));
    }
    only_7z("solid", args.solid.is_some())?;
    only_7z("encrypt_headers", args.encrypt_headers.is_some())?;
    if let Some(name) = args.level_name
        && kind != ArchiveKind::Bhive
    {
        return Err(CmdError::invalid_args(format!(
            "`{}` is a level of a .bhive; a {}'s levels are numbers (`formats.list` shows them)",
            name.name(),
            kind.name()
        )));
    }
    match kind {
        ArchiveKind::Bhive => {
            if args.method.is_some() {
                return Err(CmdError::invalid_args(
                    "`method` is for zip, 7z, cab and squashfs; a .bhive has levels: 0 to 4, or \
                     none, fast, balanced, high and max",
                ));
            }
            if args.encryption.is_some() {
                return Err(CmdError::invalid_args(
                    "`encryption` is for zip: a .bhive with a password, or any other way in, is \
                     always AES-256-GCM",
                ));
            }
            if args.password.is_some() && !args.edit {
                return Err(CmdError::internal(
                    "a .bhive's password reached its write options instead of its ways in",
                ));
            }
            let level = match (
                args.level_name,
                args.level.or_else(|| config.level("bhive")),
            ) {
                (Some(name), _) => name.level(),
                (None, Some(n)) => BhiveLevel::from_number(i64::from(n)).ok_or_else(|| {
                    CmdError::invalid_args(format!(
                        "a .bhive's levels are 0 to 4 (none, fast, balanced, high, max), \
                             not {n}"
                    ))
                })?,
                (None, None) => BhiveLevel::default(),
            };
            Ok(WriteSpec::Bhive(BhiveWriteOptions {
                level,
                threads,
                memory: None,
                cell_size: None,
                // An edit with no level given keeps the archive's own, whatever the config's.
                inherit: args.level.is_none() && args.level_name.is_none(),
                protection: args.protection.clone(),
                signing: args.signing.clone(),
                comment: args.comment.clone(),
                // A new archive takes the input's amount, else the config's. An edit keeps the
                // archive's own: core reads it from the archive (docs/M17.md §4).
                recovery_data: match args.recovery_data {
                    Some(setting) => setting.amount(),
                    None if args.edit => None,
                    None => config.bhive.recovery_data.setting().amount(),
                },
            }))
        }
        ArchiveKind::SevenZ => {
            let method = match args.method {
                None => SevenZMethod::Lzma2,
                Some(m) => m.sevenz().map(SevenZMethodName::method).ok_or_else(|| {
                    CmdError::invalid_args(format!(
                        "`{}` isn't a 7z method; use lzma2, lzma, ppmd, bzip2, deflate or copy",
                        m.name()
                    ))
                })?,
            };
            if args.encryption.is_some() {
                return Err(CmdError::invalid_args(
                    "`encryption` is for zip; a 7z with a password is always AES-256",
                ));
            }
            if args.encrypt_headers == Some(true) && args.password.is_none() {
                return Err(CmdError::invalid_args("`encrypt_headers` needs a password"));
            }
            let opts = SevenZWriteOptions {
                method,
                level: level(args.level, method.name(), config),
                threads,
                password: args.password.clone(),
                encrypt_headers: args.encrypt_headers.unwrap_or(true),
                solid: args.solid.unwrap_or(true),
            };
            // Check the level now, before any file is touched.
            opts.resolve_level()?;
            Ok(WriteSpec::SevenZ(opts))
        }
        ArchiveKind::Zip => {
            let method = match args.method {
                None => ZipMethod::Deflate,
                Some(m) => m.zip().map(ZipMethodName::method).ok_or_else(|| {
                    CmdError::invalid_args(format!(
                        "`{}` isn't a zip method; use store, deflate, bzip2, zstd, xz or ppmd",
                        m.name()
                    ))
                })?,
            };
            if args.encryption.is_some() && args.password.is_none() {
                return Err(CmdError::invalid_args("`encryption` needs a password"));
            }
            let opts = ZipWriteOptions {
                method,
                level: level(args.level, method.name(), config),
                password: args.password.clone(),
                encryption: args
                    .encryption
                    .map(EncryptionName::encryption)
                    .unwrap_or_default(),
                threads,
            };
            opts.check()?;
            Ok(WriteSpec::Zip(opts))
        }
        ArchiveKind::Tar(codec) | ArchiveKind::Cpio(codec) => {
            let what = if matches!(kind, ArchiveKind::Tar(_)) {
                "tar"
            } else {
                "cpio"
            };
            if args.method.is_some() {
                return Err(CmdError::invalid_args(format!(
                    "`method` is for zip, 7z and cab; a {what}'s codec comes from its name or `format`"
                )));
            }
            if args.password.is_some() || args.encryption.is_some() {
                return Err(CmdError::invalid_args(format!(
                    "{what} can't be encrypted; use zip or 7z"
                )));
            }
            let level = match codec {
                Some(c) => {
                    let l = level(args.level, c.name(), config);
                    EncodeOpts {
                        level: l,
                        ..EncodeOpts::default()
                    }
                    .resolve_level(c, c.codec().levels())?;
                    l
                }
                None if args.level.is_some() => {
                    return Err(CmdError::invalid_args(format!(
                        "a plain {what} isn't compressed, so it has no level"
                    )));
                }
                None => None,
            };
            let opts = EncodeOpts {
                level,
                threads,
                ..EncodeOpts::default()
            };
            Ok(match kind {
                ArchiveKind::Tar(_) => WriteSpec::Tar { codec, opts },
                _ => WriteSpec::Cpio { codec, opts },
            })
        }
        ArchiveKind::Ar => {
            if args.method.is_some() || args.level.is_some() {
                return Err(CmdError::invalid_args(
                    "an ar isn't compressed, so it has no `method` or `level`",
                ));
            }
            if args.password.is_some() || args.encryption.is_some() {
                return Err(CmdError::invalid_args(
                    "ar can't be encrypted; use zip or 7z",
                ));
            }
            Ok(WriteSpec::Ar)
        }
        ArchiveKind::Cab => {
            let method = match args.method {
                None => CabMethod::Mszip,
                Some(m) => m.cab().ok_or_else(|| {
                    CmdError::invalid_args(format!(
                        "`{}` isn't a cab method; use mszip or store",
                        m.name()
                    ))
                })?,
            };
            if args.level.is_some() {
                return Err(CmdError::invalid_args("a cab has no compression levels"));
            }
            if args.password.is_some() || args.encryption.is_some() {
                return Err(CmdError::invalid_args(
                    "a cab can't be encrypted; use zip or 7z",
                ));
            }
            Ok(WriteSpec::Cab(CabWriteOptions { method }))
        }
        ArchiveKind::Iso | ArchiveKind::Dmg => {
            let what = if kind == ArchiveKind::Iso {
                "an ISO"
            } else {
                "a DMG"
            };
            if args.method.is_some() || args.level.is_some() {
                return Err(CmdError::invalid_args(format!(
                    "{what} is written one way, so it has no `method` or `level`"
                )));
            }
            if args.password.is_some() || args.encryption.is_some() {
                return Err(CmdError::invalid_args(format!(
                    "{what} can't be encrypted here; use zip or 7z"
                )));
            }
            Ok(if kind == ArchiveKind::Iso {
                WriteSpec::Iso(Default::default())
            } else {
                WriteSpec::Dmg(Default::default())
            })
        }
        ArchiveKind::Squashfs => {
            let method = match args.method {
                None => SquashfsMethod::Gzip,
                Some(m) => m.squashfs().ok_or_else(|| {
                    CmdError::invalid_args(format!(
                        "`{}` isn't a squashfs method; use gzip, xz, zstd, lz4 or lzo",
                        m.name()
                    ))
                })?,
            };
            if args.password.is_some() || args.encryption.is_some() {
                return Err(CmdError::invalid_args(
                    "squashfs can't be encrypted; use zip or 7z",
                ));
            }
            let level = method.resolve_level(level(args.level, method.name(), config))?;
            Ok(WriteSpec::Squashfs(SquashfsWriteOptions { method, level }))
        }
    }
}

/// What happens to an entry, in a dry run's plan.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(rename_all = "kebab-case")]
pub enum ChangeAction {
    Add,
    Replace,
    Remove,
    Rename,
    Skip,
}

impl From<Action> for ChangeAction {
    fn from(a: Action) -> Self {
        match a {
            Action::Add => Self::Add,
            Action::Replace => Self::Replace,
            Action::Remove => Self::Remove,
            Action::Rename => Self::Rename,
            Action::Skip => Self::Skip,
        }
    }
}

/// One change of a dry run: `path` is the entry's path afterwards (or the one removed); `from`
/// is the old path of a rename, or the file on disk being added.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct Change {
    pub action: ChangeAction,
    pub path: String,
    pub from: Option<String>,
}

/// What `archive.add`, `archive.remove`, `archive.rename` and `archive.update` return.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct EditOutput {
    pub path: PathBuf,
    pub format: ArchiveFormatName,
    pub added: u64,
    /// Entries replaced by a file of the same path.
    pub replaced: u64,
    pub removed: u64,
    pub renamed: u64,
    /// Files not added because an entry was there (the `never` and `newer` policies, or a skip).
    pub skipped: u64,
    /// How many entries the archive has now.
    pub entries: u64,
    /// Entries copied as they were, without decoding.
    pub copied: u64,
    /// Entries decoded and encoded again: a changed 7z block's, or a compressed tar's.
    pub recompressed: u64,
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// New files added in the clear to an archive whose entries are encrypted (`unencrypted`).
    pub unencrypted: u64,
    /// `archive.update`: files that hadn't changed, left as they were.
    pub unchanged: u64,
    /// The archive was appended to instead of written anew (a .bhive, docs/M15.md §3).
    pub in_place: bool,
    /// A .bhive's bytes only earlier versions use afterwards, which `archive.compact` drops.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub earlier_bytes: Option<u64>,
    pub dry_run: bool,
    /// For a dry run, and for `archive.update`, each change.
    pub plan: Option<Vec<Change>>,
}

/// Runs `op` on `archive`: one edit of it at a time in this process, then the cache forgets
/// it. `password` is tried first for reading; `args` give the write options.
pub fn run_edit(
    archive: &Path,
    op: &EditOp,
    args: &SpecArgs,
    password: Option<&Secret>,
    names: Option<NameEncoding>,
    dry_run: bool,
    cx: &mut JobCtx,
) -> Result<EditOutput, CmdError> {
    let path = absolute(archive);
    let canonical = std::fs::canonicalize(&path).map_err(|e| {
        CmdError::from(beezip_core::Error::io(
            format!("opening {}", archive.display()),
            &e,
        ))
    })?;
    let _guard = cx.edit_lock(&canonical)?;
    let config = cx.config()?.clone();
    // An edit changes the contents, which drops a .bhive's signatures: core says so once it has
    // opened the archive, before the new one is swapped in (docs/M14.md §11).
    cx.set_password(password);
    cx.set_archive(&path);
    let opts = EditOptions {
        open: open_options(names, cx),
        dry_run,
    };
    let mut spec = |kind| spec_for(kind, args, &config).map_err(beezip_core::Error::from);
    let result = ops::edit(&path, op, &mut spec, &opts, cx);
    if !dry_run && let Some(cache) = cx.cache() {
        cache.evict(&canonical);
    }
    let r = result?;
    // An update lists its changes whether or not it's a dry run (docs/M15.md §2).
    let listed = dry_run || matches!(op, EditOp::Update(_));
    Ok(output(archive, r, listed))
}

fn output(archive: &Path, r: EditReport, listed: bool) -> EditOutput {
    EditOutput {
        path: archive.to_path_buf(),
        format: r
            .kind
            .map(ArchiveFormatName::from_kind)
            .unwrap_or(ArchiveFormatName::Zip),
        added: r.added,
        replaced: r.replaced,
        removed: r.removed,
        renamed: r.renamed,
        skipped: r.skipped,
        entries: r.entries,
        copied: r.copied,
        recompressed: r.recompressed,
        bytes_before: r.bytes_before,
        bytes_after: r.bytes_after,
        unencrypted: r.unencrypted,
        unchanged: r.unchanged,
        in_place: r.in_place,
        earlier_bytes: r.earlier_bytes,
        dry_run: r.dry_run,
        plan: listed.then(|| {
            r.plan
                .into_iter()
                .map(|c| Change {
                    action: c.action.into(),
                    path: c.path,
                    from: c.from,
                })
                .collect()
        }),
    }
}

fn count(n: u64, one: &str, many: &str) -> String {
    format!("{n} {}", if n == 1 { one } else { many })
}

/// The one-line summary (docs/M5.md §7.4): "Added 3 files to a.zip (12 entries copied as they
/// were); 1.2 MiB → 1.4 MiB". A dry run lists its changes. An update counts the files it left
/// as they were (docs/M15.md §2).
pub fn human(out: &EditOutput) -> String {
    let name = out.path.file_name().map_or_else(
        || out.path.display().to_string(),
        |n| n.to_string_lossy().into_owned(),
    );
    let unchanged =
        (out.unchanged > 0).then(|| format!("{} unchanged", count(out.unchanged, "file", "files")));
    if let (true, Some(plan)) = (out.dry_run, &out.plan) {
        let also = unchanged.map(|u| format!(" ({u})")).unwrap_or_default();
        if plan.is_empty() {
            return format!("Nothing would change in {name}{also}");
        }
        let mut s = format!("Would change {name}{also}:\n");
        for c in plan {
            let line = match (c.action, &c.from) {
                (ChangeAction::Add, _) => format!("  add      {}", c.path),
                (ChangeAction::Replace, _) => format!("  replace  {}", c.path),
                (ChangeAction::Remove, _) => format!("  remove   {}", c.path),
                (ChangeAction::Rename, Some(f)) => format!("  rename   {f} -> {}", c.path),
                (ChangeAction::Rename, None) => format!("  rename   {}", c.path),
                (ChangeAction::Skip, _) => format!("  skip     {}  (already there)", c.path),
            };
            s.push_str(&line);
            s.push('\n');
        }
        return s.trim_end().to_owned();
    }
    // (verb, what, preposition), in order; the last one's preposition goes before the name.
    let mut parts: Vec<(&str, String, &str)> = Vec::new();
    if out.added > 0 {
        parts.push(("added", count(out.added, "file", "files"), "to"));
    }
    if out.replaced > 0 {
        parts.push(("replaced", count(out.replaced, "entry", "entries"), "in"));
    }
    if out.removed > 0 {
        parts.push(("removed", count(out.removed, "entry", "entries"), "from"));
    }
    if out.renamed > 0 {
        parts.push(("renamed", count(out.renamed, "entry", "entries"), "in"));
    }
    let mut s = match parts.last() {
        None => format!("Nothing changed in {name}"),
        Some((_, _, prep)) => {
            let said: Vec<String> = parts.iter().map(|(v, n, _)| format!("{v} {n}")).collect();
            let mut s = format!("{} {prep} {name}", said.join(", "));
            s[..1].make_ascii_uppercase();
            s
        }
    };
    let mut notes = Vec::new();
    // A .bhive added to in place keeps its entries where they are (docs/M15.md §3).
    match (out.in_place, out.copied) {
        (true, 0) => notes.push("in place".to_owned()),
        (true, 1) => notes.push("in place, 1 entry kept where it was".to_owned()),
        (true, n) => notes.push(format!("in place, {n} entries kept where they were")),
        (false, 0) => {}
        (false, 1) => notes.push("1 entry copied as it was".to_owned()),
        (false, n) => notes.push(format!("{n} entries copied as they were")),
    }
    if out.recompressed > 0 {
        notes.push(format!(
            "{} recompressed",
            count(out.recompressed, "entry", "entries")
        ));
    }
    if out.skipped > 0 {
        notes.push(format!("{} skipped", count(out.skipped, "file", "files")));
    }
    if out.unencrypted > 0 {
        notes.push(format!(
            "{} not encrypted",
            count(out.unencrypted, "new file", "new files")
        ));
    }
    notes.extend(unchanged);
    if !notes.is_empty() {
        s.push_str(&format!(" ({})", notes.join(", ")));
    }
    if !parts.is_empty() {
        s.push_str(&format!(
            "; {} → {}",
            human_size(out.bytes_before),
            human_size(out.bytes_after)
        ));
        if let (true, Some(earlier)) = (out.in_place, out.earlier_bytes.filter(|&e| e > 0)) {
            s.push_str(&format!(
                ", {} of it only earlier versions use (`compact` drops it)",
                human_size(earlier)
            ));
        }
    }
    s
}

#[cfg(test)]
mod tests {
    use super::*;

    fn out() -> EditOutput {
        EditOutput {
            path: Path::new("x").join("a.zip"),
            format: ArchiveFormatName::Zip,
            added: 3,
            replaced: 0,
            removed: 0,
            renamed: 0,
            skipped: 0,
            entries: 15,
            copied: 12,
            recompressed: 0,
            bytes_before: 1_258_291,
            bytes_after: 1_468_006,
            unencrypted: 0,
            unchanged: 0,
            in_place: false,
            earlier_bytes: None,
            dry_run: false,
            plan: None,
        }
    }

    #[test]
    fn summaries() {
        assert_eq!(
            human(&out()),
            "Added 3 files to a.zip (12 entries copied as they were); 1.2 MiB → 1.4 MiB"
        );
        let o = EditOutput {
            added: 1,
            replaced: 1,
            copied: 1,
            recompressed: 2,
            ..out()
        };
        assert_eq!(
            human(&o),
            "Added 1 file, replaced 1 entry in a.zip (1 entry copied as it was, 2 entries \
             recompressed); 1.2 MiB → 1.4 MiB"
        );
        let o = EditOutput {
            added: 0,
            skipped: 2,
            copied: 0,
            ..out()
        };
        assert_eq!(human(&o), "Nothing changed in a.zip (2 files skipped)");
        let o = EditOutput {
            path: Path::new("x").join("a.bhive"),
            format: ArchiveFormatName::Bhive,
            in_place: true,
            earlier_bytes: Some(2_097_152),
            ..out()
        };
        assert_eq!(
            human(&o),
            "Added 3 files to a.bhive (in place, 12 entries kept where they were); 1.2 MiB → \
             1.4 MiB, 2.0 MiB of it only earlier versions use (`compact` drops it)"
        );
    }

    #[test]
    fn updates_count_what_they_left() {
        let o = EditOutput {
            added: 1,
            replaced: 2,
            removed: 1,
            copied: 10,
            unchanged: 9,
            plan: Some(Vec::new()),
            ..out()
        };
        assert_eq!(
            human(&o),
            "Added 1 file, replaced 2 entries, removed 1 entry from a.zip (10 entries copied as \
             they were, 9 files unchanged); 1.2 MiB → 1.4 MiB"
        );
        let o = EditOutput {
            added: 0,
            copied: 0,
            unchanged: 1,
            ..out()
        };
        assert_eq!(human(&o), "Nothing changed in a.zip (1 file unchanged)");
        let change = |action, path: &str| Change {
            action,
            path: path.into(),
            from: None,
        };
        let o = EditOutput {
            dry_run: true,
            unchanged: 3,
            plan: Some(vec![
                change(ChangeAction::Add, "src/new.txt"),
                change(ChangeAction::Remove, "src/old.txt"),
            ]),
            ..out()
        };
        assert_eq!(
            human(&o),
            "Would change a.zip (3 files unchanged):\n  add      src/new.txt\n  remove   src/old.txt"
        );
        let o = EditOutput {
            dry_run: true,
            unchanged: 3,
            plan: Some(Vec::new()),
            ..out()
        };
        assert_eq!(
            human(&o),
            "Nothing would change in a.zip (3 files unchanged)"
        );
    }

    /// A new .bhive's recovery data is the input's, else `[bhive] recovery_data`; `off` wins
    /// over the config, an edit keeps the archive's own, and an amount is refused for another
    /// format while `off` isn't.
    #[test]
    fn recovery_data_from_the_input_or_the_config() {
        use beezip_core::format::bhive::parity::Amount;
        let config: Config = toml::from_str("[bhive]\nrecovery_data = \"3%\"\n").unwrap();
        let of = |args: &SpecArgs, config: &Config| match spec_for(ArchiveKind::Bhive, args, config)
        {
            Ok(WriteSpec::Bhive(o)) => o.recovery_data,
            other => panic!("{other:?}"),
        };
        let given = |s: &str| SpecArgs {
            recovery_data: Some(s.parse().unwrap()),
            ..SpecArgs::default()
        };
        assert_eq!(of(&SpecArgs::default(), &Config::default()), None);
        assert_eq!(
            of(&SpecArgs::default(), &config),
            Some(Amount::Percent(300))
        );
        assert_eq!(of(&given("50MiB"), &config), Some(Amount::Bytes(50 << 20)));
        assert_eq!(of(&given("off"), &config), None);
        let edit = SpecArgs {
            edit: true,
            ..SpecArgs::default()
        };
        assert_eq!(of(&edit, &config), None);

        let err = spec_for(ArchiveKind::Zip, &given("3%"), &config).unwrap_err();
        assert_eq!(err.code, crate::ErrorCode::InvalidArgs);
        assert_eq!(
            err.message,
            "`recovery_data` is for a .bhive; a zip can't hold it"
        );
        assert!(spec_for(ArchiveKind::Zip, &given("off"), &config).is_ok());
        // The config's default is a .bhive's alone.
        assert!(spec_for(ArchiveKind::Zip, &SpecArgs::default(), &config).is_ok());
    }
}
