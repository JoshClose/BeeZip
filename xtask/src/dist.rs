//! `cargo xtask dist [--debug] [--version V] [--target T]`: BeeZip's bundles for the platform it
//! runs on: the Windows installer (docs/M3.md §5.5, M4 §9), the Linux packages ([`linux`]) and
//! the macOS app and disk image ([`macos`], docs/M6.md §9.7). Each puts the CLI in its bundle,
//! takes its file associations from `formats.list` ([`associations`]), and with
//! `TAURI_SIGNING_PRIVATE_KEY` writes the updater's `latest.json` for its platform beside the
//! signed bundles.
//!
//! On Windows, for x64 or ARM64 ([`Arch`], docs/M20.md §3.1): the host's architecture, or with
//! `--target x86_64-pc-windows-msvc` or `--target aarch64-pc-windows-msvc` the one it names,
//! cross-compiled (a release builds ARM64 on x64, where Artifact Signing signs). Each file is
//! named for its architecture as Tauri names its installers (`_x64`, `_arm64`). Without
//! `--target`, cargo and Tauri put everything in `target/dist-cli/<profile>` and
//! `target/dist/<profile>`; with it, in `target/dist-cli/<T>/<profile>` and
//! `target/dist/<T>/<profile>`.
//!
//! 1. The CLI, the Explorer menu's DLL and the preview pane's are built into their own target
//!    dir, `target/dist-cli`, so the GUI's rename to `BeeZip.exe` can't clobber `beezip.exe` on a
//!    case-insensitive file system. The DLLs are staged as `beezip_shell_<V>.dll` and
//!    `beezip_preview_<V>.dll` (docs/M16.md §3), a new name for each version, so an upgrade never
//!    has to replace a file Explorer or the preview host has loaded.
//! 2. `target/dist/tauri.dist.json` is written from `packaging/windows/tauri.dist.json`, with the
//!    staged resources, the NSIS hooks and the file associations, which come from `formats.list`
//!    so the list has one source. It stays out of `tauri.conf.json` because tauri-build copies
//!    resources when the app compiles and fails on a missing one.
//! 3. `pnpm tauri build --bundles nsis --config target/dist/tauri.dist.json [--target T]` builds
//!    the installer, with `CARGO_TARGET_DIR=target/dist`: the rename to `BeeZip.exe` in
//!    `target/debug` would replace the development `beezip.exe`, which Windows sees as the same
//!    file.
//! 4. The portable copy, `bundle/portable/BeeZip_<V>_<arch>-portable.zip` ([`portable`]): the same
//!    programs, to unzip and run. `latest.json` goes in `bundle/`, naming both.
//! 5. The Microsoft Store package, `bundle/store/BeeZip_<V>_<arch>.msix` (`store.rs`, docs/M12.md
//!    §2.3): the portable copy's programs with a full manifest, never signed, since Microsoft
//!    signs it. Its layout stays in `bundle/store/layout` for `Add-AppxPackage -Register`.
//!
//! `--version V` builds the installer as version V (the workspace's otherwise), so the upgrade
//! check can build 0.1.0 and 0.1.1 from one tree.
//!
//! The Windows 11 menu's package goes in as well (M4 §9): `sparse\` holds its manifest, naming
//! this version's DLL, and its logos, which `beezip shell install --mode modern --dev` registers
//! under Developer Mode. A signed build also packs them into `beezip-sparse.msix` and signs it,
//! which the installer's `shell install` registers on Windows 11 where the certificate is
//! trusted. An unsigned `.msix` is never shipped: nothing can install it without admin.
//!
//! Signing (docs/M6.md §9.2, `sign.rs`): `BEEZIP_SIGN` is `none` (the default), `dev`
//! (`--sign-dev`: `xtask dev-cert`'s certificate), `pfx` or `artifact`. When it signs, Tauri
//! signs every file it builds through `packaging/windows/sign.ps1`, which also signs the
//! `nsExec.dll` Tauri leaves out; afterwards `dist` checks that each of them carries a signature.
//!
//! The updater (docs/M6.md §9.4) gets its public key from `packaging/updater.pub`, or from
//! `BEEZIP_UPDATER_PUBKEY`, which wins; without one the app never checks for updates. With
//! `TAURI_SIGNING_PRIVATE_KEY` set (and `…_PASSWORD`), Tauri also signs the installer for the
//! updater (`<setup>.exe.sig`), and `dist` writes `latest.json` beside it, for the GitHub release
//! of this version (§9.5). `BEEZIP_UPDATER_ENDPOINT` replaces the GitHub endpoint, for test
//! builds only: it may be `http://`.

use std::{
    path::{Path, PathBuf},
    process::Command,
    sync::Arc,
};

use anyhow::{Context, bail};
use beezip_commands::associations::{self, Association};
use beezip_commands::commands::FormatsListOutput;
use beezip_commands::shell::{Dll, MSIX, SPARSE};
use beezip_commands::{Engine, NonInteractive, discard_events, registry};
use serde_json::{Value, json};

use crate::codegen::workspace_root;
use crate::locales;
use crate::sign::{self, Mode};

mod linux;
mod macos;
mod portable;

/// A Windows architecture BeeZip is built for (docs/M20.md §3.1), named the way each tool names
/// it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Arch {
    X64,
    Arm64,
}

impl Arch {
    pub const ALL: [Self; 2] = [Self::X64, Self::Arm64];

    /// The host's: what this xtask was built for, which cargo builds without `--target`.
    pub fn host() -> anyhow::Result<Self> {
        match std::env::consts::ARCH {
            "x86_64" => Ok(Self::X64),
            "aarch64" => Ok(Self::Arm64),
            other => bail!("BeeZip has no Windows build for {other}"),
        }
    }

    /// The architecture `--target` names: one of the two Windows triples, nothing else.
    pub fn from_triple(triple: &str) -> anyhow::Result<Self> {
        Self::ALL
            .into_iter()
            .find(|a| a.triple() == triple)
            .with_context(|| {
                format!(
                    "--target {triple}: dist builds BeeZip for Windows on {} or {}",
                    Self::X64.triple(),
                    Self::Arm64.triple()
                )
            })
    }

    /// Rust's target triple.
    pub fn triple(self) -> &'static str {
        match self {
            Self::X64 => "x86_64-pc-windows-msvc",
            Self::Arm64 => "aarch64-pc-windows-msvc",
        }
    }

    /// In file names, as Tauri names its installers and its folder of NSIS's plugins, and in the
    /// Store package's `ProcessorArchitecture`.
    pub fn name(self) -> &'static str {
        match self {
            Self::X64 => "x64",
            Self::Arm64 => "arm64",
        }
    }

    /// In `latest.json`'s keys, as Tauri's updater asks for them (`windows-<this>-nsis`).
    pub fn updater(self) -> &'static str {
        match self {
            Self::X64 => "x86_64",
            Self::Arm64 => "aarch64",
        }
    }
}

/// The installer's key in `latest.json`'s `platforms`, which Tauri's updater looks up in an
/// installed copy built for `arch`.
pub fn nsis_key(arch: Arch) -> String {
    format!("windows-{}-nsis", arch.updater())
}

/// The platform a bundle is for: always the one `dist` runs on, since each bundler runs only on
/// its own.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Os {
    Windows,
    Linux,
    Mac,
}

impl Os {
    pub fn this() -> anyhow::Result<Self> {
        Ok(match std::env::consts::OS {
            "windows" => Self::Windows,
            "linux" => Self::Linux,
            "macos" => Self::Mac,
            other => bail!("BeeZip has no bundle for {other}"),
        })
    }

    /// Extensions this platform opens itself, which BeeZip doesn't take over. Explorer's menu
    /// still offers BeeZip's items for Windows' ones.
    fn owns(self) -> &'static [&'static str] {
        match self {
            Self::Windows => associations::WINDOWS_OWNS,
            Self::Linux => linux::SYSTEM_OWNS,
            Self::Mac => macos::SYSTEM_OWNS,
        }
    }
}

/// `target` is `--target`'s triple: Windows only, where it picks the architecture ([`Arch`]).
pub fn run(
    debug: bool,
    version: Option<&str>,
    sign_dev: bool,
    target: Option<&str>,
) -> anyhow::Result<()> {
    let root = workspace_root();
    let version = version.unwrap_or(env!("CARGO_PKG_VERSION"));
    let os = Os::this()?;
    if sign_dev && os != Os::Windows {
        bail!("--sign-dev signs a Windows installer");
    }
    if target.is_some() && os != Os::Windows {
        bail!("--target cross-compiles for Windows: Linux and macOS bundles are built natively");
    }
    match os {
        Os::Windows => {
            let build = match target {
                Some(t) => Build {
                    arch: Arch::from_triple(t)?,
                    target: Some(t),
                },
                None => Build {
                    arch: Arch::host()?,
                    target: None,
                },
            };
            windows(&root, debug, version, sign_dev, build)
        }
        Os::Linux => linux::run(&root, debug, version),
        Os::Mac => macos::run(&root, debug, version),
    }
}

/// `debug` or `release`.
pub fn profile(debug: bool) -> &'static str {
    if debug { "debug" } else { "release" }
}

/// What a Windows build is for: its architecture, and `--target`'s triple when one was given.
#[derive(Debug, Clone, Copy)]
struct Build<'a> {
    arch: Arch,
    target: Option<&'a str>,
}

/// Where cargo and Tauri put a build's programs and bundles in the target dir `dir`:
/// `<dir>/<profile>`, or with `--target T`, `<dir>/<T>/<profile>`.
fn out_dir(dir: &Path, target: Option<&str>, debug: bool) -> PathBuf {
    match target {
        Some(t) => dir.join(t).join(profile(debug)),
        None => dir.join(profile(debug)),
    }
}

/// Builds the CLI (and on Windows the Explorer menu's DLL) into `target/dist-cli`, apart from the
/// app's target dir, and returns the folder they're in.
fn build_cli(root: &Path, debug: bool, packages: &[&str]) -> anyhow::Result<PathBuf> {
    build_cli_for(root, debug, packages, None)
}

/// [`build_cli`] for `--target`'s triple, when there is one.
fn build_cli_for(
    root: &Path,
    debug: bool,
    packages: &[&str],
    target: Option<&str>,
) -> anyhow::Result<PathBuf> {
    let mut cargo = Command::new(std::env::var("CARGO").unwrap_or_else(|_| "cargo".into()));
    cargo.current_dir(root).args(["build", "--locked"]);
    for p in packages {
        cargo.args(["-p", p]);
    }
    let dir = root.join("target/dist-cli");
    cargo.arg("--target-dir").arg(&dir);
    if let Some(t) = target {
        cargo.args(["--target", t]);
    }
    if !debug {
        cargo.arg("--release");
    }
    check(
        cargo.status(),
        &format!("cargo build -p {}", packages.join(" -p ")),
    )?;
    Ok(out_dir(&dir, target, debug))
}

/// Writes Tauri's `--config` overlay to `path`, refusing a `null` anywhere in it.
fn write_overlay(config: &Value, path: &Path) -> anyhow::Result<()> {
    if let Some(at) = null_at(config, "") {
        bail!(
            "the config overlay has a null at {at}, which would delete that key from \
             tauri.conf.json"
        );
    }
    std::fs::write(path, serde_json::to_string_pretty(config)? + "\n")?;
    println!("wrote {}", path.display());
    Ok(())
}

/// The overlay template `packaging/<dir>/tauri.dist.json`.
fn template(root: &Path, dir: &str) -> anyhow::Result<Value> {
    let path = root.join("packaging").join(dir).join("tauri.dist.json");
    serde_json::from_str(
        &std::fs::read_to_string(&path).with_context(|| format!("reading {}", path.display()))?,
    )
    .with_context(|| format!("reading {}", path.display()))
}

/// The Windows installer, the portable zip and the Store package, for `build`'s architecture.
fn windows(
    root: &Path,
    debug: bool,
    version: &str,
    sign_dev: bool,
    build: Build,
) -> anyhow::Result<()> {
    let root = root.to_path_buf();
    let profile = profile(debug);
    let arch = build.arch;
    match build.target {
        Some(t) => println!("for {} ({t}), cross-compiled", arch.name()),
        None => println!("for {}, this machine's architecture", arch.name()),
    }

    // Everything signing needs is checked before a build of several minutes.
    let env = |name: &str| std::env::var(name).ok();
    let mode = Mode::from_env(sign_dev, &env)?;
    let missing = mode.missing(&env);
    if !missing.is_empty() {
        bail!("BEEZIP_SIGN={} needs {}", mode.name(), missing.join(", "));
    }
    if mode == Mode::None {
        println!("an unsigned build (BEEZIP_SIGN=none): no Windows 11 menu package");
    } else {
        println!("a signed build (BEEZIP_SIGN={})", mode.name());
    }

    println!("building the CLI, the Explorer menu and the preview pane ({profile})");
    let built = build_cli_for(
        &root,
        debug,
        &["beezip-cli", "beezip-shell", "beezip-preview"],
        build.target,
    )?;
    let cli = built.join(format!("beezip{}", std::env::consts::EXE_SUFFIX));
    let dll = built.join("beezip_shell.dll");
    let preview = built.join("beezip_preview.dll");
    for f in [&cli, &dll, &preview] {
        if !f.is_file() {
            bail!("{} wasn't built", f.display());
        }
    }

    // The CLI is signed first (Tauri would sign it in place anyway, and skips it once a trusted
    // signature is there), and the package's publisher is its signer's subject, exactly as
    // Windows writes it, which signtool demands of a package.
    let signer = if mode == Mode::None {
        None
    } else {
        sign::sign(&root, mode, &cli, None)?;
        sign::signer(&root, &cli)?
    };
    let publisher = sign::publisher(
        mode,
        env("BEEZIP_SIGN_PUBLISHER").as_deref(),
        signer.as_deref(),
    )?;
    if mode != Mode::None {
        println!("the Windows 11 menu's package is published by {publisher}");
    }

    let dir = root.join("target/dist");
    std::fs::create_dir_all(&dir)?;
    let sparse = dir.join(SPARSE);
    crate::sparse::stage(&root, &sparse, version, &dll_name(version), &publisher)?;
    let msix = if mode == Mode::None {
        None
    } else {
        let msix = dir.join(MSIX);
        crate::sparse::pack(&sparse, &msix)?;
        sign::sign(&root, mode, &msix, Some(&publisher))?;
        if !sign::msix_signed(&msix)? {
            bail!("{} isn't signed after sign.ps1", msix.display());
        }
        println!("packed and signed {}", msix.display());
        Some(msix)
    };
    let package = Package {
        sparse: &sparse,
        msix: msix.as_deref(),
    };
    // Each file type's icon, for the installer and the Store package.
    let file_icons = dir.join("filetypes");
    crate::filetypes::render(&root, &crate::filetypes::windows_exts()?, &file_icons)?;
    // Where cargo and Tauri put this build's app, Tauri's copy of NSIS and the bundles.
    let out = out_dir(&dir, build.target, debug);
    let programs = portable::Programs {
        app: &out.join("BeeZip.exe"),
        cli: &cli,
        dll: &dll,
        preview: &preview,
    };
    let mut config = config(&root, &programs, version, arch, &package, &file_icons)?;
    if mode != Mode::None {
        config["bundle"]["windows"]["signCommand"] = sign::sign_command(&root);
    }
    let config_path = dir.join("tauri.dist.json");
    write_overlay(&config, &config_path)?;

    let bundles = out.join("bundle");
    let bundle = bundles.join("nsis");
    let installer = bundle.join(installer_name(version, arch));
    // A signature or update manifest from an earlier build would describe another installer.
    // (Before the portable copy, latest.json was written beside the installer.)
    for stale in [
        sig(&installer),
        bundle.join(LATEST_JSON),
        bundles.join(LATEST_JSON),
    ] {
        if stale.exists() {
            std::fs::remove_file(&stale)
                .with_context(|| format!("removing {}", stale.display()))?;
        }
    }

    println!("building the installer ({profile})");
    let mut tauri = pnpm();
    tauri
        .current_dir(root.join("apps/desktop"))
        .env("CARGO_TARGET_DIR", &dir)
        .args(["tauri", "build", "--bundles", "nsis", "--config"])
        .arg(&config_path);
    if let Some(t) = build.target {
        tauri.args(["--target", t]);
    }
    if debug {
        tauri.arg("--debug");
    }
    if mode != Mode::None {
        sign::environment(&mut tauri, mode);
    }
    check(tauri.status(), "pnpm tauri build")?;

    if !installer.is_file() {
        bail!("no installer at {}", installer.display());
    }
    if mode != Mode::None {
        // Tauri's folder is named for the installer's architecture; NSIS's plugins in it are
        // x86 for both, as the installer itself is.
        let plugins = out
            .join("nsis")
            .join(arch.name())
            .join("Plugins/x86-unicode");
        check_signed(&[&installer, &cli, &dll, &preview], &plugins)?;
    }
    println!("installer: {}", installer.display());

    let zip = portable::build(
        &root,
        &programs,
        version,
        arch,
        mode,
        &dir.join("portable"),
        &bundles.join("portable"),
    )?;
    crate::store::build(
        &root,
        &dir.join("portable"),
        version,
        arch,
        &bundles.join("store"),
        &file_icons,
    )?;

    write_latest_json(
        version,
        &[
            Updatable {
                key: &nsis_key(arch),
                file: &installer,
            },
            Updatable {
                key: &portable::key(arch),
                file: &zip,
            },
        ],
        &bundles,
    )?;
    Ok(())
}

/// A bundle the updater can install, and its key in `latest.json`'s `platforms`.
pub struct Updatable<'a> {
    pub key: &'a str,
    pub file: &'a Path,
}

/// `<file>.sig`, the updater's signature of `file`.
pub fn sig(file: &Path) -> PathBuf {
    let mut s = file.as_os_str().to_owned();
    s.push(".sig");
    s.into()
}

/// With the updater's signatures (`<file>.sig`, made when `TAURI_SIGNING_PRIVATE_KEY` is set),
/// writes `latest.json` into `dir` for the release of `version`: every bundle that has one.
/// Without any, there's nothing to write.
fn write_latest_json(version: &str, bundles: &[Updatable], dir: &Path) -> anyhow::Result<()> {
    let mut platforms = Vec::new();
    for b in bundles {
        let sig = sig(b.file);
        if !sig.is_file() {
            continue;
        }
        let signature =
            std::fs::read_to_string(&sig).with_context(|| format!("reading {}", sig.display()))?;
        let file = b
            .file
            .file_name()
            .context("a bundle without a name")?
            .to_string_lossy()
            .into_owned();
        println!("updater signature: {}", sig.display());
        platforms.push(crate::release::Platform {
            key: b.key.to_owned(),
            file,
            signature,
        });
    }
    if platforms.is_empty() {
        return Ok(());
    }
    let latest = crate::release::latest_json(
        version,
        &platforms,
        &crate::release::rfc3339(std::time::SystemTime::now()),
    );
    let path = dir.join(LATEST_JSON);
    std::fs::write(&path, serde_json::to_string_pretty(&latest)? + "\n")?;
    println!("update manifest: {}", path.display());
    Ok(())
}

/// The installer Tauri names for `version` and `arch` (productName, version, arch).
pub fn installer_name(version: &str, arch: Arch) -> String {
    format!("BeeZip_{version}_{}-setup.exe", arch.name())
}

/// The updater's manifest, beside the installer (docs/M6.md §9.4).
pub const LATEST_JSON: &str = "latest.json";

/// The plugins of Tauri's own NSIS template, which Tauri signs in its copy, and `nsExec.dll`,
/// which hooks.nsh uses and sign.ps1 signs there.
const NSIS_PLUGINS: &[&str] = &[
    "NSISdl.dll",
    "StartMenu.dll",
    "System.dll",
    "nsDialogs.dll",
    "additional/nsis_tauri_utils.dll",
    "nsExec.dll",
];

/// After a signed build: every file Tauri signed carries a signature, nsExec.dll included. The
/// installer was built from `plugins`, Tauri's copy of NSIS's plugins, and the resources were
/// signed in place. (BeeZip.exe is signed only inside the installer: Tauri puts the unsigned
/// build back afterwards.)
fn check_signed(files: &[&Path], plugins: &Path) -> anyhow::Result<()> {
    if !plugins.is_dir() {
        bail!(
            "Tauri's copy of NSIS's plugins isn't at {}, so nsExec.dll's signature can't be \
             checked: has the bundler changed? (packaging/windows/sign.ps1 signs it there)",
            plugins.display()
        );
    }
    let plugins: Vec<PathBuf> = NSIS_PLUGINS.iter().map(|p| plugins.join(p)).collect();
    let mut unsigned = Vec::new();
    for file in files
        .iter()
        .copied()
        .chain(plugins.iter().map(PathBuf::as_path))
    {
        if !sign::pe_signed(file)? {
            unsigned.push(file.display().to_string());
        }
    }
    if !unsigned.is_empty() {
        bail!("signed build, but unsigned: {}", unsigned.join(", "));
    }
    println!(
        "signed: the installer, the CLI, the menu's and the preview's DLLs and NSIS's {} plugins",
        NSIS_PLUGINS.len()
    );
    Ok(())
}

pub fn check(status: std::io::Result<std::process::ExitStatus>, what: &str) -> anyhow::Result<()> {
    let status = status.with_context(|| format!("starting {what}"))?;
    if !status.success() {
        bail!("{what} failed: {status}");
    }
    Ok(())
}

/// pnpm is a `.cmd` shim on Windows, which `Command` doesn't look for.
pub fn pnpm() -> Command {
    if cfg!(windows) {
        let mut c = Command::new("cmd");
        c.args(["/d", "/c", "pnpm"]);
        c
    } else {
        Command::new("pnpm")
    }
}

/// Forward slashes, which Tauri's config and NSIS both take.
fn slashes(p: &Path) -> String {
    p.display().to_string().replace('\\', "/")
}

/// The menu's DLL's name in the install folder.
pub fn dll_name(version: &str) -> String {
    Dll::Menu.staged(version)
}

/// The preview pane's DLL's name in the install folder (docs/M16.md §3).
pub fn preview_dll_name(version: &str) -> String {
    Dll::Preview.staged(version)
}

/// The Windows 11 menu's package, staged: the manifest's folder, and the signed `.msix`.
struct Package<'a> {
    sparse: &'a Path,
    msix: Option<&'a Path>,
}

fn config(
    root: &Path,
    programs: &portable::Programs,
    version: &str,
    arch: Arch,
    package: &Package,
    file_icons: &Path,
) -> anyhow::Result<Value> {
    let mut config = template(root, "windows")?;
    let bundle = config
        .get_mut("bundle")
        .context("the template has no `bundle`")?;
    let mut resources = serde_json::Map::new();
    resources.insert(slashes(programs.cli), json!("bin/beezip.exe"));
    resources.insert(slashes(programs.dll), json!(dll_name(version)));
    resources.insert(slashes(programs.preview), json!(preview_dll_name(version)));
    resources.insert(
        slashes(&root.join("THIRD_PARTY_NOTICES.md")),
        json!("THIRD_PARTY_NOTICES.md"),
    );
    for entry in std::fs::read_dir(package.sparse)? {
        let path = entry?.path();
        let name = path.file_name().context("a staged file without a name")?;
        resources.insert(
            slashes(&path),
            json!(format!("{SPARSE}/{}", name.to_string_lossy())),
        );
    }
    if let Some(msix) = package.msix {
        resources.insert(slashes(msix), json!(MSIX));
    }
    let associations = associations(Os::Windows)?;
    for a in &associations {
        let ext = a["ext"][0]
            .as_str()
            .context("an association without an extension")?;
        let icon = file_icons.join(format!("{ext}.ico"));
        if !icon.is_file() {
            bail!("no icon for .{ext} at {}", icon.display());
        }
        resources.insert(slashes(&icon), json!(format!("filetypes/{ext}.ico")));
    }
    bundle["resources"] = Value::Object(resources);
    let hooks = hooks(root, &associations, version, arch)?;
    bundle["fileAssociations"] = Value::Array(associations);
    bundle["windows"]["nsis"]["installerHooks"] = json!(slashes(&hooks));
    installer_languages(root, &mut bundle["windows"]["nsis"])?;
    config["version"] = json!(version);
    updater(root, &mut config, &|name| std::env::var(name).ok())?;
    Ok(config)
}

/// The path of a `null` in `value`, if it has one. Tauri merges `--config` files into
/// tauri.conf.json as a JSON merge patch (RFC 7386), where a `null` deletes the key it names.
fn null_at(value: &Value, path: &str) -> Option<String> {
    match value {
        Value::Null => Some(if path.is_empty() {
            "the top".into()
        } else {
            path.into()
        }),
        Value::Object(map) => map
            .iter()
            .find_map(|(k, v)| null_at(v, &format!("{path}/{k}"))),
        Value::Array(list) => list
            .iter()
            .enumerate()
            .find_map(|(i, v)| null_at(v, &format!("{path}/{i}"))),
        _ => None,
    }
}

/// Where the updater's public key is kept, once there is one (docs/M6.md §14).
pub const UPDATER_PUBKEY: &str = "packaging/updater.pub";

/// The updater's part of the config: the public key, a test endpoint, and whether Tauri signs
/// the installer for the updater. `env` reads an environment variable.
fn updater(
    root: &Path,
    config: &mut Value,
    env: &dyn Fn(&str) -> Option<String>,
) -> anyhow::Result<()> {
    let set = |v: Option<String>| v.map(|v| v.trim().to_owned()).filter(|v| !v.is_empty());
    let file = root.join(UPDATER_PUBKEY);
    let pubkey = match set(env("BEEZIP_UPDATER_PUBKEY")) {
        Some(key) => Some(key),
        None if file.is_file() => set(Some(
            std::fs::read_to_string(&file)
                .with_context(|| format!("reading {}", file.display()))?,
        )),
        None => None,
    };
    let signs = set(env("TAURI_SIGNING_PRIVATE_KEY")).is_some();
    // Only what's set goes in: Tauri merges this file into tauri.conf.json as a JSON merge
    // patch, where a `null` deletes the key, and an app without `plugins.updater` doesn't start.
    let mut updater = serde_json::Map::new();
    match &pubkey {
        Some(key) => {
            updater.insert("pubkey".into(), json!(key));
            println!("the updater checks for updates");
        }
        None if signs => bail!(
            "TAURI_SIGNING_PRIVATE_KEY is set, but there's no public key in {UPDATER_PUBKEY} \
             or BEEZIP_UPDATER_PUBKEY"
        ),
        None => println!("no updater key ({UPDATER_PUBKEY}): this build never checks for updates"),
    }
    if let Some(endpoint) = set(env("BEEZIP_UPDATER_ENDPOINT")) {
        updater.insert(
            "dangerousInsecureTransportProtocol".into(),
            json!(endpoint.starts_with("http:")),
        );
        updater.insert("endpoints".into(), json!([endpoint]));
        println!("test build: the updater asks {endpoint}");
    }
    if !updater.is_empty() {
        config["plugins"]["updater"] = Value::Object(updater);
    }
    if signs {
        config["bundle"]["createUpdaterArtifacts"] = json!(true);
        println!("signing the installer for the updater");
    }
    Ok(())
}

/// Where a language NSIS has but Tauri's template has no text for keeps that text:
/// `<dir>/<NSIS name>.nsh`, Tauri's LangStrings in that language.
const NSIS_LANGUAGES: &str = "packaging/windows/nsis";

/// The installer's languages (docs/M19.md §4): BeeZip's, English first, which NSIS picks from by
/// Windows' display language, with no picker. A language Tauri has no text for takes its file
/// from [`NSIS_LANGUAGES`].
fn installer_languages(root: &Path, nsis: &mut Value) -> anyhow::Result<()> {
    let mut names = Vec::new();
    let mut files = serde_json::Map::new();
    for tag in locales::languages() {
        let lang =
            locales::nsis(tag).with_context(|| format!("{tag} has no NSIS language in xtask"))?;
        names.push(lang.name);
        if !lang.tauris {
            let file = root.join(NSIS_LANGUAGES).join(format!("{}.nsh", lang.name));
            if !file.is_file() {
                bail!(
                    "Tauri's installer has no {} text: {} must give it",
                    lang.name,
                    file.display()
                );
            }
            files.insert(lang.name.into(), json!(slashes(&file)));
        }
    }
    nsis["languages"] = json!(names);
    nsis["displayLanguageSelector"] = json!(false);
    if !files.is_empty() {
        nsis["customLanguageFiles"] = Value::Object(files);
    }
    Ok(())
}

/// The hooks' own phrases: each LangString, and its phrase in `setup.ftl`.
const HOOK_STRINGS: [(&str, &str); 2] = [
    ("BEEZIP_DESCRIPTION", "setup-description"),
    // The x64 installer's question on an ARM64 PC (docs/M20.md §3.3).
    ("BEEZIP_X64_ON_ARM", "setup-x64-on-arm"),
];

/// The hooks' own text in each of the installer's languages, from `setup.ftl`. By language ID:
/// Tauri includes the hooks before it loads the languages, so `${LANG_GERMAN}` isn't there yet.
fn hook_strings() -> anyhow::Result<String> {
    let mut text =
        String::from("; Generated by `cargo xtask dist` from locales/<tag>/setup.ftl.\n");
    for (name, id) in HOOK_STRINGS {
        for tag in locales::languages() {
            let lang = locales::nsis(tag)
                .with_context(|| format!("{tag} has no NSIS language in xtask"))?;
            let words = locales::setup(tag);
            text.push_str(&format!(
                "LangString {name} {} \"{}\"\n",
                lang.id,
                locales::nsis_text(&words.get(id))
            ));
        }
    }
    text.push('\n');
    Ok(text)
}

/// `target/dist/hooks.nsh`: [`hooks_text`], for Tauri's `installerHooks`.
fn hooks(
    root: &Path,
    associations: &[Value],
    version: &str,
    arch: Arch,
) -> anyhow::Result<PathBuf> {
    let text = hooks_text(root, associations, version, arch)?;
    let path = root.join("target/dist/hooks.nsh");
    std::fs::create_dir_all(root.join("target/dist"))?;
    std::fs::write(&path, text)?;
    Ok(path)
}

/// The installer's hooks: the DLLs' names, where BeeZip's capabilities are registered, the
/// installer's architecture, the hooks' text in each language, `packaging/windows/hooks.nsh`, and
/// the list of associations its hooks walk.
fn hooks_text(
    root: &Path,
    associations: &[Value],
    version: &str,
    arch: Arch,
) -> anyhow::Result<String> {
    let template = root.join("packaging/windows/hooks.nsh");
    let mut text = format!(
        "; Generated by `cargo xtask dist`: the Explorer menu's and the preview pane's DLLs in \
         this version, the name and key of BeeZip's capabilities for Windows' Settings, and the \
         installer's architecture (x64 or arm64).\n\
         !define BEEZIP_SHELL_DLL \"{}\"\n\
         !define BEEZIP_PREVIEW_DLL \"{}\"\n\
         !define BEEZIP_REGISTERED_APP \"{}\"\n\
         !define BEEZIP_CAPABILITIES \"{}\"\n\
         !define BEEZIP_ARCH \"{}\"\n\n",
        dll_name(version),
        preview_dll_name(version),
        beezip_commands::associations::REGISTERED_APP,
        beezip_commands::associations::CAPABILITIES,
        arch.name(),
    );
    text.push_str(&hook_strings()?);
    text.push_str(
        &std::fs::read_to_string(&template)
            .with_context(|| format!("reading {}", template.display()))?,
    );
    text.push_str("\n; Generated by `cargo xtask dist` from formats.list.\n");
    text.push_str("!macro BEEZIP_FOR_EACH_ASSOCIATION MACRO\n");
    for a in associations {
        let ext = a["ext"][0]
            .as_str()
            .context("an association without an extension")?;
        let class = a["name"]
            .as_str()
            .context("an association without a name")?;
        text.push_str(&format!(
            "  !insertmacro ${{MACRO}} \"{ext}\" \"{class}\"\n"
        ));
    }
    text.push_str("!macroend\n");
    Ok(text)
}

/// One association per extension, `BeeZip.<ext>`, from `formats.list`: every archive and
/// compressed-file extension BeeZip reads, but not the document formats, later parts, or what
/// `os` opens itself, plus `.001` for numbered volume sets ([`beezip_commands::associations`],
/// where `shell install` finds the same list). On Linux each carries its MIME type
/// ([`linux::mime_type`]); on macOS its name is its description, and it carries its content type
/// where macOS declares one ([`macos::content_type`]).
pub fn associations(os: Os) -> anyhow::Result<Vec<Value>> {
    let formats = formats()?;
    let mut list = Vec::new();
    for Association { ext, description } in associations::from_formats(&formats, os.owns()) {
        let mut a = json!({
            "ext": [ext],
            "name": format!("BeeZip.{ext}"),
            "description": description,
            "role": "Editor",
        });
        match os {
            Os::Windows => {}
            Os::Linux => {
                if let Some(mime) = linux::mime_type(&ext) {
                    a["mimeType"] = json!(mime);
                }
            }
            Os::Mac => {
                a["name"] = a["description"].clone();
                if let Some(uti) = macos::content_type(&ext) {
                    a["contentTypes"] = json!([uti]);
                }
            }
        }
        list.push(a);
    }
    Ok(list)
}

/// `formats.list`'s answer, from the engine.
fn formats() -> anyhow::Result<FormatsListOutput> {
    let formats = Engine::new(registry())
        .invoke(
            "formats.list",
            json!({}),
            Arc::new(NonInteractive),
            discard_events(),
        )
        .map_err(|e| anyhow::anyhow!("formats.list: {}", e.message))?
        .join()
        .map_err(|e| anyhow::anyhow!("formats.list: {}", e.message))?;
    serde_json::from_value(formats).context("reading formats.list's answer")
}

/// Each of [`associations`]' extensions with its description in `tag` (docs/M19.md §4).
pub fn descriptions_in(os: Os, tag: &str) -> anyhow::Result<Vec<Association>> {
    Ok(associations::from_formats_in(&formats()?, os.owns(), tag))
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;

    #[test]
    fn associations_cover_the_archives_but_not_documents() {
        let list = associations(Os::Windows).unwrap();
        let exts: Vec<&str> = list.iter().map(|a| a["ext"][0].as_str().unwrap()).collect();
        for want in [
            "zip", "7z", "rar", "tar", "gz", "tgz", "bz2", "tbz2", "xz", "txz", "zst", "tzst",
            "lz", "tlz", "lzma", "lz4", "br", "sz", "cbz", "cb7", "cbr", "001", "cpio", "ar",
            "deb", "udeb", "rpm", "lzh", "lha", "z", "taz", "lzo", "tzo", "arj", "ace", "cba",
            "zoo", "arc", "pkg", "mpkg", "xar", "vmdk", "qcow2", "vdi",
            // BeeZip's own since M8 (docs/M8.md decision 6).
            "wim", "esd", "swm", // BeeZip's own format (docs/M13.md).
            "bhive",
        ] {
            assert!(exts.contains(&want), "{want} is missing from {exts:?}");
        }
        for not in [
            "docx", "jar", "epub", "r00", "cab", "iso", "a", "lib", "vhd", "vhdx", "img", "msi",
            "chm",
        ] {
            assert!(!exts.contains(&not), "{not} shouldn't be associated");
        }
        assert_eq!(list[0]["name"], format!("BeeZip.{}", exts[0]));
    }

    /// `shell install` puts Explorer's preview handler on exactly the types the installer and
    /// the Store package associate (docs/M16.md §4.1): its list, made at run time without the
    /// engine, is this one.
    #[test]
    fn shell_install_previews_what_the_installer_associates() {
        let installer: Vec<(String, String)> = associations(Os::Windows)
            .unwrap()
            .iter()
            .map(|a| {
                (
                    a["ext"][0].as_str().unwrap().to_owned(),
                    a["description"].as_str().unwrap().to_owned(),
                )
            })
            .collect();
        let at_run_time: Vec<(String, String)> = beezip_commands::associations::windows()
            .into_iter()
            .map(|a| (a.ext, a.description))
            .collect();
        assert_eq!(installer, at_run_time);
        assert!(installer.len() > 40, "{}", installer.len());
    }

    #[test]
    fn architectures_are_named_as_tauri_and_rust_name_them() {
        assert_eq!(
            Arch::from_triple("aarch64-pc-windows-msvc").unwrap(),
            Arch::Arm64
        );
        assert_eq!(
            Arch::from_triple("x86_64-pc-windows-msvc").unwrap(),
            Arch::X64
        );
        for other in [
            "aarch64-unknown-linux-gnu",
            "i686-pc-windows-msvc",
            "arm64",
            "",
        ] {
            assert!(Arch::from_triple(other).is_err(), "{other}");
        }
        assert_eq!(
            installer_name("1.0.0", Arch::X64),
            "BeeZip_1.0.0_x64-setup.exe"
        );
        assert_eq!(
            installer_name("1.0.0", Arch::Arm64),
            "BeeZip_1.0.0_arm64-setup.exe"
        );
        assert_eq!(nsis_key(Arch::Arm64), "windows-aarch64-nsis");
        // Cargo's and Tauri's layout: a `--target` build goes under its triple.
        let dir = Path::new("t");
        assert_eq!(out_dir(dir, None, true), dir.join("debug"));
        assert_eq!(
            out_dir(dir, Some("aarch64-pc-windows-msvc"), false),
            dir.join("aarch64-pc-windows-msvc").join("release")
        );
        if cfg!(target_arch = "aarch64") {
            assert_eq!(Arch::host().unwrap(), Arch::Arm64);
        } else {
            assert_eq!(Arch::host().unwrap(), Arch::X64);
        }
    }

    /// The hooks know the installer's architecture, and have the x64 installer's question on an
    /// ARM64 PC in every language, its lines kept (docs/M20.md §3.3).
    #[test]
    fn the_hooks_know_their_architecture_and_ask_in_every_language() {
        let root = workspace_root();
        let list = associations(Os::Windows).unwrap();
        let x64 = hooks_text(&root, &list, "1.0.0", Arch::X64).unwrap();
        assert!(x64.contains("!define BEEZIP_ARCH \"x64\"\n"), "{x64}");
        assert!(x64.contains("!if \"${BEEZIP_ARCH}\" == \"x64\""));
        assert!(x64.contains("\"$(BEEZIP_X64_ON_ARM)\" /SD IDYES"));
        let arm = hooks_text(&root, &list, "1.0.0", Arch::Arm64).unwrap();
        assert!(arm.contains("!define BEEZIP_ARCH \"arm64\"\n"));
        for tag in locales::languages() {
            let id = locales::nsis(tag).unwrap().id;
            for (name, _) in HOOK_STRINGS {
                assert_eq!(
                    x64.matches(&format!("LangString {name} {id} \"")).count(),
                    1,
                    "{name} in {tag}"
                );
            }
            let line = x64
                .lines()
                .find(|l| l.starts_with(&format!("LangString BEEZIP_X64_ON_ARM {id} ")))
                .unwrap();
            assert!(line.contains("x64") && line.contains("ARM64"), "{line}");
            // A paragraph, a blank line, then the question, all on the LangString's line.
            assert_eq!(line.matches("$\\n").count(), 2, "{line}");
            assert!(line.contains("$\\n$\\n"), "{line}");
            assert!(line.ends_with('"'), "{line}");
        }
        assert!(x64.contains(
            "LangString BEEZIP_X64_ON_ARM 1033 \"This PC has an ARM processor. For BeeZip's items \
             in Explorer's right-click menu and its preview pane, use BeeZip's ARM64 installer \
             instead.$\\n$\\nInstall the x64 version anyway?\"\n"
        ));
    }

    #[test]
    fn the_updater_takes_its_key_from_the_environment_first() {
        let dir = tempfile::tempdir().unwrap();
        let env = |vars: &'static [(&'static str, &'static str)]| {
            move |name: &str| {
                vars.iter()
                    .find(|(k, _)| *k == name)
                    .map(|(_, v)| (*v).to_owned())
            }
        };
        // No key anywhere: the config is left alone, and signing for the updater is refused.
        let mut config = json!({ "bundle": {} });
        updater(dir.path(), &mut config, &env(&[])).unwrap();
        assert_eq!(
            config,
            json!({ "bundle": {} }),
            "nothing added, not even a null"
        );
        assert_eq!(null_at(&config, ""), None);
        assert_eq!(
            null_at(&json!({ "plugins": { "updater": null } }), ""),
            Some("/plugins/updater".into())
        );
        assert!(
            updater(
                dir.path(),
                &mut config,
                &env(&[("TAURI_SIGNING_PRIVATE_KEY", "k")])
            )
            .is_err()
        );

        std::fs::create_dir_all(dir.path().join("packaging")).unwrap();
        std::fs::write(dir.path().join(UPDATER_PUBKEY), "from-the-file\n").unwrap();
        let mut config = json!({ "bundle": {} });
        updater(dir.path(), &mut config, &env(&[])).unwrap();
        assert_eq!(config["plugins"]["updater"]["pubkey"], "from-the-file");
        assert_eq!(config["bundle"]["createUpdaterArtifacts"], Value::Null);

        let mut config = json!({ "bundle": {} });
        let vars = env(&[
            ("BEEZIP_UPDATER_PUBKEY", "from-the-env"),
            (
                "BEEZIP_UPDATER_ENDPOINT",
                "http://127.0.0.1:8765/latest.json",
            ),
            ("TAURI_SIGNING_PRIVATE_KEY", "k"),
        ]);
        updater(dir.path(), &mut config, &vars).unwrap();
        let u = &config["plugins"]["updater"];
        assert_eq!(u["pubkey"], "from-the-env");
        assert_eq!(u["endpoints"], json!(["http://127.0.0.1:8765/latest.json"]));
        assert_eq!(u["dangerousInsecureTransportProtocol"], true);
        assert_eq!(config["bundle"]["createUpdaterArtifacts"], true);
    }
}
