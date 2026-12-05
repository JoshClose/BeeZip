#![allow(clippy::unwrap_used)]

use std::path::PathBuf;

use proptest::prelude::*;

use crate::{
    Entry, Item, JobRequest, REQUEST_VERSION, Selected, Settings, TITLE_MAX, add_name,
    archive_stem, file_name, is_archive, is_open_folder, menu, title, volume_key,
};

fn items(entries: &[Entry]) -> Vec<&'static str> {
    entries.iter().map(|e| e.item.id()).collect()
}

fn titles(entries: &[Entry]) -> Vec<&str> {
    entries.iter().map(|e| e.title.as_str()).collect()
}

const ADD: [&str; 5] = [
    "add-zip",
    "add-bhive",
    "add-7z",
    "add-tar-zst",
    "compress-to",
];
const ALL: [&str; 11] = [
    "open",
    "open-folder",
    "extract-here",
    "extract-folder",
    "extract-to",
    "test",
    "add-zip",
    "add-bhive",
    "add-7z",
    "add-tar-zst",
    "compress-to",
];

#[test]
fn one_archive_gets_everything() {
    let m = menu(
        &[Selected::file(r"C:\Users\me\Downloads\photos.tar.zst")],
        &Settings::default(),
    );
    assert_eq!(items(&m), ALL);
    assert_eq!(
        titles(&m),
        [
            "Open with BeeZip",
            "Open as folder",
            "Extract here",
            r#"Extract to "photos\""#,
            "Extract to…",
            "Test archive",
            r#"Add to "photos.zip""#,
            r#"Add to "photos.bhive""#,
            r#"Add to "photos.7z""#,
            r#"Add to "photos.tar.zst""#,
            "Compress to…",
        ]
    );
    let separators: Vec<bool> = m.iter().map(|e| e.separator_before).collect();
    assert_eq!(
        separators,
        [
            false, false, false, false, false, false, true, false, false, false, false
        ]
    );
}

#[test]
fn several_archives_get_each_and_no_dialog() {
    let m = menu(
        &[Selected::file(r"C:\x\a.zip"), Selected::file(r"C:\x\b.7z")],
        &Settings::default(),
    );
    assert_eq!(
        items(&m),
        [
            "open",
            "open-folder",
            "extract-here",
            "extract-folder",
            "test",
            "add-zip",
            "add-bhive",
            "add-7z",
            "add-tar-zst",
            "compress-to"
        ]
    );
    assert_eq!(m[1].title, "Open as folders");
    assert_eq!(m[3].title, "Extract each to its own folder");
    assert_eq!(m[4].title, "Test archives");
    assert_eq!(m[5].title, r#"Add to "x.zip""#);
}

#[test]
fn a_volume_set_counts_once() {
    for set in [
        [r"C:\x\a.7z.001", r"C:\x\a.7z.002"],
        [r"C:\x\a.part1.rar", r"C:\x\a.part2.rar"],
        [r"C:\x\a.rar", r"C:\x\a.r00"],
    ] {
        let sel: Vec<Selected> = set.iter().map(|p| Selected::file(*p)).collect();
        let m = menu(&sel, &Settings::default());
        assert!(items(&m).contains(&"extract-to"), "{set:?}: {m:?}");
        assert_eq!(m[1].title, "Open as folder", "{set:?}");
        assert_eq!(m[3].title, r#"Extract to "a\""#, "{set:?}");
        assert_eq!(m[5].title, "Test archive", "{set:?}");
    }
    // The same name in two folders is two archives (search results span folders).
    let m = menu(
        &[Selected::file(r"C:\x\a.zip"), Selected::file(r"C:\y\a.zip")],
        &Settings::default(),
    );
    assert!(!items(&m).contains(&"extract-to"));
}

#[test]
fn files_and_folders_get_the_add_items() {
    let one_file = menu(&[Selected::file(r"C:\x\notes.txt")], &Settings::default());
    assert_eq!(items(&one_file), ADD);
    assert_eq!(one_file[0].title, r#"Add to "notes.zip""#);
    assert!(!one_file[0].separator_before, "no archive items above it");

    let folder = menu(&[Selected::folder(r"C:\x\my.photos")], &Settings::default());
    assert_eq!(items(&folder), ADD);
    assert_eq!(folder[0].title, r#"Add to "my.photos.zip""#);

    // A folder named like an archive is still a folder.
    let named = menu(&[Selected::folder(r"C:\x\old.zip")], &Settings::default());
    assert_eq!(items(&named), ADD);

    // Mixed: an archive and a file.
    let mixed = menu(
        &[
            Selected::file(r"C:\work\a.zip"),
            Selected::file(r"C:\work\b.txt"),
        ],
        &Settings::default(),
    );
    assert_eq!(items(&mixed), ADD);
    assert_eq!(mixed[0].title, r#"Add to "work.zip""#);
}

#[test]
fn hidden_items_go_and_the_separator_follows() {
    let settings = Settings {
        hidden: vec![Item::Test, Item::AddZip, Item::Open, Item::OpenFolder],
        ..Settings::default()
    };
    let m = menu(&[Selected::file(r"C:\x\a.zip")], &settings);
    assert_eq!(
        items(&m),
        [
            "extract-here",
            "extract-folder",
            "extract-to",
            "add-bhive",
            "add-7z",
            "add-tar-zst",
            "compress-to"
        ]
    );
    assert!(m[3].separator_before);

    let only_adds = Settings {
        hidden: Item::ALL.into_iter().filter(|i| i.for_archives()).collect(),
        ..Settings::default()
    };
    let m = menu(&[Selected::file(r"C:\x\a.zip")], &only_adds);
    assert_eq!(items(&m), ADD);
    assert!(m.iter().all(|e| !e.separator_before));

    let none = Settings {
        hidden: Item::ALL.to_vec(),
        ..Settings::default()
    };
    assert!(menu(&[Selected::file(r"C:\x\a.zip")], &none).is_empty());
}

const OPEN: &str = r"C:\Users\me\AppData\Local\BeeZip\Open";

fn open_roots() -> Settings {
    Settings {
        open_roots: vec![
            OPEN.to_owned(),
            r"C:\Users\me\AppData\Local\Packages\BeeZip_x\LocalCache\Local\BeeZip\Open\".to_owned(),
        ],
        ..Settings::default()
    }
}

/// "Close" is on an open folder, right-clicked in the root or on its background, and nowhere
/// else; the add items stay (docs/M18.md §4).
#[test]
fn an_open_folder_gets_close() {
    let settings = open_roots();
    let m = menu(
        &[Selected::folder(format!(r"{OPEN}\photos-2026"))],
        &settings,
    );
    let mut close_then_adds = vec!["close-folder"];
    close_then_adds.extend(ADD);
    assert_eq!(items(&m), close_then_adds);
    assert_eq!(m[0].title, "Close");
    assert!(!m[0].separator_before && m[1].separator_before);

    // Two open folders, the Store's root too, with the case and separators Explorer may use.
    let two = menu(
        &[
            Selected::folder(format!(r"{}\a (2)\", OPEN.to_uppercase())),
            Selected::folder(
                "c:/users/me/appdata/local/packages/beezip_x/localcache/local/beezip/open/b",
            ),
        ],
        &settings,
    );
    assert_eq!(items(&two)[0], "close-folder");

    for not_open in [
        Selected::folder(format!(r"{OPEN}\.state")),
        Selected::folder(format!(r"{OPEN}\photos (added files)")),
        Selected::folder(format!(r"{OPEN}\photos\sub")),
        Selected::folder(OPEN),
        Selected::file(format!(r"{OPEN}\notes.txt")),
        Selected::folder(r"C:\x\photos"),
    ] {
        let m = menu(std::slice::from_ref(&not_open), &settings);
        assert!(!items(&m).contains(&"close-folder"), "{not_open:?}");
    }
    // Without the roots, or hidden, it never shows.
    let folder = Selected::folder(format!(r"{OPEN}\photos"));
    assert_eq!(
        items(&menu(std::slice::from_ref(&folder), &Settings::default())),
        ADD
    );
    let hidden = Settings {
        hidden: vec![Item::CloseFolder],
        ..open_roots()
    };
    assert_eq!(items(&menu(&[folder], &hidden)), ADD);
    // An open folder and something else: no Close.
    let mixed = menu(
        &[
            Selected::folder(format!(r"{OPEN}\photos")),
            Selected::folder(r"C:\x\y"),
        ],
        &settings,
    );
    assert_eq!(items(&mixed), ADD);
    // An archive in an open folder is an archive.
    let inside = menu(
        &[Selected::file(format!(r"{OPEN}\photos\more.zip"))],
        &settings,
    );
    assert_eq!(items(&inside), ALL);
}

#[test]
fn open_folders_by_name() {
    let roots = [OPEN.to_owned()];
    assert!(is_open_folder(&format!(r"{OPEN}\a"), &roots));
    assert!(is_open_folder(&format!(r"{OPEN}/a/"), &roots));
    assert!(!is_open_folder(&format!(r"{OPEN}\.STATE"), &roots));
    assert!(!is_open_folder(&format!(r"{OPEN}\a (Added Files)"), &roots));
    assert!(!is_open_folder(&format!(r"{OPEN}\"), &roots));
    assert!(!is_open_folder("a", &roots));
    assert!(!is_open_folder(&format!(r"{OPEN}\a"), &[String::new()]));
}

/// The installed copy's root, and the Store copy's two: the plain one, and where Windows keeps
/// it in the package's folder (docs/M18.md S8).
#[test]
fn roots_for_each_copy() {
    let local = r"C:\Users\me\AppData\Local";
    let family = "CloseConsultingInc.BeeZip_x5m1y1n6e4ce4";
    let store_root = format!(r"{local}\Packages\{family}\LocalCache\Local\BeeZip\Open");
    assert_eq!(crate::open_roots(local, None), [OPEN]);
    assert_eq!(crate::open_roots(&format!(r"{local}\"), Some("")), [OPEN]);
    assert_eq!(
        crate::open_roots(local, Some(family)),
        [OPEN.to_owned(), store_root.clone()]
    );
    assert!(crate::open_roots("", Some(family)).is_empty());

    // What each copy's menu offers, by where the folder is.
    let installed = Settings {
        open_roots: crate::open_roots(local, None),
        ..Settings::default()
    };
    let store = Settings {
        open_roots: crate::open_roots(local, Some(family)),
        ..Settings::default()
    };
    let has_close = |path: &str, settings: &Settings| {
        items(&menu(&[Selected::folder(path)], settings)).contains(&"close-folder")
    };
    for (path, by_installed, by_store) in [
        (format!(r"{OPEN}\photos"), true, true),
        (format!(r"{store_root}\photos"), false, true),
        (format!(r"{store_root}\.state"), false, false),
        (format!(r"{OPEN}\photos (added files)"), false, false),
        (format!(r"{store_root}\photos (added files)"), false, false),
        (format!(r"{OPEN}\photos\inner"), false, false),
        (format!(r"{local}\BeeZip\photos"), false, false),
        (r"C:\Users\me\Documents\photos".to_owned(), false, false),
    ] {
        assert_eq!(
            has_close(&path, &installed),
            by_installed,
            "installed: {path}"
        );
        assert_eq!(has_close(&path, &store), by_store, "store: {path}");
    }
    // An archive is an archive wherever it is: Open as folder, never Close.
    let zip = menu(
        &[Selected::file(format!(r"{store_root}\photos\a.zip"))],
        &store,
    );
    assert_eq!(items(&zip), ALL);
    assert_eq!(zip[1].title, "Open as folder");
}

#[test]
fn nothing_without_a_file_system_path() {
    assert!(menu(&[], &Settings::default()).is_empty());
    let phone = Selected {
        path: None,
        folder: false,
    };
    assert!(menu(std::slice::from_ref(&phone), &Settings::default()).is_empty());
    assert!(
        menu(
            &[Selected::file(r"C:\x\a.zip"), phone],
            &Settings::default()
        )
        .is_empty()
    );
}

#[test]
fn archives_by_name() {
    for yes in [
        "a.zip",
        "A.ZIP",
        "a.tar.zst",
        "a.tgz",
        "notes.txt.gz",
        "a.7z",
        "a.7z.001",
        "a.7z.002",
        "big.iso.001",
        "a.part1.rar",
        "a.part12.rar",
        "a.r00",
        "a.r57",
        "a.jar",
        "report.docx",
        "a.epub",
        "a.cbz",
        "a.lz4",
        // M5: the new formats and codecs, `.cab` included (Windows keeps the association; the
        // menu still offers BeeZip's items).
        "a.cab",
        "a.rpm",
        "python3-six_1.17.0-1_all.deb",
        "a.udeb",
        "initrd.cpio.gz",
        "a.ar",
        "a.lzh",
        "A.LHA",
        "a.tar.Z",
        "a.taz",
        "a.tzo",
        "notes.txt.lzo",
    ] {
        assert!(is_archive(yes), "{yes}");
    }
    for no in [
        "notes.txt",
        "zip",
        ".zip",
        "a.000",
        "a.01",
        "a.exe",
        "a.zipx",
        "README",
        // Build files ar reads by content, but BeeZip doesn't claim.
        "libfoo.a",
        "kernel32.lib",
        "",
    ] {
        assert!(!is_archive(no), "{no}");
    }
}

#[test]
fn stems() {
    for (name, stem) in [
        ("a.tar.zst", "a"),
        ("b.zip", "b"),
        ("c.tgz", "c"),
        ("C.TGZ", "C"),
        ("notes.txt.gz", "notes.txt"),
        ("d.e.zip", "d.e"),
        (".zip", ".zip"),
        ("e.tar.zst.002", "e"),
        // A split ISO is an image's set; a split file of anything else keeps its name.
        ("big.iso.001", "big"),
        ("big.img.001", "big.img"),
        ("a.7z.001", "a"),
        ("a.part1.rar", "a"),
        ("a.part01.rar", "a"),
        ("a.r00", "a"),
        ("a.r57", "a"),
        ("a.rar", "a"),
        ("photos.cb7", "photos"),
        ("initrd.cpio.gz", "initrd"),
        ("a.tar.Z", "a"),
        ("a.taz", "a"),
        ("pkg.deb", "pkg"),
        ("drivers.cab", "drivers"),
        ("x.tar.gz.zip", "x"),
        ("", "archive"),
    ] {
        assert_eq!(archive_stem(name), stem, "{name}");
    }
}

#[test]
fn names_and_keys() {
    assert_eq!(file_name(r"C:\a\b.zip"), "b.zip");
    assert_eq!(file_name("/srv/a/b.zip"), "b.zip");
    assert_eq!(file_name(r"C:\a\folder\"), "folder");
    assert_eq!(file_name(r"C:\"), "");
    assert_eq!(file_name("b.zip"), "b.zip");
    assert_eq!(file_name(r"\\server\share\a.7z"), "a.7z");
    assert_eq!(volume_key(r"C:\X\A.7z.001"), volume_key(r"c:\x\a.7z.002"));
    assert_eq!(volume_key(r"C:\x\a.rar"), volume_key(r"C:\x\a.r00"));
    assert_ne!(volume_key(r"C:\x\a.zip"), volume_key(r"C:\y\a.zip"));
    assert_eq!(add_name(&[Selected::folder(r"C:\")]), "archive");
    assert_eq!(
        add_name(&[Selected::file(r"C:\a.txt"), Selected::file(r"C:\b.txt")]),
        "archive",
        "the root of a drive has no name"
    );
    assert_eq!(add_name(&[Selected::file(r"C:\x\.bashrc")]), ".bashrc");
}

#[test]
fn long_names_are_cut() {
    let long = format!(r"C:\x\{}.zip", "a".repeat(80));
    let m = menu(&[Selected::file(&long)], &Settings::default());
    for e in &m {
        assert!(e.title.chars().count() <= TITLE_MAX, "{:?}", e.title);
    }
    assert_eq!(m[3].title, format!(r#"Extract to "{}…\""#, "a".repeat(25)));
    assert!(m[6].title.ends_with("….zip\""), "{}", m[6].title);
    assert!(m[7].title.ends_with("….bhive\""), "{}", m[7].title);
    assert!(m[9].title.ends_with("….tar.zst\""), "{}", m[9].title);
}

#[test]
fn ids_round_trip() {
    for item in Item::ALL {
        assert_eq!(Item::from_id(item.id()), Some(item));
        let json = serde_json::to_string(&item).unwrap();
        assert_eq!(json, format!("\"{}\"", item.id()));
        assert_eq!(serde_json::from_str::<Item>(&json).unwrap(), item);
    }
    assert_eq!(Item::from_id("add7z"), None);
}

#[test]
fn requests_round_trip_and_check_their_version() {
    let req = JobRequest::new(
        Item::ExtractHere,
        vec![
            PathBuf::from(r"C:\Users\me\Downloads\a.zip"),
            PathBuf::from(r"C:\Users\me\Downloads\b.7z"),
        ],
    );
    let json = req.to_json().unwrap();
    assert_eq!(
        json,
        r#"{"version":1,"item":"extract-here","paths":["C:\\Users\\me\\Downloads\\a.zip","C:\\Users\\me\\Downloads\\b.7z"]}"#
    );
    assert_eq!(JobRequest::parse(&json).unwrap(), req);
    assert_eq!(req.version, REQUEST_VERSION);

    let err = JobRequest::parse(r#"{"version":2,"item":"test","paths":[]}"#).unwrap_err();
    assert!(err.contains("version 2"), "{err}");
    let err = JobRequest::parse(r#"{"item":"test","paths":[]}"#).unwrap_err();
    assert!(err.contains("no version"), "{err}");
    // The menu's open and close for folders (docs/M18.md §4).
    for (item, id) in [
        (Item::OpenFolder, "open-folder"),
        (Item::CloseFolder, "close-folder"),
    ] {
        let json = JobRequest::new(item, vec![PathBuf::from(r"C:\x")])
            .to_json()
            .unwrap();
        assert!(json.contains(&format!(r#""item":"{id}""#)), "{json}");
        assert_eq!(JobRequest::parse(&json).unwrap().item, item);
    }
    let err = JobRequest::parse(r#"{"version":1,"item":"explode","paths":[]}"#).unwrap_err();
    assert!(err.contains("isn't a job request"), "{err}");
    let err = JobRequest::parse(r#"{"version":1,"item":"test","paths":[],"x":1}"#).unwrap_err();
    assert!(err.contains("isn't a job request"), "{err}");
    assert!(JobRequest::parse("[").unwrap_err().contains("isn't JSON"));
}

#[test]
fn a_title_without_a_selection_is_still_a_title() {
    assert_eq!(
        title(Item::ExtractFolder, &[], ""),
        "Extract each to its own folder"
    );
    assert_eq!(title(Item::AddZip, &[], ""), r#"Add to "archive.zip""#);
    assert_eq!(title(Item::OpenFolder, &[], "en"), "Open as folder");
    assert_eq!(title(Item::CloseFolder, &[], "en"), "Close");
}

/// The titles come from `shell.ftl` in the menu's language (docs/M19.md §4). The
/// pseudo-language shows which words are BeeZip's, and that a long name still keeps its
/// extension and fits.
#[test]
fn titles_are_in_the_menus_language() {
    let pseudo = Settings {
        language: beezip_i18n::PSEUDO.to_owned(),
        ..Settings::default()
    };
    let m = menu(&[Selected::file(r"C:\x\a.zip")], &pseudo);
    assert_eq!(m[0].title, "[Öþéñ ŵîţĥ ƁééŽîþ·······]");
    let ex = m.iter().find(|e| e.item == Item::ExtractFolder).unwrap();
    assert_eq!(ex.title, r#"[Éẋţŕáçţ ţö "a\"······]"#);
    let long = format!(r"C:\x\{}.zip", "n".repeat(80));
    let m = menu(&[Selected::file(long)], &pseudo);
    for e in &m {
        assert!(e.title.chars().count() <= TITLE_MAX, "{}", e.title);
    }
    let add = m.iter().find(|e| e.item == Item::Add7z).unwrap();
    assert!(add.title.contains("….7z\""), "{}", add.title);
    assert!(add.title.chars().count() > TITLE_MAX - 3, "{}", add.title);
    // A language BeeZip doesn't have is English.
    assert_eq!(title(Item::Test, &[], "xx"), "Test archive");
    assert_eq!(
        title(
            Item::Test,
            &[Selected::file("a.zip"), Selected::file("b.7z")],
            "en"
        ),
        "Test archives"
    );
}

fn name() -> impl Strategy<Value = String> {
    let ext = prop_oneof![
        Just(String::new()),
        Just(".zip".to_owned()),
        Just(".tar.zst".to_owned()),
        Just(".7z.001".to_owned()),
        Just(".part3.rar".to_owned()),
        Just(".r01".to_owned()),
        "\\.[a-z0-9]{1,4}",
    ];
    ("\\PC{0,60}", ext).prop_map(|(stem, ext)| format!("{stem}{ext}"))
}

proptest! {
    #[test]
    fn menus_never_panic_and_titles_fit(
        names in prop::collection::vec((name(), any::<bool>(), any::<bool>()), 0..6),
        hidden in prop::collection::vec(0usize..12, 0..4),
        in_root in any::<bool>(),
        pseudo in any::<bool>(),
    ) {
        let selection: Vec<Selected> = names
            .iter()
            .map(|(n, folder, reachable)| Selected {
                path: reachable.then(|| format!(r"C:\dir\{n}")),
                folder: *folder,
            })
            .collect();
        let settings = Settings {
            hidden: hidden.iter().map(|i| Item::ALL[*i]).collect(),
            open_roots: if in_root { vec![r"C:\dir".to_owned()] } else { Vec::new() },
            language: if pseudo { beezip_i18n::PSEUDO.to_owned() } else { String::new() },
        };
        // English fits; the pseudo-language's own words can go past, but its names are cut.
        let most = if pseudo { 2 * TITLE_MAX } else { TITLE_MAX };
        let entries = menu(&selection, &settings);
        for e in &entries {
            prop_assert!(e.title.chars().count() <= most, "{:?}", e.title);
            prop_assert!(!settings.hidden.contains(&e.item));
        }
        prop_assert!(entries.iter().filter(|e| e.separator_before).count() <= 1);
        for item in Item::ALL {
            prop_assert!(title(item, &selection, &settings.language).chars().count() <= most);
        }
    }

    #[test]
    fn stems_never_panic_or_grow(n in name()) {
        let stem = archive_stem(&n);
        prop_assert!(!stem.is_empty());
        // `.tgz` becomes `.tar` before going, so a stem is never longer than its name.
        prop_assert!(stem.len() <= n.len().max("archive".len()), "{n:?} -> {stem:?}");
        let _ = is_archive(&n);
        let _ = volume_key(&n);
    }
}
