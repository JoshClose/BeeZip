// A .bhive's versions in its info (docs/M15.md §3, §5): an edit appends to the file and keeps
// the version before it readable. The list comes from `archive.versions`; Open shows a version
// read-only in a tab of its own. Compact writes the file again without what only earlier versions
// use, keeping the latest few if asked, with the archive's recovery data or another amount
// (docs/M17.md §4); Repair cuts off what an edit that was cut short left.
// Both ask first, and the archive's tabs list again afterwards.
import { ask } from "@tauri-apps/plugin-dialog";
import { FolderOpen, Shrink, TriangleAlert, Wrench } from "lucide-react";
import { useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input, Select } from "../../components/ui/input";
import type { ArchiveCompactInput, ArchiveRepairInput, ArchiveVersionsOutput, CmdError, HistoryInfo, RecoveryDataInfo, VersionInfo } from "../../gen/commands";
import { keptWayIn, type Tab, useArchives } from "../../lib/archives";
import { editBlocked, relistFile } from "../../lib/edit";
import { describeError, formatSize, formatTime } from "../../lib/format";
import { useJobs } from "../../lib/jobs";
import { AMOUNTS, amountLabel } from "../../lib/recovery";
import { toastError } from "../../lib/toasts";

/** "3 of 5": the version a tab shows, among the archive's. */
export function versionOf(h: HistoryInfo): string {
  return `${h.version.toLocaleString()} of ${h.versions.toLocaleString()}`;
}

/** Whether the archive has earlier versions, or bytes only they use, to show and compact. */
export function hasHistory(h: HistoryInfo | undefined): h is HistoryInfo {
  return h !== undefined && (h.versions > 1 || h.earlier_bytes > 0);
}

/** `archive.compact`'s arguments: keep the latest `keep` earlier versions, with the tab's way in.
 * `recovery` is the recovery data the compacted archive gets (`off`, `3%`); unset, its own
 * (docs/M17.md §4). */
export function compactArgs(tab: Tab, keep: number, recovery?: string): ArchiveCompactInput {
  return { archive: tab.path, ...(keep > 0 ? { keep_versions: keep } : {}), ...keptWayIn(tab), ...(recovery ? { recovery_data: recovery } : {}) };
}

/** `archive.repair`'s arguments: the archive, with the tab's way in, which an encrypted one
 * needs to check its versions before anything is cut. Rust keeps a .bhive unlocked for its tab
 * however it was opened, so this is only what was typed. */
export function repairArgs(tab: Tab): ArchiveRepairInput {
  return { archive: tab.path, ...keptWayIn(tab) };
}

/** Opens version `v` of the tab's archive in a tab: the current one in the archive's own tab,
 * an earlier one read-only, with the tab's way in and name encoding. */
export function openVersion(tab: Tab, v: Pick<VersionInfo, "number" | "current">): string {
  return useArchives.getState().open(tab.path, v.current ? undefined : v.number, tab);
}

/** Compacts the tab's archive as a job; every tab on it lists again once it's done. */
export async function compact(tab: Tab, keep: number, recovery?: string): Promise<void> {
  const title = `Compacting ${tab.name}`;
  try {
    await useJobs.getState().track("archive.compact", compactArgs(tab, keep, recovery), { title, tab: tab.id });
    relistFile(tab.path);
  } catch (e) {
    toastError(e, title);
  }
}

/** "Repair a.bhive?", in Windows' own dialog: what the cut-short edit wrote is lost. */
export function repairQuestion(name: string, h: HistoryInfo): string {
  const left = h.cut_short ? ` (${formatSize(h.cut_short)})` : "";
  return `Repair ${name}?\n\nAn edit of it was cut short. BeeZip cuts it back to version ${h.version}, the last complete one, as it was before that edit. What the edit wrote${left} is lost.`;
}

/** Repairs the tab's archive once the person agrees; every tab on it lists again afterwards. */
export async function repair(tab: Tab, h: HistoryInfo): Promise<void> {
  const sure = await ask(repairQuestion(tab.name, h), { title: "BeeZip", kind: "warning", okLabel: "Repair", cancelLabel: "Cancel" });
  if (!sure) return;
  const title = `Repairing ${tab.name}`;
  try {
    await useJobs.getState().track("archive.repair", repairArgs(tab), { title, tab: tab.id });
    relistFile(tab.path);
  } catch (e) {
    toastError(e, title);
  }
}

/** The warning an edit cut short leaves, with Repair in the archive's own tab. `onRepair` runs
 * as the repair starts. */
export function CutShort({ tab, history, onRepair }: { tab: Tab; history: HistoryInfo; onRepair: () => void }) {
  if (history.cut_short === undefined) return null;
  return (
    <div role="alert" className="mb-2 flex items-start gap-3 rounded-[5px] border border-danger/40 px-3 py-2">
      <TriangleAlert className="mt-0.5 size-4 shrink-0 text-danger" />
      <div className="min-w-0 flex-1">
        <p className="text-danger">An edit of {tab.name} was cut short.</p>
        <p className="text-[12px] text-muted">
          BeeZip shows version {history.version}, the last complete one. The {formatSize(history.cut_short)} the edit left after it can be cut off.
          {tab.atVersion !== undefined && " Open the archive's own tab to repair it."}
        </p>
      </div>
      {tab.atVersion === undefined && (
        <Button
          size="sm"
          onClick={() => {
            onRepair();
            void repair(tab, history);
          }}
        >
          <Wrench /> Repair…
        </Button>
      )}
    </div>
  );
}

/** The recovery data Compact offers: the archive's own (`""`), none, or another amount. */
export function compactRecoveryOptions(own: RecoveryDataInfo | undefined): { id: string; label: string }[] {
  return [
    { id: "", label: own ? `Keep its own: ${own.amount ?? formatSize(own.bytes)}` : "None, as now" },
    ...(own ? [{ id: "off", label: "Off: leave it out" }] : []),
    ...AMOUNTS.map((a) => ({ id: a, label: amountLabel(a) })),
  ];
}

/** Compact's question, with how many earlier versions to keep and the recovery data the
 * compacted archive gets: its own by default (docs/M17.md §4). */
function CompactDialog({
  tab,
  history,
  onCancel,
  onConfirm,
}: {
  tab: Tab;
  history: HistoryInfo;
  onCancel: () => void;
  onConfirm: (keep: number, recovery?: string) => void;
}) {
  const most = Math.max(0, history.versions - 1);
  const [keep, setKeep] = useState(0);
  const [recovery, setRecovery] = useState("");
  const own = tab.info?.recovery_data ?? undefined;
  const freed = history.earlier_bytes > 0 ? ` (${formatSize(history.earlier_bytes)} if it keeps none)` : "";
  return (
    <Dialog
      open
      onClose={onCancel}
      title={`Compact ${tab.name}?`}
      description={`BeeZip writes it again without what only its earlier versions use${freed}. The versions it doesn't keep can't be opened afterwards.`}
      footer={
        <>
          <Button onClick={onCancel}>Cancel</Button>
          <Button variant="danger" onClick={() => onConfirm(keep, recovery || undefined)}>
            <Shrink /> Compact
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        <Field
          label="Earlier versions to keep"
          htmlFor="compact-keep"
          hint={keep === 0 ? "Only the current version stays." : `The current version stays, with the ${keep === 1 ? "one" : `${keep.toLocaleString()}`} before it.`}
        >
          <Input
            id="compact-keep"
            type="number"
            min={0}
            max={most}
            className="w-24"
            value={keep}
            onChange={(e) => setKeep(Math.min(most, Math.max(0, Number.parseInt(e.target.value, 10) || 0)))}
          />
        </Field>
        <Field
          label="Recovery data"
          htmlFor="compact-recovery"
          hint={recovery === "off" ? "The compacted archive has none." : recovery === "" && own ? "One block for the whole compacted archive, at its amount." : undefined}
        >
          <Select id="compact-recovery" className="w-56" value={recovery} onChange={(e) => setRecovery(e.target.value)}>
            {compactRecoveryOptions(own).map((o) => (
              <option key={o.id} value={o.id}>
                {o.label}
              </option>
            ))}
          </Select>
        </Field>
      </div>
    </Dialog>
  );
}

/** The archive's versions, from `archive.versions`, each with Open; what only earlier ones use,
 * with Compact. `onLeave` closes the info: a version opened, or a compact started. */
export function Versions({ tab, history, onLeave }: { tab: Tab; history: HistoryInfo; onLeave: () => void }) {
  const [listed, setListed] = useState<ArchiveVersionsOutput>();
  const [error, setError] = useState<CmdError>();
  const [compacting, setCompacting] = useState(false);
  const many = history.versions > 1;

  // On the archive the tab names: the tab itself changes as its info comes in. The way in is
  // read from the store when the job starts.
  useEffect(() => {
    if (!many) return;
    let live = true;
    setError(undefined);
    useJobs
      .getState()
      .track("archive.versions", { archive: tab.path, ...keptWayIn({ id: tab.id }) }, { title: `Reading ${tab.name}'s versions`, quiet: true, tab: tab.id })
      .then(
        (out) => live && setListed(out),
        (e) => live && setError(e),
      );
    return () => {
      live = false;
    };
  }, [many, tab.id, tab.path, tab.name, history.versions]);

  const own = tab.atVersion === undefined;
  const blocked = editBlocked(tab);

  return (
    <section aria-labelledby="versions-heading" className="border-t border-rule pt-2 pb-2">
      <h3 id="versions-heading" className="pb-1.5 font-semibold">
        Versions
      </h3>
      <p className="pb-2 text-[12px] text-muted">Each edit adds to the file and keeps the version before it, which can be opened read-only until the archive is compacted.</p>
      {many && error && <p className="selectable text-danger">{`${describeError(error).code}: ${describeError(error).message}`}</p>}
      {many && !listed && !error && <p className="text-muted">Reading…</p>}
      {listed && (
        <table className="tabular w-full text-left">
          <thead className="text-[12px] text-muted">
            <tr>
              <th scope="col" className="py-1 pr-3 font-normal">
                Version
              </th>
              <th scope="col" className="py-1 pr-3 font-normal">
                Written
              </th>
              <th scope="col" className="py-1 pr-3 text-right font-normal">
                Entries
              </th>
              <th scope="col" className="py-1 pr-3 text-right font-normal">
                Size
              </th>
              <th scope="col" className="py-1 pr-3 font-normal">
                Signed
              </th>
              <th scope="col" className="py-1">
                <span className="sr-only">Open</span>
              </th>
            </tr>
          </thead>
          <tbody>
            {[...listed.versions].reverse().map((v) => {
              const shown = v.number === history.version;
              return (
                <tr key={v.number} className="border-t border-rule" aria-current={shown ? "true" : undefined}>
                  <td className="py-1 pr-3">
                    {v.number.toLocaleString()}
                    {v.current && <span className="text-muted"> (current)</span>}
                  </td>
                  <td className="py-1 pr-3">{formatTime(v.written) || <span className="text-muted">Not recorded</span>}</td>
                  <td className="py-1 pr-3 text-right">{v.entries.toLocaleString()}</td>
                  <td className="py-1 pr-3 text-right">{formatSize(v.length)}</td>
                  <td className="py-1 pr-3">{v.signed ? "Yes" : "No"}</td>
                  <td className="py-1 text-right">
                    {shown ? (
                      <span className="text-[12px] text-muted">Shown here</span>
                    ) : (
                      <Button
                        size="sm"
                        variant="ghost"
                        aria-label={v.current ? "Open the current version" : `Open version ${v.number}`}
                        title={v.current ? "Open the current version" : `Open version ${v.number}, read-only, in a tab`}
                        onClick={() => {
                          openVersion(tab, v);
                          onLeave();
                        }}
                      >
                        <FolderOpen /> Open
                      </Button>
                    )}
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      )}
      <div className="flex items-center gap-3 pt-2">
        <p className="min-w-0 flex-1">
          <span className="text-muted">Earlier versions use </span>
          {formatSize(history.earlier_bytes)}
        </p>
        {own && (
          <span title={blocked} className="inline-flex">
            <Button size="sm" onClick={() => setCompacting(true)} disabled={!!blocked}>
              <Shrink /> Compact…
            </Button>
          </span>
        )}
      </div>
      {compacting && (
        <CompactDialog
          tab={tab}
          history={history}
          onCancel={() => setCompacting(false)}
          onConfirm={(keep, recovery) => {
            setCompacting(false);
            onLeave();
            void compact(tab, keep, recovery);
          }}
        />
      )}
    </section>
  );
}
