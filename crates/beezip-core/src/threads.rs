//! Threads a reader starts run as the thread that started them (docs/M16.md §3).
//!
//! The preview handler lowers its reading thread to low integrity by impersonating a lowered
//! copy of the process's token. A thread that thread starts would run with the process's own
//! token instead, so every thread a reader starts takes the starter's impersonation with it:
//! [`Carry::here`] before starting, [`Carry::enter`] first thing in the new thread. Nothing
//! else impersonates, and there `here` costs one `OpenThreadToken` that finds no token.

/// The starting thread's impersonation, for the threads it starts. Shared by reference among
/// the threads of a scope, or moved into one.
#[derive(Debug, Default)]
pub struct Carry {
    #[cfg(windows)]
    token: Option<win::Token>,
}

/// The new thread runs under the carried token until this drops.
#[must_use = "the thread goes back to its own token when this drops"]
#[derive(Debug)]
pub struct Entered {
    #[cfg(windows)]
    set: bool,
}

impl Carry {
    /// The calling thread's impersonation, when it has one.
    pub fn here() -> Self {
        Self {
            #[cfg(windows)]
            token: win::current(),
        }
    }

    /// Whether there was anything to carry.
    pub fn is_empty(&self) -> bool {
        #[cfg(windows)]
        {
            self.token.is_none()
        }
        #[cfg(not(windows))]
        {
            true
        }
    }

    /// Runs the calling thread under the carried token, when there is one.
    pub fn enter(&self) -> Entered {
        Entered {
            #[cfg(windows)]
            set: self.token.as_ref().is_some_and(win::set),
        }
    }
}

impl Drop for Entered {
    fn drop(&mut self) {
        #[cfg(windows)]
        if self.set {
            win::revert();
        }
    }
}

#[cfg(windows)]
#[allow(unsafe_code)]
mod win {
    use windows_sys::Win32::{
        Foundation::{CloseHandle, HANDLE},
        Security::{TOKEN_IMPERSONATE, TOKEN_QUERY},
        System::Threading::{GetCurrentThread, OpenThreadToken, SetThreadToken},
    };

    /// An impersonation token, closed on drop.
    #[derive(Debug)]
    pub struct Token(HANDLE);

    // SAFETY: a token is a kernel handle; any thread may pass it to `SetThreadToken`, and it is
    // closed once, when the owner drops.
    unsafe impl Send for Token {}
    // SAFETY: as above; `set` only reads the handle.
    unsafe impl Sync for Token {}

    impl Drop for Token {
        fn drop(&mut self) {
            // SAFETY: the handle came from `OpenThreadToken` and nothing else closes it.
            unsafe { CloseHandle(self.0) };
        }
    }

    /// The calling thread's impersonation token, opened checking against the process's own
    /// token (`OpenAsSelf`), since a lowered thread may not open its own.
    pub fn current() -> Option<Token> {
        let mut token: HANDLE = std::ptr::null_mut();
        // SAFETY: `GetCurrentThread` is a pseudo-handle, and `token` is a valid out pointer.
        let ok = unsafe {
            OpenThreadToken(
                GetCurrentThread(),
                TOKEN_IMPERSONATE | TOKEN_QUERY,
                1,
                &mut token,
            )
        };
        (ok != 0).then_some(Token(token))
    }

    /// Impersonates `token` on the calling thread.
    pub fn set(token: &Token) -> bool {
        // SAFETY: a null thread pointer means the calling thread; the token is open.
        unsafe { SetThreadToken(std::ptr::null(), token.0) != 0 }
    }

    /// The calling thread back to the process's token.
    pub fn revert() {
        // SAFETY: a null thread and a null token end the calling thread's impersonation.
        unsafe { SetThreadToken(std::ptr::null(), std::ptr::null_mut()) };
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn nothing_to_carry_without_impersonation() {
        assert!(Carry::here().is_empty());
        let _entered = Carry::here().enter();
    }

    #[cfg(windows)]
    #[test]
    #[allow(unsafe_code)]
    fn a_started_thread_takes_the_impersonation_with_it() {
        use windows_sys::Win32::Security::{ImpersonateSelf, RevertToSelf, SecurityImpersonation};

        // SAFETY: plain calls on the current thread; reverted before the test ends.
        assert_ne!(unsafe { ImpersonateSelf(SecurityImpersonation) }, 0);
        let carry = Carry::here();
        // SAFETY: as above.
        unsafe { RevertToSelf() };
        assert!(!carry.is_empty());
        std::thread::scope(|s| {
            s.spawn(|| {
                assert!(
                    Carry::here().is_empty(),
                    "a new thread starts with no token"
                );
                let entered = carry.enter();
                assert!(!Carry::here().is_empty(), "entered, it impersonates");
                drop(entered);
                assert!(Carry::here().is_empty(), "and goes back on drop");
            });
        });
    }
}
