//! The `IExplorerCommand`s (docs/M4.md §4.1): the root "BeeZip", which cascades, and one command
//! per item. Both registrations serve the same objects: the classic menu by `ExplorerCommandHandler`
//! and the Windows 11 menu from the package's surrogate.
//!
//! Explorer builds the whole cascade before it shows anything (§16, item 7): the root's
//! `GetState` with the selection, its title and flags, then every subcommand's flags, title and
//! state. `EnumSubCommands` has no selection, so the root keeps the entries its last `GetState`
//! computed and hands them to the subcommands; a subcommand given the selection itself recomputes
//! from it.
//!
//! The separator is `ECF_SEPARATORBEFORE` on the item after it. The classic menu draws it, and so
//! does "Show more options" for the package. Windows 11's flyout draws no separator at all (§16,
//! PR 4 item 14): it ignores that flag, drops an `ECF_ISSEPARATOR` item with an empty title, and
//! shows one with a title as an ordinary row.
//!
//! "Close" on an open folder's background (docs/M18.md §4) is the item at the top level, in every
//! menu. Its selection is the folder, and when Explorer hands over none, the folder its view
//! shows, which the command's site knows ([`viewed_folder`]).

use std::cell::{Cell, RefCell};
use std::ffi::c_void;

use beezip_menu::{Entry, Item, Selected, clsid};
use windows::Win32::Foundation::{E_FAIL, E_INVALIDARG, E_NOTIMPL, E_POINTER, S_FALSE, S_OK};
use windows::Win32::System::Com::{CoTaskMemFree, IBindCtx};
use windows::Win32::System::Ole::{IObjectWithSite, IObjectWithSite_Impl};
use windows::Win32::System::SystemServices::{SFGAO_FOLDER, SFGAO_STREAM};
use windows::Win32::UI::Shell::{
    ECF_DEFAULT, ECF_HASSUBCOMMANDS, ECF_SEPARATORBEFORE, ECS_ENABLED, ECS_HIDDEN,
    IEnumExplorerCommand, IEnumExplorerCommand_Impl, IExplorerCommand, IExplorerCommand_Impl,
    IFolderView, IShellBrowser, IShellItem, IShellItemArray, IUnknown_QueryService, SHStrDupW,
    SID_STopLevelBrowser, SIGDN_FILESYSPATH,
};
use windows_core::{
    BOOL, GUID, HRESULT, HSTRING, IUnknown, Interface, PWSTR, Ref, Result, implement,
};

use crate::guard::{Live, forced_panic, guard, guard_hr};
use crate::settings::Settings;
use crate::{invoke, log};

/// The root's title in both menus.
pub const ROOT_TITLE: &str = "BeeZip";

/// Which registration made the root.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Context {
    Classic,
    Modern,
    /// The Microsoft Store package's (docs/M12.md §2.1): as `Modern`, but always the `BeeZip.exe`
    /// beside the DLL.
    Store,
}

impl Context {
    fn clsid(self) -> u128 {
        match self {
            Self::Classic => clsid::CLASSIC_ROOT,
            Self::Modern => clsid::MODERN_ROOT,
            Self::Store => clsid::STORE_ROOT,
        }
    }
}

/// The items Explorer selected: each one's file-system path, if it has one, and whether it is a
/// folder. A zip file is a folder to the shell, but also a stream; only a real folder counts.
pub fn selection(array: Option<&IShellItemArray>) -> Result<Vec<Selected>> {
    let Some(array) = array else {
        return Ok(Vec::new());
    };
    // SAFETY: `array` is a live interface Explorer passed for the length of this call.
    let count = unsafe { array.GetCount() }?;
    let mut out = Vec::with_capacity(count as usize);
    for i in 0..count {
        // SAFETY: as above; `i` is below the count it reported.
        let item = unsafe { array.GetItemAt(i) }?;
        let path = file_path(&item);
        // SAFETY: `item` is live.
        let attributes =
            unsafe { item.GetAttributes(SFGAO_FOLDER | SFGAO_STREAM) }.unwrap_or_default();
        let folder = attributes.contains(SFGAO_FOLDER) && !attributes.contains(SFGAO_STREAM);
        out.push(Selected { path, folder });
    }
    Ok(out)
}

/// A shell item's file-system path, if it has one.
fn file_path(item: &IShellItem) -> Option<String> {
    // SAFETY: `item` is live; `GetDisplayName` hands back a CoTaskMemAlloc'd string, read here
    // and freed once.
    unsafe {
        let p = item.GetDisplayName(SIGDN_FILESYSPATH).ok()?;
        let s = p.to_string().ok();
        CoTaskMemFree(Some(p.0.cast_const().cast()));
        s
    }
}

/// The folder the view around a menu shows, from the menu's site: its folder view, as Explorer
/// offers it (`SID_SFolderView`, which is `IFolderView`'s own IID), or the active view of its
/// top-level browser. On a folder's background a command may be handed no selection, so it asks
/// the view instead.
fn viewed_folder(site: &IUnknown) -> Option<String> {
    // SAFETY: plain COM calls on a live site; each hands back an owned interface or fails.
    let view: IFolderView = unsafe { IUnknown_QueryService(site, &IFolderView::IID) }
        .ok()
        .or_else(|| {
            let browser: IShellBrowser =
                unsafe { IUnknown_QueryService(site, &SID_STopLevelBrowser) }.ok()?;
            unsafe { browser.QueryActiveShellView() }.ok()?.cast().ok()
        })?;
    // SAFETY: as above.
    let folder: IShellItem = unsafe { view.GetFolder() }.ok()?;
    file_path(&folder)
}

/// A string Explorer frees with `CoTaskMemFree`.
fn co_string(s: &str) -> Result<PWSTR> {
    // SAFETY: the HSTRING outlives the call, and SHStrDupW copies it.
    unsafe { SHStrDupW(&HSTRING::from(s)) }
}

/// `"<app>,0"`: BeeZip's icon, when the settings name the app.
fn app_icon(settings: &Settings) -> Result<PWSTR> {
    match &settings.app {
        Some(app) => co_string(&format!("{},0", app.display())),
        None => Err(E_NOTIMPL.into()),
    }
}

/// The root: "BeeZip >".
#[implement(IExplorerCommand)]
pub struct Root {
    context: Context,
    settings: Settings,
    /// The entries for the last selection `GetTitle` or `GetState` was given.
    entries: RefCell<Option<Vec<Entry>>>,
    _live: Live,
}

impl Root {
    pub fn new(context: Context, settings: Settings) -> Self {
        Self {
            context,
            settings,
            entries: RefCell::new(None),
            _live: Live::new(),
        }
    }

    /// The entries for the selection, kept for `EnumSubCommands`, which has none. Windows 10's
    /// Explorer enumerates on an object that only had `GetTitle`, and asks each subcommand for
    /// its flags (the separator) before anything else, so both methods compute them.
    fn entries_for(&self, array: &IShellItemArray) -> Result<Vec<Entry>> {
        let entries = beezip_menu::menu(&selection(Some(array))?, &self.settings.menu());
        *self.entries.borrow_mut() = Some(entries.clone());
        Ok(entries)
    }
}

impl IExplorerCommand_Impl for Root_Impl {
    fn GetTitle(&self, array: Ref<IShellItemArray>) -> Result<PWSTR> {
        guard("Root.GetTitle", || {
            forced_panic("GetTitle", &self.settings);
            if let Some(array) = array.as_ref() {
                let n = self.entries_for(array)?.len();
                log::line(|| format!("Root.GetTitle {:?} -> {n} entries", self.context));
            }
            co_string(ROOT_TITLE)
        })
    }

    fn GetIcon(&self, _array: Ref<IShellItemArray>) -> Result<PWSTR> {
        guard("Root.GetIcon", || app_icon(&self.settings))
    }

    fn GetToolTip(&self, _array: Ref<IShellItemArray>) -> Result<PWSTR> {
        Err(E_NOTIMPL.into())
    }

    fn GetCanonicalName(&self) -> Result<GUID> {
        Ok(GUID::from_u128(self.context.clsid()))
    }

    fn GetState(&self, array: Ref<IShellItemArray>, slow: BOOL) -> Result<u32> {
        guard("Root.GetState", || {
            forced_panic("GetState", &self.settings);
            let n = match array.as_ref() {
                Some(array) => self.entries_for(array)?.len(),
                None => 0,
            };
            log::line(|| {
                format!(
                    "Root.GetState {:?} slow={} -> {n} entries",
                    self.context,
                    slow.as_bool()
                )
            });
            Ok(if n == 0 { ECS_HIDDEN } else { ECS_ENABLED }.0 as u32)
        })
    }

    fn Invoke(&self, _array: Ref<IShellItemArray>, _bind: Ref<IBindCtx>) -> Result<()> {
        Err(E_NOTIMPL.into())
    }

    fn GetFlags(&self) -> Result<u32> {
        Ok(ECF_HASSUBCOMMANDS.0 as u32)
    }

    fn EnumSubCommands(&self) -> Result<IEnumExplorerCommand> {
        guard("Root.EnumSubCommands", || {
            // Given no selection yet, offer every item the settings show, and let each
            // subcommand's own GetState hide what the selection doesn't get.
            let entries = self.entries.borrow().clone().unwrap_or_else(|| {
                Item::ALL
                    .into_iter()
                    .filter(|i| !self.settings.hidden.contains(i))
                    .map(|item| Entry {
                        item,
                        title: beezip_menu::title(item, &[], self.settings.language),
                        separator_before: false,
                    })
                    .collect()
            });
            log::line(|| format!("Root.EnumSubCommands -> {}", entries.len()));
            let commands = entries
                .into_iter()
                .map(|e| ItemCommand::sub(e, self.settings.clone()).into())
                .collect();
            Ok(Commands::new(commands).into())
        })
    }
}

/// One item: a subcommand of the root, or a top-level verb: the classic menu's without the
/// cascade, and "Close" on an open folder's background.
#[implement(IExplorerCommand, IObjectWithSite)]
pub struct ItemCommand {
    item: Item,
    /// The title and separator the root computed, for calls that come without a selection.
    entry: Option<Entry>,
    /// A top-level verb, which shows BeeZip's icon.
    top_level: bool,
    settings: Settings,
    /// For "Close" at the top level: the folder its site's view shows, read when the site is
    /// set. The site itself isn't kept, so this object never holds Explorer's.
    site_folder: RefCell<Option<String>>,
    _live: Live,
}

impl ItemCommand {
    pub fn sub(entry: Entry, settings: Settings) -> Self {
        Self {
            item: entry.item,
            entry: Some(entry),
            top_level: false,
            settings,
            site_folder: RefCell::new(None),
            _live: Live::new(),
        }
    }

    pub fn top_level(item: Item, settings: Settings) -> Self {
        Self {
            item,
            entry: None,
            top_level: true,
            settings,
            site_folder: RefCell::new(None),
            _live: Live::new(),
        }
    }

    /// "Close" at the top level, which may be on a folder's background.
    fn background_close(&self) -> bool {
        self.top_level && self.item == Item::CloseFolder
    }

    /// The selection; for "Close" given none, the folder its site's view shows.
    fn selected(&self, array: Option<&IShellItemArray>) -> Result<Vec<Selected>> {
        let selected = selection(array)?;
        if selected.is_empty()
            && let Some(folder) = self.site_folder.borrow().clone()
        {
            return Ok(vec![Selected::folder(folder)]);
        }
        Ok(selected)
    }

    /// Whether the selection gets this item.
    fn offered(&self, selected: &[Selected]) -> bool {
        beezip_menu::menu(selected, &self.settings.menu())
            .iter()
            .any(|e| e.item == self.item)
    }
}

impl IExplorerCommand_Impl for ItemCommand_Impl {
    fn GetTitle(&self, array: Ref<IShellItemArray>) -> Result<PWSTR> {
        guard("Item.GetTitle", || {
            let title = match (array.as_ref(), &self.entry) {
                (None, Some(entry)) => entry.title.clone(),
                (array, _) => {
                    beezip_menu::title(self.item, &self.selected(array)?, self.settings.language)
                }
            };
            log::line(|| {
                format!(
                    "Item.GetTitle {} array={} -> {title:?}",
                    self.item.id(),
                    !array.is_null()
                )
            });
            co_string(&title)
        })
    }

    fn GetIcon(&self, _array: Ref<IShellItemArray>) -> Result<PWSTR> {
        guard("Item.GetIcon", || {
            if self.top_level {
                app_icon(&self.settings)
            } else {
                Err(E_NOTIMPL.into())
            }
        })
    }

    fn GetToolTip(&self, _array: Ref<IShellItemArray>) -> Result<PWSTR> {
        Err(E_NOTIMPL.into())
    }

    fn GetCanonicalName(&self) -> Result<GUID> {
        Ok(GUID::from_u128(self.item.clsid()))
    }

    fn GetState(&self, array: Ref<IShellItemArray>, _slow: BOOL) -> Result<u32> {
        guard("Item.GetState", || {
            // Without a selection, the root already left out what its selection doesn't get;
            // but "Close" on a background shows only for the folder its site's view shows.
            let selected = if array.is_null() && !self.background_close() {
                None
            } else {
                Some(self.selected(array.as_ref())?)
            };
            let visible = selected.as_deref().is_none_or(|s| self.offered(s));
            log::line(|| {
                let paths: Option<Vec<_>> = selected
                    .as_ref()
                    .map(|s| s.iter().map(|s| s.path.clone()).collect());
                format!(
                    "Item.GetState {} array={} selected={paths:?} -> {visible}",
                    self.item.id(),
                    !array.is_null()
                )
            });
            Ok(if visible { ECS_ENABLED } else { ECS_HIDDEN }.0 as u32)
        })
    }

    fn Invoke(&self, array: Ref<IShellItemArray>, _bind: Ref<IBindCtx>) -> Result<()> {
        guard("Item.Invoke", || {
            forced_panic("Invoke", &self.settings);
            let selection = self.selected(array.as_ref())?;
            let paths: Option<Vec<_>> = selection.into_iter().map(|s| s.path).collect();
            let paths = paths.filter(|p| !p.is_empty()).ok_or(E_INVALIDARG)?;
            log::line(|| format!("Item.Invoke {} n={}", self.item.id(), paths.len()));
            invoke::run(
                self.item,
                paths.into_iter().map(Into::into).collect(),
                &self.settings,
            )
            .inspect_err(|e| log::line(|| format!("Item.Invoke failed: {e}")))
        })
    }

    fn GetFlags(&self) -> Result<u32> {
        let separator = self.entry.as_ref().is_some_and(|e| e.separator_before);
        log::line(|| format!("Item.GetFlags {} -> separator={separator}", self.item.id()));
        Ok(if separator {
            ECF_SEPARATORBEFORE
        } else {
            ECF_DEFAULT
        }
        .0 as u32)
    }

    fn EnumSubCommands(&self) -> Result<IEnumExplorerCommand> {
        Err(E_NOTIMPL.into())
    }
}

impl IObjectWithSite_Impl for ItemCommand_Impl {
    fn SetSite(&self, site: Ref<IUnknown>) -> Result<()> {
        guard("Item.SetSite", || {
            // Only "Close" at the top level asks: it may be on a folder's background, with no
            // selection. Asked once, here, so the site itself isn't kept.
            if self.background_close() {
                let folder = site.as_ref().and_then(viewed_folder);
                log::line(|| format!("Item.SetSite {} -> {folder:?}", self.item.id()));
                *self.site_folder.borrow_mut() = folder;
            }
            Ok(())
        })
    }

    fn GetSite(&self, _riid: *const GUID, ppvsite: *mut *mut c_void) -> Result<()> {
        if !ppvsite.is_null() {
            // SAFETY: non-null, and COM's contract makes it writable.
            unsafe { ppvsite.write(std::ptr::null_mut()) };
        }
        // The site isn't kept (SetSite), so there is none to give.
        Err(E_FAIL.into())
    }
}

/// The root's subcommands, handed out one `Next` at a time, as Explorer asks for them.
#[implement(IEnumExplorerCommand)]
pub struct Commands {
    commands: Vec<IExplorerCommand>,
    next: Cell<usize>,
    _live: Live,
}

impl Commands {
    fn new(commands: Vec<IExplorerCommand>) -> Self {
        Self {
            commands,
            next: Cell::new(0),
            _live: Live::new(),
        }
    }
}

impl IEnumExplorerCommand_Impl for Commands_Impl {
    fn Next(&self, celt: u32, out: *mut Option<IExplorerCommand>, fetched: *mut u32) -> HRESULT {
        guard_hr("Commands.Next", || {
            if out.is_null() {
                return E_POINTER;
            }
            let start = self.next.get();
            let n = (celt as usize).min(self.commands.len().saturating_sub(start));
            for (i, command) in self.commands[start..start + n].iter().enumerate() {
                // SAFETY: the caller's array holds `celt` slots, and `i < n <= celt`. A slot
                // is uninitialised, so it is written without dropping what was there.
                unsafe { out.add(i).write(Some(command.clone())) };
            }
            self.next.set(start + n);
            if !fetched.is_null() {
                // SAFETY: a non-null `fetched` points at the caller's count.
                unsafe { fetched.write(n as u32) };
            }
            if n == celt as usize { S_OK } else { S_FALSE }
        })
    }

    fn Skip(&self, celt: u32) -> Result<()> {
        let next = self.next.get().saturating_add(celt as usize);
        self.next.set(next.min(self.commands.len()));
        Ok(())
    }

    fn Reset(&self) -> Result<()> {
        self.next.set(0);
        Ok(())
    }

    fn Clone(&self) -> Result<IEnumExplorerCommand> {
        let copy = Commands::new(self.commands.clone());
        copy.next.set(self.next.get());
        Ok(copy.into())
    }
}
