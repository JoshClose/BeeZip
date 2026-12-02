//! The contents as a tree (docs/M16.md §3, layout A): folders made from the entries' paths, the
//! ones only implied by a path included, each with the total size of what's under it. Built and
//! sorted on the reading thread, so the window only draws.
//!
//! The list shows [`Tree::rows`]: the top level and what's inside each open folder, folders
//! first, by name (natural order, ignoring case) or by size.

use std::cmp::Ordering;
use std::collections::HashMap;

use beezip_core::preview::{PreviewEntry, PreviewKind, shown_line};

use crate::strings;

/// The tree's root, the archive itself. Never a row.
const ROOT: u32 = 0;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Kind {
    Dir,
    File,
    Link,
    /// Devices, FIFOs and the like.
    Other,
}

#[derive(Debug, Clone)]
pub struct Node {
    /// As shown: escaped (`shown_line`), and for a link with its target.
    pub name: String,
    pub kind: Kind,
    /// A file's size, or what's under a folder added up. `None` when nothing says.
    pub size: Option<u64>,
    /// 0 for the top level.
    pub depth: u32,
    parent: u32,
    children: Vec<u32>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SortKey {
    Name,
    Size,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Sort {
    pub key: SortKey,
    pub descending: bool,
}

impl Default for Sort {
    fn default() -> Self {
        Self {
            key: SortKey::Name,
            descending: false,
        }
    }
}

#[derive(Debug, Clone)]
pub struct Tree {
    nodes: Vec<Node>,
    open: Vec<bool>,
    rows: Vec<u32>,
    sort: Sort,
    /// Files and other non-folder, non-link entries.
    pub files: usize,
    /// Folders, the implied ones too.
    pub folders: usize,
    pub links: usize,
    /// The files' sizes added up, when any is known.
    pub size: Option<u64>,
}

impl Tree {
    /// The tree of `entries`, sorted by name. A single folder at the top starts open.
    pub fn build(entries: &[PreviewEntry]) -> Self {
        let mut nodes = vec![Node {
            name: String::new(),
            kind: Kind::Dir,
            size: None,
            depth: 0,
            parent: ROOT,
            children: Vec::new(),
        }];
        // Each folder's subfolders by their names as stored, to find a folder a path names again.
        let mut subdirs: Vec<HashMap<String, u32>> = vec![HashMap::new()];
        let (mut files, mut links) = (0, 0);
        for entry in entries {
            let parts: Vec<&str> = entry
                .path
                .split('/')
                .filter(|p| !p.is_empty() && *p != ".")
                .collect();
            let Some((last, folders)) = parts.split_last() else {
                continue;
            };
            let mut parent = ROOT;
            for folder in folders {
                parent = dir(&mut nodes, &mut subdirs, parent, folder);
            }
            let (kind, name) = match &entry.kind {
                PreviewKind::Dir => {
                    dir(&mut nodes, &mut subdirs, parent, last);
                    continue;
                }
                PreviewKind::File => (Kind::File, shown_line(last)),
                PreviewKind::Other => (Kind::Other, shown_line(last)),
                PreviewKind::Link { target } => (
                    Kind::Link,
                    strings::link(&shown_line(last), &shown_line(target)),
                ),
            };
            if kind == Kind::Link {
                links += 1;
            } else {
                files += 1;
            }
            let size = if kind == Kind::Link { None } else { entry.size };
            add(&mut nodes, &mut subdirs, parent, name, kind, size);
        }
        // A node's descendants all come after it, so walking back adds each size up once.
        for id in (1..nodes.len()).rev() {
            if let Some(size) = nodes[id].size {
                let parent = nodes[id].parent as usize;
                let parent = &mut nodes[parent];
                parent.size = Some(parent.size.unwrap_or(0).saturating_add(size));
            }
        }
        let folders = nodes.iter().skip(1).filter(|n| n.kind == Kind::Dir).count();
        let size = nodes[ROOT as usize].size;
        let mut tree = Self {
            open: vec![false; nodes.len()],
            nodes,
            rows: Vec::new(),
            sort: Sort::default(),
            files,
            folders,
            links,
            size,
        };
        if let [only] = tree.nodes[ROOT as usize].children[..]
            && tree.nodes[only as usize].kind == Kind::Dir
        {
            tree.open[only as usize] = true;
        }
        tree.sort_all();
        tree.flatten();
        tree
    }

    /// The rows the list shows.
    pub fn rows(&self) -> usize {
        self.rows.len()
    }

    pub fn row(&self, row: usize) -> Option<&Node> {
        self.rows.get(row).map(|&id| &self.nodes[id as usize])
    }

    /// A folder with something in it, at `row`.
    pub fn can_open(&self, row: usize) -> bool {
        self.rows
            .get(row)
            .is_some_and(|&id| !self.nodes[id as usize].children.is_empty())
    }

    pub fn is_open(&self, row: usize) -> bool {
        self.rows.get(row).is_some_and(|&id| self.open[id as usize])
    }

    /// Opens or closes the folder at `row`; false when there's nothing to change.
    pub fn set_open(&mut self, row: usize, open: bool) -> bool {
        if !self.can_open(row) || self.is_open(row) == open {
            return false;
        }
        self.open[self.rows[row] as usize] = open;
        self.flatten();
        true
    }

    /// The row of the folder holding the one at `row`.
    pub fn parent_row(&self, row: usize) -> Option<usize> {
        let parent = self.nodes[*self.rows.get(row)? as usize].parent;
        if parent == ROOT {
            return None;
        }
        self.rows[..row].iter().rposition(|&id| id == parent)
    }

    pub fn sort(&self) -> Sort {
        self.sort
    }

    /// Sorts every folder again. `keep` is a row whose node is followed to its new row.
    pub fn set_sort(&mut self, sort: Sort, keep: Option<usize>) -> Option<usize> {
        let kept = keep.and_then(|row| self.rows.get(row).copied());
        self.sort = sort;
        self.sort_all();
        self.flatten();
        kept.and_then(|id| self.rows.iter().position(|&r| r == id))
    }

    /// The first row from `start` on, wrapping, whose name starts with `prefix`, ignoring case:
    /// typing to find, as list views do.
    pub fn find(&self, prefix: &str, start: usize) -> Option<usize> {
        let prefix = prefix.to_lowercase();
        let n = self.rows.len();
        (0..n).map(|i| (start + i) % n).find(|&row| {
            self.nodes[self.rows[row] as usize]
                .name
                .to_lowercase()
                .starts_with(&prefix)
        })
    }

    fn sort_all(&mut self) {
        let sort = self.sort;
        for id in 0..self.nodes.len() {
            if self.nodes[id].children.len() > 1 {
                let mut children = std::mem::take(&mut self.nodes[id].children);
                children.sort_by(|&a, &b| compare(&self.nodes, a, b, sort));
                self.nodes[id].children = children;
            }
        }
    }

    fn flatten(&mut self) {
        self.rows.clear();
        // (folder, next child): no recursion, however deep the paths go.
        let mut stack: Vec<(u32, usize)> = vec![(ROOT, 0)];
        while let Some(&(folder, i)) = stack.last() {
            let Some(&id) = self.nodes[folder as usize].children.get(i) else {
                stack.pop();
                continue;
            };
            if let Some(top) = stack.last_mut() {
                top.1 += 1;
            }
            self.rows.push(id);
            if self.open[id as usize] && !self.nodes[id as usize].children.is_empty() {
                stack.push((id, 0));
            }
        }
    }
}

/// The folder `name` in `parent`, made when the paths only imply it.
fn dir(
    nodes: &mut Vec<Node>,
    subdirs: &mut Vec<HashMap<String, u32>>,
    parent: u32,
    name: &str,
) -> u32 {
    if let Some(&id) = subdirs[parent as usize].get(name) {
        return id;
    }
    let id = add(nodes, subdirs, parent, shown_line(name), Kind::Dir, None);
    subdirs[parent as usize].insert(name.to_owned(), id);
    id
}

fn add(
    nodes: &mut Vec<Node>,
    subdirs: &mut Vec<HashMap<String, u32>>,
    parent: u32,
    name: String,
    kind: Kind,
    size: Option<u64>,
) -> u32 {
    let id = u32::try_from(nodes.len()).unwrap_or(u32::MAX);
    let depth = if parent == ROOT {
        0
    } else {
        nodes[parent as usize].depth + 1
    };
    nodes.push(Node {
        name,
        kind,
        size,
        depth,
        parent,
        children: Vec::new(),
    });
    subdirs.push(HashMap::new());
    nodes[parent as usize].children.push(id);
    id
}

/// Folders first, then by the sort's key; ties by name, then in archive order.
fn compare(nodes: &[Node], a: u32, b: u32, sort: Sort) -> Ordering {
    let (x, y) = (&nodes[a as usize], &nodes[b as usize]);
    let file = |n: &Node| n.kind != Kind::Dir;
    file(x).cmp(&file(y)).then_with(|| {
        let by = match sort.key {
            SortKey::Name => natural(&x.name, &y.name),
            SortKey::Size => x.size.unwrap_or(0).cmp(&y.size.unwrap_or(0)),
        };
        let by = if sort.descending { by.reverse() } else { by };
        by.then_with(|| natural(&x.name, &y.name)).then(a.cmp(&b))
    })
}

/// Natural order, ignoring case, as Explorer sorts names: `file2` before `file10`.
pub fn natural(a: &str, b: &str) -> Ordering {
    let (mut x, mut y) = (a.chars().peekable(), b.chars().peekable());
    loop {
        match (x.peek().copied(), y.peek().copied()) {
            (None, None) => return a.cmp(b),
            (None, Some(_)) => return Ordering::Less,
            (Some(_), None) => return Ordering::Greater,
            (Some(c), Some(d)) if c.is_ascii_digit() && d.is_ascii_digit() => {
                let m = digits(&mut x);
                let n = digits(&mut y);
                let (m, n) = (m.trim_start_matches('0'), n.trim_start_matches('0'));
                let by = m.len().cmp(&n.len()).then_with(|| m.cmp(n));
                if by != Ordering::Equal {
                    return by;
                }
            }
            (Some(c), Some(d)) => {
                let by = c.to_lowercase().cmp(d.to_lowercase());
                if by != Ordering::Equal {
                    return by;
                }
                x.next();
                y.next();
            }
        }
    }
}

fn digits(it: &mut std::iter::Peekable<std::str::Chars<'_>>) -> String {
    let mut s = String::new();
    while let Some(&c) = it.peek().filter(|c| c.is_ascii_digit()) {
        s.push(c);
        it.next();
    }
    s
}

#[cfg(test)]
mod tests {
    use super::*;

    fn file(path: &str, size: u64) -> PreviewEntry {
        PreviewEntry {
            path: path.to_owned(),
            kind: PreviewKind::File,
            size: Some(size),
        }
    }

    fn folder(path: &str) -> PreviewEntry {
        PreviewEntry {
            path: path.to_owned(),
            kind: PreviewKind::Dir,
            size: None,
        }
    }

    fn shown(tree: &Tree) -> Vec<String> {
        (0..tree.rows())
            .filter_map(|r| tree.row(r))
            .map(|n| format!("{}{}", "  ".repeat(n.depth as usize), n.name))
            .collect()
    }

    #[test]
    fn natural_order_ignores_case_and_reads_numbers() {
        let mut names = vec!["file10", "File2", "file1", "a", "B", "file02"];
        names.sort_by(|a, b| natural(a, b));
        assert_eq!(names, ["a", "B", "file1", "File2", "file02", "file10"]);
    }

    #[test]
    fn implied_folders_are_made_and_sized() {
        let tree = Tree::build(&[
            file("pkg-1.2/src/main.rs", 100),
            file("pkg-1.2/README", 10),
            folder("pkg-1.2/docs/"),
            file("pkg-1.2/src/lib/a.rs", 5),
        ]);
        assert_eq!((tree.files, tree.folders, tree.links), (3, 4, 0));
        assert_eq!(tree.size, Some(115));
        // The single top folder starts open; folders first.
        assert_eq!(shown(&tree), ["pkg-1.2", "  docs", "  src", "  README"]);
        assert_eq!(tree.row(0).and_then(|n| n.size), Some(115));
        assert_eq!(tree.row(2).and_then(|n| n.size), Some(105));
        assert_eq!(tree.row(1).and_then(|n| n.size), None);
    }

    #[test]
    fn folders_open_and_close() {
        let mut tree = Tree::build(&[file("a/b/c.txt", 1), file("a/d.txt", 2), file("e.txt", 3)]);
        assert_eq!(shown(&tree), ["a", "e.txt"]);
        assert!(tree.can_open(0) && !tree.can_open(1));
        assert!(tree.set_open(0, true));
        assert!(!tree.set_open(0, true));
        assert!(tree.set_open(1, true));
        assert_eq!(shown(&tree), ["a", "  b", "    c.txt", "  d.txt", "e.txt"]);
        assert_eq!(tree.parent_row(2), Some(1));
        assert_eq!(tree.parent_row(3), Some(0));
        assert_eq!(tree.parent_row(4), None);
        assert!(tree.set_open(0, false));
        assert_eq!(shown(&tree), ["a", "e.txt"]);
        // Reopened, b is still open.
        tree.set_open(0, true);
        assert_eq!(tree.rows(), 5);
    }

    #[test]
    fn sorting_keeps_folders_first() {
        let mut tree = Tree::build(&[
            file("small.bin", 1),
            file("big.bin", 900),
            file("z/x", 50),
            file("y/x", 5),
        ]);
        assert_eq!(shown(&tree), ["y", "z", "big.bin", "small.bin"]);
        let kept = tree.set_sort(
            Sort {
                key: SortKey::Size,
                descending: true,
            },
            Some(3),
        );
        assert_eq!(shown(&tree), ["z", "y", "big.bin", "small.bin"]);
        assert_eq!(kept, Some(3));
        let kept = tree.set_sort(
            Sort {
                key: SortKey::Name,
                descending: true,
            },
            Some(0),
        );
        assert_eq!(shown(&tree), ["z", "y", "small.bin", "big.bin"]);
        assert_eq!(kept, Some(0));
    }

    #[test]
    fn names_are_escaped_and_links_show_their_target() {
        let tree = Tree::build(&[
            file("evil\u{202e}txt.exe", 1),
            PreviewEntry {
                path: "./link".into(),
                kind: PreviewKind::Link {
                    target: "evil".into(),
                },
                size: None,
            },
            folder("./"),
        ]);
        assert_eq!(shown(&tree), ["evil\\u{202e}txt.exe", "link → evil"]);
        assert_eq!((tree.files, tree.links, tree.folders), (1, 1, 0));
        assert_eq!(tree.find("LI", 0), Some(1));
        assert_eq!(tree.find("ev", 1), Some(0));
    }

    #[test]
    fn deep_paths_need_no_recursion() {
        let deep = "d/".repeat(20_000) + "f";
        let mut tree = Tree::build(&[file(&deep, 1)]);
        tree.open.fill(true);
        tree.flatten();
        assert_eq!(tree.rows(), 20_001);
        assert_eq!(tree.row(20_000).map(|n| n.depth), Some(20_000));
    }
}
