//! The switch (docs/M16.md §4.2, decision 9): `Preview`, a DWORD under the settings mirror
//! `HKCU\Software\BeeZip\Shell` that `shell install` and `settings.set` write. 1 or absent is on,
//! 0 is off. Only the Store class honours it: the package's declaration can't be taken back, so
//! "off" there is a line in the pane. For the installer's class, "off" means its keys are gone.
//!
//! And the pane's language (docs/M19.md §4): `Language`, `[desktop] language` as the settings
//! have it, `system` or a tag.

use windows::Win32::Foundation::ERROR_SUCCESS;
use windows::Win32::System::Registry::{
    HKEY_CURRENT_USER, RRF_RT_REG_DWORD, RRF_RT_REG_SZ, RegGetValueW,
};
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

/// The language to show: `Language` resolved as the app resolves it, the system's display
/// language when it is absent or `system`. One `RegGetValueW`, at `Initialize`.
pub fn language() -> &'static str {
    let key = HSTRING::from(key_path());
    let mut buf = [0u16; 64];
    let mut size = size_of_val(&buf) as u32;
    // SAFETY: `buf` is writable for `size` bytes, as the call is told; RRF_RT_REG_SZ lets only a
    // string be written, NUL-terminated within that size.
    let rc = unsafe {
        RegGetValueW(
            HKEY_CURRENT_USER,
            &key,
            w!("Language"),
            RRF_RT_REG_SZ,
            None,
            Some(buf.as_mut_ptr().cast()),
            Some(&mut size),
        )
    };
    let setting = if rc == ERROR_SUCCESS {
        let end = buf.iter().position(|&c| c == 0).unwrap_or(buf.len());
        String::from_utf16_lossy(&buf[..end])
    } else {
        beezip_i18n::SYSTEM.to_owned()
    };
    beezip_i18n::resolve(&setting)
}
