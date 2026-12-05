//! What the DLL reads from `HKCU\Software\BeeZip\Shell` (docs/M4.md §5.4), the mirror of
//! `config.toml`'s `[shell]` that `shell.install` and `settings.set` write. The DLL never parses
//! TOML. The key is read once for each object Explorer makes, which is once per menu, so a change
//! applies on the next right-click.
//!
//! Where archives are open as folders comes from Windows instead ([`open_roots`]), by path only:
//! nothing here looks at the disk.

use std::path::PathBuf;

use beezip_menu::Item;
use windows::Win32::Storage::Packaging::Appx::GetCurrentPackageFamilyName;
use windows::Win32::System::Com::CoTaskMemFree;
use windows::Win32::UI::Shell::{FOLDERID_LocalAppData, KF_FLAG_DEFAULT, SHGetKnownFolderPath};
use windows_core::PWSTR;

/// The key under `HKEY_CURRENT_USER`.
pub const KEY: &str = r"Software\BeeZip\Shell";

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Settings {
    /// `App`: the `BeeZip.exe` that `Invoke` starts.
    pub app: Option<PathBuf>,
    /// `Hidden`: the items left out.
    pub hidden: Vec<Item>,
    /// `Log`: append every call to `%TEMP%\BeeZip\shell.log` (`log.rs`).
    pub log: bool,
    /// `Panic`, read in debug builds only: the method that panics on purpose (`tests/com.rs`).
    pub panic_in: Option<String>,
    /// Where archives are open as folders, for "Close" (docs/M18.md §4): not from the key, but
    /// from [`open_roots`], which the class factory calls for the copy it serves.
    pub open_roots: Vec<String>,
    /// `Language`, `[desktop] language` (docs/M19.md §4), resolved as the app resolves it: the
    /// system's display language when it is absent or `system`.
    pub language: &'static str,
}

impl Settings {
    pub fn menu(&self) -> beezip_menu::Settings {
        beezip_menu::Settings {
            hidden: self.hidden.clone(),
            open_roots: self.open_roots.clone(),
            language: self.language.to_owned(),
        }
    }
}

/// `beezip_mount::ROOT_ENV`: in a debug build, the folder root instead of the real ones, as the
/// app's and the CLI's debug builds take it, so `tests/com.rs` never needs the real root.
const OPEN_ROOT_ENV: &str = "BEEZIP_OPEN_ROOT";

/// Where this person's archives are open as folders (docs/M18.md §3.1):
/// `%LOCALAPPDATA%\BeeZip\Open`, and for the Microsoft Store package's menu (`store`) also where
/// Windows keeps that folder in the package's `LocalCache` (S8). The Store's surrogate runs with
/// the package's identity, so its family comes from Windows. A debug build takes
/// `BEEZIP_OPEN_ROOT` instead, when it is set. Two cheap calls, no disk.
pub fn open_roots(store: bool) -> Vec<String> {
    if cfg!(debug_assertions)
        && let Some(root) = std::env::var_os(OPEN_ROOT_ENV).filter(|r| !r.is_empty())
    {
        return vec![root.to_string_lossy().into_owned()];
    }
    let Some(local) = local_app_data() else {
        return Vec::new();
    };
    let family = if store { package_family() } else { None };
    beezip_menu::open_roots(&local, family.as_deref())
}

/// `%LOCALAPPDATA%`, as Windows knows it (beezip-mount asks the same, through `dirs`).
fn local_app_data() -> Option<String> {
    // SAFETY: a known folder's ID; the path comes back CoTaskMemAlloc'd, read here and freed once.
    unsafe {
        let path = SHGetKnownFolderPath(&FOLDERID_LocalAppData, KF_FLAG_DEFAULT, None).ok()?;
        let text = path.to_string().ok();
        CoTaskMemFree(Some(path.0.cast_const().cast()));
        text
    }
}

/// This process's package family, when it has a package identity.
fn package_family() -> Option<String> {
    let mut buf = vec![0u16; 256];
    let mut len = buf.len() as u32;
    // SAFETY: `len` is the buffer's length in u16s, and the call writes at most that many.
    let err = unsafe { GetCurrentPackageFamilyName(&mut len, Some(PWSTR(buf.as_mut_ptr()))) };
    if err.is_err() || len == 0 {
        return None; // APPMODEL_ERROR_NO_PACKAGE: no identity
    }
    let n = (len as usize - 1).min(buf.len());
    Some(String::from_utf16_lossy(&buf[..n]))
}

/// The key to read. Debug builds take `BEEZIP_SHELL_KEY` instead, so tests never touch the real
/// one.
pub fn key_path() -> String {
    if cfg!(debug_assertions)
        && let Ok(key) = std::env::var("BEEZIP_SHELL_KEY")
        && !key.is_empty()
    {
        return key;
    }
    KEY.to_owned()
}

/// The settings now. A missing key or value is the default: everything shown, no log.
pub fn read() -> Settings {
    let Ok(key) = windows_registry::CURRENT_USER.open(key_path()) else {
        crate::log::set(false);
        return Settings {
            language: beezip_i18n::resolve(beezip_i18n::SYSTEM),
            ..Settings::default()
        };
    };
    let settings = Settings {
        app: key
            .get_string("App")
            .ok()
            .filter(|s| !s.is_empty())
            .map(PathBuf::from),
        hidden: key
            .get_multi_string("Hidden")
            .unwrap_or_default()
            .iter()
            .filter_map(|id| Item::from_id(id))
            .collect(),
        log: key.get_u32("Log").is_ok_and(|v| v != 0),
        panic_in: if cfg!(debug_assertions) {
            key.get_string("Panic").ok().filter(|s| !s.is_empty())
        } else {
            None
        },
        open_roots: Vec::new(),
        language: beezip_i18n::resolve(
            &key.get_string("Language")
                .unwrap_or_else(|_| beezip_i18n::SYSTEM.to_owned()),
        ),
    };
    crate::log::set(settings.log);
    settings
}
