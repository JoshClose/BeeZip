// A .bhive's recovery data in its info, and "Add recovery data…" (docs/M17.md §5): blocks
// appended with a copy of the index, so adding them needs no password, keeps the signatures and
// adds no version (docs/bhive.md §14). Removing it is compacting without it: Compact… where the
// archive has earlier versions to drop, and Remove… where it hasn't.
import { ask } from "@tauri-apps/plugin-dialog";
import { LifeBuoy, Trash2 } from "lucide-react";
import { useMemo, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Field, Select } from "../../components/ui/input";
import type { ArchiveRecoveryDataInput, ArchiveRecoveryDataOutput, RecoveryDataInfo } from "../../gen/commands";
import type { Tab } from "../../lib/archives";
import { editBlocked, relistFile } from "../../lib/edit";
import { describeError, formatSize, showError } from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { AMOUNTS, amountLabel, lastRecoveryData, mendsLine, recoveryLine, SUGGESTED, uncoveredLine } from "../../lib/recovery";
import { toastInfo } from "../../lib/toasts";
import { useUi } from "../../lib/ui";
import { compact, hasHistory } from "../browser/Versions";
import { CopyAsCli } from "../cli/CopyAsCli";
import { WhyDisabled } from "../create/CreateDialog";

/** "Remove the recovery data from a.bhive?", in Windows' own dialog. */
export function removeQuestion(name: string): string {
  return `${t("recovery-remove-question", { name })}\n\n${t("recovery-remove-body")}`;
}

/** Removes the tab's recovery data once the person agrees: compacting without it, for an archive
 * with no earlier versions to drop (docs/M17.md decision 5). */
export async function removeRecoveryData(tab: Tab): Promise<void> {
  const sure = await ask(removeQuestion(tab.name), { title: "BeeZip", kind: "warning", okLabel: t("remove"), cancelLabel: t("dialog-cancel") });
  if (sure) await compact(tab, 0, "off");
}

/** The info's "Recovery data" row: what it mends, what it doesn't cover, and Add recovery
 * data… when it has none or misses the last edit. Remove… takes it out of an archive whose
 * Compact… isn't there, with no earlier versions. An earlier version's tab only shows it. */
export function RecoveryDataValue({ tab, info, onLeave }: { tab: Tab; info: RecoveryDataInfo | undefined; onLeave: () => void }) {
  const t = useT();
  const show = useUi((s) => s.show);
  const own = tab.atVersion === undefined;
  const blocked = editBlocked(tab);
  const uncovered = info && uncoveredLine(info);
  return (
    <div className="flex items-start gap-3">
      <div className="min-w-0 flex-1">
        <p>{info ? recoveryLine(info) : t("recovery-none")}</p>
        {uncovered && <p className="text-[12px] text-muted">{uncovered}</p>}
      </div>
      {own && (!info || uncovered) && (
        <span title={blocked} className="inline-flex shrink-0">
          <Button size="sm" disabled={!!blocked} onClick={() => show({ kind: "recovery-data", tab: tab.id })}>
            <LifeBuoy /> {t("recovery-add-button")}
          </Button>
        </span>
      )}
      {own && info && !hasHistory(tab.info?.history) && (
        <span title={blocked ?? t("recovery-remove-hint")} className="inline-flex shrink-0">
          <Button
            size="sm"
            disabled={!!blocked}
            onClick={() => {
              onLeave();
              void removeRecoveryData(tab);
            }}
          >
            <Trash2 /> {t("recovery-remove-button")}
          </Button>
        </span>
      )}
    </div>
  );
}

/** `archive.recovery_data`'s arguments. */
export function addArgs(tab: Pick<Tab, "path">, amount: string): ArchiveRecoveryDataInput {
  return { archive: tab.path, amount };
}

/** The amount Add recovery data… starts at: the archive's own, else the last chosen for a new
 * archive, else the suggested one. */
export function startingAmount(info: RecoveryDataInfo | undefined): string {
  const offered = AMOUNTS as readonly string[];
  const own = info?.amount ?? undefined;
  if (own && offered.includes(own)) return own;
  const last = lastRecoveryData();
  return last && offered.includes(last) ? last : SUGGESTED;
}

/** What adding it did, for the toast: "It mends up to 128 damaged places, or 31.2 MiB in a
 * row; 1.2 GiB → 1.3 GiB." */
export function addedText(out: ArchiveRecoveryDataOutput): string {
  return t("recovery-added-text", { mends: mendsLine(out.recovery_data), before: formatSize(out.bytes_before), after: formatSize(out.bytes_after) });
}

/** Add recovery data…: the amount, then `archive.recovery_data` as a job. The archive's tabs
 * list again afterwards, so its info shows the new recovery data. */
export function AddRecoveryDataDialog({ tab, onClose }: { tab: Tab; onClose: () => void }) {
  const t = useT();
  const current = tab.info?.recovery_data;
  const [amount, setAmount] = useState(() => startingAmount(current));
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string>();
  const blocked = editBlocked(tab);
  const args = useMemo(() => addArgs(tab, amount), [tab, amount]);

  const add = async () => {
    const title = t("job-adding-recovery-data", { name: tab.name });
    setBusy(true);
    setError(undefined);
    try {
      const out = await useJobs.getState().track("archive.recovery_data", args, { title, tab: tab.id });
      relistFile(tab.path);
      toastInfo(t("recovery-added", { name: tab.name }), addedText(out));
      onClose();
    } catch (e) {
      if (describeError(e).code !== "Cancelled") setError(showError(e));
      setBusy(false);
    }
  };

  return (
    <Dialog
      open
      onClose={onClose}
      title={t("recovery-add-title", { name: tab.name })}
      description={t("recovery-add-description")}
      className="w-[38rem]"
      footer={
        <>
          <CopyAsCli command="archive.recovery_data" args={args} />
          <WhyDisabled id="recovery-why" why={blocked} />
          <Button onClick={onClose}>{t("dialog-cancel")}</Button>
          <Button variant="primary" disabled={busy || !!blocked} onClick={() => void add()} aria-describedby={blocked ? "recovery-why" : undefined}>
            <LifeBuoy /> {busy ? t("recovery-adding") : t("add")}
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        {current && (
          <p role="note" className="selectable rounded-[5px] border border-rule bg-paper px-3 py-2 text-[12px] text-muted">
            {t("recovery-has-now", { line: recoveryLine(current) })}
          </p>
        )}
        <Field label={t("recovery-amount")} htmlFor="recovery-amount" hint={t("recovery-amount-hint")}>
          <Select id="recovery-amount" className="w-40" value={amount} onChange={(e) => setAmount(e.target.value)}>
            {AMOUNTS.map((a) => (
              <option key={a} value={a}>
                {amountLabel(a)}
              </option>
            ))}
          </Select>
        </Field>
        {error && (
          <p role="alert" className="selectable text-[12px] text-danger">
            {error}
          </p>
        )}
      </div>
    </Dialog>
  );
}
