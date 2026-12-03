use std::path::PathBuf;

use beezip_core::format::bhive::{self, CompactOptions};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, JobCtx, Surfaces,
    commands::util::{absolute, open_options},
    wire::{Secret, human_size},
};

/// Write a .bhive again without what only its earlier versions use: edits append to a .bhive
/// and keep each version before them readable, so it grows until it's compacted. Keeps the
/// latest `keep_versions` earlier versions (none by default), each reading as it did. A new file
/// is written beside it and swapped in, as an edit of another format is; the cells it keeps are
/// copied as they are. An archive with nothing to drop is left as it is.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveCompactInput {
    /// The archive.
    pub archive: PathBuf,
    /// Earlier versions to keep, the latest of them [default: 0, only the current one]. A signed
    /// version whose cells move loses its signatures, and compacting says which.
    #[arg(long, value_name = "N")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub keep_versions: Option<u32>,
    /// The password or recovery key that opens it, if none of your keys does.
    #[arg(short, long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub password: Option<Secret>,
    /// Compression threads, for cells that are encoded again; 0 is one per core [default: from
    /// config].
    #[arg(long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub threads: Option<u32>,
    /// The recovery data the compacted archive gets: a percentage (`3%`), a size (`50MiB`), or
    /// `off` [default: the archive's own].
    #[arg(long, value_name = "AMOUNT")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub recovery_data: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveCompactOutput {
    pub archive: PathBuf,
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The versions it has afterwards, the current one included.
    pub versions: u32,
}

pub struct ArchiveCompact;

impl Command for ArchiveCompact {
    const NAME: &'static str = "archive.compact";
    const EFFECT: Effect = Effect::Destructive;
    const SURFACES: Surfaces = Surfaces::ALL;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "compact",
        aliases: &[],
        group: None,
    });

    type Input = ArchiveCompactInput;
    type Output = ArchiveCompactOutput;

    fn access(input: &ArchiveCompactInput) -> Vec<Access> {
        vec![Access::Write(input.archive.clone())]
    }

    fn run(input: ArchiveCompactInput, cx: &mut JobCtx) -> Result<ArchiveCompactOutput, CmdError> {
        let path = absolute(&input.archive);
        let canonical = std::fs::canonicalize(&path).map_err(|e| {
            CmdError::from(beezip_core::Error::io(
                format!("opening {}", input.archive.display()),
                &e,
            ))
        })?;
        let _guard = cx.edit_lock(&canonical)?;
        let threads = match input.threads {
            Some(t) => t,
            None => cx.config()?.create.threads,
        };
        cx.set_password(input.password.as_ref());
        cx.set_archive(&path);
        let opts = CompactOptions {
            open: open_options(None, cx),
            keep_versions: input.keep_versions.unwrap_or(0),
            threads,
            recovery_data: super::archive_recovery_data::setting(input.recovery_data.as_deref())?,
        };
        let result = bhive::compact(&path, &opts, cx);
        if let Some(cache) = cx.cache() {
            cache.evict(&canonical);
        }
        let r = result?;
        Ok(ArchiveCompactOutput {
            archive: input.archive,
            bytes_before: r.bytes_before,
            bytes_after: r.bytes_after,
            versions: r.versions,
        })
    }

    fn human(out: &ArchiveCompactOutput) -> Option<String> {
        if out.bytes_before == out.bytes_after {
            return Some(format!(
                "{} has no earlier versions or unused bytes: nothing to compact",
                out.archive.display()
            ));
        }
        Some(format!(
            "Compacted {}: {} → {}, {} {}",
            out.archive.display(),
            human_size(out.bytes_before),
            human_size(out.bytes_after),
            out.versions,
            if out.versions == 1 {
                "version"
            } else {
                "versions"
            }
        ))
    }
}
