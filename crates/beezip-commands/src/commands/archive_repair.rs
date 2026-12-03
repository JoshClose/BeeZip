use std::{
    io::Read as _,
    path::{Path, PathBuf},
};

use beezip_core::format::bhive::{
    self, layout,
    parity::{self, MendTo},
};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, ErrorCode, JobCtx, Surfaces,
    commands::{
        MendOutput, RecoveryDataCheck,
        archive_recovery_data::{damage_text, is_bhive, way_out},
        util::{absolute, as_given, open_options},
    },
    wire::{Secret, human_size},
};

/// Repair a .bhive. Damage its recovery data covers is mended byte for byte, into a new file
/// beside it (`name (repaired).bhive`) unless `in_place` or `to` say otherwise. An archive whose
/// last edit in place was cut short (the program was killed, or the machine lost power while it
/// appended) is cut back to its last complete version: what the cut-short edit wrote is lost, and
/// the archive as it was before it is kept. When both apply, the damage is mended first and the
/// mended archive is cut back, since damage at the end of an archive looks like an edit cut
/// short. Damage the recovery data can't mend fails with `Corrupt`, and nothing is cut. An
/// archive with neither is left as it is.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveRepairInput {
    /// The archive.
    pub archive: PathBuf,
    /// The password or recovery key that opens it, if none of your keys does: an encrypted
    /// archive's versions are checked before anything is cut. Mending needs none.
    #[arg(short, long)]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub password: Option<Secret>,
    /// Write the mended archive here instead of beside the damaged one. It must not exist.
    #[arg(long, value_name = "FILE")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub to: Option<PathBuf>,
    /// Mend the archive where it is, instead of writing a new file. On a failing disk, a new
    /// file elsewhere is safer.
    #[arg(long, num_args = 0..=1, require_equals = true, default_missing_value = "true")]
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub in_place: Option<bool>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveRepairOutput {
    pub archive: PathBuf,
    /// The repaired archive's size before and after it was cut back: the mended one's, when the
    /// recovery data mended it.
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The version the archive ends with now. 0 when it wasn't read: an encrypted archive the
    /// recovery data mended, which had nothing to cut back and isn't opened, since mending
    /// needs no key.
    pub version: u32,
    /// What the recovery data mended, when there was damage it covers.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub mended: Option<crate::commands::MendOutput>,
    /// What the archive's recovery data found before anything was mended, when it has some.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    #[ts(optional)]
    pub recovery_data: Option<RecoveryDataCheck>,
}

pub struct ArchiveRepair;

impl Command for ArchiveRepair {
    const NAME: &'static str = "archive.repair";
    const EFFECT: Effect = Effect::Destructive;
    const SURFACES: Surfaces = Surfaces::ALL;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "repair",
        aliases: &[],
        group: None,
    });

    type Input = ArchiveRepairInput;
    type Output = ArchiveRepairOutput;

    fn access(input: &ArchiveRepairInput) -> Vec<Access> {
        // The file beside it is in the archive's folder.
        let mut access = vec![Access::Write(input.archive.clone())];
        access.extend(input.to.clone().map(Access::Write));
        access
    }

    fn run(input: ArchiveRepairInput, cx: &mut JobCtx) -> Result<ArchiveRepairOutput, CmdError> {
        if input.to.is_some() && input.in_place == Some(true) {
            return Err(CmdError::invalid_args(
                "`to` writes the mended archive elsewhere and `in_place` over it: give one",
            ));
        }
        let path = absolute(&input.archive);
        let canonical = std::fs::canonicalize(&path).map_err(|e| {
            CmdError::from(beezip_core::Error::io(
                format!("opening {}", input.archive.display()),
                &e,
            ))
        })?;
        let _guard = cx.edit_lock(&canonical)?;
        cx.set_password(input.password.as_ref());
        cx.set_archive(&path);
        let result = repair(input, &path, cx);
        if let Some(cache) = cx.cache() {
            cache.evict(&canonical);
        }
        result
    }

    fn human(out: &ArchiveRepairOutput) -> Option<String> {
        let mut lines = Vec::new();
        let mut repaired = &out.archive;
        if let Some(m) = &out.mended {
            let into = if m.out == out.archive {
                "in place".to_owned()
            } else {
                format!("into {}", m.out.display())
            };
            lines.push(format!(
                "Mended {} {into}: rebuilt {} from its recovery data, byte for byte",
                out.archive.display(),
                mended_text(m)
            ));
            repaired = &m.out;
        }
        if out.bytes_before != out.bytes_after {
            lines.push(format!(
                "Cut {} back to version {}: {} → {}",
                repaired.display(),
                out.version,
                human_size(out.bytes_before),
                human_size(out.bytes_after)
            ));
        } else if out.mended.is_none() {
            lines.push(match &out.recovery_data {
                Some(_) => format!(
                    "{}: its recovery data finds no damage, and it ends in a complete version \
                     ({}): nothing to repair",
                    out.archive.display(),
                    out.version
                ),
                None => format!(
                    "{} ends in a complete version ({}): nothing to repair",
                    out.archive.display(),
                    out.version
                ),
            });
        }
        Some(lines.join("\n"))
    }
}

/// What the recovery data rebuilt: `2 damaged places (480 KiB)`, and its own blocks.
fn mended_text(m: &MendOutput) -> String {
    let places = |n: u32| format!("{n} damaged {}", if n == 1 { "place" } else { "places" });
    let own = |n: u32| {
        format!(
            "{n} {} of the recovery data itself",
            if n == 1 { "block" } else { "blocks" }
        )
    };
    match (m.blocks, m.recovery_blocks) {
        (0, r) => own(r),
        (b, 0) => format!("{} ({})", places(b), human_size(m.bytes)),
        (b, r) => format!("{} ({}) and {}", places(b), human_size(m.bytes), own(r)),
    }
}

/// Mends what the recovery data covers, then cuts back what an edit cut short left.
///
/// Mending comes first: damage to the last index reads as an edit cut short, and cutting back
/// would throw away the version the recovery data can mend. What a cut-short edit wrote has no
/// recovery block, so the cut-back then finds it in the mended archive as it would have in the
/// damaged one. Damage left unmended stops the repair before anything is cut, for the same
/// reason.
fn repair(
    input: ArchiveRepairInput,
    path: &Path,
    cx: &mut JobCtx,
) -> Result<ArchiveRepairOutput, CmdError> {
    // Mending is Reed–Solomon, as encoding is: it takes the threads compressing does.
    let threads = cx.config()?.create.threads;
    let report = if is_bhive(path) {
        parity::check_with(path, threads, cx)?
    } else {
        None
    };
    let checked = report.as_ref().map(RecoveryDataCheck::from);
    let mut mended = None;
    let mut target = path.to_path_buf();
    if let (Some(report), Some(check)) = (&report, &checked)
        && report.damaged()
    {
        let details = |mended: Option<&MendOutput>| {
            let mut d = serde_json::json!({ "recovery_data": check });
            if let Some(m) = mended {
                d["mended"] = serde_json::to_value(m).unwrap_or_default();
            }
            d
        };
        if !report.damage.iter().any(|d| d.mendable) {
            return Err(CmdError::new(
                ErrorCode::Corrupt,
                format!(
                    "{} is {}: {}. Nothing was written; `extract` still takes out every file \
                     whose cells are whole",
                    input.archive.display(),
                    damage_text(check),
                    way_out(check, &input.archive)
                ),
            )
            .with_details(details(None)));
        }
        let to = match (&input.to, input.in_place) {
            (Some(to), _) => MendTo::File(absolute(to)),
            (None, Some(true)) => MendTo::InPlace,
            (None, _) => MendTo::Beside,
        };
        let done = parity::mend_with(path, &to, threads, cx)?;
        // Blocks that read when checked and not when mended: nothing was written.
        if done.mended.is_empty() {
            return Err(CmdError::new(
                ErrorCode::Corrupt,
                format!(
                    "{} is {}, and the recovery data couldn't mend it after all: more of it \
                     failed to read as it was mended. Nothing was written",
                    input.archive.display(),
                    damage_text(check)
                ),
            )
            .with_details(details(None)));
        }
        target = done.out.clone();
        let mut m = MendOutput::of(&done);
        // Shown as the input gave the archive's path.
        m.out = match (&to, &input.to) {
            (MendTo::File(_), Some(given)) => given.clone(),
            (MendTo::InPlace, _) => input.archive.clone(),
            _ => as_given(&input.archive, std::slice::from_ref(&done.out))
                .pop()
                .unwrap_or(done.out),
        };
        if m.unmendable_parts > 0 {
            let left = match m.unmendable_parts {
                1 => "1 part has more damage than its recovery data mends, and was left as it \
                      was"
                .to_owned(),
                n => format!(
                    "{n} parts have more damage than their recovery data mends, and were left \
                     as they were"
                ),
            };
            return Err(CmdError::new(
                ErrorCode::Corrupt,
                format!(
                    "Mended what the recovery data could of {} into {}, but {left}",
                    input.archive.display(),
                    m.out.display(),
                ),
            )
            .with_details(details(Some(&m))));
        }
        mended = Some(m);
    }
    // Mending needs no key. Cutting back opens the archive, so an encrypted one is opened only
    // when something lies after its last recovery block, which only an edit cut short leaves.
    let tail = report
        .as_ref()
        .is_some_and(|r| r.info.uncovered.iter().any(|u| u.end >= r.info.file_len));
    if mended.is_some() && !tail && encrypted(&target) {
        let len = std::fs::metadata(&target)
            .map_err(|e| CmdError::from(beezip_core::Error::io("reading the mended archive", &e)))?
            .len();
        return Ok(ArchiveRepairOutput {
            archive: input.archive,
            bytes_before: len,
            bytes_after: len,
            version: 0,
            mended,
            recovery_data: checked,
        });
    }
    let open = open_options(None, cx);
    let r = bhive::repair(&target, &open, cx)?;
    Ok(ArchiveRepairOutput {
        archive: input.archive,
        bytes_before: r.bytes_before,
        bytes_after: r.bytes_after,
        version: r.version,
        mended,
        recovery_data: checked,
    })
}

/// Whether the `.bhive` at `path` is encrypted, as its header says.
fn encrypted(path: &Path) -> bool {
    let mut header = [0u8; layout::HEADER_LEN];
    std::fs::File::open(path)
        .and_then(|mut f| f.read_exact(&mut header))
        .ok()
        .and_then(|()| layout::check_header(&header).ok())
        .is_some_and(|features| features & layout::FEATURE_ENCRYPTED != 0)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn out() -> ArchiveRepairOutput {
        ArchiveRepairOutput {
            archive: "a.bhive".into(),
            bytes_before: 3 << 20,
            bytes_after: 3 << 20,
            version: 2,
            mended: None,
            recovery_data: None,
        }
    }

    #[test]
    fn cli_matches_json() {
        crate::commands::util::tests::cli_matches_json::<ArchiveRepairInput>(
            &["a.bhive"],
            serde_json::json!({ "archive": "a.bhive" }),
        );
        crate::commands::util::tests::cli_matches_json::<ArchiveRepairInput>(
            &["a.bhive", "--to", "b.bhive", "--in-place=false"],
            serde_json::json!({ "archive": "a.bhive", "to": "b.bhive", "in_place": false }),
        );
    }

    #[test]
    fn says_what_it_did() {
        let say = |o: &ArchiveRepairOutput| ArchiveRepair::human(o).unwrap();
        assert_eq!(
            say(&out()),
            "a.bhive ends in a complete version (2): nothing to repair"
        );
        let mended = MendOutput {
            out: "a (repaired).bhive".into(),
            blocks: 2,
            bytes: 128 << 10,
            recovery_blocks: 1,
            unmendable_parts: 0,
        };
        let o = ArchiveRepairOutput {
            bytes_after: 2 << 20,
            mended: Some(mended.clone()),
            ..out()
        };
        assert_eq!(
            say(&o),
            "Mended a.bhive into a (repaired).bhive: rebuilt 2 damaged places (128.0 KiB) and 1 \
             block of the recovery data itself from its recovery data, byte for byte\n\
             Cut a (repaired).bhive back to version 2: 3.0 MiB → 2.0 MiB"
        );
        let o = ArchiveRepairOutput {
            mended: Some(MendOutput {
                out: "a.bhive".into(),
                recovery_blocks: 0,
                ..mended
            }),
            ..out()
        };
        assert_eq!(
            say(&o),
            "Mended a.bhive in place: rebuilt 2 damaged places (128.0 KiB) from its recovery \
             data, byte for byte"
        );
    }
}
