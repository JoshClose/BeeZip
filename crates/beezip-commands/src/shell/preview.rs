//! Explorer's preview pane (docs/M16.md §4.1): the installer's preview handler, all under HKCU,
//! so no admin:
//!
//! ```text
//! Software\Classes\CLSID\{preview}                   (default) = BeeZip archive preview
//!                                                     AppID = {6d2b5079-2f0b-48dd-ab7f-97cec514d30b}
//!                                                     AutomaticallyPreviewUntrustedFiles = 1
//! Software\Classes\CLSID\{preview}\InprocServer32    (default) = <dll>, ThreadingModel = Apartment
//! Software\Microsoft\Windows\CurrentVersion\PreviewHandlers   {preview} = BeeZip archive preview
//! Software\Classes\.<ext>\ShellEx\{8895b1c6-…}       (default) = {preview}
//! ```
//!
//! - **The AppID** is Windows' 64-bit preview host, `prevhost.exe`, which runs the handler at low
//!   integrity (docs/M16.md §2, spike 2).
//! - **`AutomaticallyPreviewUntrustedFiles`** (a DWORD) lets the pane show a downloaded archive,
//!   one with the Mark of the Web. Since October 2025 Explorer won't preview such a file unless
//!   its handler's class has this value at 1, which Edge's PDF handler has too (undocumented: read
//!   from shell32, docs/M16.md §4.1). Windows blocks them because a preview that fetches a network
//!   path the file names sends the user's NTLM hash there; BeeZip's never does: a virtual disk's
//!   outside files are never network paths (vdisk/files.rs), and a cabinet set's names are file
//!   names in the same folder (cab.rs). Explorer reads the value once a handler per session, so a
//!   change shows after it restarts or the user signs in again.
//! - **The types' keys** go on every type the installer associates ([`associations::windows`]),
//!   whether or not BeeZip opens it by default (spike 1). A type whose key already names another
//!   app's handler, here or machine-wide, is left alone, and `shell.status` lists it.
//! - **`[shell] preview = false`** takes the types' keys away and keeps the class
//!   (`shell::follow`); the Store copy's switch is the mirror's `Preview` alone (§4.2).
//! - **Every change** ends with `SHChangeNotify(SHCNE_ASSOCCHANGED)`, so Explorer reads the types
//!   again. A test's hive isn't Explorer's, so it doesn't tell Explorer, and never looks at HKLM.

use std::path::{Path, PathBuf};

use beezip_menu::clsid;
use windows_registry::{CURRENT_USER, LOCAL_MACHINE};

use super::classic::{remove_if_empty, remove_tree};
use super::{Hive, reg_error};
use crate::CmdError;
use crate::associations;

/// `IPreviewHandler`'s key under a type's `ShellEx`.
pub const SHELLEX: &str = "{8895b1c6-b41f-4c1c-a562-0d564250836f}";
/// The AppID of Windows' 64-bit preview host, `prevhost.exe`.
pub const PREVIEW_HOST: &str = "{6d2b5079-2f0b-48dd-ab7f-97cec514d30b}";
/// The class's name: its key's default, and its value in Windows' list of preview handlers.
pub const NAME: &str = "BeeZip archive preview";
/// The class's value that lets Explorer preview a file from the internet (the module's doc).
pub const UNTRUSTED: &str = "AutomaticallyPreviewUntrustedFiles";
/// Windows' list of preview handlers, under the hive's base.
const HANDLERS: &str = r"Microsoft\Windows\CurrentVersion\PreviewHandlers";

fn ours() -> String {
    clsid::braced(clsid::PREVIEW)
}

fn class_key(hive: &Hive) -> String {
    hive.key(&format!(r"Classes\CLSID\{}", ours()))
}

/// `Classes\.<ext>\ShellEx\{8895b1c6-…}`, under the hive's base, or HKLM's `Software`.
fn type_path(ext: &str) -> String {
    format!(r"Classes\.{ext}\ShellEx\{SHELLEX}")
}

/// A key's default value, when it has one that isn't blank.
fn default_of(key: windows_core::Result<windows_registry::Key>) -> Option<String> {
    key.ok()?
        .get_string("")
        .ok()
        .map(|s| s.trim().to_owned())
        .filter(|s| !s.is_empty())
}

/// The class `.ext`'s key names for its preview: this user's, or else the machine's.
fn handler_of(hive: &Hive, ext: &str) -> Option<String> {
    default_of(CURRENT_USER.open(hive.key(&type_path(ext)))).or_else(|| {
        hive.is_real()
            .then(|| default_of(LOCAL_MACHINE.open(format!(r"Software\{}", type_path(ext)))))
            .flatten()
    })
}

/// Another app's handler, by its class's name when it has one.
fn describe(hive: &Hive, class: &str) -> String {
    let path = format!(r"Classes\CLSID\{class}");
    let name = default_of(CURRENT_USER.open(hive.key(&path))).or_else(|| {
        hive.is_real()
            .then(|| default_of(LOCAL_MACHINE.open(format!(r"Software\{path}"))))
            .flatten()
    });
    match name {
        Some(name) => format!("{name} {class}"),
        None => class.to_owned(),
    }
}

/// Every type under the hive's `Classes` whose preview is BeeZip's class: the associated ones,
/// and any an older version put it on. Lowercase, without the dot, sorted.
fn covered(hive: &Hive) -> Vec<String> {
    let Ok(classes) = CURRENT_USER.open(hive.key("Classes")) else {
        return Vec::new();
    };
    let Ok(names) = classes.keys() else {
        return Vec::new();
    };
    let ours = ours();
    let mut found: Vec<String> = names
        .filter_map(|name| name.strip_prefix('.').map(str::to_owned))
        .filter(|ext| {
            default_of(classes.open(format!(r".{ext}\ShellEx\{SHELLEX}")))
                .is_some_and(|c| c.eq_ignore_ascii_case(&ours))
        })
        .map(|ext| ext.to_ascii_lowercase())
        .collect();
    found.sort();
    found.dedup();
    found
}

/// What is registered now.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Keys {
    /// The class's key is there.
    pub class: bool,
    /// The DLL the class names.
    pub dll: Option<PathBuf>,
    /// Windows' list of preview handlers names the class.
    pub listed: bool,
    /// The types whose preview is BeeZip's, as `zip`.
    pub covered: Vec<String>,
    /// Associated types whose preview is another app's: the type, and that handler.
    pub skipped: Vec<(String, String)>,
    /// Associated types with no preview handler at all.
    pub missing: Vec<String>,
}

/// The keys in place, or `None` when neither the class nor any type names BeeZip's preview.
pub fn read(hive: &Hive) -> Option<Keys> {
    let class = CURRENT_USER.open(class_key(hive)).is_ok();
    let covered = covered(hive);
    if !class && covered.is_empty() {
        return None;
    }
    let dll = default_of(CURRENT_USER.open(format!(r"{}\InprocServer32", class_key(hive))))
        .map(PathBuf::from);
    let listed = CURRENT_USER
        .open(hive.key(HANDLERS))
        .is_ok_and(|k| k.get_string(ours()).is_ok());
    let mut skipped = Vec::new();
    let mut missing = Vec::new();
    for a in associations::windows() {
        if covered.contains(&a.ext) {
            continue;
        }
        match handler_of(hive, &a.ext) {
            Some(other) => skipped.push((a.ext, describe(hive, &other))),
            None => missing.push(a.ext),
        }
    }
    Some(Keys {
        class,
        dll,
        listed,
        covered,
        skipped,
        missing,
    })
}

/// Registers the class for `dll`, then puts it on the types with `on`, or takes it off them.
/// Returns what it did.
pub fn register(hive: &Hive, dll: &Path, on: bool) -> Result<Vec<String>, CmdError> {
    let err = |e: windows_result::Error| reg_error("registering BeeZip's preview", &e);
    let class = CURRENT_USER.create(class_key(hive)).map_err(err)?;
    class.set_string("", NAME).map_err(err)?;
    class.set_string("AppID", PREVIEW_HOST).map_err(err)?;
    class.set_u32(UNTRUSTED, 1).map_err(err)?;
    let server = CURRENT_USER
        .create(format!(r"{}\InprocServer32", class_key(hive)))
        .map_err(err)?;
    server
        .set_string("", &*dll.to_string_lossy())
        .and_then(|()| server.set_string("ThreadingModel", "Apartment"))
        .map_err(err)?;
    CURRENT_USER
        .create(hive.key(HANDLERS))
        .and_then(|k| k.set_string(ours(), NAME))
        .map_err(err)?;
    let mut actions = vec![format!(
        "registered the preview pane's handler for {}",
        dll.display()
    )];
    actions.extend(if on { cover(hive)? } else { uncover(hive)? });
    notify(hive);
    Ok(actions)
}

/// Puts the class on every associated type whose preview isn't another app's, and takes it off
/// types that aren't associated any more. Returns what it did: nothing when it was all in place.
pub fn cover(hive: &Hive) -> Result<Vec<String>, CmdError> {
    let err = |e: windows_result::Error| reg_error("showing archives in the preview pane", &e);
    let wanted = associations::windows();
    let mut actions = Vec::new();
    let mut added = 0;
    let mut skipped = Vec::new();
    for a in &wanted {
        match handler_of(hive, &a.ext) {
            None => {
                CURRENT_USER
                    .create(hive.key(&type_path(&a.ext)))
                    .and_then(|k| k.set_string("", ours()))
                    .map_err(err)?;
                added += 1;
            }
            Some(c) if c.eq_ignore_ascii_case(&ours()) => {}
            Some(_) => skipped.push(format!(".{}", a.ext)),
        }
    }
    let stale: Vec<String> = covered(hive)
        .into_iter()
        .filter(|ext| !wanted.iter().any(|a| a.ext == *ext))
        .collect();
    for ext in &stale {
        remove_type(hive, ext)?;
    }
    if added > 0 {
        actions.push(format!(
            "showed archive contents in the preview pane for {added} file types"
        ));
    }
    if !skipped.is_empty() {
        actions.push(format!(
            "left the preview pane to another app for {}",
            skipped.join(", ")
        ));
    }
    if !stale.is_empty() {
        actions.push(format!(
            "took the preview off {}, which BeeZip no longer associates",
            stale
                .iter()
                .map(|e| format!(".{e}"))
                .collect::<Vec<_>>()
                .join(", ")
        ));
    }
    if added > 0 || !stale.is_empty() {
        notify(hive);
    }
    Ok(actions)
}

/// Takes the class off every type that names it. Returns what it did.
pub fn uncover(hive: &Hive) -> Result<Vec<String>, CmdError> {
    let all = covered(hive);
    for ext in &all {
        remove_type(hive, ext)?;
    }
    if all.is_empty() {
        return Ok(Vec::new());
    }
    notify(hive);
    Ok(vec![format!(
        "took BeeZip's preview off {} file types",
        all.len()
    )])
}

/// Removes everything: the types' keys, the class and its line in Windows' list. Returns what
/// it removed.
pub fn unregister(hive: &Hive) -> Result<Vec<String>, CmdError> {
    let mut actions = uncover(hive)?;
    let class = remove_tree(&class_key(hive))?;
    let mut listed = false;
    if let Ok(list) = CURRENT_USER.create(hive.key(HANDLERS))
        && list.get_string(ours()).is_ok()
    {
        list.remove_value(ours())
            .map_err(|e| reg_error("removing BeeZip's preview", &e))?;
        listed = true;
    }
    remove_if_empty(&hive.key(HANDLERS))?;
    if class || listed {
        actions.push("removed the preview pane's handler".into());
        notify(hive);
    }
    Ok(actions)
}

/// Takes BeeZip's value off `.ext`, and the keys it leaves empty: `{8895b1c6-…}`, `ShellEx`,
/// and `.ext` itself when nothing else is in it. The installer's own clean-up deletes an `.ext`
/// it associated once its default goes too.
fn remove_type(hive: &Hive, ext: &str) -> Result<(), CmdError> {
    let path = hive.key(&type_path(ext));
    if let Ok(key) = CURRENT_USER.create(&path) {
        key.remove_value("")
            .map_err(|e| reg_error(&format!("removing BeeZip's preview from .{ext}"), &e))?;
    }
    remove_if_empty(&path)?;
    remove_if_empty(&hive.key(&format!(r"Classes\.{ext}\ShellEx")))?;
    remove_if_empty(&hive.key(&format!(r"Classes\.{ext}")))
}

/// Tells Explorer that file types changed, so the preview pane looks their handlers up again.
#[allow(unsafe_code)]
pub(crate) fn notify(hive: &Hive) {
    use windows::Win32::UI::Shell::{SHCNE_ASSOCCHANGED, SHCNF_IDLIST, SHChangeNotify};

    if !hive.is_real() {
        return;
    }
    // SAFETY: SHCNE_ASSOCCHANGED takes no items, so both item pointers are null, as its
    // documentation asks; nothing else is passed.
    unsafe { SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_IDLIST, None, None) };
}

#[cfg(test)]
mod tests {
    use super::*;

    struct Cleanup(Hive);
    impl Drop for Cleanup {
        fn drop(&mut self) {
            let _ = CURRENT_USER.remove_tree(self.0.base());
        }
    }

    fn value(hive: &Hive, path: &str, name: &str) -> Option<String> {
        CURRENT_USER
            .open(hive.key(path))
            .ok()?
            .get_string(name)
            .ok()
    }

    #[test]
    fn register_cover_and_unregister() {
        let hive = Hive::test("preview");
        let _cleanup = Cleanup(hive.clone());
        let dll = Path::new(r"C:\BeeZip\beezip_preview_1.0.0.dll");
        let wanted: Vec<String> = associations::windows().into_iter().map(|a| a.ext).collect();
        assert_eq!(read(&hive), None);

        // Another app's handler on .7z stays, and so does a value of its own beside it.
        let other = "{11111111-2222-3333-4444-555555555555}";
        let seven = CURRENT_USER.create(hive.key(&type_path("7z"))).unwrap();
        seven.set_string("", other).unwrap();
        CURRENT_USER
            .create(hive.key(&format!(r"Classes\CLSID\{other}")))
            .unwrap()
            .set_string("", "Other preview")
            .unwrap();
        // A type keeps its own values: the installer's association on .zip.
        CURRENT_USER
            .create(hive.key(r"Classes\.zip"))
            .unwrap()
            .set_string("", "BeeZip.zip")
            .unwrap();

        let actions = register(&hive, dll, true).unwrap();
        assert!(actions[0].starts_with("registered"), "{actions:?}");
        assert!(actions.iter().any(|a| a.contains("for .7z")), "{actions:?}");
        let class = format!(r"Classes\CLSID\{}", ours());
        assert_eq!(value(&hive, &class, "").as_deref(), Some(NAME));
        assert_eq!(value(&hive, &class, "AppID").as_deref(), Some(PREVIEW_HOST));
        let untrusted = CURRENT_USER
            .open(hive.key(&class))
            .unwrap()
            .get_u32(UNTRUSTED);
        assert_eq!(untrusted.unwrap(), 1, "a downloaded archive previews");
        let server = format!(r"{class}\InprocServer32");
        assert_eq!(
            value(&hive, &server, "ThreadingModel").as_deref(),
            Some("Apartment")
        );
        assert_eq!(value(&hive, HANDLERS, &ours()).as_deref(), Some(NAME));
        assert_eq!(
            value(&hive, &type_path("zip"), "").as_deref(),
            Some("{E8CB361A-58FE-4DD5-9D4F-524E333B737F}")
        );

        let keys = read(&hive).unwrap();
        assert!(keys.class && keys.listed);
        assert_eq!(keys.dll.as_deref(), Some(dll));
        assert_eq!(keys.covered.len(), wanted.len() - 1);
        assert!(!keys.covered.contains(&"7z".to_owned()));
        assert_eq!(
            keys.skipped,
            [("7z".to_owned(), format!("Other preview {other}"))]
        );
        assert!(keys.missing.is_empty(), "{:?}", keys.missing);
        // Again, nothing to do.
        assert!(cover(&hive).unwrap().iter().all(|a| a.contains(".7z")));

        // Off: the types go, the class stays.
        let actions = uncover(&hive).unwrap();
        assert_eq!(
            actions,
            [format!(
                "took BeeZip's preview off {} file types",
                wanted.len() - 1
            )]
        );
        let keys = read(&hive).unwrap();
        assert!(keys.class && keys.covered.is_empty());
        assert_eq!(keys.missing.len(), wanted.len() - 1);
        assert!(CURRENT_USER.open(hive.key(r"Classes\.bhive")).is_err());
        assert_eq!(
            value(&hive, r"Classes\.zip", "").as_deref(),
            Some("BeeZip.zip")
        );

        cover(&hive).unwrap();
        let actions = unregister(&hive).unwrap();
        assert_eq!(actions.len(), 2, "{actions:?}");
        assert_eq!(read(&hive), None);
        assert!(CURRENT_USER.open(hive.key(HANDLERS)).is_err());
        assert!(CURRENT_USER.open(hive.key(r"Classes\.bhive")).is_err());
        assert!(
            CURRENT_USER
                .open(hive.key(r"Classes\.zip\ShellEx"))
                .is_err()
        );
        assert_eq!(
            value(&hive, &type_path("7z"), "").as_deref(),
            Some(other),
            "another app's handler stays"
        );
        assert!(unregister(&hive).unwrap().is_empty());
    }

    /// A type an older version put the preview on, which isn't associated now, loses it.
    #[test]
    fn a_type_no_longer_associated_is_uncovered() {
        let hive = Hive::test("preview-stale");
        let _cleanup = Cleanup(hive.clone());
        CURRENT_USER
            .create(hive.key(&type_path("oldfmt")))
            .unwrap()
            .set_string("", ours())
            .unwrap();
        assert_eq!(read(&hive).unwrap().covered, ["oldfmt"]);
        let actions = cover(&hive).unwrap();
        assert!(actions.iter().any(|a| a.contains(".oldfmt")), "{actions:?}");
        assert!(CURRENT_USER.open(hive.key(r"Classes\.oldfmt")).is_err());
    }
}
