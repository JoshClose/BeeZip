//! Small Win32 helpers for the window: the DLL's own module, its Common Controls 6 activation
//! context, per-monitor DPI awareness, and text in and out of UTF-16.

use std::sync::OnceLock;

use windows::Win32::Foundation::{COLORREF, CloseHandle, HANDLE, HMODULE, HWND};
use windows::Win32::System::ApplicationInstallationAndServicing::{
    ACTCTXW, ActivateActCtx, CreateActCtxW, DeactivateActCtx,
};
use windows::Win32::System::LibraryLoader::{
    GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS, GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
    GetModuleFileNameW, GetModuleHandleExW, GetModuleHandleW, GetProcAddress,
};
use windows::Win32::System::Threading::{OpenProcess, PROCESS_QUERY_LIMITED_INFORMATION};
use windows::Win32::UI::HiDpi::{
    DPI_AWARENESS_CONTEXT, DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2, DPI_AWARENESS_UNAWARE,
    GetAwarenessFromDpiAwarenessContext, GetWindowDpiAwarenessContext,
    SetThreadDpiAwarenessContext,
};
use windows::Win32::UI::WindowsAndMessaging::{GA_ROOT, GetAncestor, GetWindowThreadProcessId};
use windows_core::{PCWSTR, PWSTR, s, w};

// winbase.h's, which the windows crate keeps in another feature.
const ACTCTX_FLAG_RESOURCE_NAME_VALID: u32 = 0x8;
const ACTCTX_FLAG_HMODULE_VALID: u32 = 0x80;

/// This DLL.
pub fn module() -> HMODULE {
    let mut this = HMODULE::default();
    // SAFETY: the address of a function in this DLL names it; the reference count is left alone.
    let _ = unsafe {
        GetModuleHandleExW(
            GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
            PCWSTR(module as *const () as *const u16),
            &mut this,
        )
    };
    this
}

/// The folder this DLL is in: the installed app's.
pub fn module_dir() -> Option<std::path::PathBuf> {
    let mut buf = vec![0u16; 1024];
    loop {
        // SAFETY: a writable buffer of the length given.
        let n = unsafe { GetModuleFileNameW(Some(module()), &mut buf) } as usize;
        if n == 0 {
            return None;
        }
        if n < buf.len() {
            let path = std::path::PathBuf::from(String::from_utf16_lossy(&buf[..n]));
            return path.parent().map(std::path::Path::to_path_buf);
        }
        if buf.len() >= 32 * 1024 {
            return None;
        }
        buf.resize(buf.len() * 2, 0);
    }
}

/// Runs `f` inside the activation context of the DLL's own manifest (resource 2, build.rs), so
/// the controls it makes are Common Controls 6's, themed, whatever the host's manifest asks for.
pub fn with_controls6<T>(f: impl FnOnce() -> T) -> T {
    static CONTEXT: OnceLock<Option<isize>> = OnceLock::new();
    let context = *CONTEXT.get_or_init(|| {
        let act = ACTCTXW {
            cbSize: size_of::<ACTCTXW>() as u32,
            dwFlags: ACTCTX_FLAG_HMODULE_VALID | ACTCTX_FLAG_RESOURCE_NAME_VALID,
            // MAKEINTRESOURCE(2), ISOLATIONAWARE_MANIFEST_RESOURCE_ID.
            lpResourceName: PCWSTR(std::ptr::without_provenance(2)),
            hModule: module(),
            ..Default::default()
        };
        // SAFETY: `act` is filled as CreateActCtxW expects. The context lives as long as the
        // process: the controls made in it keep referring to it.
        unsafe { CreateActCtxW(&act) }.ok().map(|h| h.0 as isize)
    });
    let mut cookie = 0usize;
    // SAFETY: a context made above; deactivated below with its cookie.
    let active = context
        .is_some_and(|h| unsafe { ActivateActCtx(Some(HANDLE(h as *mut _)), &mut cookie) }.is_ok());
    let result = f();
    if active {
        // SAFETY: the cookie of the activation above, on the same thread.
        let _ = unsafe { DeactivateActCtx(0, cookie) };
    }
    result
}

/// The calling thread's DPI awareness, per-monitor (v2) while it lives (docs/M16.md §3).
pub struct PerMonitorDpi(DPI_AWARENESS_CONTEXT);

impl PerMonitorDpi {
    pub fn enter() -> Self {
        // SAFETY: changes the calling thread's awareness only; restored on drop.
        Self(unsafe { SetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2) })
    }
}

impl Drop for PerMonitorDpi {
    fn drop(&mut self) {
        if !self.0.is_invalid() {
            // SAFETY: as above.
            unsafe { SetThreadDpiAwarenessContext(self.0) };
        }
    }
}

/// The DPI a font from the app whose window holds `hwnd` is given for: the system DPI as the
/// app's top-level window sees it, 96 when it's DPI-unaware. The app is the one at the top:
/// on Windows 10 the pane's parent is a window of prevhost, the process hosting the pane,
/// inside Explorer's. Windows fixes a process's system DPI when the process starts, so
/// Explorer, started at sign-in, keeps the DPI the session had then, while prevhost, started
/// after a remote session's scale changed, has the new one. None when Windows can't say: no
/// window, a process this one may not query, or Windows 10 before 1803, which has no
/// GetSystemDpiForProcess.
pub fn font_dpi_of(hwnd: HWND) -> Option<u32> {
    type SystemDpiForProcess = unsafe extern "system" fn(HANDLE) -> u32;
    static SYSTEM_DPI_FOR_PROCESS: OnceLock<Option<SystemDpiForProcess>> = OnceLock::new();
    if hwnd.is_invalid() {
        return None;
    }
    // SAFETY: a window handle, which Windows checks.
    let root = unsafe { GetAncestor(hwnd, GA_ROOT) };
    let hwnd = if root.is_invalid() { hwnd } else { root };
    // SAFETY: as above.
    let context = unsafe { GetWindowDpiAwarenessContext(hwnd) };
    if context.is_invalid() {
        return None;
    }
    // SAFETY: a context Windows just gave.
    if unsafe { GetAwarenessFromDpiAwarenessContext(context) } == DPI_AWARENESS_UNAWARE {
        return Some(96);
    }
    let system_dpi_for_process = (*SYSTEM_DPI_FOR_PROCESS.get_or_init(|| {
        // SAFETY: user32 is loaded in any process with windows; the function, where Windows has
        // it, has the signature above (winuser.h).
        unsafe {
            let user32 = GetModuleHandleW(w!("user32.dll")).ok()?;
            let f = GetProcAddress(user32, s!("GetSystemDpiForProcess"))?;
            Some(std::mem::transmute::<
                unsafe extern "system" fn() -> isize,
                SystemDpiForProcess,
            >(f))
        }
    }))?;
    let mut pid = 0;
    // SAFETY: as above.
    unsafe { GetWindowThreadProcessId(hwnd, Some(&raw mut pid)) };
    if pid == 0 {
        return None;
    }
    // SAFETY: a process id; the handle is closed below.
    let process = unsafe { OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, false, pid) }.ok()?;
    // SAFETY: an open process handle; 0 when Windows can't say, such as for another session's.
    let dpi = unsafe { system_dpi_for_process(process) };
    // SAFETY: the handle opened above.
    let _ = unsafe { CloseHandle(process) };
    (dpi != 0).then_some(dpi)
}

pub fn wide(s: &str) -> Vec<u16> {
    s.encode_utf16().collect()
}

/// Copies `s` into a buffer a control gave us, cut to fit and NUL-terminated.
///
/// # Safety
/// `buf` points at `cap` writable `u16`s.
pub unsafe fn write_text(buf: PWSTR, cap: i32, s: &str) {
    let Ok(cap) = usize::try_from(cap) else {
        return;
    };
    if buf.is_null() || cap == 0 {
        return;
    }
    let mut n = 0;
    for unit in s.encode_utf16().take(cap - 1) {
        // SAFETY: n < cap - 1, inside the caller's buffer.
        unsafe { buf.0.add(n).write(unit) };
        n += 1;
    }
    // SAFETY: n <= cap - 1.
    unsafe { buf.0.add(n).write(0) };
}

/// `a` and `b` mixed, `a_part` of 255 from `a`.
pub fn mix(a: COLORREF, b: COLORREF, a_part: u32) -> COLORREF {
    let ch = |c: COLORREF, shift: u32| (c.0 >> shift) & 0xff;
    let blend = |shift| (ch(a, shift) * a_part + ch(b, shift) * (255 - a_part)) / 255;
    COLORREF(blend(0) | (blend(8) << 8) | (blend(16) << 16))
}

/// A background dark enough for light text: the dark theme's controls.
pub fn is_dark(background: COLORREF) -> bool {
    let ch = |shift: u32| (background.0 >> shift) & 0xff;
    // Rec. 601 luma, out of 255 * 1000.
    ch(0) * 299 + ch(8) * 587 + ch(16) * 114 < 128 * 1000
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn colours_mix_and_tell_dark_from_light() {
        assert_eq!(
            mix(COLORREF(0xffffff), COLORREF(0), 255),
            COLORREF(0xffffff)
        );
        assert_eq!(mix(COLORREF(0xffffff), COLORREF(0), 0), COLORREF(0));
        assert!(is_dark(COLORREF(0x202020)));
        assert!(!is_dark(COLORREF(0xffffff)));
    }

    /// A plain window made with the calling thread's DPI awareness.
    fn window() -> HWND {
        use windows::Win32::UI::WindowsAndMessaging::{CreateWindowExW, WINDOW_EX_STYLE, WS_POPUP};
        // SAFETY: a system class; the test destroys it.
        unsafe {
            CreateWindowExW(
                WINDOW_EX_STYLE(0),
                w!("STATIC"),
                w!(""),
                WS_POPUP,
                0,
                0,
                10,
                10,
                None,
                None,
                None,
                None,
            )
        }
        .unwrap()
    }

    #[test]
    fn a_hosts_font_dpi_is_its_system_dpi_or_96_when_unaware() {
        use windows::Win32::UI::HiDpi::{
            DPI_AWARENESS_CONTEXT_UNAWARE, GetDpiForSystem, SetThreadDpiAwarenessContext,
        };
        use windows::Win32::UI::WindowsAndMessaging::DestroyWindow;
        assert_eq!(font_dpi_of(HWND::default()), None);
        // An app that knows the system DPI gives fonts for it: this process's, here.
        let aware = {
            let _dpi = PerMonitorDpi::enter();
            let hwnd = window();
            // SAFETY: no preconditions; per-monitor aware, it's the process's system DPI.
            (hwnd, unsafe { GetDpiForSystem() })
        };
        assert_eq!(font_dpi_of(aware.0), Some(aware.1));
        // A window inside the app's, as Windows 10's prevhost's is inside Explorer's: the app's.
        let child = {
            use windows::Win32::UI::WindowsAndMessaging::{
                CreateWindowExW, WINDOW_EX_STYLE, WS_CHILD,
            };
            let _dpi = PerMonitorDpi::enter();
            // SAFETY: a system class, inside the window above, destroyed with it.
            unsafe {
                CreateWindowExW(
                    WINDOW_EX_STYLE(0),
                    w!("STATIC"),
                    w!(""),
                    WS_CHILD,
                    0,
                    0,
                    5,
                    5,
                    Some(aware.0),
                    None,
                    None,
                    None,
                )
            }
            .unwrap()
        };
        assert_eq!(font_dpi_of(child), Some(aware.1));
        // An unaware one, for 96 DPI, whatever the system's.
        // SAFETY: the calling thread's awareness only, restored below.
        let before = unsafe { SetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT_UNAWARE) };
        let unaware = window();
        // SAFETY: as above.
        unsafe { SetThreadDpiAwarenessContext(before) };
        assert_eq!(font_dpi_of(unaware), Some(96));
        // SAFETY: the windows made above, on this thread.
        unsafe {
            let _ = DestroyWindow(aware.0);
            let _ = DestroyWindow(unaware);
        }
    }
}
