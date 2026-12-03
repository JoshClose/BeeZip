use std::path::PathBuf;

use beezip_mount::{Folders, ProjFs};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{CmdError, Command, Effect, JobCtx, Surfaces};

/// Say whether Windows can show archives as folders here: its Projected File System (ProjFS),
/// an optional feature, is on, off (`folder.enable` turns it on), waiting for a restart, or
/// missing. Where it isn't on, `folder.open` extracts a copy into the folder instead. Changes
/// nothing.
#[derive(Debug, Default, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
pub struct FolderStatusInput {}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct FolderStatusOutput {
    pub projfs: ProjFs,
    /// Why it isn't on, for a log: the DLL didn't load, its service isn't running.
    pub detail: Option<String>,
    /// Where folders open: `%LOCALAPPDATA%\BeeZip\Open`.
    pub root: PathBuf,
}

pub struct FolderStatus;

impl Command for FolderStatus {
    const NAME: &'static str = "folder.status";
    const EFFECT: Effect = Effect::ReadOnly;
    // M18 (docs/M18.md §4): on no surface until PR 1 builds it; then every surface but MCP.
    const SURFACES: Surfaces = Surfaces::NONE;

    type Input = FolderStatusInput;
    type Output = FolderStatusOutput;

    fn run(_input: FolderStatusInput, _cx: &mut JobCtx) -> Result<FolderStatusOutput, CmdError> {
        let root = Folders::user()?.root().to_path_buf();
        let status = beezip_mount::status()?;
        Ok(FolderStatusOutput {
            projfs: status.projfs,
            detail: status.detail,
            root,
        })
    }

    fn human(out: &FolderStatusOutput) -> Option<String> {
        let line = match out.projfs {
            ProjFs::On => "ProjFS is on: archives open as folders",
            ProjFs::Off => {
                "ProjFS is off: folders are extracted copies; `beezip run folder.enable` turns it on"
            }
            ProjFs::RestartNeeded => {
                "ProjFS is turned on and works once Windows restarts; until then folders are copies"
            }
            ProjFs::Unsupported => "this Windows has no ProjFS: folders are extracted copies",
        };
        Some(match &out.detail {
            Some(detail) if out.projfs != ProjFs::On => format!("{line} ({detail})"),
            _ => line.to_owned(),
        })
    }
}
