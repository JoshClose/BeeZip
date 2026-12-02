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
import { baseName, describeError, formatSize, samePath } from "../../lib/format";
import { useJobs } from "../../lib/jobs";
import { clearDamage, damageLine, mendArgs, mendedText, noteDamage, recoveryBlocksOf, repairedPath, repairSummary, type RepairTo } from "../../lib/recovery";
import { toastError } from "../../lib/toasts";
import { CopyAsCli } from "../cli/CopyAsCli";
import { WhyDisabled } from "../create/CreateDialog";

type Where = RepairTo["kind"];

/** Why Repair can't run yet, or undefined when it can. */
export function repairNotReady(tab: Pick<Tab, "path">, where: Where, file: string): string | undefined {
  if (where !== "file") return undefined;
  if (!file.trim()) return "Choose the file to write.";
  if (samePath(file.trim(), tab.path)) return "Choose another file, or mend it in place.";
  return undefined;
}

/** Whether the repair wrote anything: rebuilt blocks, or cut an edit cut short back. */
function wrote(out: ArchiveRepairOutput): boolean {
  return (out.mended ? out.mended.blocks + recoveryBlocksOf(out.mended) > 0 : false) || out.bytes_after !== out.bytes_before;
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
  if (!m) return { done: `${repairSummary(out)}.` };
  const lost =
    m.unmendable_parts > 0
      ? `${m.unmendable_parts === 1 ? "1 part" : `${m.unmendable_parts.toLocaleString()} parts`} had more damage than the recovery data mends, and ${m.unmendable_parts === 1 ? "was left as it was" : "were left as they were"}: the files with bytes there can't be read.`
      : undefined;
  const cut =
    out.bytes_after !== out.bytes_before
      ? `An edit of it had been cut short: the mended archive is cut back to version ${out.version}, the last complete one (${formatSize(out.bytes_before)} → ${formatSize(out.bytes_after)}).`
      : undefined;
  const rebuilt = mendedText(m);
  if (!rebuilt) return { done: lost ? `Nothing in ${name} could be mended.` : `Nothing in ${name} needed mending.`, cut, lost };
  const done = `Rebuilt ${rebuilt}, byte for byte.`;
  return { done, where: samePath(m.out, out.archive) ? `${name} is mended where it is.` : m.out, cut, lost };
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
    const title = `Repairing ${name}`;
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
      const { code, message } = describeError(e);
      if (code !== "Cancelled") setError(`${code}: ${message}`);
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
        title={`Repair ${name}`}
        className="w-[38rem]"
        footer={
          <>
            {elsewhere && (
              <>
                <Button onClick={() => revealItemInDir(elsewhere).catch((e) => toastError(e, "Showing the mended archive"))}>
                  <FolderSearch /> Show in folder
                </Button>
                <Button
                  onClick={() => {
                    useArchives.getState().open(elsewhere);
                    onClose();
                  }}
                >
                  <FolderOpen /> Open it
                </Button>
              </>
            )}
            <Button variant="primary" onClick={onClose}>
              Close
            </Button>
          </>
        }
      >
        <div className="selectable flex flex-col gap-2 pb-2" role="status">
          <p>{report.done}</p>
          {report.where &&
            (elsewhere ? (
              <p>
                <span className="text-muted">The mended archive: </span>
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
      title={`Repair ${name}`}
      description="BeeZip checks the archive against its recovery data and rebuilds what's damaged, byte for byte."
      className="w-[38rem]"
      footer={
        <>
          <CopyAsCli command="archive.repair" args={args} disabled={!!why} />
          <WhyDisabled id="repair-why" why={why} />
          <Button onClick={onClose}>Cancel</Button>
          <Button variant="primary" disabled={!!why || busy} onClick={() => void repair()} aria-describedby={why ? "repair-why" : undefined}>
            <Wrench /> {busy ? "Repairing…" : "Repair"}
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
        <Field label="Mended archive">
          <div className="flex flex-col gap-1.5 pt-1">
            <Choice checked={where === "beside"} onChange={() => setWhere("beside")}>
              <span className="min-w-0 truncate" title={repairedPath(tab.path)}>
                Beside it, as {baseName(repairedPath(tab.path))}
              </span>
            </Choice>
            <Choice checked={where === "file"} onChange={() => setWhere("file")}>
              To another file
            </Choice>
            {where === "file" && (
              <div className="flex gap-2 pl-6">
                <Input aria-label="The mended archive" className="flex-1" value={file} onChange={(e) => setFile(e.target.value)} placeholder={repairedPath(tab.path)} />
                <Button onClick={() => void browse()}>Browse…</Button>
              </div>
            )}
            <Choice checked={where === "in-place"} onChange={() => setWhere("in-place")}>
              Over {name}, in place
            </Choice>
            <p className="pl-6 text-[12px] text-muted">On a failing disk, a new file elsewhere is safer.</p>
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
