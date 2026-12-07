//! `cargo xtask dist` on macOS (docs/M6.md §9.7): the app and its disk image, arm64.
//!
//! 1. The CLI is built into `target/dist-cli` and goes in the app at `Contents/MacOS/bin/beezip`:
//!    APFS ignores case, so `MacOS/beezip` would be the app's own `MacOS/BeeZip`. `open.rs`'s
//!    `cli_program` finds it there for "Copy as CLI".
//! 2. Tauri signs only the app's main binary, so the CLI is signed first, with the identity in
//!    `APPLE_SIGNING_IDENTITY` (a Developer ID, hardened runtime and a timestamp) or ad hoc (`-`)
//!    without one; Tauri then signs the app the same way (`signingIdentity`, which that variable
//!    overrides). An ad-hoc app downloaded on macOS 15 or later opens only after System Settings ›
//!    Privacy & Security › Open Anyway. Both carry `packaging/macos/entitlements.plist`, which
//!    lets the hardened runtime load wimlib's library from Homebrew or MacPorts for LZMS
//!    (docs/M22.md §3.2).
//! 3. `target/dist/tauri.dist.json` is written from `packaging/macos/tauri.dist.json`, with the
//!    CLI, the notices and the file associations, each naming its content type where macOS
//!    declares one ([`UTI`]).
//! 4. `pnpm tauri build --bundles app,dmg`, then `codesign --verify --deep --strict` of the app.
//! 5. With `TAURI_SIGNING_PRIVATE_KEY`, Tauri also makes `BeeZip.app.tar.gz` and its `.sig`, the
//!    updater's bundle; they're copied to versioned names for the release, and `latest.json` is
//!    written beside them (`darwin-aarch64-app`, the key the updater looks for first).
//! 6. With App Store Connect's key for notarization (`APPLE_API_ISSUER`, `APPLE_API_KEY`, the
//!    key's id, and `APPLE_API_KEY_PATH`, its `.p8`), Tauri notarizes the app and staples its
//!    ticket; the disk image is then signed, notarized and stapled here, so a Mac that's offline
//!    the first time opens it too (docs/M22.md §3.1). The key needs a Developer ID.

use std::{path::Path, process::Command};

use anyhow::{Context, bail};
use serde_json::{Value, json};

use crate::locales;

use super::{
    Os, Updatable, associations, build_cli, check, pnpm, profile, sig, slashes, template, updater,
    write_latest_json, write_overlay,
};

// What macOS opens itself is `beezip_commands::associations`', where the app finds it too.
pub use beezip_commands::associations::MACOS_OWNS as SYSTEM_OWNS;

/// The content types (UTIs) macOS declares for associated extensions, as macOS 26.7 on CI's
/// runner reported them (`UTType(filenameExtension:)`, docs/M6.md §16). The others have only
/// dynamic types, so their associations name the extension alone.
const UTI: &[(&str, &str)] = &[
    ("7z", "org.7-zip.7-zip-archive"),
    ("bz2", "public.bzip2-archive"),
    ("cab", "com.microsoft.cab"),
    ("cpio", "public.cpio-archive"),
    ("gz", "org.gnu.gnu-zip-archive"),
    ("tar", "public.tar-archive"),
    ("tbz", "public.tar-bzip2-archive"),
    ("tbz2", "public.tar-bzip2-archive"),
    ("tgz", "org.gnu.gnu-zip-tar-archive"),
    ("txz", "org.tukaani.tar-xz-archive"),
    ("xar", "com.apple.xar-archive"),
    ("xz", "org.tukaani.xz-archive"),
    ("z", "public.z-archive"),
    ("zip", "public.zip-archive"),
];

/// `ext`'s content type, if macOS declares one.
pub fn content_type(ext: &str) -> Option<&'static str> {
    UTI.iter().find(|(e, _)| *e == ext).map(|(_, u)| *u)
}

/// Where the CLI goes, under `Contents/`.
const CLI_IN_APP: &str = "MacOS/bin/beezip";

/// The app's and the CLI's entitlements, from the workspace's root.
const ENTITLEMENTS: &str = "packaging/macos/entitlements.plist";

/// The identity everything is signed with: `APPLE_SIGNING_IDENTITY`, or ad hoc.
fn identity(env: &dyn Fn(&str) -> Option<String>) -> String {
    set(env, "APPLE_SIGNING_IDENTITY").unwrap_or_else(|| "-".into())
}

/// The variables Tauri reads to sign and notarize the app. One set but blank, as release.yml
/// passes them without a Developer ID, would be Tauri's identity `""`: codesign's "no identity
/// found", where ad hoc was meant.
const TAURI_APPLE_VARS: [&str; 4] = [
    "APPLE_SIGNING_IDENTITY",
    "APPLE_API_ISSUER",
    "APPLE_API_KEY",
    "APPLE_API_KEY_PATH",
];

/// Those of [`TAURI_APPLE_VARS`] that Tauri's build mustn't see: unset or blank.
fn blank_apple_vars(env: &dyn Fn(&str) -> Option<String>) -> Vec<&'static str> {
    TAURI_APPLE_VARS
        .into_iter()
        .filter(|n| set(env, n).is_none())
        .collect()
}

/// `name`'s value, unless it's unset or blank.
fn set(env: &dyn Fn(&str) -> Option<String>, name: &str) -> Option<String> {
    env(name)
        .map(|v| v.trim().to_owned())
        .filter(|v| !v.is_empty())
}

/// `codesign`'s arguments for `identity`: a Developer ID gets the hardened runtime and a
/// timestamp, which notarization requires; an ad-hoc signature can have neither timestamp.
/// Either way the CLI gets the app's entitlements.
fn codesign_args(identity: &str, entitlements: &Path) -> Vec<String> {
    let mut args = vec![
        "--force".into(),
        "--sign".into(),
        identity.into(),
        "--identifier".into(),
        "app.beezip.cli".into(),
        "--entitlements".into(),
        entitlements.display().to_string(),
    ];
    if identity == "-" {
        args.push("--timestamp=none".into());
    } else {
        args.extend(["--options".into(), "runtime".into(), "--timestamp".into()]);
    }
    args
}

/// App Store Connect's API key, which notarizes (docs/M22.md §3.1): the issuer's id, the key's
/// id and its `.p8` file. Tauri reads the same three variables for the app.
#[derive(Debug, PartialEq)]
struct NotaryKey {
    issuer: String,
    id: String,
    path: String,
}

/// The notary key, when its three variables are set; none of them set means no notarizing,
/// and some but not all is a mistake, as is a key without a Developer ID to notarize.
fn notary_key(
    env: &dyn Fn(&str) -> Option<String>,
    identity: &str,
) -> anyhow::Result<Option<NotaryKey>> {
    let names = ["APPLE_API_ISSUER", "APPLE_API_KEY", "APPLE_API_KEY_PATH"];
    let [issuer, id, path] = names.map(|n| set(env, n));
    match (issuer, id, path) {
        (None, None, None) => Ok(None),
        (Some(issuer), Some(id), Some(path)) => {
            if identity == "-" {
                bail!("notarizing needs a Developer ID: APPLE_SIGNING_IDENTITY isn't set");
            }
            Ok(Some(NotaryKey { issuer, id, path }))
        }
        _ => bail!("notarizing needs all of {}", names.join(", ")),
    }
}

/// `xcrun notarytool submit`'s arguments: `file` sent with `key`, waiting for Apple's answer,
/// which comes back as JSON.
fn notarytool_args(key: &NotaryKey, file: &Path) -> Vec<String> {
    vec![
        "notarytool".into(),
        "submit".into(),
        file.display().to_string(),
        "--key".into(),
        key.path.clone(),
        "--key-id".into(),
        key.id.clone(),
        "--issuer".into(),
        key.issuer.clone(),
        "--wait".into(),
        "--output-format".into(),
        "json".into(),
    ]
}

/// The disk image signed with `identity`, notarized with `key` and its ticket stapled to it.
/// Apple's log is printed when it refuses.
fn notarize_disk_image(dmg: &Path, identity: &str, key: &NotaryKey) -> anyhow::Result<()> {
    println!("signing the disk image");
    check(
        Command::new("codesign")
            .args(["--force", "--sign", identity, "--timestamp"])
            .arg(dmg)
            .status(),
        "codesign of the disk image",
    )?;
    println!("notarizing the disk image (this waits for Apple)");
    let out = Command::new("xcrun")
        .args(notarytool_args(key, dmg))
        .output()
        .context("running xcrun notarytool")?;
    let answer: Value = serde_json::from_slice(&out.stdout).with_context(|| {
        format!(
            "notarytool's answer isn't JSON: {}{}",
            String::from_utf8_lossy(&out.stdout),
            String::from_utf8_lossy(&out.stderr)
        )
    })?;
    let status = answer["status"].as_str().unwrap_or_default();
    println!("notarytool: {answer}");
    if status != "Accepted" {
        if let Some(submission) = answer["id"].as_str() {
            let _ = Command::new("xcrun")
                .args(["notarytool", "log", submission, "--key", &key.path])
                .args(["--key-id", &key.id, "--issuer", &key.issuer])
                .status();
        }
        bail!("Apple didn't accept the disk image: {status}");
    }
    check(
        Command::new("xcrun")
            .args(["stapler", "staple"])
            .arg(dmg)
            .status(),
        "stapling the disk image's ticket",
    )
}

/// The overlay for Tauri: the template, the version, the CLI, the notices, the associations and
/// the updater's part.
fn config(
    root: &Path,
    cli: &Path,
    version: &str,
    env: &dyn Fn(&str) -> Option<String>,
) -> anyhow::Result<Value> {
    let mut config = template(root, "macos")?;
    config["version"] = json!(version);
    let bundle = config
        .get_mut("bundle")
        .context("the template has no `bundle`")?;
    bundle["macOS"]["files"] = json!({ CLI_IN_APP: slashes(cli) });
    bundle["macOS"]["entitlements"] = json!(slashes(&root.join(ENTITLEMENTS)));
    let mut resources = serde_json::Map::new();
    resources.insert(
        slashes(&root.join("THIRD_PARTY_NOTICES.md")),
        json!("THIRD_PARTY_NOTICES.md"),
    );
    // The document types' names in each other language (docs/M19.md §4).
    let strings_dir = root.join("target/dist/macos-strings");
    for tag in locales::languages()
        .iter()
        .filter(|t| **t != beezip_i18n::ENGLISH)
    {
        let file = strings_dir
            .join(locales::lproj(tag))
            .join(INFO_PLIST_STRINGS);
        std::fs::create_dir_all(file.parent().unwrap_or(&strings_dir))?;
        std::fs::write(&file, info_plist_strings(tag)?)
            .with_context(|| format!("writing {}", file.display()))?;
        resources.insert(
            slashes(&file),
            json!(format!("{}/{INFO_PLIST_STRINGS}", locales::lproj(tag))),
        );
    }
    bundle["resources"] = Value::Object(resources);
    bundle["fileAssociations"] = Value::Array(associations(Os::Mac)?);
    updater(root, &mut config, env)?;
    Ok(config)
}

/// The file that translates an app's Info.plist in a language's `.lproj` folder.
const INFO_PLIST_STRINGS: &str = "InfoPlist.strings";

/// `<tag>.lproj/InfoPlist.strings`: each document type's name, which Info.plist gives in
/// English, in `tag`. Finder shows a type's name from here, by its English name.
fn info_plist_strings(tag: &str) -> anyhow::Result<String> {
    let english = super::descriptions_in(Os::Mac, beezip_i18n::ENGLISH)?;
    let theirs = super::descriptions_in(Os::Mac, tag)?;
    let quoted = |s: &str| format!("\"{}\"", s.replace('\\', "\\\\").replace('"', "\\\""));
    let mut text = format!(
        "/* Generated by `cargo xtask dist` from locales/{tag}/shell.ftl (docs/M19.md §4). */\n"
    );
    let mut done = std::collections::BTreeSet::new();
    for (en, them) in english.iter().zip(&theirs) {
        if en.ext != them.ext {
            bail!("the types in English and in {tag} differ at .{}", en.ext);
        }
        // Types that share a name share its line.
        if done.insert(en.description.clone()) {
            text.push_str(&format!(
                "{} = {};\n",
                quoted(&en.description),
                quoted(&them.description)
            ));
        }
    }
    Ok(text)
}

pub fn run(root: &Path, debug: bool, version: &str) -> anyhow::Result<()> {
    let env = |name: &str| std::env::var(name).ok();
    let profile = profile(debug);
    let identity = identity(&env);
    if identity == "-" {
        println!("signing ad hoc (no APPLE_SIGNING_IDENTITY)");
    } else {
        println!("signing as {identity}");
    }
    let notary = notary_key(&env, &identity)?;
    if notary.is_some() {
        println!("notarizing with App Store Connect's key");
    }

    println!("building the CLI ({profile})");
    let cli = build_cli(root, debug, &["beezip-cli"])?.join("beezip");
    if !cli.is_file() {
        bail!("{} wasn't built", cli.display());
    }
    check(
        Command::new("codesign")
            .args(codesign_args(&identity, &root.join(ENTITLEMENTS)))
            .arg(&cli)
            .status(),
        "codesign of the CLI",
    )?;

    let dir = root.join("target/dist");
    std::fs::create_dir_all(&dir)?;
    let config_path = dir.join("tauri.dist.json");
    write_overlay(&config(root, &cli, version, &env)?, &config_path)?;

    let bundle = dir.join(profile).join("bundle");
    let app = bundle.join("macos/BeeZip.app");
    let updatable = bundle.join(format!("macos/BeeZip_{version}_aarch64.app.tar.gz"));
    // What an earlier build left would describe another build.
    for stale in [
        app.clone(),
        updatable.clone(),
        sig(&updatable),
        bundle.join("macos").join(super::LATEST_JSON),
    ] {
        if stale.is_dir() {
            std::fs::remove_dir_all(&stale)?;
        } else if stale.exists() {
            std::fs::remove_file(&stale)?;
        }
    }

    println!("building the app and its disk image ({profile})");
    let mut tauri = pnpm();
    tauri
        .current_dir(root.join("apps/desktop"))
        .env("CARGO_TARGET_DIR", &dir)
        .args(["tauri", "build", "--bundles", "app,dmg", "--config"])
        .arg(&config_path);
    // Without them Tauri signs with the config's `signingIdentity`, ad hoc.
    for name in blank_apple_vars(&env) {
        tauri.env_remove(name);
    }
    if debug {
        tauri.arg("--debug");
    }
    check(tauri.status(), "pnpm tauri build")?;

    if !app.join("Contents").join(CLI_IN_APP).is_file() {
        bail!("{} has no {CLI_IN_APP}", app.display());
    }
    check(
        Command::new("codesign")
            .args(["--verify", "--deep", "--strict", "--verbose=2"])
            .arg(&app)
            .status(),
        "codesign --verify of the app",
    )?;
    let dmg = bundle
        .join("dmg")
        .join(format!("BeeZip_{version}_aarch64.dmg"));
    if !dmg.is_file() {
        bail!("no disk image at {}", dmg.display());
    }
    if let Some(key) = &notary {
        notarize_disk_image(&dmg, &identity, key)?;
    }
    println!("app: {}", app.display());
    println!("disk image: {}", dmg.display());

    // The updater's bundle, under a name of its own in the release.
    let made = bundle.join("macos/BeeZip.app.tar.gz");
    if sig(&made).is_file() {
        std::fs::copy(&made, &updatable)?;
        std::fs::copy(sig(&made), sig(&updatable))?;
        write_latest_json(
            version,
            &[Updatable {
                key: "darwin-aarch64-app",
                file: &updatable,
            }],
            &bundle.join("macos"),
        )?;
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    #[test]
    fn info_plist_strings_name_the_types_by_their_english_names() {
        if !cfg!(debug_assertions) {
            return;
        }
        let text = info_plist_strings(beezip_i18n::PSEUDO).unwrap();
        assert!(
            text.contains("\n\"ZIP archive\" = \"[ŽÎÞ áŕçĥîṽé"),
            "{text}"
        );
        // The codec's own name stays as it is.
        assert!(
            text.contains("\n\"gzip compressed file\" = \"[gzip çöɱþŕéššéð"),
            "{text}"
        );
        assert_eq!(text.matches("\"ZIP archive\" =").count(), 1, "{text}");
    }

    #[test]
    fn ad_hoc_unless_an_identity_is_named() {
        let none = |_: &str| None;
        assert_eq!(identity(&none), "-");
        let blank = |_: &str| Some("  ".to_owned());
        assert_eq!(identity(&blank), "-");
        let named = |_: &str| Some("Developer ID Application: X (TEAM)".to_owned());
        assert_eq!(identity(&named), "Developer ID Application: X (TEAM)");
        let ent = Path::new("/r/packaging/macos/entitlements.plist");
        assert_eq!(
            codesign_args("-", ent),
            [
                "--force",
                "--sign",
                "-",
                "--identifier",
                "app.beezip.cli",
                "--entitlements",
                "/r/packaging/macos/entitlements.plist",
                "--timestamp=none"
            ]
        );
        assert_eq!(
            codesign_args("Developer ID Application: X (TEAM)", ent)[7..],
            ["--options", "runtime", "--timestamp"]
        );
    }

    #[test]
    fn tauri_sees_no_blank_apple_variable() {
        let none = |_: &str| None;
        assert_eq!(blank_apple_vars(&none), TAURI_APPLE_VARS);
        // release.yml's, without a Developer ID.
        let blank = |_: &str| Some(String::new());
        assert_eq!(blank_apple_vars(&blank), TAURI_APPLE_VARS);
        let all = |n: &str| Some(format!("{n}-value"));
        assert!(blank_apple_vars(&all).is_empty());
        let identity_only =
            |n: &str| (n == "APPLE_SIGNING_IDENTITY").then(|| "Developer ID Application: X".into());
        assert_eq!(
            blank_apple_vars(&identity_only),
            ["APPLE_API_ISSUER", "APPLE_API_KEY", "APPLE_API_KEY_PATH"]
        );
    }

    #[test]
    fn notarizing_takes_all_three_variables_and_a_developer_id() {
        let id = "Developer ID Application: X (TEAM)";
        let none = |_: &str| None;
        assert_eq!(notary_key(&none, id).unwrap(), None);
        let all = |n: &str| Some(format!("{n}-value"));
        let key = notary_key(&all, id).unwrap().unwrap();
        assert_eq!(
            key,
            NotaryKey {
                issuer: "APPLE_API_ISSUER-value".into(),
                id: "APPLE_API_KEY-value".into(),
                path: "APPLE_API_KEY_PATH-value".into(),
            }
        );
        // Some but not all, or a key with nothing but an ad-hoc signature to notarize.
        let two = |n: &str| (n != "APPLE_API_KEY_PATH").then(|| "v".to_owned());
        let e = notary_key(&two, id).unwrap_err().to_string();
        assert!(e.contains("APPLE_API_KEY_PATH"), "{e}");
        assert!(notary_key(&all, "-").is_err());

        let args = notarytool_args(&key, Path::new("/b/BeeZip_1.0.0_aarch64.dmg"));
        assert_eq!(
            args[..3],
            ["notarytool", "submit", "/b/BeeZip_1.0.0_aarch64.dmg"]
        );
        for pair in [
            ["--key", "APPLE_API_KEY_PATH-value"],
            ["--key-id", "APPLE_API_KEY-value"],
            ["--issuer", "APPLE_API_ISSUER-value"],
            ["--output-format", "json"],
        ] {
            assert!(args.windows(2).any(|w| w == pair), "{pair:?} in {args:?}");
        }
        assert!(args.contains(&"--wait".to_owned()));
    }

    #[test]
    fn the_overlay_has_the_cli_the_notices_and_the_associations() {
        let root = crate::codegen::workspace_root();
        let env = |_: &str| None;
        let cli = Path::new("/x/target/dist-cli/release/beezip");
        let c = config(&root, cli, "1.2.3", &env).unwrap();
        assert_eq!(c["version"], "1.2.3");
        assert_eq!(c["mainBinaryName"], "BeeZip");
        assert_eq!(c["bundle"]["macOS"]["signingIdentity"], "-");
        let ent = c["bundle"]["macOS"]["entitlements"].as_str().unwrap();
        assert!(ent.ends_with("packaging/macos/entitlements.plist"), "{ent}");
        assert!(root.join(ENTITLEMENTS).is_file());
        assert_eq!(
            c["bundle"]["macOS"]["files"][CLI_IN_APP],
            "/x/target/dist-cli/release/beezip"
        );
        let resources = c["bundle"]["resources"].as_object().unwrap();
        // The notices, and each other language's names for the document types.
        assert_eq!(resources.len(), locales::languages().len());
        assert_eq!(
            resources
                .values()
                .filter(|v| *v == "THIRD_PARTY_NOTICES.md")
                .count(),
            1
        );
        assert!(
            resources
                .values()
                .any(|v| v == "de.lproj/InfoPlist.strings")
        );
        let list = c["bundle"]["fileAssociations"].as_array().unwrap();
        let exts: Vec<&str> = list.iter().map(|a| a["ext"][0].as_str().unwrap()).collect();
        for want in [
            "zip", "bhive", "7z", "rar", "tar", "gz", "xz", "zst", "cab", "xar", "001",
        ] {
            assert!(exts.contains(&want), "{want} is missing");
        }
        for not in SYSTEM_OWNS {
            assert!(!exts.contains(not), "{not} is macOS's");
        }
        // A name macOS can show, not a Windows class name.
        let zip = list.iter().find(|a| a["ext"][0] == "zip").unwrap();
        assert_eq!(zip["name"], "ZIP archive");
        assert_eq!(super::super::null_at(&c, ""), None);
    }

    #[test]
    fn every_content_type_is_for_an_associated_extension() {
        let exts: Vec<String> = associations(Os::Mac)
            .unwrap()
            .iter()
            .map(|a| a["ext"][0].as_str().unwrap().to_owned())
            .collect();
        for (ext, uti) in UTI {
            assert!(
                exts.iter().any(|e| e == ext),
                "{ext} ({uti}) isn't associated"
            );
        }
    }
}
