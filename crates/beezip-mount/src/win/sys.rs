//! The Win32 calls around ProjFS: named events, processes, paths, disk space, the RunOnce value,
//! and turning ProjFS on.

use std::{
    ffi::OsStr,
    fs::File,
    io,
    os::windows::{ffi::OsStrExt, fs::OpenOptionsExt, io::FromRawHandle, process::CommandExt},
    path::{Path, PathBuf},
    process::Command,
    time::Duration,
};

use beezip_core::{Error, ErrorKind, Result};
use windows_sys::Win32::{
    Foundation::{
        APPMODEL_ERROR_NO_PACKAGE, CloseHandle, ERROR_ALREADY_EXISTS, ERROR_CANCELLED,
        GetLastError, HANDLE, HANDLE_FLAG_INHERIT, INVALID_HANDLE_VALUE, SetHandleInformation,
        WAIT_OBJECT_0, WAIT_TIMEOUT,
    },
    Security::SECURITY_ATTRIBUTES,
    Storage::FileSystem::{
        CreateFileW, FILE_ATTRIBUTE_HIDDEN, FILE_ATTRIBUTE_NOT_CONTENT_INDEXED,
        FILE_FLAG_BACKUP_SEMANTICS, FILE_SHARE_DELETE, FILE_SHARE_READ, FILE_SHARE_WRITE,
        GetDiskFreeSpaceExW, GetFileAttributesW, GetFinalPathNameByHandleW,
        INVALID_FILE_ATTRIBUTES, OPEN_EXISTING, SetFileAttributesW,
    },
    Storage::Packaging::Appx::GetCurrentPackageFamilyName,
    System::{
        Pipes::CreatePipe,
        Services::{
            CloseServiceHandle, OpenSCManagerW, OpenServiceW, QueryServiceStatus,
            SC_MANAGER_CONNECT, SERVICE_QUERY_STATUS, SERVICE_RUNNING, SERVICE_STATUS,
        },
        Threading::{
            CREATE_UNICODE_ENVIRONMENT, CreateEventW, CreateMutexW, CreateProcessW,
            DeleteProcThreadAttributeList, EVENT_MODIFY_STATE, EXTENDED_STARTUPINFO_PRESENT,
            GetExitCodeProcess, GetProcessInformation, InitializeProcThreadAttributeList,
            LPPROC_THREAD_ATTRIBUTE_LIST, OpenEventW, OpenProcess,
            PROC_THREAD_ATTRIBUTE_HANDLE_LIST, PROCESS_INFORMATION,
            PROCESS_PROTECTION_LEVEL_INFORMATION, PROCESS_QUERY_LIMITED_INFORMATION,
            PROCESS_SYNCHRONIZE, PROCESS_TERMINATE, PROTECTION_LEVEL_ANTIMALWARE_LIGHT,
            ProcessProtectionLevelInfo, ReleaseMutex, STARTF_USESTDHANDLES, STARTUPINFOEXW,
            SYNCHRONIZATION_SYNCHRONIZE, SetEvent, TerminateProcess, UpdateProcThreadAttribute,
            WaitForSingleObject,
        },
    },
    UI::{
        Shell::{
            SEE_MASK_FLAG_NO_UI, SEE_MASK_NOASYNC, SEE_MASK_NOCLOSEPROCESS, SHELLEXECUTEINFOW,
            ShellExecuteExW,
        },
        WindowsAndMessaging::SW_HIDE,
    },
};

use crate::{EnableOutcome, RUN_ONCE_VALUE, STORE_FAMILY, close_event};

/// NUL-terminated UTF-16.
pub(crate) fn wide(s: impl AsRef<OsStr>) -> Vec<u16> {
    s.as_ref().encode_wide().chain(std::iter::once(0)).collect()
}

/// The system's text for a Win32 error.
pub(crate) fn win32_text(code: u32) -> String {
    io::Error::from_raw_os_error(code as i32).to_string()
}

/// An owned handle, closed when dropped.
#[derive(Debug)]
pub(crate) struct Handle(HANDLE);

// SAFETY: a kernel handle may be used and closed from any thread.
unsafe impl Send for Handle {}
// SAFETY: as above; the calls made through it are thread-safe.
unsafe impl Sync for Handle {}

impl Handle {
    fn new(h: HANDLE) -> Option<Self> {
        (!h.is_null() && h != INVALID_HANDLE_VALUE).then_some(Self(h))
    }

    pub(crate) fn raw(&self) -> HANDLE {
        self.0
    }

    /// Waits for the handle, at most `timeout`. True when it was signalled.
    pub(crate) fn wait(&self, timeout: Option<Duration>) -> bool {
        let ms = timeout.map_or(u32::MAX, |t| {
            u32::try_from(t.as_millis()).unwrap_or(u32::MAX - 1)
        });
        // SAFETY: a live handle.
        unsafe { WaitForSingleObject(self.0, ms) == WAIT_OBJECT_0 }
    }
}

impl Drop for Handle {
    fn drop(&mut self) {
        // SAFETY: a handle this owns, closed once.
        unsafe { CloseHandle(self.0) };
    }
}

/// A folder's close event, `Local\BeeZip-close-<id>` (crate::close_event). It exists while
/// its owner holds it: the background process, or the process making an extracted copy.
#[derive(Debug)]
pub(crate) struct CloseEvent(Handle);

impl CloseEvent {
    /// Makes the event. One that exists already belongs to another folder: refused.
    pub(crate) fn create(id: &str) -> Result<Self> {
        let name = wide(close_event(id));
        // SAFETY: a NUL-terminated name; a manual-reset event, not set.
        let h = unsafe { CreateEventW(std::ptr::null(), 1, 0, name.as_ptr()) };
        // SAFETY: no preconditions.
        let err = unsafe { GetLastError() };
        let handle = Handle::new(h).ok_or_else(|| {
            Error::new(
                ErrorKind::Io,
                format!("can't make the folder's close event: {}", win32_text(err)),
            )
        })?;
        if err == ERROR_ALREADY_EXISTS {
            return Err(Error::new(
                ErrorKind::Conflict,
                "another folder has this id; try again",
            ));
        }
        Ok(Self(handle))
    }

    /// Waits until the event is set, at most `timeout`. True when it was.
    pub(crate) fn wait(&self, timeout: Option<Duration>) -> bool {
        self.0.wait(timeout)
    }
}

/// Whether the folder whose id is `id` has its owner: its close event exists.
pub(crate) fn is_running(id: &str) -> bool {
    let name = wide(close_event(id));
    // SAFETY: a NUL-terminated name; the handle is closed by `Handle`.
    let h = unsafe { OpenEventW(SYNCHRONIZATION_SYNCHRONIZE, 0, name.as_ptr()) };
    Handle::new(h).is_some()
}

/// Sets the close event of the folder whose id is `id`. False when it doesn't exist.
pub(crate) fn signal_close(id: &str) -> bool {
    let name = wide(close_event(id));
    // SAFETY: a NUL-terminated name; the handle is closed by `Handle`.
    let h = unsafe { OpenEventW(EVENT_MODIFY_STATE, 0, name.as_ptr()) };
    match Handle::new(h) {
        Some(h) => {
            // SAFETY: a live event handle.
            unsafe { SetEvent(h.raw()) };
            true
        }
        None => false,
    }
}

/// A process, to wait for and, as a last resort, end. Only ever one BeeZip started: a
/// folder's background process, by the id its state file gives.
pub(crate) struct Process(Handle);

impl Process {
    pub(crate) fn open(pid: u32) -> Option<Self> {
        // SAFETY: plain call; the handle is closed by `Handle`.
        let h = unsafe {
            OpenProcess(
                PROCESS_SYNCHRONIZE | PROCESS_TERMINATE | PROCESS_QUERY_LIMITED_INFORMATION,
                0,
                pid,
            )
        };
        Handle::new(h).map(Self)
    }

    /// Waits for it to end, at most `timeout`. True when it has.
    pub(crate) fn wait(&self, timeout: Duration) -> bool {
        self.0.wait(Some(timeout))
    }

    pub(crate) fn terminate(&self) {
        // SAFETY: a live process handle opened with PROCESS_TERMINATE.
        unsafe { TerminateProcess(self.0.raw(), 1) };
    }
}

/// Whether the process `pid` runs as an antimalware-protected process (§3.8): Windows says its
/// protection level is `PROTECTION_LEVEL_ANTIMALWARE_LIGHT`. Defender and other registered
/// antivirus programs run so; nothing else can claim it.
pub(crate) fn is_antimalware(pid: u32) -> bool {
    // SAFETY: plain call; the handle is closed by `Handle`.
    let h = unsafe { OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, 0, pid) };
    let Some(h) = Handle::new(h) else {
        return false;
    };
    let mut info = PROCESS_PROTECTION_LEVEL_INFORMATION { ProtectionLevel: 0 };
    // SAFETY: a live process handle and an out struct of the size given.
    let ok = unsafe {
        GetProcessInformation(
            h.raw(),
            ProcessProtectionLevelInfo,
            (&raw mut info).cast(),
            size_of::<PROCESS_PROTECTION_LEVEL_INFORMATION>() as u32,
        )
    };
    ok != 0 && info.ProtectionLevel == PROTECTION_LEVEL_ANTIMALWARE_LIGHT
}

/// A named mutex held while one process cleans up a folder root, so two never remove the same
/// folder. One per root: `Local\BeeZip-open-cleanup-<hash of the root's path>`.
pub(crate) struct CleanupLock(Handle);

impl CleanupLock {
    /// The lock for `root`, or `None` when another process or thread holds it.
    pub(crate) fn try_take(root: &Path) -> Option<Self> {
        // FNV-1a over the folded path: a name for the root, not a secret.
        let hash = root
            .to_string_lossy()
            .to_lowercase()
            .bytes()
            .fold(0xcbf2_9ce4_8422_2325_u64, |h, b| {
                (h ^ u64::from(b)).wrapping_mul(0x0100_0000_01b3)
            });
        let name = wide(format!(r"Local\BeeZip-open-cleanup-{hash:016x}"));
        // SAFETY: a NUL-terminated name.
        let h = Handle::new(unsafe { CreateMutexW(std::ptr::null(), 0, name.as_ptr()) })?;
        // SAFETY: a live mutex handle; abandoned counts as taken.
        let w = unsafe { WaitForSingleObject(h.raw(), 0) };
        (w != WAIT_TIMEOUT).then_some(Self(h))
    }
}

impl Drop for CleanupLock {
    fn drop(&mut self) {
        // SAFETY: the mutex this thread took.
        unsafe { ReleaseMutex(self.0.raw()) };
    }
}

/// Where `dir` really is: for the Microsoft Store copy, AppData may be in the package's own
/// folder (S8). The path as given when it can't be asked.
pub(crate) fn final_path(dir: &Path) -> PathBuf {
    let w = wide(dir);
    // SAFETY: a NUL-terminated path; FILE_FLAG_BACKUP_SEMANTICS opens a folder.
    let h = unsafe {
        CreateFileW(
            w.as_ptr(),
            0,
            FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
            std::ptr::null(),
            OPEN_EXISTING,
            FILE_FLAG_BACKUP_SEMANTICS,
            std::ptr::null_mut(),
        )
    };
    let Some(h) = Handle::new(h) else {
        return dir.to_path_buf();
    };
    let mut buf = vec![0u16; 1024];
    loop {
        // SAFETY: a live handle and a buffer of the length given.
        let n = unsafe { GetFinalPathNameByHandleW(h.raw(), buf.as_mut_ptr(), buf.len() as u32, 0) }
            as usize;
        if n == 0 {
            return dir.to_path_buf();
        }
        if n < buf.len() {
            let s = String::from_utf16_lossy(&buf[..n]);
            let s = match s.strip_prefix(r"\\?\UNC\") {
                Some(rest) => format!(r"\\{rest}"),
                None => s.strip_prefix(r"\\?\").map_or(s.clone(), str::to_owned),
            };
            return PathBuf::from(s);
        }
        buf.resize(n + 1, 0);
    }
}

/// Free bytes on the disk `path` is on; 0 when it can't be asked.
pub(crate) fn free_space(path: &Path) -> u64 {
    let w = wide(path);
    let mut free = 0u64;
    // SAFETY: a NUL-terminated path and out values.
    let ok = unsafe {
        GetDiskFreeSpaceExW(
            w.as_ptr(),
            &mut free,
            std::ptr::null_mut(),
            std::ptr::null_mut(),
        )
    };
    if ok == 0 { 0 } else { free }
}

/// Hides `path`, as the folder root's `.state` is.
pub(crate) fn mark_hidden(path: &Path) {
    let w = wide(path);
    // SAFETY: a NUL-terminated path.
    unsafe {
        let attrs = GetFileAttributesW(w.as_ptr());
        if attrs != INVALID_FILE_ATTRIBUTES && attrs & FILE_ATTRIBUTE_HIDDEN == 0 {
            SetFileAttributesW(w.as_ptr(), attrs | FILE_ATTRIBUTE_HIDDEN);
        }
    }
}

/// Marks `path` not to be indexed (§3.1).
pub(crate) fn mark_not_indexed(path: &Path) {
    let w = wide(path);
    // SAFETY: a NUL-terminated path.
    unsafe {
        let attrs = GetFileAttributesW(w.as_ptr());
        if attrs != INVALID_FILE_ATTRIBUTES {
            SetFileAttributesW(w.as_ptr(), attrs | FILE_ATTRIBUTE_NOT_CONTENT_INDEXED);
        }
    }
}

/// The archive's files held open for reading, without write or delete sharing, while its
/// folder is open (§3.2): nothing changes them underneath it.
pub(crate) fn hold(parts: &[PathBuf]) -> Result<Vec<File>> {
    parts
        .iter()
        .map(|p| {
            std::fs::OpenOptions::new()
                .read(true)
                .share_mode(FILE_SHARE_READ)
                .open(p)
                .map_err(|e| {
                    if e.raw_os_error() == Some(32) {
                        Error::new(
                            ErrorKind::Conflict,
                            format!(
                                "{} is being written by another program; open it as a folder once \
                                 it is done",
                                p.display()
                            ),
                        )
                    } else {
                        Error::io(p.display(), &e)
                    }
                })
        })
        .collect()
}

/// Opens Explorer on `dir`.
pub(crate) fn open_explorer(dir: &Path) {
    let windows =
        std::env::var_os("SystemRoot").map_or_else(|| PathBuf::from(r"C:\Windows"), PathBuf::from);
    let _ = Command::new(windows.join("explorer.exe")).arg(dir).spawn();
}

const CREATE_NO_WINDOW: u32 = 0x0800_0000;
const CREATE_NEW_PROCESS_GROUP: u32 = 0x0000_0200;
const CREATE_BREAKAWAY_FROM_JOB: u32 = 0x0100_0000;

/// A folder's background process, as the process that opened the folder holds it: the ends of
/// its stdin and stdout pipes, and the process.
pub(crate) struct Background {
    pub(crate) stdin: Option<File>,
    pub(crate) stdout: Option<File>,
    process: Handle,
}

impl Background {
    /// Ends it: only when the opener gives up before the folder is there.
    pub(crate) fn kill(&self) {
        // SAFETY: a live process handle CreateProcessW gave, with every access.
        unsafe { TerminateProcess(self.process.raw(), 1) };
    }

    /// Waits for it to end, and gives its exit code.
    pub(crate) fn wait(&self) -> Option<u32> {
        self.process.wait(None);
        let mut code = 0u32;
        // SAFETY: a live process handle and an out value.
        (unsafe { GetExitCodeProcess(self.process.raw(), &mut code) } != 0).then_some(code)
    }
}

/// A pipe: the end the child inherits, and the end that stays here.
fn pipe(child_reads: bool) -> io::Result<(Handle, File)> {
    let attrs = SECURITY_ATTRIBUTES {
        nLength: size_of::<SECURITY_ATTRIBUTES>() as u32,
        lpSecurityDescriptor: std::ptr::null_mut(),
        bInheritHandle: 1,
    };
    let (mut read, mut write): (HANDLE, HANDLE) = (std::ptr::null_mut(), std::ptr::null_mut());
    // SAFETY: out values and an attributes struct.
    if unsafe { CreatePipe(&mut read, &mut write, &attrs, 0) } == 0 {
        return Err(io::Error::last_os_error());
    }
    let (child, ours) = if child_reads {
        (read, write)
    } else {
        (write, read)
    };
    // SAFETY: a handle just made; the end that stays here isn't for the child.
    unsafe { SetHandleInformation(ours, HANDLE_FLAG_INHERIT, 0) };
    // SAFETY: a pipe handle this owns from here on.
    let ours = unsafe { File::from_raw_handle(ours.cast()) };
    let child = Handle::new(child).ok_or_else(io::Error::last_os_error)?;
    Ok((child, ours))
}

/// `"a b" c`: a command line Windows splits back into `args`.
fn command_line(args: &[&OsStr]) -> Vec<u16> {
    let backslash = u16::from(b'\\');
    let quote_mark = u16::from(b'"');
    let mut line: Vec<u16> = Vec::new();
    for (i, arg) in args.iter().enumerate() {
        if i > 0 {
            line.push(u16::from(b' '));
        }
        let units: Vec<u16> = arg.encode_wide().collect();
        let quote = units.is_empty()
            || units
                .iter()
                .any(|&u| u == u16::from(b' ') || u == u16::from(b'\t'));
        if quote {
            line.push(quote_mark);
        }
        // Backslashes are doubled before a quote mark and before the closing quote.
        let mut backslashes = 0;
        for &u in &units {
            if u == backslash {
                backslashes += 1;
                continue;
            }
            let n = if u == quote_mark {
                backslashes * 2 + 1
            } else {
                backslashes
            };
            line.extend(std::iter::repeat_n(backslash, n));
            backslashes = 0;
            line.push(u);
        }
        let n = if quote { backslashes * 2 } else { backslashes };
        line.extend(std::iter::repeat_n(backslash, n));
        if quote {
            line.push(quote_mark);
        }
    }
    line.push(0);
    line
}

/// This process's environment with `ROOT_ENV` set to `root`, as CreateProcessW takes one:
/// sorted, `name=value` each NUL-terminated, a NUL at the end.
fn environment(root: &Path) -> Vec<u16> {
    let mut vars: Vec<(std::ffi::OsString, std::ffi::OsString)> = std::env::vars_os()
        .filter(|(k, _)| !k.eq_ignore_ascii_case(crate::ROOT_ENV))
        .collect();
    vars.push((crate::ROOT_ENV.into(), root.as_os_str().to_owned()));
    vars.sort_by_key(|(k, _)| k.to_string_lossy().to_uppercase());
    let mut block = Vec::new();
    for (k, v) in vars {
        block.extend(k.encode_wide());
        block.push(u16::from(b'='));
        block.extend(v.encode_wide());
        block.push(0);
    }
    block.push(0);
    block
}

/// Starts `program mount --background archive`, hidden, its stdin and stdout pipes here, outside
/// any job the caller is in where Windows allows, so it outlives the caller. It inherits those
/// two pipe ends and nothing else: an inherited handle of the caller's (a terminal's pipe, say)
/// would stay open as long as the folder does.
pub(crate) fn spawn_background(
    program: &Path,
    archive: &Path,
    root: &Path,
    root_env: Option<&Path>,
) -> io::Result<Background> {
    let (child_in, our_in) = pipe(true)?;
    let (child_out, our_out) = pipe(false)?;

    let mut size = 0usize;
    // SAFETY: asks for the size of a list of one attribute.
    unsafe { InitializeProcThreadAttributeList(std::ptr::null_mut(), 1, 0, &mut size) };
    let mut list = vec![0u64; size.div_ceil(8)];
    let attrs: LPPROC_THREAD_ATTRIBUTE_LIST = list.as_mut_ptr().cast();
    // SAFETY: a buffer of the size asked for, aligned for the list.
    if unsafe { InitializeProcThreadAttributeList(attrs, 1, 0, &mut size) } == 0 {
        return Err(io::Error::last_os_error());
    }
    let inherit = [child_in.raw(), child_out.raw()];
    // SAFETY: an initialised list and an array of handles that outlives CreateProcessW.
    let ok = unsafe {
        UpdateProcThreadAttribute(
            attrs,
            0,
            PROC_THREAD_ATTRIBUTE_HANDLE_LIST as usize,
            inherit.as_ptr().cast(),
            size_of_val(&inherit),
            std::ptr::null_mut(),
            std::ptr::null(),
        )
    };
    if ok == 0 {
        let e = io::Error::last_os_error();
        // SAFETY: the list initialised above.
        unsafe { DeleteProcThreadAttributeList(attrs) };
        return Err(e);
    }
    let mut info = STARTUPINFOEXW::default();
    info.StartupInfo.cb = size_of::<STARTUPINFOEXW>() as u32;
    info.StartupInfo.dwFlags = STARTF_USESTDHANDLES;
    info.StartupInfo.hStdInput = child_in.raw();
    info.StartupInfo.hStdOutput = child_out.raw();
    // No stderr: nothing reads it.
    info.StartupInfo.hStdError = std::ptr::null_mut();
    info.lpAttributeList = attrs;

    let mut line = command_line(&[
        program.as_os_str(),
        OsStr::new("mount"),
        OsStr::new("--background"),
        archive.as_os_str(),
    ]);
    let app = wide(program);
    let dir = wide(root);
    let env = root_env.map(environment);
    let base = CREATE_NO_WINDOW
        | CREATE_NEW_PROCESS_GROUP
        | EXTENDED_STARTUPINFO_PRESENT
        | CREATE_UNICODE_ENVIRONMENT;
    let mut created: Option<io::Result<Handle>> = None;
    for flags in [base | CREATE_BREAKAWAY_FROM_JOB, base] {
        let mut pi = PROCESS_INFORMATION::default();
        // SAFETY: NUL-terminated strings, an environment block or null, a filled
        // STARTUPINFOEXW whose list outlives the call, an out struct.
        let ok = unsafe {
            CreateProcessW(
                app.as_ptr(),
                line.as_mut_ptr(),
                std::ptr::null(),
                std::ptr::null(),
                1,
                flags,
                env.as_ref().map_or(std::ptr::null(), |e| e.as_ptr().cast()),
                dir.as_ptr(),
                &info.StartupInfo,
                &mut pi,
            )
        };
        if ok != 0 {
            // SAFETY: the thread handle CreateProcessW gave, not used.
            unsafe { CloseHandle(pi.hThread) };
            created = Some(Handle::new(pi.hProcess).ok_or_else(io::Error::last_os_error));
            break;
        }
        let e = io::Error::last_os_error();
        // A job that doesn't allow breaking away: the child stays in it.
        if e.raw_os_error() != Some(5) || flags == base {
            created = Some(Err(e));
            break;
        }
    }
    // SAFETY: the list initialised above, no longer needed.
    unsafe { DeleteProcThreadAttributeList(attrs) };
    let process = created.unwrap_or_else(|| Err(io::Error::other("no process was made")))?;
    // The child's ends close here: its stdout then ends when the child's does.
    drop((child_in, child_out));
    Ok(Background {
        stdin: Some(our_in),
        stdout: Some(our_out),
        process,
    })
}

const RUN_ONCE: &str = r"Software\Microsoft\Windows\CurrentVersion\RunOnce";

/// Whether this process is the Microsoft Store copy, or a development package of its layout:
/// its package identity is the Store family's. Any other identity isn't: `BeeZip.exe` started
/// from the installer copy's Windows 11 menu runs with the sparse package's, and it is still the
/// installer copy, with its app to run at sign-in and the real HKCU to write (found 2026-12-04:
/// a folder opened from that menu named the Store's alias, which wasn't there, and stayed after a
/// restart).
pub(crate) fn store_copy() -> bool {
    let mut len = 0u32;
    // SAFETY: asks for the name's length only; APPMODEL_ERROR_NO_PACKAGE (15700) without one.
    let e = unsafe { GetCurrentPackageFamilyName(&mut len, std::ptr::null_mut()) };
    if e == APPMODEL_ERROR_NO_PACKAGE || len == 0 {
        return false;
    }
    let mut name = vec![0u16; len as usize];
    // SAFETY: a buffer of the length asked for; `len` gets the length written, NUL included.
    if unsafe { GetCurrentPackageFamilyName(&mut len, name.as_mut_ptr()) } != 0 {
        return false;
    }
    name.truncate((len as usize).saturating_sub(1));
    String::from_utf16_lossy(&name).eq_ignore_ascii_case(STORE_FAMILY)
}

/// The command line the sign-in cleanup runs (§3.2).
/// - The installer's and the portable copy's: the app, `"<dir>\BeeZip.exe"
///   --cleanup-open-folders`, a windowed program, so no console opens at sign-in; it cleans
///   up and exits before any window. A development build's is `beezip-desktop.exe`. Started
///   from the installer copy's Windows 11 menu, with the sparse package's identity, it is the
///   same.
/// - The Microsoft Store copy's: the alias in `%LOCALAPPDATA%\Microsoft\WindowsApps`, `beezip.exe
///   mount --cleanup`, which opens a console for a moment. The package's own programs can't be
///   started from outside it, and only the alias is declared; through it the cleanup sees the
///   package's view of AppData (S8).
/// - Otherwise this `beezip.exe`, `mount --cleanup`.
pub(crate) fn run_once_command(store: bool) -> Option<String> {
    if store {
        let alias = dirs::data_local_dir()?
            .join("Microsoft")
            .join("WindowsApps")
            .join("beezip.exe");
        return Some(format!("\"{}\" mount --cleanup", alias.display()));
    }
    let exe = std::env::current_exe().ok()?;
    Some(match app_beside(&exe) {
        Some(app) => format!("\"{}\" {}", app.display(), crate::CLEANUP_ARG),
        None => format!("\"{}\" mount --cleanup", exe.display()),
    })
}

/// The app beside the CLI at `exe`: `<dir>\BeeZip.exe` for `<dir>\bin\beezip.exe`, and in a
/// development build `beezip-desktop.exe` in the same folder.
pub(crate) fn app_beside(exe: &Path) -> Option<PathBuf> {
    let dir = exe.parent()?;
    let in_bin = dir
        .file_name()
        .is_some_and(|n| n.eq_ignore_ascii_case("bin"));
    let candidates = [
        in_bin
            .then(|| dir.parent().map(|d| d.join("BeeZip.exe")))
            .flatten(),
        Some(dir.join("beezip-desktop.exe")),
    ];
    candidates.into_iter().flatten().find(|p| p.is_file())
}

/// `%SystemRoot%\System32\reg.exe` with `args`, hidden. The Store copy's own HKCU writes go to
/// the package's private hive, which Windows never runs at sign-in; reg.exe from System32,
/// started by it, writes the real key (found by the manual checks, 2026-12-03). The sparse
/// package turns that redirection off, so its processes write the key themselves.
fn reg(args: &[&str]) {
    let windows =
        std::env::var_os("SystemRoot").map_or_else(|| PathBuf::from(r"C:\Windows"), PathBuf::from);
    let _ = Command::new(windows.join("System32").join("reg.exe"))
        .args(args)
        .stdin(std::process::Stdio::null())
        .stdout(std::process::Stdio::null())
        .stderr(std::process::Stdio::null())
        .creation_flags(CREATE_NO_WINDOW)
        .status();
}

/// Sets the RunOnce value (§3.2), with [`run_once_command`]'s command line.
pub(crate) fn set_run_once() {
    let store = store_copy();
    let Some(command) = run_once_command(store) else {
        return;
    };
    if store {
        let key = format!(r"HKCU\{RUN_ONCE}");
        reg(&[
            "add",
            &key,
            "/v",
            RUN_ONCE_VALUE,
            "/t",
            "REG_SZ",
            "/d",
            &command,
            "/f",
        ]);
    } else if let Ok(key) = windows_registry::CURRENT_USER.create(RUN_ONCE) {
        let _ = key.set_string(RUN_ONCE_VALUE, &command);
    }
}

/// Removes the RunOnce value, once no folder is open.
pub(crate) fn remove_run_once() {
    if store_copy() {
        let key = format!(r"HKCU\{RUN_ONCE}");
        reg(&["delete", &key, "/v", RUN_ONCE_VALUE, "/f"]);
    } else if let Ok(key) = windows_registry::CURRENT_USER.create(RUN_ONCE) {
        let _ = key.remove_value(RUN_ONCE_VALUE);
    }
}

/// Windows' build number: 17763 is Windows 10 1809, the first with ProjFS.
pub(crate) fn windows_build() -> u32 {
    windows_registry::LOCAL_MACHINE
        .open(r"SOFTWARE\Microsoft\Windows NT\CurrentVersion")
        .and_then(|k| k.get_string("CurrentBuildNumber"))
        .ok()
        .and_then(|s| s.trim().parse().ok())
        .unwrap_or(0)
}

/// Whether the `PrjFlt` minifilter's service runs: `Ok(false)` when it exists and doesn't,
/// `Err` with the Win32 error when it can't be found.
pub(crate) fn prjflt_running() -> std::result::Result<bool, u32> {
    // SAFETY: plain service-manager calls; every handle opened is closed.
    unsafe {
        let scm = OpenSCManagerW(std::ptr::null(), std::ptr::null(), SC_MANAGER_CONNECT);
        if scm.is_null() {
            return Err(GetLastError());
        }
        let name = wide("PrjFlt");
        let svc = OpenServiceW(scm, name.as_ptr(), SERVICE_QUERY_STATUS);
        if svc.is_null() {
            let e = GetLastError();
            CloseServiceHandle(scm);
            return Err(e);
        }
        let mut st = SERVICE_STATUS::default();
        let ok = QueryServiceStatus(svc, &mut st) != 0;
        CloseServiceHandle(svc);
        CloseServiceHandle(scm);
        Ok(ok && st.dwCurrentState == SERVICE_RUNNING)
    }
}

/// The exit code `dism` gives when it wants a restart.
const RESTART_NEEDED: u32 = 3010;

/// Turns ProjFS on with `dism`, elevated: Windows asks for permission once (§3.3).
pub(crate) fn enable() -> Result<EnableOutcome> {
    let windows =
        std::env::var_os("SystemRoot").map_or_else(|| PathBuf::from(r"C:\Windows"), PathBuf::from);
    let file = wide(windows.join("System32").join("dism.exe"));
    let verb = wide("runas");
    let params = wide("/Online /Enable-Feature /FeatureName:Client-ProjFS /NoRestart /Quiet");
    let mut info = SHELLEXECUTEINFOW {
        cbSize: size_of::<SHELLEXECUTEINFOW>() as u32,
        fMask: SEE_MASK_NOCLOSEPROCESS | SEE_MASK_NOASYNC | SEE_MASK_FLAG_NO_UI,
        lpVerb: verb.as_ptr(),
        lpFile: file.as_ptr(),
        lpParameters: params.as_ptr(),
        nShow: SW_HIDE,
        ..Default::default()
    };
    // SAFETY: a filled struct whose strings outlive the call.
    if unsafe { ShellExecuteExW(&mut info) } == 0 {
        // SAFETY: no preconditions.
        let e = unsafe { GetLastError() };
        if e == ERROR_CANCELLED {
            return Ok(EnableOutcome::Declined);
        }
        return Err(Error::new(
            ErrorKind::Io,
            format!("couldn't start dism to turn ProjFS on: {}", win32_text(e)),
        ));
    }
    let Some(process) = Handle::new(info.hProcess) else {
        return Err(Error::new(ErrorKind::Io, "dism started without a process"));
    };
    process.wait(None);
    let mut code = 0u32;
    // SAFETY: a live process handle and an out value.
    unsafe { GetExitCodeProcess(process.raw(), &mut code) };
    outcome(code, || {
        crate::projfs::status_now().projfs == crate::ProjFs::On
    })
}

/// What `dism`'s exit code means; `on` says whether ProjFS works now.
pub(crate) fn outcome(code: u32, on: impl FnOnce() -> bool) -> Result<EnableOutcome> {
    match code {
        0 if on() => Ok(EnableOutcome::On),
        0 | RESTART_NEEDED => Ok(EnableOutcome::RestartNeeded),
        _ => Err(Error::new(
            ErrorKind::Io,
            format!("dism couldn't turn ProjFS on: exit code {code}"),
        )),
    }
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    #[test]
    fn dism_exit_codes() {
        assert_eq!(outcome(0, || true).unwrap(), EnableOutcome::On);
        assert_eq!(outcome(0, || false).unwrap(), EnableOutcome::RestartNeeded);
        assert_eq!(
            outcome(3010, || true).unwrap(),
            EnableOutcome::RestartNeeded
        );
        assert_eq!(outcome(87, || true).unwrap_err().kind, ErrorKind::Io);
    }

    #[test]
    fn events_say_whether_their_owner_runs() {
        let id = format!("test-{}", std::process::id());
        assert!(!is_running(&id));
        let event = CloseEvent::create(&id).unwrap();
        assert!(is_running(&id));
        assert!(CloseEvent::create(&id).is_err(), "one owner");
        assert!(!event.wait(Some(Duration::from_millis(1))));
        assert!(signal_close(&id));
        assert!(event.wait(Some(Duration::from_millis(1))));
        drop(event);
        assert!(!is_running(&id));
        assert!(!signal_close(&id));
    }

    #[test]
    fn command_lines_split_back() {
        let line = |args: &[&str]| {
            let os: Vec<&OsStr> = args.iter().map(OsStr::new).collect();
            let w = command_line(&os);
            String::from_utf16_lossy(&w[..w.len() - 1])
        };
        assert_eq!(line(&["a", "b"]), "a b");
        assert_eq!(
            line(&[r"C:\Program Files\x.exe", "m"]),
            r#""C:\Program Files\x.exe" m"#
        );
        assert_eq!(line(&[r"C:\a b\"]), r#""C:\a b\\""#);
        assert_eq!(line(&[r#"say "hi""#]), r#""say \"hi\"""#);
        assert_eq!(line(&[""]), r#""""#);
    }

    /// The tests' process has no package identity: it isn't the Store copy, so the sign-in
    /// cleanup runs a program beside this one, never the Store's alias.
    #[test]
    fn without_the_stores_identity_the_cleanup_isnt_the_alias() {
        assert!(!store_copy());
        let store = run_once_command(true).unwrap();
        assert!(store.ends_with(r#"\Microsoft\WindowsApps\beezip.exe" mount --cleanup"#));
        let ours = run_once_command(false).unwrap();
        assert!(!ours.contains("WindowsApps"), "{ours}");
    }

    #[test]
    fn this_process_isnt_antimalware() {
        assert!(!is_antimalware(std::process::id()));
        assert!(!is_antimalware(0));
    }

    #[test]
    fn the_cleanup_lock_is_one_holders() {
        let root = Path::new(r"C:\nowhere\Open");
        let a = CleanupLock::try_take(root);
        assert!(a.is_some());
        // Another thread doesn't get it while it is held; another root's is free.
        std::thread::scope(|s| {
            s.spawn(|| {
                assert!(CleanupLock::try_take(root).is_none());
                assert!(CleanupLock::try_take(Path::new(r"C:\elsewhere")).is_some());
            });
        });
        drop(a);
        std::thread::scope(|s| {
            s.spawn(|| assert!(CleanupLock::try_take(root).is_some()));
        });
    }
}
