//! What a folder lets people change (docs/M18.md §3.6, §3.8): the archive's files and folders
//! can't be written, deleted, renamed or hard-linked, but new files and folders can't be
//! refused (ProjFS reports them only after they exist, S5), so they are the person's own, kept
//! apart, and free to change. Deletes from antimalware-protected processes are let through, so
//! Defender can remove what it finds.

use std::collections::BTreeMap;

/// A change ProjFS asks about before it happens.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Change {
    /// Writing to a file, which first turns it from a placeholder into a full file.
    Write,
    Delete,
    Rename,
    Hardlink,
}

/// Whether to let `change` happen to an item, which is one of the archive's (`archive_item`)
/// or one the person added, asked by an antimalware-protected process (`antimalware`), with
/// the destination of a rename already one of the archive's items (`onto_archive_item`).
pub fn allowed(
    change: Change,
    archive_item: bool,
    antimalware: bool,
    onto_archive_item: bool,
) -> bool {
    match change {
        Change::Delete if archive_item => antimalware,
        Change::Rename => !archive_item && !onto_archive_item,
        _ => !archive_item,
    }
}

/// The files and folders the person added, by path relative to the folder, as ProjFS's
/// notifications say: made, renamed or moved in, deleted. A path inside an added folder is
/// added too.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct AddedSet {
    /// Folded path → (path as made, is a folder).
    items: BTreeMap<String, (String, bool)>,
}

fn key(path: &str) -> String {
    path.replace('/', "\\").trim_matches('\\').to_lowercase()
}

fn under(path: &str, dir: &str) -> bool {
    path.len() > dir.len() && path.starts_with(dir) && path.as_bytes()[dir.len()] == b'\\'
}

impl AddedSet {
    pub fn is_empty(&self) -> bool {
        self.items.is_empty()
    }

    /// A file or folder was made at `path`.
    pub fn created(&mut self, path: &str, dir: bool) {
        let k = key(path);
        if !k.is_empty() {
            let shown = path.replace('/', "\\").trim_matches('\\').to_owned();
            self.items.insert(k, (shown, dir));
        }
    }

    /// `from` was renamed to `to`. An empty `from` came from outside the folder; an empty `to`
    /// went out of it.
    pub fn renamed(&mut self, from: &str, to: &str, dir: bool) {
        let (from_k, to_k) = (key(from), key(to));
        if from_k.is_empty() {
            self.created(to, dir);
            return;
        }
        let moved: Vec<(String, (String, bool))> = self
            .items
            .iter()
            .filter(|(k, _)| **k == from_k || under(k, &from_k))
            .map(|(k, v)| (k.clone(), v.clone()))
            .collect();
        for (k, _) in &moved {
            self.items.remove(k);
        }
        if to_k.is_empty() {
            return;
        }
        let to_shown = to.replace('/', "\\").trim_matches('\\').to_owned();
        if moved.is_empty() {
            // Something the folder didn't know as added, now under a new name: the person's.
            self.created(to, dir);
            return;
        }
        let from_chars = from.replace('/', "\\").trim_matches('\\').chars().count();
        for (k, (shown, is_dir)) in moved {
            let new_shown = if k == from_k {
                to_shown.clone()
            } else {
                // What follows the renamed part, from the separator on.
                let tail: String = shown.chars().skip(from_chars).collect();
                format!("{to_shown}{tail}")
            };
            self.items.insert(key(&new_shown), (new_shown, is_dir));
        }
    }

    /// `path` was deleted, and anything under it.
    pub fn deleted(&mut self, path: &str) {
        let k = key(path);
        self.items.retain(|item, _| *item != k && !under(item, &k));
    }

    /// Whether `path` is one the person added, or inside one.
    pub fn contains(&self, path: &str) -> bool {
        let k = key(path);
        if k.is_empty() {
            return false;
        }
        let mut cur = k.as_str();
        loop {
            if self.items.contains_key(cur) {
                return true;
            }
            match cur.rfind('\\') {
                Some(i) => cur = &cur[..i],
                None => return false,
            }
        }
    }

    /// The added items with nothing added above them, as made, with whether each is a folder.
    pub fn top_most(&self) -> Vec<(String, bool)> {
        let mut out: Vec<(String, bool)> = Vec::new();
        let mut last: Option<&str> = None;
        for (k, (shown, dir)) in &self.items {
            if let Some(l) = last
                && under(k, l)
            {
                continue;
            }
            out.push((shown.clone(), *dir));
            last = Some(k);
        }
        out
    }
}

/// The archive's files the person replaced or wrote over (§3.6), by path relative to the
/// folder. Windows reports an overwrite only once it has happened (S5): the file's content is
/// the person's now, and it counts as theirs, as an added file does.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct ChangedSet {
    /// Folded path → path as the archive names it.
    items: BTreeMap<String, String>,
}

impl ChangedSet {
    pub fn is_empty(&self) -> bool {
        self.items.is_empty()
    }

    /// The archive's file at `path` was overwritten.
    pub fn changed(&mut self, path: &str) {
        let k = key(path);
        if !k.is_empty() {
            let shown = path.replace('/', "\\").trim_matches('\\').to_owned();
            self.items.insert(k, shown);
        }
    }

    pub fn contains(&self, path: &str) -> bool {
        self.items.contains_key(&key(path))
    }

    /// `path` was deleted or renamed away. True when it was one of these.
    pub fn forget(&mut self, path: &str) -> bool {
        self.items.remove(&key(path)).is_some()
    }

    /// The paths, sorted.
    pub fn list(&self) -> Vec<String> {
        self.items.values().cloned().collect()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_archive_s_items_are_refused_and_antimalware_deletes_let_through() {
        for change in [
            Change::Write,
            Change::Delete,
            Change::Rename,
            Change::Hardlink,
        ] {
            assert!(!allowed(change, true, false, false), "{change:?}");
            assert!(
                allowed(change, false, false, false),
                "{change:?} of an added item"
            );
        }
        assert!(allowed(Change::Delete, true, true, false));
        assert!(!allowed(Change::Write, true, true, false));
        assert!(!allowed(Change::Rename, true, true, false));
        assert!(
            !allowed(Change::Rename, false, false, true),
            "onto the archive's"
        );
    }

    #[test]
    fn added_items_follow_renames_and_deletes() {
        let mut a = AddedSet::default();
        assert!(a.is_empty());
        a.created(r"docs\new.txt", false);
        a.created(r"Mine", true);
        a.created(r"mine\a.txt", false);
        a.created(r"mine\sub", true);
        a.created(r"mine\sub\b.txt", false);
        assert!(a.contains(r"DOCS\NEW.TXT"));
        assert!(a.contains(r"mine\sub\b.txt\x"));
        assert!(!a.contains("docs"));
        assert!(!a.contains(""));
        assert_eq!(
            a.top_most(),
            [
                (r"docs\new.txt".to_owned(), false),
                ("Mine".to_owned(), true)
            ]
        );

        a.renamed("Mine", "Ours", true);
        assert!(!a.contains(r"mine\a.txt"));
        assert!(a.contains(r"ours\sub\b.txt"));
        assert_eq!(a.top_most()[1], ("Ours".to_owned(), true));

        a.renamed(r"docs\new.txt", "", false);
        assert!(!a.contains(r"docs\new.txt"));
        a.renamed("", r"docs\in.txt", false);
        assert!(a.contains(r"docs\in.txt"));

        a.deleted("ours");
        assert!(!a.contains(r"ours\a.txt"));
        assert_eq!(a.top_most(), [(r"docs\in.txt".to_owned(), false)]);
        a.deleted(r"docs\in.txt");
        assert!(a.is_empty());
    }

    #[test]
    fn changed_files_are_kept_by_name_until_deleted_or_renamed() {
        let mut c = ChangedSet::default();
        assert!(c.is_empty());
        c.changed(r"src/a.txt");
        c.changed(r"src\B.txt");
        assert!(c.contains(r"SRC\A.TXT"));
        assert_eq!(c.list(), [r"src\a.txt", r"src\B.txt"]);
        assert!(c.forget(r"src\b.txt"));
        assert!(!c.forget(r"src\b.txt"));
        assert_eq!(c.list(), [r"src\a.txt"]);
    }
}
