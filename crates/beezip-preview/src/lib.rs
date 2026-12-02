//! BeeZip's Explorer preview handler (docs/M16.md §3): a COM DLL that Windows' preview host
//! loads to list an archive's contents in the preview pane, through
//! `beezip_core::preview::summarize`. It serves two classes, the installer's
//! ([`beezip_menu::clsid::PREVIEW`]) and the Store package's ([`beezip_menu::clsid::STORE_PREVIEW`]).
//!
//! A stub until PR 2 (`m16-handler`): no class is served yet.
#![cfg(windows)]
#![allow(unsafe_code)]

use std::ffi::c_void;

use windows::Win32::Foundation::{CLASS_E_CLASSNOTAVAILABLE, E_POINTER, S_OK};
use windows_core::{GUID, HRESULT};

/// COM's entry point: a class factory for one of the preview's CLSIDs. None yet.
///
/// # Safety
/// COM's contract: `clsid` and `iid` point at GUIDs, and `out` is writable.
#[unsafe(no_mangle)]
pub unsafe extern "system" fn DllGetClassObject(
    clsid: *const GUID,
    iid: *const GUID,
    out: *mut *mut c_void,
) -> HRESULT {
    if clsid.is_null() || iid.is_null() || out.is_null() {
        return E_POINTER;
    }
    // SAFETY: `out` was checked non-null; COM passes a writable pointer.
    unsafe { out.write(std::ptr::null_mut()) };
    CLASS_E_CLASSNOTAVAILABLE
}

/// COM asks whether the DLL can go: always, while it serves nothing.
#[unsafe(no_mangle)]
pub extern "system" fn DllCanUnloadNow() -> HRESULT {
    S_OK
}
