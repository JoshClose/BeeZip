//! Recovery data for `.bhive` (docs/M17.md §5): `archive.recovery_data` adds it, and what the
//! other commands say of it (`info`, `test`, `repair`, and any error about a damaged `.bhive`).

use std::{
    io::Read as _,
    path::{Path, PathBuf},
};

use beezip_core::format::bhive::{
    layout::MAGIC,
    parity::{self, Amount, CheckReport, RecoveryInfo, Setting},
};
use schemars::JsonSchema;
use serde::{Deserialize, Serialize};
use serde_json::Value;
use ts_rs::TS;

use crate::{
    Access, CliSpec, CmdError, Command, Effect, ErrorCode, JobCtx, Surfaces,
    commands::util::{absolute, archive_stem},
    wire::human_size,
};

/// Add recovery data to a `.bhive`, or more of it: blocks that let `repair` rebuild damaged
/// parts of the archive byte for byte (docs/bhive.md §14). It is appended with a copy of the
/// archive's index, so it needs no password, keeps the signatures and adds no version; blocks
/// added before stay until the archive is compacted. To remove it, compact with
/// `recovery_data: off`. Test the archive first: recovery data added to a damaged archive can
/// only bring the damage back, so an archive whose recovery data finds damage is refused.
#[derive(Debug, Clone, Serialize, Deserialize, JsonSchema, clap::Args, TS)]
#[serde(deny_unknown_fields)]
#[ts(optional_fields)]
pub struct ArchiveRecoveryDataInput {
    /// The archive.
    pub archive: PathBuf,
    /// How much: a percentage of the archive (`3%`, up to 50%) or a size (`50MiB`).
    #[arg(value_name = "AMOUNT")]
    pub amount: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct ArchiveRecoveryDataOutput {
    pub archive: PathBuf,
    pub bytes_before: u64,
    pub bytes_after: u64,
    /// The archive's recovery data now.
    pub recovery_data: RecoveryDataInfo,
}

/// A `.bhive`'s recovery data (docs/bhive.md §14).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct RecoveryDataInfo {
    /// What it was written with, as `3%`; `None` when it was a size.
    pub amount: Option<String>,
    /// The recovery data's bytes, every part's.
    pub bytes: u64,
    /// Separate damaged places it mends: in the part that mends fewest.
    pub places: u32,
    /// The longest run of damage it mends, in bytes: in that part.
    pub run: u64,
    /// Parts it is in: one for an archive written at once, and one for each edit in place.
    pub parts: u32,
    /// Bytes no recovery data covers: what a BeeZip without it appended.
    pub uncovered: u64,
}

impl From<&RecoveryInfo> for RecoveryDataInfo {
    fn from(info: &RecoveryInfo) -> Self {
        let weakest = info.parts.iter().min_by_key(|p| p.places());
        RecoveryDataInfo {
            amount: info.amount().map(|a| a.to_string()),
            bytes: info.bytes(),
            places: weakest.map_or(0, |p| p.places()),
            run: weakest.map_or(0, |p| p.run()),
            parts: info.parts.len() as u32,
            uncovered: info.uncovered.iter().map(|r| r.end - r.start).sum(),
        }
    }
}

/// What `test` found against a `.bhive`'s recovery data.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct RecoveryDataCheck {
    pub info: RecoveryDataInfo,
    /// Damage in what it covers.
    pub damaged: bool,
    /// Every damaged part can be mended: `repair` mends it.
    pub mendable: bool,
    /// Damaged blocks, of the archive's bytes and of the recovery data's (its blocks, and the
    /// copies of its head and checksums).
    pub blocks: u32,
    /// The damaged blocks' bytes, of the archive's.
    pub bytes: u64,
    /// Parts with more damage than their recovery data mends.
    pub unmendable_parts: u32,
}

impl From<&CheckReport> for RecoveryDataCheck {
    fn from(report: &CheckReport) -> Self {
        RecoveryDataCheck {
            info: RecoveryDataInfo::from(&report.info),
            damaged: report.damaged(),
            mendable: report.mendable(),
            blocks: report
                .damage
                .iter()
                .map(|d| d.data_blocks + d.recovery_blocks + d.copies)
                .sum(),
            bytes: report.damage.iter().map(|d| d.bytes).sum(),
            unmendable_parts: report.damage.iter().filter(|d| !d.mendable).count() as u32,
        }
    }
}

/// What `repair` mended from the recovery data.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, JsonSchema, TS)]
pub struct MendOutput {
    /// The mended archive: beside the damaged one, unless `in_place` or `to`.
    pub out: PathBuf,
    /// Data blocks rebuilt.
    pub blocks: u32,
    /// Their bytes.
    pub bytes: u64,
    /// Blocks of the recovery data itself that were damaged (its blocks, and the copies of its
    /// head and checksums), written again.
    #[serde(default)]
    pub recovery_blocks: u32,
    /// Parts with more damage than their recovery data mends, left as they were.
    pub unmendable_parts: u32,
}

impl MendOutput {
    pub(crate) fn of(report: &parity::MendReport) -> Self {
        MendOutput {
            out: report.out.clone(),
            blocks: report.mended.iter().map(|d| d.data_blocks).sum(),
            bytes: report.mended.iter().map(|d| d.bytes).sum(),
            recovery_blocks: report
                .mended
                .iter()
                .map(|d| d.recovery_blocks + d.copies)
                .sum(),
            unmendable_parts: report.unmendable.len() as u32,
        }
    }
}

/// `recovery_data` as an input gives it: `None` when not given.
pub(crate) fn setting(input: Option<&str>) -> Result<Option<Setting>, CmdError> {
    input
        .map(|s| s.parse::<Setting>().map_err(CmdError::from))
        .transpose()
}

/// `recovery_data` for a new archive, split into volumes or not. Recovery data is written only
/// to a `.bhive` in one file, so the config's default leaves a split one out; an amount asked
/// for is refused by the writer, saying so.
pub(crate) fn for_new(input: Option<&str>, split: bool) -> Result<Option<Setting>, CmdError> {
    Ok(match setting(input)? {
        None if split => Some(Setting::Off),
        given => given,
    })
}

/// Whether `path` starts as a `.bhive` does. Only a `.bhive` holds recovery data, and looking
/// for its blocks in another file would read it for nothing.
pub(crate) fn is_bhive(path: &Path) -> bool {
    let mut magic = [0u8; MAGIC.len()];
    std::fs::File::open(path)
        .and_then(|mut f| f.read_exact(&mut magic))
        .is_ok()
        && magic == MAGIC
}

/// `n` of a thing: `1 place`, `2 places`.
fn count(n: u64, one: &str, many: &str) -> String {
    format!("{n} {}", if n == 1 { one } else { many })
}

/// A path as people type it on a command line: quoted when it has a space.
pub(crate) fn typed(path: &Path) -> String {
    let shown = path.display().to_string();
    if shown.is_empty() || shown.contains(char::is_whitespace) {
        format!("\"{shown}\"")
    } else {
        shown
    }
}

/// The command that mends `archive`, for people to type: `beezip repair "my a.bhive"`.
pub(crate) fn repair_command(archive: &Path) -> String {
    format!("`beezip repair {}`", typed(archive))
}

/// What the recovery data mends, for `info`: `3%, 31.2 MiB: mends up to 128 damaged places, or
/// 31.2 MiB in a row`.
pub(crate) fn info_text(r: &RecoveryDataInfo) -> String {
    let mut s = match &r.amount {
        Some(a) => format!("{a}, {}", human_size(r.bytes)),
        None => human_size(r.bytes),
    };
    if r.parts > 1 {
        s.push_str(&format!(" in {} parts", r.parts));
    }
    s.push_str(&format!(
        ": mends up to {} damaged places{}, or {} in a row",
        r.places,
        if r.parts > 1 { " in each" } else { "" },
        human_size(r.run)
    ));
    s
}

/// The damage the recovery data found: `damaged in 2 places (480 KiB)`.
pub(crate) fn damage_text(c: &RecoveryDataCheck) -> String {
    let places = count(u64::from(c.blocks), "place", "places");
    if c.bytes == 0 {
        format!("damaged in {places} of the recovery data itself")
    } else {
        format!("damaged in {places} ({})", human_size(c.bytes))
    }
}

/// What can be done about the damage the recovery data found in `archive`.
pub(crate) fn way_out(c: &RecoveryDataCheck, archive: &Path) -> String {
    if c.mendable {
        format!("the recovery data can mend it: {}", repair_command(archive))
    } else {
        format!(
            "that's more than the recovery data mends (up to {} places, or {} in a row), so \
             it can't mend it",
            c.info.places,
            human_size(c.info.run)
        )
    }
}

/// What the recovery data, read against the whole file, says of damage found in `archive`.
pub(crate) fn verdict(c: &RecoveryDataCheck, archive: &Path) -> String {
    if c.damaged {
        format!("It is {}, and {}", damage_text(c), way_out(c, archive))
    } else {
        "Its recovery data finds no damage in what it covers, so it can't mend this".to_owned()
    }
}

/// What an error said before the recovery data's words were added to it, for their phrase
/// (docs/M19.md §3.3): its own phrase when it has one, else its message without its full stop.
fn said_before(err: &CmdError) -> Value {
    err.text.as_ref().map_or_else(
        || Value::String(err.message.trim_end_matches(['.', ' ']).to_owned()),
        |t| serde_json::to_value(t).unwrap_or_default(),
    )
}

/// A `Corrupt` error about `archive` ended with the recovery data's [`verdict`], and carrying it
/// as `details.recovery_data`. The app's phrase for it is one of `error-recovery-…`, with what
/// the error said before as `$error`.
pub(crate) fn checked(err: CmdError, c: &RecoveryDataCheck, archive: &Path) -> CmdError {
    let error = ("error", said_before(&err));
    let grown = CmdError {
        message: format!(
            "{}. {}",
            err.message.trim_end_matches(['.', ' ']),
            verdict(c, archive)
        ),
        details: with_detail(
            err.details,
            "recovery_data",
            serde_json::to_value(c).unwrap_or_default(),
        ),
        text: None,
        ..err
    };
    if !c.damaged {
        return grown.with_text("error-recovery-no-damage", [error]);
    }
    let places = ("places", Value::from(c.blocks));
    // Sizes in bytes, which the app writes as the language writes sizes (lib/i18n.ts).
    let size = ("size", Value::from(c.bytes));
    let command = ("command", Value::from(repair_command(archive)));
    let most = ("most", Value::from(c.info.places));
    let run = ("run", Value::from(c.info.run));
    match (c.mendable, c.bytes == 0) {
        (true, false) => grown.with_text("error-recovery-mends", [error, places, size, command]),
        (true, true) => grown.with_text("error-recovery-mends-itself", [error, places, command]),
        (false, false) => {
            grown.with_text("error-recovery-too-much", [error, places, size, most, run])
        }
        (false, true) => {
            grown.with_text("error-recovery-too-much-itself", [error, places, most, run])
        }
    }
}

/// `details` with `key` set: an object gets the key, and none becomes one.
pub(crate) fn with_detail(details: Option<Value>, key: &str, value: Value) -> Option<Value> {
    match details {
        None => Some(serde_json::json!({ key: value })),
        Some(Value::Object(mut map)) => {
            map.insert(key.to_owned(), value);
            Some(Value::Object(map))
        }
        other => other,
    }
}

/// A `Corrupt` error about a `.bhive` that has recovery data says that `repair` may mend it, and
/// carries the recovery data as `details.recovery_data_info` (a [`RecoveryDataInfo`]). Only
/// [`parity::find`] runs, which reads the blocks' heads, so it can't say for certain: `test`,
/// `repair` and `archive.recovery_data` read the whole file against the recovery data, say so,
/// and carry what they found as `details.recovery_data` (a [`RecoveryDataCheck`]). The registry
/// applies this to the error of every command that names an `archive`.
pub(crate) fn hint(command: &str, args: &Value, err: CmdError) -> CmdError {
    let said = err
        .details
        .as_ref()
        .is_some_and(|d| d.get("recovery_data").is_some() || d.get("recovery_data_info").is_some());
    // Repair says it all itself, and is what the hint would send people to.
    if err.code != ErrorCode::Corrupt || said || command == "archive.repair" {
        return err;
    }
    let Some(given) = args.get("archive").and_then(Value::as_str) else {
        return err;
    };
    let given = Path::new(given);
    let path = absolute(given);
    if !is_bhive(&path) {
        return err;
    }
    let Ok(Some(info)) = parity::find(&path) else {
        return err;
    };
    let info = serde_json::to_value(RecoveryDataInfo::from(&info)).unwrap_or_default();
    let error = said_before(&err);
    let command = repair_command(given);
    CmdError {
        message: format!(
            "{}. The archive has recovery data, which may mend it: {command}",
            err.message.trim_end_matches(['.', ' ']),
        ),
        details: with_detail(err.details, "recovery_data_info", info),
        text: None,
        ..err
    }
    .with_text(
        "error-recovery-may-mend",
        [("error", error), ("command", Value::from(command))],
    )
}

pub struct ArchiveRecoveryData;

impl Command for ArchiveRecoveryData {
    const NAME: &'static str = "archive.recovery_data";
    const EFFECT: Effect = Effect::Destructive;
    const SURFACES: Surfaces = Surfaces::ALL;
    const CLI: Option<CliSpec> = Some(CliSpec {
        name: "recovery-data",
        aliases: &[],
        group: None,
    });

    type Input = ArchiveRecoveryDataInput;
    type Output = ArchiveRecoveryDataOutput;

    fn access(input: &ArchiveRecoveryDataInput) -> Vec<Access> {
        vec![Access::Write(input.archive.clone())]
    }

    fn run(
        input: ArchiveRecoveryDataInput,
        cx: &mut JobCtx,
    ) -> Result<ArchiveRecoveryDataOutput, CmdError> {
        let amount: Amount = match input.amount.parse::<Setting>()? {
            Setting::Amount(a) => a,
            Setting::Off => {
                return Err(CmdError::invalid_args(format!(
                    "recovery data is taken out by compacting the archive without it: `beezip \
                     compact {} --recovery-data off`",
                    typed(&input.archive)
                )));
            }
        };
        let path = absolute(&input.archive);
        let canonical = std::fs::canonicalize(&path).map_err(|e| {
            CmdError::from(beezip_core::Error::io(
                format!("opening {}", input.archive.display()),
                &e,
            ))
        })?;
        if !is_bhive(&canonical) {
            let bhive = input
                .archive
                .with_file_name(format!("{}.bhive", archive_stem(&input.archive)));
            return Err(CmdError::invalid_args(format!(
                "{} isn't a .bhive: only a .bhive holds recovery data. Convert it to one that \
                 has some: `beezip convert {} {} --recovery-data {}`",
                input.archive.display(),
                typed(&input.archive),
                typed(&bhive),
                input.amount.trim()
            )));
        }
        let _guard = cx.edit_lock(&canonical)?;
        cx.set_archive(&path);
        // Reed–Solomon is encoding: it takes the threads compressing does.
        let threads = cx.config()?.create.threads;
        // Blocks computed over damage would only bring the damage back: what the archive's own
        // recovery data finds is mended first.
        if let Some(report) = parity::check_with(&path, threads, cx)?
            && report.damaged()
        {
            let check = RecoveryDataCheck::from(&report);
            return Err(CmdError::new(
                ErrorCode::Corrupt,
                format!(
                    "{} is {}: repair it before adding recovery data; {}",
                    input.archive.display(),
                    damage_text(&check),
                    way_out(&check, &input.archive)
                ),
            )
            .with_details(serde_json::json!({ "recovery_data": check })));
        }
        let result = parity::add_with(&path, amount, threads, cx);
        if let Some(cache) = cx.cache() {
            cache.evict(&canonical);
        }
        let report = result?;
        let info = parity::find(&path)?
            .ok_or_else(|| CmdError::internal("recovery data was added, and then not found"))?;
        Ok(ArchiveRecoveryDataOutput {
            archive: input.archive,
            bytes_before: report.bytes_before,
            bytes_after: report.bytes_after,
            recovery_data: RecoveryDataInfo::from(&info),
        })
    }

    fn human(out: &ArchiveRecoveryDataOutput) -> Option<String> {
        Some(format!(
            "Added recovery data to {}: {} → {}\n  recovery data: {}",
            out.archive.display(),
            human_size(out.bytes_before),
            human_size(out.bytes_after),
            info_text(&out.recovery_data)
        ))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn info(parts: u32) -> RecoveryDataInfo {
        RecoveryDataInfo {
            amount: Some("3%".into()),
            bytes: 31 << 20,
            places: 128,
            run: 31 << 20,
            parts,
            uncovered: 0,
        }
    }

    #[test]
    fn cli_matches_json() {
        crate::commands::util::tests::cli_matches_json::<ArchiveRecoveryDataInput>(
            &["a.bhive", "3%"],
            serde_json::json!({ "archive": "a.bhive", "amount": "3%" }),
        );
    }

    #[test]
    fn amounts_given_and_not() {
        assert_eq!(setting(None).unwrap(), None);
        assert_eq!(setting(Some("off")).unwrap(), Some(Setting::Off));
        assert_eq!(
            setting(Some("0.5%")).unwrap(),
            Some(Setting::Amount(Amount::Percent(50)))
        );
        assert_eq!(
            setting(Some("50MiB")).unwrap(),
            Some(Setting::Amount(Amount::Bytes(50 << 20)))
        );
        for bad in ["lots", "51%", "0.001%", "-1MiB"] {
            let e = setting(Some(bad)).unwrap_err();
            assert_eq!(e.code, ErrorCode::InvalidArgs, "{bad}");
        }
    }

    #[test]
    fn texts() {
        assert_eq!(
            info_text(&info(1)),
            "3%, 31.0 MiB: mends up to 128 damaged places, or 31.0 MiB in a row"
        );
        assert_eq!(
            info_text(&RecoveryDataInfo {
                amount: None,
                ..info(3)
            }),
            "31.0 MiB in 3 parts: mends up to 128 damaged places in each, or 31.0 MiB in a row"
        );
        let check = RecoveryDataCheck {
            info: info(1),
            damaged: true,
            mendable: true,
            blocks: 2,
            bytes: 480 << 10,
            unmendable_parts: 0,
        };
        assert_eq!(damage_text(&check), "damaged in 2 places (480.0 KiB)");
        assert_eq!(
            way_out(&check, Path::new("my a.bhive")),
            "the recovery data can mend it: `beezip repair \"my a.bhive\"`"
        );
        let lost = RecoveryDataCheck {
            mendable: false,
            blocks: 1,
            bytes: 0,
            unmendable_parts: 1,
            ..check
        };
        assert_eq!(
            damage_text(&lost),
            "damaged in 1 place of the recovery data itself"
        );
        assert!(way_out(&lost, Path::new("a.bhive")).ends_with("so it can't mend it"));
    }

    /// The app's phrase for a checked error carries what the error said before: its own phrase
    /// when it had one.
    #[test]
    fn checked_errors_have_a_phrase() {
        let check = RecoveryDataCheck {
            info: info(1),
            damaged: true,
            mendable: true,
            blocks: 2,
            bytes: 480 << 10,
            unmendable_parts: 0,
        };
        let err = checked(
            CmdError::new(ErrorCode::Corrupt, "bad."),
            &check,
            Path::new("a.bhive"),
        );
        assert!(err.message.starts_with("bad. It is damaged in 2 places"));
        let text = err.text.expect("a phrase");
        assert_eq!(text.id, "error-recovery-mends");
        assert_eq!(text.args["error"], "bad");
        assert_eq!(text.args["places"], 2);
        assert_eq!(text.args["size"], 480 << 10);
        assert_eq!(text.args["command"], "`beezip repair a.bhive`");

        let own = CmdError::new(ErrorCode::Corrupt, "1 damaged entry (x)")
            .with_text("error-test-damaged", [("count", Value::from(1))]);
        let fine = RecoveryDataCheck {
            damaged: false,
            ..check
        };
        let text = checked(own, &fine, Path::new("a.bhive"))
            .text
            .expect("a phrase");
        assert_eq!(text.id, "error-recovery-no-damage");
        assert_eq!(text.args["error"]["id"], "error-test-damaged");
        assert_eq!(text.args["error"]["args"]["count"], 1);
    }

    #[test]
    fn details_gain_a_key() {
        let v = serde_json::json!(1);
        assert_eq!(
            with_detail(None, "k", v.clone()),
            Some(serde_json::json!({ "k": 1 }))
        );
        assert_eq!(
            with_detail(Some(serde_json::json!({ "a": 2 })), "k", v.clone()),
            Some(serde_json::json!({ "a": 2, "k": 1 }))
        );
        assert_eq!(
            with_detail(Some(serde_json::json!([3])), "k", v),
            Some(serde_json::json!([3]))
        );
    }

    /// Without recovery data, or when the error isn't damage, the error is left as it is.
    #[test]
    fn the_hint_leaves_other_errors_alone() {
        let dir = tempfile::tempdir().unwrap();
        let zip = dir.path().join("a.zip");
        std::fs::write(&zip, b"PK\x03\x04 not much of a zip").unwrap();
        let args = serde_json::json!({ "archive": zip });
        let err = CmdError::new(ErrorCode::Corrupt, "bad");
        assert_eq!(hint("archive.list", &args, err.clone()), err);
        let io = CmdError::new(ErrorCode::Io, "gone");
        assert_eq!(hint("archive.list", &args, io.clone()), io);
        assert_eq!(
            hint("archive.list", &serde_json::json!({}), err.clone()),
            err
        );
        assert!(!is_bhive(&zip));
        assert!(!is_bhive(&dir.path().join("missing.bhive")));
        assert_eq!(
            repair_command(Path::new("a.bhive")),
            "`beezip repair a.bhive`"
        );
    }
}
