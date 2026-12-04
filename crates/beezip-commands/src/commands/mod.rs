//! The commands. Each one is registered in [`register_all`]; nothing else needs to change for
//! it to appear in the CLI, the MCP server and the desktop app.

mod app_version;
mod archive_add;
mod archive_compact;
mod archive_convert;
pub(crate) mod archive_create;
mod archive_extract;
mod archive_info;
mod archive_list;
mod archive_protect;
mod archive_protection;
mod archive_recovery_data;
mod archive_remove;
mod archive_rename;
mod archive_repair;
mod archive_sign;
pub(crate) mod archive_test;
mod archive_update;
mod archive_verify;
mod archive_versions;
mod associations;
mod bench_run;
mod certificates_list;
mod cli_line;
pub(crate) mod edit;
mod entry_open;
mod entry_read;
mod file_detect;
mod folder_close;
mod folder_enable;
mod folder_list;
mod folder_open;
mod folder_status;
mod formats_list;
mod keys_create;
mod keys_delete;
mod keys_export;
mod keys_import;
mod keys_list;
pub(crate) mod listing;
mod settings_get;
mod settings_set;
mod shell_install;
mod shell_plan;
mod shell_status;
mod stream_compress;
mod stream_decompress;
pub(crate) mod util;

pub use app_version::{AppVersion, AppVersionInput, AppVersionOutput};
pub use archive_add::{ArchiveAdd, ArchiveAddInput};
pub use archive_compact::{ArchiveCompact, ArchiveCompactInput, ArchiveCompactOutput};
pub use archive_convert::{
    ArchiveConvert, ArchiveConvertInput, ArchiveConvertOutput, ConvertSkipped,
};
pub use archive_create::{ArchiveCreate, ArchiveCreateInput, ArchiveCreateOutput};
pub use archive_extract::{
    ArchiveExtract, ArchiveExtractInput, ArchiveExtractOutput, PlannedEntry, RenamedInfo,
    SkippedInfo,
};
pub use archive_info::{
    ArchiveInfo, ArchiveInfoInput, ArchiveInfoOutput, EncryptionState, HistoryInfo,
};
pub use archive_list::{ArchiveList, ArchiveListInput, ArchiveListOutput};
pub use archive_protect::{ArchiveProtect, ArchiveProtectInput, ArchiveProtectOutput};
pub use archive_protection::{ArchiveProtection, ArchiveProtectionInput, ArchiveProtectionOutput};
pub(crate) use archive_recovery_data::hint as recovery_hint;
pub use archive_recovery_data::{
    ArchiveRecoveryData, ArchiveRecoveryDataInput, ArchiveRecoveryDataOutput, MendOutput,
    RecoveryDataCheck, RecoveryDataInfo,
};
pub use archive_remove::{ArchiveRemove, ArchiveRemoveInput};
pub use archive_rename::{ArchiveRename, ArchiveRenameInput};
pub use archive_repair::{ArchiveRepair, ArchiveRepairInput, ArchiveRepairOutput};
pub use archive_sign::{ArchiveSign, ArchiveSignInput, ArchiveSignOutput};
pub use archive_test::{ArchiveTest, ArchiveTestInput, ArchiveTestOutput};
pub use archive_update::{ArchiveUpdate, ArchiveUpdateInput, CompareName};
pub use archive_verify::{ArchiveVerify, ArchiveVerifyInput};
pub use archive_versions::{
    ArchiveVersions, ArchiveVersionsInput, ArchiveVersionsOutput, VersionInfo,
};
pub use associations::{
    AssociationsChoose, AssociationsChooseInput, AssociationsChooseOutput, AssociationsStatus,
    AssociationsStatusInput, AssociationsStatusOutput, Opener, TypeOpener,
};
pub use bench_run::{
    BenchCell, BenchCellSpec, BenchGrid, BenchGridName, BenchRun, BenchRunInput, BenchRunOutput,
    BenchSample,
};
pub use certificates_list::{
    CertPurposeName, CertificatesList, CertificatesListInput, CertificatesListOutput,
};
pub use cli_line::{CliLine, CliLineInput, CliLineOutput, ShellName};
pub use edit::{Change, ChangeAction, EditOutput};
pub use entry_open::{EntryOpen, EntryOpenInput, EntryOpenOutput, open_root};
pub use entry_read::{EntryRead, EntryReadInput, EntryReadOutput};
pub use file_detect::{FileDetect, FileDetectInput, FileDetectOutput, LayerInfo};
pub use folder_close::{AddedChoice, FolderClose, FolderCloseInput};
pub use folder_enable::{FolderEnable, FolderEnableInput, FolderEnableOutput};
pub use folder_list::{FolderList, FolderListInput, FolderListOutput};
pub use folder_open::{FolderOpen, FolderOpenInput, FolderOpenOutput};
pub use folder_status::{FolderStatus, FolderStatusInput, FolderStatusOutput};
pub use formats_list::{
    Caps, CodecInfo, FormatInfo, FormatsList, FormatsListInput, FormatsListOutput, LevelRange,
    MethodInfo, formats_list,
};
pub use keys_create::{KeysCreate, KeysCreateInput};
pub use keys_delete::{KeysDelete, KeysDeleteInput, KeysDeleteOutput};
pub use keys_export::{KeysExport, KeysExportInput, KeysExportOutput};
pub use keys_import::{KeysImport, KeysImportInput};
pub use keys_list::{KeysList, KeysListInput, KeysListOutput};
pub use settings_get::{SettingsGet, SettingsGetInput, SettingsGetOutput};
pub use settings_set::{SettingsSet, SettingsSetInput, SettingsSetOutput};
pub use shell_install::{
    InstallMode, ShellInstall, ShellInstallInput, ShellInstallOutput, ShellUninstall,
    ShellUninstallInput, ShellUninstallOutput,
};
pub use shell_plan::{Existing, ShellPlan, ShellPlanOutput, Step};
pub use shell_status::{
    ClassicKeys, OtherCopy, OtherKind, PreviewInfo, PreviewSkipped, ShellMode, ShellStatus,
    ShellStatusInput, ShellStatusOutput, StoreInfo,
};
pub use stream_compress::{StreamCompress, StreamCompressInput, StreamCompressOutput};
pub use stream_decompress::{StreamDecompress, StreamDecompressInput, StreamDecompressOutput};

use crate::Registry;

/// Registers every BeeZip command. [`crate::registry`] is built with it; tests that need the
/// real commands next to their own use it too.
pub fn register_all(registry: &mut Registry) {
    registry
        .register::<AppVersion>()
        .register::<FormatsList>()
        .register::<FileDetect>()
        .register::<ArchiveInfo>()
        .register::<ArchiveList>()
        .register::<EntryRead>()
        .register::<ArchiveTest>()
        .register::<ArchiveExtract>()
        .register::<ArchiveCreate>()
        .register::<ArchiveAdd>()
        .register::<ArchiveRemove>()
        .register::<ArchiveRename>()
        .register::<ArchiveConvert>()
        .register::<EntryOpen>()
        .register::<StreamCompress>()
        .register::<StreamDecompress>()
        .register::<BenchRun>()
        .register::<CliLine>()
        .register::<SettingsGet>()
        .register::<SettingsSet>()
        .register::<ShellPlan>()
        .register::<ShellStatus>()
        .register::<ShellInstall>()
        .register::<ShellUninstall>()
        // Pre-1.0 item 9: which app opens archives, and choosing BeeZip.
        .register::<AssociationsStatus>()
        .register::<AssociationsChoose>()
        // M14 (docs/M14.md §10): hidden on every surface until wave 1 builds them.
        .register::<ArchiveProtection>()
        .register::<ArchiveProtect>()
        .register::<ArchiveSign>()
        .register::<ArchiveVerify>()
        .register::<KeysList>()
        .register::<KeysCreate>()
        .register::<KeysImport>()
        .register::<KeysExport>()
        .register::<KeysDelete>()
        .register::<CertificatesList>()
        // M15 (docs/M15.md §8): hidden on every surface until its PRs build them.
        .register::<ArchiveUpdate>()
        .register::<ArchiveVersions>()
        .register::<ArchiveCompact>()
        .register::<ArchiveRepair>()
        // M17 (docs/M17.md §7).
        .register::<ArchiveRecoveryData>()
        // M18 (docs/M18.md §4).
        .register::<FolderOpen>()
        .register::<FolderList>()
        .register::<FolderClose>()
        .register::<FolderStatus>()
        .register::<FolderEnable>();
}
