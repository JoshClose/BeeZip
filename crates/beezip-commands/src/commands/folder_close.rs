use std::path::{Path, PathBuf};

use beezip_core::{EditOp, ErrorKind, OpenOptions, PutOptions, SimpleCtx};
use beezip_mount::{AddedFiles, Changes, Closed, Folders};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CmdError, Command, Effect, ErrorCode, JobCtx, Surfaces,
    commands::{
        edit::{SpecArgs, run_edit},
        util::open_options,
    },
};

/// Close a folder an archive is open as (`folder.open`): its background process stops and the
/// folder goes. Files the person added to it, and the archive's files they replaced or wrote
/// over, go as `added` says; without it, a folder with such files isn't closed: this fails
/// with `Conflict`, `details.added` lists them, and `details.can_put` says whether they could
/// go into the archive, so the person can be asked.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct FolderCloseInput {
    /// The folder: its name (`photos-2026`), its path, or the path of the archive it shows.
    pub folder: String,
    /// What to do with files the person added or changed: `keep` moves them to `<name> (added
    /// files)` beside the folder, `delete` deletes them, `move` moves them into `move_to`, and
    /// `archive` puts them into the archive (and takes out its files renamed away), or keeps
    /// them as `keep` does when that fails.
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
    /// Put them into the archive, where BeeZip can change it (docs/M18.md §3.6).
    Archive,
}

/// What closing does with the person's files, as the input says.
#[derive(Debug, Clone, PartialEq, Eq)]
enum Choice {
    /// Nothing said: refused when there are any, so the person can be asked.
    Ask,
    Files(AddedFiles),
    Archive,
}

impl FolderCloseInput {
    fn choice(&self) -> Result<Choice, CmdError> {
        match (self.added, &self.move_to) {
            (None, None) => Ok(Choice::Ask),
            (Some(AddedChoice::Keep), None) => Ok(Choice::Files(AddedFiles::Keep)),
            (Some(AddedChoice::Delete), None) => Ok(Choice::Files(AddedFiles::Delete)),
            (Some(AddedChoice::Archive), None) => Ok(Choice::Archive),
            (Some(AddedChoice::Move), Some(to)) => {
                Ok(Choice::Files(AddedFiles::MoveTo(to.clone())))
            }
            (Some(AddedChoice::Move), None) => Err(CmdError::invalid_args(
                "`added: move` needs `move_to`, the folder to move them into",
            )),
            (_, Some(_)) => Err(CmdError::invalid_args("`move_to` goes with `added: move`")),
        }
    }
}

/// Whether the person's files could go into `archive`, by the rules any edit applies (those
/// "Add to" in Explorer's menu checks): what the question offers. An archive that needs a way
/// in to open counts; putting the files in asks for it.
fn can_put(archive: &Path, opts: &OpenOptions) -> bool {
    let mut quiet = SimpleCtx::new();
    let locked = |e: &beezip_core::Error| {
        matches!(e.kind, ErrorKind::PasswordRequired | ErrorKind::KeyRequired)
    };
    match beezip_core::open(archive, opts, &mut quiet) {
        Ok(mut opened) => match beezip_core::edit::refusal(archive, &mut opened, &mut quiet) {
            Ok(why) => why.is_none(),
            Err(e) => locked(&e),
        },
        Err(e) => locked(&e),
    }
}

/// Puts a folder's changes into its archive: one edit, with the archive's own write options as
/// any edit keeps them, asking for its way in when it has one.
fn put(changes: &Changes, cx: &mut JobCtx) -> beezip_core::Result<()> {
    let op = EditOp::Put(PutOptions {
        folder: changes.folder.clone(),
        items: changes.items.clone(),
        gone: changes.gone.clone(),
    });
    let args = SpecArgs {
        edit: true,
        ..SpecArgs::default()
    };
    run_edit(&changes.archive, &op, &args, None, None, false, cx)
        .map(|_| ())
        .map_err(beezip_core::Error::from)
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

    fn run(input: FolderCloseInput, cx: &mut JobCtx) -> Result<Closed, CmdError> {
        let choice = input.choice()?;
        let folders = Folders::user()?;
        match choice {
            Choice::Archive => {
                return Ok(folders.close_into(&input.folder, &mut |changes| put(changes, cx))?);
            }
            Choice::Files(files) => return Ok(folders.close(&input.folder, Some(&files))?),
            Choice::Ask => {}
        }
        if let Some(state) = folders.find(&input.folder)? {
            let found = folders.added(&state);
            if !found.is_empty() {
                let n = found.files;
                return Err(CmdError::new(
                    ErrorCode::Conflict,
                    format!(
                        "{} has {n} file{} you added or changed: say whether to keep, move or \
                         delete them, or put them in the archive",
                        state.name,
                        if n == 1 { "" } else { "s" }
                    ),
                )
                .with_details(serde_json::json!({
                    "added": found,
                    "archive": state.archive,
                    "can_put": can_put(&state.archive, &open_options(None, cx)),
                })));
            }
        }
        Ok(folders.close(&input.folder, None)?)
    }

    fn human(out: &Closed) -> Option<String> {
        let mut text = format!("closed {}", out.name);
        let files = format!(
            "{} file{} you added or changed",
            out.added.files,
            if out.added.files == 1 { "" } else { "s" }
        );
        if out.in_archive {
            text.push_str(&format!(
                "; the {files} went into {}",
                out.archive.display()
            ));
        }
        if let Some(why) = &out.not_in_archive {
            text.push_str(&format!(
                "; the {files} couldn't go into {}: {why}",
                out.archive.display()
            ));
        }
        if let Some(to) = &out.added_to {
            text.push_str(&format!("; the {files} are in {}", to.display()));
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
        assert_eq!(input(None, None).choice().unwrap(), Choice::Ask);
        assert_eq!(
            input(Some(AddedChoice::Keep), None).choice().unwrap(),
            Choice::Files(AddedFiles::Keep)
        );
        assert_eq!(
            input(Some(AddedChoice::Move), Some("x")).choice().unwrap(),
            Choice::Files(AddedFiles::MoveTo(PathBuf::from("x")))
        );
        assert_eq!(
            input(Some(AddedChoice::Archive), None).choice().unwrap(),
            Choice::Archive
        );
        assert!(input(Some(AddedChoice::Move), None).choice().is_err());
        assert!(
            input(Some(AddedChoice::Delete), Some("x"))
                .choice()
                .is_err()
        );
        assert!(
            input(Some(AddedChoice::Archive), Some("x"))
                .choice()
                .is_err()
        );
        assert!(input(None, Some("x")).choice().is_err());
    }

    /// Only an archive BeeZip can change is offered: a zip is; a file that isn't an archive
    /// isn't, nor an archive that isn't there.
    #[test]
    fn the_files_can_go_into_archives_beezip_changes() {
        let dir = tempfile::tempdir().unwrap();
        let src = dir.path().join("a.txt");
        std::fs::write(&src, b"a").unwrap();
        let zip = dir.path().join("a.zip");
        beezip_core::ops::create(
            &zip,
            &[src],
            &beezip_core::WriteSpec::Zip(Default::default()),
            &beezip_core::CreateOptions::default(),
            &mut SimpleCtx::new(),
        )
        .unwrap();
        let opts = OpenOptions::default();
        assert!(can_put(&zip, &opts));
        assert!(!can_put(&dir.path().join("a.txt"), &opts), "not an archive");
        assert!(!can_put(&dir.path().join("none.zip"), &opts));
    }
}
