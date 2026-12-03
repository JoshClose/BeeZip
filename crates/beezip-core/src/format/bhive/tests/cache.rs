//! The cache in a whole-archive job (`read.rs`): the job says how many times it comes to each
//! cell, and a cell goes after its last visit, so the cache holds the cells being read and the
//! ones asked for ahead, not every cell read so far. Each cell is still decoded once.

use std::{
    collections::{BTreeMap, BTreeSet},
    path::{Path, PathBuf},
};

use super::super::{
    BhiveReader, BhiveWriteOptions, Level,
    build::{Build, extent, resectioned},
    hashes::{FileHashes, SECTION_FILE_HASHES, sha256},
};
use crate::{
    ArchiveReader, CreateOptions, ErrorKind, FsOptions, FsSink, OpenOptions, Selection, SimpleCtx,
    TestSink, WriteSpec, source::Source,
};

/// The cell size of the archives here: small, so a few MiB of files make hundreds of cells.
const CELL: u32 = 4096;
const THREADS: u32 = 4;
/// The most cells a job on `THREADS` threads may hold at once: each thread's own, and as many
/// again for each asked for ahead. Twice that, for what is in flight as the cells change.
const MOST: u64 = 2 * (THREADS as u64 + THREADS as u64 * THREADS as u64);

/// An archive written with cells of [`CELL`], and its files' names and bytes.
struct Many {
    _dir: tempfile::TempDir,
    path: PathBuf,
    files: Vec<(String, Vec<u8>)>,
}

/// Bytes that don't compress or repeat.
fn noise(seed: u64, len: usize) -> Vec<u8> {
    let mut x = seed.wrapping_mul(0x9E37_79B9_7F4A_7C15) | 1;
    (0..len)
        .map(|_| {
            x ^= x << 13;
            x ^= x >> 7;
            x ^= x << 17;
            (x >> 24) as u8
        })
        .collect()
}

/// 121 files of 1.3 MB, so about 330 cells: most files within one cell, some across two or
/// three, some across ten, and one across fifty.
fn many() -> Many {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    std::fs::create_dir(&src).unwrap();
    let mut files = Vec::new();
    let mut add = |name: String, data: Vec<u8>| {
        std::fs::write(src.join(&name), &data).unwrap();
        files.push((format!("src/{name}"), data));
    };
    for i in 0..120u64 {
        let len = match i % 6 {
            0 => 40_000,
            4 => 5_000,
            5 => 9_000,
            _ => 100 + i as usize * 13,
        };
        add(format!("f{i:03}.bin"), noise(i + 1, len));
    }
    add("big.bin".to_owned(), noise(999, 200_000));
    let path = dir.path().join("many.bhive");
    let spec = WriteSpec::Bhive(BhiveWriteOptions {
        level: Level::None,
        cell_size: Some(CELL),
        threads: 1,
        ..BhiveWriteOptions::default()
    });
    crate::ops::create(
        &path,
        &[src],
        &spec,
        &CreateOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
    Many {
        _dir: dir,
        path,
        files,
    }
}

/// `path` opened to read on `threads` threads.
fn open(path: &Path, threads: u32) -> BhiveReader {
    let opts = OpenOptions {
        threads,
        min_parallel_files: 1,
        ..OpenOptions::default()
    };
    let source = Source::new(path, Vec::new(), &opts).unwrap();
    BhiveReader::open(source, &mut SimpleCtx::new()).unwrap()
}

/// The cells each file has bytes in, by name.
fn cells_of(r: &BhiveReader) -> BTreeMap<String, BTreeSet<u32>> {
    (0..r.entries.len())
        .map(|id| {
            let cells = r.extents_of(id).iter().map(|x| x.cell).collect();
            (r.entries[id].path.clone(), cells)
        })
        .collect()
}

/// `r` extracted into a new folder on its threads, and the job's result.
fn extract_to_disk(r: &mut BhiveReader) -> (tempfile::TempDir, crate::Result<()>) {
    let dest = tempfile::tempdir().unwrap();
    let mut cx = SimpleCtx::new();
    let mut sink = FsSink::new(dest.path(), FsOptions::default()).unwrap();
    let done = r.extract(&Selection::all(), &mut sink, &mut cx);
    sink.finish(&mut cx).unwrap();
    (dest, done)
}

/// A whole-archive test and extraction, on every thread or on the job's: the cache holds a few
/// cells at a time, never the archive, decodes each cell once, and is empty after.
#[test]
fn a_whole_archive_job_holds_only_the_cells_it_is_reading() {
    let a = many();
    let mut r = open(&a.path, THREADS);
    let cells = r.cells.len() as u64;
    assert!(cells >= 4 * MOST, "{cells} cells");
    let used: BTreeSet<u32> = r.extents.iter().map(|x| x.cell).collect();
    // Testing reads the files across cells through the cache; the rest as their cells decode.
    let spread: BTreeSet<u32> = cells_of(&r)
        .into_values()
        .filter(|c| c.len() > 1)
        .flatten()
        .collect();
    assert!(spread.len() > 100, "{} cells", spread.len());

    let report = r.test(&mut SimpleCtx::new()).unwrap().unwrap();
    assert!(report.ok(), "{:?}", report.errors);
    assert_eq!(report.entries as usize, r.entries.len());
    let m = r.cache.measure();
    assert_eq!(m.decodes, spread.len() as u64, "{m:?}");
    assert_eq!(m.held, 0, "{m:?}");
    assert!(m.peak <= MOST * u64::from(CELL), "{m:?}");

    let (dest, done) = extract_to_disk(&mut r);
    done.unwrap();
    let m = r.cache.measure();
    assert_eq!(m.decodes, used.len() as u64, "{m:?}");
    assert_eq!(m.held, 0, "{m:?}");
    assert!(m.peak <= MOST * u64::from(CELL), "{m:?}");
    for (name, data) in &a.files {
        assert_eq!(
            &std::fs::read(dest.path().join(name)).unwrap(),
            data,
            "{name}"
        );
    }

    // On the job's thread, in archive order: a cell or two at a time.
    let mut sink = TestSink::default();
    r.extract(&Selection::all(), &mut sink, &mut SimpleCtx::new())
        .unwrap();
    assert!(sink.report.ok(), "{:?}", sink.report.errors);
    let bytes: u64 = a.files.iter().map(|f| f.1.len() as u64).sum();
    assert_eq!(sink.report.bytes, bytes);
    let m = r.cache.measure();
    assert_eq!(m.decodes, used.len() as u64, "{m:?}");
    assert_eq!(m.held, 0, "{m:?}");
    assert!(m.peak <= 2 * u64::from(CELL), "{m:?}");
}

/// A cell that fails its checksum fails the files with bytes in it, the files across it too,
/// and the rest read as before.
#[test]
fn a_damaged_cell_still_fails_only_its_files() {
    let a = many();
    let r = open(&a.path, 1);
    let of = cells_of(&r);
    // A cell of a file across cells, which other files have bytes in too.
    let bad = (0..r.cells.len() as u32)
        .find(|n| {
            let users: Vec<&BTreeSet<u32>> = of.values().filter(|c| c.contains(n)).collect();
            users.len() > 1 && users.iter().any(|c| c.len() > 1)
        })
        .unwrap();
    let failing: BTreeSet<&str> = of
        .iter()
        .filter(|(_, c)| c.contains(&bad))
        .map(|(name, _)| name.as_str())
        .collect();
    let at = r.cells[bad as usize].offset as usize + 100;
    drop(r);
    let mut bytes = std::fs::read(&a.path).unwrap();
    bytes[at] ^= 0x20;
    std::fs::write(&a.path, bytes).unwrap();

    let mut r = open(&a.path, THREADS);
    let report = r.test(&mut SimpleCtx::new()).unwrap().unwrap();
    let failed: BTreeSet<&str> = report.errors.iter().map(|e| e.path.as_str()).collect();
    assert_eq!(failed, failing);
    assert!(
        report
            .errors
            .iter()
            .all(|e| e.message.contains("fails its checksum")),
        "{:?}",
        report.errors
    );

    let (dest, done) = extract_to_disk(&mut r);
    let e = done.unwrap_err();
    assert_eq!(e.kind, ErrorKind::Corrupt);
    assert!(
        e.message
            .starts_with(&format!("{} files couldn't be read", failing.len())),
        "{e}"
    );
    for (name, data) in a.files.iter().filter(|f| !failing.contains(f.0.as_str())) {
        assert_eq!(
            &std::fs::read(dest.path().join(name)).unwrap(),
            data,
            "{name}"
        );
    }

    let mut sink = TestSink::default();
    r.extract(&Selection::all(), &mut sink, &mut SimpleCtx::new())
        .unwrap();
    let failed: BTreeSet<&str> = sink.report.errors.iter().map(|e| e.path.as_str()).collect();
    assert_eq!(failed, failing);
}

/// Files that come back to a cell after another one, as shared bytes make them: the cell is
/// kept for the next visit, not decoded again, and goes after the last.
#[test]
fn a_file_that_comes_back_to_a_cell_reads_it_once() {
    let mut b = Build::new();
    b.file("a.txt", &[extent(0, 0, 5)])
        .file("b.txt", &[extent(0, 5, 6)]);
    b.stored(b"hello world");
    b.file(
        "both.txt",
        &[extent(0, 0, 5), extent(1, 0, 4), extent(0, 5, 6)],
    )
    .file(
        "back.txt",
        &[
            extent(1, 1, 3),
            extent(0, 6, 5),
            extent(1, 0, 1),
            extent(0, 0, 1),
        ],
    );
    b.stored(b" bee");
    let want: [(&str, &[u8]); 4] = [
        ("a.txt", b"hello"),
        ("b.txt", b" world"),
        ("both.txt", b"hello bee world"),
        ("back.txt", b"beeworld h"),
    ];
    // With each file's SHA-256, so a test reads the files across cells through the cache.
    let mut hashes = FileHashes::default();
    for (_, data) in want {
        hashes.push(Some(&sha256(data)));
    }
    let bytes = resectioned(&b.finish(), |s| {
        s.push((SECTION_FILE_HASHES, hashes.into_section().unwrap()));
    })
    .unwrap();
    let dir = tempfile::tempdir().unwrap();
    let path = dir.path().join("t.bhive");
    std::fs::write(&path, bytes).unwrap();

    let mut r = open(&path, THREADS);
    assert_eq!(r.visits(0..4), [6, 3]);
    let report = r.test(&mut SimpleCtx::new()).unwrap().unwrap();
    assert!(report.ok(), "{:?}", report.errors);
    assert_eq!(report.entries, 4);
    let m = r.cache.measure();
    assert_eq!((m.decodes, m.held), (2, 0), "{m:?}");

    let (dest, done) = extract_to_disk(&mut r);
    done.unwrap();
    for (name, data) in want {
        assert_eq!(
            std::fs::read(dest.path().join(name)).unwrap(),
            data,
            "{name}"
        );
    }
    let m = r.cache.measure();
    assert_eq!((m.decodes, m.held), (2, 0), "{m:?}");

    let mut sink = TestSink::default();
    r.extract(&Selection::all(), &mut sink, &mut SimpleCtx::new())
        .unwrap();
    assert!(sink.report.ok(), "{:?}", sink.report.errors);
    let m = r.cache.measure();
    assert_eq!((m.decodes, m.held), (2, 0), "{m:?}");

    // One at a time, as a preview reads them: no plan, and the cache keeps what it has.
    for (id, (_, data)) in want.into_iter().enumerate() {
        assert_eq!(super::read(&mut r, id).unwrap(), data);
    }
    assert_eq!(r.cache.measure().held, 15);
}
