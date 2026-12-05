//! The folder root, `%LOCALAPPDATA%\BeeZip\Open`, and the folders in it (docs/M18.md §3.1, §3.2,
//! §3.6).

use std::{
    path::{Path, PathBuf},
    time::Duration,
};

use beezip_core::{Error, Result, safefs::sanitize::sanitize};
use serde::{Deserialize, Serialize};

#[cfg(not(windows))]
use crate::unavailable;
use crate::{
    ADDED_SUFFIX, FolderMode, LeftOut, ROOT_ENV, STATE_DIR, State, WayIn,
    remove::{
        Found, FsResult, Listed, copy_scan, gone, list_lines, move_items, parse_list, present,
        remove_tree, retrying, unique,
    },
};

/// The folder root and the folders in it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Folders {
    root: PathBuf,
    /// The person's own root, not a test's or `BEEZIP_OPEN_ROOT`'s: only it sets `RunOnce`.
    real: bool,
    /// How long removing a folder keeps trying while its files are still held.
    retry_for: Duration,
}

/// How long removing a folder keeps trying while its files are still held: as the process that
/// served it ends, or while antivirus scans what it read.
const RETRY_FOR: Duration = Duration::from_millis(2500);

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
/// go into the archive only if the person says so at Close ([`Folders::close_into`]).
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(feature = "wire", derive(schemars::JsonSchema, ts_rs::TS))]
pub struct Added {
    /// Files, counting those inside added folders and the archive's files the person changed:
    /// "This folder has 3 files you added or changed".
    pub files: u64,
    /// The added items, relative to the folder, top-most only: an added folder stands for
    /// everything in it.
    pub items: Vec<PathBuf>,
    /// The archive's own files the person replaced or wrote over, relative to the folder.
    /// Windows can't refuse an overwrite (S5), so their content is now the person's, as an
    /// added file's is: they are kept, moved or deleted with the added files at Close.
    #[serde(default)]
    pub changed: Vec<PathBuf>,
    /// The archive's files no longer in the folder, relative to it: renamed away, or in an
    /// extracted copy renamed or deleted. Putting the changes into the archive takes them out
    /// of it; otherwise they don't count, since the archive keeps them anyway.
    #[serde(default)]
    pub gone: Vec<PathBuf>,
}

impl Added {
    /// Nothing added and nothing changed.
    pub fn is_empty(&self) -> bool {
        self.items.is_empty() && self.changed.is_empty()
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
    /// Where the added files went; `null` when there were none, they were deleted or they
    /// went into the archive.
    pub added_to: Option<PathBuf>,
    /// They went into the archive (`folder.close`'s `added: archive`).
    #[serde(default)]
    pub in_archive: bool,
    /// Why they couldn't go into the archive, when that was asked: they were kept instead,
    /// in `added_to`.
    #[serde(default)]
    pub not_in_archive: Option<String>,
}

/// What putting a folder's changes into its archive takes (§3.6), found once the folder's
/// background process has stopped: [`Folders::close_into`] hands it to the edit.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Changes {
    pub archive: PathBuf,
    pub folder: PathBuf,
    /// What the person added, top-most, and the archive's files they changed, relative to the
    /// folder.
    pub items: Vec<PathBuf>,
    /// The archive's files and folders no longer in the folder, relative to it.
    pub gone: Vec<PathBuf>,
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
    /// Its close event, held while it is made, so cleanup sees it as running.
    _guard: Option<Guard>,
}

#[cfg(windows)]
type Guard = crate::win::sys::CloseEvent;
#[cfg(not(windows))]
type Guard = ();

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
        // What the copy holds now, to tell the person's own files from it later.
        let mut list = list_lines(&self.state.folder).join("\n");
        list.push('\n');
        let path = self.folders.files_list_path(&self.state.name);
        std::fs::write(&path, list).map_err(|e| Error::io(path.display(), &e))?;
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
            let _ = remove_tree(&self.state.folder);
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
                retry_for: RETRY_FOR,
            });
        }
        let local = dirs::data_local_dir().ok_or_else(|| {
            Error::new(beezip_core::ErrorKind::NotFound, "no local app data folder")
        })?;
        Ok(Self {
            root: local.join("BeeZip").join("Open"),
            real: true,
            retry_for: RETRY_FOR,
        })
    }

    /// The folders under `root`: a test's. Never the person's own, so it never sets `RunOnce`.
    pub fn at(root: impl Into<PathBuf>) -> Self {
        Self {
            root: root.into(),
            real: false,
            retry_for: RETRY_FOR,
        }
    }

    pub fn root(&self) -> &Path {
        &self.root
    }

    /// The root where it really is, to show: for the Microsoft Store copy, AppData may be in the
    /// package's own folder (S8). The root as named while it isn't there yet.
    pub fn shown_root(&self) -> PathBuf {
        #[cfg(windows)]
        if self.root.exists() {
            return crate::win::sys::final_path(&self.root);
        }
        self.root.clone()
    }

    /// Whether this is the person's own root, not a test's or `BEEZIP_OPEN_ROOT`'s.
    pub fn is_real(&self) -> bool {
        self.real
    }

    /// Whether opening a folder here sets the sign-in cleanup's RunOnce value: the person's own
    /// root does. A debug build's other root does too with `BEEZIP_OPEN_RUN_ONCE=1`, so the
    /// manual checks can watch the value come and go.
    pub fn sets_run_once(&self) -> bool {
        self.real
            || (cfg!(debug_assertions)
                && std::env::var_os("BEEZIP_OPEN_RUN_ONCE").is_some_and(|v| v == "1"))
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
        #[cfg(windows)]
        crate::win::sys::mark_hidden(&dir);
        let path = self.state_file(&state.name);
        let tmp = path.with_extension("json.tmp");
        std::fs::write(&tmp, state.to_json()).map_err(|e| Error::io(tmp.display(), &e))?;
        std::fs::rename(&tmp, &path).map_err(|e| {
            let _ = std::fs::remove_file(&tmp);
            Error::io(path.display(), &e)
        })
    }

    /// Removes `name`'s state file, spool and list of a copy's files. One that isn't there is
    /// fine.
    ///
    /// # Errors
    /// When one is there and can't be removed.
    pub fn remove_state(&self, name: &str) -> Result<()> {
        for path in [
            self.spool_file(name),
            self.files_list_path(name),
            self.state_file(name),
        ] {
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

    /// Whether the folder a state file describes is open: its background process runs, or it
    /// is an extracted copy that is complete or still being made.
    pub fn is_open(&self, state: &State) -> bool {
        match state.mode {
            FolderMode::Projfs => running(&state.id),
            FolderMode::Extracted => state.ready || running(&state.id),
        }
    }

    /// The open folders, by name: those whose background process runs, and extracted copies.
    /// With `added`, each with what the person added to it.
    ///
    /// # Errors
    /// When the state folder can't be listed.
    pub fn list(&self, added: bool) -> Result<Vec<OpenFolder>> {
        let mut out = Vec::new();
        for state in self.states()? {
            if !self.is_open(&state) {
                continue;
            }
            let mut folder = OpenFolder::from_state(&state);
            if added {
                folder.added = Some(self.added(&state));
            }
            out.push(folder);
        }
        Ok(out)
    }

    /// What the person added to a folder: as its background process last counted it while it
    /// runs (at most a second old), else found on disk.
    pub fn added(&self, state: &State) -> Added {
        match state.mode {
            FolderMode::Projfs if running(&state.id) => state.added.clone(),
            FolderMode::Projfs => summary(
                &state.folder,
                &projfs_scan(&state.folder, &state.added).unwrap_or_default(),
            ),
            FolderMode::Extracted => {
                let found = copy_scan(&state.folder, &self.files_list(&state.name));
                summary(&state.folder, &found.unwrap_or_default())
            }
        }
    }

    /// The open folder showing `archive`, if there is one.
    ///
    /// # Errors
    /// As [`Folders::states`].
    pub fn open_for(&self, archive: &Path) -> Result<Option<State>> {
        let canonical = std::fs::canonicalize(archive).ok();
        Ok(self.states()?.into_iter().find(|s| {
            (same_path(&s.archive, archive)
                || (canonical.is_some() && std::fs::canonicalize(&s.archive).ok() == canonical))
                && self.is_open(s)
        }))
    }

    /// Opens `request.archive` as a folder: starts its background process, which makes the
    /// folder and says so on its stdout ([`crate::Report`]), or, when the archive is open
    /// already, gives its folder. Folders whose process has gone are cleaned up first.
    ///
    /// # Errors
    /// `BackendUnavailable` when ProjFS is off ([`crate::status`]); what opening the archive
    /// failed with in the background process.
    pub fn open(&self, request: &OpenRequest) -> Result<OpenedFolder> {
        self.open_with(request, &|| false)
    }

    /// [`Folders::open`], giving up, and stopping the background process, once `cancelled`
    /// says so.
    ///
    /// # Errors
    /// As [`Folders::open`]; `Cancelled`.
    pub fn open_with(
        &self,
        request: &OpenRequest,
        cancelled: &dyn Fn() -> bool,
    ) -> Result<OpenedFolder> {
        let archive =
            std::path::absolute(&request.archive).unwrap_or_else(|_| request.archive.clone());
        let _ = self.cleanup();
        if let Some(state) = self.open_for(&archive)? {
            return Ok(OpenedFolder {
                folder: OpenFolder::from_state(&state),
                already_open: true,
            });
        }
        #[cfg(windows)]
        {
            let status = crate::projfs::status_now();
            if status.projfs != crate::ProjFs::On {
                return Err(Error::new(
                    beezip_core::ErrorKind::BackendUnavailable,
                    format!(
                        "Windows' Projected File System is off{}; `folder.enable` turns it on, or \
                         `extract` makes a copy",
                        status.detail.map(|d| format!(" ({d})")).unwrap_or_default()
                    ),
                ));
            }
            self.start_background(&archive, request, cancelled)
        }
        #[cfg(not(windows))]
        {
            let _ = cancelled;
            Err(unavailable("Opening an archive as a folder"))
        }
    }

    #[cfg(windows)]
    fn start_background(
        &self,
        archive: &Path,
        request: &OpenRequest,
        cancelled: &dyn Fn() -> bool,
    ) -> Result<OpenedFolder> {
        use std::io::{BufRead, Write};

        std::fs::create_dir_all(&self.root).map_err(|e| Error::io(self.root.display(), &e))?;
        let root_env = (!self.real).then_some(self.root.as_path());
        let mut child =
            crate::win::sys::spawn_background(&request.program, archive, &self.root, root_env)
                .map_err(|e| Error::io(request.program.display(), &e))?;
        if let Some(mut stdin) = child.stdin.take() {
            let line = request.way_in.to_line();
            let _ = stdin.write_all(line.as_bytes());
        }
        let stdout = child.stdout.take();
        let (tx, rx) = std::sync::mpsc::channel();
        std::thread::spawn(move || {
            let mut line = String::new();
            if let Some(out) = stdout {
                let _ = std::io::BufReader::new(out).read_line(&mut line);
            }
            let _ = tx.send(line);
        });
        let line = loop {
            match rx.recv_timeout(std::time::Duration::from_millis(200)) {
                Ok(line) => break line,
                Err(std::sync::mpsc::RecvTimeoutError::Timeout) if cancelled() => {
                    child.kill();
                    child.wait();
                    let _ = self.cleanup();
                    return Err(Error::cancelled());
                }
                Err(std::sync::mpsc::RecvTimeoutError::Timeout) => {}
                Err(std::sync::mpsc::RecvTimeoutError::Disconnected) => break String::new(),
            }
        };
        if line.trim().is_empty() {
            let status = child.wait();
            let _ = self.cleanup();
            return Err(Error::new(
                beezip_core::ErrorKind::Io,
                format!(
                    "the folder's background process stopped before the folder was there (exit \
                     code {})",
                    status.map_or_else(|| "unknown".to_owned(), |c| c.to_string())
                ),
            ));
        }
        match crate::Report::parse(&line) {
            Ok(crate::Report::Ready(folder)) => Ok(OpenedFolder {
                folder,
                already_open: false,
            }),
            Ok(crate::Report::Failed(e)) => {
                child.wait();
                Err(e)
            }
            Err(why) => {
                child.kill();
                child.wait();
                let _ = self.cleanup();
                Err(Error::new(beezip_core::ErrorKind::Io, why))
            }
        }
    }

    /// Starts an extracted copy of `archive` (§3.3): a new folder and its state. The caller
    /// extracts into [`Copying::path`] with its own progress, then calls [`Copying::finish`].
    ///
    /// # Errors
    /// When the folder or its state can't be made; off Windows.
    pub fn begin_copy(&self, archive: &Path) -> Result<Copying> {
        #[cfg(windows)]
        {
            let archive = std::path::absolute(archive).unwrap_or_else(|_| archive.to_path_buf());
            let id = uuid::Uuid::new_v4().simple().to_string();
            // The event first: while the copy is made, cleanup sees it as running.
            let event = crate::win::sys::CloseEvent::create(&id)?;
            let name = self.free_name(&archive);
            let folder = self.folder(&name);
            let mut state = State {
                version: crate::STATE_VERSION,
                name: name.clone(),
                archive,
                folder: folder.clone(),
                mode: FolderMode::Extracted,
                id,
                pid: std::process::id(),
                started: beezip_core::time::rfc3339(std::time::SystemTime::now()),
                ready: false,
                left_out: LeftOut::default(),
                added: Added::default(),
            };
            self.write_state(&state)?;
            let mut copying = Copying {
                folders: self.clone(),
                state: state.clone(),
                finished: false,
                _guard: Some(event),
            };
            std::fs::create_dir(&folder).map_err(|e| Error::io(folder.display(), &e))?;
            crate::win::sys::mark_not_indexed(&folder);
            state.folder = crate::win::sys::final_path(&folder);
            self.write_state(&state)?;
            copying.state = state;
            Ok(copying)
        }
        #[cfg(not(windows))]
        {
            let _ = archive;
            Err(unavailable("Extracting an archive into its folder"))
        }
    }

    /// Closes the folder `which` names ([`Folders::find`]): asks its background process to stop
    /// ([`crate::close_event`]) and waits for it, then removes the folder, its state and its
    /// spool. Files the person added go as `added` says.
    ///
    /// # Errors
    /// `NotFound` when no folder is open by that name or for that archive; `Conflict` when the
    /// person added files and `added` is `None`, so the caller can ask.
    pub fn close(&self, which: &str, added: Option<&AddedFiles>) -> Result<Closed> {
        let state = self.find(which)?.ok_or_else(|| {
            Error::new(
                beezip_core::ErrorKind::NotFound,
                format!("no archive is open as a folder by `{which}`"),
            )
        })?;
        let choice = match added {
            Some(choice) => choice.clone(),
            None => {
                let found = self.added(&state);
                if !found.is_empty() {
                    return Err(Error::new(
                        beezip_core::ErrorKind::Conflict,
                        format!(
                            "{} has {} you added or changed; say whether to keep, move or delete them",
                            state.name,
                            files(found.files)
                        ),
                    ));
                }
                // Anything added from here on is kept, never lost.
                AddedFiles::Keep
            }
        };
        leave(&state);
        if state.mode == FolderMode::Projfs && running(&state.id) {
            stop(&state);
        }
        let closed = self.remove(&state, &choice)?;
        self.forget_run_once();
        Ok(closed)
    }

    /// Removes a folder no process serves any more, as closing does once its process has
    /// stopped, and as the command line does after Ctrl+C: the folder with plain deletes (S6),
    /// its state and its spool. Files the person added go as `added` says, first. Each step is
    /// tried again for a moment while something still holds the files (`remove.rs`).
    ///
    /// # Errors
    /// `Conflict` while its background process runs. When the folder can't be removed, the
    /// error, and its state stays: the next cleanup tries again.
    pub fn remove(&self, state: &State, added: &AddedFiles) -> Result<Closed> {
        if state.mode == FolderMode::Projfs && running(&state.id) {
            return Err(Error::new(
                beezip_core::ErrorKind::Conflict,
                format!("{} is still open", state.name),
            ));
        }
        let folder = &state.folder;
        leave(state);
        let budget = self.retry_for;
        let scanned = retrying(budget, || self.scan(state))?;
        let found = summary(folder, &scanned);
        // Changed files go with the added ones, each to its own place.
        let mut items = scanned.top.clone();
        items.extend(scanned.changed.iter().map(|rel| (rel.clone(), false)));
        let dest = match added {
            _ if items.is_empty() => None,
            AddedFiles::Keep => Some(unique(&self.added_folder(&state.name))),
            AddedFiles::MoveTo(dest) => Some(dest.clone()),
            AddedFiles::Delete => None,
        };
        if let Some(dest) = &dest {
            retrying(budget, || move_items(folder, &items, dest))?;
        }
        retrying(budget, || {
            if present(folder)? {
                remove_tree(folder)?;
            }
            // A folder deleted while something still had it open stays until that closes.
            gone(folder)
        })?;
        self.remove_state(&state.name)?;
        Ok(Closed {
            name: state.name.clone(),
            path: folder.clone(),
            archive: state.archive.clone(),
            added: found,
            added_to: dest,
            in_archive: false,
            not_in_archive: None,
        })
    }

    /// What the person added, changed and renamed away in a folder no process serves.
    fn scan(&self, state: &State) -> FsResult<Found> {
        match state.mode {
            FolderMode::Projfs => projfs_scan(&state.folder, &state.added),
            FolderMode::Extracted => copy_scan(&state.folder, &self.files_list(&state.name)),
        }
    }

    /// Closes the folder `which` names and puts what the person added and changed into its
    /// archive with `put` (§3.6): its background process stops, which lets go of the archive;
    /// `put` writes the archive from the folder, which is then removed. When `put` fails or is
    /// cancelled, the files are kept as [`AddedFiles::Keep`] keeps them, and
    /// [`Closed::not_in_archive`] says why. The cleanup leaves the folder alone meanwhile.
    ///
    /// # Errors
    /// `NotFound` when no folder is open by that name or for that archive; what removing the
    /// folder failed with.
    pub fn close_into(
        &self,
        which: &str,
        put: &mut dyn FnMut(&Changes) -> Result<()>,
    ) -> Result<Closed> {
        let state = self.find(which)?.ok_or_else(|| {
            Error::new(
                beezip_core::ErrorKind::NotFound,
                format!("no archive is open as a folder by `{which}`"),
            )
        })?;
        #[cfg(windows)]
        let _lock = self.cleanup_lock();
        leave(&state);
        if state.mode == FolderMode::Projfs && running(&state.id) {
            stop(&state);
        }
        // Stopping, the process wrote what it found on disk.
        let state = self.state(&state.name).unwrap_or(state);
        let scanned = retrying(self.retry_for, || self.scan(&state))?;
        let changes = Changes {
            archive: state.archive.clone(),
            folder: state.folder.clone(),
            items: scanned
                .top
                .iter()
                .map(|(rel, _)| PathBuf::from(rel))
                .chain(scanned.changed.iter().map(PathBuf::from))
                .collect(),
            gone: scanned.gone.iter().map(PathBuf::from).collect(),
        };
        let nothing = changes.items.is_empty() && changes.gone.is_empty();
        let failed = if nothing {
            None
        } else {
            put(&changes).err().map(|e| match e.kind {
                beezip_core::ErrorKind::Cancelled => "you cancelled it".to_owned(),
                _ => e.message,
            })
        };
        let keep = if failed.is_some() {
            AddedFiles::Keep
        } else {
            AddedFiles::Delete
        };
        let mut closed = self.remove(&state, &keep)?;
        closed.in_archive = !nothing && failed.is_none();
        closed.not_in_archive = failed;
        self.forget_run_once();
        Ok(closed)
    }

    /// The cleanup's lock on this root, waited for a while: a close putting files into the
    /// archive holds it, so a cleanup starting meanwhile doesn't take the folder. `None` when
    /// another holds it still; the close goes on.
    #[cfg(windows)]
    fn cleanup_lock(&self) -> Option<crate::win::sys::CleanupLock> {
        for _ in 0..100 {
            if let Some(lock) = crate::win::sys::CleanupLock::try_take(&self.root) {
                return Some(lock);
            }
            std::thread::sleep(Duration::from_millis(100));
        }
        None
    }

    /// The same folders, giving up on a held file after `retry_for`: for tests.
    #[cfg(test)]
    fn with_retry(mut self, retry_for: Duration) -> Self {
        self.retry_for = retry_for;
        self
    }

    /// Removes the folders a crash, a sign-out or a restart left (§3.2): those whose background
    /// process has gone, and copies whose extraction never finished. Added files found in them
    /// are kept ([`AddedFiles::Keep`]). The `RunOnce` value goes once no folder is open. Another
    /// process cleaning up at the same time makes this one do nothing.
    ///
    /// # Errors
    /// When the state folder can't be listed.
    pub fn cleanup(&self) -> Result<Cleaned> {
        #[cfg(windows)]
        let Some(_lock) = crate::win::sys::CleanupLock::try_take(&self.root) else {
            return Ok(Cleaned::default());
        };
        let mut cleaned = Cleaned::default();
        for state in self.states()? {
            if self.is_open(&state) {
                continue;
            }
            match self.remove(&state, &AddedFiles::Keep) {
                Ok(closed) => {
                    cleaned.removed.push(state.name.clone());
                    cleaned.added_to.extend(closed.added_to);
                }
                Err(e) => cleaned
                    .failed
                    .push(format!("{}: {}", state.name, e.message)),
            }
        }
        self.forget_run_once();
        Ok(cleaned)
    }

    /// Removes the RunOnce value once no folder of the person's own root is open.
    fn forget_run_once(&self) {
        #[cfg(windows)]
        if self.sets_run_once()
            && !self
                .states()
                .unwrap_or_default()
                .iter()
                .any(|s| s.mode == FolderMode::Projfs && self.is_open(s))
        {
            crate::win::sys::remove_run_once();
        }
    }

    /// `Open\.state\<name>.files`: the paths an extracted copy held when it was complete, to
    /// tell the person's own files from the copy's.
    fn files_list_path(&self, name: &str) -> PathBuf {
        self.state_dir().join(format!("{name}.files"))
    }

    fn files_list(&self, name: &str) -> Listed {
        std::fs::read_to_string(self.files_list_path(name))
            .map(|text| parse_list(&text))
            .unwrap_or_default()
    }
}

/// Whether the folder whose id is `id` has its process.
fn running(id: &str) -> bool {
    #[cfg(windows)]
    {
        crate::win::sys::is_running(id)
    }
    #[cfg(not(windows))]
    {
        let _ = id;
        false
    }
}

/// Sends Explorer windows showing the folder, or a folder in it, to the archive's own folder
/// before the folder goes: Windows 10 would show "Location is not available" over them.
fn leave(state: &State) {
    #[cfg(windows)]
    if let Some(to) = state.archive.parent() {
        crate::win::explorer::send_away(&state.folder, to);
    }
    #[cfg(not(windows))]
    let _ = state;
}

/// Asks a folder's background process to stop, and waits for it: a minute, then it is ended.
fn stop(state: &State) {
    #[cfg(windows)]
    {
        use std::time::Duration;
        let process = crate::win::sys::Process::open(state.pid);
        crate::win::sys::signal_close(&state.id);
        if let Some(p) = process
            && !p.wait(Duration::from_secs(60))
        {
            p.terminate();
            p.wait(Duration::from_secs(5));
        }
        // Its event goes with it; wait for that too, briefly.
        for _ in 0..50 {
            if !running(&state.id) {
                break;
            }
            std::thread::sleep(Duration::from_millis(100));
        }
    }
    #[cfg(not(windows))]
    let _ = state;
}

/// What the person added to and changed in a ProjFS folder whose process has stopped: what
/// ProjFS says are full files and folders. Those the process last said are `changed` are the
/// archive's files the person changed; the rest are added. Of the archive's files the process
/// last said are `gone`, those nothing is at now.
fn projfs_scan(folder: &Path, last: &Added) -> FsResult<Found> {
    #[cfg(windows)]
    {
        let changed: std::collections::HashSet<String> = last
            .changed
            .iter()
            .map(|p| p.to_string_lossy().to_lowercase())
            .collect();
        let mut found = Found::default();
        for (rel, dir) in crate::win::scan::added(folder)? {
            if !dir && changed.contains(&rel.to_lowercase()) {
                found.changed.push(rel);
            } else {
                found.top.push((rel, dir));
            }
        }
        found.gone = last
            .gone
            .iter()
            .map(|p| p.to_string_lossy().into_owned())
            .filter(|rel| !found.has(rel))
            .collect();
        Ok(found)
    }
    #[cfg(not(windows))]
    {
        let _ = (folder, last);
        Ok(Found::default())
    }
}

fn files(n: u64) -> String {
    if n == 1 {
        "1 file".to_owned()
    } else {
        format!("{n} files")
    }
}

/// What the person added and changed comes to: each top-most added item, the changed files,
/// and the files among them all, counting those in added folders.
pub(crate) fn summary(folder: &Path, found: &Found) -> Added {
    fn count(dir: &Path) -> u64 {
        std::fs::read_dir(dir).map_or(0, |rd| {
            rd.flatten()
                .map(|e| match e.file_type() {
                    Ok(t) if t.is_dir() => count(&e.path()),
                    _ => 1,
                })
                .sum()
        })
    }
    let added: u64 = found
        .top
        .iter()
        .map(|(rel, dir)| if *dir { count(&folder.join(rel)) } else { 1 })
        .sum();
    Added {
        files: added + found.changed.len() as u64,
        items: found
            .top
            .iter()
            .map(|(rel, _)| PathBuf::from(rel))
            .collect(),
        changed: found.changed.iter().map(PathBuf::from).collect(),
        gone: found.gone.iter().map(PathBuf::from).collect(),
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
            added: Added::default(),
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
            _guard: None,
        });
        assert!(!f.folder("a").exists() && f.state("a").is_none());

        std::fs::create_dir(f.folder("a")).unwrap();
        f.write_state(&s).unwrap();
        std::fs::write(f.folder("a").join("x.txt"), b"x").unwrap();
        let copying = Copying {
            folders: f.clone(),
            state: s,
            finished: false,
            _guard: None,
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

    /// An extracted copy, complete, with `files` in it.
    fn copy(f: &Folders, name: &str, files: &[&str]) -> State {
        let mut s = state(f, name, &format!("/x/{name}.zip"));
        s.mode = FolderMode::Extracted;
        std::fs::create_dir_all(f.folder(name)).unwrap();
        f.write_state(&s).unwrap();
        for file in files {
            let p = f.folder(name).join(file);
            std::fs::create_dir_all(p.parent().unwrap()).unwrap();
            std::fs::write(p, b"data").unwrap();
        }
        let copying = Copying {
            folders: f.clone(),
            state: s,
            finished: false,
            _guard: None,
        };
        copying.finish(LeftOut::default()).unwrap();
        f.state(name).unwrap()
    }

    #[test]
    fn a_copy_lists_tells_added_files_apart_and_closes() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path().join("Open"));
        let s = copy(&f, "a", &["one.txt", "sub/two.txt"]);
        let listed = f.list(false).unwrap();
        assert_eq!(listed.len(), 1);
        assert_eq!(listed[0].name, "a");
        assert_eq!(listed[0].added, None);
        assert!(f.added(&s).is_empty());

        // The person adds a file beside the copy's, and a folder with two files.
        std::fs::write(f.folder("a").join("sub").join("mine.txt"), b"m").unwrap();
        std::fs::create_dir_all(f.folder("a").join("new").join("deep")).unwrap();
        std::fs::write(f.folder("a").join("new").join("1.txt"), b"1").unwrap();
        std::fs::write(f.folder("a").join("new").join("deep").join("2.txt"), b"2").unwrap();
        let added = f.list(true).unwrap()[0].added.clone().unwrap();
        assert_eq!(added.files, 3);
        assert_eq!(
            added.items,
            [PathBuf::from("new"), Path::new("sub").join("mine.txt")]
        );

        // Without a choice, closing is refused.
        let e = f.close("a", None).unwrap_err();
        assert_eq!(e.kind, beezip_core::ErrorKind::Conflict);
        assert!(e.message.contains("3 files"), "{}", e.message);

        // Kept: moved to "a (added files)", where they were.
        let closed = f.close("/x/a.zip", Some(&AddedFiles::Keep)).unwrap();
        let kept = f.added_folder("a");
        assert_eq!(closed.added_to.as_deref(), Some(kept.as_path()));
        assert_eq!(closed.added.files, 3);
        assert!(kept.join("sub").join("mine.txt").is_file());
        assert!(kept.join("new").join("deep").join("2.txt").is_file());
        assert!(!kept.join("one.txt").exists());
        assert!(!f.folder("a").exists() && f.state("a").is_none());
        assert!(!f.state_dir().join("a.files").exists());
        assert!(f.list(false).unwrap().is_empty());
        assert_eq!(
            f.close("a", None).unwrap_err().kind,
            beezip_core::ErrorKind::NotFound
        );
    }

    #[test]
    fn added_files_go_where_closing_says() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path().join("Open"));
        copy(&f, "b", &["one.txt"]);
        std::fs::write(f.folder("b").join("mine.txt"), b"m").unwrap();
        let out = dir.path().join("out");
        std::fs::create_dir_all(&out).unwrap();
        std::fs::write(out.join("mine.txt"), b"already").unwrap();
        let closed = f
            .close("b", Some(&AddedFiles::MoveTo(out.clone())))
            .unwrap();
        assert_eq!(closed.added_to.as_deref(), Some(out.as_path()));
        assert_eq!(std::fs::read(out.join("mine (2).txt")).unwrap(), b"m");
        assert_eq!(std::fs::read(out.join("mine.txt")).unwrap(), b"already");

        copy(&f, "c", &["one.txt"]);
        std::fs::write(f.folder("c").join("mine.txt"), b"m").unwrap();
        let closed = f.close("c", Some(&AddedFiles::Delete)).unwrap();
        assert_eq!(closed.added.files, 1);
        assert_eq!(closed.added_to, None);
        assert!(!f.folder("c").exists());
        assert!(!f.added_folder("c").exists());
    }

    /// A ProjFS folder whose process has gone is removed by cleanup; a complete copy stays.
    #[test]
    fn cleanup_removes_what_nothing_serves() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path().join("Open"));
        let stale = state(&f, "gone", "/x/gone.zip");
        f.write_state(&stale).unwrap();
        std::fs::create_dir_all(f.folder("gone").join("sub")).unwrap();
        std::fs::write(f.folder("gone").join("sub").join("f"), b"f").unwrap();
        std::fs::write(f.spool_file("gone"), b"spool").unwrap();
        copy(&f, "kept", &["one.txt"]);
        let mut half = state(&f, "half", "/x/half.zip");
        half.mode = FolderMode::Extracted;
        half.ready = false;
        f.write_state(&half).unwrap();
        std::fs::create_dir_all(f.folder("half")).unwrap();

        assert_eq!(
            f.list(false)
                .unwrap()
                .iter()
                .map(|o| o.name.as_str())
                .collect::<Vec<_>>(),
            ["kept"]
        );
        let cleaned = f.cleanup().unwrap();
        assert_eq!(cleaned.removed, ["gone", "half"]);
        assert!(cleaned.failed.is_empty(), "{:?}", cleaned.failed);
        assert!(!f.folder("gone").exists() && !f.spool_file("gone").exists());
        assert!(!f.folder("half").exists() && f.state("half").is_none());
        assert!(f.folder("kept").exists() && f.state("kept").is_some());
        assert!(f.cleanup().unwrap().removed.is_empty());
    }

    /// A folder that can't be removed keeps its state, so the next cleanup tries again, and the
    /// cleanup says why; once it can be removed, it goes. A state whose folder has gone goes.
    #[test]
    fn a_folder_that_cant_be_removed_keeps_its_state() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path().join("Open")).with_retry(Duration::from_millis(200));
        // A copy whose extraction never finished: nothing in it is the person's, so all of it
        // goes. (A ProjFS folder's added files are asked of ProjFS, which this one isn't.)
        let mut stale = state(&f, "held", "/x/held.zip");
        stale.mode = FolderMode::Extracted;
        stale.ready = false;
        f.write_state(&stale).unwrap();
        std::fs::create_dir_all(f.folder("held").join("sub")).unwrap();
        let file = f.folder("held").join("sub").join("f");
        std::fs::write(&file, b"f").unwrap();
        let vanished = state(&f, "vanished", "/x/vanished.zip");
        f.write_state(&vanished).unwrap();

        crate::remove::HELD.with(|h| *h.borrow_mut() = Some(file.clone()));
        let cleaned = f.cleanup().unwrap();
        assert_eq!(cleaned.removed, ["vanished"]);
        assert_eq!(cleaned.failed.len(), 1, "{:?}", cleaned.failed);
        assert!(
            cleaned.failed[0].starts_with("held: "),
            "{:?}",
            cleaned.failed
        );
        assert!(file.exists());
        assert_eq!(f.state("held"), Some(stale.clone()));
        assert_eq!(f.state("vanished"), None);
        // Closing fails the same way, and keeps the state too.
        assert!(f.close("held", Some(&AddedFiles::Delete)).is_err());
        assert_eq!(f.state("held"), Some(stale));

        crate::remove::HELD.with(|h| *h.borrow_mut() = None);
        let cleaned = f.cleanup().unwrap();
        assert_eq!(cleaned.removed, ["held"]);
        assert!(cleaned.failed.is_empty());
        assert!(!f.folder("held").exists() && f.state("held").is_none());
    }
    /// A copy's file the person wrote over counts as theirs, as an archive file replaced in a
    /// ProjFS folder does: listed as changed, asked about at Close, carried out when kept.
    #[test]
    fn a_copys_changed_files_are_the_persons() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path().join("Open"));
        let s = copy(&f, "d", &["one.txt", "sub/two.txt"]);
        assert!(f.added(&s).is_empty());
        // A different length, then the same length at another time.
        std::fs::write(f.folder("d").join("one.txt"), b"mine, longer").unwrap();
        let two = f.folder("d").join("sub").join("two.txt");
        std::fs::write(&two, b"mine").unwrap();
        let file = std::fs::File::options().write(true).open(&two).unwrap();
        file.set_modified(std::time::UNIX_EPOCH + Duration::from_secs(1_000_000))
            .unwrap();
        drop(file);
        let added = f.added(&s);
        assert_eq!(added.files, 2);
        assert!(added.items.is_empty());
        assert_eq!(
            added.changed,
            [PathBuf::from("one.txt"), Path::new("sub").join("two.txt")]
        );
        let e = f.close("d", None).unwrap_err();
        assert_eq!(e.kind, beezip_core::ErrorKind::Conflict);
        let closed = f.close("d", Some(&AddedFiles::Keep)).unwrap();
        let kept = closed.added_to.unwrap();
        assert_eq!(
            std::fs::read(kept.join("one.txt")).unwrap(),
            b"mine, longer"
        );
        assert_eq!(
            std::fs::read(kept.join("sub").join("two.txt")).unwrap(),
            b"mine"
        );
        assert!(!f.folder("d").exists());
    }

    /// Closing into the archive hands the edit what changed, the copy's renamed and deleted
    /// files too (a copy can't tell those apart), and the folder goes once it's in; when the
    /// edit fails, the files are kept as Keep keeps them, and the close says why.
    #[test]
    fn a_folders_changes_go_into_its_archive_or_are_kept() {
        let dir = tempfile::tempdir().unwrap();
        let f = Folders::at(dir.path().join("Open"));
        let files = ["one.txt", "three.txt", "sub/two.txt", "old/x.txt"];
        let s = copy(&f, "e", &files);
        let folder = f.folder("e");
        std::fs::write(folder.join("one.txt"), b"mine, longer").unwrap();
        std::fs::write(folder.join("sub").join("mine.txt"), b"m").unwrap();
        std::fs::rename(folder.join("three.txt"), folder.join("3.txt")).unwrap();
        std::fs::remove_dir_all(folder.join("old")).unwrap();
        let added = f.added(&s);
        assert_eq!(added.files, 3, "3.txt, sub/mine.txt and one.txt");
        assert_eq!(
            added.gone,
            [PathBuf::from("old"), PathBuf::from("three.txt")]
        );

        let mut handed = None;
        let closed = f
            .close_into("e", &mut |c| {
                handed = Some(c.clone());
                Ok(())
            })
            .unwrap();
        let c = handed.unwrap();
        assert_eq!(c.archive, PathBuf::from("/x/e.zip"));
        assert_eq!(c.folder, folder);
        assert_eq!(
            c.items,
            [
                PathBuf::from("3.txt"),
                Path::new("sub").join("mine.txt"),
                PathBuf::from("one.txt")
            ]
        );
        assert_eq!(c.gone, [PathBuf::from("old"), PathBuf::from("three.txt")]);
        assert!(closed.in_archive);
        assert_eq!((closed.added_to, closed.not_in_archive), (None, None));
        assert_eq!(closed.added.files, 3);
        assert!(!folder.exists() && f.state("e").is_none());
        assert!(!f.added_folder("e").exists());

        // The edit fails: kept, and why.
        copy(&f, "g", &["one.txt"]);
        std::fs::write(f.folder("g").join("mine.txt"), b"m").unwrap();
        let closed = f
            .close_into("g", &mut |_| {
                Err(Error::new(
                    beezip_core::ErrorKind::UnsupportedOperation,
                    "g.rar can't be changed",
                ))
            })
            .unwrap();
        assert!(!closed.in_archive);
        assert_eq!(
            closed.not_in_archive.as_deref(),
            Some("g.rar can't be changed")
        );
        let kept = closed.added_to.unwrap();
        assert_eq!(std::fs::read(kept.join("mine.txt")).unwrap(), b"m");
        assert!(!f.folder("g").exists());

        // Nothing changed: nothing to put, and the folder just goes.
        copy(&f, "h", &["one.txt"]);
        let closed = f
            .close_into("h", &mut |_| panic!("nothing to put"))
            .unwrap();
        assert!(!closed.in_archive && closed.not_in_archive.is_none());
        assert!(!f.folder("h").exists());
    }
}
