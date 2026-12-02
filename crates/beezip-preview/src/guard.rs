//! Keeping the preview host up (docs/M16.md §3), as the menu does (docs/M4.md §4.2): every COM
//! method body and every window procedure runs in a guard, and every object and reading thread
//! counts itself for `DllCanUnloadNow`. A copy of beezip-shell's `guard.rs`, not a dependency on
//! it: the two DLLs share nothing.
//!
//! Since Rust 1.81 a panic leaving an `extern "system"` function aborts the process, and
//! `#[implement]` calls our methods from such functions. A panic becomes `E_UNEXPECTED` instead,
//! or a window message's default answer.

use std::panic::{AssertUnwindSafe, catch_unwind};
use std::sync::atomic::{AtomicUsize, Ordering};

use windows::Win32::Foundation::E_UNEXPECTED;
use windows_core::HRESULT;

/// Runs a COM method's body. A panic becomes `E_UNEXPECTED`.
pub fn guard<T>(f: impl FnOnce() -> windows_core::Result<T>) -> windows_core::Result<T> {
    catch_unwind(AssertUnwindSafe(f)).unwrap_or_else(|_| Err(E_UNEXPECTED.into()))
}

/// [`guard`] for the functions that return a bare `HRESULT`.
pub fn guard_hr(f: impl FnOnce() -> HRESULT) -> HRESULT {
    catch_unwind(AssertUnwindSafe(f)).unwrap_or(E_UNEXPECTED)
}

/// For a window procedure: a panic answers `fallback`.
pub fn guard_or<T>(fallback: T, f: impl FnOnce() -> T) -> T {
    catch_unwind(AssertUnwindSafe(f)).unwrap_or(fallback)
}

static LIVE: AtomicUsize = AtomicUsize::new(0);
static LOCKS: AtomicUsize = AtomicUsize::new(0);

/// Held by every COM object the DLL makes and by every reading thread, so `DllCanUnloadNow`
/// knows when none is left. A thread drops its own as its last act; COM waits minutes after
/// `DllCanUnloadNow` says yes before it unloads anything, so the few instructions after it finish
/// long before.
pub struct Live(());

impl Live {
    pub fn new() -> Self {
        LIVE.fetch_add(1, Ordering::SeqCst);
        Self(())
    }
}

impl Drop for Live {
    fn drop(&mut self) {
        LIVE.fetch_sub(1, Ordering::SeqCst);
    }
}

/// `IClassFactory::LockServer`.
pub fn lock_server(lock: bool) {
    if lock {
        LOCKS.fetch_add(1, Ordering::SeqCst);
    } else {
        // A client that unlocks more than it locked doesn't take the count below zero.
        let _ = LOCKS.try_update(Ordering::SeqCst, Ordering::SeqCst, |n| n.checked_sub(1));
    }
}

/// No object or thread is alive and no client holds a lock.
pub fn can_unload() -> bool {
    LIVE.load(Ordering::SeqCst) == 0 && LOCKS.load(Ordering::SeqCst) == 0
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_panic_becomes_e_unexpected() {
        let result: windows_core::Result<()> = guard(|| panic!("boom"));
        assert_eq!(result.unwrap_err().code(), E_UNEXPECTED);
        assert_eq!(guard_hr(|| panic!("boom")), E_UNEXPECTED);
        assert_eq!(guard(|| Ok(7)).ok(), Some(7));
        assert_eq!(guard_or(3, || panic!("boom")), 3);
    }
}
