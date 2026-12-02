use std::path::PathBuf;

use beezip_core::format::bhive::parity::{self, Amount, RecoveryInfo, Setting};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, JobCtx, Surfaces, commands::util::absolute,
    wire::human_size,
};

/// Add recovery data to a `.bhive`, or more of it: blocks that let `repair` rebuild damaged
/// parts of the archive byte for byte (docs/bhive.md §14). It is appended with a copy of the
/// archive's index, so it needs no password, keeps the signatures and adds no version; blocks
/// added before stay until the archive is compacted. To remove it, compact with
/// `recovery_data: off`.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveRecoveryDataInput {
    /// The archive.
    pub archive: PathBuf,
    /// How much: a percentage of the archive (`3%`, up to 50%) or a size (`50MiB`).
    #[arg(value_name = "AMOUNT")]
    pub amount: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveRecoveryDataOutput {
    pub archive: PathBuf,
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The archive's recovery data now.
    pub recovery_data: RecoveryDataInfo,
}

/// A `.bhive`'s recovery data (docs/bhive.md §14).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct RecoveryDataInfo {
    /// What it was written with, as `3%`; `None` when it was a size.
    pub amount: Option<String>,
    /// The recovery data's bytes, every part's.
    pub bytes: u64,
    /// Separate damaged places it mends: in the part that mends fewest.
    pub places: u32,
    /// The longest run of damage it mends, in bytes: in that part.
    pub run: u64,
    /// Parts it is in: one for an archive written at once, and one for each edit in place.
    pub parts: u32,
    /// Bytes no recovery data covers: what a BeeZip without it appended.
    pub uncovered: u64,
}

impl From<&RecoveryInfo> for RecoveryDataInfo {
    fn from(info: &RecoveryInfo) -> Self {
        let weakest = info.parts.iter().min_by_key(|p| p.places());
        RecoveryDataInfo {
            amount: info.amount().map(|a| a.to_string()),
            bytes: info.bytes(),
            places: weakest.map_or(0, |p| p.places()),
            run: weakest.map_or(0, |p| p.run()),
            parts: info.parts.len() as u32,
            uncovered: info.uncovered.iter().map(|r| r.end - r.start).sum(),
        }
    }
}

/// What `test` found against a `.bhive`'s recovery data.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct RecoveryDataCheck {
    pub info: RecoveryDataInfo,
    /// Damage in what it covers.
    pub damaged: bool,
    /// Every damaged part can be mended: `repair` mends it.
    pub mendable: bool,
    /// Damaged blocks, of the archive's bytes and of the recovery data's.
    pub blocks: u32,
    /// The damaged blocks' bytes, of the archive's.
    pub bytes: u64,
    /// Parts with more damage than their recovery data mends.
    pub unmendable_parts: u32,
}

/// What `repair` mended from the recovery data.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct MendOutput {
    /// The mended archive: beside the damaged one, unless `in_place` or `to`.
    pub out: PathBuf,
    /// Data blocks rebuilt.
    pub blocks: u32,
    /// Their bytes.
    pub bytes: u64,
    /// Parts with more damage than their recovery data mends, left as they were.
    pub unmendable_parts: u32,
}

/// `recovery_data` as an input gives it: `None` when not given.
pub(crate) fn setting(input: Option<&str>) -> Result<Option<Setting>, CmdError> {
    input
        .map(|s| s.parse::<Setting>().map_err(CmdError::from))
        .transpose()
}

/// `recovery_data` for a new archive: an amount, or none.
pub(crate) fn amount(input: Option<&str>) -> Result<Option<Amount>, CmdError> {
    Ok(setting(input)?.and_then(Setting::amount))
}

pub struct ArchiveRecoveryData;

impl Command for ArchiveRecoveryData {
    const NAME: &'static str = "archive.recovery_data";
    const EFFECT: Effect = Effect::Destructive;
    // Shown once it is built (docs/M17.md §7).
    const SURFACES: Surfaces = Surfaces::NONE;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "recovery-data",
        aliases: &[],
        group: None,
    });

    type Input = ArchiveRecoveryDataInput;
    type Output = ArchiveRecoveryDataOutput;

    fn access(input: &ArchiveRecoveryDataInput) -> Vec<Access> {
        vec![Access::Write(input.archive.clone())]
    }

    fn run(
        input: ArchiveRecoveryDataInput,
        cx: &mut JobCtx,
    ) -> Result<ArchiveRecoveryDataOutput, CmdError> {
        let amount: Amount = input.amount.parse().map_err(CmdError::from)?;
        let path = absolute(&input.archive);
        let report = parity::add(&path, amount, cx)?;
        let info = parity::find(&path)?
            .ok_or_else(|| CmdError::internal("recovery data was added, and then not found"))?;
        Ok(ArchiveRecoveryDataOutput {
            archive: input.archive,
            bytes_before: report.bytes_before,
            bytes_after: report.bytes_after,
            recovery_data: RecoveryDataInfo::from(&info),
        })
    }

    fn human(out: &ArchiveRecoveryDataOutput) -> Option<String> {
        let r = &out.recovery_data;
        Some(format!(
            "Added recovery data to {}: {} → {}; it mends up to {} damaged places, or {} in a row",
            out.archive.display(),
            human_size(out.bytes_before),
            human_size(out.bytes_after),
            r.places,
            human_size(r.run)
        ))
    }
}
