//! The file types BeeZip takes on: every archive and compressed-file extension `formats.list`
//! reports, less the document formats, later parts and what the system opens itself, plus `.001`
//! for numbered volume sets (docs/M3.md §5.4, docs/M5.md §5.12).
//!
//! `xtask dist` associates them, in the installer, the Store package and the Linux and macOS
//! bundles, and `shell.install` puts Explorer's preview handler on the same ones at run time
//! (docs/M16.md §4.1). Both take the lists from here, so each has one source.
//!
//! `associations.status` asks the system which app opens each of them now, and
//! `associations.choose` makes it BeeZip as far as the system lets an app (pre-1.0 item 9): on
//! Windows it opens BeeZip's page in Settings (`win`), on macOS it asks NSWorkspace (`mac`), and
//! on Linux it runs `xdg-mime` (`xdg`).

use std::collections::BTreeMap;
use std::path::Path;

use crate::commands::{AssociationsChooseOutput, FormatsListOutput, Opener, TypeOpener};
use crate::shell::Hive;
use crate::{CmdError, ErrorCode, Text};

#[cfg(target_os = "macos")]
mod mac;
#[cfg(windows)]
mod win;
#[cfg(target_os = "linux")]
mod xdg;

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

/// Extensions Linux desktops open themselves: package installers take `.deb`, `.rpm` and
/// `.snap` (Ubuntu's App Center installs a `.snap` it's given), the disk image mounter `.iso`,
/// and the virtual machine apps (GNOME Boxes, virt-manager) the virtual disks BeeZip reads from
/// M8 (docs/M8.md §16).
pub const LINUX_OWNS: &[&str] = &[
    "deb", "udeb", "rpm", "snap", "iso", "vhd", "vhdx", "vmdk", "qcow2", "qcow", "vdi",
];

/// Associated on Windows and macOS, but not on Linux, for want of a MIME type: `.001` is the
/// first part of anything split, and the desktop types such a file by its content instead, so a
/// `x.7z.001` is `application/x-7z-compressed`, which BeeZip claims. A glob would outrank that.
/// WIM's (`.wim`, `.esd`, `.swm`, BeeZip's own from M8) have no type BeeZip relies on yet.
pub const LINUX_LEFT_OUT: &[&str] = &["001", "wim", "esd", "swm"];

/// Each extension's MIME type on Linux: shared-mime-info's for `*.<ext>` (Ubuntu 24.04's
/// shared-mime-info 2.4, matched by glob), or for the extensions BeeZip's own MIME package adds
/// globs for (xtask's `GLOBS`) the type it gives them. Where shared-mime-info reads an extension
/// differently from BeeZip (`*.tlz` is tar with LZMA there, tar with lzip here; `*.tbz` tar with
/// bzip1), it keeps its own name for the type: that's what the desktop calls the file, and BeeZip
/// reads it by its content.
pub const LINUX_MIME: &[(&str, &str)] = &[
    ("7z", "application/x-7z-compressed"),
    ("ace", "application/x-ace"),
    ("ar", "application/x-archive"),
    ("arc", "application/x-arc"),
    ("arj", "application/x-arj"),
    ("bhive", "application/x-bhive"),
    ("br", "application/x-brotli"),
    ("bz2", "application/x-bzip2"),
    ("cab", "application/vnd.ms-cab-compressed"),
    ("cb7", "application/x-cb7"),
    ("cba", "application/x-cba"),
    ("cbr", "application/vnd.comicbook-rar"),
    ("cbz", "application/vnd.comicbook+zip"),
    ("cpio", "application/x-cpio"),
    ("dmg", "application/x-apple-diskimage"),
    ("gz", "application/gzip"),
    ("lha", "application/x-lha"),
    ("lz", "application/x-lzip"),
    ("lz4", "application/x-lz4"),
    ("lzh", "application/x-lha"),
    ("lzma", "application/x-lzma"),
    ("lzo", "application/x-lzop"),
    ("mpkg", "application/x-xar"),
    ("pkg", "application/x-xar"),
    ("rar", "application/vnd.rar"),
    ("sqfs", "application/vnd.squashfs"),
    ("squashfs", "application/vnd.squashfs"),
    ("sz", "application/x-snappy-framed"),
    ("tar", "application/x-tar"),
    ("taz", "application/x-tarz"),
    ("tbz", "application/x-bzip1-compressed-tar"),
    ("tbz2", "application/x-bzip2-compressed-tar"),
    ("tgz", "application/x-compressed-tar"),
    ("tlz", "application/x-lzma-compressed-tar"),
    ("txz", "application/x-xz-compressed-tar"),
    ("tzo", "application/x-tzo"),
    ("tzst", "application/x-zstd-compressed-tar"),
    ("xar", "application/x-xar"),
    ("xz", "application/x-xz"),
    ("z", "application/x-compress"),
    ("zip", "application/zip"),
    ("zlib", "application/zlib"),
    ("zoo", "application/x-zoo"),
    ("zst", "application/zstd"),
    ("zstd", "application/zstd"),
    ("zz", "application/zlib"),
];

/// Extensions macOS opens itself: disk images, and installer packages. Virtual disks stay with
/// the virtual machine apps (UTM, Parallels, VMware Fusion) too.
pub const MACOS_OWNS: &[&str] = &[
    "dmg", "iso", "pkg", "mpkg", "vhd", "vhdx", "vmdk", "qcow2", "qcow", "vdi",
];

/// The name Windows knows BeeZip's capabilities by, under `HKCU\Software\RegisteredApplications`:
/// the installer registers them, and Windows 11's Settings then has a page for BeeZip,
/// `ms-settings:defaultapps?registeredAppUser=BeeZip`.
pub const REGISTERED_APP: &str = "BeeZip";

/// Where the installer registers BeeZip's capabilities, under `HKCU`: its name, description and
/// icon, and under `FileAssociations` each type's `BeeZip.<ext>` class. Beside the settings the
/// menu's DLLs read (`Software\BeeZip\Shell`), which `shell.uninstall` removes on its own.
pub const CAPABILITIES: &str = r"Software\BeeZip\Capabilities";

/// BeeZip's desktop entry's ID on Linux, as the deb and the rpm install it
/// (`/usr/share/applications/beezip.desktop`).
pub const DESKTOP_ID: &str = "beezip.desktop";

/// One file type.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Association {
    /// The extension, lowercase and without its dot: `7z`, `001`.
    pub ext: String,
    /// What the type is called: "ZIP archive", "gzip compressed file", "Debian package".
    pub description: String,
}

/// The types from `formats.list`'s answer, sorted by extension, leaving out what `owns` names:
/// the extensions the system opens itself. Their descriptions are English's.
pub fn from_formats(formats: &FormatsListOutput, owns: &[&str]) -> Vec<Association> {
    from_formats_in(formats, owns, beezip_i18n::ENGLISH)
}

/// [`from_formats`], with each type's description in `language` (docs/M19.md §4): the phrase
/// `type-<format>` of `locales/<tag>/shell.ftl`, which the preview pane shows too.
pub fn from_formats_in(
    formats: &FormatsListOutput,
    owns: &[&str],
    language: &str,
) -> Vec<Association> {
    let words = beezip_i18n::shared(language, beezip_i18n::Domain::Shell);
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
            let phrase = format!("type-{}", f.id);
            // A format without its own phrase would fail the test below; this is its English.
            let what = if words.has(&phrase) {
                words.get(&phrase)
            } else {
                format!("{} archive", f.name)
            };
            add(&f.extensions, what);
        }
    }
    for c in &formats.codecs {
        add(
            &c.extensions,
            words.format("type-compressed", &[("codec", c.name.as_str().into())]),
        );
    }
    by_ext.insert("001".into(), words.get("type-split"));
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

/// Explorer's Type column for the types the installer associated, in `language`, one of
/// `beezip_i18n::languages` (docs/M19.md §4). Elsewhere, and in the Store copy, there is nothing
/// to name: packages carry their own names.
pub fn name_types(hive: &Hive, language: &str) -> Result<usize, CmdError> {
    #[cfg(windows)]
    {
        if crate::shell::store::running() {
            return Ok(0);
        }
        win::name_types(hive, language)
    }
    #[cfg(not(windows))]
    {
        let _ = (hive, language);
        Ok(0)
    }
}

/// [`windows`], described in `language`.
pub fn windows_in(language: &str) -> Vec<Association> {
    from_formats_in(&crate::commands::formats_list(), WINDOWS_OWNS, language)
}

/// `ext`'s MIME type on Linux.
pub fn linux_mime_type(ext: &str) -> Option<&'static str> {
    LINUX_MIME.iter().find(|(e, _)| *e == ext).map(|(_, m)| *m)
}

/// The types the deb, the rpm and the AppImage associate, each with its MIME type: what Linux
/// opens itself and [`LINUX_LEFT_OUT`] aren't, and an extension without a MIME type isn't
/// either (`xtask dist` refuses to build until it has one).
pub fn linux() -> Vec<(Association, &'static str)> {
    from_formats(&crate::commands::formats_list(), LINUX_OWNS)
        .into_iter()
        .filter(|a| !LINUX_LEFT_OUT.contains(&a.ext.as_str()))
        .filter_map(|a| linux_mime_type(&a.ext).map(|m| (a, m)))
        .collect()
}

/// The types the Mac app associates.
pub fn macos() -> Vec<Association> {
    from_formats(&crate::commands::formats_list(), MACOS_OWNS)
}

/// Whether this copy offers to be the app for archives (pre-1.0 item 9): an installed copy (the
/// installer's or the Store's on Windows, the deb's or the rpm's on Linux, an app on macOS), not
/// a portable copy, an AppImage or a development build. A debug build offers with
/// `BEEZIP_OFFER=1`, to try the welcome screen's card.
pub fn offer() -> bool {
    if cfg!(debug_assertions) {
        return std::env::var_os("BEEZIP_OFFER").is_some_and(|v| v == "1");
    }
    installed()
}

/// Whether this copy was installed: on Windows, the Store's, or one with Tauri's uninstaller
/// beside it (as the updater looks for, `src-tauri/src/update.rs`).
#[cfg(windows)]
fn installed() -> bool {
    crate::shell::store::running()
        || crate::shell::install_dir().is_some_and(|d| d.join("uninstall.exe").is_file())
}

/// Whether this copy was installed: on Linux, not an AppImage, and BeeZip's desktop entry is
/// where desktops find it.
#[cfg(target_os = "linux")]
fn installed() -> bool {
    std::env::var_os("APPIMAGE").is_none() && xdg::entry().is_some()
}

/// Whether this copy was installed: on macOS, it runs from an app bundle.
#[cfg(target_os = "macos")]
fn installed() -> bool {
    mac::this_app().is_some()
}

#[cfg(not(any(windows, target_os = "linux", target_os = "macos")))]
fn installed() -> bool {
    false
}

/// On Windows, the Settings page where BeeZip is chosen: BeeZip's own where Windows has one.
pub fn page(hive: &Hive) -> Option<String> {
    #[cfg(windows)]
    {
        Some(win::page(hive))
    }
    #[cfg(not(windows))]
    {
        let _ = hive;
        None
    }
}

/// Each type BeeZip opens here, sorted by extension, and what opens it now, as the system says.
/// `app` is the `BeeZip.exe` a click starts, when the desktop app passes its own. Empty where the
/// system can't say: on macOS before 12, and on Linux without `xdg-mime`.
pub fn types(app: Option<&Path>) -> Vec<TypeOpener> {
    let found: Vec<(String, (Opener, Option<String>))> = {
        #[cfg(windows)]
        {
            win::types(app)
        }
        #[cfg(target_os = "linux")]
        {
            let _ = app;
            xdg::types()
        }
        #[cfg(target_os = "macos")]
        {
            let _ = app;
            mac::types()
        }
        #[cfg(not(any(windows, target_os = "linux", target_os = "macos")))]
        {
            let _ = app;
            Vec::new()
        }
    };
    found
        .into_iter()
        .map(|(ext, (opener, app))| TypeOpener {
            app_text: app.as_deref().and_then(app_text),
            ext,
            opener,
            app,
        })
        .collect()
}

/// The names BeeZip gives an app that opens a type, when the system's name won't do: another
/// copy of BeeZip, or an app with no name.
const STORE_COPY: &str = "BeeZip from the Microsoft Store";
const COPY_IN: &str = "BeeZip in ";
const ANOTHER_COPY: &str = "another copy of BeeZip";
const ANOTHER_APP: &str = "another app";

/// One of those names as the app shows it, in the person's language (docs/M19.md §3.3).
fn app_text(name: &str) -> Option<Text> {
    let none = std::iter::empty();
    match name {
        STORE_COPY => Some(Text::new("opening-store-copy", none)),
        ANOTHER_COPY => Some(Text::new("opening-another-copy", none)),
        ANOTHER_APP => Some(Text::new("default-app-another", none)),
        _ => name.strip_prefix(COPY_IN).map(|folder| {
            Text::new(
                "opening-copy-in",
                [("folder", serde_json::Value::from(folder))],
            )
        }),
    }
}

/// Makes BeeZip the app for archives, as far as the system lets it: Windows' Settings page, where
/// the person picks BeeZip for each type; NSWorkspace on macOS, for each type; `xdg-mime
/// default` on Linux, for each type BeeZip's desktop entry lists.
pub fn choose(hive: &Hive) -> Result<AssociationsChooseOutput, CmdError> {
    if !offer() {
        return Err(CmdError::new(
            ErrorCode::UnsupportedOperation,
            "this copy of BeeZip isn't installed, so it can't be the app for archives: install \
             it, or use Open with",
        ));
    }
    #[cfg(windows)]
    {
        let page = win::page(hive);
        open::that_detached(&page)
            .map_err(|e| CmdError::new(ErrorCode::Io, format!("opening {page}: {e}")))?;
        Ok(AssociationsChooseOutput {
            page: Some(page),
            set: Vec::new(),
            problems: Vec::new(),
        })
    }
    #[cfg(target_os = "linux")]
    {
        let _ = hive;
        xdg::choose()
    }
    #[cfg(target_os = "macos")]
    {
        let _ = hive;
        mac::choose()
    }
    #[cfg(not(any(windows, target_os = "linux", target_os = "macos")))]
    {
        let _ = hive;
        Err(CmdError::new(
            ErrorCode::UnsupportedOperation,
            "BeeZip can't ask this system to open archives with it",
        ))
    }
}

/// The last part of a path, `\` or `/` separated, whichever system wrote it.
fn file_name(path: &str) -> &str {
    path.rsplit(['\\', '/']).next().unwrap_or(path)
}

/// The folder a path is in, `\` or `/` separated.
fn parent(path: &str) -> &str {
    path[..path.len() - file_name(path).len()].trim_end_matches(['\\', '/'])
}

/// What Windows' own lookup, `AssocQueryString`, says opens a type: each `None` where it fails.
#[cfg_attr(not(windows), allow(dead_code))]
#[derive(Debug, Default, Clone, PartialEq, Eq)]
pub(crate) struct WindowsLookup {
    /// `ASSOCSTR_PROGID`: `BeeZip.zip`, `AppX…` for a package's app, `Unknown` when Windows asks.
    pub progid: Option<String>,
    /// `ASSOCSTR_EXECUTABLE`: the program, `…\OpenWith.exe` when Windows asks, none for a
    /// package's app.
    pub exe: Option<String>,
    /// `ASSOCSTR_FRIENDLYAPPNAME`: "Windows Explorer"; "Pick an app" when Windows asks.
    pub name: Option<String>,
    /// `ASSOCSTR_APPID`: a package's app's user model ID, `<family>!<app>`.
    pub app_id: Option<String>,
}

/// What opens a type, from Windows' lookup: this copy, by its `BeeZip.exe` (`exe`) or, in the
/// Store copy, its user model ID (`aumid`); nothing, or several apps, when Windows asks; or
/// another app, named. Another copy of BeeZip is another app.
#[cfg_attr(not(windows), allow(dead_code))]
pub(crate) fn classify_windows(
    found: &WindowsLookup,
    exe: Option<&Path>,
    aumid: Option<&str>,
) -> (Opener, Option<String>) {
    let program = found.exe.as_deref().map(file_name);
    let asks = found
        .progid
        .as_deref()
        .is_some_and(|p| p.eq_ignore_ascii_case("Unknown"))
        || program.is_some_and(|p| p.eq_ignore_ascii_case("OpenWith.exe"))
        || (found.progid.is_none() && found.exe.is_none() && found.app_id.is_none());
    if asks {
        return (Opener::Asks, None);
    }
    let same_id = |a: &str| {
        found
            .app_id
            .as_deref()
            .is_some_and(|b| a.eq_ignore_ascii_case(b))
    };
    let same_exe = |e: &Path| {
        found
            .exe
            .as_deref()
            .is_some_and(|f| crate::shell::same_path(e, Path::new(f)))
    };
    if aumid.is_some_and(same_id) || exe.is_some_and(same_exe) {
        return (Opener::BeeZip, None);
    }
    let store = format!("{}!", crate::shell::store::FAMILY).to_lowercase();
    let name = if found
        .app_id
        .as_deref()
        .is_some_and(|a| a.to_lowercase().starts_with(&store))
    {
        STORE_COPY.to_owned()
    } else if let Some(other) = found
        .exe
        .as_deref()
        .filter(|e| file_name(e).eq_ignore_ascii_case("BeeZip.exe"))
    {
        format!("{COPY_IN}{}", parent(other))
    } else {
        found
            .name
            .clone()
            .filter(|n| !n.trim().is_empty())
            .or_else(|| program.map(|p| p.rsplit_once('.').map_or(p, |(stem, _)| stem).to_owned()))
            .or_else(|| found.progid.clone())
            .unwrap_or_else(|| ANOTHER_APP.into())
    };
    (Opener::Other, Some(name))
}

/// What opens a type, from `xdg-mime query default`: the desktop entry's ID, and its `Name`.
/// Nothing is when no app takes the type. BeeZip's own entry is this copy; an AppImage that
/// was integrated has an entry of its own, which is another copy.
#[cfg_attr(not(target_os = "linux"), allow(dead_code))]
pub(crate) fn classify_linux(id: Option<&str>, name: Option<&str>) -> (Opener, Option<String>) {
    match id.map(str::trim).filter(|i| !i.is_empty()) {
        None => (Opener::Asks, None),
        Some(id) if id == DESKTOP_ID => (Opener::BeeZip, None),
        Some(id) => {
            let name = name
                .map(str::trim)
                .filter(|n| !n.is_empty())
                .unwrap_or_else(|| id.trim_end_matches(".desktop"));
            let name = if name == "BeeZip" { ANOTHER_COPY } else { name };
            (Opener::Other, Some(name.to_owned()))
        }
    }
}

/// What opens a type, from NSWorkspace: the app's bundle, none when no app takes it. `me` is this
/// copy's bundle; another `BeeZip.app` is another copy.
#[cfg_attr(not(target_os = "macos"), allow(dead_code))]
pub(crate) fn classify_macos(app: Option<&Path>, me: Option<&Path>) -> (Opener, Option<String>) {
    let Some(app) = app else {
        return (Opener::Asks, None);
    };
    let canonical = |p: &Path| std::fs::canonicalize(p).unwrap_or_else(|_| p.to_path_buf());
    if me.is_some_and(|m| m == app || canonical(m) == canonical(app)) {
        return (Opener::BeeZip, None);
    }
    let path = app.to_string_lossy();
    let file = file_name(path.trim_end_matches('/'));
    let stem = file.strip_suffix(".app").unwrap_or(file);
    let name = if stem == "BeeZip" {
        format!("{COPY_IN}{}", parent(path.trim_end_matches('/')))
    } else {
        stem.to_owned()
    };
    (Opener::Other, Some(name))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_names_beezip_gives_an_app_are_phrases() {
        let copy = app_text(r"BeeZip in C:\Tools").unwrap();
        assert_eq!(copy.id, "opening-copy-in");
        assert_eq!(copy.args["folder"], r"C:\Tools");
        assert_eq!(app_text(STORE_COPY).unwrap().id, "opening-store-copy");
        assert_eq!(app_text(ANOTHER_COPY).unwrap().id, "opening-another-copy");
        assert_eq!(app_text(ANOTHER_APP).unwrap().id, "default-app-another");
        assert_eq!(app_text("Windows Explorer"), None);
    }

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
        assert_eq!(of("tar").as_deref(), Some("tar archive"));
        assert_eq!(of("gz").as_deref(), Some("gzip compressed file"));
    }

    /// Every format a package or the installer associates has its own `type-<format>` phrase
    /// (docs/M19.md §4), so no description is made up in English behind a translation.
    #[test]
    fn every_associated_format_has_its_phrase() {
        let words = beezip_i18n::Strings::new(beezip_i18n::ENGLISH, beezip_i18n::Domain::Shell);
        let formats = crate::commands::formats_list();
        for f in formats.formats.iter().filter(|f| f.caps.list && f.menu) {
            assert!(
                words.has(&format!("type-{}", f.id)),
                "type-{} is missing",
                f.id
            );
        }
        let pseudo = from_formats_in(&formats, WINDOWS_OWNS, beezip_i18n::PSEUDO);
        if cfg!(debug_assertions) {
            assert!(
                pseudo.iter().all(|a| a.description.starts_with('[')),
                "{pseudo:?}"
            );
        }
    }

    #[test]
    fn linux_and_macos_leave_out_what_they_open_themselves() {
        let linux: Vec<String> = linux().into_iter().map(|(a, _)| a.ext).collect();
        let mac: Vec<String> = macos().into_iter().map(|a| a.ext).collect();
        for want in ["zip", "7z", "bhive", "tgz"] {
            assert!(
                linux.iter().any(|e| e == want),
                "{want} is missing on Linux"
            );
            assert!(mac.iter().any(|e| e == want), "{want} is missing on macOS");
        }
        for not in LINUX_OWNS.iter().chain(LINUX_LEFT_OUT) {
            assert!(!linux.iter().any(|e| e == not), "{not} is there on Linux");
        }
        for not in MACOS_OWNS {
            assert!(!mac.iter().any(|e| e == not), "{not} is there on macOS");
        }
        assert!(
            super::linux()
                .iter()
                .all(|(a, m)| linux_mime_type(&a.ext) == Some(*m))
        );
    }

    /// What `AssocQueryString` answered on Windows 11 (build 26300) for each kind of opener.
    fn lookup(progid: &str, exe: &str, name: &str, app_id: &str) -> WindowsLookup {
        let some = |s: &str| (!s.is_empty()).then(|| s.to_owned());
        WindowsLookup {
            progid: some(progid),
            exe: some(exe),
            name: some(name),
            app_id: some(app_id),
        }
    }

    #[test]
    fn windows_lookups_say_who_opens_a_type() {
        let me = Path::new(r"C:\Users\me\AppData\Local\BeeZip\BeeZip.exe");
        let aumid = format!("{}!BeeZip", crate::shell::store::FAMILY);
        let installed = lookup(
            "BeeZip.zip",
            r"c:\users\me\appdata\local\beezip\BeeZip.exe",
            "BeeZip",
            "",
        );
        let store = lookup("AppX3xyz", "", "BeeZip", &aumid);
        let asks = lookup(
            "Unknown",
            r"C:\WINDOWS\system32\OpenWith.exe",
            "Pick an app",
            "",
        );
        let explorer = lookup(
            "CompressedFolder",
            r"C:\WINDOWS\Explorer.exe",
            "Windows Explorer",
            "Microsoft.Windows.Explorer",
        );
        let beezip = (Opener::BeeZip, None);
        let other = |n: &str| (Opener::Other, Some(n.to_owned()));
        // The installer's copy.
        assert_eq!(classify_windows(&installed, Some(me), None), beezip);
        assert_eq!(
            classify_windows(&store, Some(me), None),
            other("BeeZip from the Microsoft Store")
        );
        // The Store copy.
        assert_eq!(classify_windows(&store, None, Some(&aumid)), beezip);
        assert_eq!(
            classify_windows(&installed, None, Some(&aumid)),
            other(r"BeeZip in c:\users\me\appdata\local\beezip")
        );
        // Windows asks, by either sign, or when it knows nothing.
        assert_eq!(
            classify_windows(&asks, Some(me), None),
            (Opener::Asks, None)
        );
        let unknown = lookup("Unknown", "", "", "");
        assert_eq!(classify_windows(&unknown, Some(me), None).0, Opener::Asks);
        let open_with = lookup("", r"C:\Windows\System32\openwith.exe", "", "");
        assert_eq!(classify_windows(&open_with, Some(me), None).0, Opener::Asks);
        let nothing = WindowsLookup::default();
        assert_eq!(classify_windows(&nothing, Some(me), None).0, Opener::Asks);
        // Another app, by its name, else its program's.
        assert_eq!(
            classify_windows(&explorer, Some(me), Some(&aumid)),
            other("Windows Explorer")
        );
        let unnamed = lookup("7-Zip.7z", r"C:\Program Files\7-Zip\7zFM.exe", "", "");
        assert_eq!(classify_windows(&unnamed, Some(me), None), other("7zFM"));
    }

    #[test]
    fn linux_answers_say_who_opens_a_type() {
        assert_eq!(
            classify_linux(Some("beezip.desktop\n"), Some("BeeZip")),
            (Opener::BeeZip, None)
        );
        assert_eq!(classify_linux(None, None), (Opener::Asks, None));
        assert_eq!(classify_linux(Some(""), None), (Opener::Asks, None));
        assert_eq!(
            classify_linux(
                Some("org.gnome.FileRoller.desktop"),
                Some("Archive Manager")
            ),
            (Opener::Other, Some("Archive Manager".into()))
        );
        assert_eq!(
            classify_linux(Some("ark.desktop"), None),
            (Opener::Other, Some("ark".into()))
        );
        assert_eq!(
            classify_linux(Some("appimagekit_0f1e-beezip.desktop"), Some("BeeZip")),
            (Opener::Other, Some("another copy of BeeZip".into()))
        );
    }

    #[test]
    fn macos_answers_say_who_opens_a_type() {
        let me = Path::new("/Applications/BeeZip.app");
        assert_eq!(classify_macos(Some(me), Some(me)), (Opener::BeeZip, None));
        assert_eq!(classify_macos(None, Some(me)), (Opener::Asks, None));
        assert_eq!(
            classify_macos(
                Some(Path::new(
                    "/System/Library/CoreServices/Applications/Archive Utility.app/"
                )),
                Some(me)
            ),
            (Opener::Other, Some("Archive Utility".into()))
        );
        assert_eq!(
            classify_macos(Some(Path::new("/Users/me/Downloads/BeeZip.app")), Some(me)),
            (Opener::Other, Some("BeeZip in /Users/me/Downloads".into()))
        );
    }
}
