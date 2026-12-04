//! The folder tree an archive shows (docs/M18.md §3.4): every entry, with the folders that exist
//! only in paths. Names go through `safefs::sanitize` as extraction makes them; a name that then
//! differs only in case from one already there, or a file where a folder is, is left out, and
//! so are symbolic links and paths extraction refuses (`..`). Hard links show their target's
//! data, as extraction copies it. Each folder's children are sorted as the file system compares
//! names, the order ProjFS wants enumerations in.

use std::{cmp::Ordering, collections::HashMap, time::SystemTime};

use beezip_core::{
    Entry, EntryKind,
    format::link_target,
    safefs::sanitize::{Refusal, sanitize},
};

use crate::LeftOut;

/// Compares two names, NUL-terminated UTF-16, as the file system does.
pub type Cmp = fn(&[u16], &[u16]) -> Ordering;

/// Names compared by their simple upper case, unit by unit: close to NTFS's upcase table, for
/// where `PrjFileNameCompare` isn't loaded (tests, and off Windows).
pub fn cmp_folded(a: &[u16], b: &[u16]) -> Ordering {
    let a = a.strip_suffix(&[0]).unwrap_or(a);
    let b = b.strip_suffix(&[0]).unwrap_or(b);
    let up = |u: u16| -> u32 {
        char::from_u32(u32::from(u))
            .map(|c| {
                let mut up = c.to_uppercase();
                match (up.next(), up.next()) {
                    (Some(u), None) => u as u32,
                    _ => c as u32,
                }
            })
            .unwrap_or(u32::from(u))
    };
    a.iter().map(|&u| up(u)).cmp(b.iter().map(|&u| up(u)))
}

/// A name's key for finding clashes while building: its simple upper case.
fn fold(name: &str) -> String {
    name.chars()
        .map(|c| {
            let mut up = c.to_uppercase();
            match (up.next(), up.next()) {
                (Some(u), None) => u,
                _ => c,
            }
        })
        .collect()
}

/// A file or folder of the tree. Node 0 is the folder itself.
#[derive(Debug, Clone)]
pub struct Node {
    /// As extraction would name it.
    pub name: String,
    /// `name`, NUL-terminated UTF-16.
    pub wname: Vec<u16>,
    pub parent: usize,
    pub dir: bool,
    /// Sorted as the tree compares names.
    pub children: Vec<usize>,
    /// The entry holding a file's data: a hard link's target for a hard link.
    pub entry: Option<usize>,
    pub size: u64,
    pub modified: Option<SystemTime>,
    pub created: Option<SystemTime>,
    /// The entry's hidden, system and archive attributes. Never read-only (§3.4, S5): copies
    /// come out writable.
    pub attrs: u32,
    /// Left out after it was made: a name the file system's comparison calls equal to another.
    pub dropped: bool,
}

const HIDDEN: u32 = 0x2;
const SYSTEM: u32 = 0x4;
const ARCHIVE: u32 = 0x20;
/// The longest name Windows holds, in UTF-16 units.
const NAME_MAX: usize = 255;

/// The tree, and what it left out.
#[derive(Debug, Clone)]
pub struct Tree {
    pub nodes: Vec<Node>,
    pub left_out: LeftOut,
    cmp: Cmp,
}

impl Tree {
    /// The tree of `entries`, its folders sorted with `cmp`.
    pub fn build(entries: &[Entry], cmp: Cmp) -> Self {
        let mut b = Builder {
            tree: Tree {
                nodes: vec![node(String::new(), 0, true)],
                left_out: LeftOut::default(),
                cmp,
            },
            index: HashMap::new(),
        };
        for e in entries {
            b.add(entries, e);
        }
        let mut tree = b.tree;
        tree.sort();
        tree
    }

    /// Sorts every folder's children, leaving out a name `cmp` calls equal to one before it
    /// that the fold missed.
    fn sort(&mut self) {
        let cmp = self.cmp;
        for d in 0..self.nodes.len() {
            if !self.nodes[d].dir || self.nodes[d].children.len() < 2 {
                continue;
            }
            let mut kids = std::mem::take(&mut self.nodes[d].children);
            kids.sort_by(|&a, &b| cmp(&self.nodes[a].wname, &self.nodes[b].wname).then(a.cmp(&b)));
            let mut kept: Vec<usize> = Vec::with_capacity(kids.len());
            for k in kids {
                if let Some(&last) = kept.last()
                    && cmp(&self.nodes[last].wname, &self.nodes[k].wname) == Ordering::Equal
                {
                    self.left_out.names += 1;
                    self.nodes[k].dropped = true;
                    continue;
                }
                kept.push(k);
            }
            self.nodes[d].children = kept;
        }
    }

    /// The child of `dir` named `name` (NUL-terminated), compared as the file system does.
    pub fn child(&self, dir: usize, name: &[u16]) -> Option<usize> {
        let kids = &self.nodes[dir].children;
        kids.binary_search_by(|&c| (self.cmp)(&self.nodes[c].wname, name))
            .ok()
            .map(|i| kids[i])
    }

    /// The node at a path relative to the folder, `\` or `/` separated; the empty path is the
    /// folder itself.
    pub fn lookup(&self, rel: &[u16]) -> Option<usize> {
        let mut cur = 0;
        for comp in rel.split(|&u| u == u16::from(b'\\') || u == u16::from(b'/')) {
            if comp.is_empty() {
                continue;
            }
            if !self.nodes[cur].dir {
                return None;
            }
            let mut name = comp.to_vec();
            name.push(0);
            cur = self.child(cur, &name)?;
        }
        Some(cur)
    }

    /// [`Tree::lookup`] for a `str`.
    pub fn lookup_str(&self, rel: &str) -> Option<usize> {
        self.lookup(&rel.encode_utf16().collect::<Vec<u16>>())
    }

    /// `a\b\c`, relative to the folder.
    pub fn rel_path(&self, mut n: usize) -> String {
        let mut parts = Vec::new();
        while n != 0 {
            parts.push(self.nodes[n].name.as_str());
            n = self.nodes[n].parent;
        }
        parts.reverse();
        parts.join("\\")
    }

    /// [`Tree::rel_path`], NUL-terminated UTF-16.
    pub fn rel_path_w(&self, n: usize) -> Vec<u16> {
        let mut w: Vec<u16> = self.rel_path(n).encode_utf16().collect();
        w.push(0);
        w
    }

    /// The files, in no order.
    pub fn files(&self) -> impl Iterator<Item = usize> + '_ {
        (1..self.nodes.len()).filter(|&n| !self.nodes[n].dir && self.reachable(n))
    }

    /// Still in the tree: neither it nor a folder above it was left out after it was made.
    fn reachable(&self, n: usize) -> bool {
        let mut cur = n;
        while cur != 0 {
            if self.nodes[cur].dropped {
                return false;
            }
            cur = self.nodes[cur].parent;
        }
        true
    }
}

fn node(name: String, parent: usize, dir: bool) -> Node {
    let mut wname: Vec<u16> = name.encode_utf16().collect();
    wname.push(0);
    Node {
        name,
        wname,
        parent,
        dir,
        children: Vec::new(),
        entry: None,
        size: 0,
        modified: None,
        created: None,
        attrs: 0,
        dropped: false,
    }
}

struct Builder {
    tree: Tree,
    /// (parent, folded name) → node.
    index: HashMap<(usize, String), usize>,
}

impl Builder {
    fn add(&mut self, entries: &[Entry], e: &Entry) {
        let comps = match sanitize(&e.path) {
            Ok(safe) => safe.components,
            Err(Refusal::Traversal) => {
                self.tree.left_out.unsafe_paths += 1;
                return;
            }
            // `.` or nothing: the folder itself, or a file with no name.
            Err(Refusal::Empty) => {
                if !e.is_dir() {
                    self.tree.left_out.unsafe_paths += 1;
                }
                return;
            }
        };
        if comps.iter().any(|c| c.encode_utf16().count() > NAME_MAX) {
            self.tree.left_out.names += 1;
            return;
        }
        let Some((leaf, parents)) = comps.split_last() else {
            return;
        };
        match &e.kind {
            EntryKind::Dir => {
                let Some(n) = self.dirs(&comps) else {
                    self.tree.left_out.names += 1;
                    return;
                };
                let node = &mut self.tree.nodes[n];
                // The first entry for a folder gives its times.
                if node.modified.is_none() {
                    node.modified = e.modified;
                    node.created = e.created;
                    node.attrs = e.dos_attrs.unwrap_or(0) & (HIDDEN | SYSTEM);
                }
            }
            EntryKind::File | EntryKind::Hardlink { .. } => {
                let data = match &e.kind {
                    EntryKind::Hardlink { .. } => match link_target(entries, e) {
                        Some(t) => t,
                        None => {
                            self.tree.left_out.links += 1;
                            return;
                        }
                    },
                    _ => e,
                };
                let Some(parent) = self.dirs(parents) else {
                    self.tree.left_out.names += 1;
                    return;
                };
                let key = (parent, fold(leaf));
                let n = match self.index.get(&key) {
                    Some(&n) if self.tree.nodes[n].dir => {
                        self.tree.left_out.names += 1;
                        return;
                    }
                    // The same name again: the later entry wins, as extraction's overwrite and
                    // `entry.read` do.
                    Some(&n) if self.tree.nodes[n].name == *leaf => n,
                    // Only the case differs: the first is kept.
                    Some(_) => {
                        self.tree.left_out.names += 1;
                        return;
                    }
                    None => self.push(parent, leaf, false),
                };
                let attrs = e.dos_attrs.unwrap_or(0) & (HIDDEN | SYSTEM | ARCHIVE);
                let node = &mut self.tree.nodes[n];
                node.entry = Some(data.id);
                node.size = data.size.unwrap_or(0);
                node.modified = e.modified;
                node.created = e.created;
                node.attrs = if attrs == 0 { ARCHIVE } else { attrs };
            }
            EntryKind::Symlink { .. } => self.tree.left_out.links += 1,
            // Devices and FIFOs: extraction skips them too.
            EntryKind::Other => {}
        }
    }

    fn push(&mut self, parent: usize, name: &str, dir: bool) -> usize {
        let n = self.tree.nodes.len();
        self.tree.nodes.push(node(name.to_owned(), parent, dir));
        self.tree.nodes[parent].children.push(n);
        self.index.insert((parent, fold(name)), n);
        n
    }

    /// The folder at `comps`, made where missing; `None` when a file is in the way. Folders
    /// whose names differ only in case are one, under the first spelling.
    fn dirs(&mut self, comps: &[String]) -> Option<usize> {
        let mut cur = 0;
        for c in comps {
            cur = match self.index.get(&(cur, fold(c))) {
                Some(&n) if !self.tree.nodes[n].dir => return None,
                Some(&n) => n,
                None => self.push(cur, c, true),
            };
        }
        Some(cur)
    }
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use std::time::{Duration, UNIX_EPOCH};

    use super::*;

    fn file(id: usize, path: &str, size: u64) -> Entry {
        let mut e = Entry::new(id, path.to_owned(), EntryKind::File);
        e.size = Some(size);
        e
    }

    fn dir(id: usize, path: &str) -> Entry {
        Entry::new(id, path.to_owned(), EntryKind::Dir)
    }

    fn names(t: &Tree, n: usize) -> Vec<&str> {
        t.nodes[n]
            .children
            .iter()
            .map(|&c| t.nodes[c].name.as_str())
            .collect()
    }

    #[test]
    fn folders_come_from_paths_and_sort_ignoring_case() {
        let mut d = dir(3, "docs/");
        d.modified = Some(UNIX_EPOCH + Duration::from_secs(1000));
        let entries = vec![
            file(0, "src/main.rs", 10),
            file(1, "src/lib/a.rs", 20),
            file(2, "README", 5),
            d,
            file(4, "b.txt", 1),
            file(5, "A.txt", 2),
        ];
        let t = Tree::build(&entries, cmp_folded);
        assert_eq!(names(&t, 0), ["A.txt", "b.txt", "docs", "README", "src"]);
        let src = t.lookup_str("SRC").unwrap();
        assert!(t.nodes[src].dir && t.nodes[src].modified.is_none());
        let a = t.lookup_str(r"src\LIB\a.rs").unwrap();
        assert_eq!(t.nodes[a].entry, Some(1));
        assert_eq!(t.nodes[a].size, 20);
        assert_eq!(t.rel_path(a), r"src\lib\a.rs");
        assert_eq!(t.lookup_str("src/lib/a.rs"), Some(a));
        assert_eq!(t.lookup_str(""), Some(0));
        assert_eq!(t.lookup_str(r"README\x"), None);
        let docs = t.lookup_str("docs").unwrap();
        assert_eq!(
            t.nodes[docs].modified,
            Some(UNIX_EPOCH + Duration::from_secs(1000))
        );
        assert_eq!(t.files().count(), 5);
        assert_eq!(t.left_out, LeftOut::default());
        assert_eq!(t.nodes[a].attrs & 1, 0, "never read-only");
    }

    #[test]
    fn names_are_made_as_extraction_makes_them() {
        let entries = vec![
            file(0, "CON", 1),
            file(1, "a:b.txt", 1),
            file(2, "trailing.", 1),
            file(3, "/abs/x.txt", 1),
            file(4, r"C:\win\y.txt", 1),
        ];
        let t = Tree::build(&entries, cmp_folded);
        assert_eq!(names(&t, 0), ["abs", "a_b.txt", "trailing_", "win", "_CON"]);
        assert!(t.lookup_str(r"abs\x.txt").is_some());
        assert!(t.lookup_str(r"win\y.txt").is_some());
        assert_eq!(t.left_out, LeftOut::default());
    }

    #[test]
    fn what_windows_or_extraction_refuses_is_left_out_and_counted() {
        let mut link = Entry::new(
            5,
            "link".to_owned(),
            EntryKind::Symlink {
                target: "a.txt".into(),
            },
        );
        link.size = Some(5);
        let entries = vec![
            file(0, "a.txt", 1),
            file(1, "A.TXT", 2),
            file(2, "../up.txt", 3),
            file(3, "x/../../up.txt", 3),
            file(4, "a.txt/inside", 4),
            link,
            file(6, &"n".repeat(300), 1),
            dir(7, "a.txt/"),
            file(8, "./", 1),
        ];
        let t = Tree::build(&entries, cmp_folded);
        assert_eq!(names(&t, 0), ["a.txt"]);
        let a = t.lookup_str("a.txt").unwrap();
        assert_eq!(t.nodes[a].entry, Some(0), "the first spelling stays");
        assert_eq!(
            t.left_out,
            LeftOut {
                names: 4,
                links: 1,
                unsafe_paths: 3,
            }
        );
    }

    #[test]
    fn the_later_of_two_same_names_wins_and_hard_links_show_their_target() {
        let mut hard = Entry::new(
            2,
            "copy.txt".to_owned(),
            EntryKind::Hardlink {
                target: "a.txt".into(),
            },
        );
        hard.size = Some(0);
        let orphan = Entry::new(
            3,
            "orphan".to_owned(),
            EntryKind::Hardlink {
                target: "gone".into(),
            },
        );
        let entries = vec![file(0, "a.txt", 1), file(1, "a.txt", 9), hard, orphan];
        let t = Tree::build(&entries, cmp_folded);
        let a = t.lookup_str("a.txt").unwrap();
        assert_eq!((t.nodes[a].entry, t.nodes[a].size), (Some(1), 9));
        let copy = t.lookup_str("copy.txt").unwrap();
        assert_eq!(t.nodes[copy].entry, Some(1));
        assert_eq!(t.nodes[copy].size, 9);
        assert_eq!(t.left_out.links, 1);
    }

    #[test]
    fn folders_differing_in_case_are_one() {
        let entries = vec![file(0, "Dir/a", 1), file(1, "DIR/b", 1)];
        let t = Tree::build(&entries, cmp_folded);
        assert_eq!(names(&t, 0), ["Dir"]);
        let d = t.lookup_str("dir").unwrap();
        assert_eq!(names(&t, d), ["a", "b"]);
    }

    #[test]
    fn folded_comparison() {
        let w = |s: &str| {
            let mut v: Vec<u16> = s.encode_utf16().collect();
            v.push(0);
            v
        };
        assert_eq!(cmp_folded(&w("abc"), &w("ABC")), Ordering::Equal);
        assert_eq!(cmp_folded(&w("äb"), &w("ÄB")), Ordering::Equal);
        assert_eq!(cmp_folded(&w("a"), &w("b")), Ordering::Less);
        assert_eq!(cmp_folded(&w("ab"), &w("a")), Ordering::Greater);
    }
}
