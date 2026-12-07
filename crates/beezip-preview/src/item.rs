//! The selected item (docs/M16.md §3): its path, when it has one (spike 3: `IInitializeWithItem`
//! gets the full path, even at low integrity), and what the shell says about its type. Nothing
//! here opens the file.

use std::path::{Path, PathBuf};

use windows::Win32::Storage::FileSystem::{
    FILE_ATTRIBUTE_NORMAL, FILE_ATTRIBUTE_OFFLINE, FILE_ATTRIBUTE_RECALL_ON_DATA_ACCESS,
    FILE_ATTRIBUTE_RECALL_ON_OPEN, GetFileAttributesW, INVALID_FILE_ATTRIBUTES,
};
use windows::Win32::System::Com::CoTaskMemFree;
use windows::Win32::UI::Controls::{IImageList, ILD_TRANSPARENT};
use windows::Win32::UI::Shell::{
    IShellItem, SHFILEINFOW, SHGFI_SYSICONINDEX, SHGFI_USEFILEATTRIBUTES, SHGetFileInfoW,
    SHGetImageList, SHIL_EXTRALARGE, SHIL_JUMBO, SIGDN, SIGDN_FILESYSPATH, SIGDN_NORMALDISPLAY,
};
use windows::Win32::UI::WindowsAndMessaging::{HICON, IMAGE_ICON, LR_LOADFROMFILE, LoadImageW};
use windows_core::HSTRING;

#[derive(Debug, Clone)]
pub struct Item {
    /// `None` for an item without one, such as a file inside Explorer's own zip folder view.
    pub path: Option<PathBuf>,
    /// The file's name, as the pane's title.
    pub name: String,
}

impl Item {
    pub fn from_shell(item: &IShellItem) -> Self {
        let path = display_name(item, SIGDN_FILESYSPATH).map(PathBuf::from);
        let name = path
            .as_deref()
            .and_then(Path::file_name)
            .map(|n| n.to_string_lossy().into_owned())
            .or_else(|| display_name(item, SIGDN_NORMALDISPLAY))
            .unwrap_or_default();
        Self { path, name }
    }
}

fn display_name(item: &IShellItem, sigdn: SIGDN) -> Option<String> {
    // SAFETY: the returned string is CoTaskMemAlloc'd, read and freed once.
    unsafe {
        let p = item.GetDisplayName(sigdn).ok()?;
        let s = p.to_string();
        CoTaskMemFree(Some(p.0.cast_const().cast()));
        s.ok()
    }
}

/// The shell's icon for a file named `name`, from its type alone, at least `px` pixels square:
/// the 48-pixel image, or the 256-pixel one above that. When the shell has only its icon for an
/// unknown type, BeeZip's own for the type instead.
pub fn icon(name: &str, px: i32) -> Option<HICON> {
    let mut info = SHFILEINFOW::default();
    // SAFETY: `info` is a writable SHFILEINFOW of the size given; with USEFILEATTRIBUTES the
    // shell looks at the name only.
    let found = unsafe {
        SHGetFileInfoW(
            &HSTRING::from(name),
            FILE_ATTRIBUTE_NORMAL,
            Some(&mut info),
            size_of::<SHFILEINFOW>() as u32,
            SHGFI_SYSICONINDEX | SHGFI_USEFILEATTRIBUTES,
        )
    };
    // Index 0 is the system image list's unknown type. At low integrity, as the preview runs,
    // the shell can miss a type BeeZip registered for the person where Windows has its own too
    // (.zip, .7z): Explorer shows BeeZip's icon, and the pane would show a blank page.
    if (found == 0 || info.iIcon == 0)
        && let Some(own) = own_icon(name, px)
    {
        return Some(own);
    }
    if found == 0 {
        return None;
    }
    let size = if px > 48 { SHIL_JUMBO } else { SHIL_EXTRALARGE };
    // SAFETY: the system image list, and an icon the caller destroys.
    unsafe {
        let list: IImageList = SHGetImageList(size as i32).ok()?;
        list.GetIcon(info.iIcon, ILD_TRANSPARENT.0).ok()
    }
}

/// BeeZip's icon for `name`'s type: `filetypes\<ext>.ico` beside this DLL, as the installer
/// registers it, the entry nearest `px`.
fn own_icon(name: &str, px: i32) -> Option<HICON> {
    let file = own_icon_file(name)?;
    let path = crate::win::module_dir()?.join("filetypes").join(file);
    // SAFETY: a live HSTRING; an icon the caller destroys.
    let image = unsafe {
        LoadImageW(
            None,
            &HSTRING::from(path.as_os_str()),
            IMAGE_ICON,
            px,
            px,
            LR_LOADFROMFILE,
        )
    }
    .ok()?;
    Some(HICON(image.0))
}

/// The name of BeeZip's icon file for `name`'s type: its last extension, lowercased, when it's
/// a plain one.
fn own_icon_file(name: &str) -> Option<String> {
    let ext = Path::new(name).extension()?.to_str()?.to_ascii_lowercase();
    (!ext.is_empty() && ext.bytes().all(|b| b.is_ascii_alphanumeric()))
        .then(|| format!("{ext}.ico"))
}

/// An online-only cloud file, which reading would download (docs/M16.md §8, decision 10).
/// Reading its attributes doesn't.
pub fn online_only(path: &Path) -> bool {
    // SAFETY: a live HSTRING.
    let attrs = unsafe { GetFileAttributesW(&HSTRING::from(path.as_os_str())) };
    let online = FILE_ATTRIBUTE_RECALL_ON_DATA_ACCESS.0
        | FILE_ATTRIBUTE_RECALL_ON_OPEN.0
        | FILE_ATTRIBUTE_OFFLINE.0;
    attrs != INVALID_FILE_ATTRIBUTES && attrs & online != 0
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn beezips_own_icon_is_named_by_the_last_extension() {
        assert_eq!(own_icon_file("forms.zip").as_deref(), Some("zip.ico"));
        assert_eq!(own_icon_file("A.TAR.GZ").as_deref(), Some("gz.ico"));
        assert_eq!(own_icon_file("disk.qcow2").as_deref(), Some("qcow2.ico"));
        assert_eq!(own_icon_file("set.7z.001").as_deref(), Some("001.ico"));
        assert_eq!(own_icon_file("no extension"), None);
        assert_eq!(own_icon_file("odd.z ip"), None);
        assert_eq!(own_icon_file(r"a.zip\..\x"), None);
    }
}
