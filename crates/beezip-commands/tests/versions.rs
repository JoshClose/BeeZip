//! A `.bhive` edited in place through the engine (docs/M15.md §3, §5): every edit appends a
//! version, `archive.versions` lists them, `version` reads an earlier one, `archive.info` says
//! where the archive stands, `archive.repair` cuts off what an edit cut short left, and
//! `archive.compact` drops the earlier versions.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    path::{Path, PathBuf},
    sync::Arc,
};

use beezip_commands::{CmdError, Engine, ErrorCode, NonInteractive, registry};
use serde_json::{Value, json};

fn run(name: &str, args: Value) -> Result<Value, CmdError> {
    Engine::new(registry())
        .invoke(name, args, Arc::new(NonInteractive), Arc::new(|_| {}))
        .unwrap()
        .join()
}

fn s(p: &Path) -> String {
    p.display().to_string()
}

fn names(archive: &Path, version: Option<u32>) -> Vec<String> {
    let mut args = json!({ "archive": s(archive), "flat": true });
    if let Some(v) = version {
        args["version"] = json!(v);
    }
    let out = run("archive.list", args).unwrap();
    let mut names: Vec<String> = out["entries"]
        .as_array()
        .unwrap()
        .iter()
        .map(|e| e["path"].as_str().unwrap().to_owned())
        .collect();
    names.sort();
    names
}

/// An archive of two files, then an add, a rename and a remove: four versions.
fn four(dir: &Path) -> PathBuf {
    let src = dir.join("src");
    std::fs::create_dir_all(&src).unwrap();
    std::fs::write(src.join("a.txt"), "bees make honey\n".repeat(2000)).unwrap();
    std::fs::write(src.join("b.txt"), "bravo").unwrap();
    let archive = dir.join("a.bhive");
    run(
        "archive.create",
        json!({ "output": s(&archive), "inputs": [s(&src)], "level": "fast" }),
    )
    .unwrap();
    let extra = dir.join("c.txt");
    std::fs::write(&extra, "charlie").unwrap();
    let out = run(
        "archive.add",
        json!({ "archive": s(&archive), "inputs": [s(&extra)], "dir": "src" }),
    )
    .unwrap();
    assert_eq!(out["in_place"], true);
    assert!(out["earlier_bytes"].as_u64().unwrap() > 0, "{out}");
    let out = run(
        "archive.rename",
        json!({ "archive": s(&archive), "from": "src/b.txt", "to": "src/bee.txt" }),
    )
    .unwrap();
    assert_eq!(
        (&out["in_place"], &out["recompressed"]),
        (&json!(true), &json!(0))
    );
    let out = run(
        "archive.remove",
        json!({ "archive": s(&archive), "entries": ["src/a.txt"] }),
    )
    .unwrap();
    assert_eq!(out["in_place"], true);
    archive
}

#[test]
fn versions_are_listed_and_read() {
    let dir = tempfile::tempdir().unwrap();
    let archive = four(dir.path());
    let out = run("archive.versions", json!({ "archive": s(&archive) })).unwrap();
    let versions = out["versions"].as_array().unwrap();
    assert_eq!(versions.len(), 4);
    let entries: Vec<u64> = versions
        .iter()
        .map(|v| v["entries"].as_u64().unwrap())
        .collect();
    assert_eq!(entries, [3, 4, 4, 3]);
    assert!(versions[0]["written"].is_null());
    assert!(versions[3]["written"].as_str().unwrap().ends_with('Z'));
    assert_eq!(versions[3]["current"], true);
    assert_eq!(
        versions[3]["length"].as_u64().unwrap(),
        std::fs::metadata(&archive).unwrap().len()
    );
    assert!(out["earlier_bytes"].as_u64().unwrap() > 0);
    assert!(out.get("cut_short").is_none());

    assert_eq!(names(&archive, Some(1)), ["src", "src/a.txt", "src/b.txt"]);
    assert_eq!(
        names(&archive, Some(3)),
        ["src", "src/a.txt", "src/bee.txt", "src/c.txt"]
    );
    assert_eq!(names(&archive, None), ["src", "src/bee.txt", "src/c.txt"]);
    let info = run(
        "archive.info",
        json!({ "archive": s(&archive), "version": 2 }),
    )
    .unwrap();
    assert_eq!(info["history"]["version"], 2);
    assert_eq!(info["history"]["versions"], 4);
    let e = run(
        "archive.list",
        json!({ "archive": s(&archive), "version": 5 }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs, "{e:?}");
    let test = run(
        "archive.test",
        json!({ "archive": s(&archive), "version": 1 }),
    )
    .unwrap();
    assert_eq!(test["entries"], 3);
    let dest = dir.path().join("v1");
    run(
        "archive.extract",
        json!({ "archive": s(&archive), "dest": s(&dest), "version": 1 }),
    )
    .unwrap();
    assert_eq!(std::fs::read(dest.join("src/b.txt")).unwrap(), b"bravo");
}

#[test]
fn a_cut_short_edit_is_repaired() {
    let dir = tempfile::tempdir().unwrap();
    let archive = four(dir.path());
    let whole = std::fs::read(&archive).unwrap();
    // A fifth version cut short in its index.
    let extra = dir.path().join("d.txt");
    std::fs::write(&extra, "delta").unwrap();
    run(
        "archive.add",
        json!({ "archive": s(&archive), "inputs": [s(&extra)] }),
    )
    .unwrap();
    let five = std::fs::read(&archive).unwrap();
    std::fs::write(&archive, &five[..five.len() - 20]).unwrap();

    let info = run("archive.info", json!({ "archive": s(&archive) })).unwrap();
    let cut = (five.len() - 20 - whole.len()) as u64;
    assert_eq!(info["history"]["cut_short"], cut);
    assert_eq!(info["history"]["versions"], 4);
    assert!(
        info["not_editable"].as_str().unwrap().contains("cut short"),
        "{info}"
    );
    let out = run("archive.versions", json!({ "archive": s(&archive) })).unwrap();
    assert_eq!(out["cut_short"], cut);
    let e = run(
        "archive.rename",
        json!({ "archive": s(&archive), "from": "src/c.txt", "to": "src/see.txt" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::UnsupportedOperation, "{e:?}");

    let out = run("archive.repair", json!({ "archive": s(&archive) })).unwrap();
    assert_eq!(out["version"], 4);
    assert_eq!(out["bytes_after"], whole.len() as u64);
    assert!(std::fs::read(&archive).unwrap() == whole);
    let out = run("archive.repair", json!({ "archive": s(&archive) })).unwrap();
    assert_eq!(out["bytes_before"], out["bytes_after"]);
}

#[test]
fn compacting_keeps_the_versions_asked_for() {
    let dir = tempfile::tempdir().unwrap();
    let archive = four(dir.path());
    let before = std::fs::metadata(&archive).unwrap().len();
    let out = run(
        "archive.compact",
        json!({ "archive": s(&archive), "keep_versions": 2 }),
    )
    .unwrap();
    assert_eq!(out["versions"], 3);
    assert!(out["bytes_after"].as_u64().unwrap() < before);
    assert_eq!(
        names(&archive, Some(1)),
        ["src", "src/a.txt", "src/b.txt", "src/c.txt"]
    );
    assert_eq!(
        names(&archive, Some(2)),
        ["src", "src/a.txt", "src/bee.txt", "src/c.txt"]
    );
    assert_eq!(names(&archive, None), ["src", "src/bee.txt", "src/c.txt"]);
    let out = run("archive.versions", json!({ "archive": s(&archive) })).unwrap();
    let versions = out["versions"].as_array().unwrap();
    assert_eq!(versions.len(), 3);
    // The first kept version keeps when it was written.
    assert!(versions[0]["written"].is_string(), "{out}");
}

#[test]
fn compacting_leaves_one_version() {
    let dir = tempfile::tempdir().unwrap();
    let archive = four(dir.path());
    let before = std::fs::metadata(&archive).unwrap().len();
    let out = run("archive.compact", json!({ "archive": s(&archive) })).unwrap();
    assert_eq!(out["versions"], 1);
    assert_eq!(out["bytes_before"], before);
    assert!(out["bytes_after"].as_u64().unwrap() < before);
    assert_eq!(names(&archive, None), ["src", "src/bee.txt", "src/c.txt"]);
    let info = run("archive.info", json!({ "archive": s(&archive) })).unwrap();
    assert_eq!(info["history"]["versions"], 1);
    assert_eq!(info["history"]["earlier_bytes"], 0);
    let zip = dir.path().join("a.zip");
    run(
        "archive.convert",
        json!({ "archive": s(&archive), "output": s(&zip) }),
    )
    .unwrap();
    for command in ["archive.versions", "archive.compact", "archive.repair"] {
        let e = run(command, json!({ "archive": s(&zip) })).unwrap_err();
        assert_eq!(e.code, ErrorCode::InvalidArgs, "{command}: {e:?}");
    }
}
