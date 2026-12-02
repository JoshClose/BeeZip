//! BeeZip's Explorer preview handler (docs/M16.md §3): a COM DLL that Windows' preview host
//! loads to list an archive's contents in the preview pane, through
//! `beezip_core::preview::summarize`. It never runs inside Explorer, never extracts, writes or
//! goes online, and never asks for a password.
//!
//! - **One class factory serves both classes,** the installer's ([`beezip_menu::clsid::PREVIEW`])
//!   and the Store package's ([`beezip_menu::clsid::STORE_PREVIEW`]). The object knows which it
//!   is: only the Store's honours the `Preview` switch ([`settings`]).
//! - **The handler** ([`handler`]) takes the item's path and makes a window ([`pane`]) whose
//!   reading thread ([`worker`]) lists the archive within beezip-core's time limits, lowered to
//!   low integrity in a medium host ([`contain`]).
//! - **The host stays up:** every COM method and window procedure runs in a guard ([`guard`]),
//!   which turns a panic into `E_UNEXPECTED`.
//!
//! Like `beezip-shell`, it allows unsafe code: the exports, COM's pointers and the Win32 calls,
//! each with a `SAFETY:` comment.
#![cfg(windows)]
#![allow(unsafe_code)]

mod contain;
mod guard;
mod handler;
mod item;
mod model;
mod pane;
mod settings;
mod strings;
mod tree;
mod win;
mod worker;

use std::ffi::c_void;

use beezip_menu::clsid;
use windows::Win32::Foundation::{
    CLASS_E_CLASSNOTAVAILABLE, CLASS_E_NOAGGREGATION, E_POINTER, S_FALSE, S_OK,
};
use windows::Win32::System::Com::{IClassFactory, IClassFactory_Impl};
use windows::Win32::UI::Shell::IPreviewHandler;
use windows_core::{BOOL, GUID, HRESULT, IUnknown, Interface, Ref, Result, implement};

use crate::guard::{Live, guard, guard_hr};
use crate::handler::{Class, Handler};

impl Class {
    fn from_clsid(clsid: u128) -> Option<Self> {
        match clsid {
            clsid::PREVIEW => Some(Self::Installer),
            clsid::STORE_PREVIEW => Some(Self::Store),
            _ => None,
        }
    }
}

#[implement(IClassFactory)]
struct Factory {
    class: Class,
    _live: Live,
}

impl IClassFactory_Impl for Factory_Impl {
    fn CreateInstance(
        &self,
        outer: Ref<IUnknown>,
        iid: *const GUID,
        out: *mut *mut c_void,
    ) -> Result<()> {
        guard(|| {
            if out.is_null() || iid.is_null() {
                return Err(E_POINTER.into());
            }
            // SAFETY: `out` is non-null, and COM's contract makes it writable.
            unsafe { out.write(std::ptr::null_mut()) };
            if !outer.is_null() {
                return Err(CLASS_E_NOAGGREGATION.into());
            }
            let handler: IPreviewHandler = Handler::new(self.class).into();
            // SAFETY: `iid` and `out` were checked above; `query` writes `out` only on success.
            unsafe { handler.query(iid, out) }.ok()
        })
    }

    fn LockServer(&self, lock: BOOL) -> Result<()> {
        guard::lock_server(lock.as_bool());
        Ok(())
    }
}

/// COM's entry point: a class factory for one of the preview's two classes.
///
/// # Safety
/// COM's contract: `clsid` and `iid` point at GUIDs, and `out` is writable.
#[unsafe(no_mangle)]
pub unsafe extern "system" fn DllGetClassObject(
    clsid: *const GUID,
    iid: *const GUID,
    out: *mut *mut c_void,
) -> HRESULT {
    guard_hr(|| {
        if clsid.is_null() || iid.is_null() || out.is_null() {
            return E_POINTER;
        }
        // SAFETY: all three were checked non-null; COM passes valid pointers.
        let clsid = unsafe {
            out.write(std::ptr::null_mut());
            clsid.read()
        };
        let Some(class) = Class::from_clsid(clsid.to_u128()) else {
            return CLASS_E_CLASSNOTAVAILABLE;
        };
        let factory: IClassFactory = Factory {
            class,
            _live: Live::new(),
        }
        .into();
        // SAFETY: as above; `query` writes `out` only on success.
        unsafe { factory.query(iid, out) }
    })
}

/// COM asks whether the DLL can go: only once no object or reading thread is alive and no
/// client holds a lock.
#[unsafe(no_mangle)]
pub extern "system" fn DllCanUnloadNow() -> HRESULT {
    if guard::can_unload() { S_OK } else { S_FALSE }
}
