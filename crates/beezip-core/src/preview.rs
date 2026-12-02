//! What Explorer's preview pane shows for an archive (docs/M16.md §3): a summary and the entries,
//! read within a time limit, with nobody to ask for a password and nothing written but spools.
//!
//! [`summarize`] opens the archive, lists it and reads what `info` would show. An archive inside
//! a compression layer (a `.tar.zst`, an `.iso.xz`) gets [`PreviewOptions::decode_limit`];
//! anything else [`PreviewOptions::limit`], a safety stop. Past the limit the summary holds what
//! was read so far, with [`Summary::complete`] false: a tar's entries up to there, nothing for
//! formats that list all or nothing.

use std::{
    path::Path,
    sync::atomic::{AtomicBool, Ordering},
    time::{Duration, Instant, SystemTime},
};

use crate::{
    CodecId, Ctx, Error, ErrorKind, FormatId, Limits, OpenOptions, OverwriteChoice, Progress,
    Result,
    format::{Encryption, Entry, EntryKind, bhive::BhiveReader},
};

/// How long a preview may read.
#[derive(Debug, Clone)]
pub struct PreviewOptions {
    /// For an archive inside a compression layer, where listing is decoding: 1 second.
    pub decode_limit: Duration,
    /// For everything else, a safety stop: 10 seconds.
    pub limit: Duration,
    /// The usual limits on what an archive may claim.
    pub limits: Limits,
}

impl Default for PreviewOptions {
    fn default() -> Self {
        Self {
            decode_limit: Duration::from_secs(1),
            limit: Duration::from_secs(10),
            limits: Limits::default(),
        }
    }
}

/// What one entry is, as the pane draws it.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum PreviewKind {
    File,
    Dir,
    /// A symbolic or hard link, and where it points.
    Link {
        target: String,
    },
    /// Devices, FIFOs and the like.
    Other,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PreviewEntry {
    /// `/`-separated, without a trailing `/`, exactly as the archive names it.
    pub path: String,
    pub kind: PreviewKind,
    /// Unpacked bytes, when the format says.
    pub size: Option<u64>,
}

/// A `.bhive` edited in place has earlier versions (docs/bhive.md §6.3).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Versions {
    pub count: u32,
    /// When the current one was written, when the file says.
    pub latest: Option<SystemTime>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Summary {
    pub format: FormatId,
    /// The compression layers around the archive, outermost first (a `.tar.zst`'s zstd).
    pub codecs: Vec<CodecId>,
    /// The entries' compression methods, e.g. `["Deflate"]`.
    pub methods: Vec<String>,
    /// In archive order.
    pub entries: Vec<PreviewEntry>,
    /// False when the time limit stopped the listing: `entries` is what was read by then.
    pub complete: bool,
    /// The names are encrypted (7z `-mhe`, RAR `-hp`, an encrypted `.bhive`): `entries` is empty.
    pub names_encrypted: bool,
    pub encryption: Encryption,
    pub solid: bool,
    /// The files' unpacked bytes, as far as the archive says.
    pub size: u64,
    /// The archive's bytes on disk, every part of a split one.
    pub packed: u64,
    /// How many files the archive is split across (1 when it isn't).
    pub volumes: usize,
    /// The archive's comment, with what would move the cursor or turn text around escaped
    /// ([`shown_line`]), lines joined by `\n`.
    pub comment: Option<String>,
    /// A `.bhive` with more than one version.
    pub versions: Option<Versions>,
    /// A `.bhive` that carries signatures. Nothing here checks them, so the pane never names a
    /// signer (docs/M16.md §8, decision 8).
    pub signed: bool,
}

/// Opens `path`, lists it and reads its summary. Fails with `Cancelled` once `cancel` is set,
/// and with the reader's error when the archive can't be read; a time limit is not an error.
pub fn summarize(path: &Path, opts: &PreviewOptions, cancel: &AtomicBool) -> Result<Summary> {
    let started = Instant::now();
    // Inside a compression layer, reading means decoding, and a format that needs seeking is
    // first decoded to a spool: the short limit, before opening, so a big `.iso.xz` never
    // spools gigabytes for a glance. A `.deb` or `.rpm` decodes its payload while opening, all
    // or nothing, and gets the safety stop.
    let layered = !crate::detect_path(path, &opts.limits)?.codecs().is_empty();
    let mut cx = PreviewCtx {
        cancel,
        deadline: started
            + if layered {
                opts.decode_limit
            } else {
                opts.limit
            },
    };
    let opened = match crate::open(path, &OpenOptions::new(opts.limits.clone()), &mut cx) {
        Ok(opened) => opened,
        // 7z `-mhe` and RAR `-hp` need the password to open at all; so does an encrypted
        // `.bhive`, or a key the preview doesn't have.
        Err(e) if is_locked(&e) && !cancel.load(Ordering::Relaxed) => {
            return locked(path, opts);
        }
        Err(e) if e.kind == ErrorKind::Cancelled && !cancel.load(Ordering::Relaxed) => {
            return Err(Error::limit(
                "opening it took longer than a preview may take",
            ));
        }
        Err(e) => return Err(cx.cancelled_or(e)),
    };
    let (format, codecs) = opened.detection.require_archive()?;
    let mut reader = opened.reader;
    let mut summary = Summary {
        format,
        codecs,
        methods: Vec::new(),
        entries: Vec::new(),
        complete: true,
        names_encrypted: false,
        encryption: Encryption::None,
        solid: false,
        size: 0,
        packed: opened.size,
        volumes: opened.detection.volumes.len().max(1),
        comment: None,
        versions: None,
        signed: false,
    };
    match reader.entries_partial(&mut cx) {
        Ok((entries, complete)) => {
            summary.complete = complete;
            summary.entries = entries.iter().map(preview_entry).collect();
            summary.size = entries
                .iter()
                .filter(|e| e.kind == EntryKind::File)
                .filter_map(|e| e.size)
                .sum();
        }
        Err(e) if is_locked(&e) => summary.names_encrypted = true,
        // The time limit, in a format that lists all or nothing: nothing to show but that.
        Err(e) if e.kind == ErrorKind::Cancelled && !cancel.load(Ordering::Relaxed) => {
            summary.complete = false;
        }
        Err(e) => return Err(cx.cancelled_or(e)),
    }
    if cancel.load(Ordering::Relaxed) {
        return Err(Error::cancelled());
    }
    // `info` reads from the index the listing built; a listing cut short would build it again.
    if summary.complete && !summary.names_encrypted {
        match reader.info(&mut cx) {
            Ok(info) => {
                summary.methods = info.methods.iter().map(|m| m.to_string()).collect();
                summary.encryption = info.encryption;
                summary.solid = info.solid;
                summary.volumes = info.volumes.max(1);
                summary.names_encrypted = info.encrypted_headers && summary.entries.is_empty();
                summary.comment = info
                    .comment
                    .filter(|c| !c.is_empty())
                    .map(|c| c.lines().map(shown_line).collect::<Vec<_>>().join("\n"));
            }
            Err(e) if is_locked(&e) => summary.names_encrypted = true,
            Err(e) if e.kind == ErrorKind::Cancelled => return Err(cx.cancelled_or(e)),
            // The listing worked; a summary without the extras is still worth showing.
            Err(_) => {}
        }
    }
    if summary.names_encrypted {
        summary.encryption = Encryption::All;
    }
    if let Some(bhive) = reader.as_any_mut().downcast_mut::<BhiveReader>() {
        summary.signed = bhive.signatures().is_signed();
        if let Ok(history) = bhive.history(&mut cx)
            && history.versions > 1
        {
            let latest = bhive
                .versions(&mut cx)
                .ok()
                .and_then(|v| v.into_iter().max_by_key(|v| v.number))
                .and_then(|v| v.written);
            summary.versions = Some(Versions {
                count: history.versions,
                latest,
            });
        }
    }
    Ok(summary)
}

/// One line of text from an archive, which nothing vouches for, made safe to show: control
/// characters (but tabs) and the characters that turn text around (U+202A–U+202E,
/// U+2066–U+2069) appear escaped (docs/bhive.md §6.2).
pub fn shown_line(line: &str) -> String {
    line.chars()
        .map(|ch| match ch {
            '\t' => ch.to_string(),
            '\u{202a}'..='\u{202e}' | '\u{2066}'..='\u{2069}' => ch.escape_unicode().to_string(),
            _ if ch.is_control() => ch.escape_default().to_string(),
            _ => ch.to_string(),
        })
        .collect()
}

/// Only a password or a key the preview never has would open it.
fn is_locked(e: &Error) -> bool {
    matches!(
        e.kind,
        ErrorKind::PasswordRequired | ErrorKind::WrongPassword | ErrorKind::KeyRequired
    )
}

/// The summary of an archive whose names are encrypted: what detection and the file say.
fn locked(path: &Path, opts: &PreviewOptions) -> Result<Summary> {
    let detection = crate::detect_path(path, &opts.limits)?;
    let (format, codecs) = detection.require_archive()?;
    let packed = detection
        .volumes
        .iter()
        .filter_map(|v| std::fs::metadata(v).ok())
        .map(|m| m.len())
        .sum();
    Ok(Summary {
        format,
        codecs,
        methods: Vec::new(),
        entries: Vec::new(),
        complete: true,
        names_encrypted: true,
        encryption: Encryption::All,
        solid: false,
        size: 0,
        packed,
        volumes: detection.volumes.len().max(1),
        comment: None,
        versions: None,
        signed: false,
    })
}

fn preview_entry(e: &Entry) -> PreviewEntry {
    let kind = match &e.kind {
        EntryKind::File => PreviewKind::File,
        EntryKind::Dir => PreviewKind::Dir,
        EntryKind::Symlink { target } | EntryKind::Hardlink { target } => PreviewKind::Link {
            target: target.clone(),
        },
        EntryKind::Other => PreviewKind::Other,
    };
    PreviewEntry {
        path: e.path.trim_end_matches('/').to_string(),
        size: if kind == PreviewKind::File {
            e.size
        } else {
            None
        },
        kind,
    }
}

/// The preview's [`Ctx`]: cancelled by the handler's flag or the deadline, nobody to ask.
struct PreviewCtx<'a> {
    cancel: &'a AtomicBool,
    deadline: Instant,
}

impl PreviewCtx<'_> {
    /// `Cancelled` when the handler gave up; the reader's own error otherwise. A deadline that
    /// passed while opening is the reader's `Cancelled` too: there's nothing to show.
    fn cancelled_or(&self, e: Error) -> Error {
        if self.cancel.load(Ordering::Relaxed) {
            Error::cancelled()
        } else {
            e
        }
    }
}

impl Ctx for PreviewCtx<'_> {
    fn is_cancelled(&self) -> bool {
        self.cancel.load(Ordering::Relaxed) || Instant::now() >= self.deadline
    }

    fn progress(&mut self, _p: &Progress) {}

    fn warn(&mut self, _message: String) {}

    fn password(&mut self, _entry: Option<&str>, _attempt: u32) -> Result<String> {
        Err(Error::new(
            ErrorKind::PasswordRequired,
            "a preview never asks for a password",
        ))
    }

    fn overwrite(&mut self, _existing: &Path) -> Result<OverwriteChoice> {
        Err(Error::new(ErrorKind::Conflict, "a preview writes nothing"))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_line_is_shown_safely() {
        assert_eq!(shown_line("a\tb é"), "a\tb é");
        assert_eq!(shown_line("\u{1b}[2J\r"), "\\u{1b}[2J\\r");
        assert_eq!(shown_line("x\u{202e}y"), "x\\u{202e}y");
    }

    #[test]
    fn a_preview_never_asks() {
        let cancel = AtomicBool::new(false);
        let mut cx = PreviewCtx {
            cancel: &cancel,
            deadline: Instant::now() + Duration::from_secs(60),
        };
        assert!(!cx.is_cancelled());
        assert_eq!(
            cx.password(None, 0).map_err(|e| e.kind),
            Err(ErrorKind::PasswordRequired)
        );
        cancel.store(true, Ordering::Relaxed);
        assert!(cx.is_cancelled());
        let past = PreviewCtx {
            cancel: &AtomicBool::new(false),
            deadline: Instant::now(),
        };
        assert!(past.is_cancelled());
    }
}
