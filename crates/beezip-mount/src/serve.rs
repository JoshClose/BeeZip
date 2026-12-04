//! The background process's work, `beezip mount ARCHIVE` (docs/M18.md §3.2, §3.4–§3.6, §3.8):
//! a ProjFS provider for one folder, until the folder is closed.

use std::path::PathBuf;

use beezip_core::Result;

#[cfg(not(windows))]
use crate::unavailable;
use crate::{Folders, State, WayIn};

/// What [`serve`] shows, and where.
#[derive(Debug, Clone)]
pub struct Serve {
    pub folders: Folders,
    /// The archive; the first part of a volume set. It is held open for reading only, without
    /// write sharing, while the folder is open (§3.2).
    pub archive: PathBuf,
    /// What opens it, for an encrypted archive: from the opener's [`crate::WayIn`] line, or from
    /// the command line's prompt.
    pub way_in: WayIn,
    /// Open Explorer on the folder once it is there (`--open`).
    pub explorer: bool,
}

/// Shows `serve.archive` as a folder until its close event is set ([`crate::close_event`], by
/// [`Folders::close`] or [`request_close`]): picks the folder's name, writes its state, makes the
/// folder, starts ProjFS on it, and calls `ready` once programs can use it (the command line
/// prints the folder; `--background` writes its [`crate::Report`]).
///
/// It refuses deletes of the archive's files (antimalware's let through, §3.8), lets the person
/// save them (theirs from then on) and add files of their own (§3.6), decodes a solid archive once
/// into its spool, and keeps the files read within the disk budget (§3.5).
///
/// When it returns, ProjFS has stopped and the folder is still there: whoever closes it
/// removes it ([`Folders::remove`]). Returns the folder's state.
///
/// # Errors
/// When the archive can't be opened, or ProjFS can't start; the folder and state are removed
/// then. `BackendUnavailable` when ProjFS is off.
pub fn serve(serve: Serve, ready: impl FnOnce(&State)) -> Result<State> {
    #[cfg(windows)]
    {
        crate::win::provider::run(serve, ready)
    }
    #[cfg(not(windows))]
    {
        let _ = (serve, ready);
        Err(unavailable("Showing an archive as a folder"))
    }
}

/// Asks the folder whose [`State::id`] is `id` to close, by setting its close event. Returns
/// whether its process was running (the event existed). The command line's Ctrl+C does this
/// for the folder it serves.
///
/// # Errors
/// Off Windows.
pub fn request_close(id: &str) -> Result<bool> {
    #[cfg(windows)]
    {
        Ok(crate::win::sys::signal_close(id))
    }
    #[cfg(not(windows))]
    {
        let _ = id;
        Err(unavailable("Closing a folder"))
    }
}
