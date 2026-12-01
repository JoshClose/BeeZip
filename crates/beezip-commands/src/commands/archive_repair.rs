use std::path::PathBuf;

use beezip_core::format::bhive;
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, JobCtx, Surfaces, commands::util::absolute,
    wire::human_size,
};

/// Cut a .bhive back to its last complete version, after an edit in place was cut short (the
/// program was killed, or the machine lost power while it appended). What the cut-short edit
/// wrote is lost; the archive as it was before it is kept. An archive that ends in a complete
/// version is left as it is.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveRepairInput {
    /// The archive.
    pub archive: PathBuf,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveRepairOutput {
    pub archive: PathBuf,
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The version the archive ends with now.
    pub version: u32,
}

pub struct ArchiveRepair;

impl Command for ArchiveRepair {
    const NAME: &'static str = "archive.repair";
    const EFFECT: Effect = Effect::Destructive;
    // M15 (docs/M15.md §8): on no surface until `m15-append` builds it.
    const SURFACES: Surfaces = Surfaces::NONE;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "repair",
        aliases: &[],
        group: None,
    });

    type Input = ArchiveRepairInput;
    type Output = ArchiveRepairOutput;

    fn access(input: &ArchiveRepairInput) -> Vec<Access> {
        vec![Access::Write(input.archive.clone())]
    }

    fn run(input: ArchiveRepairInput, cx: &mut JobCtx) -> Result<ArchiveRepairOutput, CmdError> {
        let path = absolute(&input.archive);
        let canonical = std::fs::canonicalize(&path).map_err(|e| {
            CmdError::from(beezip_core::Error::io(
                format!("opening {}", input.archive.display()),
                &e,
            ))
        })?;
        let _guard = cx.edit_lock(&canonical)?;
        let result = bhive::repair(&path, cx);
        if let Some(cache) = cx.cache() {
            cache.evict(&canonical);
        }
        let r = result?;
        Ok(ArchiveRepairOutput {
            archive: input.archive,
            bytes_before: r.bytes_before,
            bytes_after: r.bytes_after,
            version: r.version,
        })
    }

    fn human(out: &ArchiveRepairOutput) -> Option<String> {
        Some(if out.bytes_before == out.bytes_after {
            format!(
                "{} ends in a complete version ({}): nothing to repair",
                out.archive.display(),
                out.version
            )
        } else {
            format!(
                "Cut {} back to version {}: {} → {}",
                out.archive.display(),
                out.version,
                human_size(out.bytes_before),
                human_size(out.bytes_after)
            )
        })
    }
}
