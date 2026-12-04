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

/// `BEEZIP_PROJFS=off|restart_needed|unsupported`: in a debug build, what [`status`] reports,
/// so the app's paths for a PC without ProjFS can be tried on one that has it. Release builds
/// ignore it.
pub const STATUS_ENV: &str = "BEEZIP_PROJFS";

/// `BEEZIP_PROJFS_ENABLE=on|restart_needed|declined`: in a debug build, what [`enable`] gives,
/// without running `dism` or asking Windows for permission. After `on`, [`status`] reports on
/// for the rest of the process. Release builds ignore it.
pub const ENABLE_ENV: &str = "BEEZIP_PROJFS_ENABLE";

/// `on` given by `BEEZIP_PROJFS_ENABLE` in this process.
static ENABLED_HERE: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

/// A debug build's override, from its variable's `value`: `None` in a release build,
/// whatever the variable says.
fn override_from<T>(
    debug: bool,
    value: Option<String>,
    parse: impl Fn(&str) -> Option<T>,
) -> Option<T> {
    if !debug {
        return None;
    }
    value.and_then(|v| parse(v.trim()))
}

fn env(var: &str) -> Option<String> {
    std::env::var(var).ok()
}

fn parse_status(v: &str) -> Option<ProjFs> {
    match v {
        "on" => Some(ProjFs::On),
        "off" => Some(ProjFs::Off),
        "restart_needed" => Some(ProjFs::RestartNeeded),
        "unsupported" => Some(ProjFs::Unsupported),
        _ => None,
    }
}

fn parse_enable(v: &str) -> Option<EnableOutcome> {
    match v {
        "on" => Some(EnableOutcome::On),
        "restart_needed" => Some(EnableOutcome::RestartNeeded),
        "declined" => Some(EnableOutcome::Declined),
        _ => None,
    }
}

pub(crate) fn status_now() -> Status {
    let debug = cfg!(debug_assertions);
    if debug && ENABLED_HERE.load(std::sync::atomic::Ordering::Relaxed) {
        return Status {
            projfs: ProjFs::On,
            detail: Some(format!("{ENABLE_ENV}=on, a debug build's stand-in")),
        };
    }
    if let Some(projfs) = override_from(debug, env(STATUS_ENV), parse_status) {
        return Status {
            projfs,
            detail: (projfs != ProjFs::On)
                .then(|| format!("{STATUS_ENV}, a debug build's stand-in")),
        };
    }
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
    let debug = cfg!(debug_assertions);
    if let Some(outcome) = override_from(debug, env(ENABLE_ENV), parse_enable) {
        if outcome == EnableOutcome::On {
            ENABLED_HERE.store(true, std::sync::atomic::Ordering::Relaxed);
        }
        return Ok(outcome);
    }
    // A state stood in for, and no outcome to give: never run the real dism behind it.
    if override_from(debug, env(STATUS_ENV), parse_status).is_some() {
        return Err(beezip_core::Error::invalid_args(format!(
            "{STATUS_ENV} stands in for ProjFS's state; set {ENABLE_ENV} to on, restart_needed \
             or declined to say what turning it on does"
        )));
    }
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

#[cfg(test)]
mod tests {
    use super::*;

    /// `BEEZIP_PROJFS` and `BEEZIP_PROJFS_ENABLE` count only in a debug build: a release build
    /// asks Windows, whatever they say.
    #[test]
    fn the_stand_ins_are_a_debug_builds_only() {
        let v = |s: &str| Some(s.to_owned());
        assert_eq!(override_from(false, v("off"), parse_status), None);
        assert_eq!(override_from(false, v("declined"), parse_enable), None);
        assert_eq!(
            override_from(true, v("off"), parse_status),
            Some(ProjFs::Off)
        );
        assert_eq!(
            override_from(true, v(" restart_needed "), parse_status),
            Some(ProjFs::RestartNeeded)
        );
        assert_eq!(
            override_from(true, v("unsupported"), parse_status),
            Some(ProjFs::Unsupported)
        );
        assert_eq!(override_from(true, v("bogus"), parse_status), None);
        assert_eq!(override_from(true, None, parse_status), None);
        assert_eq!(
            override_from(true, v("declined"), parse_enable),
            Some(EnableOutcome::Declined)
        );
        assert_eq!(
            override_from(true, v("on"), parse_enable),
            Some(EnableOutcome::On)
        );
        assert_eq!(override_from(true, v("off"), parse_enable), None);
    }
}
