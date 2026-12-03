use std::path::PathBuf;

use beezip_mount::{FolderMode, Folders, OpenFolder};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{CmdError, Command, Effect, JobCtx, Surfaces};

/// List the folders archives are open as (`folder.open`), each with its archive, where it is
/// and how it shows the archive: through ProjFS, or as an extracted copy. With `added`, also
/// the files the person added to each, which walks the folders.
#[derive(Debug, Default, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct FolderListInput {
    /// Find the files and folders the person added to each folder.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub added: Option<bool>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct FolderListOutput {
    /// Where folders open: `%LOCALAPPDATA%\BeeZip\Open`.
    pub root: PathBuf,
    /// By name.
    pub folders: Vec<OpenFolder>,
}

pub struct FolderList;

impl Command for FolderList {
    const NAME: &'static str = "folder.list";
    const EFFECT: Effect = Effect::ReadOnly;
    // M18 (docs/M18.md §4): on no surface until PR 1 builds it; then every surface but MCP.
    const SURFACES: Surfaces = Surfaces::NONE;

    type Input = FolderListInput;
    type Output = FolderListOutput;

    fn run(input: FolderListInput, _cx: &mut JobCtx) -> Result<FolderListOutput, CmdError> {
        let folders = Folders::user()?;
        Ok(FolderListOutput {
            folders: folders.list(input.added.unwrap_or(false))?,
            root: folders.root().to_path_buf(),
        })
    }

    fn human(out: &FolderListOutput) -> Option<String> {
        if out.folders.is_empty() {
            return Some("no archive is open as a folder".into());
        }
        let lines: Vec<String> = out
            .folders
            .iter()
            .map(|f| {
                let copy = if f.mode == FolderMode::Extracted {
                    " (a copy)"
                } else {
                    ""
                };
                let added = f
                    .added
                    .as_ref()
                    .filter(|a| !a.is_empty())
                    .map(|a| format!(", {} added", a.files))
                    .unwrap_or_default();
                format!(
                    "{}  {}  from {}{copy}{added}",
                    f.name,
                    f.path.display(),
                    f.archive.display()
                )
            })
            .collect();
        Some(lines.join("\n"))
    }
}
