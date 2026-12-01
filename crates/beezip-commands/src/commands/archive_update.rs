use std::path::PathBuf;

use beezip_core::{CreateOptions, EditOp, UpdateOptions};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, JobCtx, Surfaces,
    commands::{
        edit::{EditOutput, SpecArgs, human, run_edit},
        util::absolute,
    },
    wire::{EncryptionName, LevelArg, MethodName, NameEncoding, Secret},
};

/// How a changed file is told from an unchanged one.
#[derive(
    Debug,
    Clone,
    Copy,
    PartialEq,
    Eq,
    Default,
    Serialize,
    Deserialize,
    JsonSchema,
    TS,
    clap::ValueEnum,
)]
#[serde(rename_all = "kebab-case")]
#[value(rename_all = "kebab-case")]
pub enum CompareName {
    /// A different size, or a modification time that differs beyond what the format keeps.
    #[default]
    Time,
    /// Different bytes: against a .bhive's file hashes, zip's and 7z's CRC-32, or by decoding.
    Content,
}

impl From<CompareName> for beezip_core::Compare {
    fn from(c: CompareName) -> Self {
        match c {
            CompareName::Time => Self::Time,
            CompareName::Content => Self::Content,
        }
    }
}

/// Bring an archive up to date with files and folders on disk (zip, bhive, 7z, tar, cpio and
/// ar, and tar and cpio under any codec): new files are added, changed ones replaced, and with
/// `delete` entries whose files are gone are taken out. Each input is stored under its own name,
/// as `archive.add` stores it; only entries under those paths change. A .bhive is written in
/// place, appending the new files and an index; other formats are written anew and swapped in.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveUpdateInput {
    /// The archive to update.
    pub archive: PathBuf,
    /// Files and folders to bring it up to date with.
    #[arg(required = true)]
    pub inputs: Vec<PathBuf>,
    /// The folder inside the archive the inputs are stored in [default: the top].
    #[arg(long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub dir: Option<String>,
    /// How to tell a changed file: `time` (size and modification time, the default) or
    /// `content` (the bytes; slower).
    #[arg(long, value_enum)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub compare: Option<CompareName>,
    /// Also take out entries under the inputs' paths whose files are gone.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub delete: Option<bool>,
    /// The compression method for new and changed files, as `archive.add` takes it.
    #[arg(short, long, value_enum)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub method: Option<MethodName>,
    /// The compression level for new and changed files. A .bhive's is 0 to 4, or its name:
    /// `none`, `fast`, `balanced`, `high` or `max`.
    #[arg(short, long, allow_negative_numbers = true)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub level: Option<LevelArg>,
    /// Compression threads for codecs that have them; 0 is one per core [default: from config].
    #[arg(long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub threads: Option<u32>,
    /// Encrypt new and changed files with this password (zip, 7z). On an encrypted .bhive it is
    /// the way in (a password or recovery key), and the files are sealed with the rest.
    #[arg(short, long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub password: Option<Secret>,
    /// How to encrypt a zip's new files [default: aes256]. Zip only.
    #[arg(long, value_enum)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub encryption: Option<EncryptionName>,
    /// Add files in the clear to an archive whose entries are encrypted.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub unencrypted: Option<bool>,
    /// Compress new files together in solid blocks [default: true]. 7z only.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub solid: Option<bool>,
    /// Leave out files and folders matching these patterns; matching entries stay as they are.
    #[arg(long, value_name = "PATTERN")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub exclude: Option<Vec<String>>,
    /// Store what symlinks point to instead of the links.
    #[arg(short = 'L', long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub follow_links: Option<bool>,
    /// How names stored as bytes are read, so they match the files' [default: from config,
    /// `auto`].
    #[arg(long, value_enum, value_name = "ENCODING")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub name_encoding: Option<NameEncoding>,
    /// Sign the archive again after updating: an edit drops its signatures otherwise. As
    /// `archive.add` takes it. `.bhive` only.
    #[arg(long, value_name = "SIGNER")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub sign: Option<Vec<String>>,
    /// Set the archive's comment; empty clears it. `.bhive` only.
    #[arg(long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub comment: Option<String>,
    /// Show what would change without writing anything.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub dry_run: Option<bool>,
}

pub struct ArchiveUpdate;

impl Command for ArchiveUpdate {
    const NAME: &'static str = "archive.update";
    const EFFECT: Effect = Effect::Destructive;
    // M15 (docs/M15.md §8): on no surface until `m15-update` builds it.
    const SURFACES: Surfaces = Surfaces::NONE;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "update",
        aliases: &["u"],
        group: None,
    });

    type Input = ArchiveUpdateInput;
    type Output = EditOutput;

    fn access(input: &ArchiveUpdateInput) -> Vec<Access> {
        let mut a: Vec<Access> = input.inputs.iter().cloned().map(Access::Read).collect();
        a.push(Access::Write(input.archive.clone()));
        a
    }

    fn run(input: ArchiveUpdateInput, cx: &mut JobCtx) -> Result<EditOutput, CmdError> {
        if input.unencrypted == Some(true) && input.password.is_some() {
            return Err(CmdError::invalid_args(
                "`unencrypted` adds the files in the clear; leave out `password`",
            ));
        }
        let op = EditOp::Update(UpdateOptions {
            inputs: input.inputs.iter().map(|p| absolute(p)).collect(),
            dir: input.dir.clone().unwrap_or_default(),
            compare: input.compare.unwrap_or_default().into(),
            delete: input.delete.unwrap_or(false),
            create: CreateOptions {
                follow_links: input.follow_links.unwrap_or(false),
                exclude: input.exclude.clone().unwrap_or_default(),
                ..CreateOptions::default()
            },
            unencrypted: input.unencrypted.unwrap_or(false),
        });
        let args = SpecArgs {
            method: input.method,
            level: input.level.and_then(LevelArg::number),
            level_name: input.level.and_then(LevelArg::name),
            threads: input.threads,
            password: input.password.as_ref().map(|p| p.expose().to_owned()),
            encryption: input.encryption,
            solid: input.solid,
            signing: crate::protect::signing(input.sign.as_deref().unwrap_or_default(), cx)?,
            comment: input.comment.clone(),
            edit: true,
            ..SpecArgs::default()
        };
        run_edit(
            &input.archive,
            &op,
            &args,
            input.password.as_ref(),
            input.name_encoding,
            input.dry_run.unwrap_or(false),
            cx,
        )
    }

    fn human(out: &EditOutput) -> Option<String> {
        Some(human(out))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cli_matches_json() {
        crate::commands::util::tests::cli_matches_json::<ArchiveUpdateInput>(
            &["a.bhive", "src"],
            serde_json::json!({ "archive": "a.bhive", "inputs": ["src"] }),
        );
        crate::commands::util::tests::cli_matches_json::<ArchiveUpdateInput>(
            &[
                "a.bhive",
                "src",
                "docs",
                "--dir",
                "backup",
                "--compare",
                "content",
                "--delete",
                "--comment",
                "nightly",
                "--dry-run",
            ],
            serde_json::json!({
                "archive": "a.bhive", "inputs": ["src", "docs"], "dir": "backup",
                "compare": "content", "delete": true, "comment": "nightly", "dry_run": true
            }),
        );
    }
}
