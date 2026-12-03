//! The state file beside each folder, `Open\.state\<name>.json` (docs/M18.md §3.2). It is written
//! before the folder is made and removed after the folder is gone, so every folder BeeZip makes
//! has one: cleanup only ever removes folders a state file names.

use std::path::PathBuf;

use serde::{Deserialize, Serialize};

/// The state file format this build writes and reads.
pub const STATE_VERSION: u32 = 1;

/// How a folder shows its archive.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(feature = "wire", derive(schemars::JsonSchema, ts_rs::TS))]
#[serde(rename_all = "snake_case")]
pub enum FolderMode {
    /// Through ProjFS: each file is decoded when a program first reads it, by the folder's
    /// background process.
    Projfs,
    /// An extracted copy, made when ProjFS is off (§3.3). No process serves it.
    Extracted,
}

/// What the folder leaves out of the archive (§3.4).
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Serialize, Deserialize)]
#[cfg_attr(feature = "wire", derive(schemars::JsonSchema, ts_rs::TS))]
pub struct LeftOut {
    /// Names Windows can't hold as they are, once made safe as extraction makes them, that
    /// clash with another's: one differing only in case, or a file where a folder is.
    pub names: u64,
    /// Symbolic links: left out in 1.0. Hard links show their target's data, as extraction
    /// copies it.
    pub links: u64,
    /// Entries extraction refuses: paths climbing out with `..`, absolute paths.
    pub unsafe_paths: u64,
}

impl LeftOut {
    pub fn total(&self) -> u64 {
        self.names + self.links + self.unsafe_paths
    }
}

/// `Open\.state\<name>.json`.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct State {
    /// [`STATE_VERSION`].
    pub version: u32,
    /// The folder's name in the root, and the state file's: `photos-2026`, `photos-2026 (2)`.
    pub name: String,
    /// The archive, absolute; the first part of a volume set.
    pub archive: PathBuf,
    /// The folder where it really is. For the Store copy that may be in the package's own
    /// folder rather than under the root (§2, S8); it is what BeeZip opens in Explorer.
    pub folder: PathBuf,
    pub mode: FolderMode,
    /// A random id, 32 hex digits: the close event's ([`crate::close_event`]) and the ProjFS
    /// instance's.
    pub id: String,
    /// The background process (`projfs`), or the process extracting the copy (`extracted`,
    /// until `ready`).
    pub pid: u32,
    /// When the folder was opened, RFC 3339 UTC.
    pub started: String,
    /// The folder shows the whole archive: the provider has started, or the copy is complete.
    /// A folder that never got there is removed by cleanup once its process has gone.
    pub ready: bool,
    pub left_out: LeftOut,
    /// What the person has added, as the background process last counted it (at most once a
    /// second); for an extracted copy, what was there when it was last listed.
    #[serde(default)]
    pub added: crate::Added,
}

impl State {
    /// The file's text: pretty JSON, a final newline.
    pub fn to_json(&self) -> String {
        let mut text = serde_json::to_string_pretty(self).unwrap_or_default();
        text.push('\n');
        text
    }

    /// Reads a state file's text. Another version, or anything but a state, is an error.
    ///
    /// # Errors
    /// The reason, for a log.
    pub fn parse(text: &str) -> Result<Self, String> {
        let value: serde_json::Value =
            serde_json::from_str(text).map_err(|e| format!("it isn't JSON: {e}"))?;
        match value.get("version").and_then(serde_json::Value::as_u64) {
            Some(v) if v == u64::from(STATE_VERSION) => {}
            Some(v) => {
                return Err(format!(
                    "it is version {v}, and this BeeZip reads version {STATE_VERSION}"
                ));
            }
            None => return Err("it has no version".into()),
        }
        serde_json::from_value(value).map_err(|e| format!("it isn't a folder's state: {e}"))
    }
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    fn state() -> State {
        State {
            version: STATE_VERSION,
            name: "photos-2026".into(),
            archive: PathBuf::from(r"C:\Users\me\Downloads\photos-2026.zip"),
            folder: PathBuf::from(r"C:\Users\me\AppData\Local\BeeZip\Open\photos-2026"),
            mode: FolderMode::Projfs,
            id: "0123456789abcdef0123456789abcdef".into(),
            pid: 4242,
            started: "2026-12-03T10:00:00Z".into(),
            ready: true,
            left_out: LeftOut {
                names: 1,
                links: 978,
                unsafe_paths: 0,
            },
            added: crate::Added::default(),
        }
    }

    #[test]
    fn a_state_round_trips() {
        let s = state();
        let text = s.to_json();
        assert!(text.ends_with("}\n"));
        assert_eq!(State::parse(&text).unwrap(), s);
        let v: serde_json::Value = serde_json::from_str(&text).unwrap();
        assert_eq!(v["mode"], "projfs");
        assert_eq!(v["left_out"]["unsafe_paths"], 0);
        assert_eq!(s.left_out.total(), 979);
    }

    #[test]
    fn another_version_or_shape_is_refused() {
        let mut v = serde_json::to_value(state()).unwrap();
        v["version"] = 2.into();
        assert!(
            State::parse(&v.to_string())
                .unwrap_err()
                .contains("version 2")
        );
        assert!(State::parse("{}").unwrap_err().contains("no version"));
        assert!(State::parse("not json").unwrap_err().contains("isn't JSON"));
        assert!(
            State::parse(r#"{"version":1,"name":"x"}"#)
                .unwrap_err()
                .contains("isn't a folder's state")
        );
    }
}
