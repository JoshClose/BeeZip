//! `beezip mount` (docs/M18.md §3.2, §4): an archive as a folder until Ctrl+C, the app's
//! background process (`--background`), and `--list`, `--close` and `--cleanup`.
//!
//! The folder itself is always served by a background process: the command line opens the
//! folder as the app does (`folder.open`, asking for the way in here), prints it, and closes
//! it (`folder.close`) when Ctrl+C is pressed. A console that is closed instead leaves the
//! folder open; `beezip mount --close` closes it.

use std::{
    io::{BufRead, Write},
    path::PathBuf,
    sync::{Condvar, Mutex, PoisonError},
};

use beezip_commands::{
    CmdError, ErrorCode,
    mount::{Folders, OpenFolder, Report, Serve, WayIn},
};
use clap::ArgMatches;
use serde_json::{Value, json};

use crate::{
    identities, invoke, output::Output, password_from_stdin, password_stdin, run as run_command,
};

/// Whether a folder is shown and waits for Ctrl+C, and whether Ctrl+C was pressed.
static SHOWN: Mutex<(bool, bool)> = Mutex::new((false, false));
static PRESSED: Condvar = Condvar::new();

/// For the Ctrl+C handler: closes the folder shown, if one is. True when one was.
pub fn ctrl_c() -> bool {
    let mut shown = SHOWN.lock().unwrap_or_else(PoisonError::into_inner);
    if shown.0 {
        shown.1 = true;
        PRESSED.notify_all();
        true
    } else {
        false
    }
}

pub fn run(matches: &ArgMatches, sub: &ArgMatches, out: &Output) -> Result<(), CmdError> {
    let ids = identities(matches);
    if sub.get_flag("background") {
        let archive = sub
            .get_one::<PathBuf>("archive")
            .cloned()
            .unwrap_or_default();
        return background(archive);
    }
    if sub.get_flag("cleanup") {
        let folders = Folders::user()?;
        let cleaned = folders.cleanup()?;
        if out.is_human() {
            if cleaned.removed.is_empty() {
                println!("nothing to clean up");
            }
            for name in &cleaned.removed {
                println!("removed {name}");
            }
            for to in &cleaned.added_to {
                println!("files you added or changed are in {}", to.display());
            }
            for failed in &cleaned.failed {
                eprintln!("warning: {failed}");
            }
        } else {
            out.result(None, &serde_json::to_value(&cleaned).unwrap_or(Value::Null));
        }
        return Ok(());
    }
    if sub.get_flag("list") {
        return run_command("folder.list", json!({}), &ids, out);
    }
    if let Some(which) = sub.get_one::<String>("close") {
        let added = sub
            .get_one::<String>("added")
            .map_or("keep", String::as_str);
        return run_command(
            "folder.close",
            json!({ "folder": which, "added": added }),
            &ids,
            out,
        );
    }
    let Some(archive) = sub.get_one::<PathBuf>("archive") else {
        return Err(CmdError::invalid_args(
            "give an archive, --list, --close or --cleanup",
        ));
    };
    let mut args = json!({ "archive": archive, "open": sub.get_flag("open") });
    if let Some(password) = sub.get_one::<String>("password") {
        args["password"] = Value::String(password.clone());
    }
    if password_stdin(matches) {
        password_from_stdin("folder.open", &mut args)?;
    }
    let opened = invoke("folder.open", args, &ids, out)?;
    let folder: OpenFolder = serde_json::from_value(opened["folder"].clone())
        .map_err(|e| CmdError::internal(format!("folder.open's output: {e}")))?;
    if out.is_human() {
        println!("{}", folder.path.display());
        if opened["already_open"] == true {
            eprintln!("It was open already; it stays open.");
            return Ok(());
        }
        let left = folder.left_out.names + folder.left_out.links + folder.left_out.unsafe_paths;
        if left > 0 {
            eprintln!(
                "{left} of the archive's entries aren't in the folder (names Windows can't hold, \
                 links, unsafe paths)."
            );
        }
        eprintln!("Ctrl+C closes the folder.");
    } else {
        out.result(None, &opened);
        if opened["already_open"] == true {
            return Ok(());
        }
    }
    if !wait_for_ctrl_c(&folder.name) {
        if out.is_human() {
            eprintln!("The folder was closed elsewhere.");
        }
        return Ok(());
    }
    let closed = invoke(
        "folder.close",
        json!({ "folder": folder.name, "added": "keep" }),
        &ids,
        out,
    )?;
    if out.is_human() {
        if let Some(to) = closed["added_to"].as_str() {
            eprintln!("Closed. The files you added or changed are in {to}.");
        } else {
            eprintln!("Closed.");
        }
    } else {
        out.result(None, &closed);
    }
    Ok(())
}

/// Waits for Ctrl+C: true. False when the folder `name` is closed elsewhere first (`beezip
/// mount --close`, the app), checked once a second.
fn wait_for_ctrl_c(name: &str) -> bool {
    let still_open = || {
        Folders::user()
            .ok()
            .and_then(|f| f.find(name).ok().flatten().map(|s| f.is_open(&s)))
            .unwrap_or(false)
    };
    let mut shown = SHOWN.lock().unwrap_or_else(PoisonError::into_inner);
    shown.0 = true;
    let pressed = loop {
        if shown.1 {
            break true;
        }
        let (next, timeout) = PRESSED
            .wait_timeout(shown, std::time::Duration::from_secs(1))
            .unwrap_or_else(PoisonError::into_inner);
        shown = next;
        if timeout.timed_out() && !shown.1 && !still_open() {
            break false;
        }
    };
    *shown = (false, false);
    pressed
}

/// `--background`: the way in comes as one line on stdin; the folder, or why there is none,
/// goes as one line to stdout ([`Report`]); then the folder is served until it is closed.
fn background(archive: PathBuf) -> Result<(), CmdError> {
    let mut line = zeroize::Zeroizing::new(String::new());
    std::io::stdin()
        .lock()
        .read_line(&mut line)
        .map_err(|e| CmdError::new(ErrorCode::Io, format!("could not read stdin: {e}")))?;
    let report = |r: &Report| {
        let mut stdout = std::io::stdout().lock();
        let _ = stdout.write_all(r.to_line().as_bytes());
        let _ = stdout.flush();
    };
    let way_in = match WayIn::parse(&line) {
        Ok(w) => w,
        Err(e) => {
            report(&Report::Failed(e.clone()));
            return Err(e.into());
        }
    };
    drop(line);
    let folders = Folders::user()?;
    let mut reported = false;
    let served = beezip_commands::mount::serve(
        Serve {
            folders,
            archive,
            way_in,
            explorer: false,
        },
        |state| {
            report(&Report::Ready(OpenFolder::from_state(state)));
            reported = true;
        },
    );
    match served {
        Ok(_) => Ok(()),
        Err(e) => {
            if !reported {
                report(&Report::Failed(e.clone()));
            }
            Err(e.into())
        }
    }
}
