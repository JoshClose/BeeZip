//! `shell.status` (docs/M4.md §5.5): what Explorer's menu has in place, and what is wrong with it.

use std::path::PathBuf;

use beezip_menu::Item;
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::shell::Hive;
use crate::{CliSpec, CmdError, Command, Effect, JobCtx, Surfaces};

/// Show how BeeZip's Explorer menu is registered: the Windows build, the menu in place and its
/// keys, the app a click starts, the hidden items, the preview pane's file types, and any
/// problem, such as a DLL that has gone.
#[derive(Debug, Default, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
pub struct ShellStatusInput {}

/// One way of registering the menu.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(rename_all = "lowercase")]
pub enum ShellMode {
    /// HKCU keys: Windows 10's menu, and "Show more options" on Windows 11.
    Classic,
    /// The sparse package: Windows 11's own menu.
    Modern,
    /// The Microsoft Store package's own menu (docs/M12.md §3.2): this copy runs from it, and
    /// `shell.install` and `shell.uninstall` leave it alone.
    Store,
}

/// Which other copy of BeeZip has a menu in Explorer too.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(rename_all = "lowercase")]
pub enum OtherKind {
    /// The Microsoft Store package, seen from an installed or portable copy.
    Store,
    /// An installed or portable copy's menu, seen from the Store copy.
    Installed,
}

/// The Microsoft Store package this copy runs from.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct StoreInfo {
    /// The package's full name: `CloseConsultingInc.BeeZip_<version>_x64__<hash>`.
    pub full_name: String,
    /// The app's user model ID, `<family>!BeeZip`, which Windows 11's Default apps page takes.
    pub aumid: String,
}

/// Another copy of BeeZip whose menu Explorer shows beside this one's (docs/M12.md §4).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct OtherCopy {
    pub kind: OtherKind,
    /// The Store package's full name, or the installed copy's menu: its DLL or its package.
    pub detail: String,
}

/// The classic menu's keys.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ClassicKeys {
    /// The DLL the keys name.
    pub dll: Option<PathBuf>,
    /// Whether that DLL exists.
    pub dll_exists: bool,
    /// A "BeeZip" submenu, rather than each item at the top level.
    pub cascade: bool,
    /// The verbs, as `*\shell\BeeZip`.
    pub verbs: Vec<String>,
}

/// The package behind Windows 11's menu.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct PackageInfo {
    /// The package's full name: `BeeZip_<version>_neutral__<publisher hash>`.
    pub full_name: String,
    /// Registered from the unsigned manifest under Developer Mode, not from a signed package.
    pub development: bool,
    /// The folder the package's DLL is in, its external location.
    pub external_location: Option<PathBuf>,
    /// The DLL the package names.
    pub dll: Option<PathBuf>,
    /// Whether that DLL exists.
    pub dll_exists: bool,
}

/// A file type whose preview is another app's, so BeeZip left it alone.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct PreviewSkipped {
    /// The extension, without its dot: `zip`.
    pub ext: String,
    /// That app's preview handler: its class's name and CLSID, or the CLSID alone.
    pub handler: String,
}

/// Explorer's preview pane: BeeZip's preview handler and the file types it's on (docs/M16.md
/// §4.1).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct PreviewInfo {
    /// The DLL the handler's class names.
    pub dll: Option<PathBuf>,
    /// Whether that DLL exists.
    pub dll_exists: bool,
    /// `[shell] preview`, as the settings the DLLs read have it.
    pub on: bool,
    /// The file types whose preview is BeeZip's, without their dots.
    pub covered: Vec<String>,
    /// File types BeeZip opens whose preview is another app's.
    pub skipped: Vec<PreviewSkipped>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ShellStatusOutput {
    /// Windows' build number (19045 is Windows 10 22H2; Windows 11 starts at 22000).
    pub windows_build: Option<u32>,
    /// Whether Developer Mode is on, which lets an unsigned package register.
    pub developer_mode: bool,
    /// The registration in place, if any.
    pub mode: Option<ShellMode>,
    /// The classic menu's keys, if there are any.
    pub classic: Option<ClassicKeys>,
    /// Windows 11's package, if it is registered.
    pub package: Option<PackageInfo>,
    /// The `BeeZip.exe` a click starts.
    pub app: Option<PathBuf>,
    /// The items left out of the menu.
    pub hidden: Vec<Item>,
    /// The classic menu's submenu setting.
    pub cascade: bool,
    /// Explorer's preview pane, when BeeZip's handler is registered (from M16). The Store
    /// copy's comes with its package, and isn't reported.
    pub preview: Option<PreviewInfo>,
    /// What is wrong, in words: a DLL or app that has gone, keys without settings.
    pub problems: Vec<String>,
    /// The Microsoft Store package, when this copy runs from it (from M12).
    pub store: Option<StoreInfo>,
    /// Other copies of BeeZip with a menu in Explorer too, so Explorer shows two (from M12).
    pub others: Vec<OtherCopy>,
}

pub struct ShellStatus;

impl Command for ShellStatus {
    const NAME: &'static str = "shell.status";
    const EFFECT: Effect = Effect::ReadOnly;
    const SURFACES: Surfaces = Surfaces::NO_MCP;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "status",
        aliases: &[],
        group: Some("shell"),
    });

    type Input = ShellStatusInput;
    type Output = ShellStatusOutput;

    fn run(_: ShellStatusInput, cx: &mut JobCtx) -> Result<ShellStatusOutput, CmdError> {
        status(cx.shell_hive())
    }

    fn human(out: &ShellStatusOutput) -> Option<String> {
        Some(human(out))
    }
}

#[cfg(windows)]
pub(crate) fn status(hive: &Hive) -> Result<ShellStatusOutput, CmdError> {
    use crate::shell::{classic, mirror, package, preview, store, system};

    if let Some(current) = store::current() {
        return Ok(store_status(hive, &current));
    }
    // A lookup that fails only leaves the other copy unmentioned.
    let others = package::find_store(hive)
        .ok()
        .flatten()
        .map(|full_name| OtherCopy {
            kind: OtherKind::Store,
            detail: full_name,
        })
        .into_iter()
        .collect();
    let keys = classic::read(hive);
    let mirror = mirror::read(hive);
    let mut problems = Vec::new();
    let package = package::find(hive)?.into_iter().next().map(|p| {
        let dll = p.dll();
        let dll_exists = dll.as_ref().is_some_and(|d| d.is_file());
        if !dll_exists {
            problems.push(match &dll {
                Some(d) => format!(
                    "Windows 11's menu is served from {}, which isn't there: `beezip shell \
                     install` repairs it",
                    d.display()
                ),
                None => format!(
                    "{} doesn't say where the menu's DLL is: `beezip shell install` repairs it",
                    p.full_name
                ),
            });
        }
        PackageInfo {
            full_name: p.full_name,
            development: p.development,
            external_location: p.external,
            dll,
            dll_exists,
        }
    });
    let classic = keys.map(|k| {
        let dll_exists = k.dll.as_ref().is_some_and(|d| d.is_file());
        match &k.dll {
            Some(dll) if !dll_exists => problems.push(format!(
                "the menu's DLL, {}, isn't there: `beezip shell install` puts it back",
                dll.display()
            )),
            None => problems.push(
                "the menu's verbs are there without their DLL: `beezip shell install` repairs them"
                    .into(),
            ),
            Some(_) => {}
        }
        ClassicKeys {
            dll: k.dll,
            dll_exists,
            cascade: k.cascade,
            verbs: k.verbs,
        }
    });
    let registered = classic.is_some() || package.is_some();
    if classic.is_some() && package.is_some() {
        problems.push(
            "both menus are registered, so BeeZip shows twice under \"Show more options\": \
             `beezip shell install` keeps one"
                .into(),
        );
    }
    if let Some(app) = mirror.as_ref().and_then(|m| m.app.as_ref())
        && registered
        && !app.is_file()
    {
        problems.push(format!(
            "a click starts {}, which isn't there",
            app.display()
        ));
    }
    if registered && mirror.is_none() {
        problems.push(
            "the menu is registered without its settings: `beezip shell install` repairs it".into(),
        );
    }
    let on = mirror.as_ref().is_none_or(|m| m.preview);
    let preview = preview::read(hive).map(|k| {
        let dll_exists = k.dll.as_ref().is_some_and(|d| d.is_file());
        match &k.dll {
            Some(dll) if !dll_exists => problems.push(format!(
                "the preview pane's DLL, {}, isn't there: `beezip shell install` puts it back",
                dll.display()
            )),
            None if k.class => problems.push(
                "the preview pane's handler is registered without its DLL: `beezip shell \
                 install` repairs it"
                    .into(),
            ),
            None => problems.push(
                "file types name BeeZip's preview, which isn't registered: `beezip shell \
                 install` repairs it"
                    .into(),
            ),
            Some(_) => {}
        }
        if k.class && !k.listed {
            problems.push(
                "Windows' list of preview handlers leaves BeeZip's out: `beezip shell install` \
                 repairs it"
                    .into(),
            );
        }
        if on && k.class && !k.missing.is_empty() {
            let exts: Vec<String> = k.missing.iter().map(|e| format!(".{e}")).collect();
            problems.push(format!(
                "{} {} no preview: `beezip shell install` adds it",
                exts.join(", "),
                if exts.len() == 1 { "has" } else { "have" }
            ));
        }
        if !on && !k.covered.is_empty() {
            problems.push(format!(
                "the preview pane is off in the settings, but {} file types still show BeeZip's \
                 preview: `beezip shell install` takes it off",
                k.covered.len()
            ));
        }
        PreviewInfo {
            dll: k.dll,
            dll_exists,
            on,
            covered: k.covered,
            skipped: k
                .skipped
                .into_iter()
                .map(|(ext, handler)| PreviewSkipped { ext, handler })
                .collect(),
        }
    });
    let mode = if package.is_some() {
        Some(ShellMode::Modern)
    } else {
        classic.as_ref().map(|_| ShellMode::Classic)
    };
    Ok(ShellStatusOutput {
        windows_build: system::build(),
        developer_mode: system::developer_mode(),
        mode,
        app: mirror.as_ref().and_then(|m| m.app.clone()),
        hidden: mirror
            .as_ref()
            .map(|m| m.hidden.clone())
            .unwrap_or_default(),
        cascade: mirror.as_ref().is_none_or(|m| m.cascade),
        classic,
        package,
        preview,
        problems,
        store: None,
        others,
    })
}

/// The Store copy's status: the package's own menu, served by the `BeeZip.exe` beside its DLL,
/// with the items the mirror hides. What an installed or portable copy registered is another
/// copy's menu, which the package also sees through the real HKCU (docs/M12.md §3.2, §4).
#[cfg(windows)]
fn store_status(hive: &Hive, current: &crate::shell::store::Current) -> ShellStatusOutput {
    use crate::shell::{classic, install_dir, mirror, package, system};

    let mut others = Vec::new();
    if let Some(keys) = classic::read(hive) {
        others.push(OtherCopy {
            kind: OtherKind::Installed,
            detail: keys.dll.map_or_else(
                || "the classic menu".to_owned(),
                |d| d.display().to_string(),
            ),
        });
    }
    for p in package::find(hive).unwrap_or_default() {
        others.push(OtherCopy {
            kind: OtherKind::Installed,
            detail: p.full_name,
        });
    }
    ShellStatusOutput {
        windows_build: system::build(),
        developer_mode: system::developer_mode(),
        mode: Some(ShellMode::Store),
        classic: None,
        package: None,
        app: install_dir().map(|d| d.join("BeeZip.exe")),
        hidden: mirror::read(hive).map(|m| m.hidden).unwrap_or_default(),
        cascade: true,
        preview: None,
        problems: Vec::new(),
        store: Some(StoreInfo {
            full_name: current.full_name.clone(),
            aumid: format!(
                "{}!{}",
                crate::shell::store::FAMILY,
                crate::shell::store::APP_ID
            ),
        }),
        others,
    }
}

#[cfg(not(windows))]
pub(crate) fn status(_: &Hive) -> Result<ShellStatusOutput, CmdError> {
    Err(crate::shell::unsupported())
}

fn human(out: &ShellStatusOutput) -> String {
    let mut lines = Vec::new();
    let windows = match out.windows_build {
        Some(b) if b >= 22_000 => format!("Windows 11 (build {b})"),
        Some(b) => format!("Windows 10 (build {b})"),
        None => "Windows (build unknown)".into(),
    };
    let dev = if out.developer_mode {
        ", Developer Mode on"
    } else {
        ""
    };
    lines.push(format!("windows    {windows}{dev}"));
    lines.push(format!(
        "menu       {}",
        match (out.mode, &out.package) {
            (Some(ShellMode::Classic), _) => "classic",
            (Some(ShellMode::Modern), Some(p)) if p.development => {
                "Windows 11 (a development package)"
            }
            (Some(ShellMode::Modern), _) => "Windows 11",
            (Some(ShellMode::Store), _) => "the Microsoft Store package's",
            (None, _) => "not installed",
        }
    ));
    if let Some(store) = &out.store {
        lines.push(format!("store      {}", store.full_name));
    }
    if let Some(p) = &out.package {
        lines.push(format!("package    {}", p.full_name));
        let dll = p
            .dll
            .as_ref()
            .map_or_else(|| "unknown".into(), |d| d.display().to_string());
        let missing = if p.dll_exists { "" } else { " (missing)" };
        lines.push(format!("dll        {dll}{missing}"));
    }
    if let Some(c) = &out.classic {
        let dll = c
            .dll
            .as_ref()
            .map_or_else(|| "none".into(), |d| d.display().to_string());
        let missing = if c.dll_exists { "" } else { " (missing)" };
        lines.push(format!("dll        {dll}{missing}"));
        lines.push(format!(
            "layout     {}",
            if c.cascade {
                "a \"BeeZip\" submenu"
            } else {
                "items at the top level"
            }
        ));
    }
    if let Some(app) = &out.app {
        lines.push(format!("app        {}", app.display()));
    }
    if !out.hidden.is_empty() {
        let ids: Vec<&str> = out.hidden.iter().map(|i| i.id()).collect();
        lines.push(format!("hidden     {}", ids.join(", ")));
    }
    if let Some(p) = &out.preview {
        let state = match (p.on, p.covered.len()) {
            (false, _) => "off".to_owned(),
            (true, 1) => "on, for 1 file type".to_owned(),
            (true, n) => format!("on, for {n} file types"),
        };
        lines.push(format!("preview    {state}"));
        let dll = p
            .dll
            .as_ref()
            .map_or_else(|| "none".into(), |d| d.display().to_string());
        let missing = if p.dll_exists { "" } else { " (missing)" };
        lines.push(format!("           {dll}{missing}"));
        for s in &p.skipped {
            lines.push(format!(
                "           .{} is left to another app's preview, {}",
                s.ext, s.handler
            ));
        }
    }
    for p in &out.problems {
        lines.push(format!("problem    {p}"));
    }
    for o in &out.others {
        lines.push(format!("also       {}", other_words(o)));
    }
    lines.join("\n")
}

/// Another copy's line in `beezip shell status`.
fn other_words(o: &OtherCopy) -> String {
    match o.kind {
        OtherKind::Store => format!(
            "BeeZip from the Microsoft Store ({}), so Explorer shows two BeeZip menus: uninstall \
             one of the two copies",
            o.detail
        ),
        OtherKind::Installed => format!(
            "an installed or portable BeeZip's menu ({}), so Explorer shows two BeeZip menus: \
             uninstall one of the two copies, or remove that copy's menu in its Settings",
            o.detail
        ),
    }
}
