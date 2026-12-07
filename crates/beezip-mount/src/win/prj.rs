//! `ProjectedFSLib.dll`, loaded at run time (docs/M18.md S2).
//!
//! `windows-sys` declares the `Prj*` functions with `raw-dylib` imports, so a program calling
//! one imports `ProjectedFSLib.dll` and doesn't start at all where ProjFS is off (0xC0000135,
//! before `main`). Here the DLL is loaded from System32 only, and its functions are typed
//! function pointers that copy `windows-sys`'s signatures; `windows-sys` still gives the
//! structs and constants. Functions returning `BOOLEAN` return `u8` here (the same ABI), so a
//! value other than 0 or 1 can't be undefined behaviour.

use std::{ffi::c_void, path::Path, sync::OnceLock};

use windows_sys::{
    Win32::{
        Foundation::{GetLastError, HMODULE},
        Storage::ProjectedFileSystem::{
            PRJ_CALLBACKS, PRJ_DIR_ENTRY_BUFFER_HANDLE, PRJ_FILE_BASIC_INFO, PRJ_FILE_STATE,
            PRJ_NAMESPACE_VIRTUALIZATION_CONTEXT, PRJ_PLACEHOLDER_INFO,
            PRJ_PLACEHOLDER_VERSION_INFO, PRJ_STARTVIRTUALIZING_OPTIONS, PRJ_UPDATE_FAILURE_CAUSES,
            PRJ_UPDATE_TYPES, PRJ_VIRTUALIZATION_INSTANCE_INFO,
        },
        System::LibraryLoader::{GetProcAddress, LOAD_LIBRARY_SEARCH_SYSTEM32, LoadLibraryExW},
    },
    core::{GUID, HRESULT, PCWSTR},
};

use super::sys::{wide, win32_text};

type Ctx = PRJ_NAMESPACE_VIRTUALIZATION_CONTEXT;

pub(crate) type FnAllocateAlignedBuffer = unsafe extern "system" fn(Ctx, usize) -> *mut c_void;
pub(crate) type FnFreeAlignedBuffer = unsafe extern "system" fn(*const c_void);
pub(crate) type FnDeleteFile = unsafe extern "system" fn(
    Ctx,
    PCWSTR,
    PRJ_UPDATE_TYPES,
    *mut PRJ_UPDATE_FAILURE_CAUSES,
) -> HRESULT;
pub(crate) type FnDoesNameContainWildCards = unsafe extern "system" fn(PCWSTR) -> u8;
pub(crate) type FnFileNameCompare = unsafe extern "system" fn(PCWSTR, PCWSTR) -> i32;
pub(crate) type FnFileNameMatch = unsafe extern "system" fn(PCWSTR, PCWSTR) -> u8;
pub(crate) type FnFillDirEntryBuffer = unsafe extern "system" fn(
    PCWSTR,
    *const PRJ_FILE_BASIC_INFO,
    PRJ_DIR_ENTRY_BUFFER_HANDLE,
) -> HRESULT;
pub(crate) type FnGetOnDiskFileState =
    unsafe extern "system" fn(PCWSTR, *mut PRJ_FILE_STATE) -> HRESULT;
pub(crate) type FnGetVirtualizationInstanceInfo =
    unsafe extern "system" fn(Ctx, *mut PRJ_VIRTUALIZATION_INSTANCE_INFO) -> HRESULT;
pub(crate) type FnMarkDirectoryAsPlaceholder = unsafe extern "system" fn(
    PCWSTR,
    PCWSTR,
    *const PRJ_PLACEHOLDER_VERSION_INFO,
    *const GUID,
) -> HRESULT;
pub(crate) type FnStartVirtualizing = unsafe extern "system" fn(
    PCWSTR,
    *const PRJ_CALLBACKS,
    *const c_void,
    *const PRJ_STARTVIRTUALIZING_OPTIONS,
    *mut Ctx,
) -> HRESULT;
pub(crate) type FnStopVirtualizing = unsafe extern "system" fn(Ctx);
pub(crate) type FnWriteFileData =
    unsafe extern "system" fn(Ctx, *const GUID, *const c_void, u64, u32) -> HRESULT;
pub(crate) type FnWritePlaceholderInfo =
    unsafe extern "system" fn(Ctx, PCWSTR, *const PRJ_PLACEHOLDER_INFO, u32) -> HRESULT;

/// The DLL's functions.
pub(crate) struct Prj {
    pub(crate) allocate_aligned_buffer: FnAllocateAlignedBuffer,
    pub(crate) free_aligned_buffer: FnFreeAlignedBuffer,
    pub(crate) delete_file: FnDeleteFile,
    pub(crate) does_name_contain_wild_cards: FnDoesNameContainWildCards,
    pub(crate) file_name_compare: FnFileNameCompare,
    pub(crate) file_name_match: FnFileNameMatch,
    pub(crate) fill_dir_entry_buffer: FnFillDirEntryBuffer,
    pub(crate) get_on_disk_file_state: FnGetOnDiskFileState,
    pub(crate) get_virtualization_instance_info: FnGetVirtualizationInstanceInfo,
    pub(crate) mark_directory_as_placeholder: FnMarkDirectoryAsPlaceholder,
    pub(crate) start_virtualizing: FnStartVirtualizing,
    pub(crate) stop_virtualizing: FnStopVirtualizing,
    pub(crate) write_file_data: FnWriteFileData,
    pub(crate) write_placeholder_info: FnWritePlaceholderInfo,
}

/// Why the DLL can't be used.
#[derive(Debug, Clone)]
pub(crate) enum LoadError {
    /// LoadLibraryExW failed: ERROR_MOD_NOT_FOUND (126) when ProjFS is off.
    Dll(u32),
    MissingExport(&'static str),
}

impl std::fmt::Display for LoadError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            Self::Dll(126) => f.write_str("ProjectedFSLib.dll isn't in System32"),
            Self::Dll(code) => write!(
                f,
                "ProjectedFSLib.dll can't be loaded: {}",
                win32_text(*code)
            ),
            Self::MissingExport(name) => write!(f, "ProjectedFSLib.dll has no {name}"),
        }
    }
}

static PRJ: OnceLock<Prj> = OnceLock::new();

/// Loads the DLL, once it's there; later calls give the same one. A failure isn't kept: ProjFS
/// turned on while the app runs is used at once, with no restart (§3.3).
pub(crate) fn load() -> Result<&'static Prj, LoadError> {
    once_loaded(&PRJ, load_now)
}

/// `cell`'s value, or `load`'s, kept only when it succeeds.
fn once_loaded<T, E>(cell: &OnceLock<T>, load: impl FnOnce() -> Result<T, E>) -> Result<&T, E> {
    if let Some(v) = cell.get() {
        return Ok(v);
    }
    let v = load()?;
    Ok(cell.get_or_init(|| v))
}

/// The DLL as a `beezip_core` error: `BackendUnavailable` when ProjFS is off.
pub(crate) fn load_or_err() -> beezip_core::Result<&'static Prj> {
    load().map_err(|e| {
        beezip_core::Error::new(
            beezip_core::ErrorKind::BackendUnavailable,
            format!("Windows' Projected File System is off ({e}); `folder.enable` turns it on"),
        )
    })
}

fn load_now() -> Result<Prj, LoadError> {
    let name = wide("ProjectedFSLib.dll");
    // SAFETY: a NUL-terminated name; System32 only, so no DLL planted beside the program or in
    // the current folder is picked up.
    let module: HMODULE = unsafe {
        LoadLibraryExW(
            name.as_ptr(),
            std::ptr::null_mut(),
            LOAD_LIBRARY_SEARCH_SYSTEM32,
        )
    };
    if module.is_null() {
        // SAFETY: no preconditions.
        return Err(LoadError::Dll(unsafe { GetLastError() }));
    }
    macro_rules! sym {
        ($name:literal, $ty:ty) => {{
            // SAFETY: a NUL-terminated ANSI name.
            let p = unsafe { GetProcAddress(module, concat!($name, "\0").as_ptr()) };
            match p {
                // SAFETY: the export has the signature windows-sys declares for it, which the
                // target type copies; function pointers all have the same size.
                Some(f) => unsafe {
                    std::mem::transmute::<unsafe extern "system" fn() -> isize, $ty>(f)
                },
                None => return Err(LoadError::MissingExport($name)),
            }
        }};
    }
    Ok(Prj {
        allocate_aligned_buffer: sym!("PrjAllocateAlignedBuffer", FnAllocateAlignedBuffer),
        free_aligned_buffer: sym!("PrjFreeAlignedBuffer", FnFreeAlignedBuffer),
        delete_file: sym!("PrjDeleteFile", FnDeleteFile),
        does_name_contain_wild_cards: sym!(
            "PrjDoesNameContainWildCards",
            FnDoesNameContainWildCards
        ),
        file_name_compare: sym!("PrjFileNameCompare", FnFileNameCompare),
        file_name_match: sym!("PrjFileNameMatch", FnFileNameMatch),
        fill_dir_entry_buffer: sym!("PrjFillDirEntryBuffer", FnFillDirEntryBuffer),
        get_on_disk_file_state: sym!("PrjGetOnDiskFileState", FnGetOnDiskFileState),
        get_virtualization_instance_info: sym!(
            "PrjGetVirtualizationInstanceInfo",
            FnGetVirtualizationInstanceInfo
        ),
        mark_directory_as_placeholder: sym!(
            "PrjMarkDirectoryAsPlaceholder",
            FnMarkDirectoryAsPlaceholder
        ),
        start_virtualizing: sym!("PrjStartVirtualizing", FnStartVirtualizing),
        stop_virtualizing: sym!("PrjStopVirtualizing", FnStopVirtualizing),
        write_file_data: sym!("PrjWriteFileData", FnWriteFileData),
        write_placeholder_info: sym!("PrjWritePlaceholderInfo", FnWritePlaceholderInfo),
    })
}

/// `PrjFileNameCompare`: the file system's order. Both names NUL-terminated; only after
/// [`load`] succeeded.
pub(crate) fn cmp(a: &[u16], b: &[u16]) -> std::cmp::Ordering {
    debug_assert!(a.last() == Some(&0) && b.last() == Some(&0));
    match load() {
        // SAFETY: both NUL-terminated.
        Ok(p) => unsafe { (p.file_name_compare)(a.as_ptr(), b.as_ptr()) }.cmp(&0),
        Err(_) => crate::tree::cmp_folded(a, b),
    }
}

/// `PrjGetOnDiskFileState` for `path`: its `PRJ_FILE_STATE` bits, or `None` when it can't be
/// asked (no such file, or no ProjFS).
pub(crate) fn on_disk_state(path: &Path) -> Option<PRJ_FILE_STATE> {
    let prj = load().ok()?;
    let w = wide(path);
    let mut state: PRJ_FILE_STATE = 0;
    // SAFETY: a NUL-terminated path and an out value.
    let hr = unsafe { (prj.get_on_disk_file_state)(w.as_ptr(), &mut state) };
    (hr == 0).then_some(state)
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    #[test]
    fn a_failed_load_is_tried_again_and_a_success_kept() {
        let cell = OnceLock::new();
        assert_eq!(once_loaded(&cell, || Err::<u32, _>(126)), Err(126));
        // ProjFS turned on since: loaded now, with no restart.
        assert_eq!(once_loaded(&cell, || Ok::<_, u32>(1)), Ok(&1));
        assert_eq!(
            once_loaded(&cell, || -> Result<u32, u32> { panic!("loaded again") }),
            Ok(&1)
        );
    }
}
