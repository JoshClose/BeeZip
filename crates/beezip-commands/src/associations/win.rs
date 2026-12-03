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
use crate::commands::Opener;
use crate::shell::{Hive, install_dir, store, system};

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
