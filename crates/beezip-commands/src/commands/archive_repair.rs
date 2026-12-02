use std::path::PathBuf;

use beezip_core::format::bhive;
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, JobCtx, Surfaces,
    commands::util::{absolute, open_options},
    wire::{Secret, human_size},
};

/// Repair a .bhive. Damage its recovery data covers is mended byte for byte, into a new file
/// beside it (`name (repaired).bhive`) unless `in_place` or `to` say otherwise. An archive whose
/// last edit in place was cut short (the program was killed, or the machine lost power while it
/// appended) is cut back to its last complete version: what the cut-short edit wrote is lost, and
/// the archive as it was before it is kept. An archive with neither is left as it is.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveRepairInput {
    /// The archive.
    pub archive: PathBuf,
    /// The password or recovery key that opens it, if none of your keys does: an encrypted
    /// archive's versions are checked before anything is cut.
    #[arg(short, long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub password: Option<Secret>,
    /// Write the mended archive here instead of beside the damaged one. It must not exist.
    #[arg(long, value_name = "FILE")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub to: Option<PathBuf>,
    /// Mend the archive where it is, instead of writing a new file. On a failing disk, a new
    /// file elsewhere is safer.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub in_place: Option<bool>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveRepairOutput {
    pub archive: PathBuf,
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The version the archive ends with now.
    pub version: u32,
    /// What the recovery data mended, when there was damage it covers.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub mended: Option<crate::commands::MendOutput>,
}

pub struct ArchiveRepair;

impl Command for ArchiveRepair {
    const NAME: &'static str = "archive.repair";
    const EFFECT: Effect = Effect::Destructive;
    const SURFACES: Surfaces = Surfaces::ALL;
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
        if input.to.is_some() && input.in_place == Some(true) {
            return Err(CmdError::invalid_args(
                "`to` writes the mended archive elsewhere and `in_place` over it: give one",
            ));
        }
        let path = absolute(&input.archive);
        let canonical = std::fs::canonicalize(&path).map_err(|e| {
            CmdError::from(beezip_core::Error::io(
                format!("opening {}", input.archive.display()),
                &e,
            ))
        })?;
        let _guard = cx.edit_lock(&canonical)?;
        cx.set_password(input.password.as_ref());
        cx.set_archive(&path);
        let open = open_options(None, cx);
        let result = bhive::repair(&path, &open, cx);
        if let Some(cache) = cx.cache() {
            cache.evict(&canonical);
        }
        let r = result?;
        Ok(ArchiveRepairOutput {
            archive: input.archive,
            bytes_before: r.bytes_before,
            bytes_after: r.bytes_after,
            version: r.version,
            mended: None,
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
