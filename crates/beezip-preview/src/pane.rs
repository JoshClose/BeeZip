//! The preview's window (docs/M16.md §3, layout A). It draws the summary block itself: the type's
//! icon, the file's name and type, label/value rows and notes. Under it, a native list view in
//! report view with owner data, so any number of rows works, shows the tree: Name and Size, an
//! indent per level and an open/closed mark on folders.
//!
//! - **Keys:** Right opens a folder (or moves into an open one), Left closes it (or moves to its
//!   folder), Enter toggles. Typing finds a name.
//! - **Mouse:** a click on a folder's mark toggles it, as does a double-click on the row.
//! - **Sorting:** a header click sorts by name or size within each folder, folders first.
//! - **Looks:** colours and font from `IPreviewHandlerVisuals`; on a dark background the list
//!   and its header take the dark themes (`DarkMode_Explorer`, `DarkMode_ItemsView`). Sizes follow the window's DPI (the
//!   thread that makes the window is per-monitor aware, v2).
//!
//! The window owns its state through an `Rc` kept in `GWLP_USERDATA` and freed at
//! `WM_NCDESTROY`. Each message holds its own clone, and no `RefCell` borrow is held across a
//! call that sends a message back.

use std::cell::{Cell, RefCell};
use std::rc::Rc;
use std::sync::atomic::Ordering;
use std::sync::{Arc, Once};

use windows::Win32::Foundation::{
    COLORREF, ERROR_CLASS_ALREADY_EXISTS, GetLastError, HANDLE, HINSTANCE, HWND, LPARAM, LRESULT,
    POINT, RECT, SIZE, WPARAM,
};
use windows::Win32::Graphics::Gdi::{
    BI_RGB, BITMAPINFO, BITMAPINFOHEADER, BeginPaint, BitBlt, CLEARTYPE_QUALITY, COLOR_WINDOW,
    COLOR_WINDOWTEXT, CreateCompatibleBitmap, CreateCompatibleDC, CreateDIBSection,
    CreateFontIndirectW, CreateSolidBrush, DEFAULT_CHARSET, DIB_RGB_COLORS, DRAW_TEXT_FORMAT,
    DT_CALCRECT, DT_CENTER, DT_END_ELLIPSIS, DT_NOPREFIX, DT_SINGLELINE, DT_VCENTER, DT_WORDBREAK,
    DeleteDC, DeleteObject, DrawTextW, EndPaint, FillRect, GetDC, GetSysColor,
    GetTextExtentPoint32W, GetTextMetricsW, HBITMAP, HBRUSH, HDC, HFONT, HGDIOBJ, InvalidateRect,
    LOGFONTW, PAINTSTRUCT, ReleaseDC, SRCCOPY, SelectObject, SetBkMode, SetTextColor, TEXTMETRICW,
    TRANSPARENT,
};
use windows::Win32::UI::Controls::{
    CDDS_ITEMPOSTPAINT, CDDS_ITEMPREPAINT, CDDS_PREPAINT, CDDS_SUBITEM, CDRF_DODEFAULT,
    CDRF_NEWFONT, CDRF_NOTIFYITEMDRAW, CDRF_NOTIFYPOSTPAINT, CDRF_NOTIFYSUBITEMDRAW, HDF_SORTDOWN,
    HDF_SORTUP, HDI_FORMAT, HDITEMW, HDM_GETITEMW, HDM_SETITEMW, HIMAGELIST, ICC_LISTVIEW_CLASSES,
    ILC_COLOR32, ILC_MASK, INITCOMMONCONTROLSEX, ImageList_AddMasked, ImageList_Create,
    ImageList_Destroy, InitCommonControlsEx, LVCF_FMT, LVCF_SUBITEM, LVCF_TEXT, LVCF_WIDTH,
    LVCFMT_LEFT, LVCFMT_RIGHT, LVCOLUMNW, LVFI_PARTIAL, LVFI_STRING, LVHITTESTINFO,
    LVHT_ONITEMICON, LVIF_IMAGE, LVIF_INDENT, LVIF_TEXT, LVIR_ICON, LVIS_FOCUSED, LVIS_SELECTED,
    LVITEMW, LVM_ENSUREVISIBLE, LVM_GETHEADER, LVM_GETITEMRECT, LVM_GETNEXTITEM, LVM_INSERTCOLUMNW,
    LVM_SETBKCOLOR, LVM_SETCOLUMNWIDTH, LVM_SETEXTENDEDLISTVIEWSTYLE, LVM_SETIMAGELIST,
    LVM_SETITEMCOUNT, LVM_SETITEMSTATE, LVM_SETTEXTBKCOLOR, LVM_SETTEXTCOLOR, LVM_SUBITEMHITTEST,
    LVN_COLUMNCLICK, LVN_GETDISPINFOW, LVN_KEYDOWN, LVN_ODFINDITEMW, LVNI_FOCUSED,
    LVS_EX_DOUBLEBUFFER, LVS_EX_FULLROWSELECT, LVS_OWNERDATA, LVS_REPORT, LVS_SHOWSELALWAYS,
    LVS_SINGLESEL, LVSICF_NOINVALIDATEALL, LVSICF_NOSCROLL, LVSIL_SMALL, NM_CLICK, NM_CUSTOMDRAW,
    NM_DBLCLK, NM_RETURN, NMCUSTOMDRAW, NMHDR, NMITEMACTIVATE, NMLISTVIEW, NMLVCUSTOMDRAW,
    NMLVDISPINFOW, NMLVFINDITEMW, NMLVKEYDOWN, SetWindowTheme, WC_LISTVIEW,
};
use windows::Win32::UI::HiDpi::{GetDpiForWindow, SystemParametersInfoForDpi};
use windows::Win32::UI::Input::KeyboardAndMouse::{SetFocus, VK_LEFT, VK_RIGHT};
use windows::Win32::UI::Shell::{DefSubclassProc, RemoveWindowSubclass, SetWindowSubclass};
use windows::Win32::UI::WindowsAndMessaging::{
    CREATESTRUCTW, CreateWindowExW, DI_NORMAL, DefWindowProcW, DestroyIcon, DestroyWindow,
    DrawIconEx, GWL_STYLE, GWLP_USERDATA, GetClientRect, GetWindowLongPtrW, HICON, HMENU,
    IDC_ARROW, IsWindow, KillTimer, LoadCursorW, MoveWindow, NONCLIENTMETRICSW, RegisterClassExW,
    SPI_GETNONCLIENTMETRICS, SW_HIDE, SW_SHOWNA, SWP_NOACTIVATE, SWP_NOZORDER, SendMessageW,
    SetParent, SetPropW, SetTimer, SetWindowLongPtrW, SetWindowPos, SetWindowTextW, ShowWindow,
    UnregisterClassW, WINDOW_EX_STYLE, WINDOW_STYLE, WM_DESTROY, WM_DPICHANGED_AFTERPARENT,
    WM_ERASEBKGND, WM_NCCREATE, WM_NCDESTROY, WM_NOTIFY, WM_PAINT, WM_PRINTCLIENT, WM_SETFOCUS,
    WM_SETFONT, WM_SIZE, WM_TIMER, WNDCLASSEXW, WS_CHILD, WS_CLIPCHILDREN, WS_CLIPSIBLINGS,
    WS_TABSTOP, WS_VISIBLE,
};
use windows_core::{HSTRING, PCWSTR, w};

use crate::guard::guard_or;
use crate::item::{self, Item};
use crate::model::Prepared;
use crate::strings;
use crate::tree::{Sort, SortKey, Tree};
use crate::win::{self, PerMonitorDpi, is_dark, mix, wide};
use crate::worker::{Job, WM_DONE};

/// Set once the pane shows its result or its line instead (tests/host.rs waits for it).
pub const PROP_SHOWN: PCWSTR = w!("BeeZip.Preview.Shown");
/// The integrity level the reading thread read at, as its RID (tests/host.rs checks it).
pub const PROP_INTEGRITY: PCWSTR = w!("BeeZip.Preview.Integrity");

const CLASS: PCWSTR = w!("BeeZipPreviewPane");
const LIST_ID: usize = 1;
const TIMER_READING: usize = 1;
/// "Reading…" appears only when reading takes longer than this, so a quick listing never
/// flashes it.
const READING_DELAY_MS: u32 = 250;
/// Segoe MDL2 Assets' ChevronRightSmall and ChevronDownSmall: Explorer's tree marks.
const GLYPH_CLOSED: &str = "\u{E970}";
const GLYPH_OPEN: &str = "\u{E96E}";

/// What `IPreviewHandlerVisuals` set. Windows' own colours until it does.
#[derive(Clone, Copy)]
pub struct Visuals {
    pub background: COLORREF,
    pub text: COLORREF,
    pub font: Option<LOGFONTW>,
    /// The DPI `font` was given for: the system DPI of the app whose window the pane is in
    /// (`win::font_dpi_of`). Explorer gives it for its system DPI, which isn't the window's when
    /// the screens' scales differ or a remote session's scale changed after sign-in, nor the
    /// hosting process's when that started after the change.
    pub font_dpi: u32,
}

impl Default for Visuals {
    fn default() -> Self {
        // SAFETY: plain reads of the system's colours.
        let (background, text) = unsafe {
            (
                COLORREF(GetSysColor(COLOR_WINDOW)),
                COLORREF(GetSysColor(COLOR_WINDOWTEXT)),
            )
        };
        Self {
            background,
            text,
            font: None,
            font_dpi: 96,
        }
    }
}

/// What the pane shows.
pub enum Content {
    /// The reading thread is at work.
    Loading,
    /// One line instead of a preview.
    Message(String),
    Ready(Box<Prepared>),
}

/// The window's state, shared by its messages.
struct Pane {
    hwnd: Cell<HWND>,
    list: Cell<HWND>,
    /// Taken over by the window at `WM_NCCREATE`.
    adopted: Cell<bool>,
    v: RefCell<View>,
}

struct View {
    visuals: Visuals,
    dpi: u32,
    fonts: Option<Fonts>,
    brush: HBRUSH,
    icon: Option<HICON>,
    name: String,
    type_line: String,
    rows: Vec<(String, String)>,
    notes: Vec<String>,
    tree: Option<Tree>,
    job: Option<Arc<Job>>,
    loading: bool,
}

struct Fonts {
    normal: HFONT,
    name: HFONT,
    glyph: HFONT,
    /// Line heights.
    line: i32,
    name_line: i32,
}

impl Drop for Fonts {
    fn drop(&mut self) {
        // SAFETY: fonts this struct made, deselected from every DC by now.
        unsafe {
            let _ = DeleteObject(HGDIOBJ(self.normal.0));
            let _ = DeleteObject(HGDIOBJ(self.name.0));
            let _ = DeleteObject(HGDIOBJ(self.glyph.0));
        }
    }
}

impl Drop for View {
    fn drop(&mut self) {
        // A window gone before its reading thread finished: the thread stops and drops its result.
        if let Some(job) = &self.job {
            job.cancel.store(true, Ordering::Relaxed);
        }
        // SAFETY: GDI objects this view made, used by nothing else.
        unsafe {
            if !self.brush.is_invalid() {
                let _ = DeleteObject(HGDIOBJ(self.brush.0));
            }
            if let Some(icon) = self.icon.take() {
                let _ = DestroyIcon(icon);
            }
        }
    }
}

impl View {
    fn px(&self, n: i32) -> i32 {
        scale(n, self.dpi)
    }

    fn dark(&self) -> bool {
        is_dark(self.visuals.background)
    }

    fn dim(&self) -> COLORREF {
        mix(self.visuals.text, self.visuals.background, 165)
    }

    /// Draws the summary block, or only measures it: the y where the list starts.
    fn draw(&self, hdc: HDC, width: i32, paint: bool) -> i32 {
        let Some(fonts) = &self.fonts else { return 0 };
        let pad = self.px(12);
        let icon_px = self.px(32);
        let right = (width - pad).max(pad);
        // SAFETY: drawing on a DC the caller owns, with fonts that live as long as `self`.
        unsafe {
            SetBkMode(hdc, TRANSPARENT);
            let old = SelectObject(hdc, HGDIOBJ(fonts.name.0));
            if paint && let Some(icon) = self.icon {
                let _ = DrawIconEx(hdc, pad, pad, icon, icon_px, icon_px, 0, None, DI_NORMAL);
            }
            let tx = pad + icon_px + self.px(10);
            let mut y = pad;
            if paint {
                SetTextColor(hdc, self.visuals.text);
                text(
                    hdc,
                    &self.name,
                    rect(tx, y, right, y + fonts.name_line),
                    ONE_LINE,
                );
            }
            y += fonts.name_line;
            SelectObject(hdc, HGDIOBJ(fonts.normal.0));
            if !self.type_line.is_empty() {
                if paint {
                    SetTextColor(hdc, self.dim());
                    text(
                        hdc,
                        &self.type_line,
                        rect(tx, y, right, y + fonts.line),
                        ONE_LINE,
                    );
                }
                y += fonts.line;
            }
            y = y.max(pad + icon_px) + self.px(12);
            let label_w = self
                .rows
                .iter()
                .map(|(label, _)| extent(hdc, label))
                .max()
                .unwrap_or(0);
            let vx = pad + label_w + self.px(16);
            for (label, value) in &self.rows {
                if paint {
                    SetTextColor(hdc, self.dim());
                    text(hdc, label, rect(pad, y, vx, y + fonts.line), ONE_LINE);
                    SetTextColor(hdc, self.visuals.text);
                    text(hdc, value, rect(vx, y, right, y + fonts.line), ONE_LINE);
                }
                y += fonts.line + self.px(2);
            }
            for note in &self.notes {
                y += self.px(6);
                let mut r = rect(pad, y, right, y);
                let flags = DT_WORDBREAK | DT_NOPREFIX;
                let mut w = wide(note);
                DrawTextW(hdc, &mut w, &mut r, flags | DT_CALCRECT);
                if paint {
                    SetTextColor(hdc, self.visuals.text);
                    let mut r = rect(pad, y, right, r.bottom);
                    DrawTextW(hdc, &mut w, &mut r, flags);
                }
                y = r.bottom + self.px(2);
            }
            SelectObject(hdc, old);
            y + self.px(8)
        }
    }

    /// The window's text, for screen readers and tests: everything the block shows.
    fn text(&self) -> String {
        let mut lines = vec![self.name.clone()];
        if !self.type_line.is_empty() {
            lines.push(self.type_line.clone());
        }
        lines.extend(self.rows.iter().map(|(l, v)| format!("{l}\t{v}")));
        lines.extend(self.notes.iter().cloned());
        lines.join("\n")
    }

    fn has_rows(&self) -> bool {
        self.tree.as_ref().is_some_and(|t| t.rows() > 0)
    }
}

const ONE_LINE: DRAW_TEXT_FORMAT =
    DRAW_TEXT_FORMAT(DT_SINGLELINE.0 | DT_END_ELLIPSIS.0 | DT_NOPREFIX.0 | DT_VCENTER.0);

fn scale(n: i32, dpi: u32) -> i32 {
    (n * dpi as i32 + 48) / 96
}

fn rect(left: i32, top: i32, right: i32, bottom: i32) -> RECT {
    RECT {
        left,
        top,
        right,
        bottom,
    }
}

/// # Safety
/// `hdc` is a live DC.
unsafe fn text(hdc: HDC, s: &str, mut r: RECT, flags: DRAW_TEXT_FORMAT) {
    if s.is_empty() || r.right <= r.left {
        return;
    }
    let mut w = wide(s);
    // SAFETY: as the caller promises; `w` and `r` are ours.
    unsafe { DrawTextW(hdc, &mut w, &mut r, flags) };
}

/// # Safety
/// `hdc` is a live DC.
unsafe fn extent(hdc: HDC, s: &str) -> i32 {
    let mut size = SIZE::default();
    // SAFETY: as the caller promises.
    let _ = unsafe { GetTextExtentPoint32W(hdc, &wide(s), &mut size) };
    size.cx
}

/// A font's `lfHeight` given for `from` DPI, for `to`.
fn scaled_height(height: i32, from: u32, to: u32) -> i32 {
    (i64::from(height) * i64::from(to) / i64::from(from.max(1))) as i32
}

/// The fonts for `visuals` at `dpi`: the host's font scaled from the DPI it was given for, or
/// Windows' message font.
fn make_fonts(visuals: &Visuals, dpi: u32) -> Fonts {
    let base = match visuals.font {
        Some(mut lf) => {
            lf.lfHeight = scaled_height(lf.lfHeight, visuals.font_dpi, dpi);
            lf
        }
        None => {
            let mut ncm = NONCLIENTMETRICSW {
                cbSize: size_of::<NONCLIENTMETRICSW>() as u32,
                ..Default::default()
            };
            // SAFETY: `ncm` is a writable NONCLIENTMETRICSW of the size it says.
            let _ = unsafe {
                SystemParametersInfoForDpi(
                    SPI_GETNONCLIENTMETRICS.0,
                    ncm.cbSize,
                    Some((&raw mut ncm).cast()),
                    0,
                    dpi,
                )
            };
            ncm.lfMessageFont
        }
    };
    let mut name = base;
    name.lfWeight = 600;
    name.lfHeight = base.lfHeight * 5 / 4;
    let mut glyph = LOGFONTW {
        lfHeight: -scale(10, dpi),
        lfCharSet: DEFAULT_CHARSET,
        lfQuality: CLEARTYPE_QUALITY,
        ..Default::default()
    };
    for (i, c) in "Segoe MDL2 Assets".encode_utf16().enumerate() {
        glyph.lfFaceName[i] = c;
    }
    // SAFETY: fonts made from LOGFONTs on the stack, owned by the returned Fonts; the screen
    // DC is released.
    unsafe {
        let normal = CreateFontIndirectW(&base);
        let name = CreateFontIndirectW(&name);
        let glyph = CreateFontIndirectW(&glyph);
        let line_of = |font: HFONT| {
            let dc = GetDC(None);
            let old = SelectObject(dc, HGDIOBJ(font.0));
            let mut tm = TEXTMETRICW::default();
            let _ = GetTextMetricsW(dc, &mut tm);
            SelectObject(dc, old);
            ReleaseDC(None, dc);
            tm.tmHeight + tm.tmExternalLeading
        };
        Fonts {
            line: line_of(normal),
            name_line: line_of(name),
            normal,
            name,
            glyph,
        }
    }
}

/// One fully transparent image, `w` by `h`: the list's indent unit and row height, and the
/// place where a folder's mark is drawn.
fn indent_images(w: i32, h: i32) -> HIMAGELIST {
    let info = BITMAPINFO {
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
    // SAFETY: a zeroed 32-bit DIB, added to the list masked by its one colour (so it draws
    // nothing whether or not the list honours alpha) and then deleted: the image list keeps its
    // own copy.
    unsafe {
        let list = ImageList_Create(w, h, ILC_COLOR32 | ILC_MASK, 1, 0);
        let mut bits = std::ptr::null_mut();
        if let Ok(bmp) = CreateDIBSection(None, &info, DIB_RGB_COLORS, &mut bits, None, 0) {
            ImageList_AddMasked(list, bmp, COLORREF(0));
            let _ = DeleteObject(HGDIOBJ(bmp.0));
        }
        list
    }
}

fn register_class() {
    static ONCE: Once = Once::new();
    ONCE.call_once(|| {
        let instance = HINSTANCE(win::module().0);
        let class = WNDCLASSEXW {
            cbSize: size_of::<WNDCLASSEXW>() as u32,
            lpfnWndProc: Some(wndproc),
            hInstance: instance,
            // SAFETY: a system cursor.
            hCursor: unsafe { LoadCursorW(None, IDC_ARROW) }.unwrap_or_default(),
            lpszClassName: CLASS,
            ..Default::default()
        };
        // SAFETY: a class of this DLL's. One left by an earlier load of the DLL at the same
        // address names a window procedure that's gone: it's replaced.
        unsafe {
            if RegisterClassExW(&class) == 0 && GetLastError() == ERROR_CLASS_ALREADY_EXISTS {
                let _ = UnregisterClassW(CLASS, Some(instance));
                RegisterClassExW(&class);
            }
        }
    });
}

/// Makes the pane in `parent` and shows `content`. `job` is the reading thread's, when one runs.
pub fn create(
    parent: HWND,
    area: RECT,
    visuals: &Visuals,
    item: &Item,
    content: Content,
    job: Option<Arc<Job>>,
) -> windows_core::Result<HWND> {
    let _dpi = PerMonitorDpi::enter();
    register_class();
    // SAFETY: the parent is the host's live window.
    let dpi = unsafe { GetDpiForWindow(parent) }.max(96);
    let pane = Rc::new(Pane {
        hwnd: Cell::new(HWND::default()),
        list: Cell::new(HWND::default()),
        adopted: Cell::new(false),
        v: RefCell::new(View {
            visuals: *visuals,
            dpi,
            fonts: None,
            brush: HBRUSH::default(),
            icon: None,
            name: item.name.clone(),
            type_line: String::new(),
            rows: Vec::new(),
            notes: Vec::new(),
            tree: None,
            job,
            loading: false,
        }),
    });
    let raw = Rc::into_raw(Rc::clone(&pane));
    // SAFETY: the class is registered; `raw` goes to WM_NCCREATE, which takes it over.
    let made = unsafe {
        CreateWindowExW(
            WINDOW_EX_STYLE(0),
            CLASS,
            None,
            WS_CHILD | WS_CLIPCHILDREN,
            area.left,
            area.top,
            area.right - area.left,
            area.bottom - area.top,
            Some(parent),
            None,
            Some(HINSTANCE(win::module().0)),
            Some(raw.cast()),
        )
    };
    let hwnd = match made {
        Ok(hwnd) => hwnd,
        Err(e) => {
            if !pane.adopted.get() {
                // SAFETY: the window never took `raw` over, so it's still ours to free.
                drop(unsafe { Rc::from_raw(raw) });
            }
            return Err(e);
        }
    };
    pane.make_list();
    pane.restyle();
    {
        let mut v = pane.v.borrow_mut();
        let px = v.px(32);
        v.icon = item::icon(&item.name, px);
    }
    pane.show(content);
    // SAFETY: our own window.
    unsafe {
        let _ = ShowWindow(hwnd, SW_SHOWNA);
    }
    Ok(hwnd)
}

/// The pane in `hwnd`, for a call from the handler.
fn with_pane<R>(hwnd: HWND, f: impl FnOnce(&Pane) -> R) -> Option<R> {
    // SAFETY: a window of our class keeps a live `Rc<Pane>` in its user data until
    // WM_NCDESTROY; a clone keeps it alive for the call. Anything else has none.
    unsafe {
        if hwnd.is_invalid() || !IsWindow(Some(hwnd)).as_bool() {
            return None;
        }
        let ptr = GetWindowLongPtrW(hwnd, GWLP_USERDATA) as *const Pane;
        if ptr.is_null() {
            return None;
        }
        Rc::increment_strong_count(ptr);
        let pane = Rc::from_raw(ptr);
        Some(f(&pane))
    }
}

pub fn set_rect(hwnd: HWND, area: RECT) {
    // SAFETY: our own window; moving it sends WM_SIZE, which lays it out.
    unsafe {
        let _ = SetWindowPos(
            hwnd,
            None,
            area.left,
            area.top,
            area.right - area.left,
            area.bottom - area.top,
            SWP_NOZORDER | SWP_NOACTIVATE,
        );
    }
}

pub fn set_parent(hwnd: HWND, parent: HWND, area: RECT) {
    // SAFETY: our own window, into the host's.
    unsafe {
        let _ = SetParent(hwnd, Some(parent));
    }
    set_rect(hwnd, area);
}

pub fn set_visuals(hwnd: HWND, visuals: &Visuals) {
    with_pane(hwnd, |pane| {
        {
            let mut v = pane.v.borrow_mut();
            v.visuals = *visuals;
        }
        pane.restyle();
    });
}

/// Shows one line instead of a preview: the reading thread couldn't start.
pub fn show_line(hwnd: HWND, line: String) {
    with_pane(hwnd, |pane| {
        pane.v.borrow_mut().job = None;
        pane.show(Content::Message(line));
    });
}

/// The list, when it shows: what takes the focus.
pub fn focus_target(hwnd: HWND) -> Option<HWND> {
    with_pane(hwnd, |pane| {
        let list = pane.list.get();
        shown(list).then_some(list)
    })
    .flatten()
}

/// Whether our own child is shown, whatever its parents are.
fn shown(hwnd: HWND) -> bool {
    // SAFETY: a plain query of our own window.
    let style = unsafe { GetWindowLongPtrW(hwnd, GWL_STYLE) };
    !hwnd.is_invalid() && style as u32 & WS_VISIBLE.0 != 0
}

pub fn destroy(hwnd: HWND) {
    // SAFETY: our own window, on the thread that made it (the handler's).
    unsafe {
        if IsWindow(Some(hwnd)).as_bool() {
            let _ = DestroyWindow(hwnd);
        }
    }
}

/// A notification's struct, copied out of the pointer Windows passed.
///
/// # Safety
/// `lparam` points at a `T`, aligned or not.
unsafe fn read<T: Copy>(lparam: LPARAM) -> T {
    // SAFETY: as the caller promises.
    unsafe { (lparam.0 as *const T).read_unaligned() }
}

/// Lets `f` answer in a notification's struct: copied out, changed, and copied back.
///
/// # Safety
/// `lparam` points at a writable `T`, aligned or not.
unsafe fn update<T: Copy, R>(lparam: LPARAM, f: impl FnOnce(&mut T) -> R) -> R {
    let p = lparam.0 as *mut T;
    // SAFETY: as the caller promises.
    let mut copy = unsafe { p.read_unaligned() };
    let result = f(&mut copy);
    // SAFETY: as above.
    unsafe { p.write_unaligned(copy) };
    result
}

fn send(hwnd: HWND, msg: u32, wparam: usize, lparam: isize) -> isize {
    // SAFETY: messages to our own controls, with arguments each message documents.
    unsafe { SendMessageW(hwnd, msg, Some(WPARAM(wparam)), Some(LPARAM(lparam))).0 }
}

impl Pane {
    fn px(&self, n: i32) -> i32 {
        self.v.borrow().px(n)
    }

    fn make_list(&self) {
        let hwnd = self.hwnd.get();
        let style = WS_CHILD.0
            | WS_TABSTOP.0
            | WS_CLIPSIBLINGS.0
            | LVS_REPORT
            | LVS_OWNERDATA
            | LVS_SINGLESEL
            | LVS_SHOWSELALWAYS;
        let list = win::with_controls6(|| {
            let icc = INITCOMMONCONTROLSEX {
                dwSize: size_of::<INITCOMMONCONTROLSEX>() as u32,
                dwICC: ICC_LISTVIEW_CLASSES,
            };
            // SAFETY: inside the DLL's Common Controls 6 context, so the list is version 6's.
            unsafe {
                let _ = InitCommonControlsEx(&icc);
                CreateWindowExW(
                    WINDOW_EX_STYLE(0),
                    WC_LISTVIEW,
                    None,
                    WINDOW_STYLE(style),
                    0,
                    0,
                    0,
                    0,
                    Some(hwnd),
                    Some(HMENU(LIST_ID as *mut _)),
                    Some(HINSTANCE(win::module().0)),
                    None,
                )
            }
        });
        let Ok(list) = list else { return };
        self.list.set(list);
        let ex = (LVS_EX_FULLROWSELECT | LVS_EX_DOUBLEBUFFER) as isize;
        send(list, LVM_SETEXTENDEDLISTVIEWSTYLE, ex as usize, ex);
        for (i, (title, fmt)) in [
            (strings::column_name(), LVCFMT_LEFT),
            (strings::column_size(), LVCFMT_RIGHT),
        ]
        .into_iter()
        .enumerate()
        {
            let mut title = wide(&title);
            title.push(0);
            let column = LVCOLUMNW {
                mask: LVCF_FMT | LVCF_TEXT | LVCF_SUBITEM | LVCF_WIDTH,
                fmt,
                cx: 100,
                pszText: windows_core::PWSTR(title.as_mut_ptr()),
                iSubItem: i as i32,
                ..Default::default()
            };
            send(list, LVM_INSERTCOLUMNW, i, (&raw const column) as isize);
        }
        // The header's text in the dark theme comes from its own custom draw, which the list
        // receives. The pane outlives the list, its child.
        // SAFETY: the subclass is removed at the list's WM_NCDESTROY.
        unsafe {
            let _ = SetWindowSubclass(list, Some(list_proc), 1, std::ptr::from_ref(self) as usize);
        }
    }

    /// Applies the visuals and DPI: fonts, colours, the list's theme and row height, layout.
    fn restyle(&self) {
        let hwnd = self.hwnd.get();
        let list = self.list.get();
        let (font, background, text, dark, images) = {
            let mut v = self.v.borrow_mut();
            // SAFETY: our own window.
            v.dpi = unsafe { GetDpiForWindow(hwnd) }.max(96);
            let fonts = make_fonts(&v.visuals, v.dpi);
            let images = (v.px(16), fonts.line + v.px(8));
            let font = fonts.normal;
            v.fonts = Some(fonts);
            // SAFETY: a brush owned by the view, the old one deleted.
            unsafe {
                if !v.brush.is_invalid() {
                    let _ = DeleteObject(HGDIOBJ(v.brush.0));
                }
                v.brush = CreateSolidBrush(v.visuals.background);
            }
            (font, v.visuals.background, v.visuals.text, v.dark(), images)
        };
        if !list.is_invalid() {
            let images = indent_images(images.0, images.1);
            let old = send(list, LVM_SETIMAGELIST, LVSIL_SMALL as usize, images.0);
            if old != 0 {
                // SAFETY: the list's previous image list, ours.
                unsafe {
                    let _ = ImageList_Destroy(Some(HIMAGELIST(old)));
                }
            }
            send(list, WM_SETFONT, font.0 as usize, 1);
            send(list, LVM_SETBKCOLOR, 0, background.0 as isize);
            send(list, LVM_SETTEXTBKCOLOR, 0, background.0 as isize);
            send(list, LVM_SETTEXTCOLOR, 0, text.0 as isize);
            // The header's dark theme is ItemsView's: Explorer's has no dark header.
            let (theme, header_theme) = if dark {
                (w!("DarkMode_Explorer"), w!("DarkMode_ItemsView"))
            } else {
                (w!("Explorer"), w!("ItemsView"))
            };
            let header = HWND(send(list, LVM_GETHEADER, 0, 0) as *mut _);
            // SAFETY: our own controls.
            unsafe {
                let _ = SetWindowTheme(list, theme, PCWSTR::null());
                if !header.is_invalid() {
                    let _ = SetWindowTheme(header, header_theme, PCWSTR::null());
                }
            }
        }
        self.layout();
    }

    /// Shows `content` in the block and the list.
    fn show(&self, content: Content) {
        let hwnd = self.hwnd.get();
        let loading = matches!(content, Content::Loading);
        {
            let mut v = self.v.borrow_mut();
            v.loading = loading;
            v.rows.clear();
            v.notes.clear();
            v.tree = None;
            match content {
                Content::Loading => {}
                // No type line: what the shell would say is sometimes only a ProgID.
                Content::Message(line) => {
                    v.type_line.clear();
                    v.notes.push(line);
                }
                Content::Ready(prepared) => {
                    let Prepared {
                        type_line,
                        rows,
                        notes,
                        tree,
                    } = *prepared;
                    v.type_line = type_line;
                    v.rows = rows;
                    v.notes = notes;
                    v.tree = Some(tree);
                }
            }
        }
        // SAFETY: our own window: a timer, its text and a property.
        unsafe {
            if loading {
                SetTimer(Some(hwnd), TIMER_READING, READING_DELAY_MS, None);
            } else {
                let _ = KillTimer(Some(hwnd), TIMER_READING);
                let _ = SetPropW(
                    hwnd,
                    PROP_SHOWN,
                    Some(HANDLE(std::ptr::without_provenance_mut(1))),
                );
            }
            let text = self.v.borrow().text();
            let _ = SetWindowTextW(hwnd, &HSTRING::from(text));
        }
        let count = self.v.borrow().tree.as_ref().map_or(0, Tree::rows);
        let list = self.list.get();
        if !list.is_invalid() {
            send(list, LVM_SETITEMCOUNT, count, 0);
            self.mark_sort();
            if count > 0 {
                self.set_state(0, LVIS_FOCUSED.0, LVIS_FOCUSED.0);
            }
        }
        self.layout();
    }

    /// Places the list under the block, or hides it, and fits its columns.
    fn layout(&self) {
        let hwnd = self.hwnd.get();
        let list = self.list.get();
        let mut client = RECT::default();
        // SAFETY: our own window.
        let _ = unsafe { GetClientRect(hwnd, &mut client) };
        let (top, show) = {
            let v = self.v.borrow();
            // SAFETY: a DC of our own window, released below.
            let top = unsafe {
                let dc = GetDC(Some(hwnd));
                let top = v.draw(dc, client.right, false);
                ReleaseDC(Some(hwnd), dc);
                top
            };
            (top, v.has_rows())
        };
        if !list.is_invalid() {
            let left = self.px(4);
            // SAFETY: our own child.
            unsafe {
                if show {
                    let _ = MoveWindow(
                        list,
                        left,
                        top,
                        (client.right - left).max(0),
                        (client.bottom - top).max(0),
                        true,
                    );
                    let _ = ShowWindow(list, SW_SHOWNA);
                } else {
                    let _ = ShowWindow(list, SW_HIDE);
                }
            }
            if show {
                self.fit_columns();
            }
        }
        // SAFETY: our own window.
        unsafe {
            let _ = InvalidateRect(Some(hwnd), None, false);
        }
    }

    /// Size gets what its widest value needs; Name the rest of the width.
    fn fit_columns(&self) {
        let list = self.list.get();
        let mut client = RECT::default();
        // SAFETY: our own child.
        let _ = unsafe { GetClientRect(list, &mut client) };
        let size_w = self.px(88);
        let name_w = (client.right - size_w).max(self.px(80));
        send(list, LVM_SETCOLUMNWIDTH, 1, size_w as isize);
        send(list, LVM_SETCOLUMNWIDTH, 0, name_w as isize);
    }

    fn paint(&self, hdc: HDC) {
        let hwnd = self.hwnd.get();
        let mut client = RECT::default();
        // SAFETY: our own window.
        let _ = unsafe { GetClientRect(hwnd, &mut client) };
        let (w, h) = (client.right.max(1), client.bottom.max(1));
        let v = self.v.borrow();
        // Drawn off-screen and copied, so a resize doesn't flicker.
        // SAFETY: a memory DC and bitmap made, used and deleted here.
        unsafe {
            let mem = CreateCompatibleDC(Some(hdc));
            let bmp: HBITMAP = CreateCompatibleBitmap(hdc, w, h);
            let old = SelectObject(mem, HGDIOBJ(bmp.0));
            FillRect(mem, &client, v.brush);
            v.draw(mem, w, true);
            let _ = BitBlt(hdc, 0, 0, w, h, Some(mem), 0, 0, SRCCOPY);
            SelectObject(mem, old);
            let _ = DeleteObject(HGDIOBJ(bmp.0));
            let _ = DeleteDC(mem);
        }
    }

    fn on_done(&self, generation: u64) {
        let hwnd = self.hwnd.get();
        let done = {
            let v = self.v.borrow();
            match &v.job {
                Some(job) if job.generation == generation => job.take(),
                _ => None,
            }
        };
        let Some(done) = done else { return };
        if let Some(rid) = done.integrity {
            // SAFETY: a property of our own window.
            unsafe {
                let _ = SetPropW(
                    hwnd,
                    PROP_INTEGRITY,
                    Some(HANDLE(std::ptr::without_provenance_mut(rid as usize))),
                );
            }
        }
        self.v.borrow_mut().job = None;
        match done.outcome {
            Ok(prepared) => self.show(Content::Ready(prepared)),
            Err(line) => self.show(Content::Message(line)),
        }
    }

    fn on_timer(&self) {
        let hwnd = self.hwnd.get();
        // SAFETY: our own timer.
        unsafe {
            let _ = KillTimer(Some(hwnd), TIMER_READING);
        }
        let mut v = self.v.borrow_mut();
        if v.loading && v.notes.is_empty() {
            v.notes.push(strings::reading());
            drop(v);
            self.layout();
        }
    }

    fn on_dpi(&self) {
        {
            let mut v = self.v.borrow_mut();
            let old = v.dpi;
            // SAFETY: our own window.
            let new = unsafe { GetDpiForWindow(self.hwnd.get()) }.max(96);
            if new == old {
                return;
            }
            // The host's font stays given for `visuals.font_dpi`: make_fonts scales it from there.
            if let Some(icon) = v.icon.take() {
                // SAFETY: an icon the view owns.
                unsafe {
                    let _ = DestroyIcon(icon);
                }
            }
            let px = scale(32, new);
            v.icon = item::icon(&v.name, px);
        }
        self.restyle();
    }

    // The list's notifications.

    fn notify(&self, lparam: LPARAM) -> Option<LRESULT> {
        // SAFETY: WM_NOTIFY's lParam points at an NMHDR, the start of each notification's
        // struct, which the codes below name. Windows doesn't promise their alignment (some
        // come packed), so each is copied out, and back when the pane answers in it.
        let hdr = unsafe { read::<NMHDR>(lparam) };
        if hdr.hwndFrom != self.list.get() {
            return None;
        }
        let result = match hdr.code {
            // SAFETY: (each arm) the struct this notification sends.
            LVN_GETDISPINFOW => {
                unsafe { update::<NMLVDISPINFOW, _>(lparam, |info| self.disp_info(info)) };
                0
            }
            NM_CUSTOMDRAW => unsafe {
                update::<NMLVCUSTOMDRAW, _>(lparam, |cd| self.custom_draw(cd))
            },
            LVN_KEYDOWN => {
                self.key(unsafe { read::<NMLVKEYDOWN>(lparam) }.wVKey);
                0
            }
            NM_RETURN => {
                if let Some(row) = self.focused() {
                    self.toggle(row);
                }
                0
            }
            NM_CLICK => {
                let click = unsafe { read::<NMITEMACTIVATE>(lparam) };
                if let Some(row) = self.on_mark(click.ptAction) {
                    self.toggle(row);
                }
                0
            }
            NM_DBLCLK => {
                let click = unsafe { read::<NMITEMACTIVATE>(lparam) };
                // A double-click on the mark: its first click already toggled.
                if let Ok(row) = usize::try_from(click.iItem)
                    && self.on_mark(click.ptAction).is_none()
                {
                    self.toggle(row);
                }
                0
            }
            LVN_COLUMNCLICK => {
                self.sort_by(unsafe { read::<NMLISTVIEW>(lparam) }.iSubItem);
                0
            }
            LVN_ODFINDITEMW => self.find(&unsafe { read::<NMLVFINDITEMW>(lparam) }),
            _ => return None,
        };
        Some(LRESULT(result))
    }

    fn disp_info(&self, info: &mut NMLVDISPINFOW) {
        let Ok(v) = self.v.try_borrow() else { return };
        let Some(node) = v
            .tree
            .as_ref()
            .and_then(|t| usize::try_from(info.item.iItem).ok().and_then(|r| t.row(r)))
        else {
            return;
        };
        let item = &mut info.item;
        if item.mask.0 & LVIF_TEXT.0 != 0 {
            let size;
            let text = if item.iSubItem == 0 {
                node.name.as_str()
            } else {
                size = node.size.map(strings::size).unwrap_or_default();
                size.as_str()
            };
            // SAFETY: the list gave the buffer and its length.
            unsafe { win::write_text(item.pszText, item.cchTextMax, text) };
        }
        if item.iSubItem == 0 {
            if item.mask.0 & LVIF_IMAGE.0 != 0 {
                item.iImage = 0;
            }
            if item.mask.0 & LVIF_INDENT.0 != 0 {
                item.iIndent = i32::try_from(node.depth).unwrap_or(i32::MAX);
            }
        }
    }

    fn custom_draw(&self, cd: &mut NMLVCUSTOMDRAW) -> isize {
        let stage = cd.nmcd.dwDrawStage.0;
        if stage == CDDS_PREPAINT.0 {
            return CDRF_NOTIFYITEMDRAW as isize;
        }
        if stage == CDDS_ITEMPREPAINT.0 {
            return (CDRF_NOTIFYSUBITEMDRAW | CDRF_NOTIFYPOSTPAINT) as isize;
        }
        let Ok(v) = self.v.try_borrow() else {
            return CDRF_DODEFAULT as isize;
        };
        if stage == CDDS_ITEMPREPAINT.0 | CDDS_SUBITEM.0 {
            cd.clrText = if cd.iSubItem == 1 {
                v.dim()
            } else {
                v.visuals.text
            };
            return CDRF_NEWFONT as isize;
        }
        if stage == CDDS_ITEMPOSTPAINT.0 {
            let row = cd.nmcd.dwItemSpec;
            let tree = v.tree.as_ref();
            if !tree.is_some_and(|t| t.can_open(row)) {
                return CDRF_DODEFAULT as isize;
            }
            let glyph = if tree.is_some_and(|t| t.is_open(row)) {
                GLYPH_OPEN
            } else {
                GLYPH_CLOSED
            };
            let (font, colour) = (v.fonts.as_ref().map(|f| f.glyph), v.dim());
            drop(v);
            let mut r = rect(LVIR_ICON as i32, 0, 0, 0);
            send(self.list.get(), LVM_GETITEMRECT, row, (&raw mut r) as isize);
            let hdc = cd.nmcd.hdc;
            // SAFETY: the list's DC for this item, restored before returning.
            unsafe {
                let old = font.map(|f| SelectObject(hdc, HGDIOBJ(f.0)));
                SetBkMode(hdc, TRANSPARENT);
                SetTextColor(hdc, colour);
                text(
                    hdc,
                    glyph,
                    r,
                    DRAW_TEXT_FORMAT(DT_CENTER.0 | DT_VCENTER.0 | DT_SINGLELINE.0 | DT_NOPREFIX.0),
                );
                if let Some(old) = old {
                    SelectObject(hdc, old);
                }
            }
        }
        CDRF_DODEFAULT as isize
    }

    fn focused(&self) -> Option<usize> {
        let row = send(
            self.list.get(),
            LVM_GETNEXTITEM,
            usize::MAX,
            LVNI_FOCUSED as isize,
        );
        usize::try_from(row).ok()
    }

    /// The folder row whose mark is at `pt`.
    fn on_mark(&self, pt: POINT) -> Option<usize> {
        let mut hit = LVHITTESTINFO {
            pt,
            ..Default::default()
        };
        let row = send(
            self.list.get(),
            LVM_SUBITEMHITTEST,
            0,
            (&raw mut hit) as isize,
        );
        let row = usize::try_from(row).ok()?;
        (hit.iSubItem == 0 && hit.flags.0 & LVHT_ONITEMICON.0 != 0).then_some(row)
    }

    fn key(&self, key: u16) {
        let Some(row) = self.focused() else { return };
        let (can_open, open, parent) = {
            let v = self.v.borrow();
            let Some(tree) = &v.tree else { return };
            (tree.can_open(row), tree.is_open(row), tree.parent_row(row))
        };
        if key == VK_RIGHT.0 {
            if can_open && !open {
                self.set_open(row, true);
            } else if can_open {
                self.select(row + 1);
            }
        } else if key == VK_LEFT.0 {
            if open {
                self.set_open(row, false);
            } else if let Some(parent) = parent {
                self.select(parent);
            }
        }
    }

    fn toggle(&self, row: usize) {
        let open = self
            .v
            .borrow()
            .tree
            .as_ref()
            .is_some_and(|t| t.is_open(row));
        self.set_open(row, !open);
    }

    fn set_open(&self, row: usize, open: bool) {
        let count = {
            let mut v = self.v.borrow_mut();
            let Some(tree) = v.tree.as_mut() else { return };
            if !tree.set_open(row, open) {
                return;
            }
            tree.rows()
        };
        self.recount(count);
        self.select(row);
    }

    fn recount(&self, count: usize) {
        let list = self.list.get();
        send(
            list,
            LVM_SETITEMCOUNT,
            count,
            (LVSICF_NOINVALIDATEALL | LVSICF_NOSCROLL) as isize,
        );
        // SAFETY: our own child.
        unsafe {
            let _ = InvalidateRect(Some(list), None, false);
        }
        self.fit_columns();
    }

    fn set_state(&self, row: usize, state: u32, mask: u32) {
        let item = LVITEMW {
            state: windows::Win32::UI::Controls::LIST_VIEW_ITEM_STATE_FLAGS(state),
            stateMask: windows::Win32::UI::Controls::LIST_VIEW_ITEM_STATE_FLAGS(mask),
            ..Default::default()
        };
        send(
            self.list.get(),
            LVM_SETITEMSTATE,
            row,
            (&raw const item) as isize,
        );
    }

    /// Focuses and selects `row`, alone, and scrolls to it.
    fn select(&self, row: usize) {
        let both = LVIS_FOCUSED.0 | LVIS_SELECTED.0;
        self.set_state(usize::MAX, 0, LVIS_SELECTED.0);
        self.set_state(row, both, both);
        send(self.list.get(), LVM_ENSUREVISIBLE, row, 0);
    }

    fn sort_by(&self, column: i32) {
        let focused = self.focused();
        let (kept, count) = {
            let mut v = self.v.borrow_mut();
            let Some(tree) = v.tree.as_mut() else { return };
            let key = if column == 1 {
                SortKey::Size
            } else {
                SortKey::Name
            };
            let old = tree.sort();
            let sort = if old.key == key {
                Sort {
                    key,
                    descending: !old.descending,
                }
            } else {
                // Largest first is what a size sort is for.
                Sort {
                    key,
                    descending: key == SortKey::Size,
                }
            };
            (tree.set_sort(sort, focused), tree.rows())
        };
        self.mark_sort();
        self.recount(count);
        if let Some(row) = kept {
            self.select(row);
        }
    }

    /// The header's arrow on the sorted column.
    fn mark_sort(&self) {
        let Some(sort) = self.v.borrow().tree.as_ref().map(Tree::sort) else {
            return;
        };
        let header = HWND(send(self.list.get(), LVM_GETHEADER, 0, 0) as *mut _);
        if header.is_invalid() {
            return;
        }
        for (column, key) in [(0usize, SortKey::Name), (1, SortKey::Size)] {
            let mut item = HDITEMW {
                mask: HDI_FORMAT,
                ..Default::default()
            };
            send(header, HDM_GETITEMW, column, (&raw mut item) as isize);
            item.fmt.0 &= !(HDF_SORTUP.0 | HDF_SORTDOWN.0);
            if sort.key == key {
                item.fmt.0 |= if sort.descending {
                    HDF_SORTDOWN.0
                } else {
                    HDF_SORTUP.0
                };
            }
            send(header, HDM_SETITEMW, column, (&raw const item) as isize);
        }
    }

    /// Typing a name's first letters finds it.
    fn find(&self, find: &NMLVFINDITEMW) -> isize {
        let flags = find.lvfi.flags.0;
        if flags & (LVFI_STRING.0 | LVFI_PARTIAL.0) == 0 || find.lvfi.psz.is_null() {
            return -1;
        }
        // SAFETY: the list's NUL-terminated search string.
        let Ok(prefix) = (unsafe { find.lvfi.psz.to_string() }) else {
            return -1;
        };
        let v = self.v.borrow();
        let start = usize::try_from(find.iStart).unwrap_or(0);
        v.tree
            .as_ref()
            .filter(|t| t.rows() > 0)
            .and_then(|t| t.find(&prefix, start % t.rows()))
            .map_or(-1, |row| row as isize)
    }

    /// The header's custom draw, sent to the list: its text in the visuals' colour on a dark
    /// background, which the dark theme alone leaves black.
    fn header_draw(&self, lparam: LPARAM) -> Option<LRESULT> {
        let v = self.v.try_borrow().ok()?;
        if !v.dark() {
            return None;
        }
        // SAFETY: an NM_CUSTOMDRAW from the header sends an NMCUSTOMDRAW.
        let cd = unsafe { read::<NMCUSTOMDRAW>(lparam) };
        let stage = cd.dwDrawStage.0;
        if stage == CDDS_PREPAINT.0 {
            return Some(LRESULT(CDRF_NOTIFYITEMDRAW as isize));
        }
        if stage == CDDS_ITEMPREPAINT.0 {
            // SAFETY: the header's DC for this item.
            unsafe { SetTextColor(cd.hdc, v.visuals.text) };
        }
        Some(LRESULT(CDRF_DODEFAULT as isize))
    }

    fn message(&self, msg: u32, wparam: WPARAM, lparam: LPARAM) -> Option<LRESULT> {
        let hwnd = self.hwnd.get();
        match msg {
            WM_PAINT => {
                let mut ps = PAINTSTRUCT::default();
                // SAFETY: the paint pair on our own window.
                unsafe {
                    let hdc = BeginPaint(hwnd, &mut ps);
                    self.paint(hdc);
                    let _ = EndPaint(hwnd, &ps);
                }
                Some(LRESULT(0))
            }
            WM_PRINTCLIENT => {
                self.paint(HDC(wparam.0 as *mut _));
                Some(LRESULT(0))
            }
            WM_ERASEBKGND => Some(LRESULT(1)),
            WM_SIZE => {
                self.layout();
                Some(LRESULT(0))
            }
            WM_NOTIFY => self.notify(lparam),
            WM_TIMER if wparam.0 == TIMER_READING => {
                self.on_timer();
                Some(LRESULT(0))
            }
            WM_DONE => {
                self.on_done(wparam.0 as u64);
                Some(LRESULT(0))
            }
            WM_DPICHANGED_AFTERPARENT => {
                self.on_dpi();
                Some(LRESULT(0))
            }
            WM_SETFOCUS => {
                let list = self.list.get();
                if shown(list) {
                    // SAFETY: our own child.
                    let _ = unsafe { SetFocus(Some(list)) };
                }
                Some(LRESULT(0))
            }
            WM_DESTROY => {
                // SAFETY: our own timer.
                unsafe {
                    let _ = KillTimer(Some(hwnd), TIMER_READING);
                }
                None
            }
            _ => None,
        }
    }
}

unsafe extern "system" fn wndproc(hwnd: HWND, msg: u32, wparam: WPARAM, lparam: LPARAM) -> LRESULT {
    // SAFETY: (throughout) the user data holds the pointer `create` passed, an `Rc<Pane>` that
    // WM_NCDESTROY frees; each message works on its own clone.
    unsafe {
        if msg == WM_NCCREATE {
            let cs = read::<CREATESTRUCTW>(lparam);
            let ptr = cs.lpCreateParams as *const Pane;
            if !ptr.is_null() {
                SetWindowLongPtrW(hwnd, GWLP_USERDATA, ptr as isize);
                (*ptr).hwnd.set(hwnd);
                (*ptr).adopted.set(true);
            }
            return DefWindowProcW(hwnd, msg, wparam, lparam);
        }
        let ptr = GetWindowLongPtrW(hwnd, GWLP_USERDATA) as *const Pane;
        if ptr.is_null() {
            return DefWindowProcW(hwnd, msg, wparam, lparam);
        }
        if msg == WM_NCDESTROY {
            SetWindowLongPtrW(hwnd, GWLP_USERDATA, 0);
            drop(Rc::from_raw(ptr));
            return DefWindowProcW(hwnd, msg, wparam, lparam);
        }
        Rc::increment_strong_count(ptr);
        let pane = Rc::from_raw(ptr);
        match guard_or(None, || pane.message(msg, wparam, lparam)) {
            Some(result) => result,
            None => DefWindowProcW(hwnd, msg, wparam, lparam),
        }
    }
}

unsafe extern "system" fn list_proc(
    hwnd: HWND,
    msg: u32,
    wparam: WPARAM,
    lparam: LPARAM,
    id: usize,
    data: usize,
) -> LRESULT {
    // SAFETY: `data` is the pane, which outlives its child list; the subclass goes with the
    // list.
    unsafe {
        if msg == WM_NOTIFY {
            let pane = &*(data as *const Pane);
            let hdr = read::<NMHDR>(lparam);
            if hdr.code == NM_CUSTOMDRAW
                && hdr.hwndFrom.0 as isize == send(hwnd, LVM_GETHEADER, 0, 0)
                && let Some(result) = guard_or(None, || pane.header_draw(lparam))
            {
                return result;
            }
        }
        if msg == WM_NCDESTROY {
            let _ = RemoveWindowSubclass(hwnd, Some(list_proc), id);
        }
        DefSubclassProc(hwnd, msg, wparam, lparam)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_hosts_font_is_scaled_from_the_dpi_it_was_given_for() {
        // Explorer's 9 pt for a 96-DPI system, in a pane at 150%: Windows 10 in a remote session
        // whose scale changed after sign-in.
        assert_eq!(scaled_height(-12, 96, 144), -18);
        // The same DPI: as given.
        assert_eq!(scaled_height(-18, 144, 144), -18);
        // A 150% system, the pane on a 100% screen.
        assert_eq!(scaled_height(-18, 144, 96), -12);
    }
}
