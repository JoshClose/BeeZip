//! Whether Windows' Projected File System is on here, and turning it on (docs/M18.md §3.3, S1,
//! S2). It is the `Client-ProjFS` optional feature, off by default: `ProjectedFSLib.dll` and the
//! `PrjFlt` minifilter. Without it, a folder is an extracted copy instead.

use beezip_core::Result;
use serde::{Deserialize, Serialize};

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
/// exists and runs (S2). Nothing is changed.
///
/// # Errors
/// Not built yet.
pub fn status() -> Result<Status> {
    if !cfg!(windows) {
        return Ok(Status {
            projfs: ProjFs::Unsupported,
            detail: Some("archives open as folders only on Windows".into()),
        });
    }
    Err(unavailable("Checking for ProjFS"))
}

/// Turns ProjFS on: `dism.exe /Online /Enable-Feature /FeatureName:Client-ProjFS /NoRestart
/// /Quiet`, elevated, so Windows asks for permission once (§3.3). It takes a few seconds.
///
/// # Errors
/// When `dism` fails for another reason than a restart; off Windows. Not built yet.
pub fn enable() -> Result<EnableOutcome> {
    Err(unavailable("Turning ProjFS on"))
}
