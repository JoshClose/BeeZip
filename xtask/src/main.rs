//! Repo tasks, run as `cargo xtask <task>` (alias in `.cargo/config.toml`).

mod bigzip;
mod codegen;
mod devcert;
mod dist;
mod filetypes;
mod fixtures;
mod i18n;
mod icons;
mod listing;
mod locales;
mod notices;
mod release;
mod shell;
mod sign;
mod sparse;
mod store;
mod winget;

use std::process::ExitCode;

const USAGE: &str = "usage: cargo xtask <task>

  codegen               regenerate commands.ts and beezip-menu's gen_exts.rs from the registry
  codegen --check       fail if the committed file is out of date
  gen-fixtures          regenerate the malicious corpus in tests/fixtures/malicious
  gen-fixtures --check  fail if the committed corpus is out of date
  dist [--debug] [--version V] [--sign-dev] [--target T]
                        build the Windows installer (target/dist/{release,debug}/bundle/nsis),
                        the portable zip (bundle/portable) and the Store package (bundle/store)
                        as version V [default: the workspace's], for this machine's architecture
                        or, cross-compiled, for T: x86_64-pc-windows-msvc or
                        aarch64-pc-windows-msvc (then in target/dist/T/{release,debug}).
                        BEEZIP_SIGN=none|dev|pfx|artifact signs it through
                        packaging/windows/sign.ps1 [default: none], and adds
                        Windows 11's menu as a signed package; --sign-dev is BEEZIP_SIGN=dev, the
                        dev-cert certificate. With TAURI_SIGNING_PRIVATE_KEY, also the updater's
                        .sig and latest.json
  dev-cert              make (or reuse) the \"CN=BeeZip Dev\" code-signing certificate for
                        --sign-dev, and print the elevated command that trusts it
  shell [--mode classic|modern] [--remove]
                        register this tree's Explorer menu for you, with the debug DLL and
                        beezip-desktop [default: classic]; modern is Windows 11's menu, as a
                        development package (Developer Mode); --remove takes it away
  icons                 regenerate the app's icons (apps/desktop/src-tauri/icons) from
                        packaging/brand/app-icon.svg, with app-icon-16.svg as icon.ico's 16 px
                        image and app-icon-margin.svg for macOS and the 150 px tiles
                        (`pnpm tauri icon`, after pnpm install)
  icons --check         fail if the committed icons are out of date
  file-icons [DIR]      render the icon of every file type BeeZip registers on Windows into DIR
                        [default: target/file-icons], as `dist` does for the installer and
                        the Store package
  bigzip [PATH]         write a zip of a million entries [default: target/bigzip.zip]
  i18n --check          fail if a translation in locales/ lacks a phrase English has, has one it
                        doesn't, uses other values, or doesn't parse, or if the app asks for a
                        phrase English doesn't have (docs/M19.md §3.5)
  store-listing EXPORTED.csv
                        fill the CSV of Store listings Partner Center exported with
                        packaging/store/listing/<tag>.md in each language, into
                        EXPORTED-beezip.csv beside it, for Partner Center's import
  notices               regenerate THIRD_PARTY_NOTICES.md from Cargo.lock and the frontend bundle
                        (cargo-about 0.9.3, after `pnpm --dir apps/desktop build`)
  notices --check       fail if the committed file is out of date
  release --version V   set the version to V in the workspace, the lock files, package.json and
                        tauri.conf.json, before tagging vV; the tree must be clean. It prints the
                        commands to commit and tag, and runs none of them
  release --check-tag TAG
                        fail unless TAG is v and the workspace's version (release.yml)
  winget [--version V] [--local]
                        write the winget manifest of CloseConsulting.BeeZip V [default: the
                        workspace's] into target/winget, with its x64 and arm64 installers, from
                        the vV release on GitHub (draft or published), or with --local from the
                        installers `dist` built here, leaving out one that isn't";

/// `dist`'s flags, in any order.
#[derive(Debug, Default, PartialEq, Eq)]
struct DistArgs<'a> {
    debug: bool,
    version: Option<&'a str>,
    sign_dev: bool,
    target: Option<&'a str>,
}

fn dist_args<'a>(args: &[&'a str]) -> Option<DistArgs<'a>> {
    let mut out = DistArgs::default();
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match *a {
            "--debug" => out.debug = true,
            "--sign-dev" => out.sign_dev = true,
            "--version" => out.version = Some(*it.next()?),
            "--target" => out.target = Some(*it.next()?),
            _ => return None,
        }
    }
    Some(out)
}

/// `winget`'s flags, in any order.
fn winget_args<'a>(args: &[&'a str]) -> Option<winget::WingetArgs<'a>> {
    let mut out = winget::WingetArgs::default();
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match *a {
            "--local" => out.local = true,
            "--version" => out.version = Some(*it.next()?),
            _ => return None,
        }
    }
    Some(out)
}

/// `shell`'s flags: `--mode classic|modern`, `--remove`.
fn shell_args(args: &[&str]) -> Option<(shell::Mode, bool)> {
    let (mut mode, mut remove) = (shell::Mode::Classic, false);
    let mut it = args.iter();
    while let Some(a) = it.next() {
        match *a {
            "--remove" => remove = true,
            "--mode" => {
                mode = match *it.next()? {
                    "classic" => shell::Mode::Classic,
                    "modern" => shell::Mode::Modern,
                    _ => return None,
                }
            }
            _ => return None,
        }
    }
    Some((mode, remove))
}

fn main() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let args: Vec<&str> = args.iter().map(String::as_str).collect();
    let usage = || {
        eprintln!("{USAGE}");
        ExitCode::from(2)
    };
    let result = match args.as_slice() {
        ["codegen"] => codegen::run(false),
        ["codegen", "--check"] => codegen::run(true),
        ["gen-fixtures"] => fixtures::run(false),
        ["gen-fixtures", "--check"] => fixtures::run(true),
        ["dist", rest @ ..] => match dist_args(rest) {
            Some(d) => dist::run(d.debug, d.version, d.sign_dev, d.target),
            None => return usage(),
        },
        ["dev-cert"] => devcert::run(),
        ["shell", rest @ ..] => match shell_args(rest) {
            Some((mode, remove)) => shell::run(mode, remove),
            None => return usage(),
        },
        ["i18n", "--check"] => i18n::run(),
        ["icons"] => icons::run(false),
        ["icons", "--check"] => icons::run(true),
        ["file-icons"] => filetypes::run(None),
        ["file-icons", dir] => filetypes::run(Some(dir)),
        ["bigzip"] => bigzip::run(None),
        ["bigzip", path] => bigzip::run(Some(path)),
        ["store-listing", exported] => listing::run(exported),
        ["notices"] => notices::run(false),
        ["notices", "--check"] => notices::run(true),
        ["release", "--version", version] => release::run(version),
        ["release", "--check-tag", tag] => release::check_tag(tag),
        ["winget", rest @ ..] => match winget_args(rest) {
            Some(w) => winget::run(w),
            None => return usage(),
        },
        _ => return usage(),
    };
    match result {
        Ok(()) => ExitCode::SUCCESS,
        Err(err) => {
            eprintln!("error: {err:#}");
            ExitCode::FAILURE
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn flags_in_any_order() {
        assert_eq!(
            dist_args(&["--sign-dev", "--version", "0.1.1", "--debug"]),
            Some(DistArgs {
                debug: true,
                version: Some("0.1.1"),
                sign_dev: true,
                target: None
            })
        );
        assert_eq!(
            dist_args(&["--target", "aarch64-pc-windows-msvc", "--sign-dev"]),
            Some(DistArgs {
                sign_dev: true,
                target: Some("aarch64-pc-windows-msvc"),
                ..DistArgs::default()
            })
        );
        assert_eq!(dist_args(&["--version"]), None);
        assert_eq!(dist_args(&["--target"]), None);
        assert_eq!(
            shell_args(&["--remove"]),
            Some((shell::Mode::Classic, true))
        );
        assert_eq!(
            shell_args(&["--mode", "modern"]),
            Some((shell::Mode::Modern, false))
        );
        assert_eq!(shell_args(&["--mode", "fancy"]), None);
        assert_eq!(
            winget_args(&["--local", "--version", "0.1.0"]),
            Some(winget::WingetArgs {
                version: Some("0.1.0"),
                local: true
            })
        );
        assert_eq!(
            winget_args(&["--local"]),
            Some(winget::WingetArgs {
                version: None,
                local: true
            }),
            "the workspace's version"
        );
        assert_eq!(winget_args(&["--version"]), None);
        assert_eq!(winget_args(&["--draft"]), None);
    }
}
