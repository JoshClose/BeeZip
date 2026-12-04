//! What the person added to a ProjFS folder, found on disk once its background process has
//! stopped: with no provider running, only what is on disk shows (S6), and ProjFS says which
//! items are full files and folders rather than placeholders of the archive's.

use std::path::Path;

use windows_sys::Win32::Storage::ProjectedFileSystem::{
    PRJ_FILE_STATE_FULL, PRJ_FILE_STATE_TOMBSTONE,
};

use super::prj;
use crate::remove::{FsError, FsResult, present};

/// The added items in `folder`, top-most, relative, each with whether it is a folder. Empty
/// when ProjFS can't be asked, or the folder isn't there. A folder that can't be listed is an
/// error: guessing "nothing added" there would delete the person's files with the rest.
pub(crate) fn added(folder: &Path) -> FsResult<Vec<(String, bool)>> {
    let mut out = Vec::new();
    if prj::load().is_ok() && present(folder)? {
        walk(folder, "", &mut out)?;
    }
    Ok(out)
}

fn walk(dir: &Path, rel: &str, out: &mut Vec<(String, bool)>) -> FsResult<()> {
    let list = std::fs::read_dir(dir)
        .and_then(Iterator::collect::<std::io::Result<Vec<_>>>)
        .map_err(|e| FsError::new(dir, e))?;
    for entry in list {
        let path = entry.path();
        let name = entry.file_name().to_string_lossy().into_owned();
        let rel_path = if rel.is_empty() {
            name
        } else {
            format!(r"{rel}\{name}")
        };
        let is_dir = entry
            .file_type()
            .is_ok_and(|t| t.is_dir() && !t.is_symlink());
        let state = prj::on_disk_state(&path).unwrap_or(0);
        if state & PRJ_FILE_STATE_TOMBSTONE != 0 {
            continue;
        }
        if state & PRJ_FILE_STATE_FULL != 0 {
            out.push((rel_path, is_dir));
        } else if is_dir {
            walk(&path, &rel_path, out)?;
        }
    }
    Ok(())
}
