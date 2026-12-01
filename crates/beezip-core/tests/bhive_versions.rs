//! A `.bhive` edited in place, and its versions (docs/M15.md §3, §5; docs/bhive.md §3.3, §6.3):
//! edits that append and keep every version readable, an edit that fails leaving the file as
//! it was, an edit cut short read at the version before it and repaired, compacting, and a
//! changed file that dedups against its old version. The fixtures of `tests/fixtures/bhive-m15`
//! whose names start `versions-` and `cut-` are checked at the end.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    cell::Cell,
    collections::BTreeMap,
    fs,
    io::Read,
    path::{Path, PathBuf},
};

use beezip_core::{
    AddOptions, ArchiveReader, CreateOptions, Ctx, EditOp, EditOptions, EditReport, EntryKind,
    ErrorKind, OpenOptions, OverwriteChoice, OverwritePolicy, Progress, Selection, SimpleCtx,
    WriteSpec,
    format::bhive::{
        self, BhiveReader, BhiveWriteOptions, CompactOptions, Level,
        crypt::{Labelled, Recipient, Strength, recovery},
    },
    ops,
    source::Source,
};
use zeroize::Zeroizing;

const HONEY: &str = "honey";
const DIGITS: &str = "000011-000022-000033-000044-000055-000066-000077-000088";

/// Bytes with no pattern.
fn noise(len: usize, seed: u64) -> Vec<u8> {
    let mut s = seed.wrapping_mul(0x9E37_79B9_7F4A_7C15) | 1;
    let mut v = Vec::with_capacity(len + 8);
    while v.len() < len {
        s ^= s << 13;
        s ^= s >> 7;
        s ^= s << 17;
        v.extend_from_slice(&s.to_le_bytes());
    }
    v.truncate(len);
    v
}

fn ctx(answer: Option<&str>) -> SimpleCtx {
    match answer {
        Some(a) => SimpleCtx::new().with_password(a),
        None => SimpleCtx::new(),
    }
}

/// Level `level`, in cells of `cell` bytes, the level given (an edit that keeps it is in place).
fn spec(level: Level, cell: u32) -> WriteSpec {
    WriteSpec::Bhive(BhiveWriteOptions {
        level,
        threads: 2,
        cell_size: Some(cell),
        ..BhiveWriteOptions::default()
    })
}

/// A password at a cost a test can afford, and a recovery key.
fn ways() -> Vec<Labelled> {
    vec![
        Labelled {
            recipient: Recipient::Password {
                password: Zeroizing::new(HONEY.to_owned()),
                strength: Strength::Cost {
                    memory_kib: 256,
                    passes: 1,
                    lanes: 2,
                },
            },
            label: Some("Password".into()),
        },
        Labelled {
            recipient: Recipient::RecoveryKey(recovery::parse(DIGITS).unwrap()),
            label: Some("Recovery key".into()),
        },
    ]
}

/// What an edit of an archive created with `sp` is given: its level and cells, and no ways in,
/// so that an encrypted one keeps its own.
fn editing(sp: &WriteSpec) -> WriteSpec {
    match sp {
        WriteSpec::Bhive(o) => WriteSpec::Bhive(BhiveWriteOptions {
            protection: None,
            ..o.clone()
        }),
        other => other.clone(),
    }
}

fn sealed(level: Level, cell: u32) -> WriteSpec {
    WriteSpec::Bhive(BhiveWriteOptions {
        protection: Some(bhive::crypt::Protection::New(ways())),
        ..match spec(level, cell) {
            WriteSpec::Bhive(o) => o,
            _ => unreachable!(),
        }
    })
}

/// Writes `files` under `dir`.
fn write_tree(dir: &Path, files: &[(&str, Vec<u8>)]) {
    for (path, data) in files {
        let p = dir.join(path);
        fs::create_dir_all(p.parent().unwrap()).unwrap();
        fs::write(&p, data).unwrap();
    }
}

fn create(archive: &Path, inputs: &[PathBuf], spec: &WriteSpec) {
    ops::create(
        archive,
        inputs,
        spec,
        &CreateOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
}

fn edit_as(
    archive: &Path,
    op: &EditOp,
    spec: &WriteSpec,
    cx: &mut dyn Ctx,
) -> beezip_core::Result<EditReport> {
    ops::edit(
        archive,
        op,
        &mut |_| Ok(spec.clone()),
        &EditOptions::default(),
        cx,
    )
}

fn edit(archive: &Path, op: &EditOp, spec: &WriteSpec, answer: Option<&str>) -> EditReport {
    edit_as(archive, op, spec, &mut ctx(answer)).unwrap()
}

fn add(inputs: &[PathBuf], dir: &str) -> EditOp {
    EditOp::Add(AddOptions {
        inputs: inputs.to_vec(),
        dir: dir.into(),
        overwrite: OverwritePolicy::Always,
        ..AddOptions::default()
    })
}

fn remove(paths: &[&str]) -> EditOp {
    let paths: Vec<String> = paths.iter().map(|p| (*p).to_owned()).collect();
    EditOp::Remove(Selection::new(&paths, &[], &[]).unwrap())
}

fn rename(from: &str, to: &str) -> EditOp {
    EditOp::Rename {
        from: from.into(),
        to: to.into(),
    }
}

fn reader_at(archive: &Path, version: Option<u32>, answer: Option<&str>) -> BhiveReader {
    try_reader(archive, version, answer).0.unwrap()
}

/// The reader and the warnings opening it gave.
fn try_reader(
    archive: &Path,
    version: Option<u32>,
    answer: Option<&str>,
) -> (beezip_core::Result<BhiveReader>, Vec<String>) {
    let opts = OpenOptions {
        version,
        ..OpenOptions::default()
    };
    let mut cx = ctx(answer);
    let r = Source::new(archive, Vec::new(), &opts).and_then(|s| BhiveReader::open(s, &mut cx));
    (r, cx.warnings)
}

/// Every file of version `version` (the current one for `None`), by path.
fn contents(archive: &Path, version: Option<u32>, answer: Option<&str>) -> Files {
    let mut r = reader_at(archive, version, answer);
    let mut cx = ctx(answer);
    let entries = r.entries(&mut cx).unwrap().to_vec();
    let mut out = BTreeMap::new();
    for e in entries.iter().filter(|e| e.kind == EntryKind::File) {
        let mut data = Vec::new();
        r.open_entry(e.id, &mut cx)
            .unwrap()
            .read_to_end(&mut data)
            .unwrap();
        out.insert(e.path.clone(), data);
    }
    out
}

type Files = BTreeMap<String, Vec<u8>>;

fn tested(archive: &Path, version: Option<u32>, answer: Option<&str>) {
    let opts = OpenOptions {
        version,
        ..OpenOptions::default()
    };
    let t = ops::test(archive, &Selection::all(), &opts, &mut ctx(answer)).unwrap();
    assert!(t.ok(), "{version:?}: {:?}", t.errors);
}

/// Four edits of an archive of three files, each kept as a version: what each version holds,
/// and the file's length after each.
struct Edited {
    archive: PathBuf,
    versions: Vec<Files>,
    lengths: Vec<u64>,
    _root: tempfile::TempDir,
}

/// Creates `a.bin`, `b.bin` and `c.txt` in cells of 8 KiB, then adds `d.bin`, renames `b.bin`,
/// removes `c.txt` and replaces `a.bin` with a changed copy: five versions.
fn edited(made: &WriteSpec, answer: Option<&str>) -> Edited {
    let spec_ = &editing(made);
    let root = tempfile::tempdir().unwrap();
    let input = root.path().join("in");
    let a = noise(20_000, 1);
    write_tree(
        &input,
        &[
            ("a.bin", a.clone()),
            ("b.bin", noise(5000, 2)),
            ("c.txt", b"three".to_vec()),
        ],
    );
    let archive = root.path().join("v.bhive");
    create(&archive, std::slice::from_ref(&input), made);
    let mut versions = vec![contents(&archive, None, answer)];
    let mut lengths = vec![fs::metadata(&archive).unwrap().len()];
    let mut step = |op: EditOp| {
        let before = fs::read(&archive).unwrap();
        let r = edit(&archive, &op, spec_, answer);
        assert!(r.in_place, "{r:?}");
        let after = fs::read(&archive).unwrap();
        // Nothing before the old end changes: an edit only appends.
        assert_eq!(after[..before.len()], before[..], "{op:?}");
        assert_eq!(r.bytes_after, after.len() as u64);
        versions.push(contents(&archive, None, answer));
        lengths.push(after.len() as u64);
    };
    let more = root.path().join("more");
    write_tree(&more, &[("d.bin", noise(9000, 4))]);
    step(add(&[more.join("d.bin")], "in"));
    step(rename("in/b.bin", "in/bb.bin"));
    step(remove(&["in/c.txt"]));
    let mut changed = a.clone();
    changed[10_000..10_010].copy_from_slice(b"0123456789");
    write_tree(&more, &[("a.bin", changed)]);
    step(add(&[more.join("a.bin")], "in"));
    Edited {
        archive,
        versions,
        lengths,
        _root: root,
    }
}

/// Each edit appends a version; each version reads, tests and lists as it was; the chain of
/// section 7 numbers them, and says when each was written.
#[test]
fn edits_append_and_every_version_stays_readable() {
    for (sp, answer) in [
        (spec(Level::Balanced, 8 << 10), None),
        (sealed(Level::Fast, 8 << 10), Some(HONEY)),
    ] {
        let e = edited(&sp, answer);
        assert_eq!(e.versions.len(), 5);
        let mut r = reader_at(&e.archive, None, answer);
        let mut cx = ctx(answer);
        let listed = r.versions(&mut cx).unwrap();
        assert_eq!(listed.len(), 5);
        for (i, v) in listed.iter().enumerate() {
            assert_eq!(v.number, i as u32 + 1);
            assert_eq!(v.length, e.lengths[i]);
            assert!(v.index_offset < v.length);
            assert_eq!(v.written.is_some(), i > 0, "{v:?}");
            assert!(!v.signed);
        }
        let entries: Vec<u64> = listed.iter().map(|v| v.entries).collect();
        // Three files and their folder; one more; as many; one fewer; as many.
        assert_eq!(entries, [4, 5, 5, 4, 4]);
        assert!(listed[1].written <= listed[4].written);
        let h = r.history(&mut cx).unwrap();
        assert_eq!((h.version, h.versions, h.cut_short), (5, 5, None));
        // The old a.bin's cell, c.txt's bytes and four index blocks.
        assert!(h.earlier_bytes > 300, "{h:?}");

        for (i, want) in e.versions.iter().enumerate() {
            let n = i as u32 + 1;
            assert_eq!(&contents(&e.archive, Some(n), answer), want, "version {n}");
            tested(&e.archive, Some(n), answer);
            let mut r = reader_at(&e.archive, Some(n), answer);
            let h = r.history(&mut ctx(answer)).unwrap();
            assert_eq!((h.version, h.versions), (n, 5));
        }
        // No version 0 or 6.
        for n in [0, 6] {
            let e = try_reader(&e.archive, Some(n), answer).0.err().unwrap();
            assert_eq!(e.kind, ErrorKind::InvalidArgs, "{e}");
        }
    }
}

/// A rename or a remove writes an index and a footer, nothing else; an add writes the new
/// file's cells too. The cells already there are never written again.
#[test]
fn rename_and_remove_write_only_an_index() {
    let e = edited(&spec(Level::Balanced, 8 << 10), None);
    let r = reader_at(&e.archive, None, None);
    // Cells of the first version, then d.bin's, then the changed a.bin's.
    let cells = r.cells().len();
    let first = reader_at(&e.archive, Some(1), None).cells().len();
    let second = reader_at(&e.archive, Some(2), None).cells().len();
    assert!(second > first);
    assert_eq!(reader_at(&e.archive, Some(3), None).cells().len(), second);
    assert_eq!(reader_at(&e.archive, Some(4), None).cells().len(), second);
    assert!(cells > second);
    // The rename's and the remove's appends are an index block and a footer each: four
    // entries, three files' hashes, sections 1 and 7.
    for n in [2, 3] {
        let grew = e.lengths[n] - e.lengths[n - 1];
        assert!(grew < 600, "version {}: {grew} bytes", n + 1);
    }
}

/// A context that cancels its job after `left` looks, noting how long `watch` had grown by then.
struct CancelAfter {
    left: Cell<u64>,
    inner: SimpleCtx,
    watch: PathBuf,
    longest: Cell<u64>,
}

impl Ctx for CancelAfter {
    fn is_cancelled(&self) -> bool {
        let left = self.left.get();
        self.left.set(left.saturating_sub(1));
        let len = fs::metadata(&self.watch).map_or(0, |m| m.len());
        self.longest.set(self.longest.get().max(len));
        left == 0
    }

    fn progress(&mut self, p: &Progress) {
        self.inner.progress(p);
    }

    fn warn(&mut self, message: String) {
        self.inner.warn(message);
    }

    fn password(&mut self, entry: Option<&str>, attempt: u32) -> beezip_core::Result<String> {
        self.inner.password(entry, attempt)
    }

    fn overwrite(&mut self, existing: &Path) -> beezip_core::Result<OverwriteChoice> {
        self.inner.overwrite(existing)
    }
}

/// An edit cancelled at any point leaves the archive byte for byte as it was: what it appended
/// is cut off (docs/bhive.md §3.3). On one thread, the job looks before each cell it writes.
#[test]
fn a_cancelled_edit_leaves_the_archive_as_it_was() {
    for (sp, answer) in [
        (spec(Level::Fast, 4 << 10), None),
        (sealed(Level::Fast, 4 << 10), Some(HONEY)),
    ] {
        let e = edited(&sp, answer);
        let sp = match editing(&sp) {
            WriteSpec::Bhive(o) => WriteSpec::Bhive(BhiveWriteOptions { threads: 1, ..o }),
            _ => unreachable!(),
        };
        let before = fs::read(&e.archive).unwrap();
        let big = e._root.path().join("big.bin");
        fs::write(&big, noise(400_000, 9)).unwrap();
        let (mut cancelled, mut cut_back) = (0, 0);
        for left in 0.. {
            let mut cx = CancelAfter {
                left: Cell::new(left),
                inner: ctx(answer),
                watch: e.archive.clone(),
                longest: Cell::new(0),
            };
            match edit_as(
                &e.archive,
                &add(std::slice::from_ref(&big), ""),
                &sp,
                &mut cx,
            ) {
                Err(err) => {
                    assert_eq!(err.kind, ErrorKind::Cancelled, "{err}");
                    assert!(fs::read(&e.archive).unwrap() == before, "after {left}");
                    cancelled += 1;
                    cut_back += u32::from(cx.longest.get() > before.len() as u64);
                }
                Ok(r) => {
                    // Far enough along, the edit finished: it is the next version.
                    assert!(r.in_place);
                    assert!(fs::read(&e.archive).unwrap().starts_with(&before));
                    let f = fs::OpenOptions::new().write(true).open(&e.archive).unwrap();
                    f.set_len(before.len() as u64).unwrap();
                    break;
                }
            }
        }
        assert!(cancelled > 20 && cut_back > 10, "{cancelled}, {cut_back}");
        assert_eq!(contents(&e.archive, None, answer), e.versions[4]);
    }
}

/// The file is locked while it is edited: with another writer holding it, the edit is refused
/// and the archive left as it was.
#[test]
fn an_archive_held_by_another_writer_isnt_edited() {
    let e = edited(&spec(Level::Fast, 8 << 10), None);
    let before = fs::read(&e.archive).unwrap();
    let held = fs::OpenOptions::new()
        .read(true)
        .write(true)
        .open(&e.archive)
        .unwrap();
    #[cfg(not(windows))]
    held.lock().unwrap();
    let err = edit_as(
        &e.archive,
        &rename("in/d.bin", "in/e.bin"),
        &spec(Level::Fast, 8 << 10),
        &mut SimpleCtx::new(),
    )
    .unwrap_err();
    assert_eq!(err.kind, ErrorKind::Io, "{err}");
    assert!(err.message.contains("another program"), "{err}");
    drop(held);
    assert!(fs::read(&e.archive).unwrap() == before);
    edit(
        &e.archive,
        &rename("in/d.bin", "in/e.bin"),
        &spec(Level::Fast, 8 << 10),
        None,
    );
}

/// Cut anywhere in an append, the file opens at the version before it, says so, and refuses
/// edits until it is repaired; repairing cuts it back to that version. A file that ends in a
/// complete version is left as it is.
#[test]
fn an_append_cut_short_opens_at_the_version_before_and_is_repaired() {
    for (sp, answer) in [
        (spec(Level::Balanced, 4 << 10), None),
        (sealed(Level::Balanced, 4 << 10), Some(HONEY)),
    ] {
        let e = edited(&sp, answer);
        let bytes = fs::read(&e.archive).unwrap();
        let dir = tempfile::tempdir().unwrap();
        let cut = dir.path().join("cut.bhive");
        // Cut in the last append (the changed a.bin's cells, its index, its footer).
        let (from, to) = (e.lengths[3], e.lengths[4]);
        let mut points: Vec<u64> = (from + 1..to).step_by(997).collect();
        points.extend([from + 1, to - 16, to - 1]);
        for at in points {
            fs::write(&cut, &bytes[..at as usize]).unwrap();
            let (r, warnings) = try_reader(&cut, None, answer);
            let mut r = r.unwrap();
            assert_eq!(r.cut_short(), Some(at - from), "cut at {at}");
            assert_eq!(warnings.len(), 1, "{warnings:?}");
            assert!(warnings[0].contains("cut short"), "{warnings:?}");
            let h = r.history(&mut ctx(answer)).unwrap();
            assert_eq!(
                (h.version, h.versions, h.cut_short),
                (4, 4, Some(at - from))
            );
            drop(r);
            assert_eq!(contents(&cut, None, answer), e.versions[3], "cut at {at}");
            let err = edit_as(
                &cut,
                &rename("in/d.bin", "in/e.bin"),
                &editing(&sp),
                &mut ctx(answer),
            )
            .unwrap_err();
            assert_eq!(err.kind, ErrorKind::UnsupportedOperation, "{err}");
        }
        let at = to - 1;
        fs::write(&cut, &bytes[..at as usize]).unwrap();
        let open = OpenOptions::default();
        let r = bhive::repair(&cut, &open, &mut ctx(answer)).unwrap();
        assert_eq!((r.bytes_before, r.bytes_after, r.version), (at, from, 4));
        assert!(fs::read(&cut).unwrap() == bytes[..from as usize]);
        let (r, warnings) = try_reader(&cut, None, answer);
        assert!(r.unwrap().cut_short().is_none() && warnings.is_empty());
        // Whole: nothing to do.
        let again = bhive::repair(&cut, &open, &mut ctx(answer)).unwrap();
        assert_eq!((again.bytes_before, again.bytes_after), (from, from));
        edit(&cut, &rename("in/d.bin", "in/e.bin"), &editing(&sp), answer);
        assert_eq!(
            reader_at(&cut, None, answer)
                .versions(&mut ctx(answer))
                .unwrap()
                .len(),
            5
        );
    }
}

/// Without a complete version (cut inside the first one), there is nothing to go back to:
/// opening is `Corrupt` unless recovering, and repairing refuses.
#[test]
fn a_file_without_a_complete_version_isnt_repaired() {
    let e = edited(&spec(Level::Fast, 8 << 10), None);
    let bytes = fs::read(&e.archive).unwrap();
    let dir = tempfile::tempdir().unwrap();
    let cut = dir.path().join("cut.bhive");
    fs::write(&cut, &bytes[..e.lengths[0] as usize - 1]).unwrap();
    assert_eq!(
        try_reader(&cut, None, None).0.err().unwrap().kind,
        ErrorKind::Corrupt
    );
    let err = bhive::repair(&cut, &OpenOptions::default(), &mut SimpleCtx::new()).unwrap_err();
    assert_eq!(err.kind, ErrorKind::Corrupt, "{err}");
    assert_eq!(fs::metadata(&cut).unwrap().len(), e.lengths[0] - 1);
}

/// Compacting writes the current version anew, without what only earlier ones used; an archive
/// with nothing to drop is left as it is; keeping earlier versions isn't built yet.
#[test]
fn compacting_drops_the_earlier_versions() {
    for (sp, answer) in [
        (spec(Level::Balanced, 8 << 10), None),
        (sealed(Level::Balanced, 8 << 10), Some(HONEY)),
    ] {
        let e = edited(&sp, answer);
        let before = fs::metadata(&e.archive).unwrap().len();
        let earlier = reader_at(&e.archive, None, answer)
            .history(&mut ctx(answer))
            .unwrap()
            .earlier_bytes;
        let opts = CompactOptions::default();
        let c = bhive::compact(&e.archive, &opts, &mut ctx(answer)).unwrap();
        assert_eq!((c.bytes_before, c.versions), (before, 1));
        assert!(c.bytes_after < before, "{c:?}");
        // What earlier versions used went, give or take the new records' journals.
        assert!(before - c.bytes_after + 200 >= earlier, "{c:?}, {earlier}");
        assert_eq!(contents(&e.archive, None, answer), e.versions[4]);
        let mut r = reader_at(&e.archive, None, answer);
        let h = r.history(&mut ctx(answer)).unwrap();
        assert_eq!((h.version, h.versions, h.earlier_bytes), (1, 1, 0));
        drop(r);
        let again = bhive::compact(&e.archive, &opts, &mut ctx(answer)).unwrap();
        assert_eq!(again.bytes_before, again.bytes_after);
    }
}

/// Each version's files, their hashes as section 4 gives them, its comment and when it was
/// written: what a version kept by compacting must still say.
fn version_of(
    archive: &Path,
    n: u32,
    answer: Option<&str>,
) -> (Files, Vec<Option<[u8; 32]>>, Option<String>) {
    let mut r = reader_at(archive, Some(n), answer);
    let entries = r.entries(&mut ctx(answer)).unwrap().to_vec();
    let hashes = entries.iter().map(|e| r.sha256(e.id)).collect();
    let comment = r.comment().map(str::to_owned);
    drop(r);
    (contents(archive, Some(n), answer), hashes, comment)
}

/// Compacting that keeps the latest `N` earlier versions writes them and the current one as a
/// chain of their own: each reads as it did, entries, bytes, hashes, comment and time; the
/// versions before them are gone, and with them the cells only they used. Keeping more than
/// the file has keeps them all. The archive is then edited in place as any other.
#[test]
fn compacting_keeps_the_latest_versions() {
    for (sp, answer) in [
        (spec(Level::Balanced, 8 << 10), None),
        (sealed(Level::Fast, 8 << 10), Some(HONEY)),
    ] {
        let e = edited(&sp, answer);
        let size = fs::metadata(&e.archive).unwrap().len();
        let was: Vec<_> = (1..=5).map(|n| version_of(&e.archive, n, answer)).collect();
        let times: Vec<_> = reader_at(&e.archive, None, answer)
            .versions(&mut ctx(answer))
            .unwrap()
            .into_iter()
            .map(|v| v.written)
            .collect();
        for keep in [1u32, 2, 3, 10] {
            let copy = e._root.path().join(format!("keep{keep}.bhive"));
            fs::copy(&e.archive, &copy).unwrap();
            let opts = CompactOptions {
                keep_versions: keep,
                ..CompactOptions::default()
            };
            let mut cx = ctx(answer);
            let c = bhive::compact(&copy, &opts, &mut cx).unwrap();
            let kept = (keep + 1).min(5);
            assert_eq!(c.versions, kept, "keep {keep}");
            assert!(
                cx.warnings.iter().all(|w| w.contains("cut short")),
                "{:?}",
                cx.warnings
            );
            let listed = reader_at(&copy, None, answer)
                .versions(&mut ctx(answer))
                .unwrap();
            assert_eq!(listed.len() as u32, kept, "keep {keep}");
            let skip = 5 - kept as usize;
            for (n, v) in listed.iter().enumerate() {
                assert_eq!(v.written, times[skip + n], "keep {keep}, version {}", n + 1);
                assert_eq!(
                    version_of(&copy, n as u32 + 1, answer),
                    was[skip + n],
                    "keep {keep}, version {}",
                    n + 1
                );
                tested(&copy, Some(n as u32 + 1), answer);
            }
            let err = try_reader(&copy, Some(kept + 1), answer).0.err().unwrap();
            assert_eq!(err.kind, ErrorKind::InvalidArgs, "{err}");
            let after = fs::metadata(&copy).unwrap().len();
            // Keeping only the last two drops the first version's c.txt and old a.bin cells.
            if keep == 1 {
                assert!(after < size, "{after} of {size}");
            }
            // The Python reader follows the new chain and reads each version.
            if let Some(python) = python() {
                for args in [vec!["versions"], vec!["test", "--version", "1"]] {
                    let mut cmd = std::process::Command::new(&python);
                    cmd.arg("-I")
                        .arg(repo().join("docs/bhive_reader.py"))
                        .arg(args[0])
                        .arg(&copy)
                        .args(&args[1..]);
                    if let Some(p) = answer {
                        cmd.args(["--password", p]);
                    }
                    let out = cmd.output().unwrap();
                    let err = String::from_utf8_lossy(&out.stderr);
                    assert!(out.status.success(), "{args:?}: {err}");
                    if args[0] == "versions" {
                        let lines = String::from_utf8_lossy(&out.stdout).lines().count();
                        assert_eq!(lines as u32, kept);
                    }
                }
            }
            // And it is edited in place as any other.
            let r = edit(
                &copy,
                &rename("in/d.bin", "in/e.bin"),
                &editing(&sp),
                answer,
            );
            assert!(r.in_place);
            let n = reader_at(&copy, None, answer)
                .versions(&mut ctx(answer))
                .unwrap()
                .len() as u32;
            assert_eq!(n, kept + 1);
            assert_eq!(version_of(&copy, kept, answer), was[4]);
        }
    }
}

/// An edit that changes the level, or the ways in, writes a new file with one version.
#[test]
fn a_new_level_writes_a_new_file() {
    let e = edited(&spec(Level::Balanced, 8 << 10), None);
    let mut cx = SimpleCtx::new();
    let r = edit_as(
        &e.archive,
        &rename("in/d.bin", "in/e.bin"),
        &spec(Level::High, 8 << 10),
        &mut cx,
    )
    .unwrap();
    assert!(!r.in_place);
    assert_eq!(cx.warnings.len(), 1, "{:?}", cx.warnings);
    assert!(
        cx.warnings[0].contains("earlier versions"),
        "{:?}",
        cx.warnings
    );
    assert_eq!(r.earlier_bytes, Some(0));
    let mut r = reader_at(&e.archive, None, None);
    assert_eq!(r.level(), Some(Level::High));
    assert_eq!(r.versions(&mut SimpleCtx::new()).unwrap().len(), 1);
}

/// A changed file's new version dedups against its old one (docs/M15.md §5): a few changed
/// spots in a big file add those spots' chunks, not the file; at level None, which doesn't
/// share chunks, the whole file is stored again.
#[test]
fn a_changed_file_dedups_against_its_old_version() {
    let root = tempfile::tempdir().unwrap();
    let input = root.path().join("disk");
    let image = noise(3 << 20, 7);
    write_tree(&input, &[("image.raw", image.clone())]);
    let mut changed = image.clone();
    for at in [100_000usize, 1_500_000, 3_000_000] {
        changed[at..at + 64].copy_from_slice(&[0xEE; 64]);
    }
    let later = root.path().join("later");
    write_tree(&later, &[("image.raw", changed.clone())]);
    for level in [Level::Fast, Level::None] {
        let sp = spec(level, 1 << 20);
        let archive = root.path().join(format!("{level:?}.bhive"));
        create(&archive, std::slice::from_ref(&input), &sp);
        let r = edit(
            &archive,
            &add(&[later.join("image.raw")], "disk"),
            &sp,
            None,
        );
        assert!(r.in_place);
        let added = r.bytes_after - r.bytes_before;
        match level {
            // Three chunks of about 16 KiB each, and the index.
            Level::None => assert!(added > 3 << 20, "{added}"),
            _ => assert!(added < 200_000, "{added}"),
        }
        assert_eq!(contents(&archive, None, None)["disk/image.raw"], changed);
        assert_eq!(contents(&archive, Some(1), None)["disk/image.raw"], image);
        tested(&archive, None, None);
    }

    // The same update on one thread and on eight appends the same cells: the old version's
    // chunks are remembered in order, however many threads cut them.
    let mut appended = Vec::new();
    for threads in [1, 8] {
        let sp = match spec(Level::Fast, 256 << 10) {
            WriteSpec::Bhive(o) => WriteSpec::Bhive(BhiveWriteOptions { threads, ..o }),
            _ => unreachable!(),
        };
        let archive = root.path().join(format!("{threads}.bhive"));
        create(&archive, std::slice::from_ref(&input), &sp);
        let r = edit(
            &archive,
            &add(&[later.join("image.raw")], "disk"),
            &sp,
            None,
        );
        let bytes = fs::read(&archive).unwrap();
        appended.push(bytes[r.bytes_before as usize..index_at(&bytes)].to_vec());
    }
    assert!(appended[0] == appended[1]);
}

// The fixtures (tests/fixtures/bhive-m15, `versions-` and `cut-`): archives BeeZip edited in
// place, and the same with an append cut short. `versions-manifest.json` says what each version
// holds. Written by `write_the_fixtures`, run by hand: the times in section 7 are when they were
// written, so the files aren't made again byte for byte, and are kept as they are.

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn fixture_dir() -> PathBuf {
    repo().join("tests/fixtures/bhive-m15")
}

fn sha256(data: &[u8]) -> String {
    use sha2::Digest;
    sha2::Sha256::digest(data)
        .iter()
        .map(|b| format!("{b:02x}"))
        .collect()
}

/// Each entry of version `version`: kind, path, size and its bytes' SHA-256, as the manifest
/// records them.
fn listing(archive: &Path, version: Option<u32>, answer: Option<&str>) -> serde_json::Value {
    let mut r = reader_at(archive, version, answer);
    let mut cx = ctx(answer);
    let entries = r.entries(&mut cx).unwrap().to_vec();
    let mut out = Vec::new();
    for e in &entries {
        let mut v = serde_json::json!({ "path": e.path.trim_end_matches('/') });
        match e.kind {
            EntryKind::Dir => v["kind"] = "folder".into(),
            _ => {
                let mut data = Vec::new();
                r.open_entry(e.id, &mut cx)
                    .unwrap()
                    .read_to_end(&mut data)
                    .unwrap();
                v["kind"] = "file".into();
                v["size"] = data.len().into();
                v["sha256"] = sha256(&data).into();
            }
        }
        out.push(v);
    }
    out.into()
}

/// A tree of a few files with times of their own, in `dir/tree`.
fn fixture_tree(dir: &Path) -> PathBuf {
    let tree = dir.join("tree");
    let text: String = (0..600)
        .map(|i| format!("line {i} of the hive\n"))
        .collect();
    write_tree(
        &tree,
        &[
            ("a.txt", text.into_bytes()),
            ("b.bin", noise(6000, 21)),
            ("c.txt", b"charlie\n".to_vec()),
        ],
    );
    fs::create_dir_all(tree.join("empty")).unwrap();
    for (i, name) in ["a.txt", "b.bin", "c.txt", "empty"].iter().enumerate() {
        let t = filetime::FileTime::from_unix_time(1_767_225_600 + i as i64 * 3600, 0);
        filetime::set_file_mtime(tree.join(name), t).unwrap();
    }
    tree
}

/// The offset a file's footer gives: where its last index block starts.
fn index_at(b: &[u8]) -> usize {
    let f = &b[b.len() - 16..];
    u64::from_le_bytes(f[..8].try_into().unwrap()) as usize
}

/// Writes the fixtures, and the manifest that says what they hold.
#[test]
#[ignore = "writes tests/fixtures/bhive-m15's versions- and cut- files: run by hand"]
fn write_the_fixtures() {
    let out = fixture_dir();
    fs::create_dir_all(&out).unwrap();
    let work = tempfile::tempdir().unwrap();
    let mut records = Vec::new();
    for (name, made, answer) in [
        ("versions-plain.bhive", spec(Level::Balanced, 8 << 10), None),
        (
            "versions-sealed.bhive",
            sealed(Level::Fast, 8 << 10),
            Some(HONEY),
        ),
    ] {
        let dir = work.path().join(name);
        let tree = fixture_tree(&dir);
        let archive = dir.join(name);
        create(&archive, std::slice::from_ref(&tree), &made);
        let sp = editing(&made);
        let more = dir.join("more");
        let mut changed = fs::read(tree.join("a.txt")).unwrap();
        changed[4000..4010].copy_from_slice(b"0123456789");
        write_tree(&more, &[("d.txt", b"delta\n".to_vec()), ("a.txt", changed)]);
        let plain = answer.is_none();
        let ops: Vec<EditOp> = if plain {
            vec![
                add(&[more.join("d.txt")], "tree"),
                rename("tree/b.bin", "tree/bee.bin"),
                remove(&["tree/c.txt"]),
                add(&[more.join("a.txt")], "tree"),
            ]
        } else {
            vec![add(&[more.join("d.txt")], "tree"), remove(&["tree/c.txt"])]
        };
        for op in &ops {
            assert!(edit(&archive, op, &sp, answer).in_place);
        }
        let lengths: Vec<u64> = reader_at(&archive, None, answer)
            .versions(&mut ctx(answer))
            .unwrap()
            .iter()
            .map(|v| v.length)
            .collect();
        let versions: Vec<serde_json::Value> = (1..=ops.len() as u32 + 1)
            .map(|n| {
                serde_json::json!({
                    "length": lengths[n as usize - 1],
                    "entries": listing(&archive, Some(n), answer),
                })
            })
            .collect();
        fs::copy(&archive, out.join(name)).unwrap();
        let mut record = serde_json::json!({ "file": name, "versions": versions });
        if !plain {
            record["passwords"] = serde_json::json!([HONEY]);
            record["recovery_key"] = DIGITS.into();
        }
        // The same, with one more append cut short.
        let whole = fs::read(&archive).unwrap();
        let big = dir.join("big.bin");
        fs::write(&big, noise(30_000, 5)).unwrap();
        let cut = |op: &EditOp, at: &dyn Fn(&[u8], usize) -> usize| {
            fs::write(&archive, &whole).unwrap();
            edit(&archive, op, &sp, answer);
            let longer = fs::read(&archive).unwrap();
            longer[..at(&longer, whole.len())].to_vec()
        };
        let cuts: Vec<(&str, Vec<u8>, &str)> = if plain {
            vec![
                (
                    "cut-cell.bhive",
                    // Inside the second new cell's data, the first whole.
                    cut(&add(std::slice::from_ref(&big), ""), &|_, from| {
                        from + 12_000
                    }),
                    "versions-plain.bhive and an add cut inside its second cell",
                ),
                (
                    "cut-index.bhive",
                    // The new index whole, its footer not written.
                    cut(&rename("tree/d.txt", "tree/dee.txt"), &|b, _| b.len() - 16),
                    "versions-plain.bhive and a rename whose footer wasn't written",
                ),
            ]
        } else {
            vec![(
                "cut-sealed.bhive",
                // Inside the new sealed index.
                cut(&add(std::slice::from_ref(&big), ""), &|b, _| {
                    index_at(b) + 70
                }),
                "versions-sealed.bhive and an add cut inside its index",
            )]
        };
        records.push(record.clone());
        for (file, bytes, what) in cuts {
            fs::write(out.join(file), &bytes).unwrap();
            let mut r = record.clone();
            r["file"] = file.into();
            r["what"] = what.into();
            r["cut_short"] = (bytes.len() - whole.len()).into();
            records.push(r);
        }
    }
    let manifest = serde_json::json!({
        "note": "Written by `write_the_fixtures` (crates/beezip-core/tests/bhive_versions.rs), \
                 run by hand. Each record lists every version, the first first: the file's length \
                 up to its footer and its entries. A cut- file is its versions- file with one \
                 more append cut short: `cut_short` bytes follow its last complete version.",
        "fixtures": records,
    });
    let mut text = serde_json::to_string_pretty(&manifest).unwrap();
    text.push('\n');
    fs::write(out.join("versions-manifest.json"), text).unwrap();
}

fn fixtures() -> Vec<serde_json::Value> {
    let text = fs::read_to_string(fixture_dir().join("versions-manifest.json")).unwrap();
    let v: serde_json::Value = serde_json::from_str(&text).unwrap();
    v["fixtures"].as_array().unwrap().clone()
}

/// Each fixture reads as its record says: every version, the current one by default, what an
/// append cut short left, and, on a copy, repaired and compacted.
#[test]
fn the_fixtures_read_as_their_records_say() {
    let all = fixtures();
    assert_eq!(all.len(), 5);
    let dir = tempfile::tempdir().unwrap();
    for fx in &all {
        let name = fx["file"].as_str().unwrap();
        let path = fixture_dir().join(name);
        let answer = fx["passwords"][0].as_str();
        let versions = fx["versions"].as_array().unwrap();
        let count = versions.len() as u32;
        let last = &versions[count as usize - 1];
        let cut = fx["cut_short"].as_u64();
        let (r, warnings) = try_reader(&path, None, answer);
        let mut r = r.unwrap();
        assert_eq!(r.cut_short(), cut, "{name}");
        assert_eq!(warnings.len(), usize::from(cut.is_some()), "{name}");
        let listed = r.versions(&mut ctx(answer)).unwrap();
        assert_eq!(listed.len() as u32, count, "{name}");
        for (v, want) in listed.iter().zip(versions) {
            assert_eq!(v.length, want["length"].as_u64().unwrap(), "{name}");
            assert_eq!(v.written.is_some(), v.number > 1, "{name}");
        }
        drop(r);
        assert_eq!(listing(&path, None, answer), last["entries"], "{name}");
        for (n, want) in (1..=count).zip(versions) {
            assert_eq!(
                listing(&path, Some(n), answer),
                want["entries"],
                "{name} {n}"
            );
            tested(&path, Some(n), answer);
        }

        let copy = dir.path().join(name);
        fs::copy(&path, &copy).unwrap();
        let end = last["length"].as_u64().unwrap();
        let repaired = bhive::repair(&copy, &OpenOptions::default(), &mut ctx(answer)).unwrap();
        assert_eq!(
            (repaired.bytes_after, repaired.version),
            (end, count),
            "{name}"
        );
        bhive::compact(&copy, &CompactOptions::default(), &mut ctx(answer)).unwrap();
        assert_eq!(listing(&copy, None, answer), last["entries"], "{name}");
        let after = reader_at(&copy, None, answer)
            .versions(&mut ctx(answer))
            .unwrap();
        assert_eq!(after.len(), 1, "{name}");
    }
}

/// A Python 3.14 on PATH, or None (`BEEZIP_REQUIRE_PYTHON=1` makes its absence a failure).
fn python() -> Option<String> {
    for exe in ["python3", "python", "python3.14"] {
        let ok = std::process::Command::new(exe)
            .args(["-I", "-c", "import compression.zstd"])
            .output()
            .is_ok_and(|o| o.status.success());
        if ok {
            return Some(exe.to_owned());
        }
    }
    if std::env::var("BEEZIP_REQUIRE_PYTHON").as_deref() == Ok("1") {
        panic!("the reference reader needs Python 3.14 or later on PATH");
    }
    eprintln!("skipped: no Python 3.14 on PATH for docs/bhive_reader.py");
    None
}

/// docs/bhive_reader.py lists each fixture's versions, and lists and tests each version, as
/// BeeZip does; it reads a cut-short one at its last complete version, and says so.
#[test]
fn the_python_reader_reads_every_version() {
    let Some(python) = python() else {
        return;
    };
    let run = |args: &[&str], fx: &serde_json::Value| {
        let path = fixture_dir().join(fx["file"].as_str().unwrap());
        let mut cmd = std::process::Command::new(&python);
        cmd.arg("-I")
            .arg(repo().join("docs/bhive_reader.py"))
            .arg(args[0])
            .arg(&path)
            .args(&args[1..]);
        if let Some(p) = fx["passwords"][0].as_str() {
            cmd.args(["--password", p]);
        }
        let out = cmd.output().unwrap();
        let err = String::from_utf8_lossy(&out.stderr).into_owned();
        assert!(out.status.success(), "{args:?}: {err}");
        (String::from_utf8(out.stdout).unwrap(), err)
    };
    for fx in &fixtures() {
        let versions = fx["versions"].as_array().unwrap();
        let (listed, err) = run(&["versions"], fx);
        let lines: Vec<Vec<&str>> = listed.lines().map(|l| l.split('\t').collect()).collect();
        assert_eq!(lines.len(), versions.len(), "{listed}");
        for (n, (line, want)) in lines.iter().zip(versions).enumerate() {
            assert_eq!(line[0], (n + 1).to_string());
            assert_eq!(line[1] == "-", n == 0, "{line:?}");
            let entries = want["entries"].as_array().unwrap().len();
            assert_eq!(line[2], entries.to_string());
            assert_eq!(line[3], want["length"].as_u64().unwrap().to_string());
        }
        assert_eq!(err.contains("cut short"), fx["cut_short"].is_u64(), "{err}");
        for n in 1..=versions.len() {
            let v = n.to_string();
            let (list, _) = run(&["list", "--version", &v], fx);
            let paths: Vec<&str> = list
                .lines()
                .map(|l| l.split('\t').nth(6).unwrap())
                .collect();
            let want: Vec<&str> = versions[n - 1]["entries"]
                .as_array()
                .unwrap()
                .iter()
                .map(|e| e["path"].as_str().unwrap())
                .collect();
            assert_eq!(paths, want, "{} {n}", fx["file"]);
            run(&["test", "--version", &v], fx);
        }
    }
}

// File hashes and the comment (docs/bhive.md §6.1, §6.2) through edits in place.

/// Each file's SHA-256 as section 4 gives it, by path, and whether every file has one.
fn hashes_of(archive: &Path) -> BTreeMap<String, Option<String>> {
    let mut r = reader_at(archive, None, None);
    let entries = r.entries(&mut SimpleCtx::new()).unwrap().to_vec();
    entries
        .iter()
        .filter(|e| e.kind == EntryKind::File)
        .map(|e| {
            let hex = r
                .sha256(e.id)
                .map(|h| h.iter().map(|b| format!("{b:02x}")).collect());
            (e.path.clone(), hex)
        })
        .collect()
}

/// An edit in place keeps every kept file's hash, and gives the new ones theirs; a new file that
/// is a copy of one the archive holds stores nothing (whole-file dedup across the edit).
#[test]
fn an_edit_in_place_keeps_the_hashes_and_finds_copies() {
    let e = edited(&spec(Level::Balanced, 8 << 10), None);
    let want: BTreeMap<String, Option<String>> = contents(&e.archive, None, None)
        .into_iter()
        .map(|(path, data)| (path, Some(sha256(&data))))
        .collect();
    assert_eq!(hashes_of(&e.archive), want);

    // A copy of d.bin under another name: no new bytes, only a record for its entry.
    let copies = e._root.path().join("copies");
    write_tree(&copies, &[("same.bin", noise(9000, 4))]);
    let cells_before = reader_at(&e.archive, None, None).cells().to_vec();
    let r = edit(
        &e.archive,
        &add(&[copies.join("same.bin")], "in"),
        &spec(Level::Balanced, 8 << 10),
        None,
    );
    assert!(r.in_place && r.added == 1, "{r:?}");
    let after = reader_at(&e.archive, None, None);
    let new_cells = &after.cells()[cells_before.len()..];
    assert!(new_cells.iter().all(|c| c.raw == 0), "{new_cells:?}");
    let got = hashes_of(&e.archive);
    assert_eq!(got["in/same.bin"], got["in/d.bin"]);
    assert_eq!(got.len(), want.len() + 1);
    assert!(got.values().all(Option::is_some));
    assert_eq!(
        contents(&e.archive, None, None)["in/same.bin"],
        noise(9000, 4)
    );
}

/// The comment survives an edit in place, and a comment given to an edit replaces it; an empty
/// one clears it. Each version keeps the comment it was written with.
#[test]
fn the_comment_survives_an_edit_in_place() {
    let root = tempfile::tempdir().unwrap();
    let input = root.path().join("in");
    write_tree(
        &input,
        &[("a.txt", b"alpha".to_vec()), ("b.txt", b"bravo".to_vec())],
    );
    let archive = root.path().join("c.bhive");
    let with = |comment: Option<&str>| match spec(Level::Fast, 8 << 10) {
        WriteSpec::Bhive(o) => WriteSpec::Bhive(BhiveWriteOptions {
            comment: comment.map(str::to_owned),
            ..o
        }),
        _ => unreachable!(),
    };
    create(&archive, std::slice::from_ref(&input), &with(Some("first")));
    let comment = |v: Option<u32>| reader_at(&archive, v, None).comment().map(str::to_owned);
    assert_eq!(comment(None).as_deref(), Some("first"));
    assert!(
        edit(
            &archive,
            &rename("in/a.txt", "in/aa.txt"),
            &with(None),
            None
        )
        .in_place
    );
    assert_eq!(comment(None).as_deref(), Some("first"));
    assert!(
        edit(
            &archive,
            &remove(&["in/b.txt"]),
            &with(Some("second")),
            None
        )
        .in_place
    );
    assert_eq!(comment(None).as_deref(), Some("second"));
    assert!(
        edit(
            &archive,
            &rename("in/aa.txt", "in/a.txt"),
            &with(Some("")),
            None
        )
        .in_place
    );
    assert_eq!(comment(None), None);
    let all: Vec<Option<String>> = (1..=4).map(|v| comment(Some(v))).collect();
    assert_eq!(
        all,
        [
            Some("first".into()),
            Some("first".into()),
            Some("second".into()),
            None
        ]
    );
}
