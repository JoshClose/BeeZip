//! M15's file hashes, comment and whole-file dedup (docs/M15.md §4–§6; docs/bhive.md §6.1, §6.2,
//! §10): every file gets a SHA-256 at every level and on any number of threads; extracting and
//! testing find a file that doesn't match it, and only that file; a file the archive already
//! holds is stored once, in one write and across edits; the comment is kept, changed and
//! cleared. The fixtures of `tests/fixtures/bhive-m15/` are read as their manifest says, by
//! BeeZip and by `docs/bhive_reader.py`.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    collections::BTreeMap,
    fs,
    io::Read,
    path::{Path, PathBuf},
};

use beezip_core::{
    AddOptions, ArchiveKind, ArchiveReader, ConvertOptions, CreateOptions, EditOp, EditOptions,
    EditReport, EntryKind, ErrorKind, FsOptions, OpenOptions, Selection, SimpleCtx, WriteSpec,
    format::bhive::{
        BhiveReader, BhiveWriteOptions, Level,
        build::resectioned,
        hashes::{SECTION_COMMENT, SECTION_FILE_HASHES, sha256},
    },
    ops,
    source::Source,
};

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

fn hex(sha: &[u8; 32]) -> String {
    sha.iter().map(|b| format!("{b:02x}")).collect()
}

fn spec(level: Level, threads: u32, cell_size: Option<u32>) -> BhiveWriteOptions {
    BhiveWriteOptions {
        level,
        threads,
        cell_size,
        ..BhiveWriteOptions::default()
    }
}

/// Writes `files` (path, bytes) under `dir`.
fn write_tree(dir: &Path, files: &[(&str, Vec<u8>)]) {
    for (path, data) in files {
        let p = dir.join(path);
        fs::create_dir_all(p.parent().unwrap()).unwrap();
        fs::write(&p, data).unwrap();
    }
}

fn create(archive: &Path, inputs: &[PathBuf], opts: BhiveWriteOptions) {
    ops::create(
        archive,
        inputs,
        &WriteSpec::Bhive(opts),
        &CreateOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
}

fn reader(archive: &Path) -> BhiveReader {
    let source = Source::new(archive, Vec::new(), &threads(4)).unwrap();
    BhiveReader::open(source, &mut SimpleCtx::new()).unwrap()
}

fn threads(n: u32) -> OpenOptions {
    OpenOptions {
        threads: n,
        min_parallel_files: 1,
        ..OpenOptions::default()
    }
}

/// Each entry's path and the SHA-256 the archive has for it.
fn hashes_of(archive: &Path) -> Vec<(String, Option<[u8; 32]>)> {
    let mut r = reader(archive);
    let entries = r.entries(&mut SimpleCtx::new()).unwrap().to_vec();
    entries
        .iter()
        .map(|e| (e.path.clone(), r.sha256(e.id)))
        .collect()
}

/// Each file's bytes, read by itself, by path.
fn contents(archive: &Path) -> BTreeMap<String, Vec<u8>> {
    let mut r = reader(archive);
    let mut cx = SimpleCtx::new();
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

/// The files written under `dir`, by path.
fn read_tree(dir: &Path) -> BTreeMap<String, Vec<u8>> {
    let mut out = BTreeMap::new();
    for e in walkdir::WalkDir::new(dir) {
        let e = e.unwrap();
        if e.file_type().is_file() {
            let rel = e.path().strip_prefix(dir).unwrap();
            out.insert(
                rel.to_string_lossy().replace('\\', "/"),
                fs::read(e.path()).unwrap(),
            );
        }
    }
    out
}

fn add(archive: &Path, inputs: Vec<PathBuf>, opts: BhiveWriteOptions) -> EditReport {
    ops::edit(
        archive,
        &EditOp::Add(AddOptions {
            inputs,
            ..AddOptions::default()
        }),
        &mut |_| Ok(WriteSpec::Bhive(opts.clone())),
        &EditOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap()
}

fn remove(archive: &Path, path: &str) -> EditReport {
    ops::edit(
        archive,
        &EditOp::Remove(Selection::new(&[path.to_owned()], &[], &[]).unwrap()),
        &mut |_| Ok(WriteSpec::Bhive(BhiveWriteOptions::default())),
        &EditOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap()
}

/// Files of every shape for cells of `cell` bytes: empty, small, a cell and one more or less,
/// several cells, a copy of one, and one that repeats part of another.
fn shapes(cell: usize) -> Vec<(&'static str, Vec<u8>)> {
    let big = noise(3 * cell + 17, 2);
    let mut part = big[..cell].to_vec();
    part.extend_from_slice(&noise(cell / 2, 3));
    vec![
        ("t/empty.txt", Vec::new()),
        ("t/tiny.txt", b"bee".to_vec()),
        ("t/cell.bin", noise(cell, 4)),
        ("t/cell less.bin", noise(cell - 1, 5)),
        ("t/cell more.bin", noise(cell + 1, 6)),
        ("t/big.bin", big.clone()),
        ("t/big again.bin", big),
        ("t/part.bin", part),
        (
            "t/words.txt",
            b"honey and wax and honey again ".repeat(3000),
        ),
    ]
}

/// Every file gets the SHA-256 of its bytes at every level, on one thread and on several, the
/// archive the same either way; folders get none. Testing and extracting check them all.
#[test]
fn every_file_gets_its_hash_at_every_level() {
    let root = tempfile::tempdir().unwrap();
    let input = root.path().join("in");
    let files = shapes(40_000);
    write_tree(&input, &files);
    for level in Level::ALL {
        let mut made = Vec::new();
        for n in [1, 4] {
            let archive = root.path().join(format!("{}-{n}.bhive", level.name()));
            create(
                &archive,
                std::slice::from_ref(&input),
                spec(level, n, Some(40_000)),
            );
            for (path, sha) in hashes_of(&archive) {
                match files.iter().find(|(p, _)| format!("in/{p}") == path) {
                    Some((_, data)) => assert_eq!(sha, Some(sha256(data)), "{level:?} {path}"),
                    None => assert_eq!(sha, None, "{level:?} {path}: a folder"),
                }
            }
            let report = ops::test(
                &archive,
                &Selection::all(),
                &threads(4),
                &mut SimpleCtx::new(),
            )
            .unwrap();
            assert!(report.ok(), "{level:?}: {:?}", report.errors);
            made.push(fs::read(&archive).unwrap());
        }
        assert!(
            made[0] == made[1],
            "{level:?}: the same on any number of threads"
        );
    }
}

/// A file whose SHA-256 in section 4 is wrong is damaged, whether its bytes are in one cell or
/// several, and only it: testing names it, extracting leaves it out and writes the rest, and
/// reading it alone fails at its end. Its copy, with the same extents and a right hash, reads.
#[test]
fn a_file_that_doesnt_match_its_hash_is_damaged_and_only_it() {
    let root = tempfile::tempdir().unwrap();
    let input = root.path().join("in");
    let files = shapes(40_000);
    write_tree(&input, &files);
    let archive = root.path().join("a.bhive");
    create(
        &archive,
        std::slice::from_ref(&input),
        spec(Level::Fast, 4, Some(40_000)),
    );
    let names: Vec<String> = hashes_of(&archive).into_iter().map(|(p, _)| p).collect();
    let bytes = fs::read(&archive).unwrap();
    for victim in ["in/t/big.bin", "in/t/cell.bin", "in/t/empty.txt"] {
        let id = names.iter().position(|p| p == victim).unwrap();
        // Section 4's value for entry `id`: a byte, then 32 for a file; folders have one byte.
        let at: usize = hashes_of(&archive)[..id]
            .iter()
            .map(|(_, sha)| if sha.is_some() { 33 } else { 1 })
            .sum::<usize>()
            + 1;
        let damaged = resectioned(&bytes, |sections| {
            let (_, body) = sections
                .iter_mut()
                .find(|(id, _)| *id == SECTION_FILE_HASHES)
                .unwrap();
            body[at + 7] ^= 0x10;
        })
        .unwrap();
        let path = root.path().join("damaged.bhive");
        fs::write(&path, &damaged).unwrap();
        for n in [1, 4] {
            let report =
                ops::test(&path, &Selection::all(), &threads(n), &mut SimpleCtx::new()).unwrap();
            let bad: Vec<&str> = report.errors.iter().map(|e| e.path.as_str()).collect();
            assert_eq!(bad, [victim], "{n} threads");
            assert_eq!(report.errors[0].kind, ErrorKind::Corrupt);
            assert!(
                report.errors[0].message.contains("SHA-256"),
                "{:?}",
                report.errors
            );
            // Tested by a selection, through the extraction path.
            let sel = Selection::new(&[victim.to_owned()], &[], &[]).unwrap();
            let report = ops::test(&path, &sel, &threads(n), &mut SimpleCtx::new()).unwrap();
            assert_eq!(report.errors_total, 1, "{n} threads");

            let dest = tempfile::tempdir().unwrap();
            let e = ops::extract(
                &path,
                dest.path(),
                &Selection::all(),
                &threads(n),
                FsOptions::default(),
                &mut SimpleCtx::new(),
            )
            .unwrap_err();
            assert_eq!(e.kind, ErrorKind::Corrupt, "{e}");
            assert!(e.message.starts_with("1 file couldn't be read"), "{e}");
            let got = read_tree(dest.path());
            for (p, data) in &files {
                let want = format!("in/{p}");
                if want == victim {
                    assert!(!got.contains_key(&want), "{want} written");
                } else {
                    assert_eq!(got.get(&want), Some(data), "{want}, {n} threads");
                }
            }
        }
        let mut r = reader(&path);
        let mut out = Vec::new();
        let e = r
            .open_entry(id, &mut SimpleCtx::new())
            .unwrap()
            .read_to_end(&mut out)
            .unwrap_err();
        assert_eq!(beezip_core::io::read_error(&e).kind, ErrorKind::Corrupt);
    }
}

/// A file with the bytes of one the archive already holds stores nothing: in one write, at
/// every level, files of a cell or less and bigger ones alike; and across edits, a file added
/// that the archive holds under another name.
#[test]
fn a_file_the_archive_holds_is_stored_once() {
    let root = tempfile::tempdir().unwrap();
    let cell: u32 = 64 << 10;
    let small = noise(50_000, 7);
    let big = noise(5 * cell as usize + 3, 8);
    let one = root.path().join("one");
    write_tree(
        &one,
        &[("small.bin", small.clone()), ("big.bin", big.clone())],
    );
    let two = root.path().join("two");
    write_tree(
        &two,
        &[
            ("small.bin", small.clone()),
            ("big.bin", big.clone()),
            ("small copy.bin", small.clone()),
            ("big copy.bin", big.clone()),
        ],
    );
    for level in [Level::None, Level::Fast, Level::Balanced] {
        for n in [1, 4] {
            let a = root.path().join("one.bhive");
            let b = root.path().join("two.bhive");
            create(&a, std::slice::from_ref(&one), spec(level, n, Some(cell)));
            create(&b, std::slice::from_ref(&two), spec(level, n, Some(cell)));
            let (a_len, b_len) = (
                fs::metadata(&a).unwrap().len(),
                fs::metadata(&b).unwrap().len(),
            );
            // The copies cost their items and hashes, not their bytes.
            assert!(
                b_len < a_len + 1000,
                "{level:?}, {n} threads: {a_len} and {b_len}"
            );
            let got = contents(&b);
            assert_eq!(got["two/small copy.bin"], small);
            assert_eq!(got["two/big copy.bin"], big);
            fs::remove_file(&a).unwrap();
            fs::remove_file(&b).unwrap();
        }
    }

    // Across edits: the copies added to an archive that holds the files.
    for level in [Level::None, Level::Balanced] {
        let a = root.path().join("edited.bhive");
        create(&a, std::slice::from_ref(&one), spec(level, 4, Some(cell)));
        let copies = root.path().join("copies");
        write_tree(
            &copies,
            &[
                ("small copy.bin", small.clone()),
                ("big copy.bin", big.clone()),
            ],
        );
        let r = add(&a, vec![copies.clone()], spec(level, 4, Some(cell)));
        assert_eq!(r.added, 3, "the folder and its two files");
        assert!(
            r.bytes_after < r.bytes_before + 1000,
            "{level:?}: {} then {}",
            r.bytes_before,
            r.bytes_after
        );
        let got = contents(&a);
        assert_eq!(got["copies/small copy.bin"], small);
        assert_eq!(got["copies/big copy.bin"], big);
        // The original removed, the copy keeps the bytes.
        remove(&a, "one");
        let got = contents(&a);
        assert_eq!(got.len(), 2);
        assert_eq!(got["copies/big copy.bin"], big);
        let report = ops::test(&a, &Selection::all(), &threads(4), &mut SimpleCtx::new()).unwrap();
        assert!(report.ok(), "{:?}", report.errors);
        fs::remove_file(&a).unwrap();
        fs::remove_dir_all(&copies).unwrap();
    }
}

/// An edit keeps each kept file's hash; a file kept from an archive written before M15 has
/// none, and an archive none of whose files has one gets no section 4.
#[test]
fn an_edit_keeps_hashes_and_old_files_have_none() {
    let root = tempfile::tempdir().unwrap();
    let old = repo().join("tests/fixtures/bhive/fast.bhive");
    let a = root.path().join("old.bhive");
    fs::copy(&old, &a).unwrap();
    assert!(hashes_of(&a).iter().all(|(_, sha)| sha.is_none()));
    // A rename keeps every entry, none with a hash: still no section 4.
    ops::edit(
        &a,
        &EditOp::Rename {
            from: "tree/hello.txt".into(),
            to: "tree/hi.txt".into(),
        },
        &mut |_| Ok(WriteSpec::Bhive(BhiveWriteOptions::default())),
        &EditOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
    assert!(
        index_sections(&a)
            .iter()
            .all(|&id| id != SECTION_FILE_HASHES)
    );
    // A file added has one; the kept ones still don't.
    let new = root.path().join("new.txt");
    fs::write(&new, b"new honey\n").unwrap();
    add(&a, vec![new], BhiveWriteOptions::default());
    let hashes = hashes_of(&a);
    let (with, without): (Vec<_>, Vec<_>) = hashes.iter().partition(|(_, sha)| sha.is_some());
    assert_eq!(with.len(), 1);
    assert_eq!(
        with[0],
        &("new.txt".to_owned(), Some(sha256(b"new honey\n")))
    );
    assert!(without.len() > 5);
    // Edited again, every hash stays as it was.
    let more = root.path().join("more.txt");
    fs::write(&more, b"more\n").unwrap();
    add(&a, vec![more], BhiveWriteOptions::default());
    let again = hashes_of(&a);
    assert_eq!(&again[..hashes.len()], &hashes[..]);
    assert_eq!(again.last().unwrap().1, Some(sha256(b"more\n")));
}

fn repo() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../..")
}

/// The ids of an archive's index sections.
fn index_sections(archive: &Path) -> Vec<u64> {
    let mut ids = Vec::new();
    resectioned(&fs::read(archive).unwrap(), |sections| {
        ids = sections.iter().map(|(id, _)| *id).collect();
    })
    .unwrap();
    ids
}

/// The comment is written, shown by `info`, kept by an edit and a conversion that don't give
/// one, replaced by one that does, and cleared by an empty one; a comment over 64 KiB is
/// refused before anything is written.
#[test]
fn the_comment_is_kept_changed_and_cleared() {
    let root = tempfile::tempdir().unwrap();
    let input = root.path().join("in");
    write_tree(&input, &[("a.txt", b"a".to_vec())]);
    let a = root.path().join("c.bhive");
    let comment = |c: Option<&str>| BhiveWriteOptions {
        comment: c.map(str::to_owned),
        ..BhiveWriteOptions::default()
    };
    let info_comment = |p: &Path| {
        let mut r = reader(p);
        let info = r.info(&mut SimpleCtx::new()).unwrap();
        assert_eq!(info.comment.as_deref(), r.comment());
        info.comment
    };
    create(
        &a,
        std::slice::from_ref(&input),
        comment(Some("first\nline")),
    );
    assert_eq!(info_comment(&a).as_deref(), Some("first\nline"));
    assert!(index_sections(&a).contains(&SECTION_COMMENT));

    let b = root.path().join("b.txt");
    fs::write(&b, b"b").unwrap();
    add(&a, vec![b.clone()], comment(None));
    assert_eq!(info_comment(&a).as_deref(), Some("first\nline"));
    remove(&a, "b.txt");
    assert_eq!(info_comment(&a).as_deref(), Some("first\nline"));

    // Converted to another level, its files decoded: still there.
    let converted = root.path().join("converted.bhive");
    ops::convert(
        &a,
        &converted,
        ArchiveKind::Bhive,
        &WriteSpec::Bhive(BhiveWriteOptions {
            level: Level::None,
            ..BhiveWriteOptions::default()
        }),
        &ConvertOptions::default(),
        &OpenOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
    assert_eq!(info_comment(&converted).as_deref(), Some("first\nline"));

    add(&a, vec![b.clone()], comment(Some("second")));
    assert_eq!(info_comment(&a).as_deref(), Some("second"));
    remove(&a, "b.txt");
    add(&a, vec![b], comment(Some("")));
    assert_eq!(info_comment(&a), None);
    assert!(!index_sections(&a).contains(&SECTION_COMMENT));

    let long = "x".repeat(65_537);
    let e = ops::create(
        &root.path().join("long.bhive"),
        std::slice::from_ref(&input),
        &WriteSpec::Bhive(comment(Some(&long))),
        &CreateOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap_err();
    assert_eq!(e.kind, ErrorKind::InvalidArgs, "{e}");
    assert!(!root.path().join("long.bhive").exists());
}

fn m15_dir() -> PathBuf {
    repo().join("tests/fixtures/bhive-m15")
}

fn m15_manifest() -> Vec<serde_json::Value> {
    let text = fs::read_to_string(m15_dir().join("manifest.json")).unwrap();
    let v: serde_json::Value = serde_json::from_str(&text).unwrap();
    v["fixtures"].as_array().unwrap().clone()
}

/// Each fixture of `tests/fixtures/bhive-m15/` lists, hashes, tests and extracts as its record
/// says: each file's SHA-256, the comment, and the files that are damaged.
#[test]
fn every_m15_fixture_reads_as_its_record_says() {
    let all = m15_manifest();
    assert_eq!(all.len(), 4, "the manifest lists every fixture");
    for fx in &all {
        let name = fx["file"].as_str().unwrap();
        let path = m15_dir().join(name);
        let damaged: Vec<&str> = fx["damaged"]
            .as_array()
            .map(|d| d.iter().filter_map(|p| p.as_str()).collect())
            .unwrap_or_default();
        let no_hashes = fx["no_hashes"] == true;
        let mut r = reader(&path);
        let mut cx = SimpleCtx::new();
        assert_eq!(r.comment(), fx["comment"].as_str(), "{name}");
        let entries = r.entries(&mut cx).unwrap().to_vec();
        let want = fx["entries"].as_array().unwrap();
        assert_eq!(entries.len(), want.len(), "{name}");
        for (e, w) in entries.iter().zip(want) {
            assert_eq!(e.path, w["path"].as_str().unwrap(), "{name}");
            let sha = r.sha256(e.id).map(|s| hex(&s));
            match w["sha256"].as_str() {
                None => assert_eq!(sha, None, "{name}: {}", e.path),
                Some(_) if no_hashes => assert_eq!(sha, None, "{name}: {}", e.path),
                Some(real) if damaged.contains(&e.path.as_str()) => {
                    assert_ne!(sha.as_deref(), Some(real), "{name}: {}", e.path);
                    assert!(sha.is_some(), "{name}: {}", e.path);
                }
                Some(real) => assert_eq!(sha.as_deref(), Some(real), "{name}: {}", e.path),
            }
        }
        for n in [1, 4] {
            let report = ops::test(&path, &Selection::all(), &threads(n), &mut cx).unwrap();
            let bad: Vec<&str> = report.errors.iter().map(|e| e.path.as_str()).collect();
            assert_eq!(bad, damaged, "{name}");
            let dest = tempfile::tempdir().unwrap();
            let done = ops::extract(
                &path,
                dest.path(),
                &Selection::all(),
                &threads(n),
                FsOptions::default(),
                &mut cx,
            );
            assert_eq!(done.is_err(), !damaged.is_empty(), "{name}");
            let got: BTreeMap<String, String> = read_tree(dest.path())
                .into_iter()
                .map(|(p, data)| (p, hex(&sha256(&data))))
                .collect();
            let files: BTreeMap<String, String> = want
                .iter()
                .filter(|w| w["kind"] == "file")
                .filter(|w| !damaged.contains(&w["path"].as_str().unwrap()))
                .map(|w| {
                    (
                        w["path"].as_str().unwrap().to_owned(),
                        w["sha256"].as_str().unwrap().to_owned(),
                    )
                })
                .collect();
            assert_eq!(got, files, "{name} on {n} threads");
        }
    }
}

/// A Python that has Zstandard in its standard library (3.14), if this machine has one.
/// `BEEZIP_REQUIRE_PYTHON=1` (CI) makes its absence a failure.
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

/// docs/bhive_reader.py reads each M15 fixture's hashes and comment as BeeZip does, tests it,
/// and extracts it, finding the same damaged files; and it agrees on archives BeeZip writes
/// here, a file across cells among them.
#[test]
fn the_python_reader_agrees_on_hashes_and_comments() {
    let Some(python) = python() else {
        return;
    };
    let script = repo().join("docs/bhive_reader.py");
    let run = |args: &[&std::ffi::OsStr]| {
        std::process::Command::new(&python)
            .arg("-I")
            .arg(&script)
            .args(args)
            .output()
            .unwrap()
    };
    let agrees = |path: &Path, damaged: &[&str], what: &str| {
        let out = run(&["hashes".as_ref(), path.as_os_str()]);
        assert_eq!(out.status.code(), Some(0), "{what}");
        let mut r = reader(path);
        let entries = r.entries(&mut SimpleCtx::new()).unwrap().to_vec();
        let want: Vec<String> = entries
            .iter()
            .map(|e| {
                let sha = r.sha256(e.id).map_or("-".to_owned(), |s| hex(&s));
                format!("{sha}\t{}", e.path)
            })
            .collect();
        let listed = String::from_utf8(out.stdout).unwrap();
        assert_eq!(listed.lines().collect::<Vec<_>>(), want, "{what}");

        let out = run(&["comment".as_ref(), path.as_os_str()]);
        let shown = r
            .comment()
            .map(|c| c.replace('\n', "\\n").replace('\t', "\\t") + "\n")
            .unwrap_or_default();
        assert_eq!(String::from_utf8(out.stdout).unwrap(), shown, "{what}");

        let code = i32::from(!damaged.is_empty());
        let out = run(&["test".as_ref(), path.as_os_str()]);
        let err = String::from_utf8_lossy(&out.stderr).into_owned();
        assert_eq!(out.status.code(), Some(code), "{what}: {err}");
        for d in damaged {
            assert!(
                err.contains(&format!("{d}: doesn't match its SHA-256")),
                "{what}: {err}"
            );
        }
        let dest = tempfile::tempdir().unwrap();
        let out = run(&[
            "extract".as_ref(),
            path.as_os_str(),
            dest.path().as_os_str(),
        ]);
        assert_eq!(out.status.code(), Some(code), "{what}");
        let got = read_tree(dest.path());
        for e in entries.iter().filter(|e| e.kind == EntryKind::File) {
            assert_eq!(
                got.contains_key(&e.path),
                !damaged.contains(&e.path.as_str()),
                "{what}: {}",
                e.path
            );
        }
    };
    for fx in m15_manifest() {
        let name = fx["file"].as_str().unwrap();
        let damaged: Vec<&str> = fx["damaged"]
            .as_array()
            .map(|d| d.iter().filter_map(|p| p.as_str()).collect())
            .unwrap_or_default();
        agrees(&m15_dir().join(name), &damaged, name);
    }
    let root = tempfile::tempdir().unwrap();
    let input = root.path().join("in");
    write_tree(&input, &shapes(40_000));
    for level in [Level::None, Level::Balanced] {
        let archive = root.path().join(format!("{}.bhive", level.name()));
        let mut opts = spec(level, 4, Some(40_000));
        opts.comment = Some("written here\tfor the reader".into());
        create(&archive, std::slice::from_ref(&input), opts);
        agrees(&archive, &[], level.name());
    }
}
