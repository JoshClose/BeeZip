//! Inputs the fuzzers and the mutation test found (`tests/fixtures/regress/`). Each must give an
//! error or a result within a few seconds: never a panic, never a hang. The mutation test runs
//! over them too.
//!
//! - `fuzz-sevenz-bzip2-overflow.7z` (the `sevenz` fuzzer): its BZip2 block makes
//!   libbz2-rs-sys 0.2.6 subtract past zero. Release builds wrap and then reject the data; the
//!   workspace turns overflow checks off for that crate so debug builds do the same.
//! - `fuzz-sevenz-bzip2-reread.7z` (the `sevenz` fuzzer): a solid block whose BZip2 stream is
//!   bad from its first block. The sinks record the damaged entry and go on, and sevenz-rust2
//!   then read the failed decoder again for the next. libbz2-rs-sys 0.2.6 resumed from where
//!   the error left it and indexed past an array, a panic in an `extern "C"` function, so the
//!   process aborted. The 7z reader now stops a block whose decoder failed.
//! - `bzip2-reread.tar.bz2`: the same through the codecs. One bzip2 stream holding the tar's
//!   first 1024 bytes (a header and part of `a.bin`), then the 7z's BZip2 stream. The tar
//!   reader read on to the next header and aborted the same way; now every codec's decoder is
//!   a `LatchReader`.
//! - `mutation-rar4-header-password-loop.rar` (`mutations.rs`): a RAR 4 whose damaged header
//!   claims encrypted names. UnRAR asked for the password while reading the first header, the
//!   listing gave the same answer every time, and retried forever.
//! - `fuzz-vdisk-vmdk-shared-grain.vmdk` (the `vdisk` fuzzer): a stream-optimized VMDK whose
//!   grain directory names one grain table twice, so grain 0 and the last grain name the same
//!   compressed grain. Its marker says it's the last grain, which is short (the disk isn't a
//!   whole number of grains). Decoded grains were cached by their sector, so grain 0 found the
//!   last grain's 1,536 bytes there without its marker being checked, and copying 64 KiB out of
//!   them panicked. They're cached by their number now.
//! - `fuzz-bhive-recovery-padding-*.bin` (the `bhive-recovery` fuzzer): recovery data whose
//!   mending, with the checksums a fuzzer lets pass, rebuilt the last data block with bytes in
//!   its padding. The padding isn't in the file, so the part checked as damaged again after it
//!   was mended. A rebuilt block is now checked on its own before anything is written.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    path::{Path, PathBuf},
    sync::mpsc,
    thread,
    time::Duration,
};

use beezip_core::{ErrorKind, NullSink, OpenOptions, Selection, SimpleCtx, TestSink, open};

#[test]
fn regressions_end_quickly_without_panicking() {
    let mut n = 0;
    for e in std::fs::read_dir(dir()).unwrap() {
        let path = e.unwrap().path();
        n += 1;
        let (tx, rx) = mpsc::channel();
        let p = path.clone();
        thread::spawn(move || {
            let mut cx = SimpleCtx::new().with_password("fuzz");
            if let Ok(mut opened) = open(&p, &OpenOptions::default(), &mut cx) {
                let _ = opened.reader.entries(&mut cx);
                let _ = opened
                    .reader
                    .extract(&Selection::all(), &mut NullSink::default(), &mut cx);
            }
            let _ = tx.send(());
        });
        match rx.recv_timeout(Duration::from_secs(30)) {
            Ok(()) => {}
            Err(mpsc::RecvTimeoutError::Timeout) => panic!("{} hangs", path.display()),
            Err(mpsc::RecvTimeoutError::Disconnected) => panic!("{} panicked", path.display()),
        }
    }
    assert_eq!(n, 7);
}

fn dir() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/fixtures/regress")
}

/// What `archive.test` sees: the damaged entry, then one error for what couldn't be read after
/// it. (Reading the failed decoder again aborted the test process.)
fn test_errors(name: &str) -> (Vec<String>, beezip_core::Error) {
    let mut cx = SimpleCtx::new();
    let mut opened = open(&dir().join(name), &OpenOptions::default(), &mut cx).unwrap();
    let mut sink = TestSink::default();
    let err = opened
        .reader
        .extract(&Selection::all(), &mut sink, &mut cx)
        .unwrap_err();
    let paths = sink.report.errors.iter().map(|e| e.path.clone()).collect();
    (paths, err)
}

#[test]
fn a_7z_block_stops_when_its_decoder_fails() {
    let (paths, err) = test_errors("fuzz-sevenz-bzip2-reread.7z");
    assert_eq!(paths, ["tree/data/random.bin"]);
    assert_eq!(err.kind, ErrorKind::Corrupt);
    assert_eq!(
        err.message,
        "the rest of the solid block after tree/data/random.bin can't be decoded"
    );
}

#[test]
fn a_failed_codec_is_not_read_again() {
    let (paths, err) = test_errors("bzip2-reread.tar.bz2");
    assert_eq!(paths, ["a.bin"]);
    assert_eq!(err.kind, ErrorKind::Corrupt);
    assert_eq!(err.message, "tar: bzip2: invalid data");
}

/// What the `bhive-recovery` fuzzer asks of mending, on the inputs it found: a part mended
/// checks out afterwards. Under a fuzzer the checksums let anything pass, so these inputs mend
/// only in a `--cfg fuzzing` build (`RUSTFLAGS="--cfg fuzzing" cargo test --test regress`);
/// otherwise their recovery data isn't found, as it should not be.
#[test]
fn a_part_mended_from_recovery_data_checks_out_afterwards() {
    use beezip_core::format::bhive::parity;
    for name in [
        "fuzz-bhive-recovery-padding-1.bin",
        "fuzz-bhive-recovery-padding-2.bin",
    ] {
        let data = std::fs::read(dir().join(name)).unwrap();
        let mut cx = SimpleCtx::new();
        let len = data.len() as u64;
        if !matches!(parity::check_in(&data, len, &mut cx), Ok(Some(_))) {
            continue;
        }
        let Ok(Some((out, mended))) = parity::mend_bytes(&data, &mut cx) else {
            continue;
        };
        let again = parity::check_in(&out, out.len() as u64, &mut cx)
            .expect("a mended file reads")
            .expect("and has its recovery data");
        for d in &again.damage {
            assert!(
                !mended.mended.iter().any(|m| m.part == d.part),
                "{name}: a part mended is still damaged: {d:?}"
            );
        }
    }
}

/// Only the grain a VMDK grain's marker names may use it: grain 0 of
/// `fuzz-vdisk-vmdk-shared-grain.vmdk` is damaged, whatever was read first.
#[test]
fn a_vmdk_grain_is_only_the_one_its_marker_names() {
    let mut cx = SimpleCtx::new();
    let path = dir().join("fuzz-vdisk-vmdk-shared-grain.vmdk");
    let mut opened = open(&path, &OpenOptions::default(), &mut cx).unwrap();
    let mut sink = TestSink::default();
    let _ = opened.reader.extract(&Selection::all(), &mut sink, &mut cx);
    let errors = &sink.report.errors;
    assert_eq!(errors.len(), 1, "{errors:?}");
    assert_eq!(errors[0].kind, ErrorKind::Corrupt);
    assert!(
        errors[0]
            .message
            .ends_with("its marker says it's the grain at sector 10485760, not 0"),
        "{}",
        errors[0].message
    );
}
