use beezip_mount::EnableOutcome;
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{CmdError, Command, Effect, JobCtx, Surfaces};

/// Turn on Windows' Projected File System, so archives open as folders without being
/// extracted: runs `dism` elevated, and Windows asks for permission once. It takes a few
/// seconds. Where Windows wants a restart first, or permission is refused, folders are
/// extracted copies until it is on. Windows only.
#[derive(Debug, Default, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
pub struct FolderEnableInput {}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct FolderEnableOutput {
    pub outcome: EnableOutcome,
}

pub struct FolderEnable;

impl Command for FolderEnable {
    const NAME: &'static str = "folder.enable";
    const EFFECT: Effect = Effect::System;
    // M18 (docs/M18.md §4): on no surface until PR 1 builds it; then every surface but MCP.
    const SURFACES: Surfaces = Surfaces::NONE;

    type Input = FolderEnableInput;
    type Output = FolderEnableOutput;

    fn run(_input: FolderEnableInput, _cx: &mut JobCtx) -> Result<FolderEnableOutput, CmdError> {
        Ok(FolderEnableOutput {
            outcome: beezip_mount::enable()?,
        })
    }

    fn human(out: &FolderEnableOutput) -> Option<String> {
        Some(
            match out.outcome {
                EnableOutcome::On => "ProjFS is on: archives open as folders",
                EnableOutcome::RestartNeeded => {
                    "ProjFS is turned on and works once Windows restarts"
                }
                EnableOutcome::Declined => "ProjFS stays off: permission was refused",
            }
            .to_owned(),
        )
    }
}
