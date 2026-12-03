//! Recovery data in a `.bhive` (docs/M17.md; docs/bhive.md §14) through the public API: written
//! by create, kept by edits in place and those that write anew, added to an archive that has
//! none, set or dropped by compacting; found, checked and mended to a file beside or in place;
//! stepped over by the record scan, and left out of the unused bytes.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    fs,
    path::{Path, PathBuf},
};

use beezip_core::{
    AddOptions, ArchiveReader, CreateOptions, EditOp, EditOptions, EditReport, ErrorKind,
    OpenOptions, OverwritePolicy, Selection, SimpleCtx, WriteSpec,
    format::bhive::{
        self, BhiveReader, BhiveWriteOptions, CompactOptions, Level,
        crypt::{Labelled, Protection, Recipient, Strength},
        parity::{self, Amount, MendTo, Setting},
    },
    ops,
    source::Source,
};

const HONEY: &str = "honey";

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

fn spec(level: Level, amount: Option<Amount>) -> WriteSpec {
    WriteSpec::Bhive(BhiveWriteOptions {
        level,
        threads: 2,
        cell_size: Some(16 << 10),
        recovery_data: amount,
        ..BhiveWriteOptions::default()
    })
}

fn sealed(level: Level, amount: Option<Amount>) -> WriteSpec {
    let WriteSpec::Bhive(o) = spec(level, amount) else {
        unreachable!()
    };
    WriteSpec::Bhive(BhiveWriteOptions {
        protection: Some(Protection::New(vec![Labelled {
            recipient: Recipient::password(
                HONEY,
                Strength::Cost {
                    memory_kib: 64,
                    passes: 1,
                    lanes: 1,
                },
            ),
            label: None,
        }])),
        ..o
    })
}

/// What an edit is given: the level, no amount and no ways in, so the archive keeps its own.
fn editing(sp: &WriteSpec) -> WriteSpec {
    match sp {
        WriteSpec::Bhive(o) => WriteSpec::Bhive(BhiveWriteOptions {
            protection: None,
            recovery_data: None,
            ..o.clone()
        }),
        other => other.clone(),
    }
}

fn write_tree(dir: &Path, files: &[(&str, Vec<u8>)]) {
    for (path, data) in files {
        let p = dir.join(path);
        fs::create_dir_all(p.parent().unwrap()).unwrap();
        fs::write(&p, data).unwrap();
    }
}

fn tree(root: &Path) -> PathBuf {
    let input = root.join("in");
    write_tree(
        &input,
        &[
            ("a.bin", noise(150_000, 1)),
            ("b.txt", b"a line of text\n".repeat(3000)),
            ("c.bin", noise(60_000, 2)),
        ],
    );
    input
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

fn edit(archive: &Path, op: &EditOp, spec: &WriteSpec, answer: Option<&str>) -> EditReport {
    ops::edit(
        archive,
        op,
        &mut |_| Ok(spec.clone()),
        &EditOptions::default(),
        &mut ctx(answer),
    )
    .unwrap()
}

fn add(inputs: &[PathBuf], dir: &str) -> EditOp {
    EditOp::Add(AddOptions {
        inputs: inputs.to_vec(),
        dir: dir.into(),
        overwrite: OverwritePolicy::Always,
        ..AddOptions::default()
    })
}

fn rename(from: &str, to: &str) -> EditOp {
    EditOp::Rename {
        from: from.into(),
        to: to.into(),
    }
}

fn reader(archive: &Path, opts: &OpenOptions, answer: Option<&str>) -> BhiveReader {
    let source = Source::new(archive, Vec::new(), opts).unwrap();
    BhiveReader::open(source, &mut ctx(answer)).unwrap()
}

fn tested(archive: &Path, answer: Option<&str>) {
    let t = ops::test(
        archive,
        &Selection::all(),
        &OpenOptions::default(),
        &mut ctx(answer),
    )
    .unwrap();
    assert!(t.ok(), "{:?}", t.errors);
}

fn versions(archive: &Path, answer: Option<&str>) -> Vec<bhive::Version> {
    reader(archive, &OpenOptions::default(), answer)
        .versions(&mut ctx(answer))
        .unwrap()
}

fn info(archive: &Path) -> parity::RecoveryInfo {
    parity::find(archive).unwrap().expect("recovery data")
}

fn hit(path: &Path, at: u64, n: u64) {
    let mut b = fs::read(path).unwrap();
    for x in &mut b[at as usize..(at + n) as usize] {
        *x ^= 0x5A;
    }
    fs::write(path, b).unwrap();
}

/// Each part covers what was appended since the one before; the file is covered end to end.
fn covers_end_to_end(i: &parity::RecoveryInfo) {
    assert!(i.uncovered.is_empty(), "{i:?}");
    assert_eq!(i.parts[0].start, 0);
    for w in i.parts.windows(2) {
        assert_eq!(w[0].end, w[1].start);
    }
    assert_eq!(i.parts.last().unwrap().end, i.file_len);
}

#[test]
fn edits_in_place_protect_what_they_append() {
    for (made, answer) in [
        (spec(Level::Balanced, Some(Amount::Percent(300))), None),
        (sealed(Level::Fast, Some(Amount::Percent(300))), Some(HONEY)),
    ] {
        let root = tempfile::tempdir().unwrap();
        let input = tree(root.path());
        let archive = root.path().join("v.bhive");
        create(&archive, std::slice::from_ref(&input), &made);
        let sp = editing(&made);
        let more = root.path().join("more");
        write_tree(&more, &[("d.bin", noise(40_000, 4))]);
        for op in [
            add(&[more.join("d.bin")], "in"),
            rename("in/b.txt", "in/bee.txt"),
        ] {
            assert!(edit(&archive, &op, &sp, answer).in_place);
        }
        let i = info(&archive);
        assert_eq!(i.parts.len(), 3);
        covers_end_to_end(&i);
        let lengths: Vec<u64> = versions(&archive, answer)
            .iter()
            .map(|v| v.length)
            .collect();
        assert_eq!(i.parts.iter().map(|p| p.end).collect::<Vec<_>>(), lengths);
        assert!(
            i.parts
                .iter()
                .all(|p| p.amount == Some(Amount::Percent(300)))
        );
        // A rename's part is an index and a footer: the floor makes its recovery data a whole
        // copy of it.
        let last = i.parts.last().unwrap();
        assert!(last.run() >= last.end - last.start - last.len);
        let report = parity::check(&archive, &mut ctx(None)).unwrap().unwrap();
        assert!(!report.damaged());

        // A spot in each part, mended beside the archive, byte for byte.
        let good = fs::read(&archive).unwrap();
        for p in &i.parts {
            hit(&archive, p.start + 40, 100);
        }
        let report = parity::check(&archive, &mut ctx(None)).unwrap().unwrap();
        assert_eq!(report.damage.len(), 3);
        assert!(report.mendable());
        let mended = parity::mend(&archive, &MendTo::Beside, &mut ctx(None)).unwrap();
        assert_eq!(mended.out, root.path().join("v (repaired).bhive"));
        assert_eq!(mended.mended.len(), 3);
        assert!(fs::read(&mended.out).unwrap() == good);
        tested(&mended.out, answer);
        assert_eq!(versions(&mended.out, answer).len(), 3);
    }
}

#[test]
fn an_edit_that_writes_anew_keeps_the_amount() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let archive = root.path().join("a.bhive");
    create(
        &archive,
        std::slice::from_ref(&input),
        &spec(Level::Fast, Some(Amount::Percent(700))),
    );
    // A new level writes the archive anew.
    let r = edit(
        &archive,
        &rename("in/b.txt", "in/bee.txt"),
        &spec(Level::None, None),
        None,
    );
    assert!(!r.in_place);
    let i = info(&archive);
    assert_eq!(i.parts.len(), 1);
    covers_end_to_end(&i);
    assert_eq!(i.amount(), Some(Amount::Percent(700)));
    tested(&archive, None);
}

#[test]
fn a_size_is_kept_by_edits_as_its_share() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let archive = root.path().join("a.bhive");
    create(
        &archive,
        std::slice::from_ref(&input),
        &spec(Level::None, Some(Amount::Bytes(100 << 10))),
    );
    let first = info(&archive).parts[0].clone();
    assert_eq!(first.amount, None);
    let more = root.path().join("more");
    write_tree(&more, &[("d.bin", noise(200_000, 4))]);
    edit(
        &archive,
        &add(&[more.join("d.bin")], "in"),
        &editing(&spec(Level::None, None)),
        None,
    );
    let i = info(&archive);
    let Some(Amount::Percent(h)) = i.parts[1].amount else {
        panic!("{i:?}")
    };
    let covered = first.end - first.start - first.len;
    let share = u64::from(h);
    assert!(share * covered >= first.run() * 10_000);
    assert!((share - 1) * covered < first.run() * 10_000);
}

#[test]
fn recovery_data_is_added_without_a_key_and_keeps_versions_and_signatures() {
    let repo = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let dir = tempfile::tempdir().unwrap();
    for (fixture, answer) in [
        ("tests/fixtures/bhive-m15/versions-plain.bhive", None),
        (
            "tests/fixtures/bhive-m15/versions-sealed.bhive",
            Some(HONEY),
        ),
        ("tests/fixtures/bhive-m14/spec-signed.bhive", None),
    ] {
        let path = dir.path().join(Path::new(fixture).file_name().unwrap());
        fs::copy(repo.join(fixture), &path).unwrap();
        assert!(parity::find(&path).unwrap().is_none());
        let before_versions = versions(&path, answer);
        let before = reader(&path, &OpenOptions::default(), answer);
        let signed = before.signatures().clone();
        let entries: Vec<String> = {
            let mut r = before;
            r.entries(&mut ctx(answer))
                .unwrap()
                .iter()
                .map(|e| e.path.clone())
                .collect()
        };
        let len = fs::metadata(&path).unwrap().len();
        // No key is asked for.
        let added = parity::add(&path, Amount::Percent(500), &mut ctx(None)).unwrap();
        assert_eq!(added.bytes_before, len);
        assert_eq!(added.bytes_after, fs::metadata(&path).unwrap().len());
        let i = info(&path);
        assert_eq!(i.parts.len(), 1);
        covers_end_to_end(&i);
        assert_eq!(i.parts[0], added.part);
        let mut r = reader(&path, &OpenOptions::default(), answer);
        assert_eq!(r.signatures(), &signed, "{fixture}");
        let now: Vec<String> = r
            .entries(&mut ctx(answer))
            .unwrap()
            .iter()
            .map(|e| e.path.clone())
            .collect();
        assert_eq!(now, entries);
        let after = versions(&path, answer);
        assert_eq!(after.len(), before_versions.len(), "{fixture}");
        assert_eq!(after[..after.len() - 1], before_versions[..after.len() - 1]);
        tested(&path, answer);
        // Unused now: the index block and footer the copy replaced, nothing of the block.
        let index_block = len - before_versions.last().unwrap().index_offset;
        let history = r.history(&mut ctx(answer)).unwrap();
        let earlier_before = reader(&repo.join(fixture), &OpenOptions::default(), answer)
            .history(&mut ctx(answer))
            .unwrap()
            .earlier_bytes;
        assert_eq!(history.earlier_bytes, earlier_before + index_block);
        // Damage is mended with it.
        let good = fs::read(&path).unwrap();
        hit(&path, 20, 300);
        let mended = parity::mend(&path, &MendTo::InPlace, &mut ctx(None)).unwrap();
        assert_eq!(mended.mended.len(), 1);
        assert!(fs::read(&path).unwrap() == good);
    }
}

#[test]
fn a_damaged_archive_isnt_given_recovery_data_over_its_damage() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let archive = root.path().join("a.bhive");
    create(
        &archive,
        std::slice::from_ref(&input),
        &spec(Level::Fast, Some(Amount::Percent(300))),
    );
    hit(&archive, 100, 10);
    let e = parity::add(&archive, Amount::Percent(500), &mut ctx(None)).unwrap_err();
    assert_eq!(e.kind, ErrorKind::Corrupt);
    // Nor a file that doesn't end in a complete version.
    let b = root.path().join("b.bhive");
    create(&b, std::slice::from_ref(&input), &spec(Level::Fast, None));
    let len = fs::metadata(&b).unwrap().len();
    let f = fs::OpenOptions::new().write(true).open(&b).unwrap();
    f.set_len(len - 5).unwrap();
    drop(f);
    let e = parity::add(&b, Amount::Percent(500), &mut ctx(None)).unwrap_err();
    assert_eq!(e.kind, ErrorKind::Corrupt);
    assert_eq!(fs::metadata(&b).unwrap().len(), len - 5);
}

#[test]
fn compacting_keeps_drops_or_sets_the_recovery_data() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let made = spec(Level::Balanced, Some(Amount::Percent(300)));
    let fresh = |name: &str| {
        let archive = root.path().join(name);
        create(&archive, std::slice::from_ref(&input), &made);
        for op in [
            rename("in/b.txt", "in/bee.txt"),
            rename("in/c.bin", "in/cee.bin"),
        ] {
            edit(&archive, &op, &editing(&made), None);
        }
        archive
    };
    let compact = |archive: &Path, setting: Option<Setting>, keep: u32| {
        let opts = CompactOptions {
            keep_versions: keep,
            recovery_data: setting,
            ..CompactOptions::default()
        };
        bhive::compact(archive, &opts, &mut ctx(None)).unwrap()
    };

    let a = fresh("keep.bhive");
    compact(&a, None, 0);
    let i = info(&a);
    assert_eq!(i.parts.len(), 1);
    covers_end_to_end(&i);
    assert_eq!(i.amount(), Some(Amount::Percent(300)));
    tested(&a, None);
    // Nothing left to drop, and the same amount: left as it is.
    let len = fs::metadata(&a).unwrap().len();
    assert_eq!(compact(&a, None, 0).bytes_after, len);
    assert_eq!(
        compact(&a, Some(Setting::Amount(Amount::Percent(300))), 0).bytes_after,
        len
    );
    // A new amount writes it again; off drops it.
    compact(&a, Some(Setting::Amount(Amount::Percent(900))), 0);
    assert_eq!(info(&a).amount(), Some(Amount::Percent(900)));
    compact(&a, Some(Setting::Off), 0);
    assert!(parity::find(&a).unwrap().is_none());
    tested(&a, None);

    // Earlier versions kept: one block for the whole new file, before its last index.
    let b = fresh("kept.bhive");
    let r = compact(&b, None, 1);
    assert_eq!(r.versions, 2);
    let i = info(&b);
    assert_eq!(i.parts.len(), 1);
    covers_end_to_end(&i);
    let v = versions(&b, None);
    assert_eq!(v.len(), 2);
    assert_eq!(i.parts[0].offset + i.parts[0].len, v[1].index_offset);
    tested(&b, None);
}

#[test]
fn bytes_a_writer_without_recovery_data_appended_are_uncovered() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let archive = root.path().join("a.bhive");
    let made = spec(Level::Balanced, Some(Amount::Percent(300)));
    create(&archive, std::slice::from_ref(&input), &made);
    let covered = fs::metadata(&archive).unwrap().len();
    // An edit by a writer without recovery data: a copy of the index block and a footer, with
    // no block before them, as `add` would append them.
    let mut b = fs::read(&archive).unwrap();
    let index = u64::from_le_bytes(b[b.len() - 16..b.len() - 8].try_into().unwrap());
    let mut more = b[index as usize..b.len() - 16].to_vec();
    more.extend_from_slice(&covered.to_le_bytes());
    more.extend_from_slice(&b[b.len() - 8..]);
    b.extend_from_slice(&more);
    fs::write(&archive, &b).unwrap();
    tested(&archive, None);
    let i = info(&archive);
    assert_eq!(i.parts.len(), 1);
    assert_eq!(i.uncovered, vec![covered..b.len() as u64]);
    // Edits after it keep what the last part has: nothing.
    edit(
        &archive,
        &rename("in/b.txt", "in/bee.txt"),
        &editing(&made),
        None,
    );
    let i = info(&archive);
    assert_eq!(i.parts.len(), 1);
    assert_eq!(
        i.uncovered,
        vec![covered..fs::metadata(&archive).unwrap().len()]
    );
    // Damage in the covered part still mends; recovery data added covers it all again.
    hit(&archive, 50, 20);
    let report = parity::check(&archive, &mut ctx(None)).unwrap().unwrap();
    assert!(report.damaged() && report.mendable());
    parity::mend(&archive, &MendTo::InPlace, &mut ctx(None)).unwrap();
    parity::add(&archive, Amount::Percent(300), &mut ctx(None)).unwrap();
    covers_end_to_end(&info(&archive));
    tested(&archive, None);
}

#[test]
fn the_records_step_over_recovery_blocks() {
    for (made, answer) in [
        (spec(Level::Fast, Some(Amount::Percent(300))), None),
        (sealed(Level::Fast, Some(Amount::Percent(300))), Some(HONEY)),
    ] {
        let root = tempfile::tempdir().unwrap();
        let input = tree(root.path());
        let archive = root.path().join("a.bhive");
        create(&archive, std::slice::from_ref(&input), &made);
        let more = root.path().join("more");
        write_tree(&more, &[("d.bin", noise(40_000, 4))]);
        edit(
            &archive,
            &add(&[more.join("d.bin")], "in"),
            &editing(&made),
            answer,
        );
        let mut whole = reader(&archive, &OpenOptions::default(), answer);
        let want: Vec<String> = whole
            .entries(&mut ctx(answer))
            .unwrap()
            .iter()
            .map(|e| e.path.clone())
            .collect();
        // No version complete (each footer's magic gone, and the last index cut): the records
        // list every entry, past both blocks.
        let good = fs::read(&archive).unwrap();
        let mut b = good.clone();
        for v in versions(&archive, answer) {
            b[v.length as usize - 1] ^= 1;
        }
        let i = info(&archive);
        let last = i.parts.last().unwrap();
        b.truncate((last.offset + last.len + 10) as usize);
        fs::write(&archive, &b).unwrap();
        let opts = OpenOptions {
            recover: true,
            ..OpenOptions::default()
        };
        let mut r = reader(&archive, &opts, answer);
        assert!(r.recovered().is_some());
        let mut got: Vec<String> = r
            .entries(&mut ctx(answer))
            .unwrap()
            .iter()
            .map(|e| e.path.clone())
            .collect();
        got.sort();
        let mut want = want.clone();
        want.retain(|p| p != "in");
        got.retain(|p| p != "in");
        want.sort();
        assert_eq!(got, want);
        // And the recovery data mends it all.
        let mended = parity::mend(&archive, &MendTo::InPlace, &mut ctx(None)).unwrap();
        assert_eq!(mended.mended.len(), 2);
        assert!(fs::read(&archive).unwrap() == good);
        tested(&archive, answer);
    }
}

#[test]
fn unused_bytes_leave_the_recovery_blocks_out() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let archive = root.path().join("a.bhive");
    let made = spec(Level::Balanced, Some(Amount::Percent(300)));
    create(&archive, std::slice::from_ref(&input), &made);
    for op in [
        rename("in/b.txt", "in/bee.txt"),
        rename("in/c.bin", "in/cee.bin"),
    ] {
        edit(&archive, &op, &editing(&made), None);
    }
    let v = versions(&archive, None);
    // Renames use every cell: only the earlier index blocks and footers are unused.
    let want: u64 = v[..v.len() - 1]
        .iter()
        .map(|v| v.length - v.index_offset)
        .sum();
    let mut r = reader(&archive, &OpenOptions::default(), None);
    assert_eq!(r.history(&mut ctx(None)).unwrap().earlier_bytes, want);
    assert_eq!(info(&archive).parts.len(), 3);
}

#[test]
fn mending_writes_beside_to_a_new_name_or_in_place() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let archive = root.path().join("a.bhive");
    create(
        &archive,
        std::slice::from_ref(&input),
        &spec(Level::None, Some(Amount::Percent(300))),
    );
    let good = fs::read(&archive).unwrap();
    // Nothing damaged: nothing written.
    let r = parity::mend(&archive, &MendTo::Beside, &mut ctx(None)).unwrap();
    assert_eq!(r.out, archive);
    assert!(r.mended.is_empty());
    assert!(!root.path().join("a (repaired).bhive").exists());

    hit(&archive, 1000, 500);
    let damaged = fs::read(&archive).unwrap();
    let first = parity::mend(&archive, &MendTo::Beside, &mut ctx(None)).unwrap();
    let second = parity::mend(&archive, &MendTo::Beside, &mut ctx(None)).unwrap();
    assert_eq!(first.out, root.path().join("a (repaired).bhive"));
    assert_eq!(second.out, root.path().join("a (repaired 2).bhive"));
    assert!(fs::read(&second.out).unwrap() == good);
    // The damaged archive is as it was.
    assert!(fs::read(&archive).unwrap() == damaged);
    // A file that exists isn't written over.
    let e = parity::mend(&archive, &MendTo::File(first.out.clone()), &mut ctx(None)).unwrap_err();
    assert_eq!(e.kind, ErrorKind::Conflict);
    let named = root.path().join("named.bhive");
    parity::mend(&archive, &MendTo::File(named.clone()), &mut ctx(None)).unwrap();
    assert!(fs::read(&named).unwrap() == good);
    parity::mend(&archive, &MendTo::InPlace, &mut ctx(None)).unwrap();
    assert!(fs::read(&archive).unwrap() == good);
    // An archive with none: nothing to mend with.
    let plain = root.path().join("plain.bhive");
    create(
        &plain,
        std::slice::from_ref(&input),
        &spec(Level::None, None),
    );
    let e = parity::mend(&plain, &MendTo::Beside, &mut ctx(None)).unwrap_err();
    assert_eq!(e.kind, ErrorKind::InvalidArgs);
    assert!(parity::check(&plain, &mut ctx(None)).unwrap().is_none());
}

#[test]
fn a_split_archive_gets_no_recovery_data() {
    let root = tempfile::tempdir().unwrap();
    let input = tree(root.path());
    let e = ops::create(
        &root.path().join("s.bhive"),
        std::slice::from_ref(&input),
        &spec(Level::None, Some(Amount::Percent(300))),
        &CreateOptions {
            volume_size: Some(100_000),
            ..CreateOptions::default()
        },
        &mut SimpleCtx::new(),
    )
    .unwrap_err();
    assert_eq!(e.kind, ErrorKind::InvalidArgs);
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

/// docs/bhive_reader.py on `args`: its exit code, and what it printed.
fn reader_says(python: &str, args: &[&Path]) -> (i32, String, String) {
    let repo = Path::new(env!("CARGO_MANIFEST_DIR")).join("../..");
    let out = std::process::Command::new(python)
        .arg("-I")
        .arg(repo.join("docs/bhive_reader.py"))
        .args(args)
        .output()
        .unwrap();
    (
        out.status.code().unwrap_or(-1),
        String::from_utf8(out.stdout).unwrap(),
        String::from_utf8_lossy(&out.stderr).into_owned(),
    )
}

/// The reader written from the specification alone finds BeeZip's parts as BeeZip does, says
/// what is damaged, and mends it byte for byte; BeeZip then reads what it wrote.
#[test]
fn the_python_reader_mends_what_beezip_writes() {
    let Some(python) = python() else {
        return;
    };
    for (made, answer) in [
        (spec(Level::None, Some(Amount::Percent(300))), None),
        (sealed(Level::Fast, Some(Amount::Percent(250))), Some(HONEY)),
    ] {
        let root = tempfile::tempdir().unwrap();
        let input = tree(root.path());
        let archive = root.path().join("a.bhive");
        create(&archive, std::slice::from_ref(&input), &made);
        let more = root.path().join("more");
        write_tree(&more, &[("d.bin", noise(40_000, 4))]);
        edit(
            &archive,
            &add(&[more.join("d.bin")], "in"),
            &editing(&made),
            answer,
        );
        let i = info(&archive);
        let (code, listed, err) = reader_says(&python, &[Path::new("recovery"), &archive]);
        assert_eq!(code, 0, "{err}");
        let lines: Vec<Vec<&str>> = listed.lines().map(|l| l.split('\t').collect()).collect();
        assert_eq!(lines.len(), i.parts.len());
        for (line, p) in lines.iter().zip(&i.parts) {
            let want = [p.start, p.end, p.offset, p.len].map(|v| v.to_string());
            assert_eq!(&line[1..5], &want, "{listed}");
            assert_eq!(line[12], "whole");
        }
        let good = fs::read(&archive).unwrap();
        for p in &i.parts {
            hit(&archive, p.start + 100, 300);
            hit(&archive, p.offset + 10, 20);
        }
        let (code, listed, _) = reader_says(&python, &[Path::new("recovery"), &archive]);
        assert_eq!(code, 1);
        assert!(
            listed.lines().all(|l| l.ends_with("\tmendable")),
            "{listed}"
        );
        let out = root.path().join("py.bhive");
        let (code, listed, err) = reader_says(&python, &[Path::new("mend"), &archive, &out]);
        assert_eq!(code, 0, "{err}");
        assert!(listed.lines().all(|l| l.ends_with("\tmended")), "{listed}");
        assert!(fs::read(&out).unwrap() == good);
        tested(&out, answer);

        // And BeeZip mends what the reader finds damaged, the reader then finding it whole.
        let mended = parity::mend(&archive, &MendTo::Beside, &mut ctx(None)).unwrap();
        let (code, _, err) = reader_says(&python, &[Path::new("recovery"), &mended.out]);
        assert_eq!(code, 0, "{err}");
    }
}

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

fn m17() -> PathBuf {
    repo().join("tests/fixtures/bhive-m17")
}

fn json_of(path: &Path) -> serde_json::Value {
    serde_json::from_str(&fs::read_to_string(path).unwrap()).unwrap()
}

/// A fixture's recovery data, as `manifest.json` and `versions.json` record it.
fn recorded(i: &parity::RecoveryInfo) -> serde_json::Value {
    let parts: Vec<serde_json::Value> = i
        .parts
        .iter()
        .map(|p| {
            serde_json::json!({
                "start": p.start,
                "end": p.end,
                "offset": p.offset,
                "length": p.len,
                "amount": match p.amount {
                    Some(Amount::Percent(h)) => h,
                    _ => 0,
                },
                "block_size": p.shape.block_size,
                "data_blocks": p.shape.data_blocks,
                "recovery_blocks": p.shape.recovery_blocks,
            })
        })
        .collect();
    let uncovered: Vec<serde_json::Value> = i
        .uncovered
        .iter()
        .map(|r| serde_json::json!([r.start, r.end]))
        .collect();
    serde_json::json!({ "parts": parts, "uncovered": uncovered })
}

/// The paths a reader lists, in order.
fn paths(archive: &Path, answer: Option<&str>) -> Vec<String> {
    let mut r = reader(archive, &OpenOptions::default(), answer);
    r.entries(&mut ctx(answer))
        .unwrap()
        .iter()
        .map(|e| e.path.clone())
        .collect()
}

/// Writes `versions.bhive` and `versions.json`: an archive created with recovery data, then
/// edited in place three times, each edit with a part of its own.
#[test]
#[ignore = "writes tests/fixtures/bhive-m17's versions.bhive: run by hand"]
fn write_the_fixtures() {
    let root = tempfile::tempdir().unwrap();
    let tree = root.path().join("tree");
    write_tree(
        &tree,
        &[
            ("a.txt", b"bees make honey\n".repeat(2000)),
            ("b.bin", noise(90_000, 11)),
            ("c.txt", b"three\n".to_vec()),
        ],
    );
    for (i, name) in ["a.txt", "b.bin", "c.txt"].iter().enumerate() {
        let t = filetime::FileTime::from_unix_time(1_767_225_600 + i as i64 * 3600, 0);
        filetime::set_file_mtime(tree.join(name), t).unwrap();
    }
    let archive = root.path().join("versions.bhive");
    let made = spec(Level::Balanced, Some(Amount::Percent(300)));
    create(&archive, std::slice::from_ref(&tree), &made);
    let more = root.path().join("more");
    write_tree(&more, &[("d.txt", b"delta\n".repeat(500))]);
    let t = filetime::FileTime::from_unix_time(1_767_240_000, 0);
    filetime::set_file_mtime(more.join("d.txt"), t).unwrap();
    for op in [
        add(&[more.join("d.txt")], "tree"),
        rename("tree/b.bin", "tree/bee.bin"),
        EditOp::Remove(Selection::new(&["tree/c.txt".to_owned()], &[], &[]).unwrap()),
    ] {
        assert!(edit(&archive, &op, &editing(&made), None).in_place);
    }
    let lengths: Vec<u64> = versions(&archive, None).iter().map(|v| v.length).collect();
    let listed: Vec<serde_json::Value> = (1..=lengths.len() as u32)
        .map(|n| {
            let opts = OpenOptions {
                version: Some(n),
                ..OpenOptions::default()
            };
            let mut r = reader(&archive, &opts, None);
            let entries: Vec<String> = r
                .entries(&mut ctx(None))
                .unwrap()
                .iter()
                .map(|e| e.path.clone())
                .collect();
            serde_json::json!({ "length": lengths[n as usize - 1], "entries": entries })
        })
        .collect();
    let record = serde_json::json!({
        "note": "Written by `write_the_fixtures` (crates/beezip-core/tests/bhive_recovery.rs), \
                 run by hand: each version's length and entries, and the recovery data, each \
                 part's end a version's.",
        "file": "versions.bhive",
        "versions": listed,
        "recovery": recorded(&info(&archive)),
    });
    fs::copy(&archive, m17().join("versions.bhive")).unwrap();
    let mut text = serde_json::to_string_pretty(&record).unwrap();
    text.push('\n');
    fs::write(m17().join("versions.json"), text).unwrap();
}

/// Each fixture's recovery data is found as its record says, and checks; each archive reads as
/// before it had any: its entries, its signature, its versions.
#[test]
fn the_fixtures_read_as_their_records_say() {
    let manifest = json_of(&m17().join("manifest.json"));
    let mut records = manifest["fixtures"].as_array().unwrap().clone();
    records.push(json_of(&m17().join("versions.json")));
    assert_eq!(records.len(), 6);
    for fx in &records {
        let name = fx["file"].as_str().unwrap();
        let path = m17().join(name);
        let answer = fx["passwords"][0].as_str();
        let i = info(&path);
        assert_eq!(recorded(&i), fx["recovery"], "{name}");
        let report = parity::check(&path, &mut ctx(None)).unwrap().unwrap();
        assert!(!report.damaged(), "{name}");
        tested(&path, answer);
        if let Some(entries) = fx["entries"].as_array() {
            let want: Vec<&str> = entries
                .iter()
                .map(|e| e["path"].as_str().unwrap())
                .collect();
            assert_eq!(paths(&path, answer), want, "{name}");
        }
    }
    // Recovery data added keeps what was there.
    let signed = reader(&m17().join("signed.bhive"), &OpenOptions::default(), None);
    let before = reader(
        &repo().join("tests/fixtures/bhive-m14/spec-signed.bhive"),
        &OpenOptions::default(),
        None,
    );
    assert!(signed.signatures().is_signed());
    assert_eq!(signed.signatures(), before.signatures());
    let added = versions(&m17().join("added.bhive"), None);
    let plain = versions(
        &repo().join("tests/fixtures/bhive-m15/versions-plain.bhive"),
        None,
    );
    assert_eq!(added.len(), plain.len());
    // Each edit in place has its part.
    let v = json_of(&m17().join("versions.json"));
    let ends: Vec<u64> = v["versions"]
        .as_array()
        .unwrap()
        .iter()
        .map(|x| x["length"].as_u64().unwrap())
        .collect();
    let i = info(&m17().join("versions.bhive"));
    covers_end_to_end(&i);
    assert_eq!(i.parts.iter().map(|p| p.end).collect::<Vec<_>>(), ends);
}

/// `vectors.json` is what the code gives.
#[test]
fn the_vectors_are_the_codes() {
    use beezip_core::format::bhive::{layout::checksum, parity::code};
    let v = json_of(&m17().join("vectors.json"));
    let hex = |s: &serde_json::Value| -> Vec<u8> {
        let s = s.as_str().unwrap();
        (0..s.len())
            .step_by(2)
            .map(|i| u8::from_str_radix(&s[i..i + 2], 16).unwrap())
            .collect()
    };
    let p = &v["part"];
    let b = p["block_size"].as_u64().unwrap() as usize;
    let data: Vec<Vec<u8>> = p["data_blocks"]
        .as_array()
        .unwrap()
        .iter()
        .map(hex)
        .collect();
    let want: Vec<Vec<u8>> = p["recovery_blocks"]
        .as_array()
        .unwrap()
        .iter()
        .map(hex)
        .collect();
    let mut rec = vec![vec![0u8; b]; want.len()];
    {
        let pairs: Vec<(u32, &[u8])> = data
            .iter()
            .enumerate()
            .map(|(j, d)| (j as u32, d.as_slice()))
            .collect();
        let mut outs: Vec<&mut [u8]> = rec.iter_mut().map(Vec::as_mut_slice).collect();
        let rows: Vec<u32> = (0..want.len() as u32).collect();
        code::encode(&rows, &pairs, &mut outs);
    }
    assert_eq!(rec, want);
    let sums: Vec<String> = data
        .iter()
        .chain(&rec)
        .map(|d| format!("{:016x}", checksum(d)))
        .collect();
    let recorded: Vec<&str> = p["checksums"]
        .as_array()
        .unwrap()
        .iter()
        .map(|s| s.as_str().unwrap())
        .collect();
    assert_eq!(sums, recorded);
    let m = &v["mend"];
    let rows: Vec<u32> = serde_json::from_value(m["recovery_blocks_used"].clone()).unwrap();
    let cols: Vec<u32> = serde_json::from_value(m["damaged_data_blocks"].clone()).unwrap();
    let inverse: Vec<Vec<u16>> = serde_json::from_value(m["inverse"].clone()).unwrap();
    assert_eq!(code::invert(&rows, &cols).unwrap(), inverse);
}

/// Create times with and without recovery data, for docs/M17.md: `BEEZIP_BENCH_DIR` is the
/// folder archived (`cargo test --release -p beezip-core --test bhive_recovery create_times --
/// --ignored --nocapture`).
#[test]
#[ignore = "a benchmark: run by hand on a folder"]
fn create_times() {
    let Ok(dir) = std::env::var("BEEZIP_BENCH_DIR") else {
        eprintln!("set BEEZIP_BENCH_DIR to the folder to archive");
        return;
    };
    let out = tempfile::tempdir().unwrap();
    for level in [Level::Balanced, Level::None] {
        for amount in [None, Some(Amount::Percent(300))] {
            let archive = out.path().join("bench.bhive");
            let sp = WriteSpec::Bhive(BhiveWriteOptions {
                level,
                recovery_data: amount,
                ..BhiveWriteOptions::default()
            });
            let t = std::time::Instant::now();
            create(&archive, &[PathBuf::from(&dir)], &sp);
            let took = t.elapsed();
            let len = fs::metadata(&archive).unwrap().len();
            let rec = parity::find(&archive).unwrap().map_or(0, |i| i.bytes());
            let t = std::time::Instant::now();
            let checked = parity::check(&archive, &mut ctx(None)).unwrap();
            let check = t.elapsed();
            eprintln!(
                "{:>8} {:>5}: {:6.2} s, {} bytes ({} of recovery data); check {:.2} s{}",
                level.name(),
                amount.map_or("off".to_owned(), |a| a.to_string()),
                took.as_secs_f64(),
                len,
                rec,
                check.as_secs_f64(),
                if checked.is_some() { "" } else { " (none)" },
            );
            fs::remove_file(&archive).unwrap();
        }
    }
}
