//! The DLL through COM's own entry points, with nothing registered (docs/M4.md §10): it is
//! loaded with `LoadLibraryW`, its class factories come from `DllGetClassObject`, and the
//! selections are real shell items. Settings come from a test key (`BEEZIP_SHELL_KEY`, which
//! debug builds read), the folder root for "Close" from `BEEZIP_OPEN_ROOT` (likewise), and a click
//! starts `examples/stub_app`.
//!
//! The tests share one DLL and one settings key, so they take turns.
#![cfg(windows)]
#![allow(unsafe_code, clippy::unwrap_used)]

use std::ffi::c_void;
use std::path::{Path, PathBuf};
use std::sync::{Mutex, MutexGuard, OnceLock, PoisonError};
use std::time::{Duration, Instant};

use beezip_menu::{Item, clsid};
use windows::Win32::Foundation::{CLASS_E_CLASSNOTAVAILABLE, E_UNEXPECTED, S_OK};
use windows::Win32::System::Com::{
    COINIT_APARTMENTTHREADED, CoInitializeEx, CoTaskMemFree, IClassFactory,
};
use windows::Win32::System::LibraryLoader::{GetProcAddress, LoadLibraryW};
use windows::Win32::System::Ole::IObjectWithSite;
use windows::Win32::UI::Shell::Common::ITEMIDLIST;
use windows::Win32::UI::Shell::{
    ECF_HASSUBCOMMANDS, ECF_SEPARATORBEFORE, ECS_ENABLED, ECS_HIDDEN, IExplorerCommand, ILFree,
    IShellItemArray, SHCreateShellItemArrayFromIDLists, SHParseDisplayName,
};
use windows_core::{GUID, HRESULT, HSTRING, IUnknown, Interface, PWSTR, s};
use windows_registry::CURRENT_USER;

type GetClassObject =
    unsafe extern "system" fn(*const GUID, *const GUID, *mut *mut c_void) -> HRESULT;
type CanUnloadNow = unsafe extern "system" fn() -> HRESULT;
/// What `GetProcAddress` hands back.
type Farproc = unsafe extern "system" fn() -> isize;

struct Dll {
    get_class_object: GetClassObject,
    can_unload_now: CanUnloadNow,
    key: String,
    stub_out: PathBuf,
    /// The selections' files: `target/<profile>/com-test`, made afresh for each run.
    files: PathBuf,
    /// The folder root, `com-test/open`, as `%LOCALAPPDATA%\BeeZip\Open` is: `photos-2026` in it is
    /// an open folder, beside `.state` and `x (added files)`.
    open: PathBuf,
}

/// `target/<profile>`, where cargo put the DLL and the examples.
fn target_dir() -> PathBuf {
    let exe = std::env::current_exe().unwrap();
    exe.parent().unwrap().parent().unwrap().to_path_buf()
}

fn dll() -> &'static Dll {
    static DLL: OnceLock<Dll> = OnceLock::new();
    DLL.get_or_init(|| {
        let key = format!(r"Software\BeeZip-test-com-{}", std::process::id());
        let base = target_dir().join("com-test");
        let _ = std::fs::remove_dir_all(&base);
        let files = base.join("files");
        let stub_out = base.join("stub");
        let open = base.join("open");
        std::fs::create_dir_all(&files).unwrap();
        std::fs::create_dir_all(&stub_out).unwrap();
        for name in ["photos-2026", ".state", "x (added files)"] {
            std::fs::create_dir_all(open.join(name)).unwrap();
        }
        // SAFETY: set once, before the DLL or the stub reads any; the other tests are waiting
        // on this OnceLock and read no environment.
        unsafe {
            std::env::set_var("BEEZIP_SHELL_KEY", &key);
            std::env::set_var("BEEZIP_STUB_OUT", &stub_out);
            std::env::set_var("BEEZIP_OPEN_ROOT", &open);
        }
        // `cargo test` leaves the DLL in deps/, beside this test; `cargo build` copies it up.
        let deps = std::env::current_exe()
            .unwrap()
            .parent()
            .unwrap()
            .join("beezip_shell.dll");
        let path = if deps.is_file() {
            deps
        } else {
            target_dir().join("beezip_shell.dll")
        };
        // SAFETY: loading our own DLL, which runs no code at load.
        let module = unsafe { LoadLibraryW(&HSTRING::from(path.as_os_str())) }
            .unwrap_or_else(|e| panic!("loading {}: {e}", path.display()));
        // SAFETY: the exports have exactly these signatures (src/lib.rs).
        let (get, can) = unsafe {
            (
                GetProcAddress(module, s!("DllGetClassObject")).expect("DllGetClassObject"),
                GetProcAddress(module, s!("DllCanUnloadNow")).expect("DllCanUnloadNow"),
            )
        };
        for name in ["a.zip", "b.7z", "notes.txt", "a.7z.001", "a.7z.002"] {
            std::fs::write(files.join(name), "x").unwrap();
        }
        std::fs::create_dir(files.join("photos")).unwrap();
        Dll {
            // SAFETY: as above.
            get_class_object: unsafe { std::mem::transmute::<Farproc, GetClassObject>(get) },
            can_unload_now: unsafe { std::mem::transmute::<Farproc, CanUnloadNow>(can) },
            key,
            stub_out,
            files,
            open,
        }
    })
}

/// One test's turn: the others wait, and its settings key goes when it ends.
struct Turn(#[allow(dead_code)] MutexGuard<'static, ()>);

impl Drop for Turn {
    fn drop(&mut self) {
        let _ = CURRENT_USER.remove_tree(&dll().key);
    }
}

/// One test at a time, with COM up on its thread and an empty settings key.
fn turn() -> Turn {
    static TURN: Mutex<()> = Mutex::new(());
    let guard = TURN.lock().unwrap_or_else(PoisonError::into_inner);
    // SAFETY: once per test thread; S_FALSE (already initialised) is fine.
    let _ = unsafe { CoInitializeEx(None, COINIT_APARTMENTTHREADED) };
    let _ = CURRENT_USER.remove_tree(&dll().key);
    // English, whatever this machine's display language (docs/M19.md §4).
    CURRENT_USER
        .create(&dll().key)
        .unwrap()
        .set_string("Language", "en")
        .unwrap();
    Turn(guard)
}

fn settings() -> windows_registry::Key {
    CURRENT_USER.create(&dll().key).unwrap()
}

fn factory(clsid: u128) -> Result<IClassFactory, HRESULT> {
    let mut out = std::ptr::null_mut();
    // SAFETY: the export's contract; `out` receives an IClassFactory on success.
    let hr =
        unsafe { (dll().get_class_object)(&GUID::from_u128(clsid), &IClassFactory::IID, &mut out) };
    if hr.is_err() {
        return Err(hr);
    }
    // SAFETY: on success `out` is an owned IClassFactory.
    Ok(unsafe { IClassFactory::from_raw(out) })
}

fn command(clsid: u128) -> IExplorerCommand {
    // SAFETY: plain COM call.
    unsafe { factory(clsid).unwrap().CreateInstance(None::<&IUnknown>) }.unwrap()
}

fn path(name: &str) -> PathBuf {
    dll().files.join(name)
}

/// A folder in the folder root.
fn open_path(name: &str) -> PathBuf {
    dll().open.join(name)
}

/// The selection Explorer would pass for these files.
fn items(names: &[&str]) -> IShellItemArray {
    let paths: Vec<PathBuf> = names.iter().map(|n| path(n)).collect();
    items_at(&paths)
}

/// The selection Explorer would pass for these paths.
fn items_at(paths: &[PathBuf]) -> IShellItemArray {
    let mut pidls: Vec<*mut ITEMIDLIST> = Vec::new();
    for path in paths {
        let mut pidl = std::ptr::null_mut();
        // SAFETY: `pidl` receives an ID list freed below.
        unsafe { SHParseDisplayName(&HSTRING::from(path.as_os_str()), None, &mut pidl, 0, None) }
            .unwrap();
        pidls.push(pidl);
    }
    let borrowed: Vec<*const ITEMIDLIST> = pidls.iter().map(|p| p.cast_const()).collect();
    // SAFETY: live ID lists, which the array copies.
    let array = unsafe { SHCreateShellItemArrayFromIDLists(&borrowed) }.unwrap();
    for p in pidls {
        // SAFETY: each is freed once.
        unsafe { ILFree(Some(p.cast_const())) };
    }
    array
}

fn text(p: PWSTR) -> String {
    // SAFETY: a CoTaskMemAlloc'd string from the DLL, read and freed once.
    let s = unsafe { p.to_string() }.unwrap();
    unsafe { CoTaskMemFree(Some(p.0.cast_const().cast())) };
    s
}

/// The subcommands as Explorer reads them: `(title, separator before, visible)`.
fn subcommands(root: &IExplorerCommand, array: &IShellItemArray) -> Vec<(String, bool, bool)> {
    // SAFETY: plain COM calls on live objects.
    let all = unsafe { root.EnumSubCommands() }.unwrap();
    let mut out = Vec::new();
    loop {
        let mut one = [None];
        let mut fetched = 0;
        // SAFETY: as above; one slot.
        let hr = unsafe { all.Next(&mut one, Some(&mut fetched)) };
        let Some(cmd) = one[0].take() else { break };
        assert_eq!(fetched, 1);
        let flags = unsafe { cmd.GetFlags() }.unwrap();
        let title = text(unsafe { cmd.GetTitle(array) }.unwrap());
        let state = unsafe { cmd.GetState(array, true) }.unwrap();
        out.push((
            title,
            flags & ECF_SEPARATORBEFORE.0 as u32 != 0,
            state == ECS_ENABLED.0 as u32,
        ));
        if hr != S_OK {
            break;
        }
    }
    out
}

/// The visible titles, with `-----` for a separator.
fn shown(subs: &[(String, bool, bool)]) -> Vec<String> {
    let mut out = Vec::new();
    for (title, sep, _) in subs.iter().filter(|s| s.2) {
        if *sep {
            out.push("-----".to_owned());
        }
        out.push(title.clone());
    }
    out
}

fn can_unload() -> bool {
    // SAFETY: the export's contract.
    let hr = unsafe { (dll().can_unload_now)() };
    hr == S_OK
}

#[test]
fn the_root_cascades_for_an_archive() {
    let _turn = turn();
    {
        let root = command(clsid::CLASSIC_ROOT);
        let array = items(&["a.zip"]);
        // SAFETY: plain COM calls.
        unsafe {
            assert_eq!(root.GetFlags().unwrap(), ECF_HASSUBCOMMANDS.0 as u32);
            assert_eq!(root.GetState(&array, true).unwrap(), ECS_ENABLED.0 as u32);
            assert_eq!(text(root.GetTitle(&array).unwrap()), "BeeZip");
            assert_eq!(
                root.GetCanonicalName().unwrap(),
                GUID::from_u128(clsid::CLASSIC_ROOT)
            );
        }
        assert_eq!(
            shown(&subcommands(&root, &array)),
            [
                "Open with BeeZip",
                "Open as folder",
                "Extract here",
                "Extract to \"a\\\"",
                "Extract to…",
                "Test archive",
                "-----",
                "Add to \"a.zip\"",
                "Add to \"a.bhive\"",
                "Add to \"a.7z\"",
                "Add to \"a.tar.zst\"",
                "Compress to…",
            ]
        );
    }
    assert!(can_unload(), "every object was released");
}

#[test]
fn selections_get_their_items() {
    let _turn = turn();
    {
        let root = command(clsid::CLASSIC_ROOT);
        let check = |names: &[&str], expected: &[&str]| {
            let array = items(names);
            // SAFETY: plain COM call. Windows 10's Explorer asks GetTitle, not GetState, on
            // the object it enumerates.
            text(unsafe { root.GetTitle(&array) }.unwrap());
            assert_eq!(shown(&subcommands(&root, &array)), expected, "{names:?}");
        };
        check(
            &["notes.txt"],
            &[
                "Add to \"notes.zip\"",
                "Add to \"notes.bhive\"",
                "Add to \"notes.7z\"",
                "Add to \"notes.tar.zst\"",
                "Compress to…",
            ],
        );
        check(
            &["photos"],
            &[
                "Add to \"photos.zip\"",
                "Add to \"photos.bhive\"",
                "Add to \"photos.7z\"",
                "Add to \"photos.tar.zst\"",
                "Compress to…",
            ],
        );
        let folder = "files";
        let several = [
            "Open with BeeZip".to_owned(),
            "Open as folders".into(),
            "Extract here".into(),
            "Extract each to its own folder".into(),
            "Test archives".into(),
            "-----".into(),
            format!("Add to \"{folder}.zip\""),
            format!("Add to \"{folder}.bhive\""),
            format!("Add to \"{folder}.7z\""),
            format!("Add to \"{folder}.tar.zst\""),
            "Compress to…".into(),
        ];
        let several: Vec<&str> = several.iter().map(String::as_str).collect();
        check(&["a.zip", "b.7z"], &several);
        let set = &["a.7z.001", "a.7z.002"];
        let array = items(set);
        text(unsafe { root.GetTitle(&array) }.unwrap());
        let titles = shown(&subcommands(&root, &array));
        assert!(
            titles.contains(&"Extract to \"a\\\"".to_owned()),
            "{titles:?}"
        );
        assert!(titles.contains(&"Test archive".to_owned()), "{titles:?}");
    }
    assert!(can_unload());
}

#[test]
fn enumerating_first_still_hides_what_a_selection_lacks() {
    let _turn = turn();
    {
        // A fresh root, asked for its subcommands before any selection: every item comes
        // back, and each one's own GetState hides what a .txt doesn't get.
        let root = command(clsid::CLASSIC_ROOT);
        let array = items(&["notes.txt"]);
        let subs = subcommands(&root, &array);
        assert_eq!(subs.len(), Item::ALL.len());
        assert_eq!(subs.iter().filter(|s| s.2).count(), 5);
    }
    assert!(can_unload());
}

#[test]
fn hidden_items_stay_out() {
    let _turn = turn();
    settings()
        .set_multi_string("Hidden", &["test", "add-tar-zst"])
        .unwrap();
    {
        let root = command(clsid::CLASSIC_ROOT);
        let array = items(&["a.zip"]);
        text(unsafe { root.GetTitle(&array) }.unwrap());
        let titles = shown(&subcommands(&root, &array));
        assert!(!titles.iter().any(|t| t == "Test archive"), "{titles:?}");
        assert!(
            !titles.iter().any(|t| t.ends_with(".tar.zst\"")),
            "{titles:?}"
        );
        assert_eq!(titles.len(), 10, "{titles:?}");
        // Everything hidden: the root itself goes.
        let ids: Vec<&str> = Item::ALL.iter().map(|i| i.id()).collect();
        settings().set_multi_string("Hidden", &ids).unwrap();
        let root = command(clsid::CLASSIC_ROOT);
        assert_eq!(
            unsafe { root.GetState(&array, true) }.unwrap(),
            ECS_HIDDEN.0 as u32
        );
    }
    assert!(can_unload());
}

/// The titles are in the language the settings mirror names (docs/M19.md §4), read for each
/// object Explorer makes: the pseudo-language, which this debug build has, then English again.
#[test]
fn titles_are_in_the_settings_language() {
    let _turn = turn();
    {
        let txt = items(&["notes.txt"]);
        settings().set_string("Language", "qps-ploc").unwrap();
        let add = command(Item::AddZip.clsid());
        let title = text(unsafe { add.GetTitle(&txt) }.unwrap());
        assert!(title.starts_with("[Åðð ţö \"notes.zip\""), "{title}");
        // Two of the translations, as their shell.ftl words it.
        for (language, want) in [
            ("de", "Zu „notes.zip“ hinzufügen"),
            ("ja", "「notes.zip」に追加"),
        ] {
            settings().set_string("Language", language).unwrap();
            let add = command(Item::AddZip.clsid());
            assert_eq!(text(unsafe { add.GetTitle(&txt) }.unwrap()), want);
        }
        settings().set_string("Language", "en").unwrap();
        let add = command(Item::AddZip.clsid());
        assert_eq!(
            text(unsafe { add.GetTitle(&txt) }.unwrap()),
            "Add to \"notes.zip\""
        );
    }
    assert!(can_unload());
}

#[test]
fn an_item_on_its_own_is_a_top_level_verb() {
    let _turn = turn();
    {
        let add = command(Item::AddZip.clsid());
        let open = command(Item::Open.clsid());
        let txt = items(&["notes.txt"]);
        unsafe {
            assert_eq!(text(add.GetTitle(&txt).unwrap()), "Add to \"notes.zip\"");
            assert_eq!(add.GetState(&txt, true).unwrap(), ECS_ENABLED.0 as u32);
            assert_eq!(open.GetState(&txt, true).unwrap(), ECS_HIDDEN.0 as u32);
            assert!(add.EnumSubCommands().is_err());
        }
    }
    assert!(can_unload());
}

#[test]
fn unknown_classes_are_refused() {
    let _turn = turn();
    assert_eq!(factory(0x1234).unwrap_err(), CLASS_E_CLASSNOTAVAILABLE);
    assert!(can_unload());
}

#[test]
fn a_panic_comes_back_as_e_unexpected() {
    let _turn = turn();
    settings().set_string("Panic", "GetTitle").unwrap();
    {
        let root = command(clsid::CLASSIC_ROOT);
        let array = items(&["a.zip"]);
        let err = unsafe { root.GetTitle(&array) }.unwrap_err();
        assert_eq!(err.code(), E_UNEXPECTED);
    }
    assert!(can_unload());
}

/// The Store package's root (docs/M12.md §2.1) is the same menu, but it takes the app beside the
/// DLL, never the `App` an installed copy wrote, which the package sees too. The root's icon is
/// that app's, so it shows which one a click would start without starting anything.
#[test]
fn the_store_root_never_starts_an_installed_copy() {
    let _turn = turn();
    let stub = target_dir().join("examples").join("stub_app.exe");
    settings()
        .set_string("App", stub.to_string_lossy())
        .unwrap();
    {
        let root = command(clsid::STORE_ROOT);
        let array = items(&["a.zip"]);
        // SAFETY: plain COM calls.
        unsafe {
            assert_eq!(root.GetFlags().unwrap(), ECF_HASSUBCOMMANDS.0 as u32);
            assert_eq!(root.GetState(&array, true).unwrap(), ECS_ENABLED.0 as u32);
            assert_eq!(
                root.GetCanonicalName().unwrap(),
                GUID::from_u128(clsid::STORE_ROOT)
            );
        }
        // Beside the test's DLL, `BeeZip.exe` is the debug CLI when it's built (Windows' names
        // ignore case), and nothing otherwise.
        let beside = target_dir().join("BeeZip.exe");
        match unsafe { root.GetIcon(&array) } {
            Ok(icon) => {
                let icon = text(icon);
                assert!(beside.is_file(), "{icon}");
                assert!(icon.to_lowercase().ends_with(r"\beezip.exe,0"), "{icon}");
                assert!(!icon.contains("stub_app"), "{icon}");
            }
            Err(_) => assert!(!beside.is_file()),
        }
        let modern = command(clsid::MODERN_ROOT);
        // SAFETY: as above; the selection's entries, as Explorer asks first.
        unsafe { modern.GetState(&array, true) }.unwrap();
        assert_eq!(
            shown(&subcommands(&root, &array)),
            shown(&subcommands(&modern, &array)),
        );
        // The modern root still takes the settings' app.
        let icon = text(unsafe { modern.GetIcon(&array) }.unwrap());
        assert!(icon.contains("stub_app"), "{icon}");
    }
    assert!(can_unload());
}

/// "Close" (docs/M18.md §4): on a folder in the folder root, in the cascade with the add items,
/// and nowhere else.
#[test]
fn an_open_folder_gets_close() {
    let _turn = turn();
    {
        let root = command(clsid::CLASSIC_ROOT);
        let check = |paths: &[PathBuf], expected: &[&str]| {
            let array = items_at(paths);
            text(unsafe { root.GetTitle(&array) }.unwrap());
            assert_eq!(shown(&subcommands(&root, &array)), expected, "{paths:?}");
        };
        let adds = |name: &str| {
            [".zip", ".bhive", ".7z", ".tar.zst"]
                .iter()
                .map(|ext| format!("Add to \"{name}{ext}\""))
                .chain(["Compress to…".to_owned()])
                .collect::<Vec<_>>()
        };
        let mut close: Vec<String> = vec!["Close".into(), "-----".into()];
        close.extend(adds("photos-2026"));
        let close: Vec<&str> = close.iter().map(String::as_str).collect();
        check(&[open_path("photos-2026")], &close);
        for not_open in [".state", "x (added files)"] {
            let only_adds = adds(not_open);
            let only_adds: Vec<&str> = only_adds.iter().map(String::as_str).collect();
            check(&[open_path(not_open)], &only_adds);
        }
        let photos = adds("photos");
        let photos: Vec<&str> = photos.iter().map(String::as_str).collect();
        check(&[path("photos")], &photos);
        // The Store's root has the same folder root here (BEEZIP_OPEN_ROOT).
        let store = command(clsid::STORE_ROOT);
        let array = items_at(&[open_path("photos-2026")]);
        unsafe { store.GetState(&array, true) }.unwrap();
        assert_eq!(shown(&subcommands(&store, &array)), close);
    }
    assert!(can_unload());
}

/// "Close" on a folder's background is the item at the top level, in all three menus: the item's
/// own class for the classic menu and the sparse package, the Store close for the Store's. It
/// shows only for an open folder, and never without a selection or a site to say which folder.
#[test]
fn close_on_a_background_is_a_top_level_verb() {
    let _turn = turn();
    {
        let open = items_at(&[open_path("photos-2026")]);
        let plain = items(&["photos"]);
        let state = items_at(&[open_path(".state")]);
        for class in [Item::CloseFolder.clsid(), clsid::STORE_CLOSE] {
            let close = command(class);
            // SAFETY: plain COM calls.
            unsafe {
                assert_eq!(text(close.GetTitle(&open).unwrap()), "Close");
                assert_eq!(close.GetState(&open, true).unwrap(), ECS_ENABLED.0 as u32);
                assert_eq!(close.GetState(&plain, true).unwrap(), ECS_HIDDEN.0 as u32);
                assert_eq!(close.GetState(&state, true).unwrap(), ECS_HIDDEN.0 as u32);
                assert_eq!(
                    close.GetState(None, true).unwrap(),
                    ECS_HIDDEN.0 as u32,
                    "no selection and no site"
                );
                assert!(close.EnumSubCommands().is_err());
                assert_eq!(
                    close.GetCanonicalName().unwrap(),
                    GUID::from_u128(Item::CloseFolder.clsid())
                );
                // A site with no view to ask leaves it hidden.
                let site = close.cast::<IObjectWithSite>().unwrap();
                site.SetSite(&command(clsid::CLASSIC_ROOT)).unwrap();
                assert_eq!(close.GetState(None, true).unwrap(), ECS_HIDDEN.0 as u32);
                site.SetSite(None).unwrap();
            }
        }
        // Off in the settings, it's off on the background too.
        settings()
            .set_multi_string("Hidden", &["close-folder"])
            .unwrap();
        let close = command(Item::CloseFolder.clsid());
        assert_eq!(
            unsafe { close.GetState(&open, true) }.unwrap(),
            ECS_HIDDEN.0 as u32
        );
    }
    assert!(can_unload());
}

/// A click on "Close" asks the app to close the folder: `{item: "close-folder", paths: [folder]}`.
#[test]
fn a_click_on_close_sends_the_folder() {
    let _turn = turn();
    let stub = target_dir().join("examples").join("stub_app.exe");
    assert!(stub.is_file(), "{} isn't built", stub.display());
    settings()
        .set_string("App", stub.to_string_lossy())
        .unwrap();
    {
        let close = command(Item::CloseFolder.clsid());
        let array = items_at(&[open_path("photos-2026")]);
        unsafe { close.Invoke(&array, None) }.unwrap();
    }
    let record = stub_record(&dll().stub_out);
    let request = beezip_menu::JobRequest::parse(record["request"].as_str().unwrap()).unwrap();
    assert_eq!(request.item, Item::CloseFolder);
    assert_eq!(request.paths, [open_path("photos-2026")]);
    assert!(can_unload());
}

/// Waits for the stub's record of a launch.
fn stub_record(dir: &Path) -> serde_json::Value {
    let end = Instant::now() + Duration::from_secs(20);
    while Instant::now() < end {
        let found = std::fs::read_dir(dir)
            .unwrap()
            .filter_map(Result::ok)
            .map(|e| e.path())
            .find(|p| p.extension().is_some_and(|e| e == "json"));
        if let Some(p) = found {
            let text = std::fs::read_to_string(&p).unwrap();
            std::fs::remove_file(&p).unwrap();
            return serde_json::from_str(&text).unwrap();
        }
        std::thread::sleep(Duration::from_millis(50));
    }
    panic!("the stub didn't start");
}

#[test]
fn a_click_writes_the_request_and_starts_the_app() {
    let _turn = turn();
    let stub = target_dir().join("examples").join("stub_app.exe");
    assert!(stub.is_file(), "{} isn't built", stub.display());
    settings()
        .set_string("App", stub.to_string_lossy())
        .unwrap();
    {
        let test = command(Item::Test.clsid());
        let array = items(&["a.zip", "b.7z"]);
        unsafe { test.Invoke(&array, None) }.unwrap();
    }
    let record = stub_record(&dll().stub_out);
    let args = record["args"].as_array().unwrap();
    assert_eq!(args[0], "--job");
    let file = PathBuf::from(args[1].as_str().unwrap());
    assert_eq!(
        file.parent().unwrap(),
        std::env::temp_dir().join("BeeZip").join("jobs")
    );
    assert!(
        !file.exists(),
        "the stub deletes the request, as BeeZip does"
    );
    let request = beezip_menu::JobRequest::parse(record["request"].as_str().unwrap()).unwrap();
    assert_eq!(request.item, Item::Test);
    assert_eq!(request.paths, [path("a.zip"), path("b.7z")]);
    assert!(can_unload());
}
