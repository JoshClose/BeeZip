//! macOS (pre-1.0 item 9): NSWorkspace, macOS 12 and later, which asks Launch Services. The
//! types are `UTType(filenameExtension:)`'s, which is what Finder gives a file of that name.
//! Through the Objective-C runtime: AppKit and UniformTypeIdentifiers are loaded at run time, as
//! the app already has them and the CLI doesn't need them otherwise.

use std::collections::BTreeSet;
use std::ffi::{CStr, CString, c_char};
use std::path::{Path, PathBuf};
use std::sync::{OnceLock, mpsc};
use std::time::{Duration, Instant};

use block2::RcBlock;
use objc2::rc::{Retained, autoreleasepool};
use objc2::runtime::{AnyClass, AnyObject};
use objc2::{msg_send, sel};

use super::classify_macos;
use crate::commands::{AssociationsChooseOutput, Opener};
use crate::{CmdError, ErrorCode};

/// How long `choose` waits for macOS to answer: it may ask the person first.
const WAIT: Duration = Duration::from_secs(30);

/// The app bundle this copy runs from: `BeeZip.app` for `BeeZip.app/Contents/MacOS/BeeZip` and
/// its CLI, `BeeZip.app/Contents/MacOS/bin/beezip`.
pub fn this_app() -> Option<PathBuf> {
    let exe = std::env::current_exe().ok()?;
    exe.ancestors()
        .skip(1)
        .find(|p| p.extension().is_some_and(|e| e == "app"))
        .map(Path::to_path_buf)
}

/// Loads the frameworks NSWorkspace and UTType are in, once. False when either class is missing.
#[allow(unsafe_code)]
fn loaded() -> bool {
    static LOADED: OnceLock<bool> = OnceLock::new();
    *LOADED.get_or_init(|| {
        for path in [
            c"/System/Library/Frameworks/AppKit.framework/AppKit",
            c"/System/Library/Frameworks/UniformTypeIdentifiers.framework/UniformTypeIdentifiers",
        ] {
            // SAFETY: dlopen takes a NUL-terminated path and flags. The handle stays open for
            // the process's life, as the classes it brings are used until then.
            unsafe { libc::dlopen(path.as_ptr(), libc::RTLD_LAZY | libc::RTLD_GLOBAL) };
        }
        AnyClass::get(c"NSWorkspace").is_some() && AnyClass::get(c"UTType").is_some()
    })
}

/// An NSString.
#[allow(unsafe_code)]
fn string(s: &str) -> Option<Retained<AnyObject>> {
    let s = CString::new(s).ok()?;
    let class = AnyClass::get(c"NSString")?;
    // SAFETY: stringWithUTF8String: takes a NUL-terminated UTF-8 string, which outlives the call,
    // and returns an NSString, or nil.
    unsafe { msg_send![class, stringWithUTF8String: s.as_ptr()] }
}

/// An NSString's text.
#[allow(unsafe_code)]
fn text(s: &AnyObject) -> Option<String> {
    // SAFETY: `s` is an NSString; UTF8String returns a NUL-terminated string that lives as long
    // as `s` (or the autorelease pool), and it's copied before either goes.
    let p: *const c_char = unsafe { msg_send![s, UTF8String] };
    // SAFETY: as above; a null pointer is checked first.
    (!p.is_null()).then(|| unsafe { CStr::from_ptr(p) }.to_string_lossy().into_owned())
}

/// A file URL's path.
#[allow(unsafe_code)]
fn url_path(url: &AnyObject) -> Option<PathBuf> {
    // SAFETY: `url` is an NSURL, whose path is an NSString, or nil.
    let path: Option<Retained<AnyObject>> = unsafe { msg_send![url, path] };
    text(&*path?).map(PathBuf::from)
}

/// The file URL of `path`.
#[allow(unsafe_code)]
fn file_url(path: &Path) -> Option<Retained<AnyObject>> {
    let s = string(path.to_str()?)?;
    let class = AnyClass::get(c"NSURL")?;
    // SAFETY: fileURLWithPath: takes an NSString and returns an NSURL.
    unsafe { msg_send![class, fileURLWithPath: &*s] }
}

/// The content type Finder gives a file named `*.ext`: a declared one, or a dynamic one.
#[allow(unsafe_code)]
fn content_type(ext: &str) -> Option<Retained<AnyObject>> {
    let ext = string(ext)?;
    let class = AnyClass::get(c"UTType")?;
    // SAFETY: typeWithFilenameExtension: takes an NSString and returns a UTType, or nil.
    unsafe { msg_send![class, typeWithFilenameExtension: &*ext] }
}

/// A content type's identifier: `public.zip-archive`.
#[allow(unsafe_code)]
fn identifier(t: &AnyObject) -> Option<String> {
    // SAFETY: `t` is a UTType, whose identifier is an NSString.
    let id: Option<Retained<AnyObject>> = unsafe { msg_send![t, identifier] };
    text(&*id?)
}

/// The shared NSWorkspace, when it has macOS 12's methods for content types.
#[allow(unsafe_code)]
fn workspace() -> Option<Retained<AnyObject>> {
    if !loaded() {
        return None;
    }
    let class = AnyClass::get(c"NSWorkspace")?;
    // SAFETY: sharedWorkspace returns the process's NSWorkspace.
    let ws: Option<Retained<AnyObject>> = unsafe { msg_send![class, sharedWorkspace] };
    let ws = ws?;
    // SAFETY: respondsToSelector: takes a selector and returns a BOOL.
    let new: bool = unsafe {
        msg_send![&*ws, respondsToSelector: sel!(setDefaultApplicationAtURL:toOpenContentType:completionHandler:)]
    };
    new.then_some(ws)
}

/// Each type the app associates, and what opens it now. Empty before macOS 12.
#[allow(unsafe_code)]
pub fn types() -> Vec<(String, (Opener, Option<String>))> {
    autoreleasepool(|_| {
        let Some(ws) = workspace() else {
            return Vec::new();
        };
        let me = this_app();
        super::macos()
            .into_iter()
            .map(|a| {
                let app = content_type(&a.ext).and_then(|t| {
                    // SAFETY: URLForApplicationToOpenContentType: takes a UTType and returns the
                    // URL of the app that opens it, or nil.
                    let url: Option<Retained<AnyObject>> =
                        unsafe { msg_send![&*ws, URLForApplicationToOpenContentType: &*t] };
                    url_path(&*url?)
                });
                let opener = classify_macos(app.as_deref(), me.as_deref());
                (a.ext, opener)
            })
            .collect()
    })
}

/// Asks macOS to open each type with this app, which may ask the person to confirm, and waits up
/// to [`WAIT`] for its answers.
#[allow(unsafe_code)]
pub fn choose() -> Result<AssociationsChooseOutput, CmdError> {
    let unsupported = || {
        CmdError::new(
            ErrorCode::UnsupportedOperation,
            "choosing the app for a file type needs macOS 12 or later",
        )
    };
    let app = this_app().ok_or_else(|| {
        CmdError::new(
            ErrorCode::UnsupportedOperation,
            "this copy of BeeZip doesn't run from an app, so it can't be the app for archives",
        )
    })?;
    let (tx, rx) = mpsc::channel::<(String, Option<String>)>();
    let asked = autoreleasepool(|_| -> Result<usize, CmdError> {
        let ws = workspace().ok_or_else(unsupported)?;
        let url = file_url(&app).ok_or_else(unsupported)?;
        let mut seen = BTreeSet::new();
        let mut asked = 0;
        for a in super::macos() {
            let Some(t) = content_type(&a.ext) else {
                continue;
            };
            // `.tbz` and `.tbz2` are one type.
            if !seen.insert(identifier(&t).unwrap_or_else(|| a.ext.clone())) {
                continue;
            }
            let tx = tx.clone();
            let ext = a.ext.clone();
            let done = RcBlock::new(move |error: *mut AnyObject| {
                // SAFETY: the handler gets an NSError, or nil on success.
                let why = unsafe { error.as_ref() }.map(|e| {
                    // SAFETY: an NSError's localizedDescription is an NSString.
                    let d: Option<Retained<AnyObject>> =
                        unsafe { msg_send![e, localizedDescription] };
                    d.and_then(|d| text(&d))
                        .unwrap_or_else(|| "macOS refused".into())
                });
                let _ = tx.send((ext.clone(), why));
            });
            // SAFETY: the app's file URL, a UTType and a block taking an NSError, as
            // setDefaultApplicationAtURL:toOpenContentType:completionHandler: takes them; the
            // block is copied by the call, so it may outlive this one.
            let _: () = unsafe {
                msg_send![
                    &*ws,
                    setDefaultApplicationAtURL: &*url,
                    toOpenContentType: &*t,
                    completionHandler: &*done
                ]
            };
            asked += 1;
        }
        Ok(asked)
    })?;
    drop(tx);
    let deadline = Instant::now() + WAIT;
    let (mut set, mut problems) = (Vec::new(), Vec::new());
    for _ in 0..asked {
        match rx.recv_timeout(deadline.saturating_duration_since(Instant::now())) {
            Ok((ext, None)) => set.push(ext),
            Ok((ext, Some(why))) => problems.push(format!(".{ext}: {why}")),
            Err(_) => break,
        }
    }
    let answered = set.len() + problems.len();
    if answered < asked {
        problems.push(format!(
            "macOS hasn't answered for {} of {asked} types yet",
            asked - answered
        ));
    }
    set.sort();
    Ok(AssociationsChooseOutput {
        page: None,
        set,
        problems,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The runner's macOS answers through the runtime: every message's types are checked against
    /// the method's in a debug build. Nothing is changed.
    #[test]
    fn this_mac_answers() {
        let types = types();
        if workspace().is_none() {
            return; // before macOS 12
        }
        let zip = types.iter().find(|(ext, _)| ext == "zip");
        assert!(
            zip.is_some_and(|(_, (opener, _))| *opener != Opener::BeeZip),
            "{types:?}"
        );
        assert!(this_app().is_none());
    }
}
