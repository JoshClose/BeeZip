//! The DLL hosted as the preview host would (docs/M16.md §5), with nothing registered: it is
//! loaded with `LoadLibraryW`, its handler made through `DllGetClassObject`, initialized with real
//! shell items for the fixtures and shown in a hidden window of the test's own. The test pumps
//! messages until the pane says it's shown, then reads the rows back (`LVM_GETITEMTEXTW`) and the
//! summary (the pane's window text).
//!
//! Settings come from a test key (`BEEZIP_SHELL_KEY`) and spools go to a test folder
//! (`BEEZIP_PREVIEW_SPOOL`), which debug builds read. The tests share one DLL, so they take
//! turns. With `BEEZIP_PREVIEW_SHOTS` set, `shots` writes PNGs of the window there.
#![cfg(windows)]
#![allow(unsafe_code, clippy::unwrap_used)]

use std::ffi::c_void;
use std::io::Write;
use std::path::{Path, PathBuf};
use std::sync::{Mutex, MutexGuard, Once, OnceLock, PoisonError};
use std::time::{Duration, Instant};

use beezip_menu::clsid;
use windows::Win32::Foundation::{
    CLASS_E_CLASSNOTAVAILABLE, COLORREF, HINSTANCE, HWND, LPARAM, LRESULT, POINT, RECT, S_OK,
    WPARAM,
};
use windows::Win32::Graphics::Gdi::{
    BI_RGB, BITMAPINFO, BITMAPINFOHEADER, CreateCompatibleBitmap, CreateCompatibleDC,
    DIB_RGB_COLORS, DeleteDC, DeleteObject, GetDC, GetDIBits, HGDIOBJ, LOGFONTW, ReleaseDC,
    SelectObject,
};
use windows::Win32::Storage::FileSystem::{
    FILE_ATTRIBUTE_NORMAL, FILE_ATTRIBUTE_OFFLINE, SetFileAttributesW,
};
use windows::Win32::System::Com::{COINIT_APARTMENTTHREADED, CoInitializeEx, IClassFactory};
use windows::Win32::System::LibraryLoader::{GetModuleHandleW, GetProcAddress, LoadLibraryW};
use windows::Win32::System::Ole::{IObjectWithSite, IOleWindow};
use windows::Win32::UI::Controls::{
    LIST_VIEW_ITEM_STATE_FLAGS, LVIR_ICON, LVIS_FOCUSED, LVITEMW, LVM_GETITEMCOUNT,
    LVM_GETITEMRECT, LVM_GETITEMTEXTW, LVM_SETITEMSTATE, LVN_COLUMNCLICK, LVN_KEYDOWN, NM_CLICK,
    NM_DBLCLK, NM_RETURN, NMHDR, NMITEMACTIVATE, NMLISTVIEW, NMLVKEYDOWN,
};
use windows::Win32::UI::HiDpi::{
    DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2, GetDpiForWindow, SetThreadDpiAwarenessContext,
};
use windows::Win32::UI::Input::KeyboardAndMouse::{VK_LEFT, VK_RIGHT};
use windows::Win32::UI::Shell::{
    IInitializeWithItem, IPreviewHandler, IPreviewHandlerVisuals, IShellItem,
    SHCreateItemFromParsingName,
};
use windows::Win32::UI::WindowsAndMessaging::{
    CreateWindowExW, DefWindowProcW, DestroyWindow, DispatchMessageW, FindWindowExW, GWL_STYLE,
    GetPropW, GetWindowLongW, GetWindowTextW, MSG, PM_REMOVE, PRF_CHILDREN, PRF_CLIENT,
    PRF_ERASEBKGND, PeekMessageW, RegisterClassExW, SendMessageW, TranslateMessage,
    WINDOW_EX_STYLE, WM_NOTIFY, WM_PRINT, WNDCLASSEXW, WS_CLIPCHILDREN, WS_OVERLAPPEDWINDOW,
    WS_VISIBLE,
};
use windows_core::{GUID, HRESULT, HSTRING, IUnknown, Interface, PWSTR, s, w};
use windows_registry::CURRENT_USER;

type GetClassObject =
    unsafe extern "system" fn(*const GUID, *const GUID, *mut *mut c_void) -> HRESULT;
type CanUnloadNow = unsafe extern "system" fn() -> HRESULT;
/// What `GetProcAddress` hands back.
type Farproc = unsafe extern "system" fn() -> isize;

const LOW: usize = 0x1000;
const TURNED_OFF: &str = "Previews are turned off in BeeZip's settings.";
const NAMES_ENCRYPTED: &str =
    "The names are encrypted. Open it in BeeZip and enter the password to see what's inside.";

struct Dll {
    get_class_object: GetClassObject,
    can_unload_now: CanUnloadNow,
    key: String,
    /// `target/<profile>/preview-test`, made afresh for each run: the made-up archives.
    dir: PathBuf,
}

/// `target/<profile>`, where cargo put the DLL.
fn target_dir() -> PathBuf {
    let exe = std::env::current_exe().unwrap();
    exe.parent().unwrap().parent().unwrap().to_path_buf()
}

/// A fixture's full path, with no `..` in it: the shell parses it.
fn fixture(name: &str) -> PathBuf {
    let root = Path::new(env!("CARGO_MANIFEST_DIR"))
        .parent()
        .and_then(Path::parent)
        .unwrap();
    name.split('/')
        .fold(root.join("tests").join("fixtures"), |p, part| p.join(part))
}

/// The tests' spool folder, under `LocalLow` as the real one is (`%USERPROFILE%\AppData\
/// LocalLow\BeeZip\Preview`): its low label is inherited, so a thread at low integrity may write
/// there. Earlier runs' folders go.
fn spool_dir() -> PathBuf {
    let low = Path::new(&std::env::var_os("USERPROFILE").unwrap()).join(r"AppData\LocalLow");
    for entry in std::fs::read_dir(&low).unwrap().flatten() {
        if entry
            .file_name()
            .to_string_lossy()
            .starts_with("BeeZip-test-preview-")
        {
            let _ = std::fs::remove_dir_all(entry.path());
        }
    }
    let dir = low.join(format!("BeeZip-test-preview-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    dir
}

fn dll() -> &'static Dll {
    static DLL: OnceLock<Dll> = OnceLock::new();
    DLL.get_or_init(|| {
        let key = format!(r"Software\BeeZip-test-preview-{}", std::process::id());
        let dir = target_dir().join("preview-test");
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        // SAFETY: set once, before the DLL reads either; the other tests wait on this OnceLock.
        unsafe {
            std::env::set_var("BEEZIP_SHELL_KEY", &key);
            std::env::set_var("BEEZIP_PREVIEW_SPOOL", spool_dir());
        }
        make_archives(&dir);
        // `cargo test` leaves the DLL in deps/, beside this test; `cargo build` copies it up.
        let deps = std::env::current_exe()
            .unwrap()
            .parent()
            .unwrap()
            .join("beezip_preview.dll");
        let path = if deps.is_file() {
            deps
        } else {
            target_dir().join("beezip_preview.dll")
        };
        // SAFETY: loading our own DLL, which runs no code at load.
        let module = unsafe { LoadLibraryW(&HSTRING::from(path.as_os_str())) }
            .unwrap_or_else(|e| panic!("loading {}: {e}", path.display()));
        // SAFETY: the exports have exactly these signatures (src/lib.rs).
        let (get, can) = unsafe {
            (
                GetProcAddress(module, s!("DllGetClassObject")).expect("DllGetClassObject"),
                GetProcAddress(module, s!("DllCanUnloadNow")).expect("DllCanUnloadNow"),
            )
        };
        Dll {
            // SAFETY: as above.
            get_class_object: unsafe { std::mem::transmute::<Farproc, GetClassObject>(get) },
            can_unload_now: unsafe { std::mem::transmute::<Farproc, CanUnloadNow>(can) },
            key,
            dir,
        }
    })
}

/// One test's turn: the others wait, and its settings key goes when it ends.
struct Turn(#[allow(dead_code)] MutexGuard<'static, ()>);

impl Drop for Turn {
    fn drop(&mut self) {
        let _ = CURRENT_USER.remove_tree(&dll().key);
    }
}

/// One test at a time, with COM up on its thread, per-monitor DPI awareness as the preview host
/// has, and an empty settings key.
fn turn() -> Turn {
    static TURN: Mutex<()> = Mutex::new(());
    let guard = TURN.lock().unwrap_or_else(PoisonError::into_inner);
    // SAFETY: once per test thread; S_FALSE (already initialised) is fine.
    unsafe {
        let _ = CoInitializeEx(None, COINIT_APARTMENTTHREADED);
        SetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2);
    }
    let _ = CURRENT_USER.remove_tree(&dll().key);
    // English, whatever this machine's display language (docs/M19.md §4).
    CURRENT_USER
        .create(&dll().key)
        .unwrap()
        .set_string("Language", "en")
        .unwrap();
    Turn(guard)
}

fn settings() -> windows_registry::Key {
    CURRENT_USER.create(&dll().key).unwrap()
}

fn factory(clsid: u128) -> Result<IClassFactory, HRESULT> {
    let mut out = std::ptr::null_mut();
    // SAFETY: the export's contract; `out` receives an IClassFactory on success.
    let hr =
        unsafe { (dll().get_class_object)(&GUID::from_u128(clsid), &IClassFactory::IID, &mut out) };
    if hr.is_err() {
        return Err(hr);
    }
    // SAFETY: on success `out` is an owned IClassFactory.
    Ok(unsafe { IClassFactory::from_raw(out) })
}

fn can_unload() -> bool {
    // SAFETY: the export's contract.
    unsafe { (dll().can_unload_now)() == S_OK }
}

/// Waits for every reading thread to finish, pumping messages meanwhile.
fn wait_unload() -> bool {
    let end = Instant::now() + Duration::from_secs(20);
    while Instant::now() < end {
        pump();
        if can_unload() {
            return true;
        }
        std::thread::sleep(Duration::from_millis(10));
    }
    false
}

fn pump() {
    let mut msg = MSG::default();
    // SAFETY: this thread's own queue.
    unsafe {
        while PeekMessageW(&mut msg, None, 0, 0, PM_REMOVE).as_bool() {
            let _ = TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
    }
}

unsafe extern "system" fn host_proc(hwnd: HWND, msg: u32, w: WPARAM, l: LPARAM) -> LRESULT {
    // SAFETY: the default procedure for our plain host window.
    unsafe { DefWindowProcW(hwnd, msg, w, l) }
}

#[derive(Clone, Copy)]
enum Look {
    Light,
    Dark,
}

/// The preview host's part: a window and a handler in it.
struct Host {
    parent: HWND,
    handler: IPreviewHandler,
}

impl Host {
    fn new(clsid: u128) -> Self {
        static CLASS: Once = Once::new();
        // SAFETY: a plain window class and a hidden window of the test's own.
        let parent = unsafe {
            let instance = HINSTANCE(GetModuleHandleW(None).unwrap().0);
            CLASS.call_once(|| {
                let class = WNDCLASSEXW {
                    cbSize: size_of::<WNDCLASSEXW>() as u32,
                    lpfnWndProc: Some(host_proc),
                    hInstance: instance,
                    lpszClassName: w!("BeeZipPreviewTestHost"),
                    ..Default::default()
                };
                RegisterClassExW(&class);
            });
            CreateWindowExW(
                WINDOW_EX_STYLE(0),
                w!("BeeZipPreviewTestHost"),
                w!("BeeZip preview test"),
                WS_OVERLAPPEDWINDOW | WS_CLIPCHILDREN,
                0,
                0,
                800,
                1200,
                None,
                None,
                Some(instance),
                None,
            )
            .unwrap()
        };
        // SAFETY: plain COM call.
        let handler: IPreviewHandler =
            unsafe { factory(clsid).unwrap().CreateInstance(None::<&IUnknown>) }.unwrap();
        Self { parent, handler }
    }

    fn dpi(&self) -> u32 {
        // SAFETY: our own window.
        unsafe { GetDpiForWindow(self.parent) }
    }

    /// The window's size, 300 by 680 at 100 %, as the pane takes it.
    fn area(&self) -> RECT {
        let s = |n: i32| n * self.dpi() as i32 / 96;
        RECT {
            left: 0,
            top: 0,
            right: s(300),
            bottom: s(680),
        }
    }

    /// The calls the preview host makes for a selection (spike 4): Initialize, SetSite,
    /// SetWindow, the colours and font, DoPreview.
    fn preview(&self, item: &IShellItem, look: Look) {
        let (background, text) = match look {
            Look::Light => (0xffffff, 0x000000),
            Look::Dark => (0x202020, 0xffffff),
        };
        let mut font = LOGFONTW {
            lfHeight: -12 * self.dpi() as i32 / 96,
            ..Default::default()
        };
        for (i, c) in "Segoe UI".encode_utf16().enumerate() {
            font.lfFaceName[i] = c;
        }
        let area = self.area();
        // SAFETY: plain COM calls on live objects.
        unsafe {
            self.handler
                .cast::<IInitializeWithItem>()
                .unwrap()
                .Initialize(item, 0)
                .unwrap();
            self.handler
                .cast::<IObjectWithSite>()
                .unwrap()
                .SetSite(None::<&IUnknown>)
                .unwrap();
            self.handler.SetWindow(self.parent, &area).unwrap();
            let visuals = self.handler.cast::<IPreviewHandlerVisuals>().unwrap();
            visuals.SetBackgroundColor(COLORREF(background)).unwrap();
            visuals.SetTextColor(COLORREF(text)).unwrap();
            visuals.SetFont(&font).unwrap();
            self.handler.DoPreview().unwrap();
        }
    }

    fn open(&self, path: &Path, look: Look) {
        self.preview(&item(path), look);
        self.wait();
    }

    /// Pumps messages until the pane shows its result.
    fn wait(&self) {
        let end = Instant::now() + Duration::from_secs(30);
        while Instant::now() < end {
            pump();
            // SAFETY: a property of the DLL's window.
            if !unsafe { GetPropW(self.pane(), w!("BeeZip.Preview.Shown")) }.is_invalid() {
                return;
            }
            std::thread::sleep(Duration::from_millis(5));
        }
        panic!("the pane never showed: {}", self.summary());
    }

    fn unload(&self) {
        // SAFETY: plain COM call.
        unsafe { self.handler.Unload() }.unwrap();
    }

    fn pane(&self) -> HWND {
        // SAFETY: a search among our window's children.
        unsafe { FindWindowExW(Some(self.parent), None, w!("BeeZipPreviewPane"), None) }
            .unwrap_or_default()
    }

    fn list(&self) -> HWND {
        // SAFETY: as above.
        unsafe { FindWindowExW(Some(self.pane()), None, w!("SysListView32"), None) }
            .unwrap_or_default()
    }

    fn list_shown(&self) -> bool {
        // Its own style: the host window is hidden, so IsWindowVisible says no for all.
        // SAFETY: a plain query.
        let style = unsafe { GetWindowLongW(self.list(), GWL_STYLE) } as u32;
        style & WS_VISIBLE.0 != 0
    }

    /// The pane's text: the summary block, a line each.
    fn summary(&self) -> String {
        let mut buf = vec![0u16; 8192];
        // SAFETY: our buffer.
        let n = unsafe { GetWindowTextW(self.pane(), &mut buf) };
        String::from_utf16_lossy(&buf[..n.max(0) as usize])
    }

    fn integrity(&self) -> usize {
        // SAFETY: a property of the DLL's window.
        unsafe { GetPropW(self.pane(), w!("BeeZip.Preview.Integrity")) }.0 as usize
    }

    /// Every row as `indent` + name, and its size.
    fn rows(&self) -> Vec<(String, String)> {
        let list = self.list();
        let n = send(list, LVM_GETITEMCOUNT, 0, 0);
        (0..n as usize)
            .map(|row| (text(list, row, 0), text(list, row, 1)))
            .collect()
    }

    fn names(&self) -> Vec<String> {
        self.rows().into_iter().map(|(n, _)| n).collect()
    }

    /// A notification as the list would send it to the pane.
    fn notify<T>(&self, code: u32, mut body: T, hdr: impl FnOnce(&mut T) -> &mut NMHDR) {
        let list = self.list();
        let h = hdr(&mut body);
        h.hwndFrom = list;
        h.idFrom = 1;
        h.code = code;
        send(self.pane(), WM_NOTIFY, 1, (&raw mut body) as isize);
    }

    fn focus(&self, row: usize) {
        let item = LVITEMW {
            state: LVIS_FOCUSED,
            stateMask: LIST_VIEW_ITEM_STATE_FLAGS(LVIS_FOCUSED.0),
            ..Default::default()
        };
        send(
            self.list(),
            LVM_SETITEMSTATE,
            row,
            (&raw const item) as isize,
        );
    }

    fn key(&self, row: usize, key: u16) {
        self.focus(row);
        // Packed, so built whole rather than through `notify`.
        let mut body = NMLVKEYDOWN {
            hdr: NMHDR {
                hwndFrom: self.list(),
                idFrom: 1,
                code: LVN_KEYDOWN,
            },
            wVKey: key,
            flags: 0,
        };
        send(self.pane(), WM_NOTIFY, 1, (&raw mut body) as isize);
    }
}

impl Drop for Host {
    fn drop(&mut self) {
        // SAFETY: plain COM call and our own window.
        unsafe {
            let _ = self.handler.Unload();
            let _ = DestroyWindow(self.parent);
        }
    }
}

fn send(hwnd: HWND, msg: u32, wparam: usize, lparam: isize) -> isize {
    // SAFETY: messages to the DLL's windows, as each documents.
    unsafe { SendMessageW(hwnd, msg, Some(WPARAM(wparam)), Some(LPARAM(lparam))).0 }
}

fn text(list: HWND, row: usize, column: i32) -> String {
    let mut buf = vec![0u16; 1024];
    let item = LVITEMW {
        iSubItem: column,
        pszText: PWSTR(buf.as_mut_ptr()),
        cchTextMax: buf.len() as i32,
        ..Default::default()
    };
    let n = send(list, LVM_GETITEMTEXTW, row, (&raw const item) as isize);
    String::from_utf16_lossy(&buf[..n.max(0) as usize])
}

fn item(path: &Path) -> IShellItem {
    // SAFETY: a shell item for a path.
    unsafe { SHCreateItemFromParsingName(&HSTRING::from(path.as_os_str()), None) }.unwrap()
}

#[test]
fn a_7z_lists_its_tree_at_low_integrity() {
    let _turn = turn();
    {
        let host = Host::new(clsid::PREVIEW);
        host.open(&fixture("thirdparty/7z-lzma.7z"), Look::Light);
        let summary = host.summary();
        assert!(summary.starts_with("7z-lzma.7z\n7z archive\n"), "{summary}");
        assert!(summary.contains("Contents\t"), "{summary}");
        assert!(summary.contains("Packed\t"), "{summary}");
        assert!(summary.contains("Method\tLZMA"), "{summary}");
        assert!(host.list_shown());
        let rows = host.rows();
        assert!(!rows.is_empty());
        assert!(rows.iter().any(|(_, size)| size.ends_with('B')), "{rows:?}");
        // The test runs at medium integrity: the reading thread lowered itself, and read.
        assert_eq!(host.integrity(), LOW);
        // The host may change the colours and the size while the pane shows.
        let smaller = RECT {
            left: 0,
            top: 0,
            right: 200,
            bottom: 300,
        };
        // SAFETY: plain COM calls on live objects.
        unsafe {
            let visuals = host.handler.cast::<IPreviewHandlerVisuals>().unwrap();
            visuals.SetBackgroundColor(COLORREF(0x202020)).unwrap();
            visuals.SetTextColor(COLORREF(0xffffff)).unwrap();
            host.handler.SetRect(&smaller).unwrap();
            let window = host.handler.cast::<IOleWindow>().unwrap().GetWindow();
            assert_eq!(window.unwrap(), host.pane());
        }
        pump();
        assert_eq!(host.rows(), rows);
    }
    assert!(wait_unload(), "every object and thread was released");
}

/// The pane is in the language the settings mirror names (docs/M19.md §4): two of the
/// translations, as their shell.ftl words it.
#[test]
fn the_pane_is_in_the_settings_language() {
    let _turn = turn();
    for (language, type_line, labels) in [
        (
            "de",
            "7z-Archiv",
            ["Inhalt\t", "Gepackt\t", "Methode\tLZMA"],
        ),
        (
            "ja",
            "7z アーカイブ",
            ["内容\t", "圧縮サイズ\t", "圧縮方式\tLZMA"],
        ),
    ] {
        settings().set_string("Language", language).unwrap();
        {
            let host = Host::new(clsid::PREVIEW);
            host.open(&fixture("thirdparty/7z-lzma.7z"), Look::Light);
            let summary = host.summary();
            assert_eq!(summary.lines().nth(1), Some(type_line), "{summary}");
            for label in labels {
                assert!(summary.contains(label), "{language}: {summary}");
            }
            assert!(!host.rows().is_empty());
        }
        assert!(wait_unload());
    }
}

#[test]
fn zip_rar_tar_and_bhive_list() {
    let _turn = turn();
    {
        let host = Host::new(clsid::PREVIEW);
        for (fixture_name, type_line) in [
            ("thirdparty/7z-deflate.zip", "ZIP archive"),
            (
                "thirdparty/libarchive/test_read_format_rar.rar",
                "RAR archive",
            ),
            ("thirdparty/bsdtar.tar.zst", "tar archive, Zstandard"),
            ("bhive-m15/versions-plain.bhive", "BeeZip archive"),
        ] {
            // The host reuses one object: Unload, then the next selection.
            host.unload();
            host.open(&fixture(fixture_name), Look::Light);
            let summary = host.summary();
            assert!(summary.lines().nth(1) == Some(type_line), "{summary}");
            assert!(!host.rows().is_empty(), "{fixture_name}");
            if fixture_name.ends_with(".bhive") {
                assert!(summary.contains("Versions\t"), "{summary}");
                assert!(!summary.contains("Signed\t"), "{summary}");
            }
        }
    }
    assert!(wait_unload());
}

#[test]
fn any_part_of_a_split_7z_lists_the_set() {
    let _turn = turn();
    {
        let host = Host::new(clsid::PREVIEW);
        host.open(&fixture("thirdparty/7z-split.7z.002"), Look::Light);
        let summary = host.summary();
        assert!(summary.contains(" in 3 parts"), "{summary}");
        assert!(!host.rows().is_empty());
    }
    assert!(wait_unload());
}

#[test]
fn encrypted_names_say_so() {
    let _turn = turn();
    {
        let host = Host::new(clsid::PREVIEW);
        host.open(&fixture("thirdparty/7z-aes-mhe.7z"), Look::Light);
        let summary = host.summary();
        assert!(summary.ends_with(NAMES_ENCRYPTED), "{summary}");
        assert!(!summary.contains("Contents"), "{summary}");
        assert!(!host.list_shown());
    }
    assert!(wait_unload());
}

#[test]
fn a_big_tar_zst_stops_at_the_limit_with_rows() {
    let _turn = turn();
    {
        let host = Host::new(clsid::PREVIEW);
        let started = Instant::now();
        host.open(&dll().dir.join("big.tar.zst"), Look::Light);
        let took = started.elapsed();
        let summary = host.summary();
        assert!(summary.contains(" so far"), "{summary}");
        assert!(
            summary.ends_with(
                "Stopped after 1 second of reading. Open it in BeeZip to see everything."
            ),
            "{summary}"
        );
        assert!(took < Duration::from_secs(15), "{took:?}");
        // The single top folder is open, with what was read inside it.
        let names = host.names();
        assert!(names.len() > 1, "{names:?}");
        assert_eq!(names[0], "big");
        eprintln!("{} rows shown {took:?} after DoPreview", names.len());
    }
    assert!(wait_unload());
}

#[test]
fn unload_mid_listing_returns_at_once() {
    let _turn = turn();
    let host = Host::new(clsid::PREVIEW);
    host.preview(&item(&dll().dir.join("big.tar.zst")), Look::Light);
    // Reading has started.
    std::thread::sleep(Duration::from_millis(100));
    let started = Instant::now();
    host.unload();
    let took = started.elapsed();
    assert!(took < Duration::from_millis(50), "Unload took {took:?}");
    assert!(host.pane().is_invalid(), "the pane is gone");
    drop(host);
    // The handler is gone; the reading thread counts until it stops, at its next check, well
    // before the time limit would have stopped it.
    let started = Instant::now();
    assert!(wait_unload());
    let stopped = started.elapsed();
    assert!(stopped < Duration::from_millis(800), "{stopped:?}");
    eprintln!("Unload took {took:?}; the reading thread stopped {stopped:?} later");
}

#[test]
fn a_spooled_archive_reads_at_low_integrity() {
    let _turn = turn();
    {
        // A zip inside zstd is decoded to a spool in the spool folder, which the lowered
        // reading thread may write because the folder is labelled low.
        let host = Host::new(clsid::PREVIEW);
        host.open(&dll().dir.join("spooled.zip.zst"), Look::Light);
        let summary = host.summary();
        assert!(summary.contains("ZIP archive, Zstandard"), "{summary}");
        assert!(!host.rows().is_empty(), "{summary}");
        assert_eq!(host.integrity(), LOW);
    }
    assert!(wait_unload());
}

#[test]
fn the_store_class_honours_the_switch() {
    let _turn = turn();
    settings().set_u32("Preview", 0).unwrap();
    {
        let store = Host::new(clsid::STORE_PREVIEW);
        store.open(&fixture("thirdparty/7z-lzma.7z"), Look::Light);
        assert!(store.summary().ends_with(TURNED_OFF), "{}", store.summary());
        assert!(!store.list_shown());
        // The installer's class is switched off by removing it, not by the value.
        let installer = Host::new(clsid::PREVIEW);
        installer.open(&fixture("thirdparty/7z-lzma.7z"), Look::Light);
        assert!(installer.list_shown(), "{}", installer.summary());
        // On again: read at Initialize, so the next selection lists.
        settings().set_u32("Preview", 1).unwrap();
        store.unload();
        store.open(&fixture("thirdparty/7z-lzma.7z"), Look::Light);
        assert!(store.list_shown(), "{}", store.summary());
    }
    assert!(wait_unload());
}

#[test]
fn items_without_a_path_and_online_only_files_are_not_read() {
    let _turn = turn();
    {
        let host = Host::new(clsid::PREVIEW);
        // This PC: an item with no file-system path.
        // SAFETY: a shell item for a known folder.
        let this_pc: IShellItem = unsafe {
            SHCreateItemFromParsingName(w!("::{20D04FE0-3AEA-1069-A2D8-08002B30309D}"), None)
        }
        .unwrap();
        host.preview(&this_pc, Look::Light);
        host.wait();
        assert!(
            host.summary()
                .ends_with("Open it in BeeZip to see what's inside."),
            "{}",
            host.summary()
        );
        // A file marked offline, as an online-only cloud file is.
        let offline = dll().dir.join("offline.zip");
        std::fs::copy(fixture("thirdparty/7z-deflate.zip"), &offline).unwrap();
        let name = HSTRING::from(offline.as_os_str());
        // SAFETY: a file of the test's own.
        unsafe { SetFileAttributesW(&name, FILE_ATTRIBUTE_OFFLINE) }.unwrap();
        host.unload();
        host.open(&offline, Look::Light);
        let summary = host.summary();
        // SAFETY: as above.
        unsafe { SetFileAttributesW(&name, FILE_ATTRIBUTE_NORMAL) }.unwrap();
        assert!(
            summary.ends_with("This file is online-only. Open it to download it."),
            "{summary}"
        );
        assert_eq!(host.integrity(), 0, "nothing was read");
    }
    assert!(wait_unload());
}

#[test]
fn folders_open_close_and_sort() {
    let _turn = turn();
    {
        let host = Host::new(clsid::PREVIEW);
        host.open(&dll().dir.join("project.tar"), Look::Light);
        let summary = host.summary();
        assert!(
            summary.contains("Contents\t9 files in 5 folders"),
            "{summary}"
        );
        // The single top folder starts open, folders first, names in natural order.
        assert_eq!(
            host.names(),
            [
                "beezip-1.0",
                "docs",
                "src",
                "Cargo.toml",
                "file2.txt",
                "file10.txt",
                "README.md"
            ]
        );
        let rows = host.rows();
        assert_eq!(rows[0].1, "1.2 MiB", "{rows:?}");
        // Right opens a folder, Left closes it, Enter toggles.
        host.key(2, VK_RIGHT.0);
        assert_eq!(host.names()[3..6], ["tests", "lib.rs", "main.rs"]);
        host.key(3, VK_LEFT.0);
        assert_eq!(
            host.names().len(),
            10,
            "Left on a closed folder moves up, changing nothing"
        );
        host.key(2, VK_LEFT.0);
        assert_eq!(host.names().len(), 7);
        host.focus(1);
        host.notify(NM_RETURN, NMHDR::default(), |h| h);
        assert_eq!(host.names()[2..4], ["images", "guide.md"]);
        host.focus(1);
        host.notify(NM_RETURN, NMHDR::default(), |h| h);
        assert_eq!(host.names().len(), 7);
        // A click on a folder's mark toggles it; a click on its name doesn't, a double-click
        // does.
        let mut mark = RECT {
            left: LVIR_ICON as i32,
            ..Default::default()
        };
        send(host.list(), LVM_GETITEMRECT, 2, (&raw mut mark) as isize);
        let on_mark = POINT {
            x: (mark.left + mark.right) / 2,
            y: (mark.top + mark.bottom) / 2,
        };
        let on_name = POINT {
            x: mark.right + 20,
            y: on_mark.y,
        };
        let click = |code, pt| {
            let body = NMITEMACTIVATE {
                iItem: 2,
                ptAction: pt,
                ..Default::default()
            };
            host.notify(code, body, |b| &mut b.hdr);
        };
        click(NM_CLICK, on_mark);
        assert_eq!(host.names()[3..6], ["tests", "lib.rs", "main.rs"]);
        click(NM_CLICK, on_name);
        assert_eq!(host.names().len(), 10);
        click(NM_DBLCLK, on_name);
        assert_eq!(host.names().len(), 7);
        // Size, largest first, folders still first.
        let click = NMLISTVIEW {
            iSubItem: 1,
            ..Default::default()
        };
        host.notify(LVN_COLUMNCLICK, click, |b| &mut b.hdr);
        assert_eq!(
            host.names(),
            [
                "beezip-1.0",
                "src",
                "docs",
                "README.md",
                "Cargo.toml",
                "file10.txt",
                "file2.txt"
            ]
        );
    }
    assert!(wait_unload());
}

#[test]
fn unknown_classes_are_refused() {
    let _turn = turn();
    assert_eq!(factory(0x1234).unwrap_err(), CLASS_E_CLASSNOTAVAILABLE);
    assert!(can_unload());
}

/// PNGs of the window, light and dark, for a look (docs/M16.md §5).
#[test]
fn shots() {
    let _turn = turn();
    let out = std::env::var_os("BEEZIP_PREVIEW_SHOTS")
        .map_or_else(|| dll().dir.join("shots"), PathBuf::from);
    std::fs::create_dir_all(&out).unwrap();
    {
        let host = Host::new(clsid::PREVIEW);
        for (look, name) in [(Look::Light, "light"), (Look::Dark, "dark")] {
            for (archive, tag) in [
                (dll().dir.join("project.tar"), "tree"),
                (fixture("bhive-m15/versions-plain.bhive"), "bhive"),
                (dll().dir.join("big.tar.zst"), "stopped"),
            ] {
                host.unload();
                host.open(&archive, look);
                // Open the first closed folder, for a deeper tree.
                if tag == "tree" {
                    host.key(2, VK_RIGHT.0);
                }
                pump();
                let png = out.join(format!("{tag}-{name}.png"));
                std::fs::write(&png, capture(host.pane(), host.area())).unwrap();
            }
        }
    }
    assert!(wait_unload());
}

/// The pane as it draws itself and its children (WM_PRINT: the test's windows are hidden, so
/// nothing is on screen to copy), as a PNG.
fn capture(hwnd: HWND, area: RECT) -> Vec<u8> {
    let (w, h) = (area.right, area.bottom);
    // SAFETY: a memory DC and bitmap made, read and deleted here.
    let pixels = unsafe {
        let screen = GetDC(None);
        let mem = CreateCompatibleDC(Some(screen));
        let bmp = CreateCompatibleBitmap(screen, w, h);
        let old = SelectObject(mem, HGDIOBJ(bmp.0));
        SendMessageW(
            hwnd,
            WM_PRINT,
            Some(WPARAM(mem.0 as usize)),
            Some(LPARAM(
                (PRF_CLIENT | PRF_CHILDREN | PRF_ERASEBKGND) as isize,
            )),
        );
        SelectObject(mem, old);
        let mut info = BITMAPINFO {
            bmiHeader: BITMAPINFOHEADER {
                biSize: size_of::<BITMAPINFOHEADER>() as u32,
                biWidth: w,
                biHeight: -h,
                biPlanes: 1,
                biBitCount: 32,
                biCompression: BI_RGB.0,
                ..Default::default()
            },
            ..Default::default()
        };
        let mut pixels = vec![0u8; (w * h * 4) as usize];
        GetDIBits(
            mem,
            bmp,
            0,
            h as u32,
            Some(pixels.as_mut_ptr().cast()),
            &mut info,
            DIB_RGB_COLORS,
        );
        let _ = DeleteObject(HGDIOBJ(bmp.0));
        let _ = DeleteDC(mem);
        ReleaseDC(None, screen);
        pixels
    };
    png(w as u32, h as u32, &pixels)
}

/// A PNG of BGRA pixels, stored without compression: no encoder crate needed.
fn png(w: u32, h: u32, bgra: &[u8]) -> Vec<u8> {
    let mut raw = Vec::with_capacity((h * (w * 3 + 1)) as usize);
    for row in bgra.chunks(w as usize * 4) {
        raw.push(0);
        for px in row.chunks(4) {
            raw.extend_from_slice(&[px[2], px[1], px[0]]);
        }
    }
    let mut z = vec![0x78, 0x01];
    let blocks: Vec<&[u8]> = raw.chunks(65_535).collect();
    for (i, block) in blocks.iter().enumerate() {
        z.push(u8::from(i + 1 == blocks.len()));
        let len = block.len() as u16;
        z.extend_from_slice(&len.to_le_bytes());
        z.extend_from_slice(&(!len).to_le_bytes());
        z.extend_from_slice(block);
    }
    let (mut a, mut b) = (1u32, 0u32);
    for &byte in &raw {
        a = (a + u32::from(byte)) % 65_521;
        b = (b + a) % 65_521;
    }
    z.extend_from_slice(&((b << 16) | a).to_be_bytes());
    let mut out = b"\x89PNG\r\n\x1a\n".to_vec();
    let mut ihdr = Vec::new();
    ihdr.extend_from_slice(&w.to_be_bytes());
    ihdr.extend_from_slice(&h.to_be_bytes());
    ihdr.extend_from_slice(&[8, 2, 0, 0, 0]);
    for (kind, data) in [(&b"IHDR"[..], &ihdr[..]), (b"IDAT", &z), (b"IEND", &[])] {
        out.extend_from_slice(&(data.len() as u32).to_be_bytes());
        let mut chunk = kind.to_vec();
        chunk.extend_from_slice(data);
        out.extend_from_slice(&chunk);
        out.extend_from_slice(&crc32(&chunk).to_be_bytes());
    }
    out
}

fn crc32(data: &[u8]) -> u32 {
    let mut crc = !0u32;
    for &byte in data {
        crc ^= u32::from(byte);
        for _ in 0..8 {
            crc = if crc & 1 != 0 {
                (crc >> 1) ^ 0xedb8_8320
            } else {
                crc >> 1
            };
        }
    }
    !crc
}

// Made-up archives.

/// A ustar header for `name`, `size` bytes, a file or (`dir`) a folder.
fn tar_header(name: &str, size: u64, dir: bool) -> [u8; 512] {
    let mut h = [0u8; 512];
    h[..name.len()].copy_from_slice(name.as_bytes());
    h[100..107].copy_from_slice(if dir { b"0000755" } else { b"0000644" });
    h[108..115].copy_from_slice(b"0001750");
    h[116..123].copy_from_slice(b"0001750");
    h[124..135].copy_from_slice(format!("{size:011o}").as_bytes());
    h[136..147].copy_from_slice(b"15012345670");
    h[156] = if dir { b'5' } else { b'0' };
    h[257..263].copy_from_slice(b"ustar\0");
    h[263..265].copy_from_slice(b"00");
    h[148..156].copy_from_slice(b"        ");
    let sum: u32 = h.iter().map(|&b| u32::from(b)).sum();
    h[148..155].copy_from_slice(format!("{sum:06o}\0").as_bytes());
    h
}

/// A zstd frame header with a 128 KiB window and no checksum.
const ZSTD_HEADER: [u8; 6] = [0x28, 0xb5, 0x2f, 0xfd, 0x00, 0x38];
const ZSTD_BLOCK: usize = 128 * 1024;

fn zstd_block(out: &mut Vec<u8>, kind: u32, size: usize, last: bool) {
    let header = u32::from(last) | (kind << 1) | ((size as u32) << 3);
    out.extend_from_slice(&header.to_le_bytes()[..3]);
}

/// `data` as raw zstd blocks.
fn zstd_raw(out: &mut Vec<u8>, data: &[u8], last: bool) {
    let blocks: Vec<&[u8]> = data.chunks(ZSTD_BLOCK).collect();
    for (i, block) in blocks.iter().enumerate() {
        zstd_block(out, 0, block.len(), last && i + 1 == blocks.len());
        out.extend_from_slice(block);
    }
}

/// Writes `v` as `dst.len()` digits in `radix`.
fn digits(dst: &mut [u8], mut v: u32, radix: u32) {
    for d in dst.iter_mut().rev() {
        *d = b'0' + (v % radix) as u8;
        v /= radix;
    }
}

fn make_archives(dir: &Path) {
    // A million empty files in one folder: more than a second of reading lists, in a few MB.
    // (Big files of zeros don't do: zstd writes them out faster than memory copies.)
    let file = std::fs::File::create(dir.join("big.tar.zst")).unwrap();
    let mut z = zstd::stream::Encoder::new(std::io::BufWriter::new(file), 1).unwrap();
    z.write_all(&tar_header("big/", 0, true)).unwrap();
    let mut h = tar_header("big/part-0000000.bin", 0, false);
    h[148..156].copy_from_slice(b"        ");
    let base: u32 = h.iter().map(|&b| u32::from(b)).sum();
    let mut buf = Vec::with_capacity(512 * 4096);
    for i in 0..1_000_000 {
        // The name's digits change, and the checksum with them.
        digits(&mut h[9..16], i, 10);
        let sum = base + h[9..16].iter().map(|&d| u32::from(d - b'0')).sum::<u32>();
        digits(&mut h[148..154], sum, 8);
        h[154] = 0;
        buf.extend_from_slice(&h);
        if buf.len() >= 512 * 4096 {
            z.write_all(&buf).unwrap();
            buf.clear();
        }
    }
    buf.extend_from_slice(&[0u8; 1024]);
    z.write_all(&buf).unwrap();
    z.finish().unwrap().flush().unwrap();

    // A zip inside zstd, which zip reads from a spool.
    let mut spooled = ZSTD_HEADER.to_vec();
    zstd_raw(
        &mut spooled,
        &std::fs::read(fixture("thirdparty/7z-deflate.zip")).unwrap(),
        true,
    );
    std::fs::write(dir.join("spooled.zip.zst"), spooled).unwrap();

    // A small project, for the tree.
    let mut tar = Vec::new();
    let files: [(&str, u64); 9] = [
        ("beezip-1.0/Cargo.toml", 1_200),
        ("beezip-1.0/README.md", 9_800),
        ("beezip-1.0/file10.txt", 10),
        ("beezip-1.0/file2.txt", 2),
        ("beezip-1.0/src/main.rs", 48_000),
        ("beezip-1.0/src/lib.rs", 620_000),
        ("beezip-1.0/src/tests/round_trip.rs", 512_000),
        ("beezip-1.0/docs/guide.md", 30_000),
        ("beezip-1.0/docs/images/logo.png", 22_000),
    ];
    for (name, size) in files {
        tar.extend_from_slice(&tar_header(name, size, false));
        tar.extend(std::iter::repeat_n(b'x', size as usize));
        tar.resize(tar.len().div_ceil(512) * 512, 0);
    }
    tar.extend_from_slice(&[0u8; 1024]);
    std::fs::write(dir.join("project.tar"), tar).unwrap();
}
