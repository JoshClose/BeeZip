//! The classic context menu for a selection, as Explorer builds it (docs/M4.md §9):
//!
//! ```text
//! cargo run -p beezip-shell --example menu_dump -- [--invoke TITLE] [--wait MS] PATH…
//! cargo run -p beezip-shell --example menu_dump -- --background [--invoke TITLE] FOLDER
//! ```
//!
//! It asks the shell for the selection's `IContextMenu` (`IShellItemArray` → `BHID_SFUIObject`),
//! as "Show more options" and Windows 10's menu do, fills a popup menu with it, opens each
//! submenu with `WM_INITMENUPOPUP`, and prints the tree: one item per line, submenus indented
//! with " >" after their title, separators as `-----`. Packaged verbs are in it too, served from
//! `DllHost.exe`, so the one tool checks both registrations.
//!
//! `--background` asks for a folder's background menu instead, the right-click on its empty
//! space: the folder's `IShellFolder::CreateViewObject(IContextMenu)`, as a folder view asks.
//! That is where "Close" is on a folder an archive is open as (docs/M18.md §4). A view sets itself
//! as that menu's site, and the classic menu's background verbs get no selection, only the site,
//! so a stand-in for the view is the site here: it answers `SID_SFolderView` with the folder.
//!
//! `--invoke TITLE` then runs the item with that title (`&` accelerators ignored), as a click
//! would, and keeps the thread's messages moving for `--wait` milliseconds (3000) so a handler
//! that works asynchronously can finish. Exit codes: 0, 1 for an error, 2 for bad arguments,
//! 3 when `--invoke` found no such item.
#![allow(unsafe_code)]

#[cfg(not(windows))]
fn main() {
    eprintln!("menu_dump runs on Windows only");
}

#[cfg(windows)]
fn main() -> std::process::ExitCode {
    windows_main::main()
}

#[cfg(windows)]
mod windows_main {
    use std::process::ExitCode;
    use std::time::{Duration, Instant};

    use std::ffi::c_void;

    use windows::Win32::Foundation::{
        E_NOINTERFACE, E_NOTIMPL, E_POINTER, HWND, LPARAM, POINT, WPARAM,
    };
    use windows::Win32::System::Com::{
        COINIT_APARTMENTTHREADED, CoInitializeEx, IServiceProvider, IServiceProvider_Impl,
    };
    use windows::Win32::System::Ole::IObjectWithSite;
    use windows::Win32::UI::Shell::Common::ITEMIDLIST;
    use windows::Win32::UI::Shell::{
        _SVGIO, BHID_SFUIObject, CMF_NORMAL, CMINVOKECOMMANDINFO, CMINVOKECOMMANDINFOEX, GCS_VERBW,
        IContextMenu, IContextMenu2, IContextMenu3, IFolderView, IFolderView_Impl, ILFree,
        IShellFolder, IShellItem, IShellItemArray, SHBindToObject, SHCreateItemFromParsingName,
        SHCreateShellItemArrayFromIDLists, SHParseDisplayName,
    };
    use windows::Win32::UI::WindowsAndMessaging::{
        CreatePopupMenu, DestroyMenu, DispatchMessageW, GetMenuItemCount, GetMenuItemInfoW, HMENU,
        MENUITEMINFOW, MFS_DISABLED, MFT_OWNERDRAW, MFT_SEPARATOR, MIIM_FTYPE, MIIM_ID, MIIM_STATE,
        MIIM_STRING, MIIM_SUBMENU, MSG, PM_REMOVE, PeekMessageW, SW_SHOWNORMAL, TranslateMessage,
        WM_INITMENUPOPUP,
    };
    use windows_core::{GUID, HSTRING, Interface, PCSTR, PCWSTR, PSTR, implement};

    const FIRST: u32 = 1;
    // ShObjIdl.h's CMIC_MASK_* values, which windows 0.62 doesn't carry.
    const CMIC_MASK_FLAG_NO_UI: u32 = 0x0000_0400;
    const CMIC_MASK_UNICODE: u32 = 0x0000_4000;
    const LAST: u32 = 0x7FFF;

    struct Args {
        invoke: Option<String>,
        wait: Duration,
        background: bool,
        paths: Vec<String>,
    }

    fn args() -> Result<Args, String> {
        let mut out = Args {
            invoke: None,
            wait: Duration::from_millis(3000),
            background: false,
            paths: Vec::new(),
        };
        let mut it = std::env::args().skip(1);
        while let Some(a) = it.next() {
            match a.as_str() {
                "--invoke" => out.invoke = Some(it.next().ok_or("--invoke takes a title")?),
                "--background" => out.background = true,
                "--wait" => {
                    let ms = it.next().ok_or("--wait takes milliseconds")?;
                    out.wait = Duration::from_millis(ms.parse().map_err(|_| "--wait: a number")?);
                }
                _ => out.paths.push(a),
            }
        }
        if out.paths.is_empty() || (out.background && out.paths.len() != 1) {
            return Err(concat!(
                "usage: menu_dump [--invoke TITLE] [--wait MS] PATH…\n",
                "       menu_dump --background [--invoke TITLE] [--wait MS] FOLDER"
            )
            .into());
        }
        Ok(out)
    }

    pub fn main() -> ExitCode {
        let args = match args() {
            Ok(a) => a,
            Err(e) => {
                eprintln!("{e}");
                return ExitCode::from(2);
            }
        };
        match run(&args) {
            Ok(code) => code,
            Err(e) => {
                eprintln!("menu_dump: {e}");
                ExitCode::from(1)
            }
        }
    }

    /// One menu item, with the path of titles above it.
    struct Found {
        id: u32,
        title: String,
    }

    fn run(args: &Args) -> windows_core::Result<ExitCode> {
        // SAFETY: once, on this thread, before any COM call.
        unsafe { CoInitializeEx(None, COINIT_APARTMENTTHREADED) }.ok()?;
        let menu: IContextMenu = if args.background {
            background(&args.paths[0])?
        } else {
            let array = shell_items(&args.paths)?;
            // SAFETY: `array` is live; the shell returns the selection's context menu.
            unsafe { array.BindToHandler(None, &BHID_SFUIObject) }?
        };
        // SAFETY: plain calls on a menu this function owns until DestroyMenu.
        let hmenu = unsafe { CreatePopupMenu() }?;
        let hr = unsafe { menu.QueryContextMenu(hmenu, 0, FIRST, LAST, CMF_NORMAL) };
        hr.ok()?;
        let mut found = Vec::new();
        dump(&menu, hmenu, 0, &mut found);

        let mut code = ExitCode::SUCCESS;
        if let Some(title) = &args.invoke {
            match found.iter().find(|f| f.title == *title) {
                Some(f) => {
                    println!("invoking {:?} (id {})", f.title, f.id);
                    invoke(&menu, f.id - FIRST)?;
                    pump(args.wait);
                }
                None => {
                    eprintln!("no item titled {title:?}");
                    code = ExitCode::from(3);
                }
            }
        }
        // SAFETY: the menu is ours, and nothing uses it after this.
        let _ = unsafe { DestroyMenu(hmenu) };
        Ok(code)
    }

    /// The selection as the shell sees it: an absolute ID list per path.
    fn shell_items(paths: &[String]) -> windows_core::Result<IShellItemArray> {
        let mut pidls: Vec<*mut ITEMIDLIST> = Vec::new();
        for p in paths {
            let full = std::path::absolute(p).unwrap_or_else(|_| p.into());
            let mut pidl = std::ptr::null_mut();
            // SAFETY: `pidl` receives an ID list this function frees below.
            unsafe {
                SHParseDisplayName(&HSTRING::from(full.as_os_str()), None, &mut pidl, 0, None)
            }?;
            pidls.push(pidl);
        }
        let borrowed: Vec<*const ITEMIDLIST> = pidls.iter().map(|p| p.cast_const()).collect();
        // SAFETY: every pointer is a live ID list from SHParseDisplayName; the array copies them.
        let array = unsafe { SHCreateShellItemArrayFromIDLists(&borrowed) };
        for p in pidls {
            // SAFETY: each was allocated by SHParseDisplayName and is freed once.
            unsafe { ILFree(Some(p.cast_const())) };
        }
        array
    }

    /// A folder's background menu: what its view shows for a right-click on empty space, with a
    /// stand-in for the view as its site.
    fn background(dir: &str) -> windows_core::Result<IContextMenu> {
        let full = std::path::absolute(dir).unwrap_or_else(|_| dir.into());
        let path = HSTRING::from(full.as_os_str());
        let mut pidl = std::ptr::null_mut();
        // SAFETY: `pidl` receives an ID list freed below, after the folder is bound.
        unsafe { SHParseDisplayName(&path, None, &mut pidl, 0, None) }?;
        // SAFETY: `pidl` is the live ID list from above.
        let folder: windows_core::Result<IShellFolder> =
            unsafe { SHBindToObject(None, pidl, None) };
        // SAFETY: allocated by SHParseDisplayName, freed once.
        unsafe { ILFree(Some(pidl.cast_const())) };
        // SAFETY: a live folder; a view asks this for its background's menu.
        let menu: IContextMenu = unsafe { folder?.CreateViewObject(HWND::default()) }?;
        // SAFETY: plain shell calls; the site lives as long as the menu holds it.
        let item: IShellItem = unsafe { SHCreateItemFromParsingName(&path, None) }?;
        let view: IFolderView = View { folder: item }.into();
        let site: IServiceProvider = Site { view }.into();
        unsafe { menu.cast::<IObjectWithSite>()?.SetSite(&site) }?;
        Ok(menu)
    }

    /// The view's stand-in as a site: `SID_SFolderView` (`IFolderView`'s own IID), and nothing else.
    #[implement(IServiceProvider)]
    struct Site {
        view: IFolderView,
    }

    impl IServiceProvider_Impl for Site_Impl {
        fn QueryService(
            &self,
            service: *const GUID,
            riid: *const GUID,
            out: *mut *mut c_void,
        ) -> windows_core::Result<()> {
            if service.is_null() || out.is_null() {
                return Err(E_POINTER.into());
            }
            // SAFETY: both checked non-null; COM's contract makes `out` writable.
            unsafe {
                out.write(std::ptr::null_mut());
                if *service == IFolderView::IID {
                    return self.view.query(riid, out).ok();
                }
            }
            Err(E_NOINTERFACE.into())
        }
    }

    /// A folder view that knows only its folder.
    #[implement(IFolderView)]
    struct View {
        folder: IShellItem,
    }

    impl IFolderView_Impl for View_Impl {
        fn GetFolder(&self, riid: *const GUID, ppv: *mut *mut c_void) -> windows_core::Result<()> {
            // SAFETY: COM's contract: `riid` is an IID and `ppv` is writable.
            unsafe { self.folder.query(riid, ppv) }.ok()
        }
        fn GetCurrentViewMode(&self) -> windows_core::Result<u32> {
            Err(E_NOTIMPL.into())
        }
        fn SetCurrentViewMode(&self, _: u32) -> windows_core::Result<()> {
            Err(E_NOTIMPL.into())
        }
        fn Item(&self, _: i32) -> windows_core::Result<*mut ITEMIDLIST> {
            Err(E_NOTIMPL.into())
        }
        fn ItemCount(&self, _: &_SVGIO) -> windows_core::Result<i32> {
            Err(E_NOTIMPL.into())
        }
        fn Items(
            &self,
            _: &_SVGIO,
            _: *const GUID,
            _: *mut *mut c_void,
        ) -> windows_core::Result<()> {
            Err(E_NOTIMPL.into())
        }
        fn GetSelectionMarkedItem(&self) -> windows_core::Result<i32> {
            Err(E_NOTIMPL.into())
        }
        fn GetFocusedItem(&self) -> windows_core::Result<i32> {
            Err(E_NOTIMPL.into())
        }
        fn GetItemPosition(&self, _: *const ITEMIDLIST) -> windows_core::Result<POINT> {
            Err(E_NOTIMPL.into())
        }
        fn GetSpacing(&self, _: *mut POINT) -> windows_core::Result<()> {
            Err(E_NOTIMPL.into())
        }
        fn GetDefaultSpacing(&self) -> windows_core::Result<POINT> {
            Err(E_NOTIMPL.into())
        }
        fn GetAutoArrange(&self) -> windows_core::Result<()> {
            Err(E_NOTIMPL.into())
        }
        fn SelectItem(&self, _: i32, _: u32) -> windows_core::Result<()> {
            Err(E_NOTIMPL.into())
        }
        fn SelectAndPositionItems(
            &self,
            _: u32,
            _: *const *const ITEMIDLIST,
            _: *const POINT,
            _: u32,
        ) -> windows_core::Result<()> {
            Err(E_NOTIMPL.into())
        }
    }

    /// Prints `hmenu` from `depth`, opening submenus as Explorer does before showing them.
    fn dump(menu: &IContextMenu, hmenu: HMENU, depth: usize, found: &mut Vec<Found>) {
        // SAFETY: `hmenu` is a live menu filled by the handler.
        let count = unsafe { GetMenuItemCount(Some(hmenu)) };
        let indent = "    ".repeat(depth);
        for i in 0..count.max(0) as u32 {
            let mut text = vec![0u16; 1024];
            let mut info = MENUITEMINFOW {
                cbSize: size_of::<MENUITEMINFOW>() as u32,
                fMask: MIIM_FTYPE | MIIM_ID | MIIM_STATE | MIIM_STRING | MIIM_SUBMENU,
                dwTypeData: windows_core::PWSTR(text.as_mut_ptr()),
                cch: text.len() as u32 - 1,
                ..Default::default()
            };
            // SAFETY: `info` and its buffer outlive the call; `cch` leaves room for the NUL.
            if unsafe { GetMenuItemInfoW(hmenu, i, true, &mut info) }.is_err() {
                continue;
            }
            if info.fType.contains(MFT_SEPARATOR) {
                println!("{indent}-----");
                continue;
            }
            let raw = String::from_utf16_lossy(&text[..info.cch as usize]);
            // The accelerator marks go, and a tab's shortcut text with them.
            let title = raw.split('\t').next().unwrap_or_default().replace('&', "");
            let title = if title.is_empty() && info.fType.contains(MFT_OWNERDRAW) {
                format!(
                    "<owner-drawn{}>",
                    verb(menu, info.wID)
                        .map(|v| format!(" {v}"))
                        .unwrap_or_default()
                )
            } else {
                title
            };
            let disabled = if info.fState.contains(MFS_DISABLED) {
                " [disabled]"
            } else {
                ""
            };
            if info.hSubMenu.is_invalid() {
                println!("{indent}{title}{disabled}");
                found.push(Found {
                    id: info.wID,
                    title,
                });
            } else {
                println!("{indent}{title} >{disabled}");
                open_submenu(menu, info.hSubMenu, i);
                dump(menu, info.hSubMenu, depth + 1, found);
            }
        }
    }

    /// `WM_INITMENUPOPUP`, through `IContextMenu3` or `IContextMenu2`, which is how a handler
    /// fills a submenu it left empty.
    fn open_submenu(menu: &IContextMenu, sub: HMENU, index: u32) {
        let (w, l) = (WPARAM(sub.0 as usize), LPARAM(index as isize));
        if let Ok(m3) = menu.cast::<IContextMenu3>() {
            // SAFETY: `sub` is a live submenu of the menu the handler filled.
            let _ = unsafe { m3.HandleMenuMsg2(WM_INITMENUPOPUP, w, l, None) };
        } else if let Ok(m2) = menu.cast::<IContextMenu2>() {
            // SAFETY: as above.
            let _ = unsafe { m2.HandleMenuMsg(WM_INITMENUPOPUP, w, l) };
        }
    }

    /// The canonical verb of a command id, when the handler gives one.
    fn verb(menu: &IContextMenu, id: u32) -> Option<String> {
        let offset = id.checked_sub(FIRST)?;
        let mut buf = vec![0u16; 256];
        // SAFETY: GCS_VERBW writes at most `cchmax` UTF-16 units into `buf`.
        unsafe {
            menu.GetCommandString(
                offset as usize,
                GCS_VERBW,
                None,
                PSTR(buf.as_mut_ptr().cast()),
                buf.len() as u32 - 1,
            )
        }
        .ok()?;
        let n = buf.iter().position(|&c| c == 0).unwrap_or(buf.len());
        Some(String::from_utf16_lossy(&buf[..n])).filter(|s| !s.is_empty())
    }

    /// Runs the command at `offset` as a click on it would.
    fn invoke(menu: &IContextMenu, offset: u32) -> windows_core::Result<()> {
        let info = CMINVOKECOMMANDINFOEX {
            cbSize: size_of::<CMINVOKECOMMANDINFOEX>() as u32,
            fMask: CMIC_MASK_UNICODE | CMIC_MASK_FLAG_NO_UI,
            // MAKEINTRESOURCE: a verb given by its offset rather than by name.
            lpVerb: PCSTR(offset as usize as *const u8),
            lpVerbW: PCWSTR(offset as usize as *const u16),
            nShow: SW_SHOWNORMAL.0,
            ..Default::default()
        };
        // SAFETY: `info` is a complete CMINVOKECOMMANDINFOEX, which starts with the
        // CMINVOKECOMMANDINFO fields, and lives for the call.
        unsafe { menu.InvokeCommand(std::ptr::from_ref(&info).cast::<CMINVOKECOMMANDINFO>()) }
    }

    /// Dispatches this thread's messages for `wait`.
    fn pump(wait: Duration) {
        let end = Instant::now() + wait;
        while Instant::now() < end {
            let mut msg = MSG::default();
            // SAFETY: plain message loop calls on this thread's queue.
            while unsafe { PeekMessageW(&mut msg, None, 0, 0, PM_REMOVE) }.as_bool() {
                unsafe {
                    let _ = TranslateMessage(&msg);
                    DispatchMessageW(&msg);
                }
            }
            std::thread::sleep(Duration::from_millis(20));
        }
    }
}
