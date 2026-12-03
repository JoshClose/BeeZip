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

mod folders;
mod handover;
mod projfs;
mod serve;
mod state;

pub use folders::{
    Added, AddedFiles, Cleaned, Closed, Copying, Folders, OpenFolder, OpenRequest, OpenedFolder,
};
pub use handover::{Kept, Report, WayIn};
pub use projfs::{EnableOutcome, ProjFs, Status, enable, status};
pub use serve::{Serve, request_close, serve};
pub use state::{FolderMode, LeftOut, STATE_VERSION, State};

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

/// The named event that asks a folder's background process to close: `Local\BeeZip-close-<id>`,
/// `id` being [`State::id`]. It exists while the process runs, so it also says whether it does.
pub fn close_event(id: &str) -> String {
    format!(r"Local\BeeZip-close-{id}")
}

/// What a part that isn't built yet fails with (docs/M18.md §7: PR 1 settles the shapes first).
/// Off Windows, what nothing there can do.
pub(crate) fn unavailable(what: &str) -> Error {
    if cfg!(windows) {
        Error::new(
            ErrorKind::UnsupportedOperation,
            format!("{what} is not built yet (docs/M18.md)"),
        )
    } else {
        Error::new(
            ErrorKind::UnsupportedOperation,
            format!("{what} needs Windows: archives open as folders only there"),
        )
    }
}
