use std::path::PathBuf;

use beezip_core::{Encryption, EntryKind, format::bhive::parity, preview::shown_line};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, JobCtx, LogLevel,
    commands::archive_recovery_data::{info_text, typed},
    commands::util::{absolute, as_given, with_archive},
    commands::{ArchiveProtectionOutput, RecoveryDataInfo},
    crypt::SignatureReport,
    protect,
    wire::{NameEncoding, Secret, human_size, ratio},
};

/// Summarise an archive: its format chain, entry counts, sizes and compression ratio, methods,
/// encryption, whether it is solid or self-extracting, and its comment.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveInfoInput {
    /// The archive.
    pub archive: PathBuf,
    /// The password, if entry names or data need one.
    #[arg(short, long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub password: Option<Secret>,
    /// How names stored as bytes are read: zip names without the UTF-8 flag, tar names outside
    /// pax records, cpio, ar, LHA, ARJ, ACE, ZOO, ARC and squashfs names, CAB names without the
    /// UTF-8 flag, ISO names outside Joliet [default: from config, `auto`].
    #[arg(long, value_enum, value_name = "ENCODING")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub name_encoding: Option<NameEncoding>,
    /// Open a .bhive whose index is missing or damaged (a download cut short) from the
    /// records before its cells, with the entries they still hold.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub recover: Option<bool>,
    /// Read this version of a .bhive that was edited in place, numbered from 1 for the first
    /// (`archive.versions` lists them), instead of the current one.
    #[arg(long, value_name = "N")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub version: Option<u32>,
}

/// How many entries are encrypted.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(rename_all = "kebab-case")]
pub enum EncryptionState {
    None,
    Some,
    All,
}

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveInfoOutput {
    pub archive: PathBuf,
    /// `zip`, `7z`, `rar`, `tar` or `stream`.
    pub format: String,
    /// `zstd → tar`.
    pub chain: String,
    pub codecs: Vec<String>,
    pub entries: u64,
    pub files: u64,
    pub dirs: u64,
    pub links: u64,
    /// The uncompressed size of the files.
    pub size: u64,
    /// The archive file's size.
    pub packed_size: u64,
    /// `packed_size / size`: 0.25 means the archive is a quarter of the original.
    pub ratio: f64,
    pub methods: Vec<String>,
    pub encryption: EncryptionState,
    /// Entries can't be decoded on their own (a solid 7z or RAR, a compressed tar, a bare
    /// compressed file).
    pub solid: bool,
    pub sfx: bool,
    pub comment: Option<String>,
    /// The files the archive is split across, first part first; just the archive when it
    /// isn't split.
    pub volumes: Vec<PathBuf>,
    /// The parts missing before a split `.bhive`'s last, part 1 included: it opens without
    /// them, and the files with any of their bytes in them can't be read. Any other split
    /// archive with a part missing doesn't open. Absent when none is.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub missing_volumes: Option<Vec<PathBuf>>,
    /// The parts of a split `.bhive` shorter than the others, so cut short: it opens, and the
    /// files with any of their bytes past their ends can't be read. Absent when none is.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub short_volumes: Option<Vec<PathBuf>>,
    /// 7z: blocks holding more than one file (reading a file decodes its block from the start).
    pub solid_blocks: Option<u64>,
    /// The entry names are encrypted too, so listing needs the password.
    pub encrypted_headers: bool,
    /// RAR: locked against changes.
    pub locked: bool,
    /// RAR: has a recovery record, for repairing damage.
    pub recovery_record: bool,
    /// Why `archive.add`, `archive.remove` and `archive.rename` would refuse the archive: its
    /// format, a volume set, a self-extracting archive, a read-only file. `null` when they
    /// wouldn't.
    pub not_editable: Option<String>,
    /// The formats opened, outermost first: `["vhdx", "gpt", "ntfs"]`, for the disk images, file
    /// systems and installers (`["msi", "cab"]`). Empty for the other formats.
    pub levels: Vec<String>,
    /// What those levels record: a volume's label, a WIM's images, the cluster size.
    pub properties: Vec<InfoProperty>,
    /// Things to know about the archive: where an MSI's files are listed.
    pub notes: Vec<String>,
    /// A `.bhive`'s ways in, when it is encrypted. Their names and keys are what the archive
    /// says of itself, which anyone who could open it could have changed (docs/bhive.md §12.9).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub protection: Option<ArchiveProtectionOutput>,
    /// A `.bhive`'s signatures, checked (docs/bhive.md §13).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub signatures: Option<Vec<SignatureReport>>,
    /// A `.bhive`'s versions: which one this is and how many there are, what only earlier ones
    /// use, and what an edit cut short left (docs/M15.md §3, §5).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub history: Option<HistoryInfo>,
    /// A `.bhive`'s recovery data, when it has some (docs/bhive.md §14).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub recovery_data: Option<crate::commands::RecoveryDataInfo>,
}

/// Where a .bhive's open version stands in its history.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct HistoryInfo {
    /// The version shown, from 1.
    pub version: u32,
    pub versions: u32,
    /// Bytes only earlier versions use, which `archive.compact` drops.
    pub earlier_bytes: u64,
    /// Bytes after the last complete version, left by an edit cut short; `archive.repair` cuts
    /// them off.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub cut_short: Option<u64>,
}

/// One fact a level of an archive records (docs/M6.md §3.5).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct InfoProperty {
    /// The level's format: `ntfs`.
    pub level: String,
    /// Its name: `Label`, `Cluster Size`.
    pub name: String,
    pub value: String,
}

pub struct ArchiveInfo;

impl Command for ArchiveInfo {
    const NAME: &'static str = "archive.info";
    const EFFECT: Effect = Effect::ReadOnly;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "info",
        aliases: &[],
        group: None,
    });

    type Input = ArchiveInfoInput;
    type Output = ArchiveInfoOutput;

    fn access(input: &ArchiveInfoInput) -> Vec<Access> {
        vec![Access::Read(input.archive.clone())]
    }

    fn run(input: ArchiveInfoInput, cx: &mut JobCtx) -> Result<ArchiveInfoOutput, CmdError> {
        let given = input.archive.clone();
        with_archive(
            &given,
            input.password.as_ref(),
            crate::commands::util::Opening::new(input.name_encoding, input.recover)
                .at(input.version),
            cx,
            |a, cx| {
                let opened = &mut a.opened;
                let info = opened.reader.info(cx)?;
                let entries = opened.reader.entries(cx)?;
                a.entries = Some(entries.len());
                let count = |pred: fn(&EntryKind) -> bool| {
                    entries.iter().filter(|e| pred(&e.kind)).count() as u64
                };
                let files = count(|k| matches!(k, EntryKind::File | EntryKind::Hardlink { .. }));
                let dirs = count(|k| *k == EntryKind::Dir);
                let links = count(|k| matches!(k, EntryKind::Symlink { .. }));
                let size: u64 = entries
                    .iter()
                    .filter(|e| e.kind == EntryKind::File)
                    .filter_map(|e| e.size)
                    .sum();
                let entries_total = entries.len() as u64;
                let not_editable = beezip_core::edit::refusal(&absolute(&given), opened, cx)
                    .unwrap_or_else(|e| Some(e.message));
                let (protection, signatures) =
                    protect::security(&absolute(&given), &mut *opened.reader, cx)?;
                let history = opened
                    .reader
                    .as_any_mut()
                    .downcast_mut::<beezip_core::format::bhive::BhiveReader>()
                    .map(|b| b.history(cx))
                    .transpose()?
                    .map(|h| HistoryInfo {
                        version: h.version,
                        versions: h.versions,
                        earlier_bytes: h.earlier_bytes,
                        cut_short: h.cut_short,
                    });
                // Only the blocks' heads are read; `test` reads the rest (docs/M17.md §4).
                let recovery_data = match history {
                    Some(_) => match parity::find(&absolute(&given)) {
                        Ok(found) => found.as_ref().map(RecoveryDataInfo::from),
                        Err(e) => {
                            cx.log(
                                LogLevel::Warn,
                                format!("its recovery data couldn't be read: {}", e.message),
                            );
                            None
                        }
                    },
                    None => None,
                };
                let out = ArchiveInfoOutput {
                    protection,
                    signatures,
                    history,
                    recovery_data,
                    format: info.format.name().into(),
                    chain: opened.detection.chain(),
                    codecs: info.codecs.iter().map(|c| c.name().to_owned()).collect(),
                    entries: entries_total,
                    files,
                    dirs,
                    links,
                    size,
                    packed_size: opened.size,
                    ratio: ratio(size, opened.size),
                    methods: info.methods.iter().map(|m| m.to_string()).collect(),
                    encryption: match info.encryption {
                        Encryption::None => EncryptionState::None,
                        Encryption::Some => EncryptionState::Some,
                        Encryption::All => EncryptionState::All,
                    },
                    solid: info.solid,
                    sfx: info.sfx,
                    volumes: as_given(&input.archive, &opened.detection.volumes),
                    missing_volumes: (!opened.detection.gaps.missing.is_empty())
                        .then(|| as_given(&input.archive, &opened.detection.gaps.missing)),
                    short_volumes: (!opened.detection.gaps.short.is_empty())
                        .then(|| as_given(&input.archive, &opened.detection.gaps.short)),
                    solid_blocks: info.solid_blocks,
                    encrypted_headers: info.encrypted_headers,
                    locked: info.locked,
                    recovery_record: info.recovery_record,
                    not_editable,
                    comment: info.comment,
                    archive: input.archive,
                    levels: info
                        .external
                        .as_ref()
                        .map(|x| x.levels.clone())
                        .unwrap_or_default(),
                    properties: info
                        .external
                        .as_ref()
                        .map(|x| {
                            x.properties
                                .iter()
                                .map(|p| InfoProperty {
                                    level: p.level.clone(),
                                    name: p.name.clone(),
                                    value: p.value.clone(),
                                })
                                .collect()
                        })
                        .unwrap_or_default(),
                    notes: info.external.map(|x| x.notes).unwrap_or_default(),
                };
                Ok(out)
            },
        )
    }

    fn human(out: &ArchiveInfoOutput) -> Option<String> {
        let mut s = format!(
            "{}: {}{}\n  {} entries: {} files, {} folders, {} links\n  {} in {} ({:.0}%)",
            out.archive.display(),
            out.chain,
            if out.sfx { " (self-extracting)" } else { "" },
            out.entries,
            out.files,
            out.dirs,
            out.links,
            human_size(out.size),
            human_size(out.packed_size),
            out.ratio * 100.0,
        );
        if let Some(p) = &out.protection {
            s.push_str(&protect::protection_text(p));
        }
        if let Some(sigs) = &out.signatures {
            s.push_str(&protect::signatures_text(sigs));
        }
        if !out.methods.is_empty() {
            s.push_str(&format!("\n  methods: {}", out.methods.join(", ")));
        }
        if out.encryption != EncryptionState::None {
            let which = if out.encryption == EncryptionState::All {
                "all"
            } else {
                "some"
            };
            s.push_str(&format!("\n  encrypted: {which} entries"));
        }
        if out.encrypted_headers {
            s.push_str("\n  names encrypted");
        }
        if out.solid {
            match out.solid_blocks {
                Some(1) => s.push_str("\n  solid (1 solid block)"),
                Some(n) => s.push_str(&format!("\n  solid ({n} solid blocks)")),
                None => s.push_str("\n  solid"),
            }
        }
        if out.locked {
            s.push_str("\n  locked");
        }
        if out.recovery_record {
            s.push_str("\n  recovery record");
        }
        if out.volumes.len() > 1 {
            s.push_str(&format!("\n  {} volumes:", out.volumes.len()));
            for v in &out.volumes {
                s.push_str(&format!("\n    {}", v.display()));
            }
        }
        if let Some(missing) = &out.missing_volumes {
            s.push_str(&format!(
                "\n  {} missing, so the files with bytes in them can't be read:",
                missing.len()
            ));
            for v in missing {
                s.push_str(&format!("\n    {}", v.display()));
            }
        }
        if let Some(short) = &out.short_volumes {
            s.push_str(&format!(
                "\n  {} cut short, so the files with bytes past their ends can't be read:",
                short.len()
            ));
            for v in short {
                s.push_str(&format!("\n    {}", v.display()));
            }
        }
        if let Some(c) = &out.comment {
            // Text from the archive, which nothing vouches for: each line under the first, and
            // what would move the cursor or turn text around shown escaped (docs/bhive.md §6.2).
            let lines: Vec<String> = c.lines().map(shown_line).collect();
            s.push_str(&format!("\n  comment: {}", lines.join("\n           ")));
        }
        // A .bhive edited in place (docs/M15.md §3, §5).
        if let Some(h) = out
            .history
            .as_ref()
            .filter(|h| h.versions > 1 || h.earlier_bytes > 0)
        {
            s.push_str(&format!("\n  version {} of {}", h.version, h.versions));
            if h.earlier_bytes > 0 {
                s.push_str(&format!(
                    "; {} only earlier versions use (`compact` drops it)",
                    human_size(h.earlier_bytes)
                ));
            }
        }
        if let Some(cut) = out.history.as_ref().and_then(|h| h.cut_short) {
            s.push_str(&format!(
                "\n  the last edit was cut short: {} after this version aren't part of the \
                 archive (`repair` cuts them off)",
                human_size(cut)
            ));
        }
        // A .bhive's recovery data (docs/M17.md §5).
        if let Some(r) = &out.recovery_data {
            s.push_str(&format!("\n  recovery data: {}", info_text(r)));
            if r.uncovered > 0 {
                s.push_str(&format!(
                    "\n  {} aren't covered by it: an edit by a BeeZip without recovery data \
                     wrote them (`beezip recovery-data {} {}` covers them)",
                    human_size(r.uncovered),
                    typed(&out.archive),
                    r.amount.as_deref().unwrap_or("3%")
                ));
            }
        }
        if out.levels.len() > 1 {
            s.push_str(&format!("\n  levels: {}", out.levels.join(" > ")));
        }
        for p in &out.properties {
            s.push_str(&format!(
                "\n  {} {}: {}",
                p.level,
                p.name.to_lowercase(),
                p.value
            ));
        }
        for n in &out.notes {
            s.push_str(&format!("\n  {n}"));
        }
        Some(s)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cli_matches_json() {
        crate::commands::util::tests::cli_matches_json::<ArchiveInfoInput>(
            &["a.zip"],
            serde_json::json!({ "archive": "a.zip" }),
        );
    }
}
