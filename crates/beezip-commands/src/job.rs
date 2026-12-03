use std::{
    path::{Path, PathBuf},
    sync::{
        Arc,
        atomic::{AtomicBool, Ordering},
    },
    time::{Duration, Instant},
};

use beezip_core::format::bhive::crypt::{
    KeySource, SlotKind, SlotSecret, SlotView, UnlockAnswer, UnlockRequest,
};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    CmdError, ErrorCode,
    cache::ArchiveCache,
    config::Config,
    engine::{EditGuard, EditLocks, Live},
    policy::Policy,
    unlocks::{Place, Unlocks},
    wire::Secret,
};

pub type JobId = u64;

/// Job progress. Byte counts come from the compressed input, so they are reliable.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct Progress {
    pub bytes_done: u64,
    pub bytes_total: Option<u64>,
    pub entries_done: u64,
    pub entries_total: Option<u64>,
    /// The entry being processed.
    pub current: Option<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub enum LogLevel {
    Info,
    Warn,
}

/// A question a job needs answered before it can continue.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(tag = "kind")]
pub enum Prompt {
    Password {
        entry: Option<String>,
    },
    /// A file in the way: on disk, or, with `archive`, an entry of that archive (`archive.add`).
    Overwrite {
        path: String,
        #[serde(default, skip_serializing_if = "Option::is_none")]
        #[ts(optional)]
        archive: Option<String>,
    },
    /// An encrypted `.bhive` and how it can be opened (docs/M14.md §8): a password, a recovery
    /// key, or one of its ways in that this machine has. `attempt` counts the answers that
    /// failed; `failed` says why the way in the last one chose didn't open it, when its key or
    /// device failed (a wrong PIN, a TPM that Windows is blocking).
    Unlock {
        ways: Vec<crate::crypt::UnlockWay>,
        attempt: u32,
        #[serde(default, skip_serializing_if = "Option::is_none")]
        #[ts(optional)]
        failed: Option<String>,
    },
}

/// A front end's answer to a `Prompt`.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(tag = "kind")]
pub enum PromptReply {
    Password { password: String },
    Overwrite { choice: OverwriteChoice },
    Unlock { answer: crate::crypt::UnlockReply },
    Cancel,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub enum OverwriteChoice {
    Replace,
    ReplaceAll,
    Skip,
    SkipAll,
    Rename,
}

/// Everything a job reports, in order: `Started`, then any `Progress`, `Log`, `Prompt` or
/// `Partial`, then exactly one of `Finished`, `Failed` or `Cancelled`. A `Partial` is a piece
/// of the output ready before the job ends (`bench.run` sends each cell as it finishes);
/// `Finished` still carries the whole output.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(tag = "type")]
pub enum JobEvent {
    Started { job: JobId },
    Progress(Progress),
    Log { level: LogLevel, message: String },
    Prompt { id: u64, prompt: Prompt },
    Partial { output: serde_json::Value },
    Finished { output: serde_json::Value },
    Failed { error: CmdError },
    Cancelled,
}

/// Receives a job's events. It is called on the job's thread.
pub type EventSink = Arc<dyn Fn(JobEvent) + Send + Sync>;

/// An [`EventSink`] that drops every event.
pub fn discard_events() -> EventSink {
    Arc::new(|_| {})
}

/// Answers prompts. Each front end does it its own way: a TTY prompt, `cmd_respond` or MCP
/// elicitation.
pub trait Interactor: Send + Sync {
    /// `job` says which job asks: a GUI answers through `cmd_respond(job, id, reply)`.
    fn prompt(&self, job: JobId, id: u64, prompt: &Prompt) -> Result<PromptReply, CmdError>;

    /// Called just before the `Prompt` event goes out, so a reply can't arrive before the
    /// interactor is ready for it. A GUI makes its reply slot here.
    fn expect(&self, _job: JobId, _id: u64) {}

    /// Whether a job's prompts go out as `Prompt` events before [`Interactor::prompt`] is
    /// asked. One that refuses every prompt at once says no, so that a front end never shows a
    /// question nobody waits for: the desktop's drag-out, whose drop Explorer waits on.
    fn shows_prompts(&self) -> bool {
        true
    }

    /// Whether to let a password slot's Argon2 use `need_mib` of this machine's `total_mib`,
    /// more than half of it (docs/M14.md §5). With nobody to ask it says no, and the slot is
    /// left untried.
    fn spend_memory(&self, _job: JobId, _need_mib: u64, _total_mib: u64) -> bool {
        false
    }
}

/// An [`Interactor`] with nobody to ask: every prompt fails with a hint about which argument to
/// pass instead.
#[derive(Debug, Clone, Copy, Default)]
pub struct NonInteractive;

impl Interactor for NonInteractive {
    fn prompt(&self, _job: JobId, _id: u64, prompt: &Prompt) -> Result<PromptReply, CmdError> {
        Err(match prompt {
            Prompt::Password { .. } => CmdError::new(
                ErrorCode::PasswordRequired,
                "a password is required; pass it as the `password` argument",
            ),
            Prompt::Overwrite {
                path,
                archive: None,
            } => CmdError::new(
                ErrorCode::Conflict,
                format!("`{path}` already exists; pass an `overwrite` policy"),
            ),
            Prompt::Overwrite {
                path,
                archive: Some(archive),
            } => CmdError::new(
                ErrorCode::Conflict,
                format!("`{path}` is already in {archive}; pass an `overwrite` policy"),
            ),
            // A password or recovery key would open it: the caller can pass one.
            Prompt::Unlock { ways, .. } if ways.iter().any(crate::crypt::UnlockWay::is_typed) => {
                CmdError::new(
                    ErrorCode::PasswordRequired,
                    "the archive is encrypted; pass its password or recovery key as the \
                     `password` argument, or a key to open it",
                )
                .with_details(serde_json::json!({ "param": "password" }))
            }
            Prompt::Unlock { .. } => CmdError::new(
                ErrorCode::KeyRequired,
                "the archive opens only with a key, a certificate or a device, and none given \
                 fits; pass a key to open it",
            ),
        })
    }
}

/// Where a job looks for keys besides your own and the key files given (docs/M14.md §6, §8).
#[derive(Clone, Default)]
pub enum SystemKeys {
    /// None: an engine made without a front end, such as a test's, reaches no system store.
    #[default]
    Off,
    /// This machine's: Windows' certificate stores, smart cards, TPM and This PC keys, security
    /// keys and Windows Hello; the macOS Keychain. An unattended job (MCP) uses none of them.
    Real,
    /// A test's own, in their place.
    Stub(Arc<dyn KeyStub>),
}

impl std::fmt::Debug for SystemKeys {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(match self {
            Self::Off => "SystemKeys::Off",
            Self::Real => "SystemKeys::Real",
            Self::Stub(_) => "SystemKeys::Stub",
        })
    }
}

/// A test's stand-in for this machine's keys.
pub trait KeyStub: Send + Sync {
    /// The key sources a job tries after your keys and the key files given, made for each job.
    /// `window` is the job's [`Policy::window`], which the real sources parent Windows'
    /// dialogs to.
    fn sources(&self, window: Option<isize>) -> Vec<Box<dyn KeySource + Send>>;

    /// The SubjectPublicKeyInfos of this machine's This PC keys.
    fn this_pc(&self) -> Vec<Vec<u8>> {
        Vec::new()
    }
}

/// A cancellation flag shared by a job and whoever started it. Jobs check it between buffers.
#[derive(Debug, Clone, Default)]
pub struct CancelToken(Arc<AtomicBool>);

impl CancelToken {
    pub fn new() -> Self {
        Self::default()
    }

    pub fn cancel(&self) {
        self.0.store(true, Ordering::Relaxed);
    }

    pub fn is_cancelled(&self) -> bool {
        self.0.load(Ordering::Relaxed)
    }
}

/// Progress goes out at most this often; the last update always goes out.
const PROGRESS_INTERVAL: Duration = Duration::from_millis(100);

/// How many times a job asks for a password before giving up with `WrongPassword`.
pub const PASSWORD_PROMPTS: u32 = 3;

/// A running command's view of its job.
pub struct JobCtx {
    id: JobId,
    cancel: CancelToken,
    sink: EventSink,
    interactor: Arc<dyn Interactor>,
    next_prompt: u64,
    policy: Arc<Policy>,
    /// The engine's config when the job started; `settings.set` changes only later jobs'.
    config: Arc<Result<Config, CmdError>>,
    live: Arc<Live>,
    last_progress: Option<Instant>,
    pending_progress: Option<Progress>,
    /// The password given in the input, or the last one a prompt supplied.
    password: Option<String>,
    password_prompts: u32,
    /// A password reached the reader, which may keep it; the archive cache won't take it back.
    password_used: bool,
    cache: Option<Arc<ArchiveCache>>,
    locks: Arc<EditLocks>,
    /// What the input's password may open an encrypted `.bhive` as, still to try: a recovery
    /// key, a password (docs/M14.md §8).
    typed: Vec<UnlockAnswer>,
    unlock_prompts: u32,
    /// Your keys, the key files given, the system's certificates and devices; made when an
    /// encrypted archive first needs them.
    keys: Option<beezip_keys::Sources>,
    /// Why a key file given couldn't be read, reported when a key is needed.
    key_error: Option<CmdError>,
    /// The ways into the last encrypted archive an Unlock prompt couldn't be answered for, as
    /// `details.ways`.
    unlock_ways: Option<serde_json::Value>,
    /// The This PC keys this job made, deleted again if it fails.
    made_this_pc: Vec<String>,
    /// The engine's archives kept unlocked ([`Policy::kept_unlocks`]).
    unlocks: Arc<Unlocks>,
    /// Where the archive the job is opening is, when its policy takes what was kept: what was
    /// kept for that place opens it, and what unlocks it is kept there when the policy keeps
    /// ([`JobCtx::set_archive`]).
    archive: Option<Place>,
    /// The secrets that opened the archive's slots, kept for a folder's background process
    /// when the job asks ([`JobCtx::capture_way_in`], docs/M18.md §3.7).
    captured: Option<Vec<beezip_mount::Kept>>,
}

impl JobCtx {
    #[allow(clippy::too_many_arguments)]
    pub(crate) fn new(
        id: JobId,
        cancel: CancelToken,
        sink: EventSink,
        interactor: Arc<dyn Interactor>,
        policy: Arc<Policy>,
        live: Arc<Live>,
        cache: Option<Arc<ArchiveCache>>,
        locks: Option<Arc<EditLocks>>,
        unlocks: Arc<Unlocks>,
    ) -> Self {
        Self {
            id,
            cancel,
            sink,
            interactor,
            next_prompt: 0,
            policy,
            config: live.config(),
            live,
            last_progress: None,
            pending_progress: None,
            password: None,
            password_prompts: 0,
            password_used: false,
            cache,
            locks: locks.unwrap_or_default(),
            typed: Vec::new(),
            unlock_prompts: 0,
            keys: None,
            key_error: None,
            unlock_ways: None,
            made_this_pc: Vec::new(),
            unlocks,
            archive: None,
            captured: None,
        }
    }

    /// Notes a This PC key made for the archive being written: if the job then fails, the key
    /// opens nothing and is deleted ([`JobCtx::failed`]).
    pub fn made_this_pc(&mut self, name: String) {
        self.made_this_pc.push(name);
    }

    /// The job failed: the This PC keys it made are deleted, since no archive has them.
    pub(crate) fn failed(&mut self) {
        for name in std::mem::take(&mut self.made_this_pc) {
            #[cfg(windows)]
            if let Err(e) = beezip_keys::cng::delete_this_pc(&name) {
                self.log(
                    LogLevel::Warn,
                    format!(
                        "the This PC key {name} made for it couldn't be deleted: {}",
                        e.message
                    ),
                );
            }
            #[cfg(not(windows))]
            let _ = name;
        }
    }

    /// `e` with the ways into the archive nothing opened, for an error that says so
    /// (`KeyRequired`, `PasswordRequired`) and doesn't list them already.
    pub(crate) fn with_ways(&mut self, e: CmdError) -> CmdError {
        // No key here opened it, and a key file given couldn't be read: that is why.
        if e.code == ErrorCode::KeyRequired
            && let Some(k) = self.key_error.take()
        {
            return k;
        }
        let wants = matches!(e.code, ErrorCode::KeyRequired | ErrorCode::PasswordRequired);
        match (self.unlock_ways.take(), wants) {
            (Some(ways), true) => {
                let mut details = e.details.clone().unwrap_or_else(|| serde_json::json!({}));
                if let Some(d) = details.as_object_mut() {
                    d.entry("ways").or_insert(ways);
                }
                e.with_details(details)
            }
            _ => e,
        }
    }

    /// Your keys and contacts, in the settings folder beside the engine's `config.toml`
    /// (docs/M14.md §6). Only a front end's engine has one ([`crate::EngineOptions::from_loaded`],
    /// or a test's own `config_path`): an engine without, such as a test's, reaches nobody's
    /// keys, and no folder others can write to stands in for it.
    pub fn key_store(&self) -> Result<beezip_keys::identity::Store, CmdError> {
        let config = self.live.path().ok_or_else(|| {
            CmdError::new(
                ErrorCode::UnsupportedOperation,
                "there is no settings folder for your keys here; set BEEZIP_CONFIG to a file in \
                 the folder to use",
            )
        })?;
        let dir = match config.parent() {
            Some(dir) if !dir.as_os_str().is_empty() => dir.to_path_buf(),
            _ => PathBuf::from("."),
        };
        Ok(beezip_keys::identity::Store::new(dir))
    }

    /// The SubjectPublicKeyInfos of this machine's This PC keys, which "New key" may rebuild a
    /// slot for without asking (docs/M14.md §3).
    pub fn this_pc_keys(&self) -> Vec<Vec<u8>> {
        match self.live.system_keys() {
            SystemKeys::Off => Vec::new(),
            SystemKeys::Stub(stub) => stub.this_pc(),
            #[cfg(windows)]
            SystemKeys::Real => beezip_keys::cng::this_pc()
                .into_iter()
                .map(|(_, spki)| spki)
                .collect(),
            #[cfg(not(windows))]
            SystemKeys::Real => Vec::new(),
        }
    }

    /// The key sources an encrypted `.bhive` is opened with: your keys first, then the key
    /// files given (`--identity`), then the system's certificate stores and devices. An
    /// unattended job (MCP) gets no system source: nobody is there to type a PIN or touch a
    /// device (decision 15).
    fn sources(&mut self) -> beezip_keys::Sources {
        let mut sources = beezip_keys::Sources::default();
        match self
            .key_store()
            .and_then(|store| store.source_with_problems().map_err(CmdError::from))
        {
            Ok((own, problems)) => {
                sources.push(own);
                // So that an archive none of your keys opened says why.
                for p in problems {
                    self.log(LogLevel::Warn, p.message);
                }
            }
            Err(e) => self.log(
                LogLevel::Warn,
                format!("your keys aren't available: {}", e.message),
            ),
        }
        for path in self.policy.identities.clone() {
            match self.key_file(&path) {
                Ok(files) => sources.push(files),
                Err(e) => {
                    self.key_error = Some(e);
                    break;
                }
            }
        }
        match self.live.system_keys().clone() {
            SystemKeys::Off => {}
            _ if self.policy.unattended => {}
            SystemKeys::Stub(stub) => {
                for s in stub.sources(self.window()) {
                    sources.push(s);
                }
            }
            SystemKeys::Real => {
                for s in self.system_sources() {
                    sources.push(s);
                }
            }
        }
        sources
    }

    /// This machine's certificate stores and devices, whose dialogs belong to the job's window.
    /// One that this system lacks, or that isn't built yet, is left out.
    fn system_sources(&self) -> Vec<Box<dyn KeySource + Send>> {
        #[cfg(windows)]
        let window = self.window();
        let found: Vec<(&str, beezip_core::Result<Box<dyn KeySource + Send>>)> = vec![
            #[cfg(windows)]
            (
                "Windows' certificate keys",
                beezip_keys::cng::source(window),
            ),
            #[cfg(windows)]
            ("security keys", beezip_keys::webauthn::source(window)),
            #[cfg(target_os = "macos")]
            ("the Keychain", beezip_keys::mac::source()),
        ];
        let mut out = Vec::new();
        for (what, source) in found {
            match source {
                Ok(s) => out.push(s),
                Err(e) if e.kind == beezip_core::ErrorKind::UnsupportedOperation => {}
                Err(e) => self.log(
                    LogLevel::Warn,
                    format!("{what} aren't available: {}", e.message),
                ),
            }
        }
        out
    }

    /// The key file at `path` (`--identity`): an age identity file (`AGE-SECRET-KEY-…`
    /// lines), a PEM or DER private key, or a `.pfx`, opened in memory on Windows; one under a
    /// password asks for it ([`JobCtx::with_file_password`]).
    fn key_file(&mut self, path: &Path) -> Result<Box<dyn KeySource + Send>, CmdError> {
        let in_file = |e: beezip_core::Error| {
            let e = CmdError::from(e);
            CmdError::new(e.code, format!("{}: {}", path.display(), e.message))
        };
        let bytes = std::fs::read(path)
            .map_err(|e| in_file(beezip_core::Error::io("reading the key file", &e)))?;
        if let Ok(text) = std::str::from_utf8(&bytes)
            && text
                .lines()
                .any(|l| l.trim().starts_with("AGE-SECRET-KEY-"))
        {
            return beezip_keys::identity::identity_file(text).map_err(in_file);
        }
        if beezip_keys::pfx::is_pfx(&bytes) {
            return self.with_file_password(path, |password| {
                beezip_keys::pfx::source(&bytes, password).map_err(|e| {
                    beezip_core::Error::new(e.kind, format!("{}: {}", path.display(), e.message))
                })
            });
        }
        self.with_file_password(path, |password| {
            beezip_keys::files::source(&[path], password)
        })
    }

    /// `open` with no password; then, while it says the key file at `path` needs one or was
    /// given a wrong one, with the one the user types for it, without echo, up to
    /// [`PASSWORD_PROMPTS`] times. With nobody to ask, the error says to run the command in a
    /// terminal.
    pub(crate) fn with_file_password<T>(
        &mut self,
        path: &Path,
        mut open: impl FnMut(Option<&str>) -> beezip_core::Result<T>,
    ) -> Result<T, CmdError> {
        use beezip_core::ErrorKind;
        let mut passphrase: Option<String> = None;
        let mut asked = 0;
        loop {
            match open(passphrase.as_deref()) {
                Ok(opened) => return Ok(opened),
                Err(e)
                    if matches!(
                        e.kind,
                        ErrorKind::PasswordRequired | ErrorKind::WrongPassword
                    ) && asked < PASSWORD_PROMPTS =>
                {
                    asked += 1;
                    let reply = self.prompt(Prompt::Password {
                        entry: Some(format!("the key file {}", path.display())),
                    });
                    match reply {
                        Ok(PromptReply::Password { password }) => passphrase = Some(password),
                        Ok(PromptReply::Cancel) => return Err(CmdError::cancelled()),
                        Ok(other) => {
                            return Err(CmdError::invalid_args(format!(
                                "expected a password, got {other:?}"
                            )));
                        }
                        Err(asking) if asking.code != ErrorCode::PasswordRequired => {
                            return Err(asking);
                        }
                        Err(_) => {
                            return Err(CmdError::new(
                                if e.kind == ErrorKind::WrongPassword {
                                    ErrorCode::WrongPassword
                                } else {
                                    ErrorCode::PasswordRequired
                                },
                                format!(
                                    "the key file {} is under a password; run the command in a \
                                     terminal to type it",
                                    path.display()
                                ),
                            ));
                        }
                    }
                }
                Err(e) => return Err(e.into()),
            }
        }
    }

    /// What the input's password may be, for the ways in an archive has: a recovery key when
    /// it reads as one (48 digits, with any separators, docs/bhive.md §12.5), a password, or
    /// both in turn. Last first.
    fn typed_answers(&self, request: &UnlockRequest) -> Vec<UnlockAnswer> {
        let Some(given) = &self.password else {
            return Vec::new();
        };
        let has = |kind| request.ways.iter().any(|w| w.kind == kind);
        let mut answers = Vec::new();
        let digits = given.chars().filter(char::is_ascii_digit).count();
        let recovery = digits == 48
            && given
                .chars()
                .all(|c| c.is_ascii_digit() || c.is_ascii_punctuation() || c.is_ascii_whitespace());
        if recovery && has(SlotKind::RecoveryKey) {
            answers.push(UnlockAnswer::RecoveryKey(given.clone()));
        }
        if has(SlotKind::Password) || answers.is_empty() {
            answers.push(UnlockAnswer::Password(given.clone()));
        }
        answers.reverse();
        answers
    }

    /// The ways in, as an error's `details.ways` lists them.
    fn ways_details(request: &UnlockRequest) -> serde_json::Value {
        let ways: Vec<serde_json::Value> = request
            .ways
            .iter()
            .map(|w| {
                serde_json::json!({
                    "slot": w.slot,
                    "kind": crate::crypt::SlotKindName::from(w.kind),
                    "here": w.here,
                })
            })
            .collect();
        serde_json::json!({ "ways": ways })
    }

    /// Waits until no other job of this engine is editing the archive at `path` (canonical),
    /// then holds it until the guard drops (docs/M5.md §7.7).
    pub fn edit_lock(&self, path: &Path) -> Result<EditGuard, CmdError> {
        let name = path.file_name().map_or_else(
            || path.display().to_string(),
            |n| n.to_string_lossy().into_owned(),
        );
        // Its folder's background process holds it open without write sharing (docs/M18.md
        // §3.2): say so, rather than fail on a sharing violation.
        if open_as_folder(path) {
            return Err(CmdError::new(
                ErrorCode::Conflict,
                format!("{name} is open as a folder. Close the folder first."),
            ));
        }
        let cancel = self.cancel.clone();
        self.locks
            .acquire(path, &|| cancel.is_cancelled(), &mut || {
                self.log(
                    LogLevel::Info,
                    format!("Waiting for another change to {name}"),
                );
            })
    }

    pub fn id(&self) -> JobId {
        self.id
    }

    pub fn policy(&self) -> &Policy {
        &self.policy
    }

    /// The window Windows' PIN and security-key dialogs belong to ([`Policy::window`]).
    pub fn window(&self) -> Option<isize> {
        self.policy.window
    }

    /// The engine's archive cache; `None` for a job run without an engine.
    pub fn cache(&self) -> Option<&Arc<ArchiveCache>> {
        self.cache.as_ref()
    }

    /// Whether a password reached the reader during this job.
    pub fn password_used(&self) -> bool {
        self.password_used
    }

    /// The config, or the error that made it unusable (a value of the wrong type).
    pub fn config(&self) -> Result<&Config, CmdError> {
        self.config.as_ref().as_ref().map_err(Clone::clone)
    }

    /// The `config.toml` the engine's config came from: the one `settings.*` read and write.
    pub fn config_path(&self) -> Option<PathBuf> {
        self.live
            .path()
            .cloned()
            .or_else(crate::config::config_path)
    }

    /// Where Explorer's menu is registered: the real registry, or a test's own key.
    pub(crate) fn shell_hive(&self) -> &crate::shell::Hive {
        self.live.shell()
    }

    /// The desktop app's own exe, when the desktop app runs this job.
    pub(crate) fn shell_app(&self) -> Option<&Path> {
        self.live.shell_app()
    }

    /// Gives every later job `config`, and the engine's limits its `[limits]`. This job keeps
    /// the config it started with.
    pub(crate) fn replace_config(&self, config: Config) {
        self.live.replace(config);
    }

    /// From here on, keeps what opens an encrypted archive's slots, for [`JobCtx::way_in`].
    pub fn capture_way_in(&mut self) {
        self.captured = Some(Vec::new());
    }

    /// What opened the archive this job opened, for a folder's background process: the
    /// password given or typed, and the secrets that opened its slots since
    /// [`JobCtx::capture_way_in`] (docs/M18.md §3.7).
    pub fn way_in(&mut self) -> beezip_mount::WayIn {
        beezip_mount::WayIn {
            password: self.password.clone().map(zeroize::Zeroizing::new),
            kept: self.captured.take().unwrap_or_default(),
        }
    }

    /// The password the input gave, tried before anyone is asked.
    pub fn set_password(&mut self, password: Option<&Secret>) {
        self.password = password.map(|p| p.expose().to_owned());
    }

    /// The archive the job opens next, at `path`: what was kept for it there is tried first,
    /// when the policy takes what was kept, and what unlocks it is kept for that path, when the
    /// policy keeps too ([`Policy::kept_unlocks`]). Every command that opens an archive says
    /// which, before.
    pub fn set_archive(&mut self, path: &Path) {
        self.archive = self.policy.kept_unlocks.uses().then(|| Place::new(path));
    }

    pub fn is_cancelled(&self) -> bool {
        self.cancel.is_cancelled()
    }

    /// `Err(Cancelled)` once the job has been cancelled; use it with `?` between buffers.
    pub fn check_cancelled(&self) -> Result<(), CmdError> {
        if self.is_cancelled() {
            Err(CmdError::cancelled())
        } else {
            Ok(())
        }
    }

    /// Reports progress, at most every 100 ms. Updates in between are held, and the engine
    /// sends the last one before the job's final event.
    pub fn progress(&mut self, progress: Progress) {
        let now = Instant::now();
        let due = self
            .last_progress
            .is_none_or(|t| now.duration_since(t) >= PROGRESS_INTERVAL);
        if due {
            self.last_progress = Some(now);
            self.pending_progress = None;
            (self.sink)(JobEvent::Progress(progress));
        } else {
            self.pending_progress = Some(progress);
        }
    }

    /// Sends a held progress update, if there is one.
    pub fn flush_progress(&mut self) {
        if let Some(p) = self.pending_progress.take() {
            self.last_progress = Some(Instant::now());
            (self.sink)(JobEvent::Progress(p));
        }
    }

    pub fn log(&self, level: LogLevel, message: impl Into<String>) {
        (self.sink)(JobEvent::Log {
            level,
            message: message.into(),
        });
    }

    /// Sends a piece of the output before the job ends, as a `Partial` event.
    pub fn partial(&self, output: serde_json::Value) {
        (self.sink)(JobEvent::Partial { output });
    }

    /// Emits a `Prompt` event, then blocks until the front end answers. An interactor that
    /// shows no prompts ([`Interactor::shows_prompts`]) answers at once, with no event.
    pub fn prompt(&mut self, prompt: Prompt) -> Result<PromptReply, CmdError> {
        self.next_prompt += 1;
        let id = self.next_prompt;
        if !self.interactor.shows_prompts() {
            return self.interactor.prompt(self.id, id, &prompt);
        }
        self.interactor.expect(self.id, id);
        (self.sink)(JobEvent::Prompt {
            id,
            prompt: prompt.clone(),
        });
        self.interactor.prompt(self.id, id, &prompt)
    }
}

/// The adapter core reaches the job through (docs/M1.md §3.1).
impl beezip_core::Ctx for JobCtx {
    fn is_cancelled(&self) -> bool {
        JobCtx::is_cancelled(self)
    }

    fn progress(&mut self, p: &beezip_core::Progress) {
        JobCtx::progress(
            self,
            Progress {
                bytes_done: p.bytes_done,
                bytes_total: p.bytes_total,
                entries_done: p.entries_done,
                entries_total: p.entries_total,
                current: p.current.clone(),
            },
        );
    }

    fn warn(&mut self, message: String) {
        self.log(LogLevel::Warn, message);
    }

    /// The input's password first; then up to [`PASSWORD_PROMPTS`] prompts. A prompt that
    /// works is kept for the rest of the job. With nobody to ask, a missing password is
    /// `PasswordRequired` and a wrong one `WrongPassword`.
    fn password(&mut self, entry: Option<&str>, attempt: u32) -> beezip_core::Result<String> {
        use beezip_core::{Error, ErrorKind};
        if attempt == 0
            && let Some(pw) = &self.password
        {
            self.password_used = true;
            return Ok(pw.clone());
        }
        if self.password_prompts >= PASSWORD_PROMPTS {
            return Err(Error::new(ErrorKind::WrongPassword, "wrong password"));
        }
        let reply = self.prompt(Prompt::Password {
            entry: entry.map(str::to_owned),
        });
        match reply {
            Ok(PromptReply::Password { password }) => {
                self.password_prompts += 1;
                self.password_used = true;
                self.password = Some(password.clone());
                Ok(password)
            }
            Ok(PromptReply::Cancel) => Err(Error::cancelled()),
            Ok(other) => Err(Error::invalid_args(format!(
                "expected a password, got {other:?}"
            ))),
            Err(e) if e.code == ErrorCode::PasswordRequired && attempt > 0 => Err(Error::new(
                ErrorKind::WrongPassword,
                "wrong password; pass the right one as the `password` argument",
            )),
            Err(e) => Err(e.into()),
        }
    }

    fn overwrite(&mut self, existing: &Path) -> beezip_core::Result<beezip_core::OverwriteChoice> {
        self.ask_overwrite(existing.display().to_string(), None)
    }

    /// The input's password first, as a recovery key or a password (or both, in turn); then
    /// up to [`PASSWORD_PROMPTS`] Unlock prompts, which list the ways in. With nobody to ask,
    /// a first ask fails as the front end says, with `details.ways`: `PasswordRequired` when a
    /// password or recovery key would open it, otherwise `KeyRequired`. A later one is
    /// `WrongPassword`. An encrypted archive never goes back to the archive cache.
    fn unlock(&mut self, request: &UnlockRequest) -> beezip_core::Result<UnlockAnswer> {
        use beezip_core::{Error, ErrorKind};

        use crate::crypt::{UnlockReply, UnlockWay};
        self.password_used = true;
        // Kept for the job's error too: core may go on to say only that no key fit.
        if let Some(e) = &self.key_error {
            return Err(e.clone().into());
        }
        if request.attempt == 0 {
            self.typed = self.typed_answers(request);
        }
        if let Some(answer) = self.typed.pop() {
            return Ok(answer);
        }
        if self.unlock_prompts >= PASSWORD_PROMPTS {
            return Err(Error::new(
                ErrorKind::WrongPassword,
                "nothing given opens the archive: a wrong password or recovery key",
            ));
        }
        let ways = request
            .ways
            .iter()
            .map(|w| UnlockWay {
                slot: w.slot,
                kind: w.kind.into(),
                here: w.here,
                needs_pin: w.needs_pin,
            })
            .collect();
        let reply = self.prompt(Prompt::Unlock {
            ways,
            attempt: request.attempt,
            failed: request.failed.clone(),
        });
        match reply {
            Ok(PromptReply::Unlock { answer }) => {
                self.unlock_prompts += 1;
                Ok(match answer {
                    UnlockReply::Password { password } => {
                        self.password = Some(password.clone());
                        UnlockAnswer::Password(password)
                    }
                    UnlockReply::RecoveryKey { key } => UnlockAnswer::RecoveryKey(key),
                    UnlockReply::Slot { slot, pin } => UnlockAnswer::Way {
                        slot,
                        pin: pin.map(|p| zeroize::Zeroizing::new(p.expose().to_owned())),
                    },
                })
            }
            // A front end that knows only passwords.
            Ok(PromptReply::Password { password }) => {
                self.unlock_prompts += 1;
                self.password = Some(password.clone());
                Ok(UnlockAnswer::Password(password))
            }
            Ok(PromptReply::Cancel) => Err(Error::cancelled()),
            Ok(other) => Err(Error::invalid_args(format!(
                "expected a way into the archive, got {other:?}"
            ))),
            Err(e)
                if request.attempt > 0
                    && matches!(e.code, ErrorCode::PasswordRequired | ErrorCode::KeyRequired) =>
            {
                Err(Error::new(
                    ErrorKind::WrongPassword,
                    "nothing given opens the archive: a wrong password or recovery key, and no \
                     key here fits",
                ))
            }
            Err(e) => {
                self.unlock_ways = Some(Self::ways_details(request)["ways"].clone());
                Err(e.into())
            }
        }
    }

    /// Your keys, the key files given and the system's; asked for only by an encrypted
    /// archive, which then never goes back to the archive cache, opened by a key or not.
    fn key_source(&mut self) -> Option<&mut dyn KeySource> {
        self.password_used = true;
        if self.keys.is_none() {
            let sources = self.sources();
            self.keys = Some(sources);
        }
        self.keys.as_mut().map(|s| s as &mut dyn KeySource)
    }

    /// What opened this slot of the archive at the job's path before, when the policy takes
    /// what was kept (every job of the desktop's main window). An encrypted archive never goes
    /// back to the archive cache, opened this way or not.
    fn kept_secret(&mut self, slot: &SlotView<'_>) -> Option<SlotSecret> {
        self.password_used = true;
        let at = self.archive.as_ref()?;
        self.unlocks.get(&slot.kept_id(), at)
    }

    /// Keeps what opened the archive for its path, when the policy keeps (the jobs of the
    /// desktop's tabs and their drags). A job that only takes keeps nothing: no slot, and no
    /// path for a slot kept elsewhere.
    fn keep_secret(&mut self, slot: &SlotView<'_>, secret: &SlotSecret) {
        if let Some(captured) = &mut self.captured {
            captured.push(beezip_mount::Kept {
                slot: slot.kept_id(),
                secret: secret.clone(),
            });
        }
        if self.policy.kept_unlocks.keeps()
            && let Some(at) = &self.archive
        {
            self.unlocks.keep(slot.kept_id(), secret, at.clone());
        }
    }

    /// Asks the front end before a password slot's Argon2 takes more than half this machine's
    /// memory (docs/M14.md §5); an unattended job (MCP) never spends it.
    fn spend_memory(&mut self, need: u64, total: u64) -> beezip_core::Result<bool> {
        if self.policy.unattended {
            return Ok(false);
        }
        self.check_cancelled()?;
        Ok(self
            .interactor
            .spend_memory(self.id, need >> 20, total >> 20))
    }

    fn overwrite_entry(
        &mut self,
        archive: &Path,
        entry: &str,
    ) -> beezip_core::Result<beezip_core::OverwriteChoice> {
        let name = archive.file_name().map_or_else(
            || archive.display().to_string(),
            |n| n.to_string_lossy().into_owned(),
        );
        self.ask_overwrite(entry.to_owned(), Some(name))
    }
}

/// Whether `archive` is open as a folder through ProjFS, whose background process holds it.
fn open_as_folder(archive: &Path) -> bool {
    beezip_mount::Folders::user()
        .and_then(|f| f.open_for(archive))
        .ok()
        .flatten()
        .is_some_and(|s| s.mode == beezip_mount::FolderMode::Projfs)
}

impl JobCtx {
    /// Asks about a file in the way, or an entry already in `archive`.
    fn ask_overwrite(
        &mut self,
        path: String,
        archive: Option<String>,
    ) -> beezip_core::Result<beezip_core::OverwriteChoice> {
        use beezip_core::{Error, OverwriteChoice as C};
        let reply = self.prompt(Prompt::Overwrite { path, archive });
        match reply {
            Ok(PromptReply::Overwrite { choice }) => Ok(match choice {
                OverwriteChoice::Replace => C::Replace,
                OverwriteChoice::ReplaceAll => C::ReplaceAll,
                OverwriteChoice::Skip => C::Skip,
                OverwriteChoice::SkipAll => C::SkipAll,
                OverwriteChoice::Rename => C::Rename,
            }),
            Ok(PromptReply::Cancel) => Err(Error::cancelled()),
            Ok(other) => Err(Error::invalid_args(format!(
                "expected an overwrite choice, got {other:?}"
            ))),
            Err(e) => Err(e.into()),
        }
    }
}
