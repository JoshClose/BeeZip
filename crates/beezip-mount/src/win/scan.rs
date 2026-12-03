//! What the person added to a ProjFS folder, found on disk once its background process has
//! stopped: with no provider running, only what is on disk shows (S6), and ProjFS says which
//! items are full files and folders rather than placeholders of the archive's.

use std::path::Path;

use windows_sys::Win32::Storage::ProjectedFileSystem::{
    PRJ_FILE_STATE_FULL, PRJ_FILE_STATE_TOMBSTONE,
};

use super::prj;

/// The added items in `folder`, top-most, relative, each with whether it is a folder. Empty
/// when ProjFS can't be asked.
pub(crate) fn added(folder: &Path) -> Vec<(String, bool)> {
    let mut out = Vec::new();
    if prj::load().is_ok() {
        walk(folder, "", &mut out);
    }
    out
}

fn walk(dir: &Path, rel: &str, out: &mut Vec<(String, bool)>) {
    let Ok(rd) = std::fs::read_dir(dir) else {
        return;
    };
    for entry in rd.flatten() {
        let path = entry.path();
        let name = entry.file_name().to_string_lossy().into_owned();
        let rel_path = if rel.is_empty() {
            name
        } else {
            format!(r"{rel}\{name}")
        };
        let is_dir = entry.file_type().is_ok_and(|t| t.is_dir());
        let state = prj::on_disk_state(&path).unwrap_or(0);
        if state & PRJ_FILE_STATE_TOMBSTONE != 0 {
            continue;
        }
        if state & PRJ_FILE_STATE_FULL != 0 {
            out.push((rel_path, is_dir));
        } else if is_dir {
            walk(&path, &rel_path, out);
        }
    }
}
