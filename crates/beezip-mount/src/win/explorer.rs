//! Explorer windows showing a folder that is about to go (docs/M18.md §3.2). Windows 11 moves
//! such a window up by itself; Windows 10 shows "Location is not available" over it. Each
//! window showing the folder, or anything in it, is sent to the archive's own folder first.

use std::path::{Path, PathBuf};

use windows::{
    Win32::{
        System::{
            Com::{
                CLSCTX_ALL, COINIT_APARTMENTTHREADED, CoCreateInstance, CoInitializeEx,
                CoUninitialize,
            },
            Variant::VARIANT,
        },
        UI::Shell::{IShellWindows, IWebBrowser2, ShellWindows},
    },
    core::{BSTR, Interface},
};

/// Sends every Explorer window showing `folder`, or a folder in it, to `to`, and waits a moment
/// for them to go. Returns how many were sent.
pub(crate) fn send_away(folder: &Path, to: &Path) -> usize {
    let folder = folder.to_path_buf();
    let to = to.to_path_buf();
    // COM in an apartment of its own, whatever the caller's thread has.
    std::thread::spawn(move || {
        // SAFETY: COM initialised on this new thread, and uninitialised before it ends.
        if unsafe { CoInitializeEx(None, COINIT_APARTMENTTHREADED) }.is_err() {
            return 0;
        }
        let sent = navigate(&folder, Some(&to)).unwrap_or(0);
        if sent > 0 {
            for _ in 0..20 {
                if navigate(&folder, None).unwrap_or(0) == 0 {
                    break;
                }
                std::thread::sleep(std::time::Duration::from_millis(100));
            }
        }
        // SAFETY: the CoInitializeEx above.
        unsafe { CoUninitialize() };
        sent
    })
    .join()
    .unwrap_or(0)
}

/// The windows showing `folder` or a folder in it: sent to `to`, or only counted.
fn navigate(folder: &Path, to: Option<&Path>) -> windows::core::Result<usize> {
    // SAFETY: plain COM calls on this thread's apartment; every interface is released when
    // dropped.
    unsafe {
        let windows: IShellWindows = CoCreateInstance(&ShellWindows, None, CLSCTX_ALL)?;
        let mut found = 0;
        for i in 0..windows.Count()? {
            let Ok(item) = windows.Item(&VARIANT::from(i)) else {
                continue;
            };
            let Ok(browser) = item.cast::<IWebBrowser2>() else {
                continue;
            };
            let Ok(url) = browser.LocationURL() else {
                continue;
            };
            let Some(shown) = file_path(&url.to_string()) else {
                continue;
            };
            if !within(&shown, folder) {
                continue;
            }
            found += 1;
            if let Some(to) = to {
                let target = VARIANT::from(BSTR::from(to.to_string_lossy().as_ref()));
                // Explorer reads every argument: empty ones, never null pointers.
                let empty = VARIANT::default();
                let _ = browser.Navigate2(
                    &target,
                    Some(&empty),
                    Some(&empty),
                    Some(&empty),
                    Some(&empty),
                );
            }
        }
        Ok(found)
    }
}

/// The folder a `file:` URL names.
fn file_path(url: &str) -> Option<PathBuf> {
    url::Url::parse(url).ok()?.to_file_path().ok()
}

/// Whether `path` is `folder` or in it, ignoring case and a trailing separator.
pub(crate) fn within(path: &Path, folder: &Path) -> bool {
    let norm = |p: &Path| {
        p.to_string_lossy()
            .replace('/', "\\")
            .trim_end_matches('\\')
            .to_lowercase()
    };
    let (path, folder) = (norm(path), norm(folder));
    path == folder || path.starts_with(&format!("{folder}\\"))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn windows_in_the_folder_are_found_by_path() {
        let folder = Path::new(r"C:\Users\me\Open\photos");
        assert!(within(Path::new(r"C:\Users\me\Open\photos"), folder));
        assert!(within(Path::new(r"c:\users\me\open\PHOTOS\2026\"), folder));
        assert!(!within(Path::new(r"C:\Users\me\Open\photos (2)"), folder));
        assert!(!within(Path::new(r"C:\Users\me\Open"), folder));
        assert_eq!(
            file_path("file:///C:/Users/me/Open/photos/a%20b"),
            Some(PathBuf::from(r"C:\Users\me\Open\photos\a b"))
        );
        assert_eq!(file_path("::{20D04FE0-3AEA-1069-A2D8-08002B30309D}"), None);
    }
}
