use std::path::{Path, PathBuf};

use std::io::Read;

use beezip_core::EntryKind;
use beezip_mount::{Folders, LeftOut, OpenFolder, OpenRequest, ProjFs, WayIn};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CmdError, Command, Effect, ErrorCode, JobCtx, Surfaces,
    commands::{
        ArchiveExtract, ArchiveExtractInput, ArchiveExtractOutput,
        util::{Opening, absolute, open_archive},
    },
    wire::Secret,
};

/// Open an archive as a folder, `%LOCALAPPDATA%\BeeZip\Open\<name>`, that any program can use:
/// Windows' Projected File System shows every file, and each is decoded only when something
/// reads it, by a background process that runs until the folder is closed (`folder.close`). The
/// archive doesn't change while it is open: a file of it saved there, and files added to the
/// folder, are the person's, kept apart until `folder.close` keeps them, deletes them or puts
/// them into the archive; deleting its files there is refused. An archive that is open already
/// gives its folder again. Where ProjFS is off this fails with `BackendUnavailable` (`folder.status`,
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
    // Not MCP (docs/M18.md §4): a folder that outlives the tool call isn't a tool's job.
    const SURFACES: Surfaces = Surfaces::NO_MCP;

    type Input = FolderOpenInput;
    type Output = FolderOpenOutput;

    fn access(input: &FolderOpenInput) -> Vec<Access> {
        vec![Access::Read(input.archive.clone())]
    }

    fn run(input: FolderOpenInput, cx: &mut JobCtx) -> Result<FolderOpenOutput, CmdError> {
        let folders = Folders::user()?;
        let archive = absolute(&input.archive);
        let open = input.open.unwrap_or(false);
        let _ = folders.cleanup();
        if let Some(state) = folders.open_for(&archive)? {
            if open {
                beezip_mount::open_in_explorer(&state.folder);
            }
            return Ok(FolderOpenOutput {
                folder: OpenFolder::from_state(&state),
                already_open: true,
            });
        }
        let out = if input.extract.unwrap_or(false) {
            copy(&folders, &archive, input.password.as_ref(), cx)?
        } else {
            let status = beezip_mount::status()?;
            if status.projfs != ProjFs::On {
                return Err(CmdError::new(
                    ErrorCode::BackendUnavailable,
                    "Windows' Projected File System is off: `folder.enable` turns it on, or \
                     `extract` makes a copy",
                )
                .with_details(serde_json::json!({
                    "projfs": status.projfs,
                    "detail": status.detail,
                })));
            }
            // The archive is opened here first, asking for its way in as any job does; what
            // opened it goes to the background process through its stdin (§3.7).
            let way_in = unlock(&archive, input.password.as_ref(), cx)?;
            let request = OpenRequest {
                archive,
                way_in,
                program: background_program()?,
            };
            let opened = folders.open_with(&request, &|| cx.is_cancelled())?;
            FolderOpenOutput {
                folder: opened.folder,
                already_open: opened.already_open,
            }
        };
        if open {
            beezip_mount::open_in_explorer(&out.folder.path);
        }
        Ok(out)
    }

    fn human(out: &FolderOpenOutput) -> Option<String> {
        let mut text = out.folder.path.display().to_string();
        if out.already_open {
            text.push_str("\n(it was open already)");
        }
        Some(text)
    }
}

/// Opens the archive as any job does, asking for its way in, and gives what opened it. An
/// archive whose files are encrypted though its listing isn't (a zip's) has the first of them
/// read now, so its password is asked for when the folder opens, not when a program reads.
fn unlock(archive: &Path, password: Option<&Secret>, cx: &mut JobCtx) -> Result<WayIn, CmdError> {
    cx.capture_way_in();
    let mut opened = open_archive(archive, password, Opening::default(), cx)?;
    let encrypted = opened
        .reader
        .entries(cx)?
        .iter()
        .find(|e| e.encrypted && e.kind == EntryKind::File && e.size != Some(0))
        .map(|e| e.id);
    if let Some(id) = encrypted {
        let mut data = opened.reader.open_entry(id, cx)?;
        let mut byte = [0u8; 1];
        data.read(&mut byte)
            .map_err(|e| CmdError::from(beezip_core::Error::from_io(&e)))?;
    }
    Ok(cx.way_in())
}

/// The copy (§3.3): the archive extracted into a new folder with this job's progress. Later
/// entries of one name replace earlier ones, as the projected folder shows them.
fn copy(
    folders: &Folders,
    archive: &Path,
    password: Option<&Secret>,
    cx: &mut JobCtx,
) -> Result<FolderOpenOutput, CmdError> {
    let copying = folders.begin_copy(archive)?;
    let mut args = serde_json::json!({
        "archive": archive,
        "dest": copying.path(),
        "overwrite": "always",
    });
    if let Some(p) = password {
        args["password"] = serde_json::Value::String(p.expose().to_owned());
    }
    let input: ArchiveExtractInput = serde_json::from_value(args)
        .map_err(|e| CmdError::internal(format!("the copy's extraction: {e}")))?;
    let report = match ArchiveExtract::run(input, cx) {
        Ok(out) => out,
        // Unsafe entries are left out; the rest is there.
        Err(e) if e.code == ErrorCode::Unsafe => e
            .details
            .clone()
            .and_then(|d| serde_json::from_value::<ArchiveExtractOutput>(d).ok())
            .ok_or(e)?,
        Err(e) => return Err(e),
    };
    let skipped = |reasons: &[&str]| {
        report
            .skipped
            .iter()
            .filter(|s| reasons.contains(&s.reason.as_str()))
            .count() as u64
    };
    let left_out = LeftOut {
        names: skipped(&["invalid-path", "blocked", "exists"]),
        links: skipped(&[
            "links-disabled",
            "link-outside",
            "link-target-missing",
            "link-failed",
        ]),
        unsafe_paths: report.unsafe_total,
    };
    Ok(FolderOpenOutput {
        folder: copying.finish(left_out)?,
        already_open: false,
    })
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
