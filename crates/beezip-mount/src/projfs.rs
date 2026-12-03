//! Whether Windows' Projected File System is on here, and turning it on (docs/M18.md §3.3, S1,
//! S2). It is the `Client-ProjFS` optional feature, off by default: `ProjectedFSLib.dll` and the
//! `PrjFlt` minifilter. Without it, a folder is an extracted copy instead.

use beezip_core::Result;
use serde::{Deserialize, Serialize};

#[cfg(not(windows))]
use crate::unavailable;

/// ProjFS on this PC.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(feature = "wire", derive(schemars::JsonSchema, ts_rs::TS))]
#[serde(rename_all = "snake_case")]
pub enum ProjFs {
    /// It is on: archives open as folders.
    On,
    /// The optional feature is off; [`enable`] turns it on (Windows asks for permission once).
    Off,
    /// It was turned on, and works once Windows restarts. Until then, folders are copies.
    RestartNeeded,
    /// This Windows has none (before Windows 10 1809), or this isn't Windows.
    Unsupported,
}

/// What [`status`] found.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Status {
    pub projfs: ProjFs,
    /// Why it isn't on, for a log: the DLL didn't load, the `PrjFlt` service isn't running.
    pub detail: Option<String>,
}

/// What turning ProjFS on did.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(feature = "wire", derive(schemars::JsonSchema, ts_rs::TS))]
#[serde(rename_all = "snake_case")]
pub enum EnableOutcome {
    /// It is on now: no restart was needed (S1).
    On,
    /// `dism` turned it on and asks for a restart (exit 3010). Until then, folders are copies.
    RestartNeeded,
    /// The person said no to Windows' permission prompt. Folders are copies.
    Declined,
}

/// Whether ProjFS is on: `ProjectedFSLib.dll` loads from System32 and the `PrjFlt` service
/// runs (S2). Nothing is changed.
///
/// # Errors
/// None today; the `Result` leaves room for a check that can fail.
pub fn status() -> Result<Status> {
    Ok(status_now())
}

pub(crate) fn status_now() -> Status {
    #[cfg(windows)]
    {
        use crate::win::{prj, sys};
        if sys::windows_build() < 17763 {
            return Status {
                projfs: ProjFs::Unsupported,
                detail: Some("Windows 10 1809 or later has it".into()),
            };
        }
        let dll = prj::load();
        let service = sys::prjflt_running();
        match (&dll, service) {
            (Ok(_), Ok(true)) => Status {
                projfs: ProjFs::On,
                detail: None,
            },
            // The DLL isn't there: the optional feature is off.
            (Err(prj::LoadError::Dll(126)), _) => Status {
                projfs: ProjFs::Off,
                detail: dll.err().map(|e| e.to_string()),
            },
            (Err(e), _) => Status {
                projfs: ProjFs::Off,
                detail: Some(e.to_string()),
            },
            // Turned on, and its filter not running yet: Windows wants a restart.
            (Ok(_), Ok(false)) => Status {
                projfs: ProjFs::RestartNeeded,
                detail: Some("the PrjFlt service isn't running".into()),
            },
            (Ok(_), Err(code)) => Status {
                projfs: ProjFs::RestartNeeded,
                detail: Some(format!(
                    "the PrjFlt service isn't there: {}",
                    sys::win32_text(code)
                )),
            },
        }
    }
    #[cfg(not(windows))]
    Status {
        projfs: ProjFs::Unsupported,
        detail: Some("archives open as folders only on Windows".into()),
    }
}

/// Turns ProjFS on: `dism.exe /Online /Enable-Feature /FeatureName:Client-ProjFS /NoRestart
/// /Quiet`, elevated, so Windows asks for permission once (§3.3). It takes a few seconds. A
/// refusal is [`EnableOutcome::Declined`]; `dism`'s 3010 is [`EnableOutcome::RestartNeeded`].
///
/// # Errors
/// When `dism` fails for another reason; off Windows.
pub fn enable() -> Result<EnableOutcome> {
    #[cfg(windows)]
    {
        if status_now().projfs == ProjFs::On {
            return Ok(EnableOutcome::On);
        }
        crate::win::sys::enable()
    }
    #[cfg(not(windows))]
    Err(unavailable("Turning ProjFS on"))
}
