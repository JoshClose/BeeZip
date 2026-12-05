//! The system's display languages, most preferred first (docs/M19.md §3.2).

/// Windows' preferred UI languages: the display language, then those after it in Settings.
#[cfg(windows)]
#[allow(unsafe_code)]
pub fn languages() -> Vec<String> {
    use windows::{
        Win32::Globalization::{GetUserPreferredUILanguages, MUI_LANGUAGE_NAME},
        core::PWSTR,
    };
    let mut count = 0u32;
    let mut len = 0u32;
    // SAFETY: with no buffer, the call only writes the count and the length the list needs, in
    // UTF-16 units, to the two u32s it's given.
    if unsafe { GetUserPreferredUILanguages(MUI_LANGUAGE_NAME, &raw mut count, None, &raw mut len) }
        .is_err()
    {
        return Vec::new();
    }
    let mut buf = vec![0u16; len as usize];
    // SAFETY: `buf` holds `len` UTF-16 units, as the call was told; it writes the names there,
    // each ending in a NUL, and a NUL after the last.
    if unsafe {
        GetUserPreferredUILanguages(
            MUI_LANGUAGE_NAME,
            &raw mut count,
            Some(PWSTR(buf.as_mut_ptr())),
            &raw mut len,
        )
    }
    .is_err()
    {
        return Vec::new();
    }
    buf.split(|c| *c == 0)
        .filter(|name| !name.is_empty())
        .map(String::from_utf16_lossy)
        .collect()
}

/// macOS's preferred languages (System Settings → General → Language & Region).
#[cfg(target_os = "macos")]
#[allow(unsafe_code)]
pub fn languages() -> Vec<String> {
    use std::ffi::{CStr, c_char};

    use objc2::{
        msg_send,
        rc::{Retained, autoreleasepool},
        runtime::{AnyClass, AnyObject},
    };
    autoreleasepool(|_| {
        // SAFETY: dlopen takes a NUL-terminated path and flags. Foundation is loaded in every app
        // already; the handle stays open for the process's life.
        unsafe {
            libc::dlopen(
                c"/System/Library/Frameworks/Foundation.framework/Foundation".as_ptr(),
                libc::RTLD_LAZY | libc::RTLD_GLOBAL,
            )
        };
        let Some(class) = AnyClass::get(c"NSLocale") else {
            return Vec::new();
        };
        // SAFETY: +[NSLocale preferredLanguages] returns an NSArray of NSStrings.
        let list: Option<Retained<AnyObject>> = unsafe { msg_send![class, preferredLanguages] };
        let Some(list) = list else {
            return Vec::new();
        };
        // SAFETY: `list` is an NSArray; count returns an NSUInteger.
        let n: usize = unsafe { msg_send![&*list, count] };
        (0..n)
            .filter_map(|i| {
                // SAFETY: `i` is below the array's count; the item is an NSString.
                let item: Option<Retained<AnyObject>> =
                    unsafe { msg_send![&*list, objectAtIndex: i] };
                let item = item?;
                // SAFETY: UTF8String returns a NUL-terminated string that lives as long as the
                // pool, copied before it goes; a null pointer is checked first.
                let p: *const c_char = unsafe { msg_send![&*item, UTF8String] };
                (!p.is_null()).then(|| unsafe { CStr::from_ptr(p) }.to_string_lossy().into_owned())
            })
            .collect()
    })
}

/// Linux's and the other Unixes': `LANGUAGE`'s list, then the locale messages are shown in.
#[cfg(all(unix, not(target_os = "macos")))]
pub fn languages() -> Vec<String> {
    from_env(|key| std::env::var(key).ok())
}

#[cfg(not(any(windows, unix)))]
pub fn languages() -> Vec<String> {
    Vec::new()
}

/// As gettext reads them: `LANGUAGE` (a `:` list) unless the locale is `C`, then the first of
/// `LC_ALL`, `LC_MESSAGES` and `LANG` that is set.
#[cfg(any(test, all(unix, not(target_os = "macos"))))]
fn from_env(get: impl Fn(&str) -> Option<String>) -> Vec<String> {
    let locale = ["LC_ALL", "LC_MESSAGES", "LANG"]
        .iter()
        .find_map(|k| get(k).filter(|v| !v.is_empty()));
    if locale
        .as_deref()
        .is_some_and(|l| l == "C" || l == "POSIX" || l.starts_with("C."))
    {
        return Vec::new();
    }
    let mut out: Vec<String> = get("LANGUAGE")
        .map(|l| {
            l.split(':')
                .filter(|s| !s.is_empty())
                .map(str::to_owned)
                .collect()
        })
        .unwrap_or_default();
    out.extend(locale);
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn unix_languages_come_from_the_environment_as_gettext_reads_it() {
        let env = |pairs: &'static [(&'static str, &'static str)]| {
            move |k: &str| {
                pairs
                    .iter()
                    .find(|(key, _)| *key == k)
                    .map(|(_, v)| (*v).to_owned())
            }
        };
        assert_eq!(
            from_env(env(&[("LANGUAGE", "fr:de"), ("LANG", "de_DE.UTF-8")])),
            ["fr", "de", "de_DE.UTF-8"]
        );
        assert_eq!(
            from_env(env(&[
                ("LC_MESSAGES", "ja_JP.UTF-8"),
                ("LANG", "en_US.UTF-8")
            ])),
            ["ja_JP.UTF-8"]
        );
        assert!(from_env(env(&[("LANGUAGE", "fr"), ("LANG", "C.UTF-8")])).is_empty());
        assert!(from_env(env(&[])).is_empty());
    }

    #[cfg(windows)]
    #[test]
    fn windows_gives_its_display_language_first() {
        let langs = languages();
        assert!(!langs.is_empty(), "Windows always has a display language");
        assert!(langs[0].contains('-') || langs[0].len() == 2, "{langs:?}");
    }
}
