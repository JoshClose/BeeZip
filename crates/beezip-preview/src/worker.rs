//! The reading thread (docs/M16.md §3): one per `DoPreview`. It lowers itself in a medium host
//! (`contain`), reads the archive with `beezip_core::preview::summarize`, builds the tree, then
//! posts [`WM_DONE`] to the pane. The window never waits on it.
//!
//! The result travels in the [`Job`] both hold, not in the message itself, so nothing leaks when
//! the window is gone before the message arrives. `Unload` sets the job's cancel flag and returns:
//! a thread still reading stops at the reader's next check and drops what it has. A message
//! from an older job (a window handle can be reused) is told apart by its generation.

use std::panic::{AssertUnwindSafe, catch_unwind};
use std::path::PathBuf;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::{Arc, Mutex, PoisonError};
use std::time::Instant;

use beezip_core::ErrorKind;
use beezip_core::preview::{PreviewOptions, summarize};
use windows::Win32::Foundation::{HWND, LPARAM, WPARAM};
use windows::Win32::UI::WindowsAndMessaging::{PostMessageW, WM_APP};

use crate::guard::Live;
use crate::model::{self, Prepared};
use crate::{contain, strings};

/// Posted to the pane when the job's result is in; `wParam` is the job's generation.
pub const WM_DONE: u32 = WM_APP + 1;

/// What a reading thread found.
#[derive(Debug)]
pub struct Done {
    /// The summary, or the line to show instead.
    pub outcome: Result<Box<Prepared>, String>,
    /// The integrity level the thread read at, as its RID (tests/host.rs checks it).
    pub integrity: Option<u32>,
}

#[derive(Debug)]
pub struct Job {
    pub generation: u64,
    pub cancel: AtomicBool,
    done: Mutex<Option<Done>>,
}

impl Job {
    pub fn new() -> Arc<Self> {
        static NEXT: AtomicU64 = AtomicU64::new(1);
        Arc::new(Self {
            generation: NEXT.fetch_add(1, Ordering::Relaxed),
            cancel: AtomicBool::new(false),
            done: Mutex::new(None),
        })
    }

    /// The result, once; `None` before it's in.
    pub fn take(&self) -> Option<Done> {
        self.done
            .lock()
            .unwrap_or_else(PoisonError::into_inner)
            .take()
    }

    fn finish(&self, done: Done) {
        *self.done.lock().unwrap_or_else(PoisonError::into_inner) = Some(done);
    }
}

/// Starts reading `path` for the pane `hwnd`.
pub fn start(path: PathBuf, hwnd: HWND, job: Arc<Job>) -> std::io::Result<()> {
    contain::prepare_spool();
    let live = Live::new();
    // A window handle is a number any thread may post to; the pointer type isn't Send.
    let target = hwnd.0 as isize;
    std::thread::Builder::new()
        .name("beezip-preview".into())
        .spawn(move || {
            let done = read(&path, &job);
            if !job.cancel.load(Ordering::Relaxed) {
                let generation = job.generation;
                job.finish(done);
                // SAFETY: posting to a window that may be gone fails harmlessly.
                let _ = unsafe {
                    PostMessageW(
                        Some(HWND(target as *mut _)),
                        WM_DONE,
                        WPARAM(generation as usize),
                        LPARAM(0),
                    )
                };
            }
            drop(job);
            drop(live);
        })
        .map(drop)
}

fn read(path: &std::path::Path, job: &Job) -> Done {
    // Lowered for the reading only: the thread is itself again before it posts.
    let lowered = match contain::lower_thread() {
        Ok(lowered) => lowered,
        // Never read above low integrity: say so instead.
        Err(e) => {
            return Done {
                outcome: Err(strings::cant_read(&e.message())),
                integrity: contain::thread_integrity(),
            };
        }
    };
    let integrity = contain::thread_integrity();
    let opts = PreviewOptions::default();
    let started = Instant::now();
    let read = catch_unwind(AssertUnwindSafe(|| {
        summarize(path, &opts, &job.cancel).map(|s| Box::new(model::prepare(s, &opts)))
    }));
    drop(lowered);
    let outcome = match read {
        Ok(Ok(prepared)) => Ok(prepared),
        // The time limit while opening a format that's decoded whole first (an `.iso.xz`).
        Ok(Err(e))
            if e.kind == ErrorKind::LimitExceeded
                && started.elapsed() >= opts.decode_limit.min(opts.limit) =>
        {
            Err(strings::TOO_SLOW.to_owned())
        }
        Ok(Err(e)) => Err(strings::cant_read(&e.message)),
        Err(_) => Err(strings::cant_read(strings::INTERNAL)),
    };
    Done { outcome, integrity }
}
