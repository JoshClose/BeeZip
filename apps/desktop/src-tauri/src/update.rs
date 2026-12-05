//! Updates (docs/M6.md §8.2, §9.4): tauri-plugin-updater, driven from here only; the page has no
//! updater permission of its own.
//!
//! - **Checking:** the main window's page asks at startup, and BeeZip asks GitHub at most once a
//!   day, when `[updates] check` is on (the default). About's "Check for updates" always asks.
//!   The release found is remembered with the time, so a restart within the day still shows it.
//!   A build without the updater's public key never checks: development builds, and installers
//!   built before `packaging/updater.pub` exists.
//! - **Installing,** only on a click: the installer is downloaded and its signature checked, then
//!   BeeZip waits for running jobs to finish, then the plugin runs `on_before_exit` (which cancels
//!   whatever started meanwhile and waits for its partial files to go, as quitting does), starts
//!   the installer with `/P /UPDATE /R` and exits the process at once: `RunEvent::Exit` never
//!   comes.
//! - **The signature** must carry the release's version (`requireSignedVersion`), so neither a
//!   signature made for another version nor a downgrade installs. Older versions aren't offered.
//! - **A portable copy** (Windows: no `uninstall.exe` beside `BeeZip.exe`, as with the release's
//!   zip) never installs one: the installer would put a second BeeZip beside it. It looks up the
//!   zip's entry in `latest.json` ([`target`]), and the banner links to the new zip instead.
//! - **The Store copy** (docs/M12.md §3.3) never checks or installs: the Microsoft Store updates
//!   it. Its install folder is read-only, and it has no installer beside it either.
//! - **By architecture** (docs/M20.md §3.2): each build asks for its own architecture's entry,
//!   `windows-x86_64-…` or `windows-aarch64-…`. An x64 copy on a PC with an ARM processor runs
//!   emulated, and Explorer there can't load its menu or preview pane, so it asks for the ARM64
//!   build's entry instead: an installed copy installs the ARM64 installer over itself, and a
//!   portable copy's banner links to the ARM64 zip. The folder and the settings stay.

use std::{
    path::{Path, PathBuf},
    sync::Mutex,
    time::{Duration, SystemTime, UNIX_EPOCH},
};

use beezip_commands::Engine;
use serde::{Deserialize, Serialize};
use tauri::{AppHandle, Manager, State, ipc::Channel};
use tauri_plugin_updater::{Update, UpdaterExt};

/// How often BeeZip asks GitHub on its own.
pub const CHECK_EVERY: Duration = Duration::from_secs(24 * 60 * 60);

/// Where the last check is remembered, in BeeZip's local data folder.
const STATE_FILE: &str = "update-check.json";

/// An architecture as `latest.json`'s keys name it, which are Tauri's updater's names.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Arch {
    X86_64,
    Aarch64,
}

impl Arch {
    /// This program's.
    pub const BUILT: Self = if cfg!(target_arch = "aarch64") {
        Self::Aarch64
    } else {
        Self::X86_64
    };

    fn key(self) -> &'static str {
        match self {
            Self::X86_64 => "x86_64",
            Self::Aarch64 => "aarch64",
        }
    }
}

/// The portable zip's entry in `latest.json` for `arch` (xtask's `dist::portable::key`).
pub fn portable_key(arch: Arch) -> String {
    format!("windows-{}-portable", arch.key())
}

/// The installer's entry in `latest.json` for `arch` (xtask's `dist::nsis_key`), which Tauri's
/// updater looks up itself in a copy built for `arch`.
pub fn nsis_key(arch: Arch) -> String {
    format!("windows-{}-nsis", arch.key())
}

/// The entry of `latest.json` this copy asks for, when it isn't the one Tauri's updater looks up
/// itself (`windows-<built>-nsis`, then `windows-<built>`): a portable copy asks for the zip's,
/// and a copy built for x64 on an ARM64 PC (`native`) for the ARM64 build's (docs/M20.md §3.2).
pub fn target(built: Arch, native: Option<Arch>, portable: bool) -> Option<String> {
    let arch = match native {
        Some(Arch::Aarch64) => Arch::Aarch64,
        _ => built,
    };
    if portable {
        Some(portable_key(arch))
    } else if arch != built {
        Some(nsis_key(arch))
    } else {
        None
    }
}

/// The PC's own architecture. An x64 program on an ARM64 PC runs emulated and is told it's on
/// x64 (`GetNativeSystemInfo` says so too); only `IsWow64Process2` names the real machine.
#[cfg(windows)]
#[allow(unsafe_code)] // IsWow64Process2
pub fn native() -> Option<Arch> {
    use windows::Win32::System::{
        SystemInformation::{
            IMAGE_FILE_MACHINE, IMAGE_FILE_MACHINE_AMD64, IMAGE_FILE_MACHINE_ARM64,
        },
        Threading::{GetCurrentProcess, IsWow64Process2},
    };
    let mut process = IMAGE_FILE_MACHINE::default();
    let mut machine = IMAGE_FILE_MACHINE::default();
    // SAFETY: both pointers are to locals that outlive the call.
    unsafe { IsWow64Process2(GetCurrentProcess(), &mut process, Some(&mut machine)) }.ok()?;
    match machine {
        IMAGE_FILE_MACHINE_ARM64 => Some(Arch::Aarch64),
        IMAGE_FILE_MACHINE_AMD64 => Some(Arch::X86_64),
        _ => None,
    }
}

/// Elsewhere each bundle is built for its own machine, and asks for its own entry.
#[cfg(not(windows))]
pub fn native() -> Option<Arch> {
    None
}

/// What Tauri's NSIS installer puts beside `BeeZip.exe`, and nothing else does.
const UNINSTALLER: &str = "uninstall.exe";

/// Whether the program at `exe` was installed: the installer's uninstaller is beside it.
pub fn installed_at(exe: &Path) -> bool {
    exe.parent().is_some_and(|d| d.join(UNINSTALLER).is_file())
}

/// Whether this copy is a portable one: on Windows, one that wasn't installed. Elsewhere each
/// bundle updates itself (the AppImage, deb, rpm and app). The Store copy isn't one.
fn portable() -> bool {
    cfg!(windows) && !store() && !std::env::current_exe().is_ok_and(|exe| installed_at(&exe))
}

/// Whether this is the Store copy, which the Microsoft Store updates.
fn store() -> bool {
    beezip_commands::shell::store::running()
}

/// Why the Store copy never looks for updates.
fn store_updates(app: &AppHandle) -> String {
    crate::words(app).get("update-store")
}

/// The update found, until it's installed.
#[derive(Default)]
pub struct Updates(Mutex<Option<Update>>);

/// What a check found.
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(tag = "status", rename_all = "snake_case")]
pub enum Checked {
    /// Nothing was asked: `reason` says why.
    Off { reason: String },
    /// This is the newest version.
    UpToDate { version: String },
    /// A newer version.
    Available {
        version: String,
        current: String,
        /// The release's page on GitHub.
        notes_url: String,
        /// The new zip, for a portable copy, which doesn't install updates: the banner links to
        /// it.
        #[serde(skip_serializing_if = "Option::is_none")]
        download_url: Option<String>,
    },
}

/// How an install is going, for the banner.
#[derive(Debug, Clone, Serialize)]
#[serde(tag = "stage", rename_all = "snake_case")]
pub enum Progress {
    Downloading {
        done: u64,
        total: Option<u64>,
    },
    /// Downloaded and checked; jobs are still running.
    Waiting {
        jobs: usize,
    },
    /// The installer starts and BeeZip closes.
    Installing,
}

/// The last automatic check, as `update-check.json` keeps it.
#[derive(Debug, Default, Serialize, Deserialize)]
struct Remembered {
    /// Seconds since 1970.
    checked: u64,
    /// The release manifest found then, if it was an update.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    release: Option<serde_json::Value>,
}

/// The updater's public key in this build's config, if it has one.
fn has_key(app: &AppHandle) -> bool {
    app.config()
        .plugins
        .0
        .get("updater")
        .and_then(|u| u.get("pubkey"))
        .and_then(|k| k.as_str())
        .is_some_and(|k| !k.trim().is_empty())
}

fn state_path(app: &AppHandle) -> Option<PathBuf> {
    app.path()
        .app_local_data_dir()
        .ok()
        .map(|d| d.join(STATE_FILE))
}

fn now() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map_or(0, |d| d.as_secs())
}

/// Whether an automatic check is due: never checked, a day gone, or a clock that went back.
pub fn due(last: u64, now: u64) -> bool {
    last == 0 || now < last || now - last >= CHECK_EVERY.as_secs()
}

/// The release's page: its notes.
pub fn notes_url(version: &str) -> String {
    format!("https://github.com/JoshClose/BeeZip/releases/tag/v{version}")
}

fn available(update: &Update, portable: bool) -> Checked {
    Checked::Available {
        version: update.version.clone(),
        current: update.current_version.clone(),
        notes_url: notes_url(&update.version),
        download_url: portable.then(|| update.download_url.to_string()),
    }
}

/// The updater, whose `on_before_exit` does what quitting does. It looks up [`target`]'s entry
/// when there is one: a portable copy's zip, or an x64 copy's move to ARM64.
fn updater(app: &AppHandle, portable: bool) -> Result<tauri_plugin_updater::Updater, String> {
    let handle = app.clone();
    let mut builder = app.updater_builder().on_before_exit(move || {
        crate::cancel_and_wait(&handle);
        handle.cleanup_before_exit();
    });
    if let Some(key) = target(Arch::BUILT, native(), portable) {
        builder = builder.target(key);
    }
    builder.build().map_err(|e| e.to_string())
}

/// Checks for an update. `force` (About's button) asks GitHub whatever the setting and the day;
/// otherwise BeeZip asks at most once a day, and only when `[updates] check` is on.
#[tauri::command]
pub async fn cmd_update_check(
    app: AppHandle,
    updates: State<'_, Updates>,
    force: bool,
) -> Result<Checked, String> {
    let version = app.package_info().version.to_string();
    if store() {
        return Ok(Checked::Off {
            reason: store_updates(&app),
        });
    }
    if !has_key(&app) {
        return Ok(Checked::Off {
            reason: crate::words(&app).get("update-not-built"),
        });
    }
    let enabled = app
        .state::<Engine>()
        .config()
        .as_ref()
        .as_ref()
        .map_or(true, |c| c.updates.check);
    if !force && !enabled {
        return Ok(Checked::Off {
            reason: crate::words(&app).get("update-off"),
        });
    }
    let portable = portable();
    let updater = updater(&app, portable)?;
    let path = state_path(&app);
    let remembered: Remembered = path
        .as_ref()
        .and_then(|p| std::fs::read(p).ok())
        .and_then(|b| serde_json::from_slice(&b).ok())
        .unwrap_or_default();
    let found = if force || due(remembered.checked, now()) {
        let found = updater.check().await.map_err(|e| e.to_string())?;
        let keep = Remembered {
            checked: now(),
            release: found.as_ref().map(|u| u.raw_json.clone()),
        };
        if let Some(p) = &path {
            let _ = std::fs::create_dir_all(p.parent().unwrap_or(p));
            let _ = std::fs::write(p, serde_json::to_vec(&keep).unwrap_or_default());
        }
        found
    } else {
        // Checked today: the release found then, if it's still newer than this version. Its
        // manifest isn't trusted: the installer's signature must still carry its version.
        match remembered.release {
            Some(raw) => updater.restore_update(raw).ok().flatten(),
            None => None,
        }
    };
    let answer = found
        .as_ref()
        .map_or(Checked::UpToDate { version }, |u| available(u, portable));
    *updates.0.lock().unwrap_or_else(|e| e.into_inner()) = found;
    Ok(answer)
}

/// Downloads the update found, checks its signature, waits for running jobs to finish, then
/// installs it: BeeZip exits and the installer restarts it. Returns only on failure.
#[tauri::command]
pub async fn cmd_update_install(
    app: AppHandle,
    updates: State<'_, Updates>,
    on_progress: Channel<Progress>,
) -> Result<(), String> {
    if store() {
        return Err(store_updates(&app));
    }
    if portable() {
        return Err(crate::words(&app).get("update-portable"));
    }
    let Some(update) = updates.0.lock().unwrap_or_else(|e| e.into_inner()).clone() else {
        return Err(crate::words(&app).get("update-none"));
    };
    let mut done = 0u64;
    let bytes = update
        .download(
            |chunk, total| {
                done += chunk as u64;
                let _ = on_progress.send(Progress::Downloading { done, total });
            },
            || {},
        )
        .await
        .map_err(|e| failed(&app, "update-download-failed", &update.version, &e))?;
    // Jobs the user started run to the end. `on_before_exit` cancels any that start after this.
    let waiting = app.clone();
    let progress = on_progress.clone();
    tauri::async_runtime::spawn_blocking(move || {
        loop {
            let jobs = waiting.state::<Engine>().jobs().len();
            if jobs == 0 {
                break;
            }
            let _ = progress.send(Progress::Waiting { jobs });
            std::thread::sleep(Duration::from_millis(250));
        }
    })
    .await
    .map_err(|e| e.to_string())?;
    let _ = on_progress.send(Progress::Installing);
    // The updater that found it gave it `on_before_exit`.
    update
        .install(bytes)
        .map_err(|e| failed(&app, "update-install-failed", &update.version, &e))
}

/// An update that failed: `id`'s sentence, with the version and the updater's own message.
fn failed(app: &AppHandle, id: &str, version: &str, e: &impl std::fmt::Display) -> String {
    crate::words(app).format(
        id,
        &[("version", version.into()), ("error", e.to_string().into())],
    )
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    #[test]
    fn checks_at_most_once_a_day() {
        let day = CHECK_EVERY.as_secs();
        assert!(due(0, 1_000), "never checked");
        assert!(!due(1_000, 1_000 + day - 1));
        assert!(due(1_000, 1_000 + day));
        assert!(due(5_000, 1_000), "the clock went back");
    }

    #[test]
    fn answers_serialise_as_the_page_reads_them() {
        let a = Checked::Available {
            version: "0.1.1".into(),
            current: "0.1.0".into(),
            notes_url: notes_url("0.1.1"),
            download_url: None,
        };
        assert_eq!(
            serde_json::to_value(&a).unwrap(),
            serde_json::json!({
                "status": "available",
                "version": "0.1.1",
                "current": "0.1.0",
                "notes_url": "https://github.com/JoshClose/BeeZip/releases/tag/v0.1.1"
            })
        );
        let zip = "https://github.com/JoshClose/BeeZip/releases/download/v0.1.1/BeeZip_0.1.1_x64-portable.zip";
        let portable = Checked::Available {
            version: "0.1.1".into(),
            current: "0.1.0".into(),
            notes_url: notes_url("0.1.1"),
            download_url: Some(zip.into()),
        };
        assert_eq!(
            serde_json::to_value(&portable).unwrap()["download_url"],
            zip
        );
        let p = Progress::Downloading {
            done: 5,
            total: Some(10),
        };
        assert_eq!(
            serde_json::to_value(&p).unwrap(),
            serde_json::json!({ "stage": "downloading", "done": 5, "total": 10 })
        );
    }

    /// Each build asks for its own architecture's entry, and an x64 copy on an ARM64 PC for the
    /// ARM64 build's (docs/M20.md §3.2), as xtask's `dist` names them in `latest.json`.
    #[test]
    fn each_copy_asks_for_its_architectures_entry() {
        use Arch::{Aarch64, X86_64};
        // Installed: Tauri's own lookup (windows-<arch>-nsis), unless the PC is ARM64 and the
        // copy x64.
        assert_eq!(target(X86_64, Some(X86_64), false), None);
        assert_eq!(target(Aarch64, Some(Aarch64), false), None);
        assert_eq!(
            target(X86_64, Some(Aarch64), false).as_deref(),
            Some("windows-aarch64-nsis")
        );
        // Portable: always the zip's.
        assert_eq!(
            target(X86_64, Some(X86_64), true).as_deref(),
            Some("windows-x86_64-portable")
        );
        assert_eq!(
            target(Aarch64, Some(Aarch64), true).as_deref(),
            Some("windows-aarch64-portable")
        );
        assert_eq!(
            target(X86_64, Some(Aarch64), true).as_deref(),
            Some("windows-aarch64-portable")
        );
        // A machine it can't tell: its own build's.
        assert_eq!(target(X86_64, None, false), None);
        assert_eq!(
            target(X86_64, None, true).as_deref(),
            Some("windows-x86_64-portable")
        );
        assert_eq!(nsis_key(X86_64), "windows-x86_64-nsis");
    }

    /// The machine is the one this test runs on: an ARM64 build runs only on ARM64, and an x64
    /// build on x64 or, emulated, on ARM64, which `PROCESSOR_ARCHITECTURE` hides from it.
    #[cfg(windows)]
    #[test]
    fn the_machine_is_found() {
        let machine = native().expect("IsWow64Process2 names the machine");
        if cfg!(target_arch = "aarch64") {
            assert_eq!(machine, Arch::Aarch64);
        } else {
            assert!(
                machine == Arch::X86_64 || machine == Arch::Aarch64,
                "{machine:?}"
            );
        }
        // CI's runners: the windows job is x64, windows-arm64 builds for ARM64.
        if std::env::var("PROCESSOR_ARCHITECTURE").as_deref() == Ok("ARM64") {
            assert_eq!(machine, Arch::Aarch64);
        }
        assert_eq!(
            Arch::BUILT,
            if cfg!(target_arch = "aarch64") {
                Arch::Aarch64
            } else {
                Arch::X86_64
            }
        );
    }

    #[test]
    fn an_installed_copy_has_the_installers_uninstaller_beside_it() {
        let dir = tempfile::tempdir().unwrap();
        let exe = dir.path().join("BeeZip.exe");
        assert!(!installed_at(&exe), "the zip's copy, or a build");
        std::fs::write(dir.path().join(UNINSTALLER), b"").unwrap();
        assert!(installed_at(&exe));
    }
}
