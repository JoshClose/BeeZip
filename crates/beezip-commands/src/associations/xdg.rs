//! Linux (pre-1.0 item 9): `xdg-mime`, which asks the desktop the way its file manager does.
//! The deb and the rpm install BeeZip's desktop entry, [`DESKTOP_ID`]; an AppImage has none of
//! its own, so it never offers.

use std::collections::BTreeMap;
use std::path::PathBuf;
use std::process::{Command as Process, Stdio};

use super::{DESKTOP_ID, classify_linux};
use crate::commands::{AssociationsChooseOutput, Opener};
use crate::{CmdError, ErrorCode};

/// The folders desktop entries are in, in the XDG Base Directory order: the user's, then the
/// system's.
fn application_dirs() -> Vec<PathBuf> {
    let home = std::env::var_os("XDG_DATA_HOME")
        .map(PathBuf::from)
        .filter(|p| p.is_absolute())
        .or_else(|| dirs::home_dir().map(|h| h.join(".local/share")));
    let system = std::env::var("XDG_DATA_DIRS")
        .ok()
        .filter(|d| !d.trim().is_empty())
        .unwrap_or_else(|| "/usr/local/share:/usr/share".into());
    home.into_iter()
        .chain(
            system
                .split(':')
                .filter(|d| !d.is_empty())
                .map(PathBuf::from),
        )
        .map(|d| d.join("applications"))
        .collect()
}

/// The desktop entry with ID `id`, the first in [`application_dirs`].
fn find(id: &str) -> Option<PathBuf> {
    application_dirs()
        .into_iter()
        .map(|d| d.join(id))
        .find(|p| p.is_file())
}

/// BeeZip's own desktop entry, where desktops find it.
pub fn entry() -> Option<PathBuf> {
    find(DESKTOP_ID)
}

/// A key of a desktop entry's main group: `Name`, `MimeType`.
fn key(text: &str, name: &str) -> Option<String> {
    let mut main = false;
    for line in text.lines().map(str::trim) {
        if line.starts_with('[') {
            main = line == "[Desktop Entry]";
        } else if main
            && let Some((k, v)) = line.split_once('=')
            && k.trim() == name
        {
            return Some(v.trim().to_owned());
        }
    }
    None
}

/// Each type BeeZip opens here and what opens it, from one `xdg-mime query default` for each MIME
/// type, all started at once. Empty without `xdg-mime`.
pub fn types() -> Vec<(String, (Opener, Option<String>))> {
    let list = super::linux();
    let mut asked: BTreeMap<&str, Option<std::process::Child>> = BTreeMap::new();
    for (_, mime) in &list {
        asked.entry(mime).or_insert_with(|| {
            Process::new("xdg-mime")
                .args(["query", "default", mime])
                .stdin(Stdio::null())
                .stdout(Stdio::piped())
                .stderr(Stdio::null())
                .spawn()
                .ok()
        });
    }
    if asked.values().all(Option::is_none) {
        return Vec::new();
    }
    let mut names: BTreeMap<String, Option<String>> = BTreeMap::new();
    let answers: BTreeMap<&str, Option<String>> = asked
        .into_iter()
        .map(|(mime, child)| {
            let id = child
                .and_then(|c| c.wait_with_output().ok())
                .filter(|o| o.status.success())
                .map(|o| String::from_utf8_lossy(&o.stdout).trim().to_owned())
                .filter(|id| !id.is_empty());
            (mime, id)
        })
        .collect();
    list.iter()
        .map(|(a, mime)| {
            let id = answers.get(mime).cloned().flatten();
            let name = id.as_ref().and_then(|id| {
                names
                    .entry(id.clone())
                    .or_insert_with(|| {
                        find(id)
                            .and_then(|p| std::fs::read_to_string(p).ok())
                            .and_then(|t| key(&t, "Name"))
                    })
                    .clone()
            });
            (
                a.ext.clone(),
                classify_linux(id.as_deref(), name.as_deref()),
            )
        })
        .collect()
}

/// `xdg-mime default beezip.desktop` for every type BeeZip's desktop entry lists. The desktop
/// asks nothing: the welcome screen's card, or this command, is the person's say.
pub fn choose() -> Result<AssociationsChooseOutput, CmdError> {
    let entry = entry().ok_or_else(|| {
        CmdError::not_found(format!(
            "BeeZip's desktop entry, {DESKTOP_ID}, isn't installed: only the deb's or the rpm's \
             BeeZip can be the app for archives"
        ))
    })?;
    let text = std::fs::read_to_string(&entry)
        .map_err(|e| CmdError::new(ErrorCode::Io, format!("reading {}: {e}", entry.display())))?;
    let mut types: Vec<String> = key(&text, "MimeType")
        .unwrap_or_default()
        .split(';')
        .map(str::trim)
        .filter(|t| !t.is_empty())
        .map(str::to_owned)
        .collect();
    if types.is_empty() {
        types = super::linux()
            .iter()
            .map(|(_, m)| (*m).to_owned())
            .collect();
    }
    types.sort();
    types.dedup();
    let out = Process::new("xdg-mime")
        .arg("default")
        .arg(DESKTOP_ID)
        .args(&types)
        .stdin(Stdio::null())
        .output()
        .map_err(|e| {
            CmdError::new(
                ErrorCode::BackendUnavailable,
                format!("running xdg-mime: {e} (it's in the xdg-utils package)"),
            )
        })?;
    if !out.status.success() {
        let why = String::from_utf8_lossy(&out.stderr).trim().to_owned();
        return Ok(AssociationsChooseOutput {
            page: None,
            set: Vec::new(),
            problems: vec![if why.is_empty() {
                format!("xdg-mime default failed: {}", out.status)
            } else {
                format!("xdg-mime default failed: {why}")
            }],
        });
    }
    Ok(AssociationsChooseOutput {
        page: None,
        set: types,
        problems: Vec::new(),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn keys_come_from_the_main_group() {
        let text = "[Desktop Entry]\nName=BeeZip\nMimeType=application/zip;application/x-7z-compressed;\n\n[Desktop Action New]\nName=New archive\n";
        assert_eq!(key(text, "Name").as_deref(), Some("BeeZip"));
        assert_eq!(
            key(text, "MimeType").as_deref(),
            Some("application/zip;application/x-7z-compressed;")
        );
        assert_eq!(key("[Other]\nName=x\n", "Name"), None);
    }
}
