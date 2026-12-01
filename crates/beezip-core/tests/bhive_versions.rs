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
    create(&archive, &[input.clone()], made);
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
    // The rename's and the remove's appends are an index block and a footer each.
    for n in [2, 3] {
        let grew = e.lengths[n] - e.lengths[n - 1];
        assert!(grew < 400, "version {}: {grew} bytes", n + 1);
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
            match edit_as(&e.archive, &add(&[big.clone()], ""), &sp, &mut cx) {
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
        let keep = CompactOptions {
            keep_versions: 1,
            ..CompactOptions::default()
        };
        let err = bhive::compact(&e.archive, &keep, &mut ctx(answer)).unwrap_err();
        assert_eq!(err.kind, ErrorKind::UnsupportedOperation, "{err}");
    }
}

/// An edit that changes the level, or the ways in, writes a new file with one version.
#[test]
fn a_new_level_writes_a_new_file() {
    let e = edited(&spec(Level::Balanced, 8 << 10), None);
    let r = edit(
        &e.archive,
        &rename("in/d.bin", "in/e.bin"),
        &spec(Level::High, 8 << 10),
        None,
    );
    assert!(!r.in_place);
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
        create(&archive, &[input.clone()], &sp);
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
}
