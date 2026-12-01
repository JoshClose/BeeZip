//! `beezip update` end to end (docs/M15.md §2): what it prints for people, its dry run, its
//! JSON, and its alias.

use std::path::Path;

use assert_cmd::Command;
use predicates::prelude::*;
use serde_json::Value;

fn beezip() -> Command {
    let mut c = Command::new(env!("CARGO_BIN_EXE_beezip"));
    // The developer's own config must not change what the CLI does.
    c.env("BEEZIP_CONFIG", "no-such-beezip-config.toml");
    c
}

fn s(p: &Path) -> String {
    p.display().to_string()
}

#[test]
fn update_from_the_command_line() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    std::fs::create_dir_all(src.join("docs")).unwrap();
    std::fs::write(src.join("a.txt"), "alpha").unwrap();
    std::fs::write(src.join("docs/b.txt"), "bravo").unwrap();
    std::fs::write(src.join("old.txt"), "old").unwrap();
    for ext in ["zip", "7z", "tar.zst", "bhive"] {
        let archive = dir.path().join(format!("a.{ext}"));
        beezip()
            .args(["create", &s(&archive), &s(&src)])
            .assert()
            .success();
        std::fs::write(src.join("new.txt"), "new").unwrap();
        std::fs::remove_file(src.join("old.txt")).unwrap();
        std::fs::write(src.join("docs/b.txt"), "bravo, longer").unwrap();

        // A dry run lists the changes and counts the rest, and writes nothing.
        let before = std::fs::read(&archive).unwrap();
        beezip()
            .args(["update", &s(&archive), &s(&src), "--delete", "--dry-run"])
            .assert()
            .success()
            .stdout(
                predicate::str::contains(format!("Would change a.{ext} (1 file unchanged):"))
                    .and(predicate::str::contains("  replace  src/docs/b.txt"))
                    .and(predicate::str::contains("  add      src/new.txt"))
                    .and(predicate::str::contains("  remove   src/old.txt")),
            );
        assert_eq!(std::fs::read(&archive).unwrap(), before, "{ext}");

        beezip()
            .args(["u", &s(&archive), &s(&src), "--delete"])
            .assert()
            .success()
            .stdout(predicate::str::contains(format!(
                "Added 1 file, replaced 1 entry, removed 1 entry from a.{ext}"
            )))
            .stdout(predicate::str::contains("1 file unchanged"));

        // Up to date: nothing to do, in JSON with every change listed (none).
        let out = beezip()
            .args([
                "update",
                &s(&archive),
                &s(&src),
                "--delete",
                "--output",
                "json",
            ])
            .assert()
            .success()
            .get_output()
            .stdout
            .clone();
        let out: Value = serde_json::from_slice(&out).unwrap();
        assert_eq!(out["unchanged"], 3, "{ext}: {out}");
        assert_eq!(out["plan"], serde_json::json!([]), "{ext}: {out}");
        beezip()
            .args(["update", &s(&archive), &s(&src)])
            .assert()
            .success()
            .stdout(predicate::str::contains(format!(
                "Nothing changed in a.{ext} (3 files unchanged)"
            )));

        // By content, a file changed without its size or time.
        let b = src.join("docs/b.txt");
        let t = std::fs::metadata(&b).unwrap().modified().unwrap();
        std::fs::write(&b, "BRAVO, longer").unwrap();
        std::fs::File::options()
            .write(true)
            .open(&b)
            .unwrap()
            .set_modified(t)
            .unwrap();
        beezip()
            .args(["update", &s(&archive), &s(&src), "--dry-run"])
            .assert()
            .success()
            .stdout(predicate::str::contains(format!(
                "Nothing would change in a.{ext} (3 files unchanged)"
            )));
        beezip()
            .args([
                "update",
                &s(&archive),
                &s(&src),
                "--compare",
                "content",
                "--dry-run",
            ])
            .assert()
            .success()
            .stdout(predicate::str::contains("  replace  src/docs/b.txt"));

        // As it was, for the next format.
        std::fs::write(src.join("old.txt"), "old").unwrap();
        std::fs::remove_file(src.join("new.txt")).unwrap();
        std::fs::write(&b, "bravo").unwrap();
    }
}

#[test]
fn update_refuses_what_it_cant_do() {
    let dir = tempfile::tempdir().unwrap();
    let src = dir.path().join("src");
    std::fs::create_dir_all(&src).unwrap();
    std::fs::write(src.join("a.txt"), "alpha").unwrap();
    let archive = dir.path().join("a.zip");
    beezip()
        .args(["create", &s(&archive), &s(&src)])
        .assert()
        .success();
    beezip()
        .args(["update", &s(&archive)])
        .assert()
        .code(2)
        .stderr(predicate::str::contains("<INPUTS>"));
    beezip()
        .args(["update", &s(&archive), &s(&src), "--comment", "hi"])
        .assert()
        .code(2)
        .stderr(predicate::str::contains("for a .bhive"));
    beezip()
        .args(["list", &s(&archive), "--version", "1"])
        .assert()
        .code(2)
        .stderr(predicate::str::contains("only a .bhive"));
    // An archive BeeZip doesn't change.
    let rar = Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("../../tests/fixtures/thirdparty/rars/ext_time_rar420.rar");
    let copy = dir.path().join("a.rar");
    std::fs::copy(rar, &copy).unwrap();
    beezip()
        .args(["update", &s(&copy), &s(&src)])
        .assert()
        .failure()
        .stderr(predicate::str::contains("never writes"));
}
