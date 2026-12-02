//! Every word the pane shows (docs/M16.md §3), in one place for translations (item 8 of the list
//! before 1.0.0). Names that come from the archive aren't here: they're shown as the archive
//! gives them, escaped (`beezip_core::preview::shown_line`). Compression methods and codecs keep
//! the names beezip-core gives them.

use beezip_core::{CodecId, Encryption, External, FormatId};

// Lines shown instead of a preview.
pub const NO_PATH: &str = "Open it in BeeZip to see what's inside.";
pub const ONLINE_ONLY: &str = "This file is online-only. Open it to download it.";
pub const TURNED_OFF: &str = "Previews are turned off in BeeZip's settings.";
pub const NAMES_ENCRYPTED: &str =
    "The names are encrypted. Open it in BeeZip and enter the password to see what's inside.";
/// An archive inside a compression layer whose format must be decoded whole to be listed (an
/// `.iso.xz`), past the time limit while opening.
pub const TOO_SLOW: &str =
    "Opening it took longer than a preview may take. Open it in BeeZip to see what's inside.";
pub const READING: &str = "Reading…";
pub const EMPTY: &str = "There's nothing in it.";
/// What a reader that panicked reports.
pub const INTERNAL: &str = "something went wrong while reading it.";

/// An error from the reader.
pub fn cant_read(message: &str) -> String {
    format!("BeeZip can't read this: {message}")
}

/// A listing the time limit stopped.
pub fn stopped(seconds: u64) -> String {
    if seconds == 1 {
        "Stopped after 1 second of reading. Open it in BeeZip to see everything.".to_owned()
    } else {
        format!("Stopped after {seconds} seconds of reading. Open it in BeeZip to see everything.")
    }
}

// The summary's labels.
pub const CONTENTS: &str = "Contents";
pub const SIZE: &str = "Size";
pub const PACKED: &str = "Packed";
pub const METHOD: &str = "Method";
pub const ENCRYPTED: &str = "Encrypted";
pub const VERSIONS: &str = "Versions";
pub const SIGNED: &str = "Signed";
pub const COMMENT: &str = "Comment";

// The list's columns.
pub const COLUMN_NAME: &str = "Name";
pub const COLUMN_SIZE: &str = "Size";

/// Never a signer's name: nothing in the pane checks a signature (docs/M16.md §8, decision 8).
pub const SIGNED_YES: &str = "Yes · check it in BeeZip";
pub const ENCRYPTED_ALL: &str = "Yes";
pub const ENCRYPTED_SOME: &str = "Some files";

fn count(n: usize, one: &str, many: &str) -> String {
    if n == 1 {
        format!("1 {one}")
    } else {
        format!("{} {many}", grouped(n))
    }
}

/// `331,254`.
fn grouped(n: usize) -> String {
    let digits = n.to_string();
    let mut s = String::with_capacity(digits.len() + digits.len() / 3);
    for (i, d) in digits.chars().enumerate() {
        if i > 0 && (digits.len() - i).is_multiple_of(3) {
            s.push(',');
        }
        s.push(d);
    }
    s
}

/// `156 files in 31 folders, 2 links`, and ` so far` when the listing was cut short.
pub fn contents(files: usize, folders: usize, links: usize, complete: bool) -> String {
    let mut s = count(files, "file", "files");
    if folders > 0 {
        s.push_str(" in ");
        s.push_str(&count(folders, "folder", "folders"));
    }
    if links > 0 {
        s.push_str(", ");
        s.push_str(&count(links, "link", "links"));
    }
    if !complete {
        s.push_str(" so far");
    }
    s
}

/// A size as BeeZip writes it: `512 B`, `1.5 KiB`, `36.4 MiB`, `866 KiB`. One decimal under 100.
pub fn size(bytes: u64) -> String {
    const UNITS: [&str; 6] = ["B", "KiB", "MiB", "GiB", "TiB", "PiB"];
    if bytes < 1024 {
        return format!("{bytes} B");
    }
    let mut v = bytes as f64;
    let mut unit = 0;
    while v >= 1024.0 && unit < UNITS.len() - 1 {
        v /= 1024.0;
        unit += 1;
    }
    // 99.96 would print as 100.0: it's 100 then.
    if v < 99.95 {
        format!("{v:.1} {}", UNITS[unit])
    } else {
        format!("{v:.0} {}", UNITS[unit])
    }
}

/// `866 KiB (36%)`: the archive's bytes, and what share of the unpacked size they are when it's
/// known. ` in 3 parts` for a split archive.
pub fn packed(packed: u64, unpacked: Option<u64>, volumes: usize) -> String {
    let mut s = size(packed);
    if let Some(unpacked) = unpacked.filter(|&u| u > 0) {
        let pct = (packed as f64 * 100.0 / unpacked as f64).round();
        s.push_str(&format!(" ({pct:.0}%)"));
    }
    if volumes > 1 {
        s.push_str(&format!(" in {volumes} parts"));
    }
    s
}

/// `LZMA2:24, solid`.
pub fn method(methods: &[String], solid: bool) -> String {
    let mut s = methods.join(", ");
    if solid {
        s.push_str(", solid");
    }
    s
}

pub fn encrypted(encryption: Encryption) -> Option<&'static str> {
    match encryption {
        Encryption::None => None,
        Encryption::Some => Some(ENCRYPTED_SOME),
        Encryption::All => Some(ENCRYPTED_ALL),
    }
}

/// `3 · latest 2026-11-03 14:05`.
pub fn versions(count: u32, latest: Option<&str>) -> String {
    match latest {
        Some(when) => format!("{count} · latest {when}"),
        None => count.to_string(),
    }
}

/// A link's row: `name → target`.
pub fn link(name: &str, target: &str) -> String {
    format!("{name} → {target}")
}

/// What it is: `ZIP archive`, `tar archive, Zstandard`, `Compressed file, gzip`.
pub fn type_line(format: FormatId, codecs: &[CodecId]) -> String {
    let mut s = type_name(format).to_owned();
    for codec in codecs {
        s.push_str(", ");
        s.push_str(codec.display_name());
    }
    s
}

fn type_name(format: FormatId) -> &'static str {
    match format {
        FormatId::Bhive => "BeeZip archive",
        FormatId::Zip => "ZIP archive",
        FormatId::Tar => "tar archive",
        FormatId::SevenZ => "7z archive",
        FormatId::Rar => "RAR archive",
        FormatId::Cpio => "cpio archive",
        FormatId::Ar => "ar archive",
        FormatId::Deb => "Debian package",
        FormatId::Rpm => "RPM package",
        FormatId::Cab => "Cabinet file",
        FormatId::Lzh => "LHA archive",
        FormatId::Iso => "ISO image",
        FormatId::Squashfs => "squashfs image",
        FormatId::Dmg => "Apple disk image",
        FormatId::Arj => "ARJ archive",
        FormatId::Ace => "ACE archive",
        FormatId::Zoo => "ZOO archive",
        FormatId::Arc => "ARC archive",
        FormatId::Pkg => "macOS package",
        FormatId::Xar => "XAR archive",
        FormatId::Stream => "Compressed file",
        FormatId::External(e) => match e {
            External::Wim => "WIM image",
            External::Chm => "CHM help file",
            External::Msi => "Windows Installer package",
            External::Nsis => "NSIS installer",
            External::Vhdx => "VHDX disk image",
            External::Vhd => "VHD disk image",
            External::Vmdk => "VMDK disk image",
            External::Qcow2 => "QCOW2 disk image",
            External::Vdi => "VDI disk image",
            External::Fat => "FAT image",
            External::Ntfs => "NTFS image",
            External::Ext => "ext2/3/4 image",
            External::Hfs => "HFS+ image",
            External::Apfs => "APFS image",
            External::Cramfs => "CramFS image",
            External::Gpt => "GPT disk image",
            External::Mbr => "MBR disk image",
        },
    }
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
        assert_eq!(grouped(999), "999");
        assert_eq!(grouped(1_234_567), "1,234,567");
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
        assert!(stopped(10).starts_with("Stopped after 10 seconds"));
    }
}
