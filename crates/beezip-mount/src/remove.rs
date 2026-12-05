//! Removing a folder from disk, and moving what the person added out of it first (docs/M18.md
//! §3.2, §3.6).
//!
//! Right after a folder's background process has ended, its files can still be held for a
//! moment: by the process as Windows tears it down, or by antivirus scanning what it read (the
//! spike saw sharing violations that went within a minute). Every step is retried while it
//! fails that way, for a short while; a folder that is still there after that is reported, and
//! its state file stays, so the next cleanup tries again. A folder's state is never dropped
//! while the folder is on disk: cleanup only ever finds folders through their state files.

use std::{
    collections::{HashMap, HashSet},
    io,
    path::{Path, PathBuf},
    time::{Duration, Instant},
};

use beezip_core::Error;

/// An I/O error, with the path it is about.
#[derive(Debug)]
pub(crate) struct FsError {
    pub(crate) path: PathBuf,
    pub(crate) err: io::Error,
}

impl FsError {
    pub(crate) fn new(path: &Path, err: io::Error) -> Self {
        Self {
            path: path.to_path_buf(),
            err,
        }
    }

    /// Something still holds the file, or ProjFS hasn't let go of the folder yet: worth trying
    /// again in a moment.
    pub(crate) fn passing(&self) -> bool {
        matches!(
            self.err.kind(),
            io::ErrorKind::PermissionDenied
                | io::ErrorKind::ResourceBusy
                | io::ErrorKind::DirectoryNotEmpty
        ) || matches!(
            self.err.raw_os_error(),
            // Sharing and lock violations; a folder not empty yet, its last entries still being
            // deleted; ProjFS's "virtualization unavailable" and "provider unknown" while the
            // instance goes.
            Some(32 | 33 | 145 | 369 | 372)
        )
    }
}

impl From<FsError> for Error {
    fn from(e: FsError) -> Self {
        Error::io(e.path.display(), &e.err)
    }
}

pub(crate) type FsResult<T> = std::result::Result<T, FsError>;

/// Runs `step` until it works, or fails in a way that doesn't pass, or `budget` has gone; the
/// waits between tries double from 50 ms up to half a second.
pub(crate) fn retrying<T>(budget: Duration, mut step: impl FnMut() -> FsResult<T>) -> FsResult<T> {
    let start = Instant::now();
    let mut wait = Duration::from_millis(50);
    loop {
        match step() {
            Err(e) if e.passing() && start.elapsed() + wait <= budget => {
                std::thread::sleep(wait);
                wait = (wait * 2).min(Duration::from_millis(500));
            }
            result => return result,
        }
    }
}

/// Whether `path` is there. A link or a ProjFS folder is asked about itself, never what it
/// points to; any answer but "not found" means it is there.
pub(crate) fn present(path: &Path) -> FsResult<bool> {
    match std::fs::symlink_metadata(path) {
        Ok(_) => Ok(true),
        Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(false),
        Err(e) => Err(FsError::new(path, e)),
    }
}

/// Fails when `path` is there; "there" meaning anything but "not found", as [`present`].
pub(crate) fn gone(path: &Path) -> FsResult<()> {
    if present(path)? {
        Err(FsError::new(
            path,
            io::Error::new(io::ErrorKind::ResourceBusy, "it is still there"),
        ))
    } else {
        Ok(())
    }
}

fn entries(dir: &Path) -> FsResult<Vec<std::fs::DirEntry>> {
    std::fs::read_dir(dir)
        .and_then(Iterator::collect)
        .map_err(|e| FsError::new(dir, e))
}

fn join_rel(rel: &str, name: &str) -> String {
    if rel.is_empty() {
        name.to_owned()
    } else {
        format!("{rel}{}{name}", std::path::MAIN_SEPARATOR)
    }
}

/// What a copy held when it was complete: each path, folded, with a file's length and
/// modification time (`None` for a folder, and for lists written before they were kept).
pub(crate) type Listed = HashMap<String, Option<(u64, u128)>>;

/// What a scan found: the added items, top-most, relative, each with whether it is a folder;
/// the archive's (or the copy's) files the person changed, relative; and the archive's files
/// and folders no longer in the folder, relative (§3.6).
#[derive(Debug, Default, Clone, PartialEq, Eq)]
pub(crate) struct Found {
    pub(crate) top: Vec<(String, bool)>,
    pub(crate) changed: Vec<String>,
    pub(crate) gone: Vec<String>,
}

#[cfg(windows)]
impl Found {
    /// Whether something is at `rel` now: an added item, inside one, or a changed file.
    pub(crate) fn has(&self, rel: &str) -> bool {
        let k = fold(rel);
        self.changed.iter().any(|c| fold(c) == k)
            || self.top.iter().any(|(t, _)| {
                let t = fold(t);
                k == t || k.starts_with(&format!("{t}\\"))
            })
    }
}

#[cfg(windows)]
/// A relative path as scans compare them: `\`-separated, folded.
fn fold(rel: &str) -> String {
    rel.replace('/', "\\").trim_matches('\\').to_lowercase()
}

/// A file's length and modification time, as a copy's list keeps them.
pub(crate) fn stamp(meta: &std::fs::Metadata) -> (u64, u128) {
    let modified = meta
        .modified()
        .ok()
        .and_then(|t| t.duration_since(std::time::UNIX_EPOCH).ok())
        .map_or(0, |d| d.as_nanos());
    (meta.len(), modified)
}

/// What an extracted copy holds that it didn't when it was complete (`listed`): new items,
/// top-most, and its files whose length or time changed; and what it held then and doesn't
/// now, top-most, folded (a copy can't tell a rename from a delete). A copy with no list was
/// never complete: nothing in it is known to be the person's.
pub(crate) fn copy_scan(folder: &Path, listed: &Listed) -> FsResult<Found> {
    fn walk(
        dir: &Path,
        rel: &str,
        listed: &Listed,
        found: &mut Found,
        seen: &mut HashSet<String>,
    ) -> FsResult<()> {
        for entry in entries(dir)? {
            let rel_path = join_rel(rel, &entry.file_name().to_string_lossy());
            let is_dir = entry
                .file_type()
                .is_ok_and(|t| t.is_dir() && !t.is_symlink());
            seen.insert(rel_path.to_lowercase());
            match listed.get(&rel_path.to_lowercase()) {
                None => found.top.push((rel_path, is_dir)),
                Some(_) if is_dir => walk(&entry.path(), &rel_path, listed, found, seen)?,
                Some(Some(was)) => {
                    let meta = entry
                        .metadata()
                        .map_err(|e| FsError::new(&entry.path(), e))?;
                    if stamp(&meta) != *was {
                        found.changed.push(rel_path);
                    }
                }
                Some(None) => {}
            }
        }
        Ok(())
    }
    let mut found = Found::default();
    if !listed.is_empty() && present(folder)? {
        let mut seen = HashSet::new();
        walk(folder, "", listed, &mut found, &mut seen)?;
        let missing: HashSet<&String> = listed.keys().filter(|k| !seen.contains(*k)).collect();
        let sep = std::path::MAIN_SEPARATOR;
        found.gone = missing
            .iter()
            .filter(|k| {
                // Top-most: no missing folder above it.
                !k.match_indices(sep)
                    .any(|(i, _)| missing.contains(&k[..i].to_owned()))
            })
            .map(|k| (*k).clone())
            .collect();
    }
    found.top.sort();
    found.changed.sort();
    found.gone.sort();
    Ok(found)
}

/// The lines of a copy's list: every path in `folder`, relative and folded; a file's with its
/// length and modification time, tab-separated.
pub(crate) fn list_lines(folder: &Path) -> Vec<String> {
    fn walk(dir: &Path, rel: &str, out: &mut Vec<String>) {
        let Ok(rd) = std::fs::read_dir(dir) else {
            return;
        };
        for entry in rd.flatten() {
            let rel_path = join_rel(rel, &entry.file_name().to_string_lossy());
            let folded = rel_path.to_lowercase();
            match entry.metadata() {
                Ok(meta) if meta.is_dir() => {
                    out.push(folded);
                    walk(&entry.path(), &rel_path, out);
                }
                Ok(meta) => {
                    let (len, modified) = stamp(&meta);
                    out.push(format!("{folded}\t{len}\t{modified}"));
                }
                Err(_) => out.push(folded),
            }
        }
    }
    let mut out = Vec::new();
    walk(folder, "", &mut out);
    out.sort();
    out
}

/// A copy's list, as [`list_lines`] wrote it.
pub(crate) fn parse_list(text: &str) -> Listed {
    text.lines()
        .filter(|l| !l.is_empty())
        .map(|line| {
            let mut parts = line.split('\t');
            let path = parts.next().unwrap_or_default().to_owned();
            let stamp = match (parts.next(), parts.next()) {
                (Some(len), Some(modified)) => len.parse().ok().zip(modified.parse().ok()),
                _ => None,
            };
            (path, stamp)
        })
        .collect()
}

/// `path`, or `path (2)`, `path (3)`… for the first that isn't there; an extension stays last.
pub(crate) fn unique(path: &Path) -> PathBuf {
    if !path.exists() {
        return path.to_path_buf();
    }
    let dir = path.parent().unwrap_or(Path::new(""));
    let name = path
        .file_name()
        .map(|n| n.to_string_lossy().into_owned())
        .unwrap_or_default();
    let (stem, ext) = match name.rfind('.') {
        Some(dot) if dot > 0 && !path.is_dir() => (&name[..dot], &name[dot..]),
        _ => (name.as_str(), ""),
    };
    (2u32..)
        .map(|n| dir.join(format!("{stem} ({n}){ext}")))
        .find(|p| !p.exists())
        .unwrap_or_else(|| path.to_path_buf())
}

/// Moves each of `items` (relative to `from`) to the same place under `to`: renamed when it
/// can be, else copied and deleted. One already moved, by an earlier try, is skipped; a name
/// already at the destination gets ` (2)`.
pub(crate) fn move_items(from: &Path, items: &[(String, bool)], to: &Path) -> FsResult<()> {
    for (rel, _) in items {
        let src = from.join(rel);
        if !present(&src)? {
            continue;
        }
        let dst = to.join(rel);
        if let Some(parent) = dst.parent() {
            std::fs::create_dir_all(parent).map_err(|e| FsError::new(parent, e))?;
        }
        let dst = unique(&dst);
        if std::fs::rename(&src, &dst).is_err() {
            copy_all(&src, &dst)?;
            remove_any(&src)?;
        }
    }
    Ok(())
}

fn copy_all(src: &Path, dst: &Path) -> FsResult<()> {
    let meta = std::fs::symlink_metadata(src).map_err(|e| FsError::new(src, e))?;
    if meta.is_dir() {
        std::fs::create_dir_all(dst).map_err(|e| FsError::new(dst, e))?;
        for entry in entries(src)? {
            copy_all(&entry.path(), &dst.join(entry.file_name()))?;
        }
    } else {
        std::fs::copy(src, dst).map_err(|e| FsError::new(dst, e))?;
    }
    Ok(())
}

fn remove_any(path: &Path) -> FsResult<()> {
    if std::fs::symlink_metadata(path).is_ok_and(|m| m.is_dir()) {
        remove_tree(path)
    } else {
        remove_file(path)
    }
}

#[cfg(test)]
thread_local! {
    /// A file whose delete fails as if something held it: the tests' way to see a removal
    /// that doesn't finish.
    pub(crate) static HELD: std::cell::RefCell<Option<PathBuf>> =
        const { std::cell::RefCell::new(None) };
}

fn remove_file(path: &Path) -> FsResult<()> {
    #[cfg(test)]
    if HELD.with(|h| h.borrow().as_deref() == Some(path)) {
        return Err(FsError::new(
            path,
            io::Error::new(io::ErrorKind::PermissionDenied, "held by the test"),
        ));
    }
    match std::fs::remove_file(path) {
        Ok(()) => Ok(()),
        Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(()),
        Err(e) if e.kind() == io::ErrorKind::PermissionDenied => {
            // Read-only: cleared, as `del /f` does. Held: it fails again, and is retried.
            let cleared = std::fs::metadata(path).and_then(|m| {
                let mut perm = m.permissions();
                #[allow(clippy::permissions_set_readonly_false)]
                perm.set_readonly(false);
                std::fs::set_permissions(path, perm)
            });
            match cleared.and_then(|()| std::fs::remove_file(path)) {
                Ok(()) => Ok(()),
                Err(e2) if e2.kind() == io::ErrorKind::NotFound => Ok(()),
                Err(_) => Err(FsError::new(path, e)),
            }
        }
        Err(e) => Err(FsError::new(path, e)),
    }
}

/// Removes `dir` and everything in it with plain deletes, what `rmdir /s` does: with no
/// provider running, that removes a ProjFS folder too (S6). Never follows a link out. What
/// another try removed already is fine; it goes on past an item it can't remove, and fails
/// with the first such item's error.
pub(crate) fn remove_tree(dir: &Path) -> FsResult<()> {
    let list = match std::fs::read_dir(dir).and_then(Iterator::collect::<io::Result<Vec<_>>>) {
        Ok(list) => list,
        Err(e) if e.kind() == io::ErrorKind::NotFound => return Ok(()),
        Err(e) => return Err(FsError::new(dir, e)),
    };
    let mut first: Option<FsError> = None;
    for entry in list {
        let path = entry.path();
        let result = match entry.file_type() {
            Ok(t) if t.is_dir() && !t.is_symlink() => remove_tree(&path),
            Ok(t) if t.is_symlink() && path.is_dir() => match std::fs::remove_dir(&path) {
                Err(e) if e.kind() != io::ErrorKind::NotFound => Err(FsError::new(&path, e)),
                _ => Ok(()),
            },
            _ => remove_file(&path),
        };
        if let Err(e) = result {
            first.get_or_insert(e);
        }
    }
    if let Some(e) = first {
        return Err(e);
    }
    match std::fs::remove_dir(dir) {
        Err(e) if e.kind() != io::ErrorKind::NotFound => Err(FsError::new(dir, e)),
        _ => Ok(()),
    }
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    #[test]
    fn passing_failures_are_retried_and_others_are_not() {
        let mut tries = 0;
        let r: FsResult<u32> = retrying(Duration::from_secs(5), || {
            tries += 1;
            if tries < 3 {
                Err(FsError::new(
                    Path::new("x"),
                    io::Error::new(io::ErrorKind::PermissionDenied, "held"),
                ))
            } else {
                Ok(7)
            }
        });
        assert_eq!(r.unwrap(), 7);
        assert_eq!(tries, 3);

        let mut tries = 0;
        let r: FsResult<()> = retrying(Duration::from_secs(5), || {
            tries += 1;
            Err(FsError::new(
                Path::new("x"),
                io::Error::new(io::ErrorKind::InvalidData, "broken"),
            ))
        });
        assert!(r.is_err());
        assert_eq!(tries, 1, "not a passing failure");

        let start = Instant::now();
        let r: FsResult<()> = retrying(Duration::from_millis(300), || {
            Err(FsError::new(
                Path::new("x"),
                io::Error::new(io::ErrorKind::PermissionDenied, "held"),
            ))
        });
        assert!(r.is_err());
        assert!(start.elapsed() < Duration::from_secs(2));
    }

    #[test]
    fn a_tree_is_removed_and_one_held_file_fails_it() {
        let dir = tempfile::tempdir().unwrap();
        let root = dir.path().join("f");
        std::fs::create_dir_all(root.join("a").join("b")).unwrap();
        std::fs::write(root.join("a").join("b").join("x"), b"x").unwrap();
        std::fs::write(root.join("y"), b"y").unwrap();
        let held = root.join("y");
        HELD.with(|h| *h.borrow_mut() = Some(held.clone()));
        let e = remove_tree(&root).unwrap_err();
        assert_eq!(e.path, held);
        assert!(e.passing());
        assert!(present(&root).unwrap() && !present(&root.join("a")).unwrap());
        HELD.with(|h| *h.borrow_mut() = None);
        remove_tree(&root).unwrap();
        assert!(!present(&root).unwrap());
        gone(&root).unwrap();
        // Gone already: fine.
        remove_tree(&root).unwrap();
    }
}
