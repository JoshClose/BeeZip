use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

/// Stable error codes. Every front end maps them the same way: a CLI exit code, an MCP
/// `isError` result with structured content, and a UI toast.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize, JsonSchema, TS)]
pub enum ErrorCode {
    NotFound,
    UnsupportedFormat,
    UnsupportedOperation,
    PasswordRequired,
    WrongPassword,
    Corrupt,
    OutsideSandbox,
    /// An encrypted `.bhive` that nothing given here opens: no password, no recovery key, none
    /// of your keys, no key file (docs/M14.md §8). `details.ways` lists its ways in.
    KeyRequired,
    /// The archive isn't signed, validly, by the signer `--require-signer` names
    /// (docs/M14.md §11).
    SignatureRequired,
    Conflict,
    LimitExceeded,
    Cancelled,
    BackendUnavailable,
    Io,
    /// The archive contains something BeeZip refuses to extract: an unsafe path, a link leading
    /// out of the destination, or overlapping entries. The safe entries are still extracted.
    Unsafe,
    /// Arguments that fail to deserialise or validate.
    InvalidArgs,
    /// A caught panic or a bug.
    Internal,
}

impl ErrorCode {
    /// The `beezip` process exit code for this error. `2` matches clap's usage errors, `130` is
    /// the usual Ctrl-C status and `70` is `EX_SOFTWARE`.
    pub const fn exit_code(self) -> u8 {
        match self {
            Self::InvalidArgs => 2,
            Self::NotFound => 3,
            Self::UnsupportedFormat => 4,
            Self::UnsupportedOperation => 5,
            Self::PasswordRequired => 6,
            Self::WrongPassword => 7,
            Self::Corrupt => 8,
            Self::OutsideSandbox => 9,
            Self::Conflict => 10,
            Self::LimitExceeded => 11,
            Self::BackendUnavailable => 12,
            Self::Io => 13,
            Self::Unsafe => 14,
            Self::KeyRequired => 15,
            Self::SignatureRequired => 16,
            Self::Internal => 70,
            Self::Cancelled => 130,
        }
    }
}

/// An error returned by a command.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS, thiserror::Error)]
#[error("{message}")]
pub struct CmdError {
    pub code: ErrorCode,
    pub message: String,
    /// Structured extras: the extract report for `Unsafe`, per-entry errors for `Corrupt`
    /// from `archive.test`, `{ limit, value }` for `LimitExceeded`, `{ param }` for
    /// `PasswordRequired`. A `Corrupt` `.bhive` that has recovery data adds what it found
    /// (`recovery_data`, from `archive.test`, `archive.repair` and `archive.recovery_data`), or
    /// only that it has some (`recovery_data_info`, from the other commands).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub details: Option<serde_json::Value>,
    /// What the app shows instead of `message`, in the person's language (docs/M19.md §3.3):
    /// a phrase in `locales/<tag>/app.ftl` and its values. The CLI and MCP show `message`.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub text: Option<Text>,
}

/// A phrase of the app's (`locales/<tag>/app.ftl`) and the values it takes.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct Text {
    pub id: String,
    /// `{ $name }` → its value: text, a number, or another phrase (an error's own, which the
    /// recovery data's words add to), which the app shows in its place.
    #[ts(type = "Record<string, string | number | Text>")]
    pub args: std::collections::BTreeMap<String, serde_json::Value>,
}

impl Text {
    /// `id` in `app.ftl`, with `args` its values.
    pub fn new<'a>(id: &str, args: impl IntoIterator<Item = (&'a str, serde_json::Value)>) -> Self {
        Self {
            id: id.to_owned(),
            args: args.into_iter().map(|(k, v)| (k.to_owned(), v)).collect(),
        }
    }
}

impl CmdError {
    pub fn new(code: ErrorCode, message: impl Into<String>) -> Self {
        Self {
            code,
            message: message.into(),
            details: None,
            text: None,
        }
    }

    /// The phrase the app shows for this error (docs/M19.md §3.3): `id` in `app.ftl`, with
    /// `args` its values. `message` stays the English the CLI and MCP show.
    #[must_use]
    pub fn with_text<'a>(
        mut self,
        id: &str,
        args: impl IntoIterator<Item = (&'a str, serde_json::Value)>,
    ) -> Self {
        self.text = Some(Text::new(id, args));
        self
    }

    #[must_use]
    pub fn with_details(mut self, details: serde_json::Value) -> Self {
        self.details = Some(details);
        self
    }

    pub fn not_found(message: impl Into<String>) -> Self {
        Self::new(ErrorCode::NotFound, message)
    }

    pub fn invalid_args(message: impl Into<String>) -> Self {
        Self::new(ErrorCode::InvalidArgs, message)
    }

    pub fn internal(message: impl Into<String>) -> Self {
        Self::new(ErrorCode::Internal, message)
    }

    pub fn cancelled() -> Self {
        Self::new(ErrorCode::Cancelled, "cancelled")
    }

    pub const fn exit_code(&self) -> u8 {
        self.code.exit_code()
    }
}

/// Core error kinds are a subset of the codes (docs/M1.md §3.1).
impl From<beezip_core::ErrorKind> for ErrorCode {
    fn from(kind: beezip_core::ErrorKind) -> Self {
        use beezip_core::ErrorKind as K;
        match kind {
            K::NotFound => Self::NotFound,
            K::UnsupportedFormat => Self::UnsupportedFormat,
            K::UnsupportedOperation => Self::UnsupportedOperation,
            K::PasswordRequired => Self::PasswordRequired,
            K::WrongPassword => Self::WrongPassword,
            K::KeyRequired => Self::KeyRequired,
            K::Corrupt => Self::Corrupt,
            K::Unsafe => Self::Unsafe,
            K::Conflict => Self::Conflict,
            K::LimitExceeded => Self::LimitExceeded,
            K::Cancelled => Self::Cancelled,
            K::Io => Self::Io,
            K::InvalidArgs => Self::InvalidArgs,
            K::BackendUnavailable => Self::BackendUnavailable,
        }
    }
}

/// Core errors convert 1:1.
impl From<beezip_core::Error> for CmdError {
    fn from(e: beezip_core::Error) -> Self {
        let code = ErrorCode::from(e.kind);
        // The argument that gets past the error: a password, or `recover` for a .bhive whose
        // index is missing or damaged, which then lists what is left of it.
        let param = match code {
            ErrorCode::PasswordRequired => Some("password"),
            ErrorCode::Corrupt
                if e.message
                    .contains(beezip_core::format::bhive::OPENS_WITH_RECOVER) =>
            {
                Some("recover")
            }
            _ => None,
        };
        let details = param.map(|p| serde_json::json!({ "param": p }));
        Self {
            code,
            message: e.message,
            details,
            text: None,
        }
    }
}

/// The other way, for errors that come back to core through the `Ctx` adapter (a prompt that
/// failed, a cancelled job).
impl From<CmdError> for beezip_core::Error {
    fn from(e: CmdError) -> Self {
        use beezip_core::ErrorKind as K;
        let kind = match e.code {
            ErrorCode::NotFound => K::NotFound,
            ErrorCode::UnsupportedFormat => K::UnsupportedFormat,
            ErrorCode::UnsupportedOperation => K::UnsupportedOperation,
            ErrorCode::BackendUnavailable => K::BackendUnavailable,
            ErrorCode::PasswordRequired => K::PasswordRequired,
            ErrorCode::WrongPassword => K::WrongPassword,
            ErrorCode::KeyRequired => K::KeyRequired,
            ErrorCode::Corrupt => K::Corrupt,
            ErrorCode::Unsafe | ErrorCode::OutsideSandbox | ErrorCode::SignatureRequired => {
                K::Unsafe
            }
            ErrorCode::Conflict => K::Conflict,
            ErrorCode::LimitExceeded => K::LimitExceeded,
            ErrorCode::Cancelled => K::Cancelled,
            ErrorCode::Io | ErrorCode::Internal => K::Io,
            ErrorCode::InvalidArgs => K::InvalidArgs,
        };
        beezip_core::Error::new(kind, e.message)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn details_are_left_out_when_empty() {
        let e = CmdError::invalid_args("bad");
        let v = serde_json::to_value(&e).unwrap();
        assert!(v.get("details").is_none());
        let back: CmdError = serde_json::from_value(v).unwrap();
        assert_eq!(back, e);
        let with = e.with_details(serde_json::json!({ "x": 1 }));
        assert_eq!(serde_json::to_value(&with).unwrap()["details"]["x"], 1);
    }

    #[test]
    fn core_kinds_map_one_to_one() {
        let e: CmdError = beezip_core::Error::new(beezip_core::ErrorKind::Unsafe, "x").into();
        assert_eq!(e.code, ErrorCode::Unsafe);
        assert_eq!(e.exit_code(), 14);
        let e: CmdError =
            beezip_core::Error::new(beezip_core::ErrorKind::PasswordRequired, "x").into();
        assert_eq!(e.details.unwrap()["param"], "password");
        // A .bhive whose index is gone opens with `recover`, and the error says so.
        let gone = format!(
            "bhive: the file doesn't end with a .bhive footer: the archive is incomplete or \
             damaged. {}.",
            beezip_core::format::bhive::OPENS_WITH_RECOVER
        );
        let e: CmdError = beezip_core::Error::corrupt(gone).into();
        assert_eq!(e.details.unwrap()["param"], "recover");
        let e: CmdError = beezip_core::Error::corrupt("bhive: cell 3 fails its checksum").into();
        assert!(e.details.is_none());
    }
}
