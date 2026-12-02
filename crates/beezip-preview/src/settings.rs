//! The switch (docs/M16.md §4.2, decision 9): `Preview`, a DWORD under the settings mirror
//! `HKCU\Software\BeeZip\Shell` that `shell install` and `settings.set` write. 1 or absent is on,
//! 0 is off. Only the Store class honours it: the package's declaration can't be taken back, so
//! "off" there is a line in the pane. For the installer's class, "off" means its keys are gone.

use windows::Win32::Foundation::ERROR_SUCCESS;
use windows::Win32::System::Registry::{HKEY_CURRENT_USER, RRF_RT_REG_DWORD, RegGetValueW};
use windows_core::{HSTRING, w};

/// The key under `HKEY_CURRENT_USER`, the menu's (crates/beezip-shell/src/settings.rs).
pub const KEY: &str = r"Software\BeeZip\Shell";

/// The key to read. Debug builds take `BEEZIP_SHELL_KEY` instead, as the menu's DLL does, so
/// tests never touch the real one.
pub fn key_path() -> String {
    if cfg!(debug_assertions)
        && let Ok(key) = std::env::var("BEEZIP_SHELL_KEY")
        && !key.is_empty()
    {
        return key;
    }
    KEY.to_owned()
}

/// Whether previews are on: one `RegGetValueW`, at `Initialize`.
pub fn preview_on() -> bool {
    let key = HSTRING::from(key_path());
    let mut value = 0u32;
    let mut size = size_of::<u32>() as u32;
    // SAFETY: `value` is a writable DWORD and `size` says so; RRF_RT_REG_DWORD lets nothing
    // else be written.
    let rc = unsafe {
        RegGetValueW(
            HKEY_CURRENT_USER,
            &key,
            w!("Preview"),
            RRF_RT_REG_DWORD,
            None,
            Some((&raw mut value).cast()),
            Some(&mut size),
        )
    };
    rc != ERROR_SUCCESS || value != 0
}
