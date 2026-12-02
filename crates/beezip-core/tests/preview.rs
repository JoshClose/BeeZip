//! The preview pane's summary (docs/M16.md §3): what `summarize` reads, within its time limits
//! and without a password.

use std::{
    path::{Path, PathBuf},
    sync::atomic::AtomicBool,
    time::Duration,
};

use beezip_core::{
    CodecId, Encryption, ErrorKind, FormatId,
    preview::{PreviewKind, PreviewOptions, summarize},
};

fn fixture(name: &str) -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("../../tests/fixtures")
        .join(name)
}

fn go() -> AtomicBool {
    AtomicBool::new(false)
}

#[test]
fn a_7z_is_summarized() {
    let s = summarize(
        &fixture("thirdparty/7z-lzma.7z"),
        &PreviewOptions::default(),
        &go(),
    )
    .unwrap();
    assert_eq!(s.format, FormatId::SevenZ);
    assert!(s.complete);
    assert!(!s.entries.is_empty());
    assert!(
        s.methods.iter().any(|m| m.starts_with("LZMA")),
        "{:?}",
        s.methods
    );
    assert!(s.size > 0);
    assert!(s.packed > 0);
    assert_eq!(s.volumes, 1);
    assert!(!s.names_encrypted);
    assert!(s.entries.iter().all(|e| !e.path.ends_with('/')));
}

#[test]
fn encrypted_names_are_reported_not_asked_for() {
    let s = summarize(
        &fixture("thirdparty/7z-aes-mhe.7z"),
        &PreviewOptions::default(),
        &go(),
    )
    .unwrap();
    assert!(s.names_encrypted);
    assert!(s.entries.is_empty());
    assert_eq!(s.encryption, Encryption::All);
}

#[test]
fn any_part_of_a_split_set_lists_the_whole_set() {
    let s = summarize(
        &fixture("thirdparty/7z-split.7z.002"),
        &PreviewOptions::default(),
        &go(),
    )
    .unwrap();
    assert_eq!(s.volumes, 3);
    assert!(s.complete);
    assert!(!s.entries.is_empty());
}

#[test]
fn a_compressed_tar_names_its_codec() {
    let s = summarize(
        &fixture("thirdparty/bsdtar.tar.zst"),
        &PreviewOptions::default(),
        &go(),
    )
    .unwrap();
    assert_eq!(s.format, FormatId::Tar);
    assert_eq!(s.codecs, vec![CodecId::Zstd]);
    assert!(s.complete);
    assert!(s.entries.iter().any(|e| e.kind == PreviewKind::Dir));
}

#[test]
fn a_decoded_listing_stops_at_its_limit() {
    let opts = PreviewOptions {
        decode_limit: Duration::ZERO,
        ..PreviewOptions::default()
    };
    let s = summarize(&fixture("thirdparty/bsdtar.tar.zst"), &opts, &go()).unwrap();
    assert!(!s.complete);
}

#[test]
fn a_bhive_shows_its_versions() {
    let s = summarize(
        &fixture("bhive-m15/versions-plain.bhive"),
        &PreviewOptions::default(),
        &go(),
    )
    .unwrap();
    assert_eq!(s.format, FormatId::Bhive);
    let v = s.versions.expect("versions");
    assert!(v.count > 1);
    assert!(!s.signed);
}

#[test]
fn a_cancelled_preview_fails_as_cancelled() {
    let e = summarize(
        &fixture("thirdparty/7z-lzma.7z"),
        &PreviewOptions::default(),
        &AtomicBool::new(true),
    )
    .unwrap_err();
    assert_eq!(e.kind, ErrorKind::Cancelled);
}

#[test]
fn something_that_isnt_an_archive_fails() {
    let e = summarize(
        &fixture("thirdparty/7z-readme.md.gz").with_extension("missing"),
        &PreviewOptions::default(),
        &go(),
    )
    .unwrap_err();
    assert_ne!(e.kind, ErrorKind::Cancelled);
}

/// Says stop after `after` questions: tar asks once per entry and once per buffer it copies.
struct StopAfter {
    asked: std::cell::Cell<u32>,
    after: u32,
}

impl beezip_core::Ctx for StopAfter {
    fn is_cancelled(&self) -> bool {
        self.asked.set(self.asked.get() + 1);
        self.asked.get() > self.after
    }
    fn progress(&mut self, _p: &beezip_core::Progress) {}
    fn warn(&mut self, _message: String) {}
    fn password(&mut self, _e: Option<&str>, _a: u32) -> beezip_core::Result<String> {
        Err(beezip_core::Error::new(ErrorKind::PasswordRequired, "none"))
    }
    fn overwrite(&mut self, _p: &Path) -> beezip_core::Result<beezip_core::OverwriteChoice> {
        Err(beezip_core::Error::new(ErrorKind::Conflict, "none"))
    }
}

#[test]
fn a_stopped_tar_keeps_what_it_read_and_its_index_stays_whole() {
    let path = fixture("thirdparty/bsdtar.tar.zst");
    let full = {
        let mut cx = beezip_core::SimpleCtx::new();
        let mut o =
            beezip_core::open(&path, &beezip_core::OpenOptions::default(), &mut cx).unwrap();
        o.reader.entries(&mut cx).unwrap().to_vec()
    };
    assert!(full.len() > 2, "{}", full.len());
    let mut cx = beezip_core::SimpleCtx::new();
    let mut o = beezip_core::open(&path, &beezip_core::OpenOptions::default(), &mut cx).unwrap();
    let mut stop = StopAfter {
        asked: std::cell::Cell::new(0),
        after: 2,
    };
    let (some, complete) = o.reader.entries_partial(&mut stop).unwrap();
    assert!(!complete);
    assert!(
        !some.is_empty() && some.len() < full.len(),
        "{} of {}",
        some.len(),
        full.len()
    );
    assert_eq!(some, &full[..some.len()]);
    // The stopped pass left no index behind: a whole listing still reads everything.
    assert_eq!(o.reader.entries(&mut cx).unwrap(), &full[..]);
    let (all, complete) = o.reader.entries_partial(&mut cx).unwrap();
    assert!(complete);
    assert_eq!(all.len(), full.len());
}
