//! The folder root, `%LOCALAPPDATA%\BeeZip\Open`, and the folders in it (docs/M18.md §3.1, §3.2,
//! §3.6).

use std::path::{Path, PathBuf};

use beezip_core::{Error, Result, safefs::sanitize::sanitize};
use serde::{Deserialize, Serialize};

use crate::{ADDED_SUFFIX, FolderMode, LeftOut, ROOT_ENV, STATE_DIR, State, WayIn, unavailable};

/// The folder root and the folders in it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Folders {
    root: PathBuf,
    /// The person's own root, not a test's or `BEEZIP_OPEN_ROOT`'s: only it sets `RunOnce`.
    real: bool,
}

/// An open folder, as `folder.open` and `folder.list` give it.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(feature = "wire", derive(schemars::JsonSchema, ts_rs::TS))]
pub struct OpenFolder {
    /// Its name in the folder root: the archive's name without its extensions,
    /// `photos-2026`, or `photos-2026 (2)` when that was taken.
    pub name: String,
    /// Where it really is, to open in Explorer. For the Microsoft Store copy that may be in the
    /// package's own folder rather than under the root (§2, S8).
    pub path: PathBuf,
    /// The archive it shows, absolute.
    pub archive: PathBuf,
    pub mode: FolderMode,
    /// The background process serving it; `null` for an extracted copy.
    pub pid: Option<u32>,
    /// When it was opened, RFC 3339 UTC.
    pub opened: String,
    /// What it leaves out of the archive; the app says how many.
    pub left_out: LeftOut,
    /// Files and folders the person added to it; `null` unless asked for (`folder.list`'s
    /// `added`), since finding them walks the folder.
    pub added: Option<Added>,
}

impl OpenFolder {
    /// The folder a state file describes, without its added files.
    pub fn from_state(state: &State) -> Self {
        Self {
            name: state.name.clone(),
            path: state.folder.clone(),
            archive: state.archive.clone(),
            mode: state.mode,
            pid: (state.mode == FolderMode::Projfs).then_some(state.pid),
            opened: state.started.clone(),
            left_out: state.left_out,
            added: None,
        }
    }
}

/// What the person added to a folder (§3.6). New files and folders can't be refused, so they
/// are kept apart from the archive's: the person can change, rename and delete them, and they
/// never go into the archive in 1.0.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(feature = "wire", derive(schemars::JsonSchema, ts_rs::TS))]
pub struct Added {
    /// Files, counting those inside added folders: "This folder has 3 files you added".
    pub files: u64,
    /// The added items, relative to the folder, top-most only: an added folder stands for
    /// everything in it.
    pub items: Vec<PathBuf>,
}

impl Added {
    pub fn is_empty(&self) -> bool {
        self.items.is_empty()
    }
}

/// What closing does with the files the person added.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum AddedFiles {
    /// Moved to `Open\<name> (added files)`, as `beezip mount` and the cleanup do.
    Keep,
    Delete,
    /// Moved into this folder, keeping where they were in the folder ("Move them to…").
    MoveTo(PathBuf),
}

/// What `Folders::open` needs.
#[derive(Debug, Clone)]
pub struct OpenRequest {
    /// The archive; the first part of a volume set.
    pub archive: PathBuf,
    /// What opened it, for an encrypted archive: handed to the background process on its stdin.
    pub way_in: WayIn,
    /// The `beezip` executable the background process runs: `beezip.exe mount --background`.
    pub program: PathBuf,
}

/// A folder `Folders::open` opened, or found open.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct OpenedFolder {
    pub folder: OpenFolder,
    /// The archive was open as a folder already: that folder is opened again.
    pub already_open: bool,
}

/// A folder that has been closed: `folder.close`'s output.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(
    feature = "wire",
    derive(schemars::JsonSchema, ts_rs::TS),
    schemars(rename = "FolderCloseOutput"),
    ts(rename = "FolderCloseOutput")
)]
pub struct Closed {
    pub name: String,
    /// Where it was.
    pub path: PathBuf,
    pub archive: PathBuf,
    /// What the person had added to it.
    pub added: Added,
    /// Where the added files went; `null` when there were none or they were deleted.
    pub added_to: Option<PathBuf>,
}

/// What a cleanup did: `beezip mount --cleanup`, and BeeZip starting.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct Cleaned {
    /// The folders removed, by name: their background process had gone.
    pub removed: Vec<String>,
    /// Where added files found in them were moved: `Open\<name> (added files)`.
    pub added_to: Vec<PathBuf>,
    /// What couldn't be removed, and why. It is tried again next time.
    pub failed: Vec<String>,
}

/// An extracted copy being made (§3.3): the folder and its state, written with this process's
/// id. Dropped before [`Copying::finish`], the folder and its state are removed.
#[derive(Debug)]
pub struct Copying {
    folders: Folders,
    state: State,
    finished: bool,
}

impl Copying {
    /// Where to extract to.
    pub fn path(&self) -> &Path {
        &self.state.folder
    }

    pub fn state(&self) -> &State {
        &self.state
    }

    /// The copy is complete: its state says so, with what extraction left out.
    ///
    /// # Errors
    /// If the state file can't be written; the folder is removed then.
    pub fn finish(mut self, left_out: LeftOut) -> Result<OpenFolder> {
        self.state.ready = true;
        self.state.left_out = left_out;
        self.folders.write_state(&self.state)?;
        self.finished = true;
        Ok(OpenFolder::from_state(&self.state))
    }
}

impl Drop for Copying {
    fn drop(&mut self) {
        if !self.finished {
            let _ = std::fs::remove_dir_all(&self.state.folder);
            let _ = self.folders.remove_state(&self.state.name);
        }
    }
}

impl Folders {
    /// This person's folder root: `%LOCALAPPDATA%\BeeZip\Open`, or in a debug build
    /// `BEEZIP_OPEN_ROOT` when it is set.
    ///
    /// # Errors
    /// When the system has no local app data folder.
    pub fn user() -> Result<Self> {
        if cfg!(debug_assertions)
            && let Some(root) = std::env::var_os(ROOT_ENV).filter(|r| !r.is_empty())
        {
            let root = PathBuf::from(root);
            return Ok(Self {
                root: std::path::absolute(&root).unwrap_or(root),
                real: false,
            });
        }
        let local = dirs::data_local_dir().ok_or_else(|| {
            Error::new(beezip_core::ErrorKind::NotFound, "no local app data folder")
        })?;
        Ok(Self {
            root: local.join("BeeZip").join("Open"),
            real: true,
        })
    }

    /// The folders under `root`: a test's. Never the person's own, so it never sets `RunOnce`.
    pub fn at(root: impl Into<PathBuf>) -> Self {
        Self {
            root: root.into(),
            real: false,
        }
    }

    pub fn root(&self) -> &Path {
        &self.root
    }

    /// Whether this is the person's own root, not a test's or `BEEZIP_OPEN_ROOT`'s.
    pub fn is_real(&self) -> bool {
        self.real
    }

    /// `Open\<name>`, as made. Where it really is is [`State::folder`].
    pub fn folder(&self, name: &str) -> PathBuf {
        self.root.join(name)
    }

    /// `Open\.state`.
    pub fn state_dir(&self) -> PathBuf {
        self.root.join(STATE_DIR)
    }

    /// `Open\.state\<name>.json`.
    pub fn state_file(&self, name: &str) -> PathBuf {
        self.state_dir().join(format!("{name}.json"))
    }

    /// `Open\.state\<name>.spool`: what a solid archive's one decoding pass keeps (§3.5).
    pub fn spool_file(&self, name: &str) -> PathBuf {
        self.state_dir().join(format!("{name}.spool"))
    }

    /// `Open\<name> (added files)`.
    pub fn added_folder(&self, name: &str) -> PathBuf {
        self.root.join(format!("{name}{ADDED_SUFFIX}"))
    }

    /// Every state file's state, as written: whether its process still runs isn't checked. A
    /// file that can't be read, or isn't a state of this version, is left out.
    ///
    /// # Errors
    /// When the state folder exists and can't be listed.
    pub fn states(&self) -> Result<Vec<State>> {
        let dir = self.state_dir();
        let entries = match std::fs::read_dir(&dir) {
            Ok(entries) => entries,
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => return Ok(Vec::new()),
            Err(e) => return Err(Error::io(dir.display(), &e)),
        };
        let mut states: Vec<State> = entries
            .flatten()
            .filter(|e| e.path().extension().is_some_and(|x| x == "json"))
            .filter_map(|e| std::fs::read_to_string(e.path()).ok())
            .filter_map(|text| State::parse(&text).ok())
            .collect();
        states.sort_by(|a, b| a.name.cmp(&b.name));
        Ok(states)
    }

    /// `name`'s state, if it has one that can be read.
    pub fn state(&self, name: &str) -> Option<State> {
        let text = std::fs::read_to_string(self.state_file(name)).ok()?;
        State::parse(&text).ok()
    }

    /// Writes `state` to its file, through a temporary file renamed into place.
    ///
    /// # Errors
    /// When the file can't be written.
    pub fn write_state(&self, state: &State) -> Result<()> {
        let dir = self.state_dir();
        std::fs::create_dir_all(&dir).map_err(|e| Error::io(dir.display(), &e))?;
        let path = self.state_file(&state.name);
        let tmp = path.with_extension("json.tmp");
        std::fs::write(&tmp, state.to_json()).map_err(|e| Error::io(tmp.display(), &e))?;
        std::fs::rename(&tmp, &path).map_err(|e| {
            let _ = std::fs::remove_file(&tmp);
            Error::io(path.display(), &e)
        })
    }

    /// Removes `name`'s state file and spool. One that isn't there is fine.
    ///
    /// # Errors
    /// When one is there and can't be removed.
    pub fn remove_state(&self, name: &str) -> Result<()> {
        for path in [self.state_file(name), self.spool_file(name)] {
            match std::fs::remove_file(&path) {
                Ok(()) => {}
                Err(e) if e.kind() == std::io::ErrorKind::NotFound => {}
                Err(e) => return Err(Error::io(path.display(), &e)),
            }
        }
        Ok(())
    }

    /// The name a new folder for `archive` gets (§3.1): the archive's name without its
    /// extensions (`photos-2026.zip` → `photos-2026`, `a.part1.rar` → `a`), made safe as
    /// extraction makes names, then ` (2)`, ` (3)`… while a folder or a state file has it.
    pub fn free_name(&self, archive: &Path) -> String {
        let file = archive
            .file_name()
            .map(|n| n.to_string_lossy().into_owned())
            .unwrap_or_default();
        let base = folder_name(&beezip_menu::archive_stem(&file));
        let taken = |name: &str| {
            reserved(name) || self.folder(name).exists() || self.state_file(name).exists()
        };
        if !taken(&base) {
            return base;
        }
        (2u32..)
            .map(|n| format!("{base} ({n})"))
            .find(|name| !taken(name))
            .unwrap_or(base)
    }

    /// The state of the folder `which` names: its name, its path, or the path of the archive it
    /// shows. Whether its process still runs isn't checked.
    ///
    /// # Errors
    /// As [`Folders::states`].
    pub fn find(&self, which: &str) -> Result<Option<State>> {
        let states = self.states()?;
        let path = Path::new(which);
        let canonical = |p: &Path| std::fs::canonicalize(p).ok();
        let given = canonical(path);
        Ok(states.into_iter().find(|s| {
            s.name.to_lowercase() == which.to_lowercase()
                || same_path(&s.folder, path)
                || same_path(&self.folder(&s.name), path)
                || same_path(&s.archive, path)
                || (given.is_some() && canonical(&s.archive) == given)
        }))
    }

    /// The open folders, by name: those whose background process runs, and extracted copies.
    /// With `added`, each with what the person added to it.
    ///
    /// # Errors
    /// Not built yet.
    pub fn list(&self, added: bool) -> Result<Vec<OpenFolder>> {
        let _ = added;
        Err(unavailable("Listing open folders"))
    }

    /// Opens `request.archive` as a folder: starts its background process, which makes the
    /// folder and says so on its stdout ([`crate::Report`]), or, when the archive is open
    /// already, gives its folder. Folders whose process has gone are cleaned up first.
    ///
    /// # Errors
    /// `BackendUnavailable` when ProjFS is off ([`crate::status`]); what opening the archive
    /// failed with in the background process. Not built yet.
    pub fn open(&self, request: &OpenRequest) -> Result<OpenedFolder> {
        let _ = request;
        Err(unavailable("Opening an archive as a folder"))
    }

    /// Starts an extracted copy of `archive` (§3.3): a new folder and its state. The caller
    /// extracts into [`Copying::path`] with its own progress, then calls [`Copying::finish`].
    ///
    /// # Errors
    /// Not built yet.
    pub fn begin_copy(&self, archive: &Path) -> Result<Copying> {
        let _ = archive;
        Err(unavailable("Extracting an archive into its folder"))
    }

    /// Closes the folder `which` names ([`Folders::find`]): asks its background process to stop
    /// ([`crate::close_event`]) and waits for it, then removes the folder, its state and its
    /// spool. Files the person added go as `added` says.
    ///
    /// # Errors
    /// `NotFound` when no folder is open by that name or for that archive; `Conflict` when the
    /// person added files and `added` is `None`, so the caller can ask. Not built yet.
    pub fn close(&self, which: &str, added: Option<&AddedFiles>) -> Result<Closed> {
        let _ = (which, added);
        Err(unavailable("Closing a folder"))
    }

    /// Removes a folder no process serves any more, as closing does once its process has
    /// stopped, and as the command line does after Ctrl+C: the folder with plain deletes (S6),
    /// its state and its spool. Files the person added go as `added` says.
    ///
    /// # Errors
    /// When the folder can't be removed; its state stays, so cleanup tries again. Not built
    /// yet.
    pub fn remove(&self, state: &State, added: &AddedFiles) -> Result<Closed> {
        let _ = (state, added);
        Err(unavailable("Removing a folder"))
    }

    /// Removes the folders a crash, a sign-out or a restart left (§3.2): those whose background
    /// process has gone, and copies whose extraction never finished. Added files found in them
    /// are kept ([`AddedFiles::Keep`]). The `RunOnce` value goes once no folder is open.
    ///
    /// # Errors
    /// Not built yet.
    pub fn cleanup(&self) -> Result<Cleaned> {
        Err(unavailable("Cleaning up folders"))
    }
}

/// A folder name from an archive's stem, made safe as extraction makes names: one component,
/// `archive` when nothing is left.
fn folder_name(stem: &str) -> String {
    match sanitize(stem) {
        Ok(safe) if !safe.components.is_empty() => safe.components.join("_"),
        _ => "archive".to_owned(),
    }
}

/// Names the root keeps for itself: the state folder, and the added files' folders.
fn reserved(name: &str) -> bool {
    let lower = name.to_lowercase();
    lower == STATE_DIR || lower.ends_with(&ADDED_SUFFIX.to_lowercase())
}

/// The same path, ignoring case and a trailing separator, as Windows does.
fn same_path(a: &Path, b: &Path) -> bool {
    let norm = |p: &Path| {
        p.to_string_lossy()
            .trim_end_matches(['\\', '/'])
            .replace('/', "\\")
            .to_lowercase()
    };
    norm(a) == norm(b)
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;
    use crate::STATE_VERSION;

    fn state(folders: &Folders, name: &str, archive: &str) -> State {
        State {
            version: STATE_VERSION,
            name: name.into(),
            archive: PathBuf::from(archive),
            folder: folders.folder(name),
            mode: FolderMode::Projfs,
            id: "0123456789abcdef0123456789abcdef".into(),
            pid: 1,
            started: "2026-12-03T10:00:00Z".into(),
            ready: true,
            left_out: LeftOut::default(),
        }
    }

    #[test]
    fn paths_are_under_the_root() {
        let f = Folders::at("/r/Open");
        assert!(!f.is_real());
        assert_eq!(f.folder("a"), Path::new("/r/Open/a"));
        assert_eq!(f.state_file("a"), Path::new("/r/Open/.state/a.json"));
        assert_eq!(f.spool_file("a"), Path::new("/r/Open/.state/a.spool"));
        assert_eq!(f.added_folder("a"), Path::new("/r/Open/a (added files)"));
    }

    #[test]
    fn names_come_from_the_archive_and_are_never_taken_twice() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path());
        assert_eq!(f.free_name(Path::new("/x/photos-2026.zip")), "photos-2026");
        assert_eq!(f.free_name(Path::new("/x/src.tar.zst")), "src");
        assert_eq!(f.free_name(Path::new("/x/a.part1.rar")), "a");
        assert_eq!(f.free_name(Path::new("/x/CON.zip")), "_CON");
        assert_eq!(f.free_name(Path::new("/x/trailing..zip")), "trailing_");
        assert_eq!(f.free_name(Path::new("/x/.state.zip")), ".state (2)");
        assert_eq!(
            f.free_name(Path::new("/x/x (added files).zip")),
            "x (added files) (2)"
        );

        std::fs::create_dir(f.folder("photos")).unwrap();
        assert_eq!(f.free_name(Path::new("/x/photos.zip")), "photos (2)");
        f.write_state(&state(&f, "photos (2)", "/y/photos.7z"))
            .unwrap();
        assert_eq!(f.free_name(Path::new("/x/photos.zip")), "photos (3)");
    }

    #[test]
    fn states_are_written_listed_found_and_removed() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path());
        assert!(f.states().unwrap().is_empty());
        let b = state(&f, "b", "/x/b.zip");
        let a = state(&f, "a", "/x/a.zip");
        f.write_state(&b).unwrap();
        f.write_state(&a).unwrap();
        std::fs::write(f.state_dir().join("junk.json"), "{}").unwrap();
        std::fs::write(f.spool_file("a"), b"spool").unwrap();

        let names: Vec<String> = f.states().unwrap().into_iter().map(|s| s.name).collect();
        assert_eq!(names, ["a", "b"]);
        assert_eq!(f.state("a"), Some(a.clone()));
        assert_eq!(f.state("junk"), None);

        assert_eq!(f.find("A").unwrap(), Some(a.clone()));
        assert_eq!(f.find("/x/b.zip").unwrap(), Some(b.clone()));
        let folder = f.folder("b").display().to_string();
        assert_eq!(f.find(&format!("{folder}/")).unwrap(), Some(b));
        assert_eq!(f.find("c").unwrap(), None);

        f.remove_state("a").unwrap();
        assert!(!f.state_file("a").exists() && !f.spool_file("a").exists());
        f.remove_state("a").unwrap();
    }

    #[test]
    fn a_copy_dropped_before_it_finishes_is_removed() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path());
        let mut s = state(&f, "a", "/x/a.zip");
        s.mode = FolderMode::Extracted;
        s.ready = false;
        std::fs::create_dir(f.folder("a")).unwrap();
        f.write_state(&s).unwrap();
        drop(Copying {
            folders: f.clone(),
            state: s.clone(),
            finished: false,
        });
        assert!(!f.folder("a").exists() && f.state("a").is_none());

        std::fs::create_dir(f.folder("a")).unwrap();
        f.write_state(&s).unwrap();
        let copying = Copying {
            folders: f.clone(),
            state: s,
            finished: false,
        };
        let left_out = LeftOut {
            links: 2,
            ..LeftOut::default()
        };
        let open = copying.finish(left_out).unwrap();
        assert_eq!(open.mode, FolderMode::Extracted);
        assert_eq!(open.pid, None);
        assert!(f.folder("a").exists());
        let kept = f.state("a").unwrap();
        assert!(kept.ready);
        assert_eq!(kept.left_out, left_out);
    }

    #[test]
    fn what_is_not_built_says_so() {
        let f = Folders::at("/nowhere");
        let e = f.list(false).unwrap_err();
        assert_eq!(e.kind, beezip_core::ErrorKind::UnsupportedOperation);
        assert!(f.cleanup().is_err());
        assert!(f.close("a", Some(&AddedFiles::Keep)).is_err());
    }
}
