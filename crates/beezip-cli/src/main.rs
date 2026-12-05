//! `beezip`: the BeeZip command-line tool.
//!
//! Most subcommands are generated from the command registry (`generated.rs`). The built-ins are
//! the generic forms, `run`, `commands` and `schema`, plus `mcp` and `mount`, which run until
//! stopped.

mod generated;
mod interact;
mod mount;
mod output;
mod progress;

use std::{
    io::{IsTerminal, Read},
    path::PathBuf,
    process::ExitCode,
    sync::{
        Arc, Mutex,
        atomic::{AtomicU32, Ordering},
    },
};

use beezip_commands::{
    CancelToken, CmdError, Engine, EngineOptions, ErrorCode, Interactor, McpConfig, Policy, config,
    partial, registry,
};
use beezip_mcp::{BeeZipServer, McpOptions};
use clap::{Arg, ArgAction, ArgGroup, ArgMatches, value_parser};
use serde_json::Value;

use crate::{
    interact::{CliNonInteractive, TtyInteractor},
    output::{Mode, Output},
};

fn cli() -> clap::Command {
    let root = clap::Command::new("beezip")
        // Fixed, so usage lines read `beezip`, not `beezip.exe`, on Windows.
        .bin_name("beezip")
        .about("BeeZip: archives from the command line")
        .version(env!("CARGO_PKG_VERSION"))
        .subcommand_required(true)
        .arg_required_else_help(true)
        .arg(
            Arg::new("output-mode")
                .long("output")
                .global(true)
                .value_name("FORMAT")
                .value_parser(value_parser!(Mode))
                .default_value("human")
                .help_heading("Global options")
                .help("How to print results; ndjson streams every job event"),
        )
        .arg(
            Arg::new("identity")
                .short('i')
                .long("identity")
                .global(true)
                .value_name("FILE")
                .action(ArgAction::Append)
                .value_parser(value_parser!(PathBuf))
                .help_heading("Global options")
                .help("A key file that opens encrypted .bhive archives (age identities, PEM and PKCS #8 keys, .pfx files on Windows and macOS); repeatable"),
        )
        .arg(
            Arg::new("password-stdin")
                .long("password-stdin")
                .global(true)
                .action(ArgAction::SetTrue)
                .help_heading("Global options")
                .help("Read the password or recovery key from the first line of stdin, where other programs can't see it as they can the command line"),
        )
        .arg(
            Arg::new("quiet")
                .short('q')
                .long("quiet")
                .global(true)
                .action(ArgAction::SetTrue)
                .help_heading("Global options")
                .help("No progress bars or info messages; warnings still print"),
        )
        .subcommand(
            clap::Command::new("run")
                .about("Run any command by name, with JSON arguments")
                .arg(Arg::new("name").required(true).value_name("COMMAND"))
                .arg(
                    Arg::new("json")
                        .long("json")
                        .value_name("JSON|@FILE|-")
                        .help("Arguments as a JSON object, @path to read them from a file, or - for stdin [default: {}]"),
                ),
        )
        .subcommand(clap::Command::new("commands").about("List every command"))
        .subcommand(
            clap::Command::new("schema")
                .about("Print a command's input and output JSON schemas")
                .arg(Arg::new("name").required(true).value_name("COMMAND")),
        )
        .subcommand(
            clap::Command::new("mcp")
                .about("Serve BeeZip's tools over MCP on stdin/stdout")
                .long_about(
                    "Serve BeeZip's tools over MCP on stdin/stdout.\n\n\
                     Commands that write files may only write under the --root directories \
                     (or `[mcp] roots` in config.toml). Without either, MCP clients can read \
                     archives but not write anything. See docs/MCP.md.",
                )
                .arg(
                    Arg::new("root")
                        .long("root")
                        .value_name("DIR")
                        .action(ArgAction::Append)
                        .value_parser(value_parser!(PathBuf))
                        .help("A directory commands may write under; repeatable. Replaces `[mcp] roots`"),
                )
                .arg(
                    Arg::new("read-only")
                        .long("read-only")
                        .action(ArgAction::SetTrue)
                        .help("Offer only the commands that don't write"),
                )
                .arg(
                    Arg::new("unrestricted")
                        .long("unrestricted")
                        .action(ArgAction::SetTrue)
                        .conflicts_with_all(["root", "read-only"])
                        .help("Let commands write anywhere"),
                ),
        )
        .subcommand(mount_command());
    generated::add_subcommands(root, registry())
}

/// `beezip mount` (docs/M18.md §3.2, §4): an archive as a folder, until Ctrl+C, and the open
/// folders. Hidden until it is built.
fn mount_command() -> clap::Command {
    clap::Command::new("mount")
        .about("Show an archive as a folder any program can use, until Ctrl+C (Windows)")
        .long_about(
            "Show an archive as a folder any program can use, until Ctrl+C (Windows).\n\n\
             The folder is %LOCALAPPDATA%\\BeeZip\\Open\\<name>, through Windows' Projected \
             File System: each file is decoded when a program first reads it. Files saved or \
             added in the folder are kept apart and, when it closes, moved to `<name> (added \
             files)`; `--close NAME --added archive` puts them into the archive instead. \
             `folder.enable` turns ProjFS on.",
        )
        .arg(
            Arg::new("archive")
                .value_name("ARCHIVE")
                .value_parser(value_parser!(PathBuf))
                .help("The archive to show as a folder; the folder's path is printed"),
        )
        .arg(
            Arg::new("open")
                .long("open")
                .action(ArgAction::SetTrue)
                .conflicts_with_all(["list", "close", "cleanup"])
                .help("Open the folder in Explorer too"),
        )
        .arg(
            Arg::new("password")
                .short('p')
                .long("password")
                .value_name("PASSWORD")
                .conflicts_with_all(["list", "close", "cleanup"])
                .help("The password or recovery key, for an encrypted archive none of your keys opens"),
        )
        .arg(
            Arg::new("list")
                .long("list")
                .action(ArgAction::SetTrue)
                .help("List the folders archives are open as"),
        )
        .arg(
            Arg::new("close")
                .long("close")
                .value_name("NAME|ARCHIVE")
                .help("Close a folder: its name, its path, or its archive's path. Files added to it are moved to `<name> (added files)`, unless --added says otherwise"),
        )
        .arg(
            Arg::new("added")
                .long("added")
                .value_name("WHAT")
                .value_parser(["keep", "delete", "archive"])
                .conflicts_with_all(["archive", "list", "cleanup", "background"])
                .help("With --close, what to do with the files added or changed in the folder: keep them in `<name> (added files)` (the default), delete them, or put them into the archive (kept if that fails)"),
        )
        .arg(
            Arg::new("cleanup")
                .long("cleanup")
                .action(ArgAction::SetTrue)
                .help("Remove the folders a crash, a sign-out or a restart left"),
        )
        .arg(
            Arg::new("background")
                .long("background")
                .action(ArgAction::SetTrue)
                .conflicts_with_all(["list", "close", "cleanup"])
                .conflicts_with("password")
                .hide(true)
                .help("Serve the folder for the app or Explorer's menu: the way in comes as one line on stdin, the folder or the error goes as one line to stdout"),
        )
        .group(
            ArgGroup::new("what")
                .args(["archive", "list", "close", "cleanup"])
                .required(true),
        )
}

fn main() -> ExitCode {
    let matches = cli().get_matches();
    let mode = matches
        .get_one::<Mode>("output-mode")
        .copied()
        .unwrap_or_default();
    let quiet = matches.get_flag("quiet");
    let out = Output::new(mode, quiet, std::io::stderr().is_terminal());
    // Folders a crash, a sign-out or a restart left go when BeeZip starts (docs/M18.md §3.2);
    // not in a folder's own background process.
    let background =
        matches!(matches.subcommand(), Some(("mount", sub)) if sub.get_flag("background"));
    if !background {
        beezip_commands::mount::cleanup_at_start();
    }
    match dispatch(&matches, &out) {
        Ok(()) => ExitCode::SUCCESS,
        Err(err) => {
            out.error(&err);
            ExitCode::from(err.exit_code())
        }
    }
}

fn dispatch(matches: &ArgMatches, out: &Output) -> Result<(), CmdError> {
    match matches.subcommand() {
        Some(("run", sub)) => {
            let name = sub.get_one::<String>("name").map_or("", String::as_str);
            let json = sub.get_one::<String>("json").map(String::as_str);
            if json == Some("-") && password_stdin(matches) {
                return Err(CmdError::invalid_args(
                    "--json - and --password-stdin both read stdin; put the password in the JSON",
                ));
            }
            let mut args = json_arg(json)?;
            if password_stdin(matches) {
                password_from_stdin(name, &mut args)?;
            }
            run(name, args, &identities(matches), out)
        }
        Some(("commands", _)) => {
            out.commands(registry());
            Ok(())
        }
        Some(("schema", sub)) => {
            let name = sub.get_one::<String>("name").map_or("", String::as_str);
            let entry = registry()
                .get(name)
                .ok_or_else(|| CmdError::not_found(format!("no command named `{name}`")))?;
            out.schema(entry);
            Ok(())
        }
        Some(("mcp", sub)) => mcp(sub, out),
        Some(("mount", sub)) => mount::run(matches, sub, out),
        Some((subcommand, sub)) => {
            // `beezip settings get`: the group, then the command's own subcommand.
            let (group, name, sub) = match sub.subcommand() {
                Some((name, inner)) if generated::is_group(subcommand) => {
                    (Some(subcommand), name, inner)
                }
                _ => (None, subcommand, sub),
            };
            let entry = registry().by_cli_name(group, name).ok_or_else(|| {
                let words = group.into_iter().chain([name]).collect::<Vec<_>>();
                CmdError::not_found(format!("no subcommand `{}`", words.join(" ")))
            })?;
            let mut args = entry.args_from_matches(sub).unwrap_or_else(|e| e.exit());
            if password_stdin(matches) {
                password_from_stdin(entry.name, &mut args)?;
            }
            run(entry.name, args, &identities(matches), out)
        }
        None => Err(CmdError::invalid_args(
            "no subcommand given; see `beezip --help`",
        )),
    }
}

/// The running job's cancel token, for the Ctrl+C handler.
static CURRENT: Mutex<Option<CancelToken>> = Mutex::new(None);
static PRESSES: AtomicU32 = AtomicU32::new(0);

/// The first Ctrl+C cancels the job (it removes its partial file and exits 130). The second
/// exits at once: `process::exit` runs no destructors, so it deletes every partial file first
/// (docs/M3.md §3.7). While `beezip mount` shows a folder, with no job running, Ctrl+C closes
/// it instead ([`mount::ctrl_c`]).
fn install_ctrl_c() {
    let _ = ctrlc::set_handler(|| {
        let token = CURRENT.lock().ok().and_then(|t| t.clone());
        if token.is_none() && mount::ctrl_c() {
            return;
        }
        match (PRESSES.fetch_add(1, Ordering::SeqCst), token) {
            (0, Some(token)) => {
                eprintln!("\ncancelling… (Ctrl+C again to quit at once)");
                token.cancel();
            }
            _ => {
                partial::abandon_all();
                std::process::exit(i32::from(ErrorCode::Cancelled.exit_code()))
            }
        }
    });
}

/// `beezip mcp`: the flags win over `[mcp]` in the config (docs/M2.md §4). Warnings go to
/// stderr; stdout carries the protocol.
fn mcp(sub: &ArgMatches, out: &Output) -> Result<(), CmdError> {
    let loaded = config::load();
    for w in &loaded.warnings {
        out.warn(w);
    }
    let config = match &loaded.config {
        Ok(c) => c.mcp.clone(),
        Err(e) => {
            out.warn(&format!("{}; `[mcp]` settings are ignored", e.message));
            McpConfig::default()
        }
    };
    let mut roots: Vec<PathBuf> = sub
        .get_many::<PathBuf>("root")
        .map(|r| r.cloned().collect())
        .unwrap_or_default();
    if roots.is_empty() {
        roots = config.roots;
    }
    let options = McpOptions {
        roots,
        read_only: sub.get_flag("read-only") || config.read_only,
        unrestricted: sub.get_flag("unrestricted"),
        ..McpOptions::default()
    };
    let engine = Engine::with_options(
        registry(),
        EngineOptions::from_loaded(loaded, Policy::unrestricted()),
    );
    let server = BeeZipServer::new(engine, &options)?;
    beezip_mcp::serve_stdio_blocking(server)
        .map_err(|e| CmdError::internal(format!("MCP server failed: {e:#}")))
}

/// The key files `--identity` gives, wherever on the line it was.
fn identities(matches: &ArgMatches) -> Vec<PathBuf> {
    let mut found: Vec<PathBuf> = Vec::new();
    let mut m = Some(matches);
    while let Some(sub) = m {
        if let Ok(Some(paths)) = sub.try_get_many::<PathBuf>("identity") {
            for p in paths {
                if !found.contains(p) {
                    found.push(p.clone());
                }
            }
        }
        m = sub.subcommand().map(|(_, s)| s);
    }
    found
}

/// Whether `--password-stdin` was given, wherever on the line it was.
fn password_stdin(matches: &ArgMatches) -> bool {
    let mut m = Some(matches);
    while let Some(sub) = m {
        if matches!(sub.try_get_one::<bool>("password-stdin"), Ok(Some(true))) {
            return true;
        }
        m = sub.subcommand().map(|(_, s)| s);
    }
    false
}

/// `--password-stdin`: the first line of stdin, without its line ending, as the input's
/// `password` (docs/M14.md §8).
fn password_from_stdin(name: &str, args: &mut Value) -> Result<(), CmdError> {
    let takes = registry().get(name).is_some_and(|e| {
        e.input_schema
            .get("properties")
            .and_then(|p| p.get("password"))
            .is_some()
    });
    if !takes {
        return Err(CmdError::invalid_args(format!(
            "`{name}` takes no password; leave out --password-stdin"
        )));
    }
    let Some(object) = args.as_object_mut() else {
        return Err(CmdError::invalid_args("the arguments aren't a JSON object"));
    };
    if object.contains_key("password") {
        return Err(CmdError::invalid_args(
            "give the password once: --password or --password-stdin",
        ));
    }
    let mut line = String::new();
    std::io::stdin()
        .read_line(&mut line)
        .map_err(|e| CmdError::new(ErrorCode::Io, format!("could not read stdin: {e}")))?;
    let password = line.strip_suffix('\n').unwrap_or(&line);
    let password = password.strip_suffix('\r').unwrap_or(password);
    if password.is_empty() {
        return Err(CmdError::new(
            ErrorCode::PasswordRequired,
            "--password-stdin read no password: stdin's first line is empty",
        ));
    }
    object.insert("password".into(), Value::String(password.to_owned()));
    Ok(())
}

fn run(name: &str, args: Value, identities: &[PathBuf], out: &Output) -> Result<(), CmdError> {
    let output = invoke(name, args, identities, out)?;
    out.result(registry().get(name), &output);
    Ok(())
}

/// Runs a command as `run` does and gives its output, unprinted.
fn invoke(
    name: &str,
    args: Value,
    identities: &[PathBuf],
    out: &Output,
) -> Result<Value, CmdError> {
    // The config is read once, when the process starts (docs/M1.md §4.1).
    let loaded = config::load();
    for w in &loaded.warnings {
        out.warn(w);
    }
    let policy = Policy {
        identities: identities.to_vec(),
        // Windows' PIN and security-key dialogs come up over the terminal.
        window: beezip_commands::policy::console_window(),
        ..Policy::unrestricted()
    };
    let engine = Engine::with_options(registry(), EngineOptions::from_loaded(loaded, policy));
    let interactive = std::io::stdin().is_terminal() && std::io::stderr().is_terminal();
    let interactor: Arc<dyn Interactor> = if interactive {
        Arc::new(TtyInteractor::new(out.bars()))
    } else {
        Arc::new(CliNonInteractive)
    };
    install_ctrl_c();
    let job = engine.invoke(name, args, interactor, out.event_sink())?;
    if let Ok(mut current) = CURRENT.lock() {
        *current = Some(job.cancel_token());
    }
    let output = job.join();
    if let Ok(mut current) = CURRENT.lock() {
        *current = None;
    }
    output
}

/// Reads `--json`: a literal, `@path`, or `-` for stdin. Absent means `{}`.
fn json_arg(arg: Option<&str>) -> Result<Value, CmdError> {
    let text = match arg {
        None => return Ok(Value::Object(serde_json::Map::new())),
        Some("-") => {
            let mut text = String::new();
            std::io::stdin()
                .read_to_string(&mut text)
                .map_err(|e| CmdError::new(ErrorCode::Io, format!("could not read stdin: {e}")))?;
            text
        }
        Some(arg) => match arg.strip_prefix('@') {
            Some(path) => std::fs::read_to_string(path).map_err(|e| {
                CmdError::new(ErrorCode::Io, format!("could not read `{path}`: {e}"))
            })?,
            None => arg.to_owned(),
        },
    };
    serde_json::from_str(&text)
        .map_err(|e| CmdError::invalid_args(format!("--json is not valid JSON: {e}")))
}

#[cfg(test)]
mod tests {
    #[test]
    fn cli_is_well_formed() {
        super::cli().debug_assert();
    }

    /// `beezip mount`'s shapes (docs/M18.md §4): one of an archive, `--list`, `--close` or
    /// `--cleanup`.
    #[test]
    fn mount_takes_one_thing_to_do() {
        let parses = |args: &[&str]| {
            let mut line = vec!["beezip", "mount"];
            line.extend(args);
            super::cli().try_get_matches_from(line).is_ok()
        };
        assert!(parses(&["a.zip"]));
        assert!(parses(&["a.zip", "--open", "-p", "pw"]));
        assert!(parses(&["--background", "a.zip"]));
        assert!(parses(&["--list"]));
        assert!(parses(&["--close", "photos"]));
        assert!(parses(&["--close", "photos", "--added", "archive"]));
        assert!(!parses(&["--close", "photos", "--added", "move"]));
        assert!(!parses(&["a.zip", "--added", "archive"]));
        assert!(parses(&["--cleanup"]));
        assert!(!parses(&[]));
        assert!(!parses(&["--list", "a.zip"]));
        assert!(!parses(&["--close", "a", "--cleanup"]));
        assert!(!parses(&["--open", "--list"]));
        assert!(!parses(&["--background"]));
        assert!(!parses(&["--background", "a.zip", "-p", "pw"]));
    }
}
