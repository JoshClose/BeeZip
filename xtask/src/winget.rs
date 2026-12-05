//! `cargo xtask winget [--version V] [--local]`: the winget manifest for `CloseConsulting.BeeZip`
//! (docs/M6.md §9.6), its three files (version, default locale en-US, installer) in schema
//! 1.12.0, from the templates in `packaging/winget/`, written to
//! `target/winget/manifests/c/CloseConsulting/BeeZip/<V>/`, the folder they take in
//! microsoft/winget-pkgs.
//!
//! The package's Publisher (twice) is the installer's, `bundle.publisher` in
//! `packaging/windows/tauri.dist.json`, which Apps & features shows; the tests check they match.
//!
//! - The version is the workspace's unless `--version` says otherwise.
//! - The installer manifest lists two installers, x64 and arm64 (docs/M20.md §3.4), and winget
//!   installs the one for the PC's processor: `BeeZip_<V>_x64-setup.exe` and
//!   `BeeZip_<V>_arm64-setup.exe`, as Tauri names them.
//! - Each installer's SHA-256 comes from the GitHub release vV, draft or published (`gh`, signed
//!   in), which must hold both. With `--local` it comes from the installers `xtask dist` built
//!   here (release, else debug; for this machine's processor, or with `--target`), as CI does to
//!   validate the manifest. CI's runners build one architecture each, so `--local` leaves out an
//!   installer that isn't built here and says so: a made-up hash would give a manifest that looks
//!   real and isn't, and the rest of it is still checked.
//! - Each URL is always where the release serves it once published (a draft's assets have a
//!   temporary one).
//! - The extensions are `xtask dist`'s associations, so the three lists never differ.
//!
//! Submitting the manifest to winget-pkgs is the user's (docs/M6.md §14).

use std::path::{Path, PathBuf};
use std::process::Command;

use anyhow::{Context, bail};
use serde_json::Value;
use sha2::{Digest, Sha256};

use crate::codegen::workspace_root;
use crate::{dist, release};

/// `winget`'s flags.
#[derive(Debug, Default, PartialEq, Eq)]
pub struct WingetArgs<'a> {
    /// The workspace's version when not given.
    pub version: Option<&'a str>,
    /// From the installer `xtask dist` built here, not from the GitHub release.
    pub local: bool,
}

/// The templates, from the workspace root, and the files they become.
const TEMPLATES: &str = "packaging/winget";
const FILES: [&str; 3] = [
    "CloseConsulting.BeeZip.yaml",
    "CloseConsulting.BeeZip.locale.en-US.yaml",
    "CloseConsulting.BeeZip.installer.yaml",
];
/// The package's identifier: fixed once submitted, as winget keys upgrades on it.
const PACKAGE: &str = "CloseConsulting.BeeZip";
/// Where the manifests go, under `target/winget`: winget-pkgs' own layout.
const OUT: [&str; 6] = [
    "target",
    "winget",
    "manifests",
    "c",
    "CloseConsulting",
    "BeeZip",
];

pub fn run(args: WingetArgs) -> anyhow::Result<()> {
    let root = workspace_root();
    let version = match args.version {
        Some(v) => v.to_owned(),
        None => release::workspace_version(&root)?,
    };
    release::check_version(&version)?;
    let view = if args.local {
        None
    } else {
        Some(release_view(&version)?)
    };
    // The installers in the manifest's order, x64 then ARM64. winget's `Architecture` for each is
    // the name in its file's name (`dist::Arch::name`).
    let mut installers = Vec::new();
    for a in dist::Arch::ALL {
        let arch = a.name();
        let name = dist::installer_name(&version, a);
        let sha256 = match &view {
            Some(view) => from_release(&version, view, &name)?,
            None => match local_installer(&root, &name, a.triple()) {
                Some(built) => {
                    println!("the {arch} installer: {}", built.display());
                    sha256_file(&built)?
                }
                None => {
                    println!(
                        "no {name} under target/dist: the manifest leaves the {arch} installer \
                         out (`cargo xtask dist` builds it)"
                    );
                    continue;
                }
            },
        };
        installers.push(Installer {
            arch,
            url: release::download_url(&version, &name),
            sha256,
        });
    }
    if installers.is_empty() {
        bail!(
            "no installer under target/dist/{{release,debug}} or target/dist/<target>/…: run \
             `cargo xtask dist` first"
        );
    }
    let extensions: Vec<String> = dist::associations(dist::Os::Windows)?
        .iter()
        .filter_map(|a| a["ext"][0].as_str().map(str::to_owned))
        .collect();
    let fill = Fill {
        version: &version,
        installers: &installers,
        release_notes_url: &release::release_url(&version),
        repo_url: &release::repo_url(),
        extensions: &extensions,
    };

    let out = OUT
        .iter()
        .fold(root.clone(), |p, part| p.join(part))
        .join(&version);
    if out.exists() {
        std::fs::remove_dir_all(&out).with_context(|| format!("emptying {}", out.display()))?;
    }
    std::fs::create_dir_all(&out)?;
    for file in FILES {
        let template = root.join(TEMPLATES).join(file);
        let text = std::fs::read_to_string(&template)
            .with_context(|| format!("reading {}", template.display()))?;
        let text = render(&text, &fill).with_context(|| format!("filling in {file}"))?;
        std::fs::write(out.join(file), text)?;
    }
    println!("wrote {PACKAGE} {version} to {}", out.display());
    println!(
        "check it with `winget validate --manifest {}`; submitting it to microsoft/winget-pkgs \
         is yours, once the release is published",
        out.display()
    );
    Ok(())
}

/// One of the manifest's installers.
struct Installer {
    /// winget's `Architecture`: `x64` or `arm64`.
    arch: &'static str,
    url: String,
    /// Hex, upper case, as winget-pkgs writes it.
    sha256: String,
}

/// What the templates' placeholders become.
struct Fill<'a> {
    version: &'a str,
    installers: &'a [Installer],
    release_notes_url: &'a str,
    repo_url: &'a str,
    extensions: &'a [String],
}

/// A template filled in, without its `##` notes.
fn render(template: &str, fill: &Fill) -> anyhow::Result<String> {
    if fill.extensions.is_empty() {
        bail!("no file extensions");
    }
    if fill.installers.is_empty() {
        bail!("no installers");
    }
    let installers: Vec<String> = fill
        .installers
        .iter()
        .map(|i| {
            format!(
                "- Architecture: {}\n  InstallerUrl: {}\n  InstallerSha256: {}",
                i.arch, i.url, i.sha256
            )
        })
        .collect();
    let extensions: Vec<String> = fill
        .extensions
        .iter()
        .map(|e| format!("- {}", yaml_scalar(e)))
        .collect();
    let mut out = String::new();
    for line in template.lines().filter(|l| !l.starts_with("##")) {
        out.push_str(line);
        out.push('\n');
    }
    let out = out
        .replace("{{VERSION}}", fill.version)
        .replace("{{INSTALLERS}}", &installers.join("\n"))
        .replace("{{RELEASE_NOTES_URL}}", fill.release_notes_url)
        .replace("{{REPO_URL}}", fill.repo_url)
        .replace("{{FILE_EXTENSIONS}}", &extensions.join("\n"));
    if let Some(at) = out.find("{{") {
        bail!("an unknown placeholder at byte {at}");
    }
    Ok(out)
}

/// An extension as a YAML scalar that stays a string: `001` would be a number and `no` false,
/// so anything but a word starting with a letter is quoted.
fn yaml_scalar(text: &str) -> String {
    const KEYWORDS: &[&str] = &[
        "y", "n", "yes", "no", "on", "off", "true", "false", "null", "nan", "inf",
    ];
    let word = text.starts_with(|c: char| c.is_ascii_alphabetic())
        && text.chars().all(|c| c.is_ascii_alphanumeric())
        && !KEYWORDS.contains(&text.to_ascii_lowercase().as_str());
    if word {
        text.to_owned()
    } else {
        format!("'{}'", text.replace('\'', "''"))
    }
}

/// The installer `name` that `xtask dist` built here: the release build's, else the debug one's,
/// built for this machine's processor (`target/dist/<profile>/…`) or with `--target target`
/// (`target/dist/<target>/<profile>/…`). Its name says its architecture.
fn local_installer(root: &Path, name: &str, target: &str) -> Option<PathBuf> {
    let dist = root.join("target").join("dist");
    ["release", "debug"]
        .iter()
        .flat_map(|profile| [dist.join(profile), dist.join(target).join(profile)])
        .map(|dir| dir.join("bundle").join("nsis").join(name))
        .find(|p| p.is_file())
}

fn sha256_file(path: &Path) -> anyhow::Result<String> {
    let bytes = std::fs::read(path).with_context(|| format!("reading {}", path.display()))?;
    Ok(hex_upper(&Sha256::digest(&bytes)))
}

fn hex_upper(bytes: &[u8]) -> String {
    bytes.iter().map(|b| format!("{b:02X}")).collect()
}

/// The GitHub release vV, draft or published, as `gh release view` describes it.
fn release_view(version: &str) -> anyhow::Result<Value> {
    let tag = format!("v{version}");
    let out = Command::new("gh")
        .args(["release", "view", &tag, "--repo", release::REPO])
        .args(["--json", "assets,isDraft"])
        .output()
        .context("starting gh (GitHub's CLI), which reads the release")?;
    if !out.status.success() {
        bail!(
            "gh release view {tag} failed: {}(is there a release {tag}, and is gh signed in?)",
            String::from_utf8_lossy(&out.stderr)
        );
    }
    let view: Value = serde_json::from_slice(&out.stdout).context("reading gh's answer")?;
    let state = if view["isDraft"] == true {
        "draft"
    } else {
        "published"
    };
    println!("the installers: from the {state} release {tag}");
    Ok(view)
}

/// An installer's SHA-256 from the GitHub release vV (`view`): the digest GitHub keeps for the
/// asset, or else the asset itself, downloaded and hashed.
fn from_release(version: &str, view: &Value, installer: &str) -> anyhow::Result<String> {
    if let Some(sha) = asset_sha256(view, installer)? {
        println!("{installer}: {sha}");
        return Ok(sha);
    }
    let tag = format!("v{version}");
    let dir = std::env::temp_dir().join(format!("beezip-winget-{}", std::process::id()));
    std::fs::create_dir_all(&dir)?;
    let status = Command::new("gh")
        .args(["release", "download", &tag, "--repo", release::REPO])
        .args(["--pattern", installer, "--clobber", "--dir"])
        .arg(&dir)
        .status()
        .context("starting gh")?;
    let sha = if status.success() {
        sha256_file(&dir.join(installer))
    } else {
        Err(anyhow::anyhow!(
            "gh release download {tag} {installer} failed: {status}"
        ))
    };
    let _ = std::fs::remove_dir_all(&dir);
    sha
}

/// The SHA-256 GitHub reports for the release's asset `name`, if it reports one; an error if the
/// release has no such asset (a release before 1.0.0 has no installer, nor one before ARM64 an
/// arm64 one).
fn asset_sha256(view: &Value, name: &str) -> anyhow::Result<Option<String>> {
    let asset = view["assets"]
        .as_array()
        .into_iter()
        .flatten()
        .find(|a| a["name"] == name)
        .with_context(|| format!("the release has no {name}: winget needs both installers"))?;
    Ok(asset["digest"]
        .as_str()
        .and_then(|d| d.strip_prefix("sha256:"))
        .filter(|h| h.len() == 64 && h.bytes().all(|b| b.is_ascii_hexdigit()))
        .map(str::to_ascii_uppercase))
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use serde_json::json;

    use super::*;

    const X64_SHA: &str = "21D6FB8954E5BE5694839C9CFB1CAE8AF701E781D7F4150FD384520049BEEC67";
    const ARM64_SHA: &str = "BA7816BF8F01CFEA414140DE5DAE2223B00361A396177A9CB410FF61F20015AD";

    /// Both installers of 1.2.3, as a release has them.
    fn installers() -> Vec<Installer> {
        [(dist::Arch::X64, X64_SHA), (dist::Arch::Arm64, ARM64_SHA)]
            .map(|(arch, sha)| Installer {
                arch: arch.name(),
                url: release::download_url("1.2.3", &dist::installer_name("1.2.3", arch)),
                sha256: sha.into(),
            })
            .into()
    }

    fn fill<'a>(installers: &'a [Installer], extensions: &'a [String]) -> Fill<'a> {
        Fill {
            version: "1.2.3",
            installers,
            release_notes_url: "https://github.com/JoshClose/BeeZip/releases/tag/v1.2.3",
            repo_url: "https://github.com/JoshClose/BeeZip",
            extensions,
        }
    }

    fn template(file: &str) -> String {
        std::fs::read_to_string(workspace_root().join(TEMPLATES).join(file)).unwrap()
    }

    fn rendered() -> Vec<(&'static str, String)> {
        let extensions: Vec<String> = ["001", "7z", "no", "zip"].map(String::from).to_vec();
        let installers = installers();
        FILES
            .iter()
            .map(|f| {
                (
                    *f,
                    render(&template(f), &fill(&installers, &extensions)).unwrap(),
                )
            })
            .collect()
    }

    /// A top-level `Key: value` line's value.
    fn field<'a>(text: &'a str, key: &str) -> Option<&'a str> {
        text.lines()
            .find_map(|l| l.strip_prefix(&format!("{key}: ")))
            .map(str::trim)
    }

    #[test]
    fn every_file_is_schema_1_12_and_this_version() {
        for (file, text) in rendered() {
            assert!(!text.contains("{{"), "{file}");
            assert!(
                !text.contains("##"),
                "{file}: the template's notes stay out"
            );
            assert_eq!(field(&text, "ManifestVersion"), Some("1.12.0"), "{file}");
            assert!(
                text.starts_with("# yaml-language-server: $schema=https://aka.ms/winget-manifest."),
                "{file}"
            );
            assert!(text.contains(".1.12.0.schema.json\n"), "{file}");
            assert_eq!(field(&text, "PackageIdentifier"), Some(PACKAGE), "{file}");
            assert!(file.starts_with(&format!("{PACKAGE}.")), "{file}");
            assert_eq!(field(&text, "PackageVersion"), Some("1.2.3"), "{file}");
            assert!(!text.contains('\r') && !text.contains('\t'), "{file}");
        }
    }

    #[test]
    fn the_installer_is_per_user_nullsoft_with_its_switches() {
        let all = rendered();
        let (_, text) = all
            .iter()
            .find(|(f, _)| f.ends_with("installer.yaml"))
            .unwrap();
        assert_eq!(field(text, "ManifestType"), Some("installer"));
        assert_eq!(field(text, "InstallerType"), Some("nullsoft"));
        assert_eq!(field(text, "Scope"), Some("user"));
        assert_eq!(field(text, "UpgradeBehavior"), Some("install"));
        assert_eq!(field(text, "ProductCode"), Some("BeeZip"));
        for line in [
            "  Silent: /S\n",
            "  SilentWithProgress: /P\n",
            "  InstallLocation: /D=<INSTALLPATH>\n",
            "Commands:\n- beezip\n",
            "  DisplayVersion: 1.2.3\n",
            "FileExtensions:\n- '001'\n- '7z'\n- 'no'\n- zip\nProductCode: BeeZip\n",
        ] {
            assert!(text.contains(line), "{line:?} in\n{text}");
        }
        let (_, locale) = all.iter().find(|(f, _)| f.contains("locale")).unwrap();
        assert_eq!(field(locale, "PackageLocale"), Some("en-US"));
        assert_eq!(
            field(locale, "ReleaseNotesUrl"),
            Some("https://github.com/JoshClose/BeeZip/releases/tag/v1.2.3")
        );
        assert_eq!(
            field(locale, "PublisherSupportUrl"),
            Some("https://github.com/JoshClose/BeeZip/issues")
        );
    }

    /// One installer per architecture, each with its own URL and hash, which winget picks by the
    /// PC's processor (docs/M20.md §3.4).
    #[test]
    fn x64_and_arm64_each_have_an_installer() {
        let all = rendered();
        let (_, text) = all
            .iter()
            .find(|(f, _)| f.ends_with("installer.yaml"))
            .unwrap();
        let want = format!(
            "\nInstallers:\n\
             - Architecture: x64\n  \
             InstallerUrl: https://github.com/JoshClose/BeeZip/releases/download/v1.2.3/BeeZip_1.2.3_x64-setup.exe\n  \
             InstallerSha256: {X64_SHA}\n\
             - Architecture: arm64\n  \
             InstallerUrl: https://github.com/JoshClose/BeeZip/releases/download/v1.2.3/BeeZip_1.2.3_arm64-setup.exe\n  \
             InstallerSha256: {ARM64_SHA}\n\
             ManifestType: installer\n"
        );
        assert!(text.contains(&want), "{want}\nin\n{text}");
        // What applies to both stays at the top, once.
        assert_eq!(text.matches("InstallerType:").count(), 1);
        assert_eq!(text.matches("Architecture:").count(), 2);

        // One built here (--local on a runner of one architecture): the other is left out.
        let one = &installers()[1..];
        let text = render(&template(FILES[2]), &fill(one, &["zip".into()])).unwrap();
        assert!(
            text.contains("Installers:\n- Architecture: arm64\n"),
            "{text}"
        );
        assert!(!text.contains("x64"), "{text}");
        assert!(render(&template(FILES[2]), &fill(&[], &["zip".into()])).is_err());
    }

    #[test]
    fn installers_are_named_as_tauri_names_them() {
        assert_eq!(
            dist::installer_name("1.0.0", dist::Arch::X64),
            "BeeZip_1.0.0_x64-setup.exe"
        );
        assert_eq!(
            dist::installer_name("1.0.0", dist::Arch::Arm64),
            "BeeZip_1.0.0_arm64-setup.exe"
        );
        assert_eq!(
            dist::Arch::ALL.map(dist::Arch::name),
            ["x64", "arm64"],
            "winget's Architecture values, in the manifest's order"
        );
    }

    /// `--local` finds each architecture's installer where `xtask dist` puts it: built for this
    /// machine, or cross-built with `--target`; release before debug.
    #[test]
    fn local_installers_are_found_by_architecture() {
        let dir = tempfile::tempdir().unwrap();
        let root = dir.path();
        let put = |rel: &str| {
            let path = root.join(rel);
            std::fs::create_dir_all(path.parent().unwrap()).unwrap();
            std::fs::write(&path, b"x").unwrap();
            path
        };
        let (x64, arm64) = (dist::Arch::X64, dist::Arch::Arm64);
        let x64_setup = dist::installer_name("1.2.3", x64);
        let arm64_setup = dist::installer_name("1.2.3", arm64);
        assert_eq!(local_installer(root, &x64_setup, x64.triple()), None);
        let debug = put(&format!("target/dist/debug/bundle/nsis/{x64_setup}"));
        assert_eq!(local_installer(root, &x64_setup, x64.triple()), Some(debug));
        let release = put(&format!("target/dist/release/bundle/nsis/{x64_setup}"));
        assert_eq!(
            local_installer(root, &x64_setup, x64.triple()),
            Some(release)
        );
        assert_eq!(local_installer(root, &arm64_setup, arm64.triple()), None);
        let cross = put(&format!(
            "target/dist/aarch64-pc-windows-msvc/release/bundle/nsis/{arm64_setup}"
        ));
        assert_eq!(
            local_installer(root, &arm64_setup, arm64.triple()),
            Some(cross)
        );
        // Built natively on an ARM64 PC, without --target.
        std::fs::remove_dir_all(root.join("target/dist/aarch64-pc-windows-msvc")).unwrap();
        let native = put(&format!("target/dist/debug/bundle/nsis/{arm64_setup}"));
        assert_eq!(
            local_installer(root, &arm64_setup, arm64.triple()),
            Some(native)
        );
    }

    /// winget matches an installed BeeZip to the package by the Publisher Apps & features shows,
    /// which Tauri's NSIS writes from `bundle.publisher`: the three must be one string.
    #[test]
    fn the_publisher_is_the_installers() {
        let dist =
            std::fs::read_to_string(workspace_root().join("packaging/windows/tauri.dist.json"))
                .unwrap();
        let dist: Value = serde_json::from_str(&dist).unwrap();
        let publisher = dist["bundle"]["publisher"].as_str().unwrap();
        assert_eq!(publisher, "Close Consulting, Inc");
        let all = rendered();
        let (_, installer) = all
            .iter()
            .find(|(f, _)| f.ends_with("installer.yaml"))
            .unwrap();
        assert!(
            installer.contains(&format!(
                "AppsAndFeaturesEntries:\n- DisplayName: BeeZip\n  Publisher: {publisher}\n"
            )),
            "{installer}"
        );
        let (_, locale) = all.iter().find(|(f, _)| f.contains("locale")).unwrap();
        assert_eq!(field(locale, "Publisher"), Some(publisher));
    }

    #[test]
    fn the_extensions_are_the_associations() {
        // The real list: every association, each a valid winget FileExtensions entry.
        let list: Vec<String> = dist::associations(dist::Os::Windows)
            .unwrap()
            .iter()
            .map(|a| a["ext"][0].as_str().unwrap().to_owned())
            .collect();
        assert!(list.len() <= 512, "winget takes at most 512");
        let template = template(FILES[2]);
        let installers = installers();
        let text = render(&template, &fill(&installers, &list)).unwrap();
        for ext in &list {
            assert!(
                ext.len() <= 64
                    && !ext.contains(['\\', '/', ':', '*', '?', '"', '<', '>', '|', '.'])
            );
            assert!(
                text.contains(&format!("\n- {}\n", yaml_scalar(ext))),
                "{ext}"
            );
        }
        assert!(render(&template, &fill(&installers, &[])).is_err());
    }

    #[test]
    fn scalars_that_would_not_be_strings_are_quoted() {
        assert_eq!(yaml_scalar("zip"), "zip");
        assert_eq!(yaml_scalar("tbz2"), "tbz2");
        assert_eq!(yaml_scalar("001"), "'001'");
        assert_eq!(yaml_scalar("7z"), "'7z'");
        assert_eq!(yaml_scalar("No"), "'No'");
        assert_eq!(yaml_scalar("a'b"), "'a''b'");
    }

    #[test]
    fn the_hash_comes_from_the_release() {
        let view = json!({
            "isDraft": true,
            "assets": [
                { "name": "latest.json", "digest": "sha256:00" },
                {
                    "name": "BeeZip_1.2.3_x64-setup.exe",
                    "digest": "sha256:21d6fb8954e5be5694839c9cfb1cae8af701e781d7f4150fd384520049beec67",
                },
            ]
        });
        assert_eq!(
            asset_sha256(&view, "BeeZip_1.2.3_x64-setup.exe")
                .unwrap()
                .as_deref(),
            Some("21D6FB8954E5BE5694839C9CFB1CAE8AF701E781D7F4150FD384520049BEEC67")
        );
        // No digest (an older GitHub): download and hash instead.
        let view = json!({ "assets": [{ "name": "BeeZip_1.2.3_x64-setup.exe" }] });
        assert_eq!(
            asset_sha256(&view, "BeeZip_1.2.3_x64-setup.exe").unwrap(),
            None
        );
        assert!(asset_sha256(&view, "BeeZip_9.9.9_x64-setup.exe").is_err());
    }

    #[test]
    fn hashes_are_upper_case_hex() {
        let dir = tempfile::tempdir().unwrap();
        let file = dir.path().join("x");
        std::fs::write(&file, b"abc").unwrap();
        assert_eq!(
            sha256_file(&file).unwrap(),
            "BA7816BF8F01CFEA414140DE5DAE2223B00361A396177A9CB410FF61F20015AD"
        );
    }
}
