//! Explorer registration (docs/M4.md §5, docs/M16.md §4), behind `shell.status`,
//! `shell.install` and `shell.uninstall`, and `settings.set` when `[shell]` changes:
//! - [`classic`]: the classic menu's HKCU keys, with or without the cascade;
//! - [`preview`]: the preview pane's handler, and the file types it's on;
//! - [`mirror`]: `HKCU\Software\BeeZip\Shell`, the settings the DLLs read;
//! - [`package`]: the Windows 11 menu's sparse package, through `PackageManager`;
//! - [`files`]: DLLs an upgrade or uninstall left behind, which Explorer may still hold;
//! - [`store`]: the Microsoft Store package's identity (docs/M12.md);
//! - [`system`]: the Windows build and Developer Mode.
//!
//! Windows only, and safe Rust (windows-registry, and windows' WinRT projection) but for one
//! call, `SHChangeNotify`. Every key goes through one [`Hive`], so tests write under a key of
//! their own and never touch the real menu; a test's hive has no package at all.

#[cfg(windows)]
pub(crate) mod classic;
#[cfg(windows)]
pub(crate) mod files;
#[cfg(windows)]
pub(crate) mod mirror;
#[cfg(windows)]
pub(crate) mod package;
#[cfg(windows)]
pub(crate) mod preview;
pub mod store;
#[cfg(windows)]
pub(crate) mod system;

use std::path::{Path, PathBuf};

use crate::{CmdError, ErrorCode};

/// The key under `HKEY_CURRENT_USER` that stands for `Software`: the real one, or a test's.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Hive {
    base: String,
}

impl Hive {
    /// The real registry: `HKCU\Software\Classes\…`, `HKCU\Software\BeeZip\Shell`. Debug
    /// builds take `BEEZIP_SHELL_BASE` instead, so the CLI's tests can't change the menu of a
    /// developer who has BeeZip installed.
    pub fn real() -> Self {
        let base = std::env::var("BEEZIP_SHELL_BASE")
            .ok()
            .filter(|b| cfg!(debug_assertions) && !b.is_empty());
        Self {
            base: base.unwrap_or_else(|| "Software".into()),
        }
    }

    /// `HKCU\Software\BeeZip-test-<pid>-<name>`, for one test. The caller deletes it.
    #[cfg(test)]
    pub fn test(name: &str) -> Self {
        Self {
            base: format!(r"Software\BeeZip-test-{}-{name}", std::process::id()),
        }
    }

    /// Whether this is the registry Explorer reads: not a test's, nor a debug build's
    /// `BEEZIP_SHELL_BASE`.
    pub fn is_real(&self) -> bool {
        self.base == "Software"
    }

    /// The package's name, `BeeZip`, for the real registry only. Packages have no test base, so
    /// a test's hive, and a debug build's `BEEZIP_SHELL_BASE`, never find or change one.
    pub fn package_name(&self) -> Option<&'static str> {
        self.is_real().then_some("BeeZip")
    }

    /// `rest` under the base: `Classes\CLSID\{…}`.
    pub fn key(&self, rest: &str) -> String {
        format!(r"{}\{rest}", self.base)
    }

    #[cfg(all(test, windows))]
    pub fn base(&self) -> &str {
        &self.base
    }
}

/// Every publisher BeeZip's package has had, which is the subject of the certificate that signed
/// it: the development certificate's, then each production one (docs/M6.md §9.2). Packages are
/// looked up under each, so `shell.status` and `shell.install` find and replace a registration
/// made by an older install. `cargo xtask dist` refuses to sign a package whose publisher isn't
/// here. The production one is Azure Artifact Signing's certificate profile for Close Consulting,
/// Inc, whose subject stays the same when Azure renews the certificate.
pub const PUBLISHERS: &[&str] = &[
    "CN=BeeZip Dev",
    r#"CN="Close Consulting, Inc", O="Close Consulting, Inc", L=Buffalo, S=Minnesota, C=US"#,
];

/// The signed package's name in the install folder, from `cargo xtask dist` when it signs.
pub const MSIX: &str = "beezip-sparse.msix";
/// The folder in the install folder holding the unsigned package's `AppxManifest.xml` and logos.
pub const SPARSE: &str = "sparse";

/// The same path, ignoring case and a trailing separator, as Windows does.
pub fn same_path(a: &Path, b: &Path) -> bool {
    let norm = |p: &Path| {
        p.to_string_lossy()
            .trim_end_matches(['\\', '/'])
            .replace('/', "\\")
            .to_lowercase()
    };
    norm(a) == norm(b)
}

/// The CLI's and the app's install folder: `<dir>` for `<dir>\bin\beezip.exe` and for
/// `<dir>\BeeZip.exe`.
pub fn install_dir() -> Option<PathBuf> {
    let exe = std::env::current_exe().ok()?;
    let dir = exe.parent()?;
    let bin = dir
        .file_name()
        .is_some_and(|n| n.eq_ignore_ascii_case("bin"));
    Some(if bin { dir.parent()? } else { dir }.to_path_buf())
}

/// The DLLs `shell.install` registers. Each is staged under a new name for each version
/// (docs/M4.md §5.6), so an upgrade never has to replace a file that Explorer or the preview
/// host has loaded.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Dll {
    /// The menu's, which Explorer loads.
    Menu,
    /// The preview pane's, which Windows' preview host loads (docs/M16.md §3).
    Preview,
}

impl Dll {
    /// Cargo's name for it, without `.dll`.
    pub const fn stem(self) -> &'static str {
        match self {
            Self::Menu => "beezip_shell",
            Self::Preview => "beezip_preview",
        }
    }

    /// Its name in an install folder for `version`: `beezip_shell_1.0.0.dll`.
    pub fn staged(self, version: &str) -> String {
        format!("{}_{version}.dll", self.stem())
    }

    /// Whether `name` is a staged copy of it: `beezip_preview_1.0.0.dll` from the installer,
    /// `beezip_preview_<n>.dll` from `xtask shell`.
    fn is_staged(self, name: &str) -> bool {
        let lower = name.to_ascii_lowercase();
        lower.starts_with(&format!("{}_", self.stem())) && lower.ends_with(".dll")
    }
}

/// Whether `name` is a staged DLL of either kind: `beezip_shell_0.1.0.dll`,
/// `beezip_preview_1.0.0.dll`. Cargo's own `beezip_shell.dll` and `beezip_preview.dll` aren't,
/// so clean-up never deletes a build's output.
pub fn is_dll_name(name: &str) -> bool {
    [Dll::Menu, Dll::Preview].iter().any(|d| d.is_staged(name))
}

/// That DLL in an install folder: this version's, or else the newest staged one. In a
/// development build's folder, cargo's own (`beezip_shell.dll`).
pub fn default_dll(dir: &Path, which: Dll) -> Option<PathBuf> {
    let own = dir.join(which.staged(env!("CARGO_PKG_VERSION")));
    if own.is_file() {
        return Some(own);
    }
    std::fs::read_dir(dir)
        .ok()?
        .filter_map(Result::ok)
        .filter(|e| which.is_staged(&e.file_name().to_string_lossy()))
        .filter_map(|e| Some((e.metadata().ok()?.modified().ok()?, e.path())))
        .max()
        .map(|(_, p)| p)
        .or_else(|| Some(dir.join(format!("{}.dll", which.stem()))).filter(|p| p.is_file()))
}

/// After `settings.set` changed `[shell]`: the mirror follows, and so do the classic menu's
/// verbs when the cascade changed, or the items without the cascade, and the file types' preview
/// keys when the preview's class is registered (docs/M16.md §4.1). Nothing happens when the menu
/// isn't installed, except in the Store copy, whose package always has its menu and preview:
/// there the mirror is written, into the package's private hive, where its DLLs read it
/// (docs/M12.md §3.2, docs/M16.md §4.2). Returns what it did.
#[cfg(windows)]
pub fn follow(hive: &Hive, shell: &crate::config::ShellConfig) -> Result<Vec<String>, CmdError> {
    if store::running() {
        mirror::set_shell(hive, &shell.items.hidden(), shell.cascade, shell.preview)?;
        return Ok(Vec::new());
    }
    let Some(before) = mirror::read(hive) else {
        return Ok(Vec::new());
    };
    let hidden = shell.items.hidden();
    mirror::set_shell(hive, &hidden, shell.cascade, shell.preview)?;
    let mut actions = Vec::new();
    if preview::read(hive).is_some_and(|k| k.class) {
        actions.extend(if shell.preview {
            preview::cover(hive)?
        } else {
            preview::uncover(hive)?
        });
    }
    let Some(keys) = classic::read(hive) else {
        return Ok(actions);
    };
    let verbs_change = keys.cascade != shell.cascade || (!shell.cascade && before.hidden != hidden);
    match keys.dll.or(before.dll) {
        Some(dll) if verbs_change => {
            actions.extend(classic::register(hive, &dll, shell.cascade, &hidden)?);
        }
        _ => {}
    }
    Ok(actions)
}

#[cfg(not(windows))]
pub fn follow(_: &Hive, _: &crate::config::ShellConfig) -> Result<Vec<String>, CmdError> {
    Ok(Vec::new())
}

/// After `shell.install`, or `settings.set` changed `[desktop] language` (docs/M19.md §4): the
/// mirror's `Language`, which the menu's and the preview's DLLs resolve as the app does, when the
/// menu is installed or in the Store copy, whose package always has its menu; and Explorer's
/// Type column and open verb for the installer's file types, in the language that resolves to
/// now.
#[cfg(windows)]
pub fn follow_language(hive: &Hive, language: &str) -> Result<(), CmdError> {
    if store::running() || mirror::read(hive).is_some() {
        mirror::set_language(hive, language)?;
    }
    crate::associations::name_types(hive, beezip_i18n::resolve(language))?;
    Ok(())
}

#[cfg(not(windows))]
pub fn follow_language(_: &Hive, _: &str) -> Result<(), CmdError> {
    Ok(())
}

/// A registry error, with what was being done.
#[cfg(windows)]
pub(crate) fn reg_error(doing: &str, e: &windows_result::Error) -> CmdError {
    CmdError::new(ErrorCode::Io, format!("{doing}: {}", e.message()))
        .with_details(serde_json::json!({ "hresult": format!("{:#010x}", e.code().0) }))
}

/// The `shell.*` commands that change the system, on anything but Windows.
#[cfg(not(windows))]
pub(crate) fn unsupported() -> CmdError {
    CmdError::new(
        ErrorCode::UnsupportedOperation,
        "Explorer's menu is only on Windows",
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn dll_names() {
        assert!(is_dll_name("beezip_shell_0.1.0.dll"));
        assert!(is_dll_name("BEEZIP_SHELL_17.DLL"));
        assert!(is_dll_name("beezip_preview_1.0.0.dll"));
        assert!(!is_dll_name("beezip_shell.dll"));
        assert!(!is_dll_name("beezip_preview.dll"));
        assert!(!is_dll_name("beezip_shell_0.1.0.pdb"));
        assert!(!is_dll_name("other.dll"));
        assert_eq!(Dll::Preview.staged("1.0.0"), "beezip_preview_1.0.0.dll");
        assert!(!Dll::Menu.is_staged("beezip_preview_1.0.0.dll"));
    }

    #[test]
    fn the_newest_dll_is_the_default() {
        let dir = tempfile::tempdir().unwrap();
        assert_eq!(default_dll(dir.path(), Dll::Menu), None);
        let cargo = dir.path().join("beezip_shell.dll");
        std::fs::write(&cargo, "").unwrap();
        assert_eq!(default_dll(dir.path(), Dll::Menu), Some(cargo));
        let old = dir.path().join("beezip_shell_0.0.9.dll");
        std::fs::write(&old, "").unwrap();
        assert_eq!(default_dll(dir.path(), Dll::Menu), Some(old));
        let own = dir
            .path()
            .join(format!("beezip_shell_{}.dll", env!("CARGO_PKG_VERSION")));
        std::fs::write(&own, "").unwrap();
        assert_eq!(default_dll(dir.path(), Dll::Menu), Some(own));
        // Each kind finds its own.
        assert_eq!(default_dll(dir.path(), Dll::Preview), None);
        let preview = dir.path().join(Dll::Preview.staged("0.0.9"));
        std::fs::write(&preview, "").unwrap();
        assert_eq!(default_dll(dir.path(), Dll::Preview), Some(preview));
    }
}
