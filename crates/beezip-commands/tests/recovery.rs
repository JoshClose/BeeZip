//! Recovery data for `.bhive` through the engine (docs/M17.md §5): asked for on create, convert
//! and compact or from `[bhive] recovery_data`, refused for other formats, added by
//! `archive.recovery_data`, shown by `archive.info`, checked by `archive.test` and used by
//! `archive.repair`.

#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    path::{Path, PathBuf},
    sync::Arc,
};

use beezip_commands::{
    CmdError, Engine, EngineOptions, ErrorCode, NonInteractive, Policy, registry,
};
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

/// A folder of a few files, one of them too noisy to compress.
fn tree(dir: &Path) -> PathBuf {
    let src = dir.join("src");
    std::fs::create_dir_all(src.join("docs")).unwrap();
    std::fs::write(
        src.join("a.txt"),
        "bees make honey in the hive\n".repeat(4000),
    )
    .unwrap();
    std::fs::write(src.join("docs/b.txt"), "bravo").unwrap();
    let noise: Vec<u8> = (0..200_000u32)
        .map(|i| (i.wrapping_mul(2_654_435_761) >> 11) as u8)
        .collect();
    std::fs::write(src.join("noise.bin"), noise).unwrap();
    src
}

/// An amount is a .bhive's alone, `off` suits every format, and one that isn't an amount is
/// refused before anything is written.
#[test]
fn amounts_are_checked_before_anything_is_written() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let zip = dir.path().join("a.zip");
    let e = run(
        "archive.create",
        json!({ "output": s(&zip), "inputs": [s(&src)], "recovery_data": "3%" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs);
    assert_eq!(
        e.message,
        "`recovery_data` is for a .bhive; a zip can't hold it"
    );
    assert!(!zip.exists());
    run(
        "archive.create",
        json!({ "output": s(&zip), "inputs": [s(&src)], "recovery_data": "off" }),
    )
    .unwrap();

    let bhive = dir.path().join("a.bhive");
    for (amount, says) in [
        ("lots", "isn't an amount of recovery data"),
        ("51%", "at most 50%"),
        ("0.001%", "isn't an amount"),
    ] {
        let e = run(
            "archive.create",
            json!({ "output": s(&bhive), "inputs": [s(&src)], "recovery_data": amount }),
        )
        .unwrap_err();
        assert_eq!(e.code, ErrorCode::InvalidArgs, "{amount}");
        assert!(e.message.contains(says), "{amount}: {}", e.message);
        assert!(!bhive.exists());
    }
    let tar = dir.path().join("b.tar.zst");
    let e = run(
        "archive.convert",
        json!({ "archive": s(&zip), "output": s(&tar), "recovery_data": "50MiB" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs);
    assert!(e.message.contains("is for a .bhive"), "{}", e.message);
    let e = run(
        "archive.compact",
        json!({ "archive": s(&zip), "recovery_data": "nope" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs);
}

/// `archive.recovery_data` takes an amount, and a .bhive: `off` says how to take it out, and
/// another format how to make a .bhive that has some.
#[test]
fn adding_recovery_data_needs_a_bhive_and_an_amount() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let zip = dir.path().join("my a.zip");
    run(
        "archive.create",
        json!({ "output": s(&zip), "inputs": [s(&src)] }),
    )
    .unwrap();
    let before = std::fs::read(&zip).unwrap();
    let e = run(
        "archive.recovery_data",
        json!({ "archive": s(&zip), "amount": "3%" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs);
    assert!(
        e.message.contains("only a .bhive holds recovery data"),
        "{}",
        e.message
    );
    assert!(
        e.message.contains("--recovery-data 3%`") && e.message.contains("my a.bhive\""),
        "{}",
        e.message
    );
    assert_eq!(std::fs::read(&zip).unwrap(), before);

    let bhive = dir.path().join("a.bhive");
    run(
        "archive.create",
        json!({ "output": s(&bhive), "inputs": [s(&src)] }),
    )
    .unwrap();
    for (amount, says) in [
        ("off", "compacting the archive without it"),
        ("lots", "isn't an amount"),
    ] {
        let e = run(
            "archive.recovery_data",
            json!({ "archive": s(&bhive), "amount": amount }),
        )
        .unwrap_err();
        assert_eq!(e.code, ErrorCode::InvalidArgs, "{amount}");
        assert!(e.message.contains(says), "{amount}: {}", e.message);
    }
    let e = run(
        "archive.recovery_data",
        json!({ "archive": s(&dir.path().join("missing.bhive")), "amount": "3%" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::NotFound, "{e:?}");
}

/// Without recovery data, a .bhive's outputs leave it out, and repair says it has none to mend
/// with.
#[test]
fn an_archive_without_recovery_data() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let bhive = dir.path().join("a.bhive");
    run(
        "archive.create",
        json!({ "output": s(&bhive), "inputs": [s(&src)] }),
    )
    .unwrap();
    let info = run("archive.info", json!({ "archive": s(&bhive) })).unwrap();
    assert!(info.get("recovery_data").is_none(), "{info}");
    let test = run("archive.test", json!({ "archive": s(&bhive) })).unwrap();
    assert!(test.get("recovery_data").is_none(), "{test}");
    let out = run("archive.repair", json!({ "archive": s(&bhive) })).unwrap();
    assert!(out.get("mended").is_none(), "{out}");
    assert!(out.get("recovery_data").is_none(), "{out}");
    assert_eq!(out["bytes_before"], out["bytes_after"]);

    let e = run(
        "archive.repair",
        json!({ "archive": s(&bhive), "to": s(&dir.path().join("b.bhive")), "in_place": true }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs);
    assert!(e.message.contains("give one"), "{}", e.message);

    // Damage in a cell: the error is as it was, with no recovery data to offer.
    let mut bytes = std::fs::read(&bhive).unwrap();
    let at = bytes.len() / 3;
    bytes[at] ^= 0x55;
    std::fs::write(&bhive, &bytes).unwrap();
    let e = run("archive.test", json!({ "archive": s(&bhive) })).unwrap_err();
    assert_eq!(e.code, ErrorCode::Corrupt);
    assert!(!e.message.contains("recovery data"), "{}", e.message);
    assert!(e.details.unwrap().get("recovery_data").is_none());
    let e = run(
        "archive.extract",
        json!({ "archive": s(&bhive), "dest": s(&dir.path().join("out")) }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::Corrupt);
    assert!(!e.message.contains("recovery data"), "{}", e.message);
}

/// Runs `command` with `config` as config.toml.
fn with(config: &str, command: &str, args: Value) -> Result<Value, CmdError> {
    let config: beezip_commands::Config = toml::from_str(config).unwrap();
    Engine::with_options(
        registry(),
        EngineOptions::from_config(Ok(config), Policy::unrestricted()),
    )
    .invoke(command, args, Arc::new(NonInteractive), Arc::new(|_| {}))
    .unwrap()
    .join()
}

/// `[bhive] recovery_data` is a default for new .bhive archives alone: a zip made under it is
/// made as ever.
#[test]
fn the_config_default_is_for_a_bhive() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let zip = dir.path().join("a.zip");
    with(
        "[bhive]\nrecovery_data = \"3%\"\n",
        "archive.create",
        json!({ "output": s(&zip), "inputs": [s(&src)] }),
    )
    .unwrap();
    let e = with(
        "[bhive]\nrecovery_data = \"3%\"\n",
        "archive.recovery_data",
        json!({ "archive": s(&zip), "amount": "3%" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs);
}
