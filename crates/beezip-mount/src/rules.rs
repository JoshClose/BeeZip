//! What a folder lets people change (docs/M18.md §3.6, §3.8). The archive doesn't change while
//! its folder is open, but saving works: a file of the archive written to, replaced, or renamed aside so another can
//! take its name, is the person's from then on, kept apart and asked about at Close, as new
//! files and folders are (ProjFS can't refuse those anyway, S5). Deleting the archive's files
//! and folders, renaming its folders and hard-linking its files are refused. Deletes from
//! antimalware-protected processes are let through, so Defender can remove what it finds.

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

/// What a change is asked about: whether it is one of the archive's items (not one the person
/// added, changed or renamed), and whether it is a folder.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct Item {
    pub archive: bool,
    pub dir: bool,
}

/// Whether to let `change` happen to `item`, asked by an antimalware-protected process
/// (`antimalware`). For a rename, `onto` is where it goes: `None` out of the folder, else the
/// item it would replace there (the default when there is none).
pub fn allowed(change: Change, item: Item, antimalware: bool, onto: Option<Item>) -> bool {
    match change {
        // Saving in place: the file becomes a full one, the person's (§3.6).
        Change::Write => true,
        Change::Delete if item.archive => antimalware,
        // Saving by renaming (Office, ReplaceFile, editors' safe saves): the archive's file
        // moved aside, or another put in its place, is the person's. Its folders stay; ProjFS
        // can't rename them anyway (S5). Moved out of the folder, the archive's file is copied
        // instead, and stays (S5).
        Change::Rename => match onto {
            None => !item.archive,
            Some(onto) => !(item.archive && item.dir) && !(onto.archive && onto.dir),
        },
        Change::Delete | Change::Hardlink => !item.archive,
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

/// The archive's files the person wrote to or replaced (§3.6), by path relative to the folder:
/// their content is the person's now, and they count as theirs, as added files do.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct ChangedSet {
    /// Folded path → path as the archive names it.
    items: BTreeMap<String, String>,
}

impl ChangedSet {
    pub fn is_empty(&self) -> bool {
        self.items.is_empty()
    }

    /// The archive's file at `path` was written to or replaced.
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

/// The archive's files the person renamed away, by the path the folder showed them at: the
/// name stays empty until Close, or until something takes it again (§3.6). Putting the changes
/// into the archive takes the ones still empty out of it; antimalware's deletes aren't here, so
/// those files stay in the archive.
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct GoneSet {
    /// Folded path → path as the folder showed it.
    items: BTreeMap<String, String>,
}

impl GoneSet {
    /// The archive's file at `path` was renamed away.
    pub fn renamed(&mut self, path: &str) {
        let k = key(path);
        if !k.is_empty() {
            let shown = path.replace('/', "\\").trim_matches('\\').to_owned();
            self.items.insert(k, shown);
        }
    }

    /// The paths nothing has taken again, sorted: `taken` says whether something is there now.
    pub fn still_gone(&self, taken: impl Fn(&str) -> bool) -> Vec<String> {
        self.items.values().filter(|p| !taken(p)).cloned().collect()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn names_renamed_away_stay_gone_until_taken_again() {
        let mut g = GoneSet::default();
        g.renamed(r"docs/report.docx");
        g.renamed(r"top.txt");
        g.renamed("");
        assert_eq!(g.still_gone(|_| false), [r"docs\report.docx", "top.txt"]);
        // A safe save puts a file back at the name: it isn't gone then.
        assert_eq!(
            g.still_gone(|p| p.eq_ignore_ascii_case(r"DOCS\REPORT.DOCX")),
            ["top.txt"]
        );
    }

    #[test]
    fn saving_is_let_through_and_the_rest_of_the_archive_is_refused() {
        let file = Item {
            archive: true,
            dir: false,
        };
        let folder = Item {
            archive: true,
            dir: true,
        };
        let theirs = Item::default();
        let here = Some(Item::default());
        // Writing and renaming the archive's files in the folder: saving.
        assert!(allowed(Change::Write, file, false, None));
        assert!(allowed(Change::Rename, file, false, here));
        assert!(
            allowed(Change::Rename, theirs, false, Some(file)),
            "onto the archive's file"
        );
        // Deleting or linking them, moving them out, and renaming its folders, aren't.
        assert!(!allowed(Change::Delete, file, false, None));
        assert!(!allowed(Change::Delete, folder, false, None));
        assert!(!allowed(Change::Hardlink, file, false, None));
        assert!(
            !allowed(Change::Rename, file, false, None),
            "out of the folder"
        );
        assert!(!allowed(Change::Rename, folder, false, here));
        assert!(
            !allowed(Change::Rename, theirs, false, Some(folder)),
            "onto the archive's folder"
        );
        // Antimalware may delete, nothing more.
        assert!(allowed(Change::Delete, file, true, None));
        assert!(!allowed(Change::Hardlink, file, true, None));
        // The person's own items are free to change, and to go.
        let their_folder = Item {
            archive: false,
            dir: true,
        };
        for change in [Change::Write, Change::Delete, Change::Hardlink] {
            assert!(allowed(change, theirs, false, None), "{change:?}");
            assert!(allowed(change, their_folder, false, None), "{change:?}");
        }
        for onto in [None, here] {
            assert!(allowed(Change::Rename, theirs, false, onto));
            assert!(allowed(Change::Rename, their_folder, false, onto));
        }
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
