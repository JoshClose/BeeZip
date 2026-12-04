use std::path::PathBuf;

use beezip_mount::{AddedFiles, Closed, Folders};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{Access, CmdError, Command, Effect, ErrorCode, JobCtx, Surfaces};

/// Close a folder an archive is open as (`folder.open`): its background process stops and the
/// folder goes. Files the person added to it, and the archive's files they replaced or wrote
/// over, go as `added` says; without it, a folder with such files isn't closed: this fails
/// with `Conflict`, and `details.added` lists them, so the person can be asked.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct FolderCloseInput {
    /// The folder: its name (`photos-2026`), its path, or the path of the archive it shows.
    pub folder: String,
    /// What to do with files the person added or changed: `keep` moves them to `<name> (added
    /// files)` beside the folder, `delete` deletes them, `move` moves them into `move_to`.
    #[arg(long, value_enum)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub added: Option<AddedChoice>,
    /// Where `move` puts the added files, keeping where they were in the folder.
    #[arg(long, value_name = "DIR")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub move_to: Option<PathBuf>,
}

/// What to do with the files the person added to a folder (docs/M18.md §3.6).
#[derive(
    Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS, clap::ValueEnum,
)]
#[serde(rename_all = "kebab-case")]
#[value(rename_all = "kebab-case")]
pub enum AddedChoice {
    /// Move them to `<name> (added files)` beside the folder.
    Keep,
    Delete,
    /// Move them into `move_to`.
    Move,
}

impl FolderCloseInput {
    fn added(&self) -> Result<Option<AddedFiles>, CmdError> {
        match (self.added, &self.move_to) {
            (None, None) => Ok(None),
            (Some(AddedChoice::Keep), None) => Ok(Some(AddedFiles::Keep)),
            (Some(AddedChoice::Delete), None) => Ok(Some(AddedFiles::Delete)),
            (Some(AddedChoice::Move), Some(to)) => Ok(Some(AddedFiles::MoveTo(to.clone()))),
            (Some(AddedChoice::Move), None) => Err(CmdError::invalid_args(
                "`added: move` needs `move_to`, the folder to move them into",
            )),
            (_, Some(_)) => Err(CmdError::invalid_args("`move_to` goes with `added: move`")),
        }
    }
}

pub struct FolderClose;

impl Command for FolderClose {
    const NAME: &'static str = "folder.close";
    const EFFECT: Effect = Effect::Destructive;
    // Not MCP (docs/M18.md §4): a folder that outlives the tool call isn't a tool's job.
    const SURFACES: Surfaces = Surfaces::NO_MCP;

    type Input = FolderCloseInput;
    type Output = Closed;

    fn access(input: &FolderCloseInput) -> Vec<Access> {
        input.move_to.iter().cloned().map(Access::Write).collect()
    }

    fn run(input: FolderCloseInput, _cx: &mut JobCtx) -> Result<Closed, CmdError> {
        let added = input.added()?;
        let folders = Folders::user()?;
        if added.is_none()
            && let Some(state) = folders.find(&input.folder)?
        {
            let found = folders.added(&state);
            if !found.is_empty() {
                let n = found.files;
                return Err(CmdError::new(
                    ErrorCode::Conflict,
                    format!(
                        "{} has {n} file{} you added or changed: say whether to keep, move or delete them",
                        state.name,
                        if n == 1 { "" } else { "s" }
                    ),
                )
                .with_details(serde_json::json!({ "added": found })));
            }
        }
        Ok(folders.close(&input.folder, added.as_ref())?)
    }

    fn human(out: &Closed) -> Option<String> {
        let mut text = format!("closed {}", out.name);
        if let Some(to) = &out.added_to {
            text.push_str(&format!(
                "; the {} file{} you added or changed are in {}",
                out.added.files,
                if out.added.files == 1 { "" } else { "s" },
                to.display()
            ));
        }
        Some(text)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cli_matches_json() {
        crate::commands::util::tests::cli_matches_json::<FolderCloseInput>(
            &["photos", "--added", "move", "--move-to", "out"],
            serde_json::json!({ "folder": "photos", "added": "move", "move_to": "out" }),
        );
    }

    #[test]
    fn added_files_need_a_whole_answer() {
        let input = |added, move_to: Option<&str>| FolderCloseInput {
            folder: "a".into(),
            added,
            move_to: move_to.map(PathBuf::from),
        };
        assert_eq!(input(None, None).added().unwrap(), None);
        assert_eq!(
            input(Some(AddedChoice::Keep), None).added().unwrap(),
            Some(AddedFiles::Keep)
        );
        assert_eq!(
            input(Some(AddedChoice::Move), Some("x")).added().unwrap(),
            Some(AddedFiles::MoveTo(PathBuf::from("x")))
        );
        assert!(input(Some(AddedChoice::Move), None).added().is_err());
        assert!(input(Some(AddedChoice::Delete), Some("x")).added().is_err());
        assert!(input(None, Some("x")).added().is_err());
    }
}
