//! Damage, found and mended (docs/M17.md S4): an archive with recovery data, damaged every way
//! the prototype was, mended byte for byte and read again; and what can't be mended, refused
//! without a byte written.

use std::{fs::OpenOptions, ops::Range};

use super::{
    media::Faulty,
    scan,
    work::{self, Covered},
    *,
};
use crate::{
    ArchiveReader, NewEntry, NewKind, SimpleCtx,
    format::{
        ArchiveWriter,
        bhive::{
            BhiveReader, BhiveWriteOptions, BhiveWriter, Level,
            crypt::{Labelled, Protection, Recipient, Strength},
        },
    },
    source::Source,
};

pub(super) fn noise(len: usize, seed: u64) -> Vec<u8> {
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

/// `files` written with `opts` through a file, which the writer reads back.
pub(super) fn written(opts: &BhiveWriteOptions, files: &[(&str, Vec<u8>)]) -> Vec<u8> {
    let dir = tempfile::tempdir().unwrap();
    let path = dir.path().join("a.bhive");
    let file = OpenOptions::new()
        .read(true)
        .write(true)
        .create_new(true)
        .open(&path)
        .unwrap();
    let mut w = BhiveWriter::to_file(file, opts).unwrap();
    let mut cx = SimpleCtx::new();
    for (name, data) in files {
        let entry = NewEntry {
            path: (*name).to_owned(),
            kind: NewKind::File,
            size: data.len() as u64,
            modified: None,
            created: None,
            unix_mode: None,
            dos_attrs: None,
            source: None,
        };
        w.add(&entry, &mut &data[..], &mut cx).unwrap();
    }
    Box::new(w).finish(&mut cx).unwrap();
    std::fs::read(&path).unwrap()
}

fn options(level: Level, amount: Amount) -> BhiveWriteOptions {
    BhiveWriteOptions {
        level,
        threads: 2,
        cell_size: Some(64 << 10),
        recovery_data: Some(amount),
        ..BhiveWriteOptions::default()
    }
}

/// A tree of noise at None, about 600 KB: 3 % of it is past the 64 KiB floor.
fn tree() -> Vec<(&'static str, Vec<u8>)> {
    vec![
        ("a.bin", noise(300_000, 1)),
        ("b.txt", b"a small file\n".repeat(400)),
        ("c.bin", noise(250_000, 2)),
        ("d.bin", noise(70_000, 3)),
    ]
}

/// Opens `bytes` as a `.bhive` and tests every file in it.
fn tests_whole(bytes: &[u8], password: Option<&str>) {
    let dir = tempfile::tempdir().unwrap();
    let path = dir.path().join("t.bhive");
    std::fs::write(&path, bytes).unwrap();
    let mut cx = match password {
        Some(p) => SimpleCtx::new().with_password(p),
        None => SimpleCtx::new(),
    };
    let source = Source::new(&path, Vec::new(), &crate::OpenOptions::default()).unwrap();
    let mut r = BhiveReader::open(source, &mut cx).unwrap();
    let report = r.test(&mut cx).unwrap().unwrap();
    assert_eq!(report.errors_total, 0, "{report:?}");
}

fn hit(b: &mut [u8], at: u64, n: u64) {
    let end = (at + n).min(b.len() as u64) as usize;
    for x in &mut b[at as usize..end] {
        *x ^= 0xA5;
    }
}

fn found(bytes: &[u8]) -> scan::Found {
    scan::find(&bytes, bytes.len() as u64, &mut SimpleCtx::new())
        .unwrap()
        .unwrap()
}

/// Mends `bad` and checks that it comes back as `good`, and reads.
fn mends(good: &[u8], bad: &[u8], what: &str) {
    let (out, report) = mend_bytes(bad, &mut SimpleCtx::new())
        .unwrap()
        .unwrap_or_else(|| panic!("{what}: nothing mended"));
    assert!(report.unmendable.is_empty(), "{what}: {report:?}");
    assert!(out == good, "{what}: not the bytes written");
    let again = check_in(&out, out.len() as u64, &mut SimpleCtx::new())
        .unwrap()
        .unwrap();
    assert!(!again.damaged(), "{what}");
}

#[test]
fn a_new_archive_has_one_part_that_checks() {
    let good = written(&options(Level::None, Amount::Percent(300)), &tree());
    let f = found(&good);
    assert_eq!(f.heads.len(), 1);
    let h = f.heads[0];
    assert_eq!((h.start, h.end), (0, good.len() as u64));
    assert!(f.uncovered.is_empty());
    assert_eq!(h.shape.recovery_blocks, MAX_RECOVERY_BLOCKS);
    assert!(h.shape.recovery_bytes() >= h.covered() * 3 / 100);
    assert_eq!(h.amount, 300);
    let report = check_in(&good, good.len() as u64, &mut SimpleCtx::new())
        .unwrap()
        .unwrap();
    assert!(!report.damaged());
    assert_eq!(report.info.parts[0].amount, Some(Amount::Percent(300)));
    tests_whole(&good, None);
    // Nothing to mend.
    assert!(mend_bytes(&good, &mut SimpleCtx::new()).unwrap().is_none());
}

#[test]
fn the_same_input_gives_the_same_block() {
    let a = written(&options(Level::Balanced, Amount::Percent(500)), &tree());
    let b = written(
        &BhiveWriteOptions {
            threads: 1,
            ..options(Level::Balanced, Amount::Percent(500))
        },
        &tree(),
    );
    assert!(a == b);
}

#[test]
fn damage_within_the_limit_is_mended_byte_for_byte() {
    let good = written(&options(Level::None, Amount::Percent(300)), &tree());
    let h = found(&good).heads[0];
    let len = good.len() as u64;
    let rec = h.shape.recovery_bytes();
    let mut rnd = noise(4096, 99).into_iter().map(u64::from);
    let mut at = |n: u64| (rnd.next().unwrap() << 8 | rnd.next().unwrap()) * 7919 % n;

    let mut b = good.clone();
    for _ in 0..20 {
        let p = at(len - 32);
        hit(&mut b, p, 32);
    }
    mends(&good, &b, "20 scattered spots");

    let mut b = good.clone();
    let run = rec * 8 / 10;
    hit(&mut b, 16 + at(h.offset - run - 16), run);
    mends(&good, &b, "a run of 80 % of the recovery data");

    mends(
        &good,
        &good[..good.len() - 300],
        "the last 300 bytes cut off",
    );
    let cut = h.block_end() - h.table_len() - 64 - rec / 2;
    mends(
        &good,
        &good[..cut as usize],
        "a cut through the index and half the recovery data",
    );

    let mut b = good.clone();
    hit(&mut b, h.offset, 64);
    for _ in 0..5 {
        let p = at(h.offset);
        hit(&mut b, p, 16);
    }
    mends(&good, &b, "the first head and 5 spots");

    let mut b = good.clone();
    hit(&mut b, h.tail(), 64);
    hit(&mut b, h.table1(), h.table_len());
    mends(
        &good,
        &b,
        "the second head and the first copy of the checksums",
    );

    // Damage to one copy of the checksums costs at most the blocks it describes.
    let mut b = good.clone();
    for i in 0..10 {
        hit(&mut b, h.table1() + 8 * 7 * i, 8);
    }
    hit(&mut b, h.table2() + 8 * 3, 8);
    let report = check_in(&b, len, &mut SimpleCtx::new()).unwrap().unwrap();
    assert_eq!(report.damage.len(), 1);
    assert_eq!(report.damage[0].data_blocks, 0);
    assert_eq!(report.damage[0].copies, 2);
    mends(&good, &b, "entries in both copies of the checksums");
}

#[test]
fn damage_past_the_limit_is_left_as_it_is() {
    let good = written(&options(Level::None, Amount::Percent(300)), &tree());
    let h = found(&good).heads[0];
    let mut b = good.clone();
    hit(&mut b, 16, h.shape.recovery_bytes() + 4 * h.block_size());
    let report = check_in(&b, b.len() as u64, &mut SimpleCtx::new())
        .unwrap()
        .unwrap();
    assert!(report.damaged() && !report.mendable());
    let d = &report.damage[0];
    assert!(d.data_blocks > h.shape.recovery_blocks);
    assert_eq!(d.bytes, u64::from(d.data_blocks) * h.block_size());
    assert!(mend_bytes(&b, &mut SimpleCtx::new()).unwrap().is_none());

    // Both heads gone: nothing finds the block.
    let mut b = good.clone();
    hit(&mut b, h.offset, 64);
    hit(&mut b, h.tail(), 64);
    assert!(
        scan::find(&b, b.len() as u64, &mut SimpleCtx::new())
            .unwrap()
            .is_none()
    );
}

/// Mends `bytes` read through a reader whose `bad` ranges fail.
fn mended_through(bytes: &[u8], bad: Vec<Range<u64>>) -> Vec<u8> {
    let len = bytes.len() as u64;
    let src = Faulty { inner: bytes, bad };
    let mut cx = SimpleCtx::new();
    let found = scan::find(&src, len, &mut cx).unwrap().unwrap();
    let assessed = assess_all(&found, &src, 3, &mut cx).unwrap();
    let mut out = Cursor::new(vec![0u8; bytes.len()]);
    let done = Counter::new();
    work::copy(&src, len, &mut out, &done, &Meter::default(), &mut cx).unwrap();
    for a in assessed.iter().filter(|a| a.damaged()) {
        let covered = Covered {
            head: &a.head,
            src: &src,
            len,
            after: None,
        };
        let engine = code::Engine::new(3);
        assert!(work::mend_part(a, &covered, &mut out, &engine, &done, &mut cx).unwrap());
    }
    out.into_inner()
}

#[test]
fn sectors_that_dont_read_are_damage() {
    let good = written(&options(Level::None, Amount::Percent(300)), &tree());
    let h = found(&good).heads[0];
    // Sectors of 512 bytes, as a disk's are.
    let sector = |at: u64, n: u64| at / 512 * 512..(at + n).div_ceil(512) * 512;
    let bad = vec![
        sector(1000, 4000),
        sector(200_000, 1),
        sector(h.recovery_at(3), 10),
    ];
    let src = Faulty {
        inner: &good[..],
        bad: bad.clone(),
    };
    let report = check_in(&src, good.len() as u64, &mut SimpleCtx::new())
        .unwrap()
        .unwrap();
    assert!(report.damaged() && report.mendable());
    assert!(report.damage[0].recovery_blocks >= 1);
    assert!(mended_through(&good, bad) == good);
}

#[test]
fn an_encrypted_archive_is_mended_without_its_key() {
    let ways = vec![Labelled {
        recipient: Recipient::password(
            "honey",
            Strength::Cost {
                memory_kib: 64,
                passes: 1,
                lanes: 1,
            },
        ),
        label: None,
    }];
    let opts = BhiveWriteOptions {
        protection: Some(Protection::New(ways)),
        ..options(Level::Balanced, Amount::Percent(1000))
    };
    let good = written(&opts, &tree());
    let h = found(&good).heads[0];
    assert_eq!((h.start, h.end), (0, good.len() as u64));
    let mut b = good.clone();
    hit(&mut b, 40, 2000);
    hit(&mut b, h.block_end() + 10, 30);
    mends(&good, &b, "an encrypted archive");
    tests_whole(&good, Some("honey"));
}

#[test]
fn large_recovery_blocks_go_a_window_at_a_time() {
    // 2.5 MiB of recovery blocks, past the tests' budget of 1 MiB: encoding and mending go in
    // windows, and give what the code gives the whole blocks.
    let files = [("big.bin", noise(5 << 20, 7))];
    let good = written(&options(Level::None, Amount::Percent(5_000)), &files);
    let h = found(&good).heads[0];
    let (n, k, b) = (
        h.data_blocks(),
        h.recovery_blocks(),
        h.block_size() as usize,
    );
    assert!(h.shape.recovery_bytes() > 1 << 20);
    let mut covered = Vec::new();
    covered.extend_from_slice(&good[h.start as usize..h.offset as usize]);
    covered.extend_from_slice(&good[h.block_end() as usize..h.end as usize]);
    covered.resize(n * b, 0);
    let data: Vec<(u32, &[u8])> = covered
        .chunks(b)
        .enumerate()
        .map(|(j, d)| (j as u32, d))
        .collect();
    let mut rec = vec![0u8; k * b];
    let mut outs: Vec<&mut [u8]> = rec.chunks_mut(b).collect();
    code::encode(&(0..k as u32).collect::<Vec<_>>(), &data, &mut outs);
    let at = h.recovery_at(0) as usize;
    assert!(good[at..at + k * b] == rec[..]);
    let sums: Vec<u64> = covered
        .chunks(b)
        .chain(rec.chunks(b))
        .map(crate::format::bhive::layout::checksum)
        .collect();
    assert_eq!(
        block::table(&sums[..n], &sums[n..]).len() as u64,
        h.table_len()
    );
    let t1 = h.table1() as usize;
    assert!(good[t1..t1 + h.table_len() as usize] == block::table(&sums[..n], &sums[n..])[..]);
    let mut bad = good.clone();
    hit(&mut bad, 100, 2 << 20);
    hit(&mut bad, h.recovery_at(5), 3 * b as u64);
    mends(&good, &bad, "windows");
}
