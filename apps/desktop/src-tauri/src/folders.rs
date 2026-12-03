//! Archives open as folders (docs/M18.md), the app's side in Rust: the cleanup when BeeZip
//! starts (§3.2), whose result the main window's page hears about, and Explorer on an open
//! folder for the start view's Open and a job window's "Open folder".

use beezip_commands::{
    CmdError,
    mount::{self, Cleaned},
};
use tauri::{AppHandle, Emitter, Manager};

use crate::open::{Delivered, MAIN, Pending, trace};

/// The event the main window's page gets when the cleanup removed folders or kept files the
/// person had added to them.
pub const FOLDERS_CLEANED: &str = "folders-cleaned";

/// Removes, on a thread of its own so starting isn't slowed, the folders a crash, a sign-out or
/// a restart left (§3.2): when the app starts, a job window's process included. What it did
/// goes to the main window's page now, or when it next listens. Windows only.
pub fn clean_up(app: &AppHandle) {
    if !cfg!(windows) {
        return;
    }
    let app = app.clone();
    std::thread::spawn(move || {
        if let Some(cleaned) = mount::cleanup_at_start() {
            tell(&app, cleaned);
        }
    });
}

/// Hands what the cleanup did to the page, when it did anything the page shows: folders gone
/// from its list, added files moved.
fn tell(app: &AppHandle, cleaned: Cleaned) {
    if !worth_telling(&cleaned) {
        return;
    }
    let delivered = app.state::<Pending>().deliver_cleaned(cleaned, |cleaned| {
        let _ = app.emit_to(MAIN, FOLDERS_CLEANED, cleaned);
    });
    trace(|| match delivered {
        Delivered::Sent => "the folders cleaned up: sent to the page".into(),
        Delivered::Kept => "the folders cleaned up: kept until the page listens".into(),
    });
}

/// Whether the page has anything to show for a cleanup.
pub fn worth_telling(cleaned: &Cleaned) -> bool {
    !cleaned.removed.is_empty() || !cleaned.added_to.is_empty()
}

/// Opens Explorer on a folder an archive is open as (§3.1): its name, its path or its archive's
/// path, as `folder.close` takes it. Only an open folder: anything else is `NotFound`, so the
/// page can't open Explorer anywhere else.
#[tauri::command]
pub fn cmd_show_folder(folder: String) -> Result<(), CmdError> {
    let folders = mount::Folders::user()?;
    let state = folders
        .find(&folder)?
        .filter(|s| folders.is_open(s))
        .ok_or_else(|| {
            CmdError::not_found(format!("no archive is open as the folder `{folder}`"))
        })?;
    mount::open_in_explorer(&state.folder);
    Ok(())
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    #[test]
    fn only_a_cleanup_that_changed_the_list_is_told() {
        assert!(!worth_telling(&Cleaned::default()));
        let failed = Cleaned {
            failed: vec!["photos: in use".into()],
            ..Cleaned::default()
        };
        assert!(!worth_telling(&failed));
        let removed = Cleaned {
            removed: vec!["photos".into()],
            ..Cleaned::default()
        };
        assert!(worth_telling(&removed));
        let kept = Cleaned {
            added_to: vec![r"C:\Open\photos (added files)".into()],
            ..Cleaned::default()
        };
        assert!(worth_telling(&kept));
    }
}
