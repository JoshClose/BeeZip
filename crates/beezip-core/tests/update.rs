//! `archive.update`'s plan (docs/M15.md §2) on every format BeeZip edits: new files added,
//! changed ones replaced, unchanged ones left alone, gone ones taken out with `delete`; by time
//! within each format's precision, and by content; excludes, dry runs, folder and file inputs,
//! case on Windows, hard links, and the refusals.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    collections::BTreeMap,
    fs,
    io::Read,
    path::{Path, PathBuf},
    time::Duration,
};

use beezip_core::{
    Action, ArchiveKind, CodecId, Compare, CreateOptions, Ctx, EditOp, EditOptions, EditReport,
    EncodeOpts, Entry, EntryKind, EntrySink, ErrorKind, FsOptions, OpenOptions, Selection,
    SimpleCtx, UpdateOptions, WriteSpec,
    format::{bhive::BhiveWriteOptions, sevenz::SevenZWriteOptions, zip::ZipWriteOptions},
    open, ops,
};
use filetime::FileTime;

const KINDS: [ArchiveKind; 8] = [
    ArchiveKind::Zip,
    ArchiveKind::Bhive,
    ArchiveKind::SevenZ,
    ArchiveKind::Tar(None),
    ArchiveKind::Tar(Some(CodecId::Gzip)),
    ArchiveKind::Cpio(None),
    ArchiveKind::Cpio(Some(CodecId::Zstd)),
    ArchiveKind::Ar,
];

/// The time every file starts with: a whole, even second, so zip's DOS time keeps it too.
const T: i64 = 1_700_000_000;

fn ext(kind: ArchiveKind) -> String {
    match kind {
        ArchiveKind::Zip => "zip".into(),
        ArchiveKind::SevenZ => "7z".into(),
        k => k.name(),
    }
}

fn spec(kind: ArchiveKind) -> WriteSpec {
    match kind {
        ArchiveKind::Zip => WriteSpec::Zip(ZipWriteOptions::default()),
        ArchiveKind::Bhive => WriteSpec::Bhive(BhiveWriteOptions {
            threads: 2,
            ..BhiveWriteOptions::default()
        }),
        ArchiveKind::SevenZ => WriteSpec::SevenZ(SevenZWriteOptions::default()),
        ArchiveKind::Tar(codec) => WriteSpec::Tar {
            codec,
            opts: EncodeOpts::default(),
        },
        ArchiveKind::Cpio(codec) => WriteSpec::Cpio {
            codec,
            opts: EncodeOpts::default(),
        },
        ArchiveKind::Ar => WriteSpec::Ar,
        other => panic!("{other:?} isn't edited"),
    }
}

/// Whether `kind` keeps whole seconds only (as written by BeeZip: zip's extended timestamp,
/// tar, cpio, ar); 7z keeps 100 ns and a `.bhive` the time exactly.
fn seconds(kind: ArchiveKind) -> bool {
    !matches!(kind, ArchiveKind::SevenZ | ArchiveKind::Bhive)
}

/// Writes `files` (path → data; a path ending in `/` is a folder) under `dir`, each file
/// modified at `T`.
fn tree(dir: &Path, files: &[(&str, &[u8])]) {
    for (p, data) in files {
        let path = dir.join(p);
        if p.ends_with('/') {
            fs::create_dir_all(&path).unwrap();
        } else {
            fs::create_dir_all(path.parent().unwrap()).unwrap();
            fs::write(&path, data).unwrap();
            touch(&path, T, 0);
        }
    }
}

fn touch(path: &Path, secs: i64, nanos: u32) {
    filetime::set_file_mtime(path, FileTime::from_unix_time(secs, nanos)).unwrap();
}

/// Writes `data` to `path`, keeping its modification time.
fn rewrite_keeping_time(path: &Path, data: &[u8]) {
    let t = FileTime::from_last_modification_time(&fs::metadata(path).unwrap());
    fs::write(path, data).unwrap();
    filetime::set_file_mtime(path, t).unwrap();
}

fn create(archive: &Path, kind: ArchiveKind, inputs: &[PathBuf]) {
    ops::create(
        archive,
        inputs,
        &spec(kind),
        &CreateOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
}

fn options(inputs: &[&Path]) -> UpdateOptions {
    UpdateOptions {
        inputs: inputs.iter().map(|p| p.to_path_buf()).collect(),
        ..UpdateOptions::default()
    }
}

fn update_with(
    archive: &Path,
    up: UpdateOptions,
    dry_run: bool,
    cx: &mut SimpleCtx,
) -> beezip_core::Result<EditReport> {
    ops::edit(
        archive,
        &EditOp::Update(up),
        &mut |k| Ok(spec(k)),
        &EditOptions {
            dry_run,
            ..EditOptions::default()
        },
        cx,
    )
}

fn update(archive: &Path, up: UpdateOptions, dry_run: bool) -> beezip_core::Result<EditReport> {
    update_with(archive, up, dry_run, &mut SimpleCtx::new())
}

/// A report's changes, by action, sorted, without folders' trailing `/`.
fn changes(r: &EditReport) -> Vec<(Action, String)> {
    let mut c: Vec<(Action, String)> = r
        .plan
        .iter()
        .map(|c| (c.action, c.path.trim_end_matches('/').to_owned()))
        .collect();
    c.sort_by(|a, b| {
        a.1.cmp(&b.1)
            .then(format!("{:?}", a.0).cmp(&format!("{:?}", b.0)))
    });
    c
}

fn sorted(mut c: Vec<(Action, &str)>) -> Vec<(Action, String)> {
    c.sort_by(|a, b| {
        a.1.cmp(b.1)
            .then(format!("{:?}", a.0).cmp(&format!("{:?}", b.0)))
    });
    c.into_iter().map(|(a, p)| (a, p.to_owned())).collect()
}

/// Collects every entry: files' data by path, and folders.
#[derive(Default)]
struct Collect {
    files: BTreeMap<String, Vec<u8>>,
    dirs: Vec<String>,
}

impl EntrySink for Collect {
    fn entry(
        &mut self,
        entry: &Entry,
        data: &mut dyn Read,
        _cx: &mut dyn Ctx,
    ) -> beezip_core::Result<()> {
        let path = beezip_core::format::normalize(&entry.path);
        match &entry.kind {
            EntryKind::Dir => self.dirs.push(path),
            _ => {
                let mut b = Vec::new();
                data.read_to_end(&mut b).unwrap();
                self.files.insert(path, b);
            }
        }
        Ok(())
    }
}

fn read_with(archive: &Path, cx: &mut SimpleCtx) -> Collect {
    let mut opened = open(archive, &OpenOptions::default(), cx).unwrap();
    let mut c = Collect::default();
    opened
        .reader
        .extract(&Selection::all(), &mut c, cx)
        .unwrap();
    c.dirs.sort();
    c
}

fn read(archive: &Path) -> Collect {
    read_with(archive, &mut SimpleCtx::new())
}

fn tests_clean(archive: &Path, cx: &mut SimpleCtx) {
    let report = ops::test(archive, &Selection::all(), &OpenOptions::default(), cx).unwrap();
    assert!(report.ok(), "{:?}", report.errors);
}

fn extract(archive: &Path, dest: &Path) {
    ops::extract(
        archive,
        dest,
        &Selection::all(),
        &OpenOptions::default(),
        FsOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
}

/// Every format: new, changed, unchanged, gone and excluded files and folders, as a dry run
/// and then written; and a second update that finds nothing to do and writes nothing.
#[test]
fn updates_every_format() {
    for kind in KINDS {
        let what = ext(kind);
        let dir = tempfile::tempdir().unwrap();
        let src = dir.path().join("src");
        tree(
            &src,
            &[
                ("a.txt", b"alpha"),
                ("b.txt", b"bravo"),
                ("sub/c.txt", b"charlie"),
                ("old.txt", b"old"),
                ("empty/", b""),
                ("skip.log", b"log"),
                ("gone.log", b"gone"),
            ],
        );
        let archive = dir.path().join(format!("a.{what}"));
        create(&archive, kind, std::slice::from_ref(&src));

        // a.txt: other bytes of the same size, and a later time. b.txt: another size, the same
        // time. c.txt: a time within what the format keeps. Then a new file and folder, two
        // gone, and the excluded files changed and gone.
        fs::write(src.join("a.txt"), b"ALPHA").unwrap();
        touch(&src.join("a.txt"), T + 10, 0);
        rewrite_keeping_time(&src.join("b.txt"), b"bravo2");
        let close = if seconds(kind) { 500_000_000 } else { 0 };
        touch(&src.join("sub/c.txt"), T, close);
        tree(&src, &[("new.txt", b"new"), ("sub2/d.txt", b"delta")]);
        fs::remove_file(src.join("old.txt")).unwrap();
        fs::remove_dir(src.join("empty")).unwrap();
        fs::write(src.join("skip.log"), b"LOG!").unwrap();
        fs::remove_file(src.join("gone.log")).unwrap();

        let dirs = kind != ArchiveKind::Ar;
        let up = |delete: bool| UpdateOptions {
            delete,
            create: CreateOptions {
                exclude: vec!["*.log".into()],
                ..CreateOptions::default()
            },
            ..options(&[&src])
        };
        let before = fs::read(&archive).unwrap();
        let mut want = vec![
            (Action::Replace, "src/a.txt"),
            (Action::Replace, "src/b.txt"),
            (Action::Add, "src/new.txt"),
            (Action::Add, "src/sub2/d.txt"),
        ];
        if dirs {
            want.push((Action::Add, "src/sub2"));
        }
        let r = update(&archive, up(false), true).unwrap();
        assert_eq!(changes(&r), sorted(want.clone()), "{what}");
        assert_eq!(
            (r.added, r.replaced, r.removed),
            (2 + u64::from(dirs), 2, 0)
        );
        assert_eq!(r.unchanged, 1, "{what}: c.txt");
        assert!(r.dry_run);
        assert_eq!(
            fs::read(&archive).unwrap(),
            before,
            "{what}: a dry run writes nothing"
        );

        // With `delete`, what is gone goes too, except what is excluded.
        want.push((Action::Remove, "src/old.txt"));
        if dirs {
            want.push((Action::Remove, "src/empty"));
        }
        let r = update(&archive, up(true), true).unwrap();
        assert_eq!(changes(&r), sorted(want.clone()), "{what}");
        assert_eq!(fs::read(&archive).unwrap(), before, "{what}");

        let r = update(&archive, up(true), false).unwrap();
        assert!(!r.dry_run);
        assert_eq!(
            changes(&r),
            sorted(want),
            "{what}: the report has the paths too"
        );
        assert_eq!(
            (r.added, r.replaced, r.removed, r.unchanged),
            (2 + u64::from(dirs), 2, 1 + u64::from(dirs), 1),
            "{what}"
        );
        let after = read(&archive);
        let expect: BTreeMap<String, Vec<u8>> = [
            ("src/a.txt", &b"ALPHA"[..]),
            ("src/b.txt", b"bravo2"),
            ("src/sub/c.txt", b"charlie"),
            ("src/new.txt", b"new"),
            ("src/sub2/d.txt", b"delta"),
            ("src/skip.log", b"log"),
            ("src/gone.log", b"gone"),
        ]
        .into_iter()
        .map(|(p, d)| (p.to_owned(), d.to_vec()))
        .collect();
        assert_eq!(after.files, expect, "{what}");
        if dirs {
            assert!(after.dirs.contains(&"src/sub2".to_owned()), "{what}");
            assert!(!after.dirs.contains(&"src/empty".to_owned()), "{what}");
        }
        tests_clean(&archive, &mut SimpleCtx::new());

        // Up to date: nothing to do, and nothing written.
        let before = fs::read(&archive).unwrap();
        let r = update(&archive, up(true), false).unwrap();
        assert_eq!(changes(&r), [], "{what}");
        assert_eq!((r.added, r.replaced, r.removed), (0, 0, 0), "{what}");
        assert_eq!(r.unchanged, 5, "{what}");
        assert_eq!(fs::read(&archive).unwrap(), before, "{what}");
    }
}

/// `Compare::Content` replaces a file with other bytes of the same size and time, and leaves
/// one whose time alone changed; `Compare::Time` does the opposite.
#[test]
fn content_compares_the_bytes() {
    for kind in KINDS {
        let what = ext(kind);
        let dir = tempfile::tempdir().unwrap();
        let src = dir.path().join("src");
        let big: Vec<u8> = (0..600_000u32).map(|i| (i % 251) as u8).collect();
        tree(
            &src,
            &[
                ("same.txt", b"12345"),
                ("edited.txt", b"abcde"),
                ("touched.txt", b"xyz"),
                ("empty.txt", b""),
                ("big.bin", &big),
            ],
        );
        let archive = dir.path().join(format!("a.{what}"));
        create(&archive, kind, std::slice::from_ref(&src));
        rewrite_keeping_time(&src.join("edited.txt"), b"abXde");
        touch(&src.join("touched.txt"), T + 100, 0);
        // Past the first buffer: the last byte differs.
        let mut big2 = big.clone();
        *big2.last_mut().unwrap() ^= 1;
        rewrite_keeping_time(&src.join("big.bin"), &big2);

        let by = |compare: Compare| UpdateOptions {
            compare,
            ..options(&[&src])
        };
        let r = update(&archive, by(Compare::Time), true).unwrap();
        assert_eq!(
            changes(&r),
            sorted(vec![(Action::Replace, "src/touched.txt")]),
            "{what}"
        );
        assert_eq!(r.unchanged, 4, "{what}");
        let r = update(&archive, by(Compare::Content), true).unwrap();
        assert_eq!(
            changes(&r),
            sorted(vec![
                (Action::Replace, "src/edited.txt"),
                (Action::Replace, "src/big.bin")
            ]),
            "{what}"
        );
        assert_eq!(r.unchanged, 3, "{what}");

        update(&archive, by(Compare::Content), false).unwrap();
        let files = read(&archive).files;
        assert_eq!(files["src/edited.txt"], b"abXde", "{what}");
        assert_eq!(files["src/big.bin"], big2, "{what}");
        assert_eq!(files["src/touched.txt"], b"xyz", "{what}");
        tests_clean(&archive, &mut SimpleCtx::new());
        let r = update(&archive, by(Compare::Content), true).unwrap();
        assert_eq!(changes(&r), [], "{what}");
        assert_eq!(r.unchanged, 5, "{what}");
    }
}

/// A time within what the format keeps is the same time; past it, the file changed.
#[test]
fn times_within_each_formats_precision() {
    for kind in KINDS {
        let what = ext(kind);
        let dir = tempfile::tempdir().unwrap();
        let src = dir.path().join("src");
        tree(&src, &[("x.txt", b"x")]);
        let archive = dir.path().join(format!("a.{what}"));
        create(&archive, kind, std::slice::from_ref(&src));
        let x = src.join("x.txt");
        for (secs, nanos, changed) in [
            (T, 0, false),
            (T, 600_000_000, !seconds(kind)),
            (T + 1, 200_000_000, true),
            (T - 1, 0, true),
        ] {
            touch(&x, secs, nanos);
            let r = update(&archive, options(&[&src]), true).unwrap();
            assert_eq!(
                (r.replaced, r.unchanged),
                if changed { (1, 0) } else { (0, 1) },
                "{what} at {secs}.{nanos:09}"
            );
        }
    }
}

/// Zip's three times: the DOS time keeps even seconds, the extended timestamp seconds and the
/// NTFS time 100 ns. Each fixture is extracted, which sets the files' times from it.
#[test]
fn zip_times_by_where_they_come_from() {
    let fixtures = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/fixtures/thirdparty");
    for (name, inside, past) in [
        // Python's zipfile writes DOS times only.
        (
            "python-zip64.zip",
            Duration::from_millis(1500),
            Duration::from_secs(2),
        ),
        // bsdtar writes extended timestamps.
        (
            "bsdtar.zip",
            Duration::from_millis(500),
            Duration::from_secs(1),
        ),
        // 7-Zip writes NTFS times.
        ("7z-deflate.zip", Duration::ZERO, Duration::from_micros(1)),
    ] {
        let dir = tempfile::tempdir().unwrap();
        let archive = dir.path().join(name);
        fs::copy(fixtures.join(name), &archive).unwrap();
        let out = dir.path().join("out");
        extract(&archive, &out);
        let root = fs::read_dir(&out).unwrap().next().unwrap().unwrap().path();
        let r = update(&archive, options(&[&root]), true).unwrap();
        assert_eq!(changes(&r), [], "{name}: as extracted");
        assert!(r.unchanged > 0, "{name}");
        // One file, later by a little and then by enough.
        let file = walk_files(&root).into_iter().next().unwrap();
        let t = fs::metadata(&file).unwrap().modified().unwrap();
        for (later, changed) in [(inside, false), (past, true)] {
            filetime::set_file_mtime(&file, FileTime::from_system_time(t + later)).unwrap();
            let r = update(&archive, options(&[&root]), true).unwrap();
            assert_eq!(r.replaced, u64::from(changed), "{name}: {later:?} later");
        }
    }
}

fn walk_files(dir: &Path) -> Vec<PathBuf> {
    let mut out = Vec::new();
    let mut stack = vec![dir.to_path_buf()];
    while let Some(d) = stack.pop() {
        let mut items: Vec<PathBuf> = fs::read_dir(&d)
            .unwrap()
            .map(|e| e.unwrap().path())
            .collect();
        items.sort();
        for p in items {
            if p.is_dir() {
                stack.push(p);
            } else if p.metadata().unwrap().len() > 0 {
                out.push(p);
            }
        }
    }
    out.sort();
    out
}

/// A single file as an input, under `dir`; and a folder put under `dir` beside what the
/// archive holds at the top, which `delete` doesn't touch.
#[test]
fn a_file_input_and_a_dir() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    tree(&src, &[("a.txt", b"a"), ("b.txt", b"b")]);
    let archive = dir.path().join("a.zip");
    create(&archive, ArchiveKind::Zip, std::slice::from_ref(&src));
    let notes = dir.path().join("notes.txt");
    fs::write(&notes, b"notes").unwrap();
    let into_docs = |input: &Path| UpdateOptions {
        dir: "docs".into(),
        delete: true,
        ..options(&[input])
    };

    let r = update(&archive, into_docs(&notes), false).unwrap();
    assert_eq!(changes(&r), sorted(vec![(Action::Add, "docs/notes.txt")]));
    fs::write(&notes, b"notes, longer").unwrap();
    let r = update(&archive, into_docs(&notes), false).unwrap();
    assert_eq!(
        changes(&r),
        sorted(vec![(Action::Replace, "docs/notes.txt")])
    );
    assert_eq!(read(&archive).files["docs/notes.txt"], b"notes, longer");

    // The folder under `docs`: src/ at the top stays as it is, even with `delete`.
    let r = update(&archive, into_docs(&src), false).unwrap();
    assert_eq!(
        changes(&r),
        sorted(vec![
            (Action::Add, "docs/src"),
            (Action::Add, "docs/src/a.txt"),
            (Action::Add, "docs/src/b.txt"),
        ])
    );
    fs::remove_file(src.join("b.txt")).unwrap();
    let r = update(&archive, into_docs(&src), false).unwrap();
    assert_eq!(
        changes(&r),
        sorted(vec![(Action::Remove, "docs/src/b.txt")])
    );
    assert_eq!(r.unchanged, 1);
    let files = read(&archive).files;
    assert!(files.contains_key("src/b.txt"));
    assert!(
        files.contains_key("docs/notes.txt"),
        "another input's entries stay"
    );
    assert!(!files.contains_key("docs/src/b.txt"));
}

/// On Windows a name that differs only in case is the same file; elsewhere it is another.
#[test]
fn case_on_windows() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    tree(&src, &[("Readme.TXT", b"read me")]);
    let archive = dir.path().join("a.tar");
    create(&archive, ArchiveKind::Tar(None), std::slice::from_ref(&src));
    fs::rename(src.join("Readme.TXT"), src.join("readme.txt")).unwrap();
    let r = update(
        &archive,
        UpdateOptions {
            delete: true,
            ..options(&[&src])
        },
        true,
    )
    .unwrap();
    if cfg!(windows) {
        assert_eq!(changes(&r), []);
        assert_eq!(r.unchanged, 1);
    } else {
        assert_eq!(
            changes(&r),
            sorted(vec![
                (Action::Remove, "src/Readme.TXT"),
                (Action::Add, "src/readme.txt"),
            ])
        );
    }
}

/// A file where a folder was replaces it, and what was under it goes only with `delete`; a
/// folder where a file was replaces it.
#[test]
fn a_file_where_a_folder_was_and_back() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    tree(&src, &[("x/y.txt", b"y"), ("f", b"file")]);
    let archive = dir.path().join("a.7z");
    create(&archive, ArchiveKind::SevenZ, std::slice::from_ref(&src));
    fs::remove_dir_all(src.join("x")).unwrap();
    fs::write(src.join("x"), b"now a file").unwrap();
    fs::remove_file(src.join("f")).unwrap();
    tree(&src, &[("f/inside.txt", b"inside")]);

    let err = update(&archive, options(&[&src]), true).unwrap_err();
    assert_eq!(err.kind, ErrorKind::Conflict, "{}", err.message);
    assert!(err.message.contains("delete"), "{}", err.message);
    let r = update(
        &archive,
        UpdateOptions {
            delete: true,
            ..options(&[&src])
        },
        false,
    )
    .unwrap();
    assert_eq!(
        changes(&r),
        sorted(vec![
            (Action::Replace, "src/f"),
            (Action::Add, "src/f/inside.txt"),
            (Action::Replace, "src/x"),
            (Action::Remove, "src/x/y.txt"),
        ])
    );
    let after = read(&archive);
    assert_eq!(after.files["src/x"], b"now a file");
    assert_eq!(after.files["src/f/inside.txt"], b"inside");
    assert!(after.dirs.contains(&"src/f".to_owned()));
    tests_clean(&archive, &mut SimpleCtx::new());
}

/// A tar's hard link goes with its target: a target replaced takes the link from disk too, and
/// one whose link is excluded is refused.
#[test]
fn hard_links_follow_their_target() {
    let fixtures = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/fixtures/thirdparty");
    let dir = tempfile::tempdir().unwrap();
    let archive = dir.path().join("a.tar");
    fs::copy(fixtures.join("gnutar-gnu.tar"), &archive).unwrap();
    let out = dir.path().join("out");
    extract(&archive, &out);
    let links = out.join("links");
    for compare in [Compare::Time, Compare::Content] {
        let r = update(
            &archive,
            UpdateOptions {
                compare,
                ..options(&[&links])
            },
            true,
        )
        .unwrap();
        assert_eq!(changes(&r), [], "{compare:?}: as extracted");
    }

    let target = links.join("hard-hello");
    let t = FileTime::from_last_modification_time(&fs::metadata(&target).unwrap());
    fs::write(&target, b"a new hello\n").unwrap();
    filetime::set_file_mtime(&target, t).unwrap();
    let err = update(
        &archive,
        UpdateOptions {
            create: CreateOptions {
                exclude: vec!["hello.txt".into()],
                ..CreateOptions::default()
            },
            ..options(&[&links])
        },
        true,
    )
    .unwrap_err();
    assert_eq!(err.kind, ErrorKind::Conflict, "{}", err.message);
    assert!(err.message.contains("links/hello.txt"), "{}", err.message);

    let r = update(&archive, options(&[&links]), false).unwrap();
    assert_eq!(
        changes(&r),
        sorted(vec![
            (Action::Replace, "links/hard-hello"),
            (Action::Replace, "links/hello.txt"),
        ])
    );
    let files = read(&archive).files;
    assert_eq!(files["links/hard-hello"], b"a new hello\n");
    assert_eq!(
        files["links/hello.txt"],
        fs::read(links.join("hello.txt")).unwrap()
    );
    tests_clean(&archive, &mut SimpleCtx::new());
}

/// An encrypted zip: compared by content, its entries are decoded (an AES entry keeps no
/// CRC-32), with the password that opened it.
#[test]
fn an_encrypted_zip_by_content() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    tree(&src, &[("a.txt", b"secret a"), ("b.txt", b"secret b")]);
    let archive = dir.path().join("a.zip");
    let zip = WriteSpec::Zip(ZipWriteOptions {
        password: Some("pw".into()),
        ..ZipWriteOptions::default()
    });
    ops::create(
        &archive,
        std::slice::from_ref(&src),
        &zip,
        &CreateOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
    rewrite_keeping_time(&src.join("b.txt"), b"SECRET B");
    let up = UpdateOptions {
        compare: Compare::Content,
        ..options(&[&src])
    };
    let err = update(&archive, up.clone(), true).unwrap_err();
    assert_eq!(err.kind, ErrorKind::PasswordRequired, "{}", err.message);
    let mut cx = SimpleCtx::new().with_password("pw");
    let r = ops::edit(
        &archive,
        &EditOp::Update(up),
        &mut |_| Ok(zip.clone()),
        &EditOptions::default(),
        &mut cx,
    )
    .unwrap();
    assert_eq!(changes(&r), sorted(vec![(Action::Replace, "src/b.txt")]));
    assert_eq!(r.unchanged, 1);
    let c = read_with(&archive, &mut SimpleCtx::new().with_password("pw"));
    assert_eq!(c.files["src/b.txt"], b"SECRET B");
}

#[test]
fn refusals() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    tree(&src, &[("a.txt", b"a")]);
    let archive = dir.path().join("a.zip");
    create(&archive, ArchiveKind::Zip, std::slice::from_ref(&src));
    let other = dir.path().join("other").join("src");
    tree(&other, &[("b.txt", b"b")]);

    let err = update(&archive, options(&[&src, &other]), true).unwrap_err();
    assert_eq!(err.kind, ErrorKind::InvalidArgs, "{}", err.message);
    assert!(err.message.contains("both"), "{}", err.message);
    let err = update(&archive, options(&[&dir.path().join("missing")]), true).unwrap_err();
    assert_ne!(err.kind, ErrorKind::InvalidArgs, "{}", err.message);
    let err = update(
        &archive,
        UpdateOptions {
            dir: "../up".into(),
            ..options(&[&src])
        },
        true,
    )
    .unwrap_err();
    assert_eq!(err.kind, ErrorKind::InvalidArgs, "{}", err.message);
    let err = update(&archive, options(&[]), true).unwrap_err();
    assert_eq!(err.kind, ErrorKind::InvalidArgs, "{}", err.message);
    // A file in the archive where an input would put a folder.
    let docs = dir.path().join("docs");
    fs::write(&docs, b"docs").unwrap();
    update(&archive, options(&[&docs]), false).unwrap();
    let err = update(
        &archive,
        UpdateOptions {
            dir: "docs".into(),
            ..options(&[&src])
        },
        true,
    )
    .unwrap_err();
    assert_eq!(err.kind, ErrorKind::Conflict, "{}", err.message);
}

/// Symbolic links are compared by their targets.
#[cfg(unix)]
#[test]
fn links_by_their_targets() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    tree(&src, &[("a.txt", b"a"), ("b.txt", b"b")]);
    std::os::unix::fs::symlink("a.txt", src.join("link")).unwrap();
    for kind in [ArchiveKind::Zip, ArchiveKind::Tar(None), ArchiveKind::Bhive] {
        let what = ext(kind);
        let archive = dir.path().join(format!("a.{what}"));
        create(&archive, kind, std::slice::from_ref(&src));
        let r = update(&archive, options(&[&src]), true).unwrap();
        assert_eq!(changes(&r), [], "{what}");
        assert_eq!(r.unchanged, 3, "{what}");
        fs::remove_file(src.join("link")).unwrap();
        std::os::unix::fs::symlink("b.txt", src.join("link")).unwrap();
        let r = update(&archive, options(&[&src]), true).unwrap();
        assert_eq!(
            changes(&r),
            sorted(vec![(Action::Replace, "src/link")]),
            "{what}"
        );
        fs::remove_file(src.join("link")).unwrap();
        std::os::unix::fs::symlink("a.txt", src.join("link")).unwrap();
    }
}
