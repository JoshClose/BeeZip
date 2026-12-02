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
use beezip_core::format::bhive::parity;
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
    // xorshift: bytes no compressor shrinks, so the archive is about 200 KB.
    let mut x = 0x9e37_79b9_7f4a_7c15_u64;
    let noise: Vec<u8> = (0..200_000)
        .map(|_| {
            x ^= x << 13;
            x ^= x >> 7;
            x ^= x << 17;
            (x >> 32) as u8
        })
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

fn fixture(path: &str) -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("../../tests/fixtures")
        .join(path)
}

/// Flips a byte at `at` in `path`.
fn damage(path: &Path, at: u64) {
    let mut bytes = std::fs::read(path).unwrap();
    bytes[at as usize] ^= 0x5a;
    std::fs::write(path, &bytes).unwrap();
}

/// A .bhive made with 3 %: `info` shows it, a damaged copy tests as mendable, another command
/// that meets the damage says the archive has recovery data, and `repair` mends it byte for
/// byte, beside it, to another file or in place.
#[test]
fn damage_is_found_and_mended_byte_for_byte() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let archive = dir.path().join("a.bhive");
    run(
        "archive.create",
        json!({ "output": s(&archive), "inputs": [s(&src)], "recovery_data": "3%" }),
    )
    .unwrap();
    let whole = std::fs::read(&archive).unwrap();
    let info = run("archive.info", json!({ "archive": s(&archive) })).unwrap();
    let r = &info["recovery_data"];
    assert_eq!(r["amount"], "3%", "{info}");
    assert_eq!(r["parts"], 1);
    assert_eq!(r["uncovered"], 0);
    // A small archive gets the 64 KiB floor, in the most blocks BeeZip writes.
    assert_eq!(r["places"], 128, "{info}");
    assert_eq!(r["run"], 64 * 1024, "{info}");
    let test = run("archive.test", json!({ "archive": s(&archive) })).unwrap();
    assert_eq!(test["recovery_data"]["damaged"], false, "{test}");

    let copy = dir.path().join("b.bhive");
    std::fs::copy(&archive, &copy).unwrap();
    damage(&copy, whole.len() as u64 / 3);
    let e = run("archive.test", json!({ "archive": s(&copy) })).unwrap_err();
    assert_eq!(e.code, ErrorCode::Corrupt);
    assert!(
        e.message.ends_with(&format!(
            ", and the recovery data can mend it: `beezip repair {}`",
            s(&copy)
        )),
        "{}",
        e.message
    );
    let details = e.details.unwrap();
    assert_eq!(details["recovery_data"]["damaged"], true, "{details}");
    assert_eq!(details["recovery_data"]["mendable"], true, "{details}");
    assert_eq!(details["recovery_data"]["blocks"], 1, "{details}");
    assert!(details["errors_total"].as_u64().unwrap() >= 1);
    let e = run(
        "archive.extract",
        json!({ "archive": s(&copy), "dest": s(&dir.path().join("out")) }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::Corrupt);
    assert!(
        e.message
            .contains("The archive has recovery data, which may mend it: `beezip repair"),
        "{}",
        e.message
    );
    assert_eq!(e.details.unwrap()["recovery_data_info"]["amount"], "3%");

    let out = run("archive.repair", json!({ "archive": s(&copy) })).unwrap();
    let mended = dir.path().join("b (repaired).bhive");
    assert_eq!(out["mended"]["out"], s(&mended), "{out}");
    assert_eq!(out["mended"]["blocks"], 1, "{out}");
    assert_eq!(out["mended"]["unmendable_parts"], 0);
    assert_eq!(out["recovery_data"]["damaged"], true);
    assert_eq!(out["bytes_before"], out["bytes_after"]);
    assert_eq!(out["version"], 1);
    assert!(std::fs::read(&mended).unwrap() == whole);
    assert!(
        std::fs::read(&copy).unwrap() != whole,
        "the damaged one is left"
    );

    let to = dir.path().join("c.bhive");
    let out = run(
        "archive.repair",
        json!({ "archive": s(&copy), "to": s(&to) }),
    )
    .unwrap();
    assert_eq!(out["mended"]["out"], s(&to));
    assert!(std::fs::read(&to).unwrap() == whole);
    let e = run(
        "archive.repair",
        json!({ "archive": s(&copy), "to": s(&to) }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::Conflict, "{e:?}");
    let out = run(
        "archive.repair",
        json!({ "archive": s(&copy), "in_place": true }),
    )
    .unwrap();
    assert_eq!(out["mended"]["out"], s(&copy));
    assert!(std::fs::read(&copy).unwrap() == whole);
    let out = run("archive.repair", json!({ "archive": s(&copy) })).unwrap();
    assert!(out.get("mended").is_none(), "{out}");
    assert_eq!(out["recovery_data"]["damaged"], false);
    run("archive.test", json!({ "archive": s(&copy) })).unwrap();
}

/// Damage only in the recovery data itself passes `test`, which says so, and `repair` mends it.
#[test]
fn damage_no_entry_uses_passes_with_a_warning() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let archive = dir.path().join("a.bhive");
    run(
        "archive.create",
        json!({ "output": s(&archive), "inputs": [s(&src)], "recovery_data": "5%" }),
    )
    .unwrap();
    let whole = std::fs::read(&archive).unwrap();
    let found = parity::find(&archive).unwrap().unwrap();
    let part = &found.parts[0];
    damage(&archive, part.offset + part.len / 2);
    let test = run("archive.test", json!({ "archive": s(&archive) })).unwrap();
    let c = &test["recovery_data"];
    assert_eq!(c["damaged"], true, "{test}");
    assert_eq!(c["mendable"], true);
    assert_eq!(c["bytes"], 0, "{test}");
    let out = run(
        "archive.repair",
        json!({ "archive": s(&archive), "in_place": true }),
    )
    .unwrap();
    assert_eq!(out["mended"]["blocks"], 0, "{out}");
    assert_eq!(out["mended"]["recovery_blocks"], 1, "{out}");
    assert!(std::fs::read(&archive).unwrap() == whole);
}

/// More damage than the recovery data mends: `test` says so, and `repair` writes nothing, nor
/// is recovery data added over it.
#[test]
fn too_much_damage_is_left_alone() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let archive = dir.path().join("a.bhive");
    run(
        "archive.create",
        json!({ "output": s(&archive), "inputs": [s(&src)], "recovery_data": "1%" }),
    )
    .unwrap();
    let found = parity::find(&archive).unwrap().unwrap();
    let part = &found.parts[0];
    let b = u64::from(part.shape.block_size);
    // A byte in each of more blocks than there are recovery blocks, all before the block.
    let places = u64::from(part.places()) + 8;
    assert!(places * b < part.offset, "{part:?}");
    let mut bytes = std::fs::read(&archive).unwrap();
    for i in 0..places {
        bytes[(i * b + b / 2) as usize] ^= 0x5a;
    }
    std::fs::write(&archive, &bytes).unwrap();
    let e = run("archive.test", json!({ "archive": s(&archive) })).unwrap_err();
    assert_eq!(e.code, ErrorCode::Corrupt);
    assert!(e.message.contains("so it can't mend it"), "{}", e.message);
    assert_eq!(e.details.unwrap()["recovery_data"]["mendable"], false);
    let e = run("archive.repair", json!({ "archive": s(&archive) })).unwrap_err();
    assert_eq!(e.code, ErrorCode::Corrupt);
    assert!(e.message.contains("Nothing was written"), "{}", e.message);
    assert!(!dir.path().join("a (repaired).bhive").exists());
    assert_eq!(std::fs::read(&archive).unwrap(), bytes);
    let e = run(
        "archive.recovery_data",
        json!({ "archive": s(&archive), "amount": "10%" }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::Corrupt);
    assert!(e.message.contains("repair it before"), "{}", e.message);
    assert_eq!(std::fs::read(&archive).unwrap(), bytes);
}

/// `archive.recovery_data` adds recovery data to a plain archive, and to an encrypted one
/// without its password; repair then mends either, the encrypted one without its password too.
#[test]
fn recovery_data_added_later() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let plain = dir.path().join("plain.bhive");
    run(
        "archive.create",
        json!({ "output": s(&plain), "inputs": [s(&src)] }),
    )
    .unwrap();
    let sealed = dir.path().join("sealed.bhive");
    std::fs::copy(fixture("bhive-m14/spec-sealed.bhive"), &sealed).unwrap();
    for archive in [&plain, &sealed] {
        let before = std::fs::metadata(archive).unwrap().len();
        let out = run(
            "archive.recovery_data",
            json!({ "archive": s(archive), "amount": "3%" }),
        )
        .unwrap();
        assert_eq!(out["bytes_before"], before, "{out}");
        assert!(out["bytes_after"].as_u64().unwrap() > before, "{out}");
        assert_eq!(out["recovery_data"]["amount"], "3%", "{out}");
        assert_eq!(out["recovery_data"]["uncovered"], 0, "{out}");
        let whole = std::fs::read(archive).unwrap();
        damage(archive, before / 3);
        let out = run(
            "archive.repair",
            json!({ "archive": s(archive), "in_place": true }),
        )
        .unwrap();
        assert_eq!(out["mended"]["blocks"], 1, "{out}");
        assert!(std::fs::read(archive).unwrap() == whole, "{out}");
    }
    // The encrypted one was mended without being opened; it opens as before.
    let test = run(
        "archive.test",
        json!({ "archive": s(&sealed), "password": "honey" }),
    )
    .unwrap();
    assert_eq!(test["recovery_data"]["damaged"], false, "{test}");
    let info = run("archive.info", json!({ "archive": s(&plain) })).unwrap();
    assert_eq!(info["history"]["versions"], 1, "adds no version: {info}");
}

/// An encrypted archive made with recovery data is mended beside it without its password, and
/// an archive an older BeeZip edited says what isn't covered.
#[test]
fn fixtures_of_m17() {
    let dir = tempfile::tempdir().unwrap();
    let sealed = dir.path().join("sealed.bhive");
    std::fs::copy(fixture("bhive-m17/sealed.bhive"), &sealed).unwrap();
    let whole = std::fs::read(&sealed).unwrap();
    damage(&sealed, whole.len() as u64 / 2);
    let out = run("archive.repair", json!({ "archive": s(&sealed) })).unwrap();
    assert_eq!(out["version"], 0, "not opened: {out}");
    let mended = dir.path().join("sealed (repaired).bhive");
    assert!(std::fs::read(&mended).unwrap() == whole);

    let uncovered = fixture("bhive-m17/uncovered.bhive");
    let info = run("archive.info", json!({ "archive": s(&uncovered) })).unwrap();
    assert!(
        info["recovery_data"]["uncovered"].as_u64().unwrap() > 0,
        "{info}"
    );
    let test = run("archive.test", json!({ "archive": s(&uncovered) })).unwrap();
    assert_eq!(test["recovery_data"]["damaged"], false, "{test}");
}

/// The config's amount is used for a new .bhive when none is given, but not for one split into
/// volumes; `off` overrides it, compacting keeps an archive's own, and an amount asked for with
/// volumes is refused before anything is written.
#[test]
fn the_config_gives_new_archives_recovery_data() {
    let dir = tempfile::tempdir().unwrap();
    let src = tree(dir.path());
    let config = "[bhive]\nrecovery_data = \"3%\"\n";
    let recovery = |archive: &Path| {
        run("archive.info", json!({ "archive": s(archive) })).unwrap()["recovery_data"].clone()
    };
    let a = dir.path().join("a.bhive");
    with(
        config,
        "archive.create",
        json!({ "output": s(&a), "inputs": [s(&src)] }),
    )
    .unwrap();
    assert_eq!(recovery(&a)["amount"], "3%");
    let b = dir.path().join("b.bhive");
    with(
        config,
        "archive.create",
        json!({ "output": s(&b), "inputs": [s(&src)], "recovery_data": "off" }),
    )
    .unwrap();
    assert!(recovery(&b).is_null());
    let c = dir.path().join("c.bhive");
    with(
        config,
        "archive.convert",
        json!({ "archive": s(&b), "output": s(&c) }),
    )
    .unwrap();
    assert_eq!(recovery(&c)["amount"], "3%");
    with(config, "archive.compact", json!({ "archive": s(&b) })).unwrap();
    assert!(recovery(&b).is_null());
    run(
        "archive.compact",
        json!({ "archive": s(&c), "recovery_data": "off" }),
    )
    .unwrap();
    assert!(recovery(&c).is_null());

    let split = dir.path().join("split.bhive");
    with(
        config,
        "archive.create",
        json!({ "output": s(&split), "inputs": [s(&src)], "volume_size": "100k" }),
    )
    .unwrap();
    let e = run(
        "archive.create",
        json!({
            "output": s(&dir.path().join("split2.bhive")),
            "inputs": [s(&src)],
            "volume_size": "100k",
            "recovery_data": "3%",
        }),
    )
    .unwrap_err();
    assert_eq!(e.code, ErrorCode::InvalidArgs);
    assert!(e.message.contains("in one file"), "{}", e.message);
    let left: Vec<String> = std::fs::read_dir(dir.path())
        .unwrap()
        .filter_map(Result::ok)
        .map(|e| e.file_name().to_string_lossy().into_owned())
        .filter(|n| n.starts_with("split2"))
        .collect();
    assert!(left.is_empty(), "{left:?}");
}
