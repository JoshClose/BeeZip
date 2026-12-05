//! Every word the pane shows (docs/M16.md §3), from `locales/<tag>/shell.ftl` in the pane's
//! language (docs/M19.md §4). Names that come from the archive aren't here: they're shown as the
//! archive gives them, escaped (`beezip_core::preview::shown_line`). Compression methods and
//! codecs keep the names beezip-core gives them.

use std::sync::{Arc, PoisonError, RwLock};

use beezip_core::{CodecId, Encryption, FormatId};
use beezip_i18n::{Arg, Domain, Strings};

/// The pane's language, which `Initialize` sets from the settings mirror. The reading threads
/// make their text with it too.
static LANGUAGE: RwLock<&str> = RwLock::new(beezip_i18n::ENGLISH);

pub fn set_language(language: &'static str) {
    *LANGUAGE.write().unwrap_or_else(PoisonError::into_inner) = language;
}

fn words() -> Arc<Strings> {
    let language = *LANGUAGE.read().unwrap_or_else(PoisonError::into_inner);
    beezip_i18n::shared(language, Domain::Shell)
}

// Lines shown instead of a preview.
pub fn no_path() -> String {
    words().get("preview-no-path")
}
pub fn online_only() -> String {
    words().get("preview-online-only")
}
pub fn turned_off() -> String {
    words().get("preview-turned-off")
}
pub fn names_encrypted() -> String {
    words().get("preview-names-encrypted")
}
/// An archive inside a compression layer whose format must be decoded whole to be listed (an
/// `.iso.xz`), past the time limit while opening.
pub fn too_slow() -> String {
    words().get("preview-too-slow")
}
pub fn reading() -> String {
    words().get("preview-reading")
}
pub fn empty() -> String {
    words().get("preview-empty")
}
/// What a reader that panicked reports.
pub fn internal() -> String {
    words().get("preview-internal")
}

/// An error from the reader.
pub fn cant_read(message: &str) -> String {
    words().format("preview-cant-read", &[("message", message.into())])
}

/// A listing the time limit stopped.
pub fn stopped(seconds: u64) -> String {
    words().format("preview-stopped", &[("seconds", seconds.into())])
}

/// The summary's labels.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Label {
    Contents,
    Size,
    Packed,
    Method,
    Encrypted,
    Versions,
    Signed,
    Comment,
}

pub fn label(l: Label) -> String {
    words().get(match l {
        Label::Contents => "preview-label-contents",
        Label::Size => "preview-label-size",
        Label::Packed => "preview-label-packed",
        Label::Method => "preview-label-method",
        Label::Encrypted => "preview-label-encrypted",
        Label::Versions => "preview-label-versions",
        Label::Signed => "preview-label-signed",
        Label::Comment => "preview-label-comment",
    })
}

// The list's columns.
pub fn column_name() -> String {
    words().get("preview-column-name")
}
pub fn column_size() -> String {
    words().get("preview-column-size")
}

/// Never a signer's name: nothing in the pane checks a signature (docs/M16.md §8, decision 8).
pub fn signed_yes() -> String {
    words().get("preview-signed-yes")
}

/// `156 files in 31 folders, 2 links`, and ` so far` when the listing was cut short.
pub fn contents(files: usize, folders: usize, links: usize, complete: bool) -> String {
    let w = words();
    let count = |id: &str, n: usize| w.format(id, &[("count", n.into())]);
    let mut s = count("preview-files", files);
    if folders > 0 {
        let folders = count("preview-folders", folders);
        s = w.format(
            "preview-contents",
            &[("files", s.into()), ("folders", folders.into())],
        );
    }
    if links > 0 {
        let links = count("preview-links", links);
        s = w.format(
            "preview-contents-links",
            &[("contents", s.into()), ("links", links.into())],
        );
    }
    if !complete {
        s = w.format("preview-so-far", &[("contents", s.into())]);
    }
    s
}

/// A size as BeeZip writes it: `512 B`, `1.5 KiB`, `36.4 MiB`, `866 KiB`. One decimal under 100.
pub fn size(bytes: u64) -> String {
    size_in(&words(), bytes)
}

fn size_in(w: &Strings, bytes: u64) -> String {
    const UNITS: [&str; 6] = [
        "size-b", "size-kib", "size-mib", "size-gib", "size-tib", "size-pib",
    ];
    let n = |text: String| [("n", Arg::from(text))];
    if bytes < 1024 {
        // At most four digits, never grouped: `1023 B`.
        return w.format(UNITS[0], &n(bytes.to_string()));
    }
    let mut v = bytes as f64;
    let mut unit = 0;
    while v >= 1024.0 && unit < UNITS.len() - 1 {
        v /= 1024.0;
        unit += 1;
    }
    // 99.96 would print as 100.0: it's 100 then.
    let digits = usize::from(v < 99.95);
    w.format(UNITS[unit], &n(w.number(v, digits)))
}

/// `866 KiB (36%)`: the archive's bytes, and what share of the unpacked size they are when it's
/// known. ` in 3 parts` for a split archive.
pub fn packed(packed: u64, unpacked: Option<u64>, volumes: usize) -> String {
    let w = words();
    let mut s = size_in(&w, packed);
    if let Some(unpacked) = unpacked.filter(|&u| u > 0) {
        let pct = w.number((packed as f64 * 100.0 / unpacked as f64).round(), 0);
        s = w.format(
            "preview-packed-share",
            &[("size", s.into()), ("percent", pct.into())],
        );
    }
    if volumes > 1 {
        s = w.format(
            "preview-packed-parts",
            &[("size", s.into()), ("count", volumes.into())],
        );
    }
    s
}

/// `LZMA2:24, solid`.
pub fn method(methods: &[String], solid: bool) -> String {
    let s = methods.join(", ");
    if solid {
        words().format("preview-solid", &[("methods", s.into())])
    } else {
        s
    }
}

pub fn encrypted(encryption: Encryption) -> Option<String> {
    match encryption {
        Encryption::None => None,
        Encryption::Some => Some(words().get("preview-encrypted-some")),
        Encryption::All => Some(words().get("preview-encrypted-all")),
    }
}

/// `3 · latest 2026-11-03 14:05`.
pub fn versions(count: u32, latest: Option<&str>) -> String {
    match latest {
        Some(when) => words().format(
            "preview-versions-latest",
            &[("count", count.into()), ("when", when.into())],
        ),
        None => words().number(f64::from(count), 0),
    }
}

/// A link's row: `name → target`.
pub fn link(name: &str, target: &str) -> String {
    format!("{name} → {target}")
}

/// What it is: `ZIP archive`, `tar archive, Zstandard`, `Compressed file, gzip`. Its phrase is
/// `type-<format>` (`type-zip`, `type-wim`), which Explorer's Type column shares.
pub fn type_line(format: FormatId, codecs: &[CodecId]) -> String {
    let mut s = words().get(&format!("type-{}", format.name()));
    for codec in codecs {
        s.push_str(", ");
        s.push_str(codec.display_name());
    }
    s
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sizes_read_as_beezip_writes_them() {
        assert_eq!(size(0), "0 B");
        assert_eq!(size(1023), "1023 B");
        assert_eq!(size(1536), "1.5 KiB");
        assert_eq!(size(866 * 1024), "866 KiB");
        assert_eq!(size(99 * 1024 + 900), "99.9 KiB");
        assert_eq!(size(99 * 1024 + 1000), "100 KiB");
        assert_eq!(size(36 * 1024 * 1024 + 400 * 1024), "36.4 MiB");
        assert_eq!(size(3 * 1024 * 1024 * 1024), "3.0 GiB");
    }

    #[test]
    fn the_summary_reads_naturally() {
        assert_eq!(contents(156, 31, 0, true), "156 files in 31 folders");
        assert_eq!(contents(1, 1, 2, true), "1 file in 1 folder, 2 links");
        assert_eq!(contents(3, 0, 0, false), "3 files so far");
        assert_eq!(
            contents(331_254, 1_000, 0, false),
            "331,254 files in 1,000 folders so far"
        );
        assert_eq!(packed(866 * 1024, Some(2406 * 1024), 1), "866 KiB (36%)");
        assert_eq!(packed(2048, None, 3), "2.0 KiB in 3 parts");
        assert_eq!(
            method(&["LZMA2:24".into(), "BCJ".into()], true),
            "LZMA2:24, BCJ, solid"
        );
        assert_eq!(
            versions(3, Some("2026-11-03 14:05")),
            "3 · latest 2026-11-03 14:05"
        );
        assert_eq!(type_line(FormatId::Zip, &[]), "ZIP archive");
        assert_eq!(
            type_line(FormatId::Tar, &[CodecId::Zstd]),
            "tar archive, Zstandard"
        );
        assert_eq!(stopped(1), stopped(1).replace("seconds", "second"));
        assert_eq!(
            packed(866 * 1024, Some(866 * 1024 * 3), 2),
            "866 KiB (33%) in 2 parts"
        );
        assert_eq!(versions(1200, None), "1,200");
        for f in [
            FormatId::Bhive,
            FormatId::Stream,
            FormatId::External(beezip_core::External::Ext),
        ] {
            assert!(!type_line(f, &[]).starts_with("type-"), "{f}");
        }
        assert!(stopped(10).starts_with("Stopped after 10 seconds"));
    }
}
