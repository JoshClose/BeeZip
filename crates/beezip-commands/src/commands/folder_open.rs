use std::path::{Path, PathBuf};

use beezip_mount::{Folders, OpenFolder, OpenRequest, WayIn};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CmdError, Command, Effect, ErrorCode, JobCtx, Surfaces, commands::util::absolute,
    wire::Secret,
};

/// Open an archive as a folder, `%LOCALAPPDATA%\BeeZip\Open\<name>`, that any program can use:
/// Windows' Projected File System shows every file, and each is decoded only when something
/// reads it, by a background process that runs until the folder is closed (`folder.close`). The
/// archive's files can't be changed, deleted or renamed there; files added to the folder are
/// kept apart and never go into the archive. An archive that is open already gives its folder
/// again. Where ProjFS is off this fails with `BackendUnavailable` (`folder.status`,
/// `folder.enable`), unless `extract` asks for a copy. Windows only.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct FolderOpenInput {
    /// The archive; any part of a volume set.
    pub archive: PathBuf,
    /// The password or recovery key, for an encrypted archive none of your keys opens. Without
    /// it the job asks, as opening the archive anywhere does. What opens it goes to the
    /// background process through a pipe, never on its command line, and is kept in memory
    /// only.
    #[arg(short, long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub password: Option<Secret>,
    /// Extract the archive into the folder instead, a copy, as where ProjFS is off: it takes
    /// the disk space, and the job shows its progress.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub extract: Option<bool>,
    /// Open the folder in Explorer once it is there.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub open: Option<bool>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct FolderOpenOutput {
    pub folder: OpenFolder,
    /// The archive was open as a folder already: this is that folder.
    pub already_open: bool,
}

pub struct FolderOpen;

impl Command for FolderOpen {
    const NAME: &'static str = "folder.open";
    const EFFECT: Effect = Effect::Writes;
    // M18 (docs/M18.md §4): on no surface until PR 1 builds it; then every surface but MCP.
    const SURFACES: Surfaces = Surfaces::NONE;

    type Input = FolderOpenInput;
    type Output = FolderOpenOutput;

    fn access(input: &FolderOpenInput) -> Vec<Access> {
        vec![Access::Read(input.archive.clone())]
    }

    fn run(input: FolderOpenInput, cx: &mut JobCtx) -> Result<FolderOpenOutput, CmdError> {
        let _ = cx;
        let folders = Folders::user()?;
        let archive = absolute(&input.archive);
        if input.extract.unwrap_or(false) {
            // The copy (docs/M18.md §3.3): extracted with this job's progress, then finished.
            let _copy = folders.begin_copy(&archive)?;
            return Err(not_built("Extracting an archive into its folder"));
        }
        // The archive is opened here first, asking for its way in as any job does; what
        // opened it goes to the background process (§3.7). Not built yet: none is handed over.
        let opened = folders.open(&OpenRequest {
            archive,
            way_in: WayIn::default(),
            program: background_program()?,
        })?;
        Ok(FolderOpenOutput {
            folder: opened.folder,
            already_open: opened.already_open,
        })
    }

    fn human(out: &FolderOpenOutput) -> Option<String> {
        let mut text = out.folder.path.display().to_string();
        if out.already_open {
            text.push_str("\n(it was open already)");
        }
        Some(text)
    }
}

/// What a part of `folder.*` that isn't built yet fails with.
pub(crate) fn not_built(what: &str) -> CmdError {
    CmdError::new(
        ErrorCode::UnsupportedOperation,
        format!("{what} is not built yet (docs/M18.md)"),
    )
}

/// The `beezip` executable a folder's background process runs (`beezip.exe mount
/// --background`): `bin\beezip.exe` beside the app (installed, portable and Store copies),
/// else `beezip.exe` beside this program (the CLI itself, and a development build's
/// `target\debug`).
pub(crate) fn background_program() -> Result<PathBuf, CmdError> {
    let exe = std::env::current_exe()
        .map_err(|e| CmdError::new(ErrorCode::Io, format!("can't find this program: {e}")))?;
    let dir = exe.parent().unwrap_or(Path::new("."));
    let name = format!("beezip{}", std::env::consts::EXE_SUFFIX);
    [dir.join("bin").join(&name), dir.join(&name)]
        .into_iter()
        .find(|p| p.is_file())
        .ok_or_else(|| {
            CmdError::not_found(format!(
                "{name} isn't beside {}: it shows archives as folders",
                exe.display()
            ))
        })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cli_matches_json() {
        crate::commands::util::tests::cli_matches_json::<FolderOpenInput>(
            &["a.zip", "--extract", "--open=false", "-p", "pw"],
            serde_json::json!({
                "archive": "a.zip", "extract": true, "open": false, "password": "pw"
            }),
        );
    }
}
