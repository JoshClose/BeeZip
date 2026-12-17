//! Volume sets (docs/M3.md §3.1, §6): reading and seeking across parts, the writer, and sets of
//! every format end to end.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    fs,
    io::{Read, Seek, SeekFrom, Write},
    path::{Path, PathBuf},
};

use beezip_core::{
    CodecId, CreateOptions, EncodeOpts, ErrorKind, FormatId, FsOptions, OpenOptions,
    OverwritePolicy, Selection, SimpleCtx, WriteSpec, detect_path,
    format::{
        bhive::{
            BhiveWriteOptions, OPENS_WITH_RECOVER,
            crypt::{Labelled, Protection, Recipient, Strength},
        },
        zip::ZipWriteOptions,
    },
    open, ops,
    volume::{VolumeReader, VolumeWriter, find_set, part_path},
};
use proptest::prelude::*;

/// Splits `data` into files `<base>.001`… of the given sizes (the last takes the rest).
fn split(dir: &Path, base: &str, data: &[u8], sizes: &[usize]) -> Vec<PathBuf> {
    let mut parts = Vec::new();
    let mut at = 0;
    for (i, &s) in sizes.iter().enumerate() {
        let end = if i + 1 == sizes.len() {
            data.len()
        } else {
            (at + s).min(data.len())
        };
        let p = dir.join(format!("{base}.{:03}", i + 1));
        fs::write(&p, &data[at..end]).unwrap();
        parts.push(p);
        at = end;
    }
    parts
}

proptest! {
    #![proptest_config(ProptestConfig::with_cases(64))]

    #[test]
    fn reads_and_seeks_like_the_joined_buffer(
        data in proptest::collection::vec(any::<u8>(), 0..5000),
        sizes in proptest::collection::vec(0usize..1500, 1..8),
        ops in proptest::collection::vec((0u64..6000, 1usize..900), 1..20),
    ) {
        let dir = tempfile::tempdir().unwrap();
        let parts = split(dir.path(), "x", &data, &sizes);
        let mut r = VolumeReader::open(&parts).unwrap();
        prop_assert_eq!(r.len(), data.len() as u64);
        let mut all = Vec::new();
        r.read_to_end(&mut all).unwrap();
        prop_assert_eq!(&all, &data);
        for (pos, len) in ops {
            let at = r.seek(SeekFrom::Start(pos)).unwrap();
            prop_assert_eq!(at, pos);
            let mut buf = vec![0u8; len];
            let mut got = 0;
            loop {
                let n = r.read(&mut buf[got..]).unwrap();
                if n == 0 { break; }
                got += n;
                if got == len { break; }
            }
            let start = (pos as usize).min(data.len());
            let end = (start + len).min(data.len());
            prop_assert_eq!(&buf[..got], &data[start..end]);
        }
        let end = r.seek(SeekFrom::End(-1)).ok();
        prop_assert_eq!(end, data.len().checked_sub(1).map(|n| n as u64));
    }

    #[test]
    fn the_writer_splits_and_rewrites(
        data in proptest::collection::vec(any::<u8>(), 0..6000),
        size in 1024u64..2500,
        patches in proptest::collection::vec((0u64..6000, proptest::collection::vec(any::<u8>(), 1..700)), 0..6),
    ) {
        let dir = tempfile::tempdir().unwrap();
        let out = dir.path().join("a.bin");
        let mut expected = data.clone();
        let w = VolumeWriter::create(&out, size, false).unwrap();
        let mut h = w.clone();
        h.write_all(&data).unwrap();
        for (pos, bytes) in &patches {
            let pos = (*pos as usize).min(expected.len());
            h.seek(SeekFrom::Start(pos as u64)).unwrap();
            h.write_all(bytes).unwrap();
            let end = pos + bytes.len();
            if end > expected.len() { expected.resize(end, 0); }
            expected[pos..end].copy_from_slice(bytes);
        }
        drop(h);
        let parts = w.finish().unwrap();
        let want = (expected.len() as u64).div_ceil(size).max(1);
        prop_assert_eq!(parts.len() as u64, want);
        for (i, p) in parts.iter().enumerate() {
            let len = fs::metadata(p).unwrap().len();
            if i + 1 < parts.len() { prop_assert_eq!(len, size); }
        }
        let mut joined = Vec::new();
        VolumeReader::open(&parts).unwrap().read_to_end(&mut joined).unwrap();
        prop_assert_eq!(joined, expected);
        // Only the parts are left: no partial files.
        prop_assert_eq!(fs::read_dir(dir.path()).unwrap().count(), parts.len());
    }
}

#[test]
fn a_dropped_writer_leaves_nothing() {
    let dir = tempfile::tempdir().unwrap();
    let out = dir.path().join("a.bin");
    let w = VolumeWriter::create(&out, 1024, false).unwrap();
    w.clone().write_all(&[1u8; 5000]).unwrap();
    assert_eq!(fs::read_dir(dir.path()).unwrap().count(), 5);
    drop(w);
    assert_eq!(fs::read_dir(dir.path()).unwrap().count(), 0);
}

#[test]
fn overwrite_removes_stale_parts_and_conflicts_without_it() {
    let dir = tempfile::tempdir().unwrap();
    let out = dir.path().join("a.bin");
    for n in 1..=4 {
        fs::write(part_path(&out, n), b"old").unwrap();
    }
    let err = VolumeWriter::create(&out, 1024, false).err().unwrap();
    assert_eq!(err.kind, ErrorKind::Conflict);

    let w = VolumeWriter::create(&out, 1024, true).unwrap();
    w.clone().write_all(&[2u8; 1500]).unwrap();
    let parts = w.finish().unwrap();
    assert_eq!(parts.len(), 2);
    assert!(!part_path(&out, 3).exists() && !part_path(&out, 4).exists());
    assert_eq!(find_set(&parts[1]).unwrap().unwrap().parts, parts);

    // A later part in the way, without overwrite: Conflict at finish, and nothing is renamed.
    let other = dir.path().join("b.bin");
    fs::write(part_path(&other, 2), b"old").unwrap();
    let w = VolumeWriter::create(&other, 1024, false).unwrap();
    w.clone().write_all(&[3u8; 1500]).unwrap();
    assert_eq!(w.finish().unwrap_err().kind, ErrorKind::Conflict);
    assert!(!part_path(&other, 1).exists());
    assert!(
        VolumeWriter::create(&other, 1000, false).is_err(),
        "under 1 KiB"
    );
}

/// A small tree to archive.
fn tree(dir: &Path) -> PathBuf {
    let root = dir.join("tree");
    fs::create_dir_all(root.join("sub")).unwrap();
    let mut noise = vec![0u8; 40_000];
    let mut x = 0x2545_F491u32;
    for b in &mut noise {
        x ^= x << 13;
        x ^= x >> 17;
        x ^= x << 5;
        *b = x as u8;
    }
    fs::write(root.join("noise.bin"), &noise).unwrap();
    fs::write(root.join("sub/hello.txt"), b"hello volumes\n").unwrap();
    root
}

fn create(out: &Path, input: &Path, spec: &WriteSpec, volume: u64) -> Vec<PathBuf> {
    let opts = CreateOptions {
        volume_size: Some(volume),
        ..CreateOptions::default()
    };
    let report = ops::create(
        out,
        &[input.to_path_buf()],
        spec,
        &opts,
        &mut SimpleCtx::new(),
    )
    .unwrap();
    assert!(report.volumes.len() > 1, "{:?}", report.volumes);
    let total: u64 = report
        .volumes
        .iter()
        .map(|p| fs::metadata(p).unwrap().len())
        .sum();
    assert_eq!(report.bytes_out, total);
    report.volumes
}

fn extract_and_check(part: &Path, input: &Path) {
    let dest = tempfile::tempdir().unwrap();
    ops::extract(
        part,
        dest.path(),
        &Selection::all(),
        &OpenOptions::default(),
        FsOptions {
            overwrite: OverwritePolicy::Always,
            ..FsOptions::default()
        },
        &mut SimpleCtx::new(),
    )
    .unwrap();
    for f in ["noise.bin", "sub/hello.txt"] {
        assert_eq!(
            fs::read(dest.path().join("tree").join(f)).unwrap(),
            fs::read(input.join(f)).unwrap(),
            "{f} from {}",
            part.display()
        );
    }
}

#[test]
fn zip_and_tar_sets_read_from_any_part() {
    let dir = tempfile::tempdir().unwrap();
    let input = tree(dir.path());
    let cases = [
        (
            "a.zip",
            WriteSpec::Zip(ZipWriteOptions::default()),
            FormatId::Zip,
            vec![],
        ),
        (
            "b.tar",
            WriteSpec::Tar {
                codec: None,
                opts: EncodeOpts::default(),
            },
            FormatId::Tar,
            vec![],
        ),
        (
            "c.tar.zst",
            WriteSpec::Tar {
                codec: Some(CodecId::Zstd),
                opts: EncodeOpts::default(),
            },
            FormatId::Tar,
            vec![CodecId::Zstd],
        ),
    ];
    for (name, spec, format, codecs) in cases {
        let parts = create(&dir.path().join(name), &input, &spec, 4096);
        for part in [&parts[0], &parts[parts.len() / 2], parts.last().unwrap()] {
            let det = detect_path(part, &Default::default()).unwrap();
            assert_eq!(det.format(), Some(format), "{name}");
            assert_eq!(det.codecs(), codecs, "{name}");
            assert!(det.joined && det.extension_agrees, "{name}: {det:?}");
            assert_eq!(det.volumes, parts);
            extract_and_check(part, &input);
        }
        let mut cx = SimpleCtx::new();
        let mut opened = open(&parts[1], &OpenOptions::default(), &mut cx).unwrap();
        let total: u64 = parts.iter().map(|p| fs::metadata(p).unwrap().len()).sum();
        assert_eq!(opened.size, total);
        assert_eq!(opened.reader.entries(&mut cx).unwrap().len(), 4, "{name}");
    }
}

#[test]
fn missing_parts() {
    let dir = tempfile::tempdir().unwrap();
    let input = tree(dir.path());
    let parts = create(
        &dir.path().join("a.zip"),
        &input,
        &WriteSpec::Zip(ZipWriteOptions::default()),
        4096,
    );
    assert!(parts.len() >= 4);
    // A missing middle part is NotFound, naming it.
    let middle = parts[2].clone();
    let saved = fs::read(&middle).unwrap();
    fs::remove_file(&middle).unwrap();
    let err = open(&parts[0], &OpenOptions::default(), &mut SimpleCtx::new())
        .err()
        .unwrap();
    assert_eq!(err.kind, ErrorKind::NotFound);
    assert!(
        err.message.contains("volume 3 of a.zip is missing"),
        "{}",
        err.message
    );
    fs::write(&middle, saved).unwrap();
    // A missing last part reads as truncated, and says how many were found.
    fs::remove_file(parts.last().unwrap()).unwrap();
    let err = open(&parts[0], &OpenOptions::default(), &mut SimpleCtx::new())
        .err()
        .unwrap();
    assert_eq!(err.kind, ErrorKind::Corrupt, "{err}");
    assert!(
        err.message
            .contains(&format!("{} volumes found", parts.len() - 1)),
        "{err}"
    );
}

/// Files of noise, `n` of them, `size` bytes each, so every cell is full and none compresses.
fn noise_files(dir: &Path, n: usize, size: usize) -> PathBuf {
    let root = dir.join("many");
    fs::create_dir_all(&root).unwrap();
    let mut x = 0x9E37_79B9u32;
    for i in 0..n {
        let data: Vec<u8> = (0..size)
            .map(|_| {
                x ^= x << 13;
                x ^= x >> 17;
                x ^= x << 5;
                x as u8
            })
            .collect();
        fs::write(root.join(format!("f{i:02}.bin")), data).unwrap();
    }
    root
}

#[test]
fn a_bhive_reads_through_a_missing_part() {
    let dir = tempfile::tempdir().unwrap();
    let input = noise_files(dir.path(), 12, 6000);
    let spec = WriteSpec::Bhive(BhiveWriteOptions {
        cell_size: Some(4096),
        threads: 1,
        ..BhiveWriteOptions::default()
    });
    let parts = create(&dir.path().join("h.bhive"), &input, &spec, 8192);
    assert!(parts.len() >= 6, "{} parts", parts.len());
    let gone = parts[parts.len() / 2].clone();
    fs::remove_file(&gone).unwrap();
    let present: Vec<PathBuf> = parts.iter().filter(|p| **p != gone).cloned().collect();
    let gone_name = gone.file_name().unwrap().to_string_lossy().into_owned();
    let number = parts.len() / 2 + 1;

    // Any part there is opens the set, the missing one named.
    for part in [&present[0], present.last().unwrap()] {
        let det = detect_path(part, &Default::default()).unwrap();
        assert_eq!(det.format(), Some(FormatId::Bhive));
        assert_eq!(det.volumes, present);
        assert_eq!(det.gaps.missing, vec![gone.clone()]);
        assert!(det.gaps.short.is_empty() && det.gaps.head.is_empty());
    }
    assert_eq!(
        find_set(&present[0]).unwrap_err().kind,
        ErrorKind::NotFound,
        "find_set itself still refuses a gap"
    );

    // Every entry lists, with a warning.
    let mut cx = SimpleCtx::new();
    let mut opened = open(&present[0], &OpenOptions::default(), &mut cx).unwrap();
    assert_eq!(opened.reader.entries(&mut cx).unwrap().len(), 13);
    assert!(
        cx.warnings
            .iter()
            .any(|w| w.contains(&format!("{gone_name} is missing"))),
        "{:?}",
        cx.warnings
    );

    // Extracting writes every file outside the gap, then fails as damage, naming the part.
    let dest = tempfile::tempdir().unwrap();
    let err = ops::extract(
        &present[0],
        dest.path(),
        &Selection::all(),
        &OpenOptions::default(),
        FsOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap_err();
    assert_eq!(err.kind, ErrorKind::Corrupt, "{err}");
    assert!(
        err.message
            .contains(&format!("volume {number} of h.bhive is missing")),
        "{err}"
    );
    let mut written = 0;
    for i in 0..12 {
        let name = format!("f{i:02}.bin");
        if let Ok(got) = fs::read(dest.path().join("many").join(&name)) {
            assert_eq!(got, fs::read(input.join(&name)).unwrap(), "{name}");
            written += 1;
        }
    }
    assert!(written > 0 && written < 12, "{written} of 12 written");

    // Testing finds the same files damaged, and nothing else.
    let report = ops::test(
        &present[0],
        &Selection::all(),
        &OpenOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
    assert_eq!(report.errors_total, 12 - written, "{:?}", report.errors);
    assert!(
        report
            .errors
            .iter()
            .all(|e| e.kind == ErrorKind::Corrupt && e.message.contains("is missing")),
        "{:?}",
        report.errors
    );
}

/// A `.bhive` of [`noise_files`] in parts of 8 KiB, cells of 4 KiB: a part holds about two.
fn small_cells(dir: &Path, spec: Option<BhiveWriteOptions>) -> (PathBuf, Vec<PathBuf>) {
    let input = noise_files(dir, 12, 6000);
    let spec = WriteSpec::Bhive(BhiveWriteOptions {
        cell_size: Some(4096),
        threads: 1,
        ..spec.unwrap_or_default()
    });
    let parts = create(&dir.join("h.bhive"), &input, &spec, 8192);
    assert!(parts.len() >= 6, "{} parts", parts.len());
    (input, parts)
}

/// Extracts the archive `part` opens with `opts`: its result, and the numbers of the files of
/// [`noise_files`] written, each checked byte for byte.
fn extract_some(
    part: &Path,
    opts: &OpenOptions,
    input: &Path,
) -> (beezip_core::Result<()>, Vec<usize>) {
    let dest = tempfile::tempdir().unwrap();
    let result = ops::extract(
        part,
        dest.path(),
        &Selection::all(),
        opts,
        FsOptions::default(),
        &mut SimpleCtx::new(),
    )
    .map(|_| ());
    let mut written = Vec::new();
    for i in 0..12 {
        let name = format!("f{i:02}.bin");
        if let Ok(got) = fs::read(dest.path().join("many").join(&name)) {
            assert_eq!(got, fs::read(input.join(&name)).unwrap(), "{name}");
            written.push(i);
        }
    }
    (result, written)
}

#[test]
fn a_bhive_reads_past_a_part_cut_short() {
    let dir = tempfile::tempdir().unwrap();
    let (input, parts) = small_cells(dir.path(), None);
    let n = parts.len() / 2;
    let cut = parts[n].clone();
    fs::OpenOptions::new()
        .write(true)
        .open(&cut)
        .unwrap()
        .set_len(3000)
        .unwrap();
    let det = detect_path(&parts[0], &Default::default()).unwrap();
    assert_eq!(det.format(), Some(FormatId::Bhive));
    assert_eq!(det.volumes, parts);
    assert_eq!(det.gaps.short, vec![cut.clone()]);
    assert!(det.gaps.missing.is_empty());

    let mut cx = SimpleCtx::new();
    let mut opened = open(&parts[0], &OpenOptions::default(), &mut cx).unwrap();
    assert_eq!(opened.reader.entries(&mut cx).unwrap().len(), 13);
    let name = cut.file_name().unwrap().to_string_lossy().into_owned();
    assert!(
        cx.warnings
            .iter()
            .any(|w| w.contains(&format!("{name} is cut short"))),
        "{:?}",
        cx.warnings
    );
    let (result, written) = extract_some(&parts[0], &OpenOptions::default(), &input);
    let err = result.unwrap_err();
    assert_eq!(err.kind, ErrorKind::Corrupt, "{err}");
    assert!(
        err.message
            .contains(&format!("volume {} of h.bhive is cut short", n + 1)),
        "{err}"
    );
    assert!(!written.is_empty() && written.len() < 12, "{written:?}");
}

#[test]
fn a_bhive_reads_without_its_first_part_unless_encrypted() {
    let dir = tempfile::tempdir().unwrap();
    let (input, parts) = small_cells(dir.path(), None);
    fs::remove_file(&parts[0]).unwrap();
    let det = detect_path(&parts[2], &Default::default()).unwrap();
    assert_eq!(det.format(), Some(FormatId::Bhive));
    assert_eq!(det.gaps.missing, vec![parts[0].clone()]);
    // The header, which is the same for every plain .bhive (docs/bhive.md §3.1).
    assert_eq!(det.gaps.head.len(), 16);

    let mut cx = SimpleCtx::new();
    let mut opened = open(&parts[1], &OpenOptions::default(), &mut cx).unwrap();
    assert_eq!(opened.reader.entries(&mut cx).unwrap().len(), 13);
    let (result, written) = extract_some(&parts[1], &OpenOptions::default(), &input);
    let err = result.unwrap_err();
    assert!(
        err.message.contains("volume 1 of h.bhive is missing"),
        "{err}"
    );
    assert!(!written.is_empty() && written.len() < 12, "{written:?}");
    assert!(!written.contains(&0), "{written:?}");

    // An encrypted one's key block is in part 1.
    let sealed = tempfile::tempdir().unwrap();
    let (_, parts) = small_cells(
        sealed.path(),
        Some(BhiveWriteOptions {
            protection: Some(Protection::New(vec![Labelled {
                recipient: Recipient::password(
                    "honey",
                    Strength::Cost {
                        memory_kib: 64,
                        passes: 1,
                        lanes: 1,
                    },
                ),
                label: None,
            }])),
            ..BhiveWriteOptions::default()
        }),
    );
    fs::remove_file(&parts[0]).unwrap();
    let err = detect_path(&parts[1], &Default::default()).unwrap_err();
    assert_eq!(err.kind, ErrorKind::NotFound);
    assert!(
        err.message.contains("volume 1 of h.bhive is missing") && err.message.contains("key block"),
        "{err}"
    );
}

#[test]
fn recovering_a_bhive_without_its_last_part_goes_on_past_a_gap() {
    let dir = tempfile::tempdir().unwrap();
    let (input, parts) = small_cells(dir.path(), None);
    let gone = parts[parts.len() / 2].clone();
    fs::remove_file(&gone).unwrap();
    fs::remove_file(parts.last().unwrap()).unwrap();

    // Without the index it doesn't open, and says what does.
    let err = open(&parts[0], &OpenOptions::default(), &mut SimpleCtx::new())
        .err()
        .unwrap();
    assert_eq!(err.kind, ErrorKind::Corrupt);
    assert!(err.message.contains(OPENS_WITH_RECOVER), "{err}");

    // Recovering, the records after the gap list what they hold too.
    let recover = OpenOptions {
        recover: true,
        ..OpenOptions::default()
    };
    let mut cx = SimpleCtx::new();
    let mut opened = open(&parts[0], &recover, &mut cx).unwrap();
    assert!(opened.reader.entries(&mut cx).unwrap().len() > 1);
    assert!(
        cx.warnings
            .iter()
            .any(|w| w.contains("where bytes are missing")),
        "{:?}",
        cx.warnings
    );
    let (result, written) = extract_some(&parts[0], &recover, &input);
    let err = result.unwrap_err();
    assert_eq!(err.kind, ErrorKind::Corrupt, "{err}");
    // A file was lost in the gap, and one after it written.
    let lost = (0..12).find(|i| !written.contains(i)).unwrap();
    assert!(written.iter().any(|&w| w > lost), "{written:?}");
}

#[test]
fn sets_of_parts_of_several_sizes_read_as_they_are() {
    let dir = tempfile::tempdir().unwrap();
    let input = noise_files(dir.path(), 6, 6000);
    for (name, spec) in [
        ("w.zip", WriteSpec::Zip(ZipWriteOptions::default())),
        (
            "w.bhive",
            WriteSpec::Bhive(BhiveWriteOptions {
                cell_size: Some(4096),
                threads: 1,
                ..BhiveWriteOptions::default()
            }),
        ),
    ] {
        let whole = dir.path().join(name);
        ops::create(
            &whole,
            std::slice::from_ref(&input),
            &spec,
            &CreateOptions::default(),
            &mut SimpleCtx::new(),
        )
        .unwrap();
        // As 7-Zip writes them with `-v3000b -v30000b`, and the other way round: a part before
        // the last shorter than another, and the last shorter still, as if cut short.
        let len = fs::metadata(&whole).unwrap().len() as usize;
        assert!(len > 36_000, "{len}");
        for (set, sizes) in [("a", [3000, 30_000, 0]), ("b", [30_000, 3000, 0])] {
            let parts = split(
                dir.path(),
                &format!("{set}.{name}"),
                &fs::read(&whole).unwrap(),
                &sizes,
            );
            let det = detect_path(&parts[1], &Default::default()).unwrap();
            assert!(det.gaps.is_empty(), "{name} {set}");
            let (result, written) = extract_some(&parts[0], &OpenOptions::default(), &input);
            result.unwrap();
            assert_eq!(written, [0, 1, 2, 3, 4, 5], "{name} {set}");
        }
    }
}

#[test]
fn a_zip_with_a_part_cut_short_names_it() {
    let dir = tempfile::tempdir().unwrap();
    let input = noise_files(dir.path(), 6, 6000);
    let parts = create(
        &dir.path().join("z.zip"),
        &input,
        &WriteSpec::Zip(ZipWriteOptions::default()),
        8192,
    );
    assert!(parts.len() >= 3);
    fs::OpenOptions::new()
        .write(true)
        .open(&parts[1])
        .unwrap()
        .set_len(100)
        .unwrap();
    let err = open(&parts[0], &OpenOptions::default(), &mut SimpleCtx::new())
        .err()
        .unwrap();
    assert_eq!(err.kind, ErrorKind::Corrupt, "{err}");
    assert!(
        err.message
            .contains("z.zip.002 is shorter than the volumes before the last: was it cut short?"),
        "{err}"
    );
}

#[test]
fn only_a_bhive_reads_through_a_gap() {
    let dir = tempfile::tempdir().unwrap();
    let input = noise_files(dir.path(), 6, 6000);
    let parts = create(
        &dir.path().join("z.zip"),
        &input,
        &WriteSpec::Zip(ZipWriteOptions::default()),
        8192,
    );
    assert!(parts.len() >= 3);
    fs::remove_file(&parts[1]).unwrap();
    for part in [&parts[0], parts.last().unwrap()] {
        let err = detect_path(part, &Default::default()).unwrap_err();
        assert_eq!(err.kind, ErrorKind::NotFound);
        assert!(
            err.message.contains("volume 2 of z.zip is missing"),
            "{err}"
        );
    }
}

#[test]
fn a_split_file_of_anything_else_extracts_joined() {
    let dir = tempfile::tempdir().unwrap();
    let mut data = vec![0u8; 10_000];
    for (i, b) in data.iter_mut().enumerate() {
        *b = (i * 7 % 251) as u8;
    }
    let parts = split(dir.path(), "big.img", &data, &[4000, 4000, 2000]);
    let det = detect_path(&parts[1], &Default::default()).unwrap();
    assert_eq!(det.format(), Some(FormatId::Stream));
    assert!(det.joined);
    let mut cx = SimpleCtx::new();
    let mut opened = open(&parts[2], &OpenOptions::default(), &mut cx).unwrap();
    let entries = opened.reader.entries(&mut cx).unwrap().to_vec();
    assert_eq!(entries.len(), 1);
    assert_eq!(entries[0].path, "big.img");
    assert_eq!(entries[0].size, Some(10_000));
    let dest = tempfile::tempdir().unwrap();
    ops::extract(
        &parts[0],
        dest.path(),
        &Selection::all(),
        &OpenOptions::default(),
        FsOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
    assert_eq!(fs::read(dest.path().join("big.img")).unwrap(), data);
}

#[test]
fn spanned_zips_are_refused() {
    let dir = tempfile::tempdir().unwrap();
    let input = tree(dir.path());
    let zip = dir.path().join("s.zip");
    ops::create(
        &zip,
        &[input],
        &WriteSpec::Zip(ZipWriteOptions::default()),
        &CreateOptions::default(),
        &mut SimpleCtx::new(),
    )
    .unwrap();
    fs::write(dir.path().join("s.z01"), b"part").unwrap();
    let err = open(&zip, &OpenOptions::default(), &mut SimpleCtx::new())
        .err()
        .unwrap();
    assert_eq!(err.kind, ErrorKind::UnsupportedFormat);
    assert!(err.message.contains("spanned"), "{err}");
}
