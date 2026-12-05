//! Windows (pre-1.0 item 9). Windows gives no app a way to make itself the default: each person
//! picks the app for each type, and BeeZip can only open the page where they do.
//!
//! - **The installer** registers BeeZip's capabilities for the current user
//!   (`packaging/windows/hooks.nsh`): [`CAPABILITIES`](super::CAPABILITIES), with each type's
//!   `BeeZip.<ext>` class, and [`REGISTERED_APP`](super::REGISTERED_APP) under
//!   `RegisteredApplications`. Windows 11's Settings then has BeeZip's own page, which lists each
//!   type with the app that opens it.
//! - **The Store package** has its own page, by its app's user model ID.
//! - **Windows 10**, and a copy without its registration, get the Default apps page as it is.
//!
//! What opens a type is Windows' own lookup, `AssocQueryString`, which is what a double-click in
//! Explorer gets. `IApplicationAssociationRegistration::QueryAppIsDefault` isn't: it said BeeZip
//! opened `.zip` while Explorer did.

use std::path::{Path, PathBuf};

use windows::Win32::UI::Shell::{
    ASSOCF_NONE, ASSOCSTR, ASSOCSTR_APPID, ASSOCSTR_EXECUTABLE, ASSOCSTR_FRIENDLYAPPNAME,
    ASSOCSTR_PROGID, AssocQueryStringW,
};
use windows::core::{HSTRING, PCWSTR, PWSTR};
use windows_registry::CURRENT_USER;

use super::{REGISTERED_APP, WindowsLookup, classify_windows};
use crate::CmdError;
use crate::commands::Opener;
use crate::shell::{Hive, install_dir, reg_error, store, system};

/// Windows 11's first build: Windows 10's Settings has no page for one app.
const WINDOWS_11: u32 = 22_000;

/// The Settings page where BeeZip is chosen: the Store package's own, the installer's own once it
/// registered BeeZip's capabilities, or else the Default apps page.
pub fn page(hive: &Hive) -> String {
    page_for(system::build(), store::running(), registered(hive))
}

fn page_for(build: Option<u32>, store: bool, registered: bool) -> String {
    let own = build.is_some_and(|b| b >= WINDOWS_11);
    if own && store {
        format!(
            "ms-settings:defaultapps?registeredAUMID={}!{}",
            store::FAMILY,
            store::APP_ID
        )
    } else if own && registered {
        format!("ms-settings:defaultapps?registeredAppUser={REGISTERED_APP}")
    } else {
        "ms-settings:defaultapps".into()
    }
}

/// Whether the installer registered BeeZip's capabilities: `RegisteredApplications` names a key,
/// relative to `HKCU`, that lists the file types. A test's hive has its own
/// `RegisteredApplications`.
fn registered(hive: &Hive) -> bool {
    let path = CURRENT_USER
        .open(hive.key("RegisteredApplications"))
        .and_then(|k| k.get_string(REGISTERED_APP));
    path.is_ok_and(|p| {
        !p.trim().is_empty()
            && CURRENT_USER
                .open(format!(r"{}\FileAssociations", p.trim()))
                .is_ok()
    })
}

/// Explorer's Type column for BeeZip's types (docs/M19.md §4): the description of each
/// `BeeZip.<ext>` class the installer made, in `language` (`[desktop] language`, resolved), and
/// its open verb's text, which Tauri's installer writes in English ("Open with BeeZip"). A
/// class that isn't there is left alone: the Store copy's are its package's, named in the
/// package's languages, and a portable copy has none. Returns how many it named.
pub fn name_types(hive: &Hive, language: &str) -> Result<usize, CmdError> {
    let open = beezip_i18n::shared(language, beezip_i18n::Domain::Shell).get("menu-open");
    let mut named = 0;
    for a in super::windows_in(language) {
        let path = hive.key(&format!(r"Classes\BeeZip.{}", a.ext));
        if CURRENT_USER.open(&path).is_err() {
            continue;
        }
        let failed =
            |e: windows_result::Error| reg_error(&format!("naming the .{} file type", a.ext), &e);
        CURRENT_USER
            .create(&path)
            .and_then(|k| k.set_string("", &a.description))
            .map_err(failed)?;
        let verb = format!(r"{path}\shell\open");
        if CURRENT_USER.open(&verb).is_ok() {
            CURRENT_USER
                .create(&verb)
                .and_then(|k| k.set_string("", &open))
                .map_err(failed)?;
        }
        named += 1;
    }
    if named > 0 {
        crate::shell::preview::notify(hive);
    }
    Ok(named)
}

/// Each type the installer and the Store package associate, and what opens it now. `app` is the
/// `BeeZip.exe` a click starts, the desktop app's own; without it (the CLI), the one in the
/// install folder.
pub fn types(app: Option<&Path>) -> Vec<(String, (Opener, Option<String>))> {
    let exe: Option<PathBuf> = app
        .map(Path::to_path_buf)
        .or_else(|| install_dir().map(|d| d.join("BeeZip.exe")));
    let aumid = store::running().then(|| format!("{}!{}", store::FAMILY, store::APP_ID));
    super::windows()
        .into_iter()
        .map(|a| {
            let found = lookup(&format!(".{}", a.ext));
            let opener = classify_windows(&found, exe.as_deref(), aumid.as_deref());
            (a.ext, opener)
        })
        .collect()
}

/// Windows' answers for `ext` (`.zip`).
fn lookup(ext: &str) -> WindowsLookup {
    WindowsLookup {
        progid: query(ASSOCSTR_PROGID, ext),
        exe: query(ASSOCSTR_EXECUTABLE, ext),
        name: query(ASSOCSTR_FRIENDLYAPPNAME, ext),
        app_id: query(ASSOCSTR_APPID, ext),
    }
}

/// One answer of `AssocQueryString` for `ext`, or `None` where it fails: the executable of a
/// package's app does (0x80070483).
#[allow(unsafe_code)]
fn query(what: ASSOCSTR, ext: &str) -> Option<String> {
    let ext = HSTRING::from(ext);
    let mut len = 0u32;
    // SAFETY: with no buffer, AssocQueryStringW only writes the length the answer needs,
    // terminator included, to `len`, which outlives the call; `ext` is a NUL-terminated string
    // that does too, and no extra string is passed.
    let sized =
        unsafe { AssocQueryStringW(ASSOCF_NONE, what, &ext, PCWSTR::null(), None, &mut len) };
    if sized.is_err() || len == 0 {
        return None;
    }
    let mut buf = vec![0u16; len as usize];
    // SAFETY: `buf` holds `len` UTF-16 units, as `len` tells the call, and both outlive it.
    let done = unsafe {
        AssocQueryStringW(
            ASSOCF_NONE,
            what,
            &ext,
            PCWSTR::null(),
            Some(PWSTR(buf.as_mut_ptr())),
            &mut len,
        )
    };
    if done.is_err() {
        return None;
    }
    let end = buf.iter().position(|&c| c == 0).unwrap_or(buf.len());
    let s = String::from_utf16_lossy(&buf[..end]);
    (!s.trim().is_empty()).then_some(s)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The installer's classes take the language's names, and their open verb its words; one it
    /// didn't make isn't made.
    #[test]
    fn the_installers_file_types_are_named_in_the_language() {
        let hive = Hive::test("name-types");
        let zip = hive.key(r"Classes\BeeZip.zip");
        CURRENT_USER
            .create(&zip)
            .unwrap()
            .set_string("", "ZIP archive")
            .unwrap();
        // As Tauri's installer writes it, in English.
        let open = format!(r"{zip}\shell\open");
        CURRENT_USER
            .create(&open)
            .unwrap()
            .set_string("", "Open with BeeZip")
            .unwrap();
        let named = name_types(&hive, "de");
        let after = CURRENT_USER.open(&zip).unwrap().get_string("");
        let verb = CURRENT_USER.open(&open).unwrap().get_string("");
        let gz = CURRENT_USER.open(hive.key(r"Classes\BeeZip.gz")).is_ok();
        crate::shell::classic::remove_tree(hive.base()).unwrap();
        assert_eq!(named.unwrap(), 1);
        assert!(!gz, "no class is made");
        assert_eq!(after.unwrap(), "ZIP-Archiv");
        assert_eq!(verb.unwrap(), "Mit BeeZip öffnen");
    }

    #[test]
    fn the_page_is_beezips_own_on_windows_11() {
        let store = format!(
            "ms-settings:defaultapps?registeredAUMID={}!BeeZip",
            store::FAMILY
        );
        assert_eq!(page_for(Some(26_100), true, false), store);
        assert_eq!(
            page_for(Some(22_000), false, true),
            "ms-settings:defaultapps?registeredAppUser=BeeZip"
        );
        assert_eq!(
            page_for(Some(26_100), false, false),
            "ms-settings:defaultapps"
        );
        assert_eq!(
            page_for(Some(19_045), true, true),
            "ms-settings:defaultapps"
        );
        assert_eq!(page_for(None, false, true), "ms-settings:defaultapps");
    }

    /// A test's hive has no registration; Windows' lookup answers for a type everyone has.
    #[test]
    fn this_windows_answers() {
        assert!(!registered(&Hive::test("associations")));
        let txt = lookup(".txt");
        assert!(txt.progid.is_some() || txt.exe.is_some(), "{txt:?}");
        let types = types(Some(Path::new(r"C:\nowhere\BeeZip.exe")));
        assert!(types.iter().any(|(ext, _)| ext == "zip"));
        if store::running() {
            return; // BEEZIP_STORE=1 in a debug run
        }
        assert!(
            types
                .iter()
                .all(|(_, (opener, _))| *opener != Opener::BeeZip),
            "{types:?}"
        );
    }
}
