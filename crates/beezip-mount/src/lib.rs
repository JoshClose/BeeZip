//! Open an archive as a folder (docs/M18.md). Windows' Projected File System (ProjFS) shows an
//! archive as an ordinary folder, `%LOCALAPPDATA%\BeeZip\Open\<name>`, and asks BeeZip for a
//! file's bytes when a program first reads it.
//!
//! - [`Folders`]: the folder root and what is in it. It opens a folder (a background process
//!   per folder, `beezip.exe mount --background`, or an extracted copy when ProjFS is off),
//!   lists the open ones, closes one, and removes what a crash, a sign-out or a restart left.
//! - [`State`]: the state file beside each folder, `Open\.state\<name>.json`.
//! - [`status`] and [`enable`]: whether ProjFS is on here, and turning it on (one UAC prompt).
//! - [`serve`]: the background process itself, which `beezip mount` runs until the folder
//!   closes.
//! - [`WayIn`] and [`Report`]: what the process that opens a folder and its background process
//!   say to each other, on the background process's stdin and stdout. An encrypted archive's
//!   way in goes this way, never on a command line (§3.7).
//!
//! `ProjectedFSLib.dll` is loaded at run time, so a program using this crate starts where ProjFS
//! is off (§2, S2). Windows only: elsewhere the paths, the state files and the hand-over format
//! work, and everything else fails with `UnsupportedOperation`.

pub mod budget;
mod folders;
mod handover;
mod projfs;
mod remove;
pub mod rules;
mod serve;
pub mod spool;
mod state;
pub mod tree;
#[cfg(windows)]
#[allow(unsafe_code)]
mod win;

pub use folders::{
    Added, AddedFiles, Changes, Cleaned, Closed, Copying, Folders, OpenFolder, OpenRequest,
    OpenedFolder,
};
pub use handover::{Kept, Report, WayIn};
pub use projfs::{EnableOutcome, ProjFs, Status, enable, status};
pub use serve::{Serve, request_close, serve};
pub use state::{FolderMode, LeftOut, STATE_VERSION, State};

#[cfg(not(windows))]
use beezip_core::{Error, ErrorKind};

/// `BEEZIP_OPEN_ROOT`: in a debug build, the folder root instead of `%LOCALAPPDATA%\BeeZip\Open`,
/// so tests and development runs never touch the real one. Release builds ignore it.
pub const ROOT_ENV: &str = "BEEZIP_OPEN_ROOT";

/// The folder in the root that holds the state files and the solid archives' spools.
pub const STATE_DIR: &str = ".state";

/// What `<name>`'s added files are moved to when they are kept: `Open\<name> (added files)`.
pub const ADDED_SUFFIX: &str = " (added files)";

/// The HKCU `RunOnce` value that runs `beezip.exe mount --cleanup` at the next sign-in, while any
/// folder is open (§3.2). Only the real root sets it.
pub const RUN_ONCE_VALUE: &str = "BeeZip open folders";

/// The Microsoft Store package's family: a process with this package identity is the Store
/// copy, whose sign-in cleanup runs its alias. `beezip_commands::shell::store::FAMILY`, which a
/// test there keeps the same; this crate can't use that one.
pub const STORE_FAMILY: &str = "CloseConsultingInc.BeeZip_x5m1y1n6e4ce4";

/// The named event that asks a folder's background process to close: `Local\BeeZip-close-<id>`,
/// `id` being [`State::id`]. It exists while the process runs, so it also says whether it does.
pub fn close_event(id: &str) -> String {
    format!(r"Local\BeeZip-close-{id}")
}

/// What a part needing Windows fails with elsewhere.
#[cfg(not(windows))]
pub(crate) fn unavailable(what: &str) -> Error {
    Error::new(
        ErrorKind::UnsupportedOperation,
        format!("{what} needs Windows: archives open as folders only there"),
    )
}

/// Opens Explorer on `folder`; nothing off Windows.
pub fn open_in_explorer(folder: &std::path::Path) {
    #[cfg(windows)]
    win::sys::open_explorer(folder);
    #[cfg(not(windows))]
    let _ = folder;
}

/// The argument that has the app clean up and exit before any window: what the sign-in
/// cleanup's RunOnce value runs, so no console opens then (§3.2).
pub const CLEANUP_ARG: &str = "--cleanup-open-folders";

/// The sign-in cleanup, run by the app given [`CLEANUP_ARG`]: removes the folders a restart or
/// a sign-out left, in the person's own root.
pub fn cleanup_at_sign_in() {
    if let Ok(folders) = Folders::user() {
        let _ = folders.cleanup();
    }
}

/// The cleanup a front end runs when it starts (§3.2): folders a crash, a sign-out or a
/// restart left are removed. A debug build cleans only a `BEEZIP_OPEN_ROOT`, so tests never
/// touch the person's own folders. Gives what it did, for the app to say; `None` when there was
/// nothing to clean or it couldn't.
pub fn cleanup_at_start() -> Option<Cleaned> {
    if cfg!(debug_assertions) && std::env::var_os(ROOT_ENV).is_none_or(|r| r.is_empty()) {
        return None;
    }
    let folders = Folders::user().ok()?;
    if !folders.state_dir().exists() {
        return None;
    }
    folders.cleanup().ok()
}
