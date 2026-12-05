//! `associations.status` and `associations.choose` (pre-1.0 item 9): which app opens each type
//! BeeZip opens, as the system says, and making it BeeZip. The welcome screen's card asks once,
//! and Settings shows the list. The work is in [`crate::associations`].

use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{CliSpec, CmdError, Command, Effect, JobCtx, Surfaces, Text, associations};

/// Show which app opens each archive type BeeZip opens, as the system says: on Windows its own
/// lookup, which a double-click in Explorer gets. Also whether this copy offers to be that app
/// (an installed copy, not a portable one), and on Windows the Settings page where it's chosen.
#[derive(Debug, Default, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
pub struct AssociationsStatusInput {}

/// What opens a file type now.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
#[serde(rename_all = "lowercase")]
pub enum Opener {
    /// This copy of BeeZip.
    BeeZip,
    /// No app yet, or a new one since the last choice: Windows asks which to use.
    Asks,
    /// Another app, or another copy of BeeZip.
    Other,
}

/// One file type and what opens it.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct TypeOpener {
    /// The extension, without its dot: `zip`.
    pub ext: String,
    pub opener: Opener,
    /// The other app's name, for `other`: "Windows Explorer", "BeeZip from the Microsoft Store".
    pub app: Option<String>,
    /// `app` in the person's language, when BeeZip named it rather than the system: another
    /// copy of BeeZip, or an app with no name (docs/M19.md §3.3).
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub app_text: Option<Text>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct AssociationsStatusOutput {
    /// Whether this copy offers to be the app for archives: an installed copy (the installer's or
    /// the Store's, the deb's or the rpm's, a Mac app), not a portable copy, an AppImage or a
    /// development build.
    pub offer: bool,
    /// On Windows, the Settings page `associations.choose` opens: BeeZip's own on Windows 11 once
    /// the installer or the Store registered it, the Default apps page otherwise.
    pub page: Option<String>,
    /// Each type BeeZip opens here, sorted by extension, and what opens it now. Empty where the
    /// system can't say (macOS before 12, Linux without `xdg-mime`).
    pub types: Vec<TypeOpener>,
}

pub struct AssociationsStatus;

impl Command for AssociationsStatus {
    const NAME: &'static str = "associations.status";
    const EFFECT: Effect = Effect::ReadOnly;
    const SURFACES: Surfaces = Surfaces::NO_MCP;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "status",
        aliases: &[],
        group: Some("associations"),
    });

    type Input = AssociationsStatusInput;
    type Output = AssociationsStatusOutput;

    fn run(
        _: AssociationsStatusInput,
        cx: &mut JobCtx,
    ) -> Result<AssociationsStatusOutput, CmdError> {
        Ok(AssociationsStatusOutput {
            offer: associations::offer(),
            page: associations::page(cx.shell_hive()),
            types: associations::types(cx.shell_app()),
        })
    }

    fn human(out: &AssociationsStatusOutput) -> Option<String> {
        Some(status_lines(out))
    }
}

/// Make BeeZip the app that opens archives. Windows lets each person choose for themselves, so
/// there it opens BeeZip's page in Settings, where you pick BeeZip for each type you use. On
/// macOS it asks the system for each type, which may ask you to confirm; on Linux it runs
/// `xdg-mime default` for each type BeeZip's desktop entry lists. Only an installed copy can.
#[derive(Debug, Default, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
pub struct AssociationsChooseInput {}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct AssociationsChooseOutput {
    /// The Settings page opened, on Windows.
    pub page: Option<String>,
    /// The types now BeeZip's: extensions on macOS, MIME types on Linux.
    pub set: Vec<String>,
    /// What didn't work, in words.
    pub problems: Vec<String>,
}

pub struct AssociationsChoose;

impl Command for AssociationsChoose {
    const NAME: &'static str = "associations.choose";
    const EFFECT: Effect = Effect::System;
    const SURFACES: Surfaces = Surfaces::NO_MCP;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "choose",
        aliases: &[],
        group: Some("associations"),
    });

    type Input = AssociationsChooseInput;
    type Output = AssociationsChooseOutput;

    fn run(
        _: AssociationsChooseInput,
        cx: &mut JobCtx,
    ) -> Result<AssociationsChooseOutput, CmdError> {
        associations::choose(cx.shell_hive())
    }

    fn human(out: &AssociationsChooseOutput) -> Option<String> {
        let mut lines = Vec::new();
        if let Some(page) = &out.page {
            lines.push(format!(
                "Opened {page}: choose BeeZip there for each type you use."
            ));
        }
        if !out.set.is_empty() {
            lines.push(format!(
                "BeeZip opens {} {} now.",
                out.set.len(),
                if out.set.len() == 1 { "type" } else { "types" }
            ));
        }
        lines.extend(out.problems.iter().map(|p| format!("problem: {p}")));
        Some(lines.join("\n"))
    }
}

/// `beezip associations status`: the offer, the page, then the types by who opens them.
fn status_lines(out: &AssociationsStatusOutput) -> String {
    let mut lines = vec![format!(
        "offer      {}",
        if out.offer {
            "yes"
        } else {
            "no: this copy isn't installed"
        }
    )];
    if let Some(page) = &out.page {
        lines.push(format!("page       {page}"));
    }
    if out.types.is_empty() {
        lines.push("types      the system doesn't say".into());
    }
    let exts = |pick: &dyn Fn(&TypeOpener) -> bool| {
        out.types
            .iter()
            .filter(|t| pick(t))
            .map(|t| format!(".{}", t.ext))
            .collect::<Vec<_>>()
            .join(", ")
    };
    for (label, opener) in [("beezip", Opener::BeeZip), ("asks", Opener::Asks)] {
        let list = exts(&|t| t.opener == opener);
        if !list.is_empty() {
            lines.push(format!("{label:<10} {list}"));
        }
    }
    let mut apps: Vec<&str> = out
        .types
        .iter()
        .filter(|t| t.opener == Opener::Other)
        .filter_map(|t| t.app.as_deref())
        .collect();
    apps.sort_unstable();
    apps.dedup();
    for app in apps {
        let list = exts(&|t| t.opener == Opener::Other && t.app.as_deref() == Some(app));
        lines.push(format!("other      {app}: {list}"));
    }
    lines.join("\n")
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn status_groups_the_types_by_who_opens_them() {
        let t = |ext: &str, opener, app: Option<&str>| TypeOpener {
            ext: ext.into(),
            opener,
            app: app.map(Into::into),
            app_text: None,
        };
        let out = AssociationsStatusOutput {
            offer: true,
            page: Some("ms-settings:defaultapps?registeredAppUser=BeeZip".into()),
            types: vec![
                t("7z", Opener::BeeZip, None),
                t("bhive", Opener::BeeZip, None),
                t("rar", Opener::Asks, None),
                t("zip", Opener::Other, Some("Windows Explorer")),
                t("cbz", Opener::Other, Some("Comics")),
            ],
        };
        assert_eq!(
            status_lines(&out),
            "offer      yes\n\
             page       ms-settings:defaultapps?registeredAppUser=BeeZip\n\
             beezip     .7z, .bhive\n\
             asks       .rar\n\
             other      Comics: .cbz\n\
             other      Windows Explorer: .zip"
        );
    }
}
