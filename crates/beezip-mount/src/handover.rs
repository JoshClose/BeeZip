//! What the process that opens a folder and the folder's background process say to each other
//! (docs/M18.md §3.2, §3.7). The opener starts `beezip.exe mount --background ARCHIVE` with its
//! stdin and stdout as pipes, writes one [`WayIn`] line to its stdin and reads one [`Report`]
//! line from its stdout. A way in never goes on a command line, where other programs can read
//! it, and the background process keeps it in memory only.

use std::fmt;

use base64::{Engine as _, engine::general_purpose::STANDARD};
use beezip_core::{Error, ErrorKind, Result, format::bhive::crypt::SlotSecret};
use serde::{Deserialize, Serialize};
use zeroize::Zeroizing;

use crate::OpenFolder;

/// What opened an encrypted archive where the folder was asked for: the background process
/// opens it again with this, asking nobody and touching no device. Empty for an archive that
/// isn't encrypted.
#[derive(Clone, Default)]
pub struct WayIn {
    /// A password or recovery key: a zip's, 7z's or RAR's password, or one of a `.bhive`'s.
    pub password: Option<Zeroizing<String>>,
    /// The secrets that opened a `.bhive`'s slots, as `Ctx::keep_secret` is given them: with
    /// them a key, a device or Argon2 isn't needed again.
    pub kept: Vec<Kept>,
}

/// The secret that opened one slot of an encrypted `.bhive`.
#[derive(Clone)]
pub struct Kept {
    /// The slot's `SlotView::kept_id`.
    pub slot: [u8; 32],
    pub secret: SlotSecret,
}

impl fmt::Debug for WayIn {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("WayIn")
            .field("password", &self.password.as_ref().map(|_| "***"))
            .field("kept", &self.kept.len())
            .finish()
    }
}

impl fmt::Debug for Kept {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("Kept")
            .field("secret", &self.secret)
            .finish_non_exhaustive()
    }
}

/// The line as JSON: `{"password":…,"kept":[{"slot":"<64 hex digits>","shared":"<base64>"}]}`,
/// or `"extracted"` in place of `"shared"`.
#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Line {
    #[serde(default)]
    password: Option<String>,
    #[serde(default)]
    kept: Vec<KeptLine>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct KeptLine {
    slot: String,
    #[serde(default)]
    shared: Option<String>,
    #[serde(default)]
    extracted: Option<String>,
}

impl WayIn {
    pub fn is_empty(&self) -> bool {
        self.password.is_none() && self.kept.is_empty()
    }

    /// The secret kept for `slot`, a `SlotView::kept_id`.
    pub fn secret_for(&self, slot: &[u8; 32]) -> Option<SlotSecret> {
        self.kept
            .iter()
            .find(|k| &k.slot == slot)
            .map(|k| k.secret.clone())
    }

    /// The line for the background process's stdin, `\n` included. Wiped when dropped.
    pub fn to_line(&self) -> Zeroizing<String> {
        // Room for everything up front, so the string never moves and leaves a copy behind.
        let room = 64
            + self.password.as_ref().map_or(0, |p| p.len() * 6)
            + self
                .kept
                .iter()
                .map(|k| 128 + secret_bytes(&k.secret).len() * 2)
                .sum::<usize>();
        let mut line = Zeroizing::new(String::with_capacity(room));
        line.push('{');
        if let Some(p) = &self.password {
            let quoted = Zeroizing::new(serde_json::to_string(p.as_str()).unwrap_or_default());
            line.push_str("\"password\":");
            line.push_str(&quoted);
            line.push(',');
        }
        line.push_str("\"kept\":[");
        for (i, k) in self.kept.iter().enumerate() {
            if i > 0 {
                line.push(',');
            }
            let (name, bytes) = match &k.secret {
                SlotSecret::Shared(b) => ("shared", &b[..]),
                SlotSecret::Extracted(b) => ("extracted", &b[..]),
            };
            let encoded = Zeroizing::new(STANDARD.encode(bytes));
            line.push_str("{\"slot\":\"");
            for byte in k.slot {
                line.push_str(&format!("{byte:02x}"));
            }
            line.push_str("\",\"");
            line.push_str(name);
            line.push_str("\":\"");
            line.push_str(&encoded);
            line.push_str("\"}");
        }
        line.push_str("]}\n");
        line
    }

    /// Reads the line [`WayIn::to_line`] wrote, with or without its `\n`.
    ///
    /// # Errors
    /// `InvalidArgs` for anything else.
    pub fn parse(line: &str) -> Result<Self> {
        let bad = |why: String| Error::invalid_args(format!("the way in handed over: {why}"));
        let parsed: Line = serde_json::from_str(line.trim_end()).map_err(|e| bad(e.to_string()))?;
        let password = parsed.password.map(Zeroizing::new);
        let mut kept = Vec::with_capacity(parsed.kept.len());
        for k in parsed.kept {
            let slot = hex32(&k.slot).ok_or_else(|| bad("a slot isn't 64 hex digits".into()))?;
            let decode = |text: String| {
                let text = Zeroizing::new(text);
                STANDARD
                    .decode(text.as_bytes())
                    .map(Zeroizing::new)
                    .map_err(|e| bad(format!("a secret isn't base64: {e}")))
            };
            let secret = match (k.shared, k.extracted) {
                (Some(s), None) => SlotSecret::Shared(decode(s)?),
                (None, Some(s)) => {
                    let bytes = decode(s)?;
                    let mut prk = Zeroizing::new([0u8; 32]);
                    if bytes.len() != prk.len() {
                        return Err(bad("an extracted secret isn't 32 bytes".into()));
                    }
                    prk.copy_from_slice(&bytes);
                    SlotSecret::Extracted(prk)
                }
                _ => return Err(bad("a slot needs one secret, shared or extracted".into())),
            };
            kept.push(Kept { slot, secret });
        }
        Ok(Self { password, kept })
    }
}

fn secret_bytes(secret: &SlotSecret) -> &[u8] {
    match secret {
        SlotSecret::Shared(b) => b,
        SlotSecret::Extracted(b) => &b[..],
    }
}

fn hex32(text: &str) -> Option<[u8; 32]> {
    if text.len() != 64 || !text.is_ascii() {
        return None;
    }
    let mut out = [0u8; 32];
    for (i, byte) in out.iter_mut().enumerate() {
        *byte = u8::from_str_radix(&text[2 * i..2 * i + 2], 16).ok()?;
    }
    Some(out)
}

/// What the background process says on its stdout, once, as one line: its folder is there, or
/// why it isn't. It says nothing more; a front end follows the folder through its state file.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Report {
    Ready(OpenFolder),
    Failed(Error),
}

/// The line as JSON: `{"ready":{…}}` or `{"failed":{"kind":"WrongPassword","message":"…"}}`.
#[derive(Serialize, Deserialize)]
#[serde(rename_all = "snake_case", deny_unknown_fields)]
enum ReportLine {
    Ready(OpenFolder),
    Failed { kind: String, message: String },
}

impl Report {
    /// The line for the background process's stdout, `\n` included.
    pub fn to_line(&self) -> String {
        let line = match self {
            Self::Ready(folder) => ReportLine::Ready(folder.clone()),
            Self::Failed(e) => ReportLine::Failed {
                kind: kind_name(e.kind).to_owned(),
                message: e.message.clone(),
            },
        };
        let mut text = serde_json::to_string(&line).unwrap_or_default();
        text.push('\n');
        text
    }

    /// Reads the line [`Report::to_line`] wrote. A kind this build doesn't know is `Io`.
    ///
    /// # Errors
    /// The reason, when it isn't a report.
    pub fn parse(line: &str) -> std::result::Result<Self, String> {
        match serde_json::from_str(line.trim_end()) {
            Ok(ReportLine::Ready(folder)) => Ok(Self::Ready(folder)),
            Ok(ReportLine::Failed { kind, message }) => Ok(Self::Failed(Error::new(
                kind_from(&kind).unwrap_or(ErrorKind::Io),
                message,
            ))),
            Err(e) => Err(format!("the background process's report: {e}")),
        }
    }
}

const KINDS: [ErrorKind; 14] = [
    ErrorKind::NotFound,
    ErrorKind::UnsupportedFormat,
    ErrorKind::UnsupportedOperation,
    ErrorKind::PasswordRequired,
    ErrorKind::WrongPassword,
    ErrorKind::KeyRequired,
    ErrorKind::Corrupt,
    ErrorKind::Unsafe,
    ErrorKind::Conflict,
    ErrorKind::LimitExceeded,
    ErrorKind::Cancelled,
    ErrorKind::Io,
    ErrorKind::InvalidArgs,
    ErrorKind::BackendUnavailable,
];

/// The kind's name, as `CmdError`'s code spells it.
const fn kind_name(kind: ErrorKind) -> &'static str {
    match kind {
        ErrorKind::NotFound => "NotFound",
        ErrorKind::UnsupportedFormat => "UnsupportedFormat",
        ErrorKind::UnsupportedOperation => "UnsupportedOperation",
        ErrorKind::PasswordRequired => "PasswordRequired",
        ErrorKind::WrongPassword => "WrongPassword",
        ErrorKind::KeyRequired => "KeyRequired",
        ErrorKind::Corrupt => "Corrupt",
        ErrorKind::Unsafe => "Unsafe",
        ErrorKind::Conflict => "Conflict",
        ErrorKind::LimitExceeded => "LimitExceeded",
        ErrorKind::Cancelled => "Cancelled",
        ErrorKind::Io => "Io",
        ErrorKind::InvalidArgs => "InvalidArgs",
        ErrorKind::BackendUnavailable => "BackendUnavailable",
    }
}

fn kind_from(name: &str) -> Option<ErrorKind> {
    KINDS.into_iter().find(|k| kind_name(*k) == name)
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use std::path::PathBuf;

    use super::*;
    use crate::{FolderMode, LeftOut};

    fn bytes(s: &SlotSecret) -> Vec<u8> {
        secret_bytes(s).to_vec()
    }

    #[test]
    fn a_way_in_round_trips() {
        let way = WayIn {
            password: Some(Zeroizing::new("p\"ä\\ss\n".to_owned())),
            kept: vec![
                Kept {
                    slot: [7; 32],
                    secret: SlotSecret::Shared(Zeroizing::new(vec![1, 2, 3])),
                },
                Kept {
                    slot: [0xab; 32],
                    secret: SlotSecret::Extracted(Zeroizing::new([9; 32])),
                },
            ],
        };
        let line = way.to_line();
        assert!(
            line.ends_with("]}\n") && line.matches('\n').count() == 1,
            "{}",
            *line
        );
        let back = WayIn::parse(&line).unwrap();
        assert_eq!(
            back.password.as_deref().map(String::as_str),
            Some("p\"ä\\ss\n")
        );
        assert_eq!(back.kept.len(), 2);
        assert_eq!(bytes(&back.secret_for(&[7; 32]).unwrap()), [1, 2, 3]);
        assert!(matches!(
            back.secret_for(&[0xab; 32]),
            Some(SlotSecret::Extracted(b)) if *b == [9; 32]
        ));
        assert!(back.secret_for(&[0; 32]).is_none());
        assert!(!format!("{back:?}").contains("ä"));

        let none = WayIn::default();
        assert!(none.is_empty());
        assert_eq!(*none.to_line(), "{\"kept\":[]}\n");
        assert!(WayIn::parse("{}").unwrap().is_empty());
    }

    #[test]
    fn a_bad_way_in_is_refused() {
        for line in [
            "",
            "{\"pass\":\"x\"}",
            "{\"kept\":[{\"slot\":\"00\",\"shared\":\"AA==\"}]}",
            &format!("{{\"kept\":[{{\"slot\":\"{}\"}}]}}", "0".repeat(64)),
            &format!(
                "{{\"kept\":[{{\"slot\":\"{}\",\"extracted\":\"AA==\"}}]}}",
                "0".repeat(64)
            ),
            &format!(
                "{{\"kept\":[{{\"slot\":\"{}\",\"shared\":\"!\"}}]}}",
                "0".repeat(64)
            ),
        ] {
            let e = WayIn::parse(line).unwrap_err();
            assert_eq!(e.kind, ErrorKind::InvalidArgs, "{line}");
        }
    }

    #[test]
    fn a_report_round_trips() {
        let folder = OpenFolder {
            name: "a".into(),
            path: PathBuf::from(r"C:\Users\me\AppData\Local\BeeZip\Open\a"),
            archive: PathBuf::from(r"C:\x\a.zip"),
            mode: FolderMode::Projfs,
            pid: Some(12),
            opened: "2026-12-03T10:00:00Z".into(),
            left_out: LeftOut::default(),
            added: None,
        };
        let ready = Report::Ready(folder);
        let line = ready.to_line();
        assert!(line.starts_with("{\"ready\":{") && line.ends_with("}\n"));
        assert_eq!(Report::parse(&line).unwrap(), ready);

        let failed = Report::Failed(Error::new(ErrorKind::WrongPassword, "wrong password"));
        assert_eq!(Report::parse(&failed.to_line()).unwrap(), failed);
        let unknown = Report::parse("{\"failed\":{\"kind\":\"Later\",\"message\":\"m\"}}").unwrap();
        assert_eq!(unknown, Report::Failed(Error::new(ErrorKind::Io, "m")));
        assert!(Report::parse("ready").is_err());
        for kind in KINDS {
            assert_eq!(kind_from(kind_name(kind)), Some(kind));
        }
    }
}
