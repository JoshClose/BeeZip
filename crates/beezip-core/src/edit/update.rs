//! `archive.update`'s plan (docs/M15.md §2): which entries files on disk add, replace or take
//! out, and which they leave as they are. The plan is then written as every other edit's is.
//!
//! - **Which entries:** each input is stored under its own name, as `add` stores it, under
//!   `dir`; only entries under those paths change.
//! - **Changed,** by time: a different size, or a modification time further from the file's
//!   than the format keeps (2 s for zip's DOS times, 1 s for its extended timestamps and for tar,
//!   cpio and ar, 100 ns for 7z and zip's NTFS times, exact for `.bhive`). By content: a
//!   different size, else the bytes, against a `.bhive`'s file hash, zip's and 7z's CRC-32, or
//!   the entry decoded, every entry to decode in one pass.
//! - **Gone,** with `delete`: entries under the inputs' paths that the walk didn't find.
//!   Excluded paths are neither added nor taken out.

use std::{
    collections::{HashMap, HashSet},
    fs::File,
    io::{self, Read},
    path::{Path, PathBuf},
    time::{Duration, SystemTime},
};

use sha2::{Digest, Sha256};

use super::{Action, Change, Compare, Item, Plan, UpdateOptions, join, key, parents, shown};
use crate::{
    Ctx, Error, ErrorKind, Meter, MeteredCtx, Result,
    format::{
        ArchiveReader, Entry, EntryKind, EntrySink, Keep, NewKind, Selection, bhive::BhiveReader,
        link_target, normalize, zip::ZipReader,
    },
    io::{BUF_SIZE, Counter, drain, read_error},
    ops::{ArchiveKind, Planned, excluded, input_name, plan},
};

/// What became of one file, folder or link from disk.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Verdict {
    /// Nothing to do: a folder already there, or what the format can't hold.
    Skip,
    Add,
    /// Replaces the entries of its path; the id is the one it was compared with.
    Replace(usize),
    /// Unchanged: the entry stays as it is.
    Same(usize),
    /// The same size: its bytes decide.
    Check(usize),
}

/// How a file that looks the same is checked byte for byte.
#[derive(Debug, Clone, Copy)]
enum Check {
    /// Against the SHA-256 a `.bhive` keeps for it (docs/bhive.md §6.1).
    Sha256([u8; 32]),
    /// Against zip's or 7z's CRC-32.
    Crc32(u32),
    /// Against the entry, decoded.
    Decode,
}

/// Plans an update of `archive`, whose entries are `entries`, from `up`'s inputs: the edit,
/// and how many files it leaves as they were.
pub(super) fn plan_update(
    archive: &Path,
    kind: ArchiveKind,
    reader: &mut dyn ArchiveReader,
    entries: &[Entry],
    up: &UpdateOptions,
    cx: &mut dyn Ctx,
) -> Result<(Plan, u64)> {
    let name = shown(archive);
    let dir = normalize(&up.dir);
    if dir.split('/').any(|c| c == "..") {
        return Err(Error::invalid_args("`dir` can't contain `..`"));
    }
    if up.inputs.is_empty() {
        return Err(Error::invalid_args(
            "say which files and folders to update the archive from",
        ));
    }
    // The paths the inputs cover, as keys: each one's own name under `dir`.
    let mut roots: Vec<String> = Vec::with_capacity(up.inputs.len());
    let mut root_of: HashMap<String, &Path> = HashMap::new();
    for input in &up.inputs {
        let path = join(&dir, &input_name(input));
        let k = key(&path);
        if let Some(other) = root_of.insert(k.clone(), input) {
            return Err(Error::invalid_args(format!(
                "`{}` and `{}` would both be stored as `{path}`",
                other.display(),
                input.display()
            )));
        }
        roots.push(k);
    }
    let exclude = Selection::new(&[], &[], &up.create.exclude)?;
    let planned = plan(&up.inputs, archive, &up.create)?;

    // Every entry by its path; a path stored twice (a tar can) has each copy, the one that
    // extracts last last.
    let mut by_key: HashMap<String, Vec<usize>> = HashMap::with_capacity(entries.len());
    for e in entries {
        by_key.entry(key(&e.path)).or_default().push(e.id);
    }
    // Folders that exist only as the parents of entries.
    let implied: HashSet<String> = entries
        .iter()
        .flat_map(|e| {
            parents(&key(&e.path))
                .map(str::to_owned)
                .collect::<Vec<_>>()
        })
        .collect();

    let mut keys: Vec<String> = Vec::with_capacity(planned.len());
    let mut verdicts: Vec<Verdict> = Vec::with_capacity(planned.len());
    for p in &planned {
        cx.check()?;
        let k = key(&join(&dir, &p.entry.path));
        let v = if !holds(kind, &p.entry.kind) {
            Verdict::Skip
        } else {
            match by_key.get(&k).and_then(|ids| ids.last()) {
                None if implied.contains(&k) && p.entry.kind == NewKind::Dir => Verdict::Skip,
                None => Verdict::Add,
                Some(&id) => verdict(kind, reader, entries, &entries[id], p, up.compare),
            }
        };
        keys.push(k);
        verdicts.push(v);
    }

    // The files whose bytes decide, checked together.
    let checks: Vec<(usize, &Path, u64)> = planned
        .iter()
        .zip(&verdicts)
        .filter_map(|(p, v)| match v {
            Verdict::Check(id) => Some((*id, p.source.as_path(), p.entry.size)),
            _ => None,
        })
        .collect();
    let differ = if checks.is_empty() {
        HashSet::new()
    } else {
        differing(kind, reader, entries, &checks, cx)?
    };
    for v in &mut verdicts {
        if let Verdict::Check(id) = *v {
            *v = if differ.contains(&id) {
                Verdict::Replace(id)
            } else {
                Verdict::Same(id)
            };
        }
    }

    // What goes: the entries of every path replaced, then with `delete` those gone from disk.
    let mut gone: HashSet<usize> = HashSet::new();
    for (k, v) in keys.iter().zip(&verdicts) {
        if let Verdict::Replace(_) = v {
            gone.extend(by_key.get(k).into_iter().flatten().copied());
        }
    }
    let seen: HashSet<&str> = keys.iter().map(String::as_str).collect();
    let mut removals: Vec<usize> = Vec::new();
    if up.delete {
        for e in entries {
            let k = key(&e.path);
            if seen.contains(k.as_str())
                || gone.contains(&e.id)
                || !roots.iter().any(|r| under(&k, r))
                || excluded(&exclude, &below(&e.path, &dir), e.is_dir())
            {
                continue;
            }
            gone.insert(e.id);
            removals.push(e.id);
        }
    }

    // A hard link stays only with its target: one whose target goes is replaced from disk too,
    // when it's there, and refused as `remove` refuses it when it isn't.
    let at: HashMap<&str, usize> = keys
        .iter()
        .enumerate()
        .map(|(i, k)| (k.as_str(), i))
        .collect();
    loop {
        let orphans = super::orphaned_links(entries, &gone);
        if orphans.is_empty() {
            break;
        }
        let mut stuck = Vec::new();
        for (target, link) in orphans {
            let i = at.get(key(&link).as_str()).copied();
            match i.map(|i| (i, verdicts[i])) {
                Some((i, Verdict::Same(id))) => {
                    verdicts[i] = Verdict::Replace(id);
                    gone.extend(by_key.get(&keys[i]).into_iter().flatten().copied());
                }
                _ => stuck.push(format!("`{target}` (from {link})")),
            }
        }
        if !stuck.is_empty() {
            return Err(Error::new(
                ErrorKind::Conflict,
                format!(
                    "hard links in {name} that would stay point to {}. Update them too, or \
                     extract the archive and create it again.",
                    stuck.join("; ")
                ),
            ));
        }
    }

    // The new entries and the changes, in the walk's order, then the removals.
    let mut news: Vec<Planned> = Vec::new();
    let mut changes: Vec<Change> = Vec::new();
    let mut unchanged = 0u64;
    for (mut p, v) in planned.into_iter().zip(verdicts) {
        let action = match v {
            Verdict::Skip => continue,
            Verdict::Same(_) => {
                unchanged += 1;
                continue;
            }
            Verdict::Add => Action::Add,
            // Every check was decided above.
            Verdict::Replace(_) | Verdict::Check(_) => Action::Replace,
        };
        let path = join(&dir, &p.entry.path);
        changes.push(Change {
            action,
            path: path.clone(),
            from: Some(p.source.display().to_string()),
        });
        p.entry.path = path;
        news.push(p);
    }
    changes.extend(removals.iter().map(|&id| Change {
        action: Action::Remove,
        path: entries[id].path.clone(),
        from: None,
    }));
    clashes(&name, entries, &gone, &news, up.delete)?;

    let mut items: Vec<Item> = entries
        .iter()
        .filter(|e| !gone.contains(&e.id))
        .map(|e| {
            Item::Keep(Keep {
                id: e.id,
                path: e.path.clone(),
            })
        })
        .collect();
    items.extend(news.into_iter().map(Item::New));
    Ok((Plan { items, changes }, unchanged))
}

/// Whether `kind` holds what a planned entry is: an ar holds files only.
fn holds(kind: ArchiveKind, new: &NewKind) -> bool {
    kind != ArchiveKind::Ar || *new == NewKind::File
}

/// `k` is `root` or under it; an empty root (an input named by nothing, such as a drive) is
/// the whole archive.
fn under(k: &str, root: &str) -> bool {
    root.is_empty()
        || k == root
        || k.strip_prefix(root)
            .is_some_and(|rest| rest.starts_with('/'))
}

/// An entry's path below `dir`, as the walk matched exclusions against it.
fn below(path: &str, dir: &str) -> String {
    let n = normalize(path);
    if dir.is_empty() {
        return n;
    }
    let skip = dir.split('/').count();
    n.splitn(skip + 1, '/')
        .nth(skip)
        .unwrap_or_default()
        .to_owned()
}

/// Compares an entry with what is on disk at its path.
fn verdict(
    kind: ArchiveKind,
    reader: &mut dyn ArchiveReader,
    entries: &[Entry],
    old: &Entry,
    p: &Planned,
    compare: Compare,
) -> Verdict {
    let id = old.id;
    match (&old.kind, &p.entry.kind) {
        (EntryKind::Dir, NewKind::Dir) => Verdict::Skip,
        (EntryKind::Symlink { target }, NewKind::Symlink { target: new }) => {
            if target.replace('\\', "/") == new.replace('\\', "/") {
                Verdict::Same(id)
            } else {
                Verdict::Replace(id)
            }
        }
        (EntryKind::File | EntryKind::Hardlink { .. }, NewKind::File) => {
            let size = match old.kind {
                EntryKind::File => old.size,
                _ => link_target(entries, old).and_then(|t| t.size),
            };
            if size.is_some_and(|s| s != p.entry.size) {
                return Verdict::Replace(id);
            }
            match compare {
                Compare::Time => match (old.modified, p.entry.modified) {
                    (Some(a), Some(b)) if within(a, b, precision(kind, reader, id)) => {
                        Verdict::Same(id)
                    }
                    _ => Verdict::Replace(id),
                },
                Compare::Content if size == Some(0) => Verdict::Same(id),
                Compare::Content => Verdict::Check(id),
            }
        }
        // A file where a folder was, a link where a file was, and so on.
        _ => Verdict::Replace(id),
    }
}

/// How finely `kind` keeps entry `id`'s modification time (docs/M15.md §2).
fn precision(kind: ArchiveKind, reader: &mut dyn ArchiveReader, id: usize) -> Duration {
    match kind {
        ArchiveKind::Zip => reader
            .as_any_mut()
            .downcast_mut::<ZipReader>()
            .map_or(Duration::from_secs(2), |z| z.time_precision(id)),
        // FILETIME's 100 ns, which a file's time on Linux or macOS is cut to.
        ArchiveKind::SevenZ => Duration::from_nanos(100),
        ArchiveKind::Bhive => Duration::from_nanos(1),
        _ => Duration::from_secs(1),
    }
}

/// `a` and `b` are less than `p` apart.
fn within(a: SystemTime, b: SystemTime, p: Duration) -> bool {
    let apart = match a.duration_since(b) {
        Ok(d) => d,
        Err(e) => e.duration(),
    };
    apart < p
}

/// The entries among `checks` (entry id, file, size) whose bytes differ from their files'.
fn differing(
    kind: ArchiveKind,
    reader: &mut dyn ArchiveReader,
    entries: &[Entry],
    checks: &[(usize, &Path, u64)],
    cx: &mut dyn Ctx,
) -> Result<HashSet<usize>> {
    let counter = Counter::new();
    let mut meter = Meter::new(counter.clone(), Some(checks.iter().map(|c| c.2).sum()));
    meter.entries_total = Some(checks.len() as u64);
    let mut differ = HashSet::new();
    let mut decode: HashMap<usize, PathBuf> = HashMap::new();
    let mut links: Vec<(usize, &Path)> = Vec::new();
    let mut bufs = Buffers::new();
    for &(id, path, _) in checks {
        let e = &entries[id];
        let check = match kind {
            ArchiveKind::Bhive => reader
                .as_any_mut()
                .downcast_mut::<BhiveReader>()
                .and_then(|b| b.sha256(id))
                .map_or(Check::Decode, Check::Sha256),
            // An AES entry (AE-2) keeps 0 for its CRC.
            ArchiveKind::Zip | ArchiveKind::SevenZ => match e.crc32 {
                Some(c) if e.kind == EntryKind::File && !(e.encrypted && c == 0) => Check::Crc32(c),
                _ => Check::Decode,
            },
            _ => Check::Decode,
        };
        let same = match check {
            Check::Sha256(want) => {
                let mut h = Sha256::new();
                read_file(path, &counter, &mut bufs.disk, cx, |b| h.update(b))?;
                h.finalize()[..] == want[..]
            }
            Check::Crc32(want) => {
                let mut h = crc32fast::Hasher::new();
                read_file(path, &counter, &mut bufs.disk, cx, |b| h.update(b))?;
                h.finalize() == want
            }
            Check::Decode if matches!(e.kind, EntryKind::Hardlink { .. }) => {
                links.push((id, path));
                continue;
            }
            Check::Decode => {
                decode.insert(id, path.to_path_buf());
                continue;
            }
        };
        meter.entries_done += 1;
        if !same {
            differ.insert(id);
        }
    }
    if !decode.is_empty() {
        let sel = Selection::ids(decode.keys().copied());
        let mut sink = Against {
            files: &decode,
            counter: counter.clone(),
            bufs: &mut bufs,
            differ: &mut differ,
        };
        let mut mcx = MeteredCtx::new(cx, &meter);
        reader.extract(&sel, &mut sink, &mut mcx)?;
    }
    // A hard link's bytes are its target's, read through the link.
    for (id, path) in links {
        let mut mcx = MeteredCtx::new(cx, &meter);
        let mut data = reader.open_entry(id, &mut mcx)?;
        if !same_bytes(&mut data, path, &counter, &mut bufs, &mut mcx)? {
            differ.insert(id);
        }
    }
    Ok(differ)
}

/// Read buffers, kept from one file to the next.
struct Buffers {
    entry: Vec<u8>,
    disk: Vec<u8>,
}

impl Buffers {
    fn new() -> Self {
        Self {
            entry: vec![0; BUF_SIZE],
            disk: vec![0; BUF_SIZE],
        }
    }
}

/// Compares each entry the reader hands it with its file.
struct Against<'a> {
    files: &'a HashMap<usize, PathBuf>,
    counter: Counter,
    bufs: &'a mut Buffers,
    differ: &'a mut HashSet<usize>,
}

impl EntrySink for Against<'_> {
    fn entry(&mut self, e: &Entry, data: &mut dyn Read, cx: &mut dyn Ctx) -> Result<()> {
        let Some(path) = self.files.get(&e.id) else {
            return Ok(());
        };
        if !same_bytes(data, path, &self.counter, self.bufs, cx)? {
            self.differ.insert(e.id);
        }
        Ok(())
    }
}

fn open(path: &Path) -> Result<File> {
    File::open(path).map_err(|e| Error::io(format!("reading {}", path.display()), &e))
}

/// Reads into `buf` until it's full or the input ends.
fn fill(r: &mut dyn Read, buf: &mut [u8]) -> io::Result<usize> {
    let mut n = 0;
    while n < buf.len() {
        match r.read(&mut buf[n..]) {
            Ok(0) => break,
            Ok(k) => n += k,
            Err(e) if e.kind() == io::ErrorKind::Interrupted => {}
            Err(e) => return Err(e),
        }
    }
    Ok(n)
}

/// Feeds a file's bytes to `f`.
fn read_file(
    path: &Path,
    counter: &Counter,
    buf: &mut [u8],
    cx: &mut dyn Ctx,
    mut f: impl FnMut(&[u8]),
) -> Result<()> {
    let mut file = open(path)?;
    loop {
        cx.check()?;
        let n = fill(&mut file, buf)
            .map_err(|e| Error::io(format!("reading {}", path.display()), &e))?;
        if n == 0 {
            return Ok(());
        }
        counter.add(n as u64);
        f(&buf[..n]);
    }
}

/// Whether `data` holds the file's bytes. All of `data` is read either way.
fn same_bytes(
    data: &mut dyn Read,
    path: &Path,
    counter: &Counter,
    bufs: &mut Buffers,
    cx: &mut dyn Ctx,
) -> Result<bool> {
    let mut file = open(path)?;
    loop {
        cx.check()?;
        let n = fill(data, &mut bufs.entry).map_err(|e| read_error(&e))?;
        // At the entry's end, one more byte says whether the file goes on.
        let want = n.max(1);
        let m = fill(&mut file, &mut bufs.disk[..want])
            .map_err(|e| Error::io(format!("reading {}", path.display()), &e))?;
        counter.add(m as u64);
        if n == 0 {
            return Ok(m == 0);
        }
        if m != n || bufs.entry[..n] != bufs.disk[..n] {
            drain(data, cx)?;
            return Ok(false);
        }
    }
}

/// Refuses a plan whose archive would hold a path under a file: a new entry under a file that
/// stays, or an entry that stays under a file from disk where a folder was.
fn clashes(
    name: &str,
    entries: &[Entry],
    gone: &HashSet<usize>,
    news: &[Planned],
    delete: bool,
) -> Result<()> {
    let kept = || entries.iter().filter(|e| !gone.contains(&e.id));
    let kept_files: HashMap<String, &str> = kept()
        .filter(|e| !e.is_dir())
        .map(|e| (key(&e.path), e.path.as_str()))
        .collect();
    for n in news {
        if let Some(file) = parents(&key(&n.entry.path)).find_map(|q| kept_files.get(q)) {
            return Err(Error::new(
                ErrorKind::Conflict,
                format!(
                    "`{file}` is a file in {name}, so `{}` can't go under it",
                    n.entry.path
                ),
            ));
        }
    }
    let new_files: HashSet<String> = news
        .iter()
        .filter(|n| n.entry.kind != NewKind::Dir)
        .map(|n| key(&n.entry.path))
        .collect();
    if new_files.is_empty() {
        return Ok(());
    }
    for e in kept() {
        let k = key(&e.path);
        if let Some(file) = parents(&k).find(|q| new_files.contains(*q)) {
            let hint = if delete {
                ""
            } else {
                "; pass `delete` to take out what is under it"
            };
            return Err(Error::new(
                ErrorKind::Conflict,
                format!(
                    "`{file}` is a file on disk, but {name} has `{}` under it{hint}",
                    e.path.trim_end_matches('/')
                ),
            ));
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn roots_and_dirs() {
        assert!(under("src/a", "src"));
        assert!(under("src", "src"));
        assert!(!under("srcs/a", "src"));
        assert!(under("anything", ""));
        assert_eq!(below("backup/src/a.txt", "backup"), "src/a.txt");
        assert_eq!(below("a/b/src/x/", "a/b"), "src/x");
        assert_eq!(below("src/a.txt", ""), "src/a.txt");
    }

    #[test]
    fn times_within_a_precision() {
        let t = SystemTime::UNIX_EPOCH + Duration::from_secs(1_700_000_000);
        let s = Duration::from_secs(1);
        assert!(within(t, t + Duration::from_millis(999), s));
        assert!(within(t + Duration::from_millis(999), t, s));
        assert!(!within(t, t + s, s));
        // Exact: Windows keeps 100 ns, so the smallest step it has.
        let exact = Duration::from_nanos(1);
        assert!(!within(t, t + Duration::from_nanos(100), exact));
        assert!(within(t, t, exact));
    }
}
