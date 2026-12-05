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
import { formatSize, formatTime, showError } from "../../lib/format";
import { formatNumber, t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { AMOUNTS, amountLabel } from "../../lib/recovery";
import { toastError } from "../../lib/toasts";

/** "3 of 5": the version a tab shows, among the archive's. */
export function versionOf(h: HistoryInfo): string {
  return t("versions-of", { version: h.version, versions: h.versions });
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
  const title = t("job-compacting", { name: tab.name });
  try {
    await useJobs.getState().track("archive.compact", compactArgs(tab, keep, recovery), { title, tab: tab.id });
    relistFile(tab.path);
  } catch (e) {
    toastError(e, title);
  }
}

/** "Repair a.bhive?", in Windows' own dialog: what the cut-short edit wrote is lost. */
export function repairQuestion(name: string, h: HistoryInfo): string {
  const question = t("versions-repair-question", { name });
  const body = h.cut_short ? t("versions-repair-body-size", { version: h.version, size: formatSize(h.cut_short) }) : t("versions-repair-body", { version: h.version });
  return `${question}\n\n${body}`;
}

/** Repairs the tab's archive once the person agrees; every tab on it lists again afterwards. */
export async function repair(tab: Tab, h: HistoryInfo): Promise<void> {
  const sure = await ask(repairQuestion(tab.name, h), { title: "BeeZip", kind: "warning", okLabel: t("versions-repair"), cancelLabel: t("dialog-cancel") });
  if (!sure) return;
  const title = t("job-repairing", { name: tab.name });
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
  const t = useT();
  if (history.cut_short === undefined) return null;
  const values = { version: history.version, size: formatSize(history.cut_short) };
  return (
    <div role="alert" className="mb-2 flex items-start gap-3 rounded-[5px] border border-danger/40 px-3 py-2">
      <TriangleAlert className="mt-0.5 size-4 shrink-0 text-danger" />
      <div className="min-w-0 flex-1">
        <p className="text-danger">{t("versions-cut-short", { name: tab.name })}</p>
        <p className="text-[12px] text-muted">{tab.atVersion !== undefined ? t("versions-cut-short-shown-earlier", values) : t("versions-cut-short-shown", values)}</p>
      </div>
      {tab.atVersion === undefined && (
        <Button
          size="sm"
          onClick={() => {
            onRepair();
            void repair(tab, history);
          }}
        >
          <Wrench /> {t("versions-repair-button")}
        </Button>
      )}
    </div>
  );
}

/** The recovery data Compact offers: the archive's own (`""`), none, or another amount. */
export function compactRecoveryOptions(own: RecoveryDataInfo | undefined): { id: string; label: string }[] {
  return [
    { id: "", label: own ? t("compact-recovery-own", { amount: own.amount ?? formatSize(own.bytes) }) : t("compact-recovery-none") },
    ...(own ? [{ id: "off", label: t("compact-recovery-off") }] : []),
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
  const t = useT();
  const most = Math.max(0, history.versions - 1);
  const [keep, setKeep] = useState(0);
  const [recovery, setRecovery] = useState("");
  const own = tab.info?.recovery_data ?? undefined;
  return (
    <Dialog
      open
      onClose={onCancel}
      title={t("compact-title", { name: tab.name })}
      description={history.earlier_bytes > 0 ? t("compact-description-size", { size: formatSize(history.earlier_bytes) }) : t("compact-description")}
      footer={
        <>
          <Button onClick={onCancel}>{t("dialog-cancel")}</Button>
          <Button variant="danger" onClick={() => onConfirm(keep, recovery || undefined)}>
            <Shrink /> {t("compact")}
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        <Field label={t("compact-keep")} htmlFor="compact-keep" hint={keep === 0 ? t("compact-keep-none") : t("compact-keep-some", { count: keep })}>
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
          label={t("settings-recovery")}
          htmlFor="compact-recovery"
          hint={recovery === "off" ? t("compact-recovery-off-hint") : recovery === "" && own ? t("compact-recovery-own-hint") : undefined}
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
  const t = useT();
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
      .track("archive.versions", { archive: tab.path, ...keptWayIn({ id: tab.id }) }, { title: t("job-reading-versions", { name: tab.name }), quiet: true, tab: tab.id })
      .then(
        (out) => live && setListed(out),
        (e) => live && setError(e),
      );
    return () => {
      live = false;
    };
  }, [many, tab.id, tab.path, tab.name, history.versions, t]);

  const own = tab.atVersion === undefined;
  const blocked = editBlocked(tab);

  return (
    <section aria-labelledby="versions-heading" className="border-t border-rule pt-2 pb-2">
      <h3 id="versions-heading" className="pb-1.5 font-semibold">
        {t("versions-title")}
      </h3>
      <p className="pb-2 text-[12px] text-muted">{t("versions-description")}</p>
      {many && error && <p className="selectable text-danger">{showError(error)}</p>}
      {many && !listed && !error && <p className="text-muted">{t("info-reading")}</p>}
      {listed && (
        <table className="tabular w-full text-left">
          <thead className="text-[12px] text-muted">
            <tr>
              <th scope="col" className="py-1 pr-3 font-normal">
                {t("info-version")}
              </th>
              <th scope="col" className="py-1 pr-3 font-normal">
                {t("versions-written")}
              </th>
              <th scope="col" className="py-1 pr-3 text-right font-normal">
                {t("info-entries")}
              </th>
              <th scope="col" className="py-1 pr-3 text-right font-normal">
                {t("info-size")}
              </th>
              <th scope="col" className="py-1 pr-3 font-normal">
                {t("versions-signed")}
              </th>
              <th scope="col" className="py-1">
                <span className="sr-only">{t("versions-open")}</span>
              </th>
            </tr>
          </thead>
          <tbody>
            {[...listed.versions].reverse().map((v) => {
              const shown = v.number === history.version;
              return (
                <tr key={v.number} className="border-t border-rule" aria-current={shown ? "true" : undefined}>
                  <td className="py-1 pr-3">
                    {formatNumber(v.number)}
                    {v.current && <span className="text-muted"> {t("versions-current")}</span>}
                  </td>
                  <td className="py-1 pr-3">{formatTime(v.written) || <span className="text-muted">{t("versions-not-recorded")}</span>}</td>
                  <td className="py-1 pr-3 text-right">{formatNumber(v.entries)}</td>
                  <td className="py-1 pr-3 text-right">{formatSize(v.length)}</td>
                  <td className="py-1 pr-3">{t(v.signed ? "info-yes" : "info-no")}</td>
                  <td className="py-1 text-right">
                    {shown ? (
                      <span className="text-[12px] text-muted">{t("versions-shown-here")}</span>
                    ) : (
                      <Button
                        size="sm"
                        variant="ghost"
                        aria-label={v.current ? t("versions-open-current") : t("versions-open-version", { version: v.number })}
                        title={v.current ? t("versions-open-current") : t("versions-open-version-title", { version: v.number })}
                        onClick={() => {
                          openVersion(tab, v);
                          onLeave();
                        }}
                      >
                        <FolderOpen /> {t("versions-open")}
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
          <span className="text-muted">{t("versions-earlier-use")}</span> {formatSize(history.earlier_bytes)}
        </p>
        {own && (
          <span title={blocked} className="inline-flex">
            <Button size="sm" onClick={() => setCompacting(true)} disabled={!!blocked}>
              <Shrink /> {t("versions-compact")}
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
