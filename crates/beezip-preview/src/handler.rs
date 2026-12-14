//! The preview handler object (docs/M16.md §3): `IPreviewHandler`, `IPreviewHandlerVisuals`,
//! `IObjectWithSite`, `IOleWindow` and `IInitializeWithItem`, the only Initialize it offers.
//! Offered a stream too, Windows prefers the stream, whose name is the bare file name (spike 3);
//! with only the item it hands over the full path, even at low integrity.
//!
//! Windows keeps one object per class and reuses it (spike 4): for each selection `Unload`, then
//! `Initialize`, `SetSite`, `SetWindow`, the colours and font, and `DoPreview`. `DoPreview` makes
//! the pane and starts a reading thread; `Unload` cancels that thread and destroys the pane
//! without waiting for anything.
//!
//! Apartment-threaded and not agile: every call comes on the host's thread, which owns the pane.
//! No `RefCell` borrow is held across a call that could come back in (the site's frame is
//! another process).

use std::cell::RefCell;
use std::ffi::c_void;
use std::sync::Arc;
use std::sync::atomic::Ordering;

use windows::Win32::Foundation::{
    COLORREF, E_FAIL, E_INVALIDARG, E_NOTIMPL, E_UNEXPECTED, HWND, RECT, S_FALSE,
};
use windows::Win32::Graphics::Gdi::LOGFONTW;
use windows::Win32::System::Ole::{
    IObjectWithSite, IObjectWithSite_Impl, IOleWindow, IOleWindow_Impl,
};
use windows::Win32::UI::HiDpi::GetDpiForSystem;
use windows::Win32::UI::Input::KeyboardAndMouse::{GetFocus, SetFocus};
use windows::Win32::UI::Shell::{
    IInitializeWithItem, IInitializeWithItem_Impl, IPreviewHandler, IPreviewHandler_Impl,
    IPreviewHandlerFrame, IPreviewHandlerVisuals, IPreviewHandlerVisuals_Impl, IShellItem,
};
use windows::Win32::UI::WindowsAndMessaging::MSG;
use windows_core::{BOOL, GUID, IUnknown, Interface, Ref, Result, implement};

use crate::guard::{Live, guard, guard_or};
use crate::item::{self, Item};
use crate::pane::{self, Content, Visuals};
use crate::worker::{self, Job};
use crate::{settings, strings, win};

/// Which registration made the object.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Class {
    /// `clsid::PREVIEW`, which `shell install` registers.
    Installer,
    /// `clsid::STORE_PREVIEW`, which the Store package declares. It honours the `Preview` switch.
    Store,
}

#[implement(
    IPreviewHandler,
    IPreviewHandlerVisuals,
    IObjectWithSite,
    IOleWindow,
    IInitializeWithItem,
    Agile = false
)]
pub struct Handler {
    class: Class,
    state: RefCell<State>,
    _live: Live,
}

#[derive(Default)]
struct State {
    item: Option<Item>,
    /// The Store class with `Preview` = 0, read at `Initialize`.
    off: bool,
    parent: HWND,
    rect: RECT,
    visuals: Visuals,
    site: Option<IUnknown>,
    /// The site's frame, which takes the keys the pane doesn't use.
    frame: Option<IPreviewHandlerFrame>,
    /// The pane `DoPreview` made, until `Unload`.
    pane: HWND,
    job: Option<Arc<Job>>,
}

impl Handler {
    pub fn new(class: Class) -> Self {
        Self {
            class,
            state: RefCell::default(),
            _live: Live::new(),
        }
    }

    /// Stops the reading thread and destroys the pane, waiting for neither.
    fn teardown(&self) {
        let (pane, job) = {
            let mut s = self.state.borrow_mut();
            (std::mem::take(&mut s.pane), s.job.take())
        };
        if let Some(job) = job {
            job.cancel.store(true, Ordering::Relaxed);
        }
        if !pane.is_invalid() {
            pane::destroy(pane);
        }
    }

    fn pane(&self) -> HWND {
        self.state.borrow().pane
    }

    fn restyle(&self, f: impl FnOnce(&mut Visuals)) {
        let (pane, visuals) = {
            let mut s = self.state.borrow_mut();
            f(&mut s.visuals);
            (s.pane, s.visuals)
        };
        if !pane.is_invalid() {
            pane::set_visuals(pane, &visuals);
        }
    }
}

impl Drop for Handler {
    fn drop(&mut self) {
        guard_or((), || self.teardown());
    }
}

impl IInitializeWithItem_Impl for Handler_Impl {
    fn Initialize(&self, psi: Ref<IShellItem>, _mode: u32) -> Result<()> {
        guard(|| {
            let item = Item::from_shell(psi.ok()?);
            // The registry is read here; the installer's class is switched off by removing it.
            let off = self.class == Class::Store && !settings::preview_on();
            strings::set_language(settings::language());
            let mut s = self.state.borrow_mut();
            s.item = Some(item);
            s.off = off;
            Ok(())
        })
    }
}

impl IPreviewHandler_Impl for Handler_Impl {
    fn SetWindow(&self, hwnd: HWND, prc: *const RECT) -> Result<()> {
        guard(|| {
            let (pane, area) = {
                let mut s = self.state.borrow_mut();
                s.parent = hwnd;
                if !prc.is_null() {
                    // SAFETY: a non-null RECT from the host.
                    s.rect = unsafe { prc.read() };
                }
                (s.pane, s.rect)
            };
            if !pane.is_invalid() {
                pane::set_parent(pane, hwnd, area);
            }
            Ok(())
        })
    }

    fn SetRect(&self, prc: *const RECT) -> Result<()> {
        guard(|| {
            if prc.is_null() {
                return Err(E_INVALIDARG.into());
            }
            // SAFETY: a non-null RECT from the host.
            let area = unsafe { prc.read() };
            let pane = {
                let mut s = self.state.borrow_mut();
                s.rect = area;
                s.pane
            };
            if !pane.is_invalid() {
                pane::set_rect(pane, area);
            }
            Ok(())
        })
    }

    fn DoPreview(&self) -> Result<()> {
        guard(|| {
            self.teardown();
            let (item, off, parent, area, visuals) = {
                let s = self.state.borrow();
                (s.item.clone(), s.off, s.parent, s.rect, s.visuals)
            };
            let Some(item) = item else {
                return Err(E_UNEXPECTED.into());
            };
            if parent.is_invalid() {
                return Err(E_UNEXPECTED.into());
            }
            let line = |s: String| (Content::Message(s), None);
            let (content, path) = if off {
                line(strings::turned_off())
            } else {
                match &item.path {
                    None => line(strings::no_path()),
                    Some(p) if item::online_only(p) => line(strings::online_only()),
                    Some(p) => (Content::Loading, Some(p.clone())),
                }
            };
            let job = path.as_ref().map(|_| Job::new());
            let hwnd = pane::create(parent, area, &visuals, &item, content, job.clone())?;
            {
                let mut s = self.state.borrow_mut();
                s.pane = hwnd;
                s.job = job.clone();
            }
            if let (Some(path), Some(job)) = (path, job)
                && worker::start(path, hwnd, job).is_err()
            {
                pane::show_line(hwnd, strings::cant_read(&strings::internal()));
            }
            Ok(())
        })
    }

    fn Unload(&self) -> Result<()> {
        guard(|| {
            self.teardown();
            self.state.borrow_mut().item = None;
            Ok(())
        })
    }

    fn SetFocus(&self) -> Result<()> {
        guard(|| match pane::focus_target(self.pane()) {
            Some(list) => {
                // SAFETY: our own list, on its thread.
                unsafe { SetFocus(Some(list)) }?;
                Ok(())
            }
            None => Err(S_FALSE.into()),
        })
    }

    fn QueryFocus(&self) -> Result<HWND> {
        guard(|| {
            // SAFETY: a plain query.
            let focus = unsafe { GetFocus() };
            if focus.is_invalid() {
                Err(E_FAIL.into())
            } else {
                Ok(focus)
            }
        })
    }

    fn TranslateAccelerator(&self, pmsg: *const MSG) -> Result<()> {
        guard(|| {
            // The pane has no accelerators of its own: the frame's (Tab out of the pane, F5,
            // …) go to Explorer.
            let frame = self.state.borrow().frame.clone();
            match frame {
                // SAFETY: the host's message, passed on as it came.
                Some(frame) => unsafe { frame.TranslateAccelerator(pmsg) },
                None => Err(S_FALSE.into()),
            }
        })
    }
}

impl IPreviewHandlerVisuals_Impl for Handler_Impl {
    fn SetBackgroundColor(&self, color: COLORREF) -> Result<()> {
        guard(|| {
            self.restyle(|v| v.background = color);
            Ok(())
        })
    }

    fn SetFont(&self, plf: *const LOGFONTW) -> Result<()> {
        guard(|| {
            if plf.is_null() {
                return Err(E_INVALIDARG.into());
            }
            // SAFETY: a non-null LOGFONTW from the host, copied.
            let font = unsafe { plf.read() };
            // The DPI it's for: the system DPI of the app whose window the pane is in (SetWindow
            // came first), which isn't this process's when the app started before a remote
            // session's scale changed. Else as this thread sees it, in the host's awareness.
            let parent = self.state.borrow().parent;
            // SAFETY: no preconditions.
            let dpi = win::font_dpi_of(parent).unwrap_or_else(|| unsafe { GetDpiForSystem() });
            self.restyle(|v| {
                v.font = Some(font);
                v.font_dpi = dpi;
            });
            Ok(())
        })
    }

    fn SetTextColor(&self, color: COLORREF) -> Result<()> {
        guard(|| {
            self.restyle(|v| v.text = color);
            Ok(())
        })
    }
}

impl IObjectWithSite_Impl for Handler_Impl {
    fn SetSite(&self, site: Ref<IUnknown>) -> Result<()> {
        guard(|| {
            let site = site.cloned();
            // Asked once here rather than for every key; outside any borrow, as it goes to
            // another process.
            let frame = site
                .as_ref()
                .and_then(|s| s.cast::<IPreviewHandlerFrame>().ok());
            // The old ones are released after the borrow ends.
            let old = {
                let mut s = self.state.borrow_mut();
                (
                    std::mem::replace(&mut s.site, site),
                    std::mem::replace(&mut s.frame, frame),
                )
            };
            drop(old);
            Ok(())
        })
    }

    fn GetSite(&self, riid: *const GUID, ppvsite: *mut *mut c_void) -> Result<()> {
        guard(|| {
            if riid.is_null() || ppvsite.is_null() {
                return Err(E_INVALIDARG.into());
            }
            // SAFETY: non-null, as COM's contract makes it writable.
            unsafe { ppvsite.write(std::ptr::null_mut()) };
            let site = self.state.borrow().site.clone();
            match site {
                // SAFETY: as above; `query` writes only on success.
                Some(site) => unsafe { site.query(riid, ppvsite) }.ok(),
                None => Err(E_FAIL.into()),
            }
        })
    }
}

impl IOleWindow_Impl for Handler_Impl {
    fn GetWindow(&self) -> Result<HWND> {
        guard(|| {
            let s = self.state.borrow();
            let hwnd = if s.pane.is_invalid() {
                s.parent
            } else {
                s.pane
            };
            if hwnd.is_invalid() {
                Err(E_FAIL.into())
            } else {
                Ok(hwnd)
            }
        })
    }

    fn ContextSensitiveHelp(&self, _enter: BOOL) -> Result<()> {
        Err(E_NOTIMPL.into())
    }
}
