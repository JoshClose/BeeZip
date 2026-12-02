//! The file types BeeZip takes on: every archive and compressed-file extension `formats.list`
//! reports, less the document formats, later parts and what the system opens itself, plus `.001`
//! for numbered volume sets (docs/M3.md §5.4, docs/M5.md §5.12).
//!
//! `xtask dist` associates them, in the installer, the Store package and the Linux and macOS
//! bundles, and `shell.install` puts Explorer's preview handler on the same ones at run time
//! (docs/M16.md §4.1). Both take the list from here, so it has one source.

use std::collections::BTreeMap;

use crate::commands::FormatsListOutput;

/// Document formats BeeZip reads but leaves to their own apps: zip-based ones, and CHM help files.
pub const DOCUMENTS: &[&str] = &[
    "jar", "war", "apk", "aab", "ipa", "xpi", "vsix", "nupkg", "whl", "docx", "xlsx", "pptx",
    "odt", "ods", "odp", "epub", "appx", "msix",
    // A help file opens in the system's help viewer: HTML Help on Windows, a CHM viewer
    // elsewhere. BeeZip reads it itself since M9, but leaves it to them (docs/M9.md §7).
    "chm",
];

/// Extensions that only name a later part of a set; the first part is what people open.
pub const LATER_PARTS: &[&str] = &["r00"];

/// Extensions Windows opens itself: it mounts disk images (ISO, and VHD and VHDX, docs/M8.md
/// decision 6) and shows cabinets as folders, and taking those over would surprise people
/// (docs/M5.md §5.12). Explorer's menu still offers BeeZip's items for them.
pub const WINDOWS_OWNS: &[&str] = &["cab", "iso", "vhd", "vhdx"];

/// One file type.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Association {
    /// The extension, lowercase and without its dot: `7z`, `001`.
    pub ext: String,
    /// What the type is called: "ZIP archive", "gzip compressed file", "Debian package".
    pub description: String,
}

/// The types from `formats.list`'s answer, sorted by extension, leaving out what `owns` names:
/// the extensions the system opens itself.
pub fn from_formats(formats: &FormatsListOutput, owns: &[&str]) -> Vec<Association> {
    let mut by_ext: BTreeMap<String, String> = BTreeMap::new();
    let mut add = |exts: &[String], what: String| {
        for e in exts {
            let ext = e.trim_start_matches('.').to_ascii_lowercase();
            if ext.is_empty()
                || DOCUMENTS.contains(&ext.as_str())
                || LATER_PARTS.contains(&ext.as_str())
                || owns.contains(&ext.as_str())
            {
                continue;
            }
            by_ext.entry(ext).or_insert_with(|| what.clone());
        }
    };
    for f in &formats.formats {
        // The formats BeeZip reads but leaves out of Explorer's menu aren't associated: `.img`,
        // `.msi`, `.exe` (docs/M6.md §3.7, docs/M7.md §9).
        if f.caps.list && f.menu {
            // "ZIP archive", but "Apple disk image" and "Debian package" as they are.
            let what = if f.name.ends_with(" image") || f.name.ends_with(" package") {
                f.name.clone()
            } else {
                format!("{} archive", f.name)
            };
            add(&f.extensions, what);
        }
    }
    for c in &formats.codecs {
        add(&c.extensions, format!("{} compressed file", c.name));
    }
    by_ext.insert("001".into(), "Split archive, first part".into());
    by_ext
        .into_iter()
        .map(|(ext, description)| Association { ext, description })
        .collect()
}

/// The types the Windows installer and the Store package associate, which Explorer's preview
/// handler is registered on.
pub fn windows() -> Vec<Association> {
    from_formats(&crate::commands::formats_list(), WINDOWS_OWNS)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_archives_but_not_documents_or_what_windows_opens() {
        let exts: Vec<String> = windows().into_iter().map(|a| a.ext).collect();
        for want in ["zip", "7z", "rar", "tgz", "001", "bhive", "wim", "vmdk"] {
            assert!(exts.iter().any(|e| e == want), "{want} is missing");
        }
        for not in [
            "docx", "jar", "chm", "r00", "cab", "iso", "vhd", "img", "msi",
        ] {
            assert!(!exts.iter().any(|e| e == not), "{not} is there");
        }
        let mut sorted = exts.clone();
        sorted.sort();
        sorted.dedup();
        assert_eq!(exts, sorted, "sorted, each once");
    }

    #[test]
    fn descriptions_name_the_kind() {
        let all = windows();
        let of = |ext: &str| {
            all.iter()
                .find(|a| a.ext == ext)
                .map(|a| a.description.clone())
        };
        assert_eq!(of("001").as_deref(), Some("Split archive, first part"));
        assert!(of("zip").is_some_and(|d| d.ends_with(" archive")));
        assert!(of("gz").is_some_and(|d| d.ends_with(" compressed file")));
        assert!(of("deb").is_some_and(|d| d.ends_with(" package")));
    }
}
