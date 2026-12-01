//! `archive.update` through the engine, as every front end runs it (docs/M15.md §2), and the
//! M15 arguments the other commands check: `version` only on a `.bhive`, `comment` only on a
//! `.bhive`.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{path::Path, sync::Arc};

use beezip_commands::{CmdError, Engine, ErrorCode, NonInteractive, registry};
use serde_json::{Value, json};

fn run(engine: &Engine, name: &str, args: Value) -> Result<Value, CmdError> {
    engine
        .invoke(name, args, Arc::new(NonInteractive), Arc::new(|_| {}))
        .unwrap()
        .join()
}

fn s(p: &Path) -> String {
    p.display().to_string()
}

/// Every path the archive lists, flat, sorted.
fn paths(engine: &Engine, archive: &Path) -> Vec<String> {
    let out = run(
        engine,
        "archive.list",
        json!({ "archive": s(archive), "flat": true }),
    )
    .unwrap();
    let mut p: Vec<String> = out["entries"]
        .as_array()
        .unwrap()
        .iter()
        .map(|e| e["path"].as_str().unwrap().trim_end_matches('/').to_owned())
        .collect();
    p.sort();
    p
}

fn src(dir: &Path) -> std::path::PathBuf {
    let src = dir.join("src");
    std::fs::create_dir_all(src.join("docs")).unwrap();
    std::fs::write(src.join("a.txt"), "alpha").unwrap();
    std::fs::write(src.join("docs/b.txt"), "bravo").unwrap();
    std::fs::write(src.join("old.txt"), "old").unwrap();
    src
}

#[test]
fn update_through_the_engine() {
    let dir = tempfile::tempdir().unwrap();
    let engine = Engine::new(registry());
    let src = src(dir.path());
    for ext in ["zip", "bhive", "tar.gz"] {
        let archive = dir.path().join(format!("a.{ext}"));
        run(
            &engine,
            "archive.create",
            json!({ "output": s(&archive), "inputs": [s(&src)] }),
        )
        .unwrap();
        // Listed first, so the cache holds it: the update must make it list again.
        assert!(paths(&engine, &archive).contains(&"src/old.txt".to_owned()));
        std::fs::write(src.join("new.txt"), "new").unwrap();
        std::fs::remove_file(src.join("old.txt")).unwrap();
        std::fs::write(src.join("docs/b.txt"), "bravo, longer").unwrap();

        let args = json!({ "archive": s(&archive), "inputs": [s(&src)], "delete": true });
        let mut dry = args.clone();
        dry["dry_run"] = json!(true);
        let out = run(&engine, "archive.update", dry).unwrap();
        assert_eq!(out["dry_run"], true, "{ext}");
        let plan: Vec<(String, String)> = out["plan"]
            .as_array()
            .unwrap()
            .iter()
            .map(|c| {
                (
                    c["action"].as_str().unwrap().to_owned(),
                    c["path"].as_str().unwrap().to_owned(),
                )
            })
            .collect();
        assert_eq!(
            plan,
            [
                ("replace".to_owned(), "src/docs/b.txt".to_owned()),
                ("add".to_owned(), "src/new.txt".to_owned()),
                ("remove".to_owned(), "src/old.txt".to_owned()),
            ],
            "{ext}"
        );
        assert_eq!(out["unchanged"], 1, "{ext}");

        let out = run(&engine, "archive.update", args.clone()).unwrap();
        assert_eq!(out["dry_run"], false, "{ext}");
        assert_eq!(
            (&out["added"], &out["replaced"], &out["removed"]),
            (&json!(1), &json!(1), &json!(1)),
            "{ext}"
        );
        assert_eq!(out["plan"].as_array().unwrap().len(), 3, "{ext}");
        let listed = paths(&engine, &archive);
        assert!(listed.contains(&"src/new.txt".to_owned()), "{ext}");
        assert!(!listed.contains(&"src/old.txt".to_owned()), "{ext}");

        let out = run(&engine, "archive.update", args).unwrap();
        assert_eq!(out["plan"], json!([]), "{ext}");
        assert_eq!(out["unchanged"], 3, "{ext}");

        // As it was, for the next format.
        std::fs::write(src.join("old.txt"), "old").unwrap();
        std::fs::remove_file(src.join("new.txt")).unwrap();
        std::fs::write(src.join("docs/b.txt"), "bravo").unwrap();
    }
}

#[test]
fn update_checks_its_arguments() {
    let dir = tempfile::tempdir().unwrap();
    let engine = Engine::new(registry());
    let src = src(dir.path());
    let zip = dir.path().join("a.zip");
    run(
        &engine,
        "archive.create",
        json!({ "output": s(&zip), "inputs": [s(&src)] }),
    )
    .unwrap();
    let before = std::fs::read(&zip).unwrap();
    for (extra, what) in [
        (
            json!({ "unencrypted": true, "password": "pw" }),
            "unencrypted",
        ),
        (json!({ "comment": "nightly" }), "comment"),
        (json!({ "level": "fast" }), "level of a .bhive"),
        (json!({ "compare": "bytes" }), "unknown variant"),
    ] {
        let mut args = json!({ "archive": s(&zip), "inputs": [s(&src)] });
        for (k, v) in extra.as_object().unwrap() {
            args[k] = v.clone();
        }
        let err = run(&engine, "archive.update", args).unwrap_err();
        assert_eq!(err.code, ErrorCode::InvalidArgs, "{what}: {}", err.message);
        assert!(err.message.contains(what), "{what}: {}", err.message);
    }
    assert_eq!(std::fs::read(&zip).unwrap(), before);
}

/// `version` opens an earlier version of a `.bhive` (docs/M15.md §5): any other archive refuses
/// it, and a `.bhive` written once has version 1 alone.
#[test]
fn version_is_for_a_bhive() {
    let dir = tempfile::tempdir().unwrap();
    let engine = Engine::new(registry());
    let src = src(dir.path());
    let zip = dir.path().join("a.zip");
    let bhive = dir.path().join("a.bhive");
    for a in [&zip, &bhive] {
        run(
            &engine,
            "archive.create",
            json!({ "output": s(a), "inputs": [s(&src)] }),
        )
        .unwrap();
    }
    let out = dir.path().join("out");
    let converted = dir.path().join("converted.tar");
    let calls = |archive: &Path, version: u32| {
        let a = s(archive);
        [
            ("archive.list", json!({ "archive": a, "version": version })),
            ("archive.info", json!({ "archive": a, "version": version })),
            ("archive.test", json!({ "archive": a, "version": version })),
            (
                "archive.verify",
                json!({ "archive": a, "version": version }),
            ),
            (
                "archive.extract",
                json!({ "archive": a, "version": version, "dest": s(&out), "overwrite": "always" }),
            ),
            (
                "entry.read",
                json!({ "archive": a, "version": version, "entry": "src/a.txt" }),
            ),
            (
                "entry.open",
                json!({ "archive": a, "version": version, "entry": "src/a.txt", "launch": false }),
            ),
            (
                "archive.convert",
                json!({ "archive": a, "version": version, "output": s(&converted), "overwrite": true }),
            ),
        ]
    };
    for (name, args) in calls(&zip, 1) {
        let err = run(&engine, name, args).unwrap_err();
        assert_eq!(err.code, ErrorCode::InvalidArgs, "{name}: {}", err.message);
        assert!(err.message.contains(".bhive"), "{name}: {}", err.message);
    }
    for (name, args) in calls(&bhive, 1) {
        let r = run(&engine, name, args);
        // verify fails a .bhive that isn't signed, with its own code; it opened it all the same.
        if name == "archive.verify" {
            let err = r.unwrap_err();
            assert_ne!(err.code, ErrorCode::InvalidArgs, "{name}: {}", err.message);
        } else {
            r.unwrap_or_else(|e| panic!("{name}: {e:?}"));
        }
    }
    for (name, args) in calls(&bhive, 2) {
        let err = run(&engine, name, args).unwrap_err();
        assert_eq!(err.code, ErrorCode::InvalidArgs, "{name}: {}", err.message);
        assert!(err.message.contains("version 2"), "{name}: {}", err.message);
    }
    assert_eq!(std::fs::read(out.join("src/a.txt")).unwrap(), b"alpha");
    assert!(converted.exists());
}

/// `comment` is a `.bhive`'s (docs/bhive.md §6.2): create, add and update refuse it for any
/// other archive, before writing anything.
#[test]
fn comment_is_for_a_bhive() {
    let dir = tempfile::tempdir().unwrap();
    let engine = Engine::new(registry());
    let src = src(dir.path());
    let zip = dir.path().join("a.zip");
    let err = run(
        &engine,
        "archive.create",
        json!({ "output": s(&zip), "inputs": [s(&src)], "comment": "hi" }),
    )
    .unwrap_err();
    assert_eq!(err.code, ErrorCode::InvalidArgs, "{}", err.message);
    assert!(err.message.contains("comment"), "{}", err.message);
    assert!(!zip.exists());

    run(
        &engine,
        "archive.create",
        json!({ "output": s(&zip), "inputs": [s(&src)] }),
    )
    .unwrap();
    let before = std::fs::read(&zip).unwrap();
    let new = dir.path().join("new.txt");
    std::fs::write(&new, "new").unwrap();
    for name in ["archive.add", "archive.update"] {
        let err = run(
            &engine,
            name,
            json!({ "archive": s(&zip), "inputs": [s(&new)], "comment": "hi" }),
        )
        .unwrap_err();
        assert_eq!(err.code, ErrorCode::InvalidArgs, "{name}: {}", err.message);
        assert!(err.message.contains("comment"), "{name}: {}", err.message);
    }
    assert_eq!(std::fs::read(&zip).unwrap(), before);

    // A .bhive takes one.
    let bhive = dir.path().join("a.bhive");
    run(
        &engine,
        "archive.create",
        json!({ "output": s(&bhive), "inputs": [s(&src)], "comment": "hi" }),
    )
    .unwrap();
    for name in ["archive.add", "archive.update"] {
        run(
            &engine,
            name,
            json!({ "archive": s(&bhive), "inputs": [s(&new)], "comment": "" }),
        )
        .unwrap_or_else(|e| panic!("{name}: {e:?}"));
    }
}
