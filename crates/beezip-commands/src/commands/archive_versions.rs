use std::path::PathBuf;

use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use beezip_core::{format::bhive::BhiveReader, time};

use crate::{
    Access, CliSpec, CmdError, Command, Effect, JobCtx, Surfaces,
    commands::util::{Opening, with_archive},
    wire::{Secret, human_size},
};

/// List the versions of a .bhive that was edited in place: each edit appends to the file and
/// keeps the version before it readable, until `archive.compact` drops them. Says when an edit
/// was cut short. `version` on `archive.list`, `archive.extract`, `archive.test`,
/// `archive.info` and `archive.verify` reads an earlier one.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveVersionsInput {
    /// The archive.
    pub archive: PathBuf,
    /// The password or recovery key that opens it, if none of your keys does.
    #[arg(short, long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub password: Option<Secret>,
}

/// One version of a .bhive.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct VersionInfo {
    /// From 1, the first; the current one has the highest.
    pub number: u32,
    /// When it was written, RFC 3339 UTC, as the writer's clock said; `null` for the first.
    pub written: Option<String>,
    pub entries: u64,
    /// The file's length up to the end of this version.
    pub length: u64,
    /// Its index carries signatures; `archive.verify` with `version` checks them.
    pub signed: bool,
    pub current: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveVersionsOutput {
    pub archive: PathBuf,
    /// The first first.
    pub versions: Vec<VersionInfo>,
    /// Bytes only earlier versions use, which `archive.compact` drops.
    pub earlier_bytes: u64,
    /// Bytes after the last complete version, left by an edit that was cut short;
    /// `archive.repair` cuts them off.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub cut_short: Option<u64>,
}

pub struct ArchiveVersions;

impl Command for ArchiveVersions {
    const NAME: &'static str = "archive.versions";
    const EFFECT: Effect = Effect::ReadOnly;
    // M15 (docs/M15.md §8): on no surface until `m15-append` builds the versions.
    const SURFACES: Surfaces = Surfaces::NONE;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "versions",
        aliases: &[],
        group: None,
    });

    type Input = ArchiveVersionsInput;
    type Output = ArchiveVersionsOutput;

    fn access(input: &ArchiveVersionsInput) -> Vec<Access> {
        vec![Access::Read(input.archive.clone())]
    }

    fn run(
        input: ArchiveVersionsInput,
        cx: &mut JobCtx,
    ) -> Result<ArchiveVersionsOutput, CmdError> {
        let archive = crate::commands::util::absolute(&input.archive);
        with_archive(
            &input.archive,
            input.password.as_ref(),
            Opening::default(),
            cx,
            |a, cx| {
                let Some(reader) = a.opened.reader.as_any_mut().downcast_mut::<BhiveReader>()
                else {
                    return Err(CmdError::invalid_args(format!(
                        "{} isn't a .bhive: only a .bhive keeps versions",
                        input.archive.display()
                    )));
                };
                let history = reader.history();
                let versions = reader.versions(cx)?;
                let count = versions.len();
                Ok(ArchiveVersionsOutput {
                    archive: archive.clone(),
                    versions: versions
                        .into_iter()
                        .enumerate()
                        .map(|(i, v)| VersionInfo {
                            number: v.number,
                            written: v.written.map(time::rfc3339),
                            entries: v.entries,
                            length: v.length,
                            signed: v.signed,
                            current: i + 1 == count,
                        })
                        .collect(),
                    earlier_bytes: history.earlier_bytes,
                    cut_short: history.cut_short,
                })
            },
        )
    }

    fn human(out: &ArchiveVersionsOutput) -> Option<String> {
        let mut s = String::new();
        for v in &out.versions {
            s.push_str(&format!(
                "{:>4}  {:<20}  {:>8} entries  {:>10}{}{}\n",
                v.number,
                v.written.as_deref().unwrap_or("-"),
                v.entries,
                human_size(v.length),
                if v.signed { "  signed" } else { "" },
                if v.current { "  (current)" } else { "" },
            ));
        }
        if out.earlier_bytes > 0 {
            s.push_str(&format!(
                "Earlier versions take {}; compact drops them.\n",
                human_size(out.earlier_bytes)
            ));
        }
        if let Some(cut) = out.cut_short {
            s.push_str(&format!(
                "The last edit was cut short: {} after version {} aren't part of the archive; \
                 repair cuts them off.\n",
                human_size(cut),
                out.versions.len()
            ));
        }
        Some(s.trim_end().to_owned())
    }
}
