// Repair… for a damaged .bhive (docs/M17.md §5, decision 9): `archive.repair` mends what its
// recovery data covers, byte for byte, into a new file beside it by default ("name
// (repaired).bhive"), into a file chosen, or over it, then cuts back what an edit cut short
// left in the mended file. Then the dialog says what was mended, where, and what couldn't be;
// damage it can't mend fails with `Corrupt` and writes nothing. An edit cut short with no damage
// is still cut back from the info, which asks first (features/browser/Versions.tsx).
import { save as pickOutput } from "@tauri-apps/plugin-dialog";
import { revealItemInDir } from "@tauri-apps/plugin-opener";
import { FolderOpen, FolderSearch, Wrench } from "lucide-react";
import { type ReactNode, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input } from "../../components/ui/input";
import type { ArchiveRepairOutput } from "../../gen/commands";
import { type Tab, useArchives } from "../../lib/archives";
import { relistFile } from "../../lib/edit";
import { baseName, describeError, formatSize, samePath, showError } from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { clearDamage, damageLine, mendArgs, mendedText, noteDamage, repairedPath, repairSummary, type RepairTo } from "../../lib/recovery";
import { toastError } from "../../lib/toasts";
import { CopyAsCli } from "../cli/CopyAsCli";
import { WhyDisabled } from "../create/CreateDialog";

type Where = RepairTo["kind"];

/** Why Repair can't run yet, or undefined when it can. */
export function repairNotReady(tab: Pick<Tab, "path">, where: Where, file: string): string | undefined {
  if (where !== "file") return undefined;
  if (!file.trim()) return t("repair-no-file");
  if (samePath(file.trim(), tab.path)) return t("repair-same-file");
  return undefined;
}

/** Whether the repair wrote anything: rebuilt blocks, or cut an edit cut short back. */
function wrote(out: ArchiveRepairOutput): boolean {
  return (out.mended ? out.mended.blocks + out.mended.recovery_blocks > 0 : false) || out.bytes_after !== out.bytes_before;
}

/** The file the repair wrote: the mended one, else the archive. */
function repairedFile(out: ArchiveRepairOutput): string {
  return out.mended?.out ?? out.archive;
}

/** Whether the repair wrote over the archive itself: mended in place, or cut back. */
export function changedInPlace(out: ArchiveRepairOutput): boolean {
  return wrote(out) && samePath(repairedFile(out), out.archive);
}

/** The mended archive, when the repair wrote it into another file. */
export function writtenElsewhere(out: ArchiveRepairOutput): string | undefined {
  return wrote(out) && !samePath(repairedFile(out), out.archive) ? repairedFile(out) : undefined;
}

/** What the repair did, in sentences: what was rebuilt, where it went, the edit cut short it cut
 * back afterwards, and what couldn't be mended. */
export function repairReport(out: ArchiveRepairOutput): { done: string; where?: string; cut?: string; lost?: string } {
  const name = baseName(out.archive);
  const m = out.mended;
  if (!m) return { done: t("sentence", { text: repairSummary(out) }) };
  const lost = m.unmendable_parts > 0 ? t("repair-lost", { count: m.unmendable_parts }) : undefined;
  const cut =
    out.bytes_after !== out.bytes_before
      ? t("repair-cut-short", { version: out.version, before: formatSize(out.bytes_before), after: formatSize(out.bytes_after) })
      : undefined;
  const rebuilt = mendedText(m);
  if (!rebuilt) return { done: t(lost ? "repair-nothing-mended" : "repair-nothing-needed", { name }), cut, lost };
  const done = t("repair-rebuilt", { rebuilt });
  return { done, where: samePath(m.out, out.archive) ? t("repair-mended-where-it-is", { name }) : m.out, cut, lost };
}

function Choice({ checked, onChange, children }: { checked: boolean; onChange: () => void; children: ReactNode }) {
  return (
    <label className="flex items-center gap-2">
      <input type="radio" name="repair-to" checked={checked} onChange={onChange} className="accent-[var(--amber)]" />
      {children}
    </label>
  );
}

export function RepairDialog({ tab, onClose }: { tab: Tab; onClose: () => void }) {
  const t = useT();
  const [where, setWhere] = useState<Where>("beside");
  const [file, setFile] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string>();
  const [result, setResult] = useState<ArchiveRepairOutput>();
  const to: RepairTo = where === "file" ? { kind: "file", path: file.trim() } : { kind: where };
  const args = mendArgs(tab, to);
  const why = repairNotReady(tab, where, file);
  const check = tab.damage?.check;
  // The file's name: a tab on an earlier version is named for it, and Repair mends the file.
  const name = baseName(tab.path);

  const browse = async () => {
    const path = await pickOutput({ defaultPath: file || repairedPath(tab.path), filters: [{ name: "bhive", extensions: ["bhive"] }] });
    if (path) {
      setFile(path);
      setWhere("file");
    }
  };

  const repair = async () => {
    const title = t("job-repairing", { name });
    setBusy(true);
    setError(undefined);
    try {
      const out = await useJobs.getState().track("archive.repair", args, { title, tab: tab.id });
      if (changedInPlace(out)) {
        relistFile(tab.path);
        if (!out.mended || out.mended.unmendable_parts === 0) clearDamage(tab.path);
      }
      setResult(out);
    } catch (e) {
      if (describeError(e).code !== "Cancelled") setError(showError(e));
      // Damage the recovery data can't mend: the tab's line says what is lost.
      noteDamage(tab, e);
    } finally {
      setBusy(false);
    }
  };

  if (result) {
    const report = repairReport(result);
    const elsewhere = writtenElsewhere(result);
    return (
      <Dialog
        open
        onClose={onClose}
        title={t("repair-title", { name })}
        className="w-[38rem]"
        footer={
          <>
            {elsewhere && (
              <>
                <Button onClick={() => revealItemInDir(elsewhere).catch((e) => toastError(e, t("repair-showing")))}>
                  <FolderSearch /> {t("settings-show-in-folder")}
                </Button>
                <Button
                  onClick={() => {
                    useArchives.getState().open(elsewhere);
                    onClose();
                  }}
                >
                  <FolderOpen /> {t("repair-open-it")}
                </Button>
              </>
            )}
            <Button variant="primary" onClick={onClose}>
              {t("dialog-close")}
            </Button>
          </>
        }
      >
        <div className="selectable flex flex-col gap-2 pb-2" role="status">
          <p>{report.done}</p>
          {report.where &&
            (elsewhere ? (
              <p>
                <span className="text-muted">{t("repair-mended-archive-label")} </span>
                {report.where}
              </p>
            ) : (
              <p>{report.where}</p>
            ))}
          {report.cut && <p>{report.cut}</p>}
          {report.lost && <p className="text-danger">{report.lost}</p>}
        </div>
      </Dialog>
    );
  }

  return (
    <Dialog
      open
      onClose={onClose}
      title={t("repair-title", { name })}
      description={t("repair-description")}
      className="w-[38rem]"
      footer={
        <>
          <CopyAsCli command="archive.repair" args={args} disabled={!!why} />
          <WhyDisabled id="repair-why" why={why} />
          <Button onClick={onClose}>{t("dialog-cancel")}</Button>
          <Button variant="primary" disabled={!!why || busy} onClick={() => void repair()} aria-describedby={why ? "repair-why" : undefined}>
            <Wrench /> {busy ? t("repair-repairing") : t("repair")}
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        {check?.damaged && (
          <p role="note" className="selectable rounded-[5px] border border-rule bg-paper px-3 py-2 text-[12px]">
            {damageLine(check)}
          </p>
        )}
        <Field label={t("repair-mended-archive")}>
          <div className="flex flex-col gap-1.5 pt-1">
            <Choice checked={where === "beside"} onChange={() => setWhere("beside")}>
              <span className="min-w-0 truncate" title={repairedPath(tab.path)}>
                {t("repair-beside", { name: baseName(repairedPath(tab.path)) })}
              </span>
            </Choice>
            <Choice checked={where === "file"} onChange={() => setWhere("file")}>
              {t("repair-to-file")}
            </Choice>
            {where === "file" && (
              <div className="flex gap-2 pl-6">
                <Input aria-label={t("repair-the-mended-archive")} className="flex-1" value={file} onChange={(e) => setFile(e.target.value)} placeholder={repairedPath(tab.path)} />
                <Button onClick={() => void browse()}>{t("dialog-browse")}</Button>
              </div>
            )}
            <Choice checked={where === "in-place"} onChange={() => setWhere("in-place")}>
              {t("repair-in-place", { name })}
            </Choice>
            <p className="pl-6 text-[12px] text-muted">{t("repair-failing-disk")}</p>
          </div>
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
