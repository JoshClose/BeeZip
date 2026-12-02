//! Keeping a reader bug away from the user's files (docs/M16.md §3, decision 3).
//!
//! - **The installer's copy** runs in Windows' preview host at low integrity (spike 2): it can
//!   read, and write almost nowhere.
//! - **The Store copy's host is medium** (spike 7). There the reading thread impersonates a
//!   low-integrity copy of the process's token ([`lower_thread`]) before it opens anything.
//! - **Spools:** low integrity can't write `%TEMP%`, so the readers' spools go to
//!   `%USERPROFILE%\AppData\LocalLow\BeeZip\Preview` ([`prepare_spool`]), emptied once per
//!   process and labelled low, so a lowered thread in a medium host can write there too.

use std::path::{Path, PathBuf};
use std::sync::{Once, OnceLock};

use windows::Win32::Foundation::{ERROR_SUCCESS, HANDLE, HLOCAL, LocalFree, WIN32_ERROR};
use windows::Win32::Security::Authorization::{
    ConvertStringSecurityDescriptorToSecurityDescriptorW, SDDL_REVISION_1, SE_FILE_OBJECT,
    SetNamedSecurityInfoW,
};
use windows::Win32::Security::{
    ACL, CreateWellKnownSid, DuplicateTokenEx, GetSecurityDescriptorSacl, GetSidSubAuthority,
    GetSidSubAuthorityCount, GetTokenInformation, LABEL_SECURITY_INFORMATION, PSECURITY_DESCRIPTOR,
    PSID, RevertToSelf, SID_AND_ATTRIBUTES, SecurityImpersonation, SetTokenInformation,
    TOKEN_ADJUST_DEFAULT, TOKEN_DUPLICATE, TOKEN_IMPERSONATE, TOKEN_MANDATORY_LABEL, TOKEN_QUERY,
    TokenImpersonation, TokenIntegrityLevel, WinLowLabelSid,
};
use windows::Win32::System::Com::CoTaskMemFree;
use windows::Win32::System::SystemServices::{SE_GROUP_INTEGRITY, SECURITY_MANDATORY_LOW_RID};
use windows::Win32::System::Threading::{
    GetCurrentProcess, GetCurrentThread, OpenProcessToken, OpenThreadToken, SetThreadToken,
};
use windows::Win32::UI::Shell::{FOLDERID_LocalAppDataLow, KF_FLAG_DEFAULT, SHGetKnownFolderPath};
use windows_core::{BOOL, HSTRING, Owned, w};

/// Low integrity's RID, `S-1-16-4096`.
pub const LOW: u32 = SECURITY_MANDATORY_LOW_RID as u32;

/// The process's integrity level, as its RID (`0x1000` low, `0x2000` medium).
pub fn process_integrity() -> u32 {
    static LEVEL: OnceLock<u32> = OnceLock::new();
    *LEVEL.get_or_init(|| {
        let mut token = HANDLE::default();
        // SAFETY: the pseudo-handle needs no closing; `token` receives a handle owned below.
        if unsafe { OpenProcessToken(GetCurrentProcess(), TOKEN_QUERY, &mut token) }.is_err() {
            // Unknown: assume the worst, so the reading thread is lowered.
            return u32::MAX;
        }
        // SAFETY: a handle OpenProcessToken just returned, closed once.
        let token = unsafe { Owned::new(token) };
        integrity_of(*token).unwrap_or(u32::MAX)
    })
}

/// The integrity level the current thread acts with: its impersonation token's, or the
/// process's.
pub fn thread_integrity() -> Option<u32> {
    let mut token = HANDLE::default();
    // SAFETY: the pseudo-handle needs no closing; opened as self, so the check uses the
    // process's own rights whatever the thread impersonates.
    if unsafe { OpenThreadToken(GetCurrentThread(), TOKEN_QUERY, true, &mut token) }.is_err() {
        return Some(process_integrity());
    }
    // SAFETY: a handle OpenThreadToken just returned, closed once.
    let token = unsafe { Owned::new(token) };
    integrity_of(*token)
}

fn integrity_of(token: HANDLE) -> Option<u32> {
    let mut need = 0u32;
    // SAFETY: a size query: no buffer, `need` receives the size.
    let _ = unsafe { GetTokenInformation(token, TokenIntegrityLevel, None, 0, &mut need) };
    if need == 0 {
        return None;
    }
    // u64s, so the TOKEN_MANDATORY_LABEL at its start is aligned.
    let mut buf = vec![0u64; (need as usize).div_ceil(8)];
    // SAFETY: `buf` holds `need` writable bytes.
    unsafe {
        GetTokenInformation(
            token,
            TokenIntegrityLevel,
            Some(buf.as_mut_ptr().cast()),
            need,
            &mut need,
        )
    }
    .ok()?;
    // SAFETY: on success the buffer starts with a TOKEN_MANDATORY_LABEL whose SID points into
    // the same buffer; the SID's sub-authority count bounds the index read.
    unsafe {
        let label = &*buf.as_ptr().cast::<TOKEN_MANDATORY_LABEL>();
        let sid = label.Label.Sid;
        let count = *GetSidSubAuthorityCount(sid);
        if count == 0 {
            return None;
        }
        Some(*GetSidSubAuthority(sid, u32::from(count) - 1))
    }
}

/// The reading thread's impersonation of a low-integrity token, ended when dropped.
pub struct Lowered(());

impl Drop for Lowered {
    fn drop(&mut self) {
        // SAFETY: ends this thread's impersonation, which `lower_thread` started.
        let _ = unsafe { RevertToSelf() };
    }
}

/// Lowers the calling thread to low integrity when the process runs above it (the Store copy).
/// `None` when the process is low already (the installer's copy).
pub fn lower_thread() -> windows_core::Result<Option<Lowered>> {
    if process_integrity() <= LOW {
        return Ok(None);
    }
    let mut process = HANDLE::default();
    // SAFETY: the pseudo-handle needs no closing; `process` receives a handle owned below.
    unsafe {
        OpenProcessToken(
            GetCurrentProcess(),
            TOKEN_DUPLICATE | TOKEN_QUERY,
            &mut process,
        )
    }?;
    // SAFETY: as above.
    let process = unsafe { Owned::new(process) };
    let mut copy = HANDLE::default();
    // SAFETY: an impersonation copy of our own token, owned below.
    unsafe {
        DuplicateTokenEx(
            *process,
            TOKEN_IMPERSONATE | TOKEN_QUERY | TOKEN_ADJUST_DEFAULT,
            None,
            SecurityImpersonation,
            TokenImpersonation,
            &mut copy,
        )
    }?;
    // SAFETY: as above.
    let copy = unsafe { Owned::new(copy) };
    // u32s keep the SID aligned; 68 bytes is SECURITY_MAX_SID_SIZE.
    let mut sid = [0u32; 17];
    let mut len = size_of_val(&sid) as u32;
    let psid = PSID(sid.as_mut_ptr().cast());
    // SAFETY: `sid` holds `len` writable bytes.
    unsafe { CreateWellKnownSid(WinLowLabelSid, None, Some(psid), &mut len) }?;
    let label = TOKEN_MANDATORY_LABEL {
        Label: SID_AND_ATTRIBUTES {
            Sid: psid,
            Attributes: SE_GROUP_INTEGRITY as u32,
        },
    };
    // SAFETY: the label and the SID it points to live until the call returns; the length
    // counts both, as SetTokenInformation expects.
    unsafe {
        SetTokenInformation(
            *copy,
            TokenIntegrityLevel,
            (&raw const label).cast(),
            size_of::<TOKEN_MANDATORY_LABEL>() as u32 + len,
        )
    }?;
    // SAFETY: the current thread takes its own reference to the token, so `copy` may close.
    unsafe { SetThreadToken(None, Some(*copy)) }?;
    Ok(Some(Lowered(())))
}

/// Sends the readers' spools to the preview's own folder, once per process, before the first
/// reading thread starts: created, emptied of what an earlier host left, and labelled low.
pub fn prepare_spool() {
    static ONCE: Once = Once::new();
    ONCE.call_once(|| {
        let Some(dir) = spool_path() else { return };
        if std::fs::create_dir_all(&dir).is_err() {
            return;
        }
        if let Ok(entries) = std::fs::read_dir(&dir) {
            for entry in entries.flatten() {
                let path = entry.path();
                // Another host's spool still open stays; nothing here may fail the preview.
                let _ = if path.is_dir() {
                    std::fs::remove_dir_all(&path)
                } else {
                    std::fs::remove_file(&path)
                };
            }
        }
        if process_integrity() > LOW {
            let _ = label_low(&dir);
        }
        beezip_core::safefs::set_spool_dir(dir);
    });
}

/// `%USERPROFILE%\AppData\LocalLow\BeeZip\Preview`. Debug builds take `BEEZIP_PREVIEW_SPOOL`
/// instead, so tests leave the real one alone.
fn spool_path() -> Option<PathBuf> {
    if cfg!(debug_assertions)
        && let Ok(dir) = std::env::var("BEEZIP_PREVIEW_SPOOL")
        && !dir.is_empty()
    {
        return Some(PathBuf::from(dir));
    }
    // SAFETY: the returned string is CoTaskMemAlloc'd, read and freed once.
    let low = unsafe {
        let p = SHGetKnownFolderPath(&FOLDERID_LocalAppDataLow, KF_FLAG_DEFAULT, None).ok()?;
        let s = p.to_string();
        CoTaskMemFree(Some(p.0.cast_const().cast()));
        s.ok()?
    };
    Some(Path::new(&low).join("BeeZip").join("Preview"))
}

/// Gives `dir` a low mandatory label that its files and folders inherit, so a thread lowered to
/// low integrity may write there.
fn label_low(dir: &Path) -> windows_core::Result<()> {
    let mut sd = PSECURITY_DESCRIPTOR::default();
    // SAFETY: `sd` receives a LocalAlloc'd descriptor, freed below.
    unsafe {
        ConvertStringSecurityDescriptorToSecurityDescriptorW(
            w!("S:(ML;OICI;NW;;;LW)"),
            SDDL_REVISION_1,
            &mut sd,
            None,
        )
    }?;
    let mut present = BOOL(0);
    let mut defaulted = BOOL(0);
    let mut sacl: *mut ACL = std::ptr::null_mut();
    // SAFETY: `sd` is the descriptor just made; `sacl` points into it while it lives.
    let found = unsafe { GetSecurityDescriptorSacl(sd, &mut present, &mut sacl, &mut defaulted) };
    let rc = if found.is_ok() && present.as_bool() {
        // SAFETY: as above; the path is a live HSTRING.
        unsafe {
            SetNamedSecurityInfoW(
                &HSTRING::from(dir.as_os_str()),
                SE_FILE_OBJECT,
                LABEL_SECURITY_INFORMATION,
                None,
                None,
                None,
                Some(sacl),
            )
        }
    } else {
        WIN32_ERROR(1)
    };
    // SAFETY: freed once, after its last use.
    unsafe { LocalFree(Some(HLOCAL(sd.0))) };
    if rc == ERROR_SUCCESS {
        Ok(())
    } else {
        Err(rc.to_hresult().into())
    }
}
