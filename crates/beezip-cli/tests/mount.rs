//! Archives opened as folders, for real (docs/M18.md §5): each format mounted through
//! `folder.open`, every file hashed, every refused change tried, a file added, the folder
//! closed; a background process killed and cleaned up after; the extracted copy. Every folder
//! is under its own `BEEZIP_OPEN_ROOT`, never the person's own.
//!
//! They need Windows' Projected File System turned on. Without it they pass without running,
//! unless `BEEZIP_REQUIRE_PROJFS=1` (CI sets it where it can turn ProjFS on) makes that a
//! failure.

#![cfg(windows)]
#![allow(clippy::unwrap_used, clippy::expect_used)]

use std::{
    collections::BTreeMap,
    io::Write,
    path::{Path, PathBuf},
    process::{Command, Stdio},
};

use serde_json::{Value, json};
use sha2::{Digest, Sha256};

const BEEZIP: &str = env!("CARGO_BIN_EXE_beezip");

/// Where the tests' folder roots go: `BEEZIP_TEST_OPEN_PARENT`, else cargo's temporary folder.
fn parent() -> PathBuf {
    std::env::var_os("BEEZIP_TEST_OPEN_PARENT")
        .map_or_else(|| PathBuf::from(env!("CARGO_TARGET_TMPDIR")), PathBuf::from)
}

/// A test's own folder: its sources, archives and folder root.
struct Place {
    dir: tempfile::TempDir,
}

impl Place {
    fn new() -> Self {
        let parent = parent();
        std::fs::create_dir_all(&parent).unwrap();
        Self {
            dir: tempfile::Builder::new()
                .prefix("mount-")
                .tempdir_in(parent)
                .unwrap(),
        }
    }

    fn path(&self) -> &Path {
        self.dir.path()
    }

    fn root(&self) -> PathBuf {
        self.path().join("Open")
    }

    fn beezip(&self) -> Command {
        let mut c = Command::new(BEEZIP);
        c.current_dir(self.path())
            .env("BEEZIP_OPEN_ROOT", self.root())
            .env("BEEZIP_CONFIG", "no-such-beezip-config.toml");
        c
    }

    /// Runs a command, with `stdin` on its stdin; its exit code and its stdout as JSON.
    fn run(&self, args: &[&str], stdin: Option<&str>) -> (i32, Value) {
        let mut c = self.beezip();
        c.args(args)
            .stdin(Stdio::piped())
            .stdout(Stdio::piped())
            .stderr(Stdio::piped());
        let mut child = c.spawn().unwrap();
        {
            let mut input = child.stdin.take().unwrap();
            if let Some(s) = stdin {
                input.write_all(s.as_bytes()).unwrap();
            }
        }
        let out = child.wait_with_output().unwrap();
        let json = serde_json::from_slice(&out.stdout).unwrap_or_else(|_| {
            panic!(
                "{args:?}: not JSON: {}\nstderr: {}",
                String::from_utf8_lossy(&out.stdout),
                String::from_utf8_lossy(&out.stderr)
            )
        });
        (out.status.code().unwrap_or(-1), json)
    }

    fn command(&self, name: &str, input: &Value, stdin: Option<&str>) -> (i32, Value) {
        let mut args = vec!["--output", "json", "run", name, "--json"];
        let text = input.to_string();
        args.push(&text);
        if stdin.is_some() {
            args.push("--password-stdin");
        }
        self.run(&args, stdin)
    }

    fn ok(&self, name: &str, input: Value) -> Value {
        let (code, out) = self.command(name, &input, None);
        assert_eq!(code, 0, "{name} {input}: {out}");
        out
    }
}

/// A test that fails leaves no background process behind: its folders are closed, and what
/// was added deleted, before its folder goes.
impl Drop for Place {
    fn drop(&mut self) {
        let Ok(out) = self
            .beezip()
            .args(["--output", "json", "run", "folder.list"])
            .output()
        else {
            return;
        };
        let list: Value = serde_json::from_slice(&out.stdout).unwrap_or_default();
        for folder in list["folders"].as_array().into_iter().flatten() {
            let _ = self
                .beezip()
                .args(["--output", "json", "run", "folder.close", "--json"])
                .arg(json!({ "folder": folder["name"], "added": "delete" }).to_string())
                .output();
        }
    }
}

/// Skips without ProjFS, unless CI says it must be there.
fn projfs_on(place: &Place) -> bool {
    let status = place.ok("folder.status", json!({}));
    let on = status["projfs"] == "on";
    if !on {
        assert!(
            std::env::var_os("BEEZIP_REQUIRE_PROJFS").is_none_or(|v| v != "1"),
            "BEEZIP_REQUIRE_PROJFS=1, and ProjFS is {status}"
        );
        eprintln!("ProjFS is {status}: skipped");
    }
    on
}

/// The source tree every archive holds.
fn source(dir: &Path) -> PathBuf {
    let src = dir.join("src");
    std::fs::create_dir_all(src.join("sub").join("deeper")).unwrap();
    std::fs::create_dir_all(src.join("empty")).unwrap();
    std::fs::write(src.join("a.txt"), b"hello\n").unwrap();
    std::fs::write(src.join("zero.bin"), b"").unwrap();
    std::fs::write(src.join("sub").join("b.txt"), b"deeper and deeper\n").unwrap();
    std::fs::write(
        src.join("sub").join("deeper").join("ünïcödé.txt"),
        "∑ names\n",
    )
    .unwrap();
    // 3 MiB that doesn't compress, over several of ProjFS's 4 MiB-aligned writes' worth when
    // read with others.
    let mut big = Vec::with_capacity(3 << 20);
    let mut x = 0x9E37_79B9_7F4A_7C15_u64;
    while big.len() < 3 << 20 {
        x ^= x << 13;
        x ^= x >> 7;
        x ^= x << 17;
        big.extend_from_slice(&x.to_le_bytes());
    }
    std::fs::write(src.join("big.bin"), &big).unwrap();
    src
}

/// Every file under `dir`, relative with `/`, and its SHA-256.
fn hashes(dir: &Path) -> BTreeMap<String, String> {
    walkdir::WalkDir::new(dir)
        .into_iter()
        .map(Result::unwrap)
        .filter(|e| e.file_type().is_file())
        .map(|e| {
            let rel = e
                .path()
                .strip_prefix(dir)
                .unwrap()
                .to_string_lossy()
                .replace('\\', "/");
            let data = std::fs::read(e.path()).unwrap();
            let sum: String = Sha256::digest(&data)
                .iter()
                .map(|b| format!("{b:02x}"))
                .collect();
            (rel, sum)
        })
        .collect()
}

fn create(place: &Place, archive: &str, password: Option<&str>) -> PathBuf {
    let mut args = vec!["create", archive, "src", "-q"];
    if password.is_some() {
        args.push("--password-stdin");
    }
    let mut c = place.beezip();
    c.args(&args).stdin(Stdio::piped());
    let mut child = c.spawn().unwrap();
    {
        let mut input = child.stdin.take().unwrap();
        if let Some(p) = password {
            writeln!(input, "{p}").unwrap();
        }
    }
    assert!(child.wait().unwrap().success(), "create {archive}");
    place.path().join(archive)
}

/// Opens `archive` as a folder and checks it, its refusals, an added file and Close.
fn mount_and_check(place: &Place, archive: &Path, password: Option<&str>) {
    let src_hashes = hashes(&place.path().join("src"));
    let line = password.map(|p| format!("{p}\n"));
    let (code, out) = place.command(
        "folder.open",
        &json!({ "archive": archive }),
        line.as_deref(),
    );
    assert_eq!(code, 0, "{}: {out}", archive.display());
    assert_eq!(out["already_open"], false);
    let folder = &out["folder"];
    assert_eq!(folder["mode"], "projfs");
    assert_eq!(
        folder["left_out"],
        json!({ "names": 0, "links": 0, "unsafe_paths": 0 })
    );
    let path = PathBuf::from(folder["path"].as_str().unwrap());
    let name = folder["name"].as_str().unwrap().to_owned();
    assert!(path.starts_with(place.root()), "{}", path.display());

    // Every file, as the archive holds it; empty folders too.
    assert_eq!(
        hashes(&path.join("src")),
        src_hashes,
        "{}",
        archive.display()
    );
    assert!(path.join("src").join("empty").is_dir());

    // Open again: the same folder.
    let again = place.ok("folder.open", json!({ "archive": archive }));
    assert_eq!(again["already_open"], true);
    assert_eq!(again["folder"]["name"], name.as_str());

    // The archive's files can't be deleted or linked, nor its folders renamed or deleted.
    // (Saving is let through: `saving_a_file_of_the_archive_makes_it_the_persons`.)
    let a = path.join("src").join("a.txt");
    assert!(std::fs::remove_file(&a).is_err(), "delete");
    assert!(
        std::fs::hard_link(&a, path.join("src").join("link.txt")).is_err(),
        "hard link"
    );
    assert!(
        std::fs::rename(path.join("src").join("sub"), path.join("src").join("sub2")).is_err(),
        "folder rename"
    );
    assert!(std::fs::remove_dir_all(path.join("src").join("sub")).is_err());
    assert_eq!(std::fs::read(&a).unwrap(), b"hello\n");
    // Nor can the archive itself, while its folder is open.
    assert!(
        std::fs::OpenOptions::new()
            .append(true)
            .open(archive)
            .is_err(),
        "the archive is held without write sharing"
    );
    let (code, _) = place.run(
        &[
            "--output",
            "json",
            "rename",
            archive.to_str().unwrap(),
            "src/a.txt",
            "src/z.txt",
        ],
        None,
    );
    assert_eq!(code, 10, "BeeZip's own edit refuses with Conflict");

    // A file of the person's own: it can be made, changed and renamed.
    let mine = path.join("src").join("mine.txt");
    std::fs::write(&mine, b"mine").unwrap();
    std::fs::write(&mine, b"mine, changed").unwrap();
    std::fs::create_dir(path.join("notes")).unwrap();
    std::fs::write(path.join("notes").join("n.txt"), b"n").unwrap();
    std::fs::rename(
        path.join("notes").join("n.txt"),
        path.join("notes").join("m.txt"),
    )
    .unwrap();
    // The state file follows within a second or two.
    let mut added = Value::Null;
    for _ in 0..50 {
        let list = place.ok("folder.list", json!({ "added": true }));
        added = list["folders"]
            .as_array()
            .unwrap()
            .iter()
            .find(|f| f["name"] == name.as_str())
            .map(|f| f["added"].clone())
            .unwrap();
        if added["files"] == 2 {
            break;
        }
        std::thread::sleep(std::time::Duration::from_millis(100));
    }
    assert_eq!(added["files"], 2, "{added}");
    assert_eq!(added["items"], json!(["notes", "src\\mine.txt"]));

    // Closing asks first, then keeps them beside the folder.
    let (code, err) = place.command("folder.close", &json!({ "folder": name }), None);
    assert_eq!(code, 10, "{err}");
    assert_eq!(err["error"]["code"], "Conflict");
    assert_eq!(err["error"]["details"]["added"]["files"], 2);
    let closed = place.ok("folder.close", json!({ "folder": name, "added": "keep" }));
    let kept = PathBuf::from(closed["added_to"].as_str().unwrap());
    assert_eq!(
        std::fs::read(kept.join("src").join("mine.txt")).unwrap(),
        b"mine, changed"
    );
    assert!(kept.join("notes").join("m.txt").is_file());
    assert!(!kept.join("src").join("a.txt").exists());
    assert!(!path.exists(), "the folder is gone");
    assert!(
        !place
            .root()
            .join(".state")
            .join(format!("{name}.json"))
            .exists()
    );
    std::fs::remove_dir_all(&kept).unwrap();
    // The archive can be written again.
    assert!(
        std::fs::OpenOptions::new()
            .append(true)
            .open(archive)
            .is_ok()
    );
}

#[test]
fn each_format_mounts_reads_refuses_and_closes() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    source(place.path());
    for archive in ["t.zip", "t.bhive", "t.tar.zst", "t.7z"] {
        let path = create(&place, archive, None);
        mount_and_check(&place, &path, None);
    }
}

#[test]
fn an_encrypted_bhive_mounts_with_its_password_handed_over() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    source(place.path());
    let archive = create(&place, "e.bhive", Some("correct horse"));
    // Without its way in, nobody to ask: PasswordRequired.
    let (code, out) = place.command("folder.open", &json!({ "archive": archive }), None);
    assert_ne!(code, 0, "{out}");
    let (code, out) = place.command(
        "folder.open",
        &json!({ "archive": archive }),
        Some("wrong\n"),
    );
    assert_ne!(code, 0, "{out}");
    mount_and_check(&place, &archive, Some("correct horse"));
    // A zip's entries are encrypted, not its listing: the password is asked for, and
    // checked, when the folder opens.
    let zip = create(&place, "e.zip", Some("battery staple"));
    let (code, out) = place.command("folder.open", &json!({ "archive": zip }), None);
    assert_ne!(code, 0, "{out}");
    mount_and_check(&place, &zip, Some("battery staple"));
}

#[test]
fn a_killed_background_process_is_cleaned_up() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    source(place.path());
    let archive = create(&place, "k.zip", None);
    let out = place.ok("folder.open", json!({ "archive": archive }));
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let pid = out["folder"]["pid"].as_u64().unwrap();
    // Read one file, so a hydrated file is left behind too.
    assert_eq!(
        std::fs::read(path.join("src").join("a.txt")).unwrap(),
        b"hello\n"
    );
    std::fs::write(path.join("added.txt"), b"keep me").unwrap();
    let killed = Command::new("taskkill")
        .args(["/PID", &pid.to_string(), "/F"])
        .output()
        .unwrap();
    assert!(killed.status.success(), "{killed:?}");
    wait_until_gone(pid);
    // BeeZip starting cleans it up, keeping the added file.
    let list = place.ok("folder.list", json!({}));
    assert_eq!(list["folders"], json!([]));
    // Files still held for a moment (antivirus reading what was read) fail a cleanup that
    // gives up: then the state stays, and the next one finishes it. A folder on disk always
    // keeps its state.
    let state = place.root().join(".state").join("k.json");
    for _ in 0..20 {
        if !path.exists() {
            break;
        }
        assert!(state.exists(), "{} lost its state", path.display());
        let (code, cleaned) = place.run(&["--output", "json", "mount", "--cleanup"], None);
        assert_eq!(code, 0, "{cleaned}");
    }
    assert!(!path.exists(), "{}", path.display());
    assert!(!state.exists());
    let kept = place.root().join("k (added files)").join("added.txt");
    assert_eq!(std::fs::read(&kept).unwrap(), b"keep me");
    let (code, cleaned) = place.run(&["--output", "json", "mount", "--cleanup"], None);
    assert_eq!(code, 0);
    assert_eq!(cleaned["removed"], json!([]));
}

/// Waits until the process `pid` has ended, at most ten seconds: killing it only asks.
fn wait_until_gone(pid: u64) {
    for _ in 0..100 {
        let out = Command::new("tasklist")
            .args(["/FI", &format!("PID eq {pid}"), "/NH", "/FO", "CSV"])
            .output()
            .unwrap();
        if !String::from_utf8_lossy(&out.stdout).contains(&format!("\"{pid}\"")) {
            return;
        }
        std::thread::sleep(std::time::Duration::from_millis(100));
    }
    panic!("process {pid} is still running");
}

#[test]
fn files_read_past_the_budget_go_back_and_read_again() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    source(place.path());
    let archive = create(&place, "b.zip", None);
    // A budget of one byte: every file read past it goes back to a placeholder.
    let mut c = place.beezip();
    c.env("BEEZIP_OPEN_BUDGET", "1")
        .args(["--output", "json", "run", "folder.open", "--json"])
        .arg(json!({ "archive": archive }).to_string());
    let out: Value = serde_json::from_slice(&c.output().unwrap().stdout).unwrap();
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let src = hashes(&place.path().join("src"));
    // Read, a.txt is a full file; once another file is read, it is a placeholder again, which
    // Windows marks to be fetched when read.
    let a = path.join("src").join("a.txt");
    assert_eq!(
        std::fs::read(&a).unwrap(),
        b"hello
"
    );
    std::fs::read(path.join("src").join("big.bin")).unwrap();
    let recall = |p: &Path| {
        use std::os::windows::fs::MetadataExt;
        const RECALL_ON_DATA_ACCESS: u32 = 0x0040_0000;
        std::fs::metadata(p).unwrap().file_attributes() & RECALL_ON_DATA_ACCESS != 0
    };
    let mut back = false;
    for _ in 0..50 {
        back = recall(&a);
        if back {
            break;
        }
        std::thread::sleep(std::time::Duration::from_millis(100));
    }
    assert!(back, "a.txt went back to a placeholder");
    for _ in 0..3 {
        assert_eq!(hashes(&path.join("src")), src);
    }
    let name = out["folder"]["name"].as_str().unwrap();
    place.ok("folder.close", json!({ "folder": name }));
}

/// Runs a Windows PowerShell command line.
fn powershell(command: &str) {
    let status = Command::new("powershell")
        .args(["-NoProfile", "-NonInteractive", "-Command", command])
        .status()
        .unwrap();
    assert!(status.success(), "{command}");
}

/// Waits until `check` holds, at most ten seconds.
fn eventually(what: &str, mut check: impl FnMut() -> bool) {
    for _ in 0..100 {
        if check() {
            return;
        }
        std::thread::sleep(std::time::Duration::from_millis(100));
    }
    panic!("{what}");
}

/// Windows can't refuse an overwrite (docs/M18.md S5): a file of the archive replaced by any
/// route is the person's from then on, listed as changed, asked about at Close, and carried
/// out when kept or deleted when asked.
#[test]
fn an_archive_file_written_over_is_the_persons() {
    use std::os::windows::process::CommandExt;

    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    source(place.path());
    let archive = create(&place, "o.zip", None);
    let out = place.ok("folder.open", json!({ "archive": archive }));
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let name = out["folder"]["name"].as_str().unwrap().to_owned();
    let src = path.join("src");
    // Two read first, as a program reading leaves them.
    std::fs::read(src.join("a.txt")).unwrap();
    std::fs::read(src.join("zero.bin")).unwrap();

    // cmd's `>`.
    let b = src.join("sub").join("b.txt");
    let status = Command::new("cmd")
        .raw_arg(format!("/c echo x> \"{}\"", b.display()))
        .status()
        .unwrap();
    assert!(status.success());
    // .NET's FileMode.Create, on a file read before.
    powershell(&format!(
        "$s = [IO.File]::Open('{}', 'Create'); $b = [Text.Encoding]::ASCII.GetBytes('replaced'); \
         $s.Write($b, 0, $b.Length); $s.Close()",
        src.join("a.txt").display()
    ));
    // .NET's WriteAllText, on a file never read.
    powershell(&format!(
        "[IO.File]::WriteAllText('{}', 'via .NET')",
        src.join("big.bin").display()
    ));
    // The shell's copy engine replacing it, as Explorer's "Replace the file in the
    // destination" does: no progress, yes to all, no questions.
    let incoming = place.path().join("incoming");
    std::fs::create_dir_all(&incoming).unwrap();
    std::fs::write(incoming.join("zero.bin"), b"from the shell").unwrap();
    powershell(&format!(
        "(New-Object -ComObject Shell.Application).NameSpace('{}').CopyHere('{}', 1556)",
        src.display(),
        incoming.join("zero.bin").display()
    ));
    eventually("the shell's copy lands", || {
        std::fs::read(src.join("zero.bin")).is_ok_and(|d| d == b"from the shell")
    });
    let unicode = src.join("sub").join("deeper").join("ünïcödé.txt");

    assert_eq!(std::fs::read(&b).unwrap(), b"x\r\n");
    assert_eq!(std::fs::read(src.join("a.txt")).unwrap(), b"replaced");
    assert_eq!(std::fs::read(src.join("big.bin")).unwrap(), b"via .NET");
    // Theirs now: they can write it again, and the folder's other files are still refused.
    std::fs::write(src.join("a.txt"), b"replaced again").unwrap();
    assert!(std::fs::remove_file(&unicode).is_err());

    let expected = json!([
        "src\\a.txt",
        "src\\big.bin",
        "src\\sub\\b.txt",
        "src\\zero.bin"
    ]);
    let mut added = Value::Null;
    eventually("the state file lists the changed files", || {
        let list = place.ok("folder.list", json!({ "added": true }));
        added = list["folders"][0]["added"].clone();
        added["changed"] == expected
    });
    assert_eq!(added["items"], json!([]));
    assert_eq!(added["files"], 4);

    let (code, err) = place.command("folder.close", &json!({ "folder": name }), None);
    assert_eq!(code, 10, "{err}");
    assert_eq!(err["error"]["details"]["added"]["changed"], expected);
    let closed = place.ok("folder.close", json!({ "folder": name, "added": "keep" }));
    assert_eq!(closed["added"]["changed"], expected);
    let kept = PathBuf::from(closed["added_to"].as_str().unwrap());
    assert_eq!(
        std::fs::read(kept.join("src").join("a.txt")).unwrap(),
        b"replaced again"
    );
    assert_eq!(
        std::fs::read(kept.join("src").join("zero.bin")).unwrap(),
        b"from the shell"
    );
    assert!(!kept.join("src").join("sub").join("deeper").exists());
    assert!(!path.exists());

    // Deleted when asked.
    let out = place.ok("folder.open", json!({ "archive": archive }));
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let status = Command::new("cmd")
        .raw_arg(format!(
            "/c echo mine> \"{}\"",
            path.join("src").join("a.txt").display()
        ))
        .status()
        .unwrap();
    assert!(status.success());
    let name = out["folder"]["name"].as_str().unwrap().to_owned();
    eventually("the state file lists it", || {
        place.ok("folder.list", json!({ "added": true }))["folders"][0]["added"]["files"] == 1
    });
    let closed = place.ok("folder.close", json!({ "folder": name, "added": "delete" }));
    assert_eq!(closed["added"]["changed"], json!(["src\\a.txt"]));
    assert_eq!(closed["added_to"], Value::Null);
    assert!(!path.exists());
}

/// Saving works in every program (docs/M18.md §3.6): written in place as Notepad does, saved
/// aside and renamed over as Office and ReplaceFile do, or renamed, a file of the archive is
/// the person's from then on, listed, asked about at Close, and kept as they left it. Kept,
/// the archive doesn't change.
#[test]
fn saving_a_file_of_the_archive_makes_it_the_persons() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    let src_dir = source(place.path());
    let src_hashes = hashes(&src_dir);
    let archive = create(&place, "s.zip", None);
    let out = place.ok("folder.open", json!({ "archive": archive }));
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let name = out["folder"]["name"].as_str().unwrap().to_owned();
    let src = path.join("src");

    // In place, never read before: opened to write, written, cut to length.
    {
        use std::io::Write as _;
        let mut f = std::fs::OpenOptions::new()
            .write(true)
            .open(src.join("a.txt"))
            .unwrap();
        f.write_all(b"edited").unwrap();
        f.set_len(6).unwrap();
    }
    // Office's safe save: the new copy written aside, the archive's moved aside and deleted.
    std::fs::read(src.join("big.bin")).unwrap();
    std::fs::write(src.join("~WRL0001.tmp"), b"saved").unwrap();
    std::fs::rename(src.join("big.bin"), src.join("~WRL0002.tmp")).unwrap();
    std::fs::rename(src.join("~WRL0001.tmp"), src.join("big.bin")).unwrap();
    std::fs::remove_file(src.join("~WRL0002.tmp")).unwrap();
    // Renamed over a file never read (MoveFileEx, replacing).
    let b = src.join("sub").join("b.txt");
    std::fs::write(src.join("sub").join("b.tmp"), b"moved over").unwrap();
    std::fs::rename(src.join("sub").join("b.tmp"), &b).unwrap();
    // Renamed, never read; and moved into a folder of the person's.
    std::fs::rename(src.join("zero.bin"), src.join("nothing.bin")).unwrap();
    std::fs::create_dir(path.join("mine")).unwrap();
    let unicode = src.join("sub").join("deeper").join("ünïcödé.txt");
    std::fs::rename(&unicode, path.join("mine").join("ünïcödé.txt")).unwrap();

    assert_eq!(std::fs::read(src.join("a.txt")).unwrap(), b"edited");
    assert_eq!(std::fs::read(src.join("big.bin")).unwrap(), b"saved");
    assert_eq!(std::fs::read(&b).unwrap(), b"moved over");
    assert_eq!(std::fs::read(src.join("nothing.bin")).unwrap(), b"");
    assert_eq!(
        std::fs::read_to_string(path.join("mine").join("ünïcödé.txt")).unwrap(),
        "∑ names\n"
    );
    assert!(!src.join("zero.bin").exists() && !unicode.exists());

    // The archive's files renamed away are gone from the folder; big.bin's name was taken
    // again by the safe save.
    let expected = json!({
        "changed": ["src\\a.txt"],
        "files": 5,
        "items": ["mine", "src\\big.bin", "src\\nothing.bin", "src\\sub\\b.txt"],
        "gone": ["src\\sub\\deeper\\ünïcödé.txt", "src\\zero.bin"],
    });
    let mut added = Value::Null;
    eventually("the state file lists what was saved", || {
        let list = place.ok("folder.list", json!({ "added": true }));
        added = list["folders"][0]["added"].clone();
        added == expected
    });
    let (code, err) = place.command("folder.close", &json!({ "folder": name }), None);
    assert_eq!(code, 10, "{err}");
    let closed = place.ok("folder.close", json!({ "folder": name, "added": "keep" }));
    assert_eq!(closed["added"], expected);
    let kept = PathBuf::from(closed["added_to"].as_str().unwrap());
    let read =
        |rel: &[&str]| std::fs::read(rel.iter().fold(kept.clone(), |p, r| p.join(r))).unwrap();
    assert_eq!(read(&["src", "a.txt"]), b"edited");
    assert_eq!(read(&["src", "big.bin"]), b"saved");
    assert_eq!(read(&["src", "sub", "b.txt"]), b"moved over");
    assert_eq!(read(&["src", "nothing.bin"]), b"");
    assert_eq!(read(&["mine", "ünïcödé.txt"]), "∑ names\n".as_bytes());
    assert!(!path.exists());
    // The archive is as it was.
    let check = place.path().join("check");
    let (code, err) = place.run(
        &[
            "--output",
            "json",
            "extract",
            archive.to_str().unwrap(),
            "-o",
            check.to_str().unwrap(),
        ],
        None,
    );
    assert_eq!(code, 0, "{err}");
    assert_eq!(hashes(&check.join("src")), src_hashes);
}

/// Close can put what was saved, added and renamed in the folder into the archive (docs/M18.md
/// §3.6): one edit, after which the archive holds the folder as the person left it. An archive
/// BeeZip can't change isn't offered, and asked anyway, the files are kept and the close says
/// why.
#[test]
fn close_puts_the_folders_changes_into_the_archive() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    let src_dir = source(place.path());
    let src_hashes = hashes(&src_dir);
    let archive = create(&place, "p.zip", None);
    let out = place.ok("folder.open", json!({ "archive": archive }));
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let name = out["folder"]["name"].as_str().unwrap().to_owned();
    let src = path.join("src");

    // Saved in place, saved safely over big.bin, a file renamed, a folder added.
    std::fs::write(src.join("a.txt"), b"edited").unwrap();
    std::fs::write(src.join("~WRL0001.tmp"), b"saved").unwrap();
    std::fs::rename(src.join("big.bin"), src.join("~WRL0002.tmp")).unwrap();
    std::fs::rename(src.join("~WRL0001.tmp"), src.join("big.bin")).unwrap();
    std::fs::remove_file(src.join("~WRL0002.tmp")).unwrap();
    std::fs::rename(src.join("zero.bin"), src.join("nothing.bin")).unwrap();
    std::fs::create_dir(path.join("mine")).unwrap();
    std::fs::write(path.join("mine").join("new.txt"), b"new").unwrap();
    eventually("the state file lists it all", || {
        let list = place.ok("folder.list", json!({ "added": true }));
        list["folders"][0]["added"]["gone"] == json!(["src\\zero.bin"])
            && list["folders"][0]["added"]["files"] == 4
    });

    // Asked first: the zip can take them.
    let (code, err) = place.command("folder.close", &json!({ "folder": name }), None);
    assert_eq!(code, 10, "{err}");
    assert_eq!(err["error"]["details"]["can_put"], true, "{err}");
    assert_eq!(err["error"]["details"]["archive"], json!(archive));
    let closed = place.ok(
        "folder.close",
        json!({ "folder": name, "added": "archive" }),
    );
    assert_eq!(closed["in_archive"], true, "{closed}");
    assert_eq!(closed["added_to"], Value::Null);
    assert_eq!(closed["not_in_archive"], Value::Null);
    assert!(!path.exists());
    assert!(!place.root().join(format!("{name} (added files)")).exists());

    // The archive holds the folder as it was left.
    let check = place.path().join("check");
    let (code, err) = place.run(
        &[
            "--output",
            "json",
            "extract",
            archive.to_str().unwrap(),
            "-o",
            check.to_str().unwrap(),
        ],
        None,
    );
    assert_eq!(code, 0, "{err}");
    let mut want = src_hashes.clone();
    let sum = |data: &[u8]| -> String {
        Sha256::digest(data)
            .iter()
            .map(|b| format!("{b:02x}"))
            .collect()
    };
    want.insert("a.txt".into(), sum(b"edited"));
    want.insert("big.bin".into(), sum(b"saved"));
    let zero = want.remove("zero.bin").unwrap();
    want.insert("nothing.bin".into(), zero);
    assert_eq!(hashes(&check.join("src")), want);
    assert_eq!(
        std::fs::read(check.join("mine").join("new.txt")).unwrap(),
        b"new"
    );

    // A read-only archive can't take them: not offered, and asked anyway, kept.
    let out = place.ok("folder.open", json!({ "archive": archive }));
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let name = out["folder"]["name"].as_str().unwrap().to_owned();
    std::fs::write(path.join("later.txt"), b"later").unwrap();
    eventually("the state file lists it", || {
        place.ok("folder.list", json!({ "added": true }))["folders"][0]["added"]["files"] == 1
    });
    let mut perm = std::fs::metadata(&archive).unwrap().permissions();
    perm.set_readonly(true);
    std::fs::set_permissions(&archive, perm.clone()).unwrap();
    let (code, err) = place.command("folder.close", &json!({ "folder": name }), None);
    assert_eq!(code, 10, "{err}");
    assert_eq!(err["error"]["details"]["can_put"], false, "{err}");
    let closed = place.ok(
        "folder.close",
        json!({ "folder": name, "added": "archive" }),
    );
    #[allow(clippy::permissions_set_readonly_false)]
    perm.set_readonly(false);
    std::fs::set_permissions(&archive, perm).unwrap();
    assert_eq!(closed["in_archive"], false, "{closed}");
    let why = closed["not_in_archive"].as_str().unwrap();
    assert!(why.contains("read-only"), "{why}");
    let kept = PathBuf::from(closed["added_to"].as_str().unwrap());
    assert_eq!(std::fs::read(kept.join("later.txt")).unwrap(), b"later");
    assert!(!path.exists());
}

/// A file or folder moved in from elsewhere on the same drive, as Explorer's drag does, is
/// added like one made there: ProjFS names its old place with an empty path, which isn't the
/// folder's root, whose folders can't be renamed.
#[test]
fn files_moved_in_from_outside_are_added() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    source(place.path());
    let archive = create(&place, "m.zip", None);
    let out = place.ok("folder.open", json!({ "archive": archive }));
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    let name = out["folder"]["name"].as_str().unwrap().to_owned();

    let outside = place.path().join("outside");
    std::fs::create_dir_all(outside.join("dir")).unwrap();
    std::fs::write(outside.join("moved.txt"), b"moved in").unwrap();
    std::fs::write(outside.join("dir").join("inner.txt"), b"inner").unwrap();
    std::fs::rename(outside.join("moved.txt"), path.join("moved.txt")).unwrap();
    std::fs::rename(outside.join("dir"), path.join("src").join("dir")).unwrap();
    assert_eq!(std::fs::read(path.join("moved.txt")).unwrap(), b"moved in");
    assert_eq!(
        std::fs::read(path.join("src").join("dir").join("inner.txt")).unwrap(),
        b"inner"
    );

    let expected = json!(["moved.txt", "src\\dir"]);
    eventually("the state file lists them", || {
        place.ok("folder.list", json!({ "added": true }))["folders"][0]["added"]["items"]
            == expected
    });
    let closed = place.ok("folder.close", json!({ "folder": name, "added": "keep" }));
    let kept = PathBuf::from(closed["added_to"].as_str().unwrap());
    assert_eq!(std::fs::read(kept.join("moved.txt")).unwrap(), b"moved in");
    assert_eq!(
        std::fs::read(kept.join("src").join("dir").join("inner.txt")).unwrap(),
        b"inner"
    );
    assert!(!path.exists());
}

/// `beezip mount ARCHIVE` shows the folder until Ctrl+C, and ends when the folder is closed
/// elsewhere.
#[test]
fn beezip_mount_ends_when_its_folder_is_closed_elsewhere() {
    let place = Place::new();
    if !projfs_on(&place) {
        return;
    }
    source(place.path());
    let archive = create(&place, "m.zip", None);
    let mut shown = place
        .beezip()
        .args(["mount", archive.to_str().unwrap()])
        .stdin(Stdio::null())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .unwrap();
    eventually("the folder opens", || {
        place.ok("folder.list", json!({}))["folders"][0]["name"] == "m"
    });
    let (code, out) = place.run(&["--output", "json", "mount", "--close", "m"], None);
    assert_eq!(code, 0, "{out}");
    let mut ended = None;
    eventually("beezip mount ends", || {
        ended = shown.try_wait().unwrap();
        ended.is_some()
    });
    assert!(ended.unwrap().success());
    let out = shown.wait_with_output().unwrap();
    let stdout = String::from_utf8_lossy(&out.stdout);
    assert!(stdout.contains("Open"), "{stdout}");
}

/// A debug build stands in for ProjFS's state and for turning it on (`BEEZIP_PROJFS`,
/// `BEEZIP_PROJFS_ENABLE`), so the paths for a PC without it can be tried on one that has it.
#[test]
fn a_debug_build_stands_in_for_projfs_being_off() {
    let place = Place::new();
    source(place.path());
    let archive = create(&place, "s.zip", None);
    let run = |env: &[(&str, &str)], name: &str, input: Value| {
        let mut c = place.beezip();
        c.envs(env.iter().copied())
            .args(["--output", "json", "run", name, "--json"])
            .arg(input.to_string());
        let out = c.output().unwrap();
        (
            out.status.code().unwrap_or(-1),
            serde_json::from_slice::<Value>(&out.stdout).unwrap(),
        )
    };
    for state in ["off", "restart_needed", "unsupported"] {
        let env = [("BEEZIP_PROJFS", state)];
        let (code, status) = run(&env, "folder.status", json!({}));
        assert_eq!(code, 0);
        assert_eq!(status["projfs"], state);
        let (code, out) = run(&env, "folder.open", json!({ "archive": archive }));
        assert_eq!(code, 12, "{out}");
        assert_eq!(out["error"]["code"], "BackendUnavailable");
        assert_eq!(out["error"]["details"]["projfs"], state);
    }
    // Turning it on gives what it is told, with no dism and no permission prompt.
    for outcome in ["on", "restart_needed", "declined"] {
        let env = [("BEEZIP_PROJFS", "off"), ("BEEZIP_PROJFS_ENABLE", outcome)];
        let (code, out) = run(&env, "folder.enable", json!({}));
        assert_eq!(code, 0, "{out}");
        assert_eq!(out["outcome"], outcome);
    }
    // A state stood in for, and no outcome: never the real dism.
    let (code, out) = run(&[("BEEZIP_PROJFS", "off")], "folder.enable", json!({}));
    assert_eq!(code, 2, "{out}");
    // The copy still works.
    let env = [("BEEZIP_PROJFS", "off")];
    let (code, out) = run(
        &env,
        "folder.open",
        json!({ "archive": archive, "extract": true }),
    );
    assert_eq!(code, 0, "{out}");
    assert_eq!(out["folder"]["mode"], "extracted");
    place.ok("folder.close", json!({ "folder": "s" }));
}

#[test]
fn without_projfs_a_copy_is_extracted_into_the_folder() {
    let place = Place::new();
    source(place.path());
    let archive = create(&place, "c.tar.zst", None);
    let out = place.ok(
        "folder.open",
        json!({ "archive": archive, "extract": true }),
    );
    assert_eq!(out["folder"]["mode"], "extracted");
    assert_eq!(out["folder"]["pid"], Value::Null);
    let path = PathBuf::from(out["folder"]["path"].as_str().unwrap());
    assert_eq!(hashes(&path.join("src")), hashes(&place.path().join("src")));
    let list = place.ok("folder.list", json!({ "added": true }));
    assert_eq!(list["folders"][0]["added"]["files"], 0);
    let again = place.ok("folder.open", json!({ "archive": archive }));
    assert_eq!(again["already_open"], true);
    std::fs::write(path.join("src").join("mine.txt"), b"m").unwrap();
    let closed = place.ok("folder.close", json!({ "folder": "c", "added": "delete" }));
    assert_eq!(closed["added"]["files"], 1);
    assert!(!path.exists());
}

/// `beezip.exe` must start where ProjFS is off: it never imports ProjectedFSLib.dll
/// (docs/M18.md S2). Its functions are loaded at run time instead.
#[test]
fn beezip_never_imports_projectedfslib() {
    let image = std::fs::read(BEEZIP).unwrap();
    let names = imported_dlls(&image);
    assert!(names.iter().any(|n| n == "kernel32.dll"), "{names:?}");
    assert!(
        !names.iter().any(|n| n == "projectedfslib.dll"),
        "{names:?}"
    );
    // The desktop app, when this build has it.
    let desktop = Path::new(BEEZIP).with_file_name("beezip-desktop.exe");
    if let Ok(image) = std::fs::read(desktop) {
        let names = imported_dlls(&image);
        assert!(
            !names.iter().any(|n| n == "projectedfslib.dll"),
            "{names:?}"
        );
    }
}

/// The DLLs a PE image imports, lowercase: its import and delay-load import tables.
fn imported_dlls(image: &[u8]) -> Vec<String> {
    let u16_at = |o: usize| u16::from_le_bytes([image[o], image[o + 1]]) as usize;
    let u32_at = |o: usize| u32::from_le_bytes(image[o..o + 4].try_into().unwrap()) as usize;
    let pe = u32_at(0x3C);
    assert_eq!(&image[pe..pe + 4], b"PE\0\0");
    let sections = u16_at(pe + 6);
    let optional = pe + 24;
    let optional_size = u16_at(pe + 20);
    let magic = u16_at(optional);
    let dirs = optional + if magic == 0x20B { 112 } else { 96 };
    let section_table = optional + optional_size;
    let to_offset = |rva: usize| -> Option<usize> {
        (0..sections).find_map(|i| {
            let s = section_table + i * 40;
            let va = u32_at(s + 12);
            let size = u32_at(s + 8).max(u32_at(s + 16));
            let raw = u32_at(s + 20);
            (rva >= va && rva < va + size).then(|| rva - va + raw)
        })
    };
    let name_at = |rva: usize| -> String {
        let Some(o) = to_offset(rva) else {
            return String::new();
        };
        let end = image[o..].iter().position(|&b| b == 0).unwrap_or(0);
        String::from_utf8_lossy(&image[o..o + end]).to_lowercase()
    };
    let mut names = Vec::new();
    // Directory 1, imports: 20-byte descriptors, the name's RVA at +12.
    if let Some(mut o) = to_offset(u32_at(dirs + 8)) {
        while u32_at(o + 12) != 0 {
            names.push(name_at(u32_at(o + 12)));
            o += 20;
        }
    }
    // Directory 13, delay-load imports: 32-byte descriptors, the name's RVA at +4.
    if u32_at(dirs + 13 * 8) != 0
        && let Some(mut o) = to_offset(u32_at(dirs + 13 * 8))
    {
        while u32_at(o + 4) != 0 {
            names.push(name_at(u32_at(o + 4)));
            o += 32;
        }
    }
    names
}
