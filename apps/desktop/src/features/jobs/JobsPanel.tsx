// The jobs panel (docs/M3.md §5.3): a status line until something runs, then each job with its
// progress, Cancel, its log and its result. Finished jobs stay until cleared.
import { Check, ChevronDown, ChevronUp, CircleAlert, CircleCheck, CircleSlash, Copy, LoaderCircle } from "lucide-react";
import { useEffect, useMemo, useRef, useState } from "react";
import { Button } from "../../components/ui/button";
import { Splitter } from "../../components/ui/splitter";
import type {
  ArchiveCompactOutput,
  ArchiveConvertOutput,
  ArchiveCreateOutput,
  ArchiveExtractOutput,
  ArchiveProtectOutput,
  ArchiveRecoveryDataOutput,
  ArchiveRepairOutput,
  ArchiveSignOutput,
  ArchiveTestOutput,
  ArchiveVersionsOutput,
  CertificatesListOutput,
  EditOutput,
  FolderCloseOutput,
  FolderEnableOutput,
  FolderListOutput,
  FolderOpenOutput,
  FolderStatusOutput,
  JsonValue,
  KeyInfo,
  KeysDeleteOutput,
  KeysListOutput,
  StreamCompressOutput,
} from "../../gen/commands";
import { cn } from "../../lib/cn";
import { closedLine, leftOutLine, openedLine } from "../../lib/folders";
import { baseName, formatRate, formatSize } from "../../lib/format";
import { errorText, formatNumber, t, useT } from "../../lib/i18n";
import { type JobRecord, orderedJobs, useJobs, withoutSecrets } from "../../lib/jobs";
import { JOBS_ABOVE_MIN, JOBS_HEADER, JOBS_MIN, tallestJobs, usePanes } from "../../lib/panes";
import { damageLine, mendsLine, repairSummary } from "../../lib/recovery";
import { useSize } from "../../lib/size";
import { toastInfo } from "../../lib/toasts";
import { useUi } from "../../lib/ui";

/** One line saying what a finished job did. */
export function summary(job: JobRecord): string {
  return outputSummary(job.command, job.output);
}

/** A job that finished without doing what its title says: turning ProjFS on when Windows wants
 * a restart first, or permission was refused (docs/M18.md §3.3). Its line says why. */
export function didNothing(job: Pick<JobRecord, "command" | "status" | "output">): boolean {
  if (job.status !== "finished") return false;
  return job.command === "folder.enable" && (job.output as FolderEnableOutput | undefined)?.outcome !== "on";
}

/** What a cancelled job's line says. */
export function cancelledText(): string {
  return t("job-cancelled-line");
}

/** `s` with its first letter capitalized, as a line starts. */
function capitalized(s: string): string {
  return s.charAt(0).toUpperCase() + s.slice(1);
}

/** A line with a note after it: "Extracted 3 files (1 skipped)". */
function withNotes(text: string, notes: string[]): string {
  return notes.length ? t("summary-notes", { text, notes: notes.join(t("list-separator")) }) : text;
}

/** A line with the sizes before and after: "…; 1.2 MiB → 1.4 MiB". */
function withSizes(text: string, before: number, after: number): string {
  return t("summary-sizes", { text, before: formatSize(before), after: formatSize(after) });
}

/** An edit's line, as the CLI says it (docs/M5.md §7.4): "Added 3 files to a.zip (12 entries
 * copied as they were); 1.2 MiB → 1.4 MiB". An update says what it left alone, and a .bhive
 * edited in place says so (docs/M15.md §2, §3). */
export function editSummary(o: EditOutput): string {
  const name = baseName(o.path);
  if (o.dry_run) return t("edit-would-change", { count: o.plan?.length ?? 0, name });
  // The last part's preposition goes before the name: `edit-done-to`, `-in` or `-from`.
  const parts: [string, "to" | "in" | "from"][] = [];
  if (o.added) parts.push([t("edit-added", { count: o.added }), "to"]);
  if (o.replaced) parts.push([t("edit-replaced", { count: o.replaced }), "in"]);
  if (o.removed) parts.push([t("edit-removed", { count: o.removed }), "from"]);
  if (o.renamed) parts.push([t("edit-renamed", { count: o.renamed }), "in"]);
  let s = "";
  if (parts.length === 0) s = t("edit-nothing", { name });
  else {
    // The parts start the line in English ("Added 3 files, …"), so it's capitalized. A language
    // that starts with the archive's name, or its own words, keeps their case.
    const joined = parts.map((p) => p[0]).join(t("list-separator"));
    const line = t(`edit-done-${parts[parts.length - 1][1]}`, { parts: joined, name });
    s = line.startsWith(joined) ? capitalized(line) : line;
  }
  const notes = [
    o.unchanged ? t("edit-unchanged", { count: o.unchanged }) : "",
    o.in_place ? t("edit-in-place") : "",
    o.copied ? t("edit-copied", { count: o.copied }) : "",
    o.recompressed ? t("edit-recompressed", { count: o.recompressed }) : "",
    o.skipped ? t("edit-skipped", { count: o.skipped }) : "",
    o.unencrypted ? t("edit-unencrypted", { count: o.unencrypted }) : "",
  ].filter(Boolean);
  s = withNotes(s, notes);
  return parts.length ? withSizes(s, o.bytes_before, o.bytes_after) : s;
}

/** What was written: the archive's name, or how many volumes. */
function written(o: { path: string; volumes?: unknown[] | null }): string {
  return o.volumes ? t("summary-volumes", { count: o.volumes.length }) : baseName(o.path);
}

/** One line saying what a command's output says it did. */
export function outputSummary(command: string, out: unknown): string {
  switch (command) {
    case "archive.extract": {
      const o = out as ArchiveExtractOutput;
      if (o.dry_run) return t("summary-extract-would", { count: o.plan?.length ?? 0, dest: o.dest });
      const extra = [o.skipped_total ? t("summary-skipped", { count: o.skipped_total }) : "", o.renamed_total ? t("summary-renamed", { count: o.renamed_total }) : ""].filter(Boolean);
      return withNotes(t("summary-extracted", { count: o.files, size: formatSize(o.bytes), dest: o.dest }), extra);
    }
    case "archive.create": {
      const o = out as ArchiveCreateOutput;
      if (o.dry_run) return t("summary-create-would", { count: o.plan?.length ?? 0 });
      const ratio = formatNumber(o.ratio, { style: "percent", maximumFractionDigits: 0 });
      return t("summary-created", { what: written(o), count: o.files, before: formatSize(o.bytes_in), after: formatSize(o.bytes_out), ratio });
    }
    case "archive.test": {
      const o = out as ArchiveTestOutput;
      let s = t("summary-tested", { count: o.entries, size: formatSize(o.bytes) });
      if (o.note) s = t("summary-then", { text: s, more: o.note });
      // A .bhive's recovery data can find damage the entries' checksums don't (docs/M17.md §5).
      if (o.recovery_data?.damaged) s = t("summary-then", { text: s, more: damageLine(o.recovery_data) });
      return s;
    }
    case "archive.add":
    case "archive.remove":
    case "archive.rename":
    case "archive.update":
      return editSummary(out as EditOutput);
    case "archive.versions": {
      const o = out as ArchiveVersionsOutput;
      return t(o.cut_short ? "summary-versions-cut-short" : "summary-versions", { count: o.versions.length });
    }
    case "archive.compact": {
      const o = out as ArchiveCompactOutput;
      return withSizes(t("summary-compacted", { name: baseName(o.archive), count: o.versions }), o.bytes_before, o.bytes_after);
    }
    case "archive.repair":
      return repairSummary(out as ArchiveRepairOutput);
    case "archive.recovery_data": {
      const o = out as ArchiveRecoveryDataOutput;
      return withSizes(t("summary-recovery-data", { name: baseName(o.archive), mends: mendsLine(o.recovery_data) }), o.bytes_before, o.bytes_after);
    }
    case "archive.convert": {
      const o = out as ArchiveConvertOutput;
      if (o.dry_run) return t("summary-convert-would", { count: o.plan?.length ?? 0 });
      const s = t("summary-converted", { what: written(o), count: o.files, before: formatSize(o.bytes_in), after: formatSize(o.bytes_out) });
      return o.skipped.length ? t("summary-converted-left-out", { text: s, count: o.skipped.length }) : s;
    }
    case "entry.open":
      return t("summary-opened", { path: (out as { path: string }).path });
    case "stream.compress":
    case "stream.decompress": {
      const o = out as StreamCompressOutput;
      return t("summary-wrote", { path: o.output });
    }
    case "archive.protection":
    case "archive.protect": {
      // A recovery key the output carries is the dialog's to show, once: never here.
      const o = out as ArchiveProtectOutput;
      const quantum = o.ways.length === 0 ? "none" : o.post_quantum ? "all" : "some";
      return t("summary-ways", { count: o.ways.length, quantum });
    }
    case "archive.sign":
      return t("summary-signatures", { count: (out as ArchiveSignOutput).signatures.length });
    // Archives open as folders (docs/M18.md).
    case "folder.open": {
      const o = out as FolderOpenOutput;
      const left = leftOutLine(o.folder.left_out);
      return left ? t("summary-then", { text: openedLine(o), more: left }) : openedLine(o);
    }
    case "folder.close":
      return closedLine(out as FolderCloseOutput);
    case "folder.list":
      return t("summary-folders", { count: (out as FolderListOutput).folders.length });
    case "folder.status":
      return t(`summary-projfs-${(out as FolderStatusOutput).projfs}`);
    case "folder.enable":
      return t(`summary-enabled-${(out as FolderEnableOutput).outcome}`);
    case "keys.create":
      return t("summary-key-made", { name: (out as KeyInfo).name, fingerprint: (out as KeyInfo).fingerprint });
    case "keys.import":
      return t("summary-key-added", { name: (out as KeyInfo).name, fingerprint: (out as KeyInfo).fingerprint });
    case "keys.delete":
      return t("summary-key-deleted", { name: (out as KeysDeleteOutput).deleted });
    case "keys.export":
      return t("summary-key-exported");
    case "keys.list":
      return t("summary-keys", { count: (out as KeysListOutput).keys.length });
    case "certificates.list":
      return t("summary-certificates", { count: (out as CertificatesListOutput).certificates.length });
    default: {
      const text = JSON.stringify(withoutSecrets(command, out as JsonValue));
      return text.length > 160 ? `${text.slice(0, 160)}…` : text;
    }
  }
}

export function Bar({ job }: { job: JobRecord }) {
  const p = job.progress;
  const share = p?.bytes_total ? Math.min(1, p.bytes_done / p.bytes_total) : undefined;
  return (
    <div
      className="h-1.5 w-full overflow-hidden rounded-full bg-sunken"
      role="progressbar"
      aria-valuenow={share === undefined ? undefined : Math.round(share * 100)}
      aria-valuemin={0}
      aria-valuemax={100}
    >
      <div
        className={cn("h-full bg-amber-fill", share === undefined && "w-1/3 animate-pulse")}
        style={share === undefined ? undefined : { width: `${share * 100}%` }}
      />
    </div>
  );
}

/** A log longer than this shows its first lines; Copy takes all of it. */
export const LOG_SHOWN = 1000;

/** A job as text, for the clipboard: its title, how it ended, and its whole log. The error keeps
 * its code here, for a report. */
export function jobText(job: JobRecord): string {
  const outcome =
    job.status === "finished"
      ? summary(job)
      : job.status === "failed" && job.error
        ? `${job.error.code}: ${errorText(job.error)}`
        : job.status === "cancelled"
          ? t("job-cancelled")
          : undefined;
  const log = job.logs.map((l) => (l.level === "Warn" ? t("job-log-warning", { message: l.message }) : l.message));
  return [job.title, ...(outcome ? [outcome] : []), ...(log.length ? ["", ...log] : [])].join("\n");
}

/** Copies a job's text; says "Copied" for a moment, or why it couldn't. */
function CopyJob({ job }: { job: JobRecord }) {
  const t = useT();
  const [copied, setCopied] = useState(false);
  const copy = async () => {
    try {
      await navigator.clipboard.writeText(jobText(job));
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // The clipboard refuses a window without focus; the text can still be selected.
      toastInfo(t("job-no-clipboard"), t("job-no-clipboard-body"));
    }
  };
  return (
    <Button size="sm" variant="ghost" onClick={() => void copy()} title={t("job-copy-hint")}>
      {copied ? <Check /> : <Copy />} {copied ? t("job-copied") : t("recovery-key-copy")}
    </Button>
  );
}

/** A running job's numbers: bytes, entries and speed. */
export function progressNumbers(p: JobRecord["progress"], rate: number | undefined): string[] {
  if (!p) return [];
  return [
    p.bytes_total ? t("job-progress-bytes", { done: formatSize(p.bytes_done), total: formatSize(p.bytes_total) }) : p.bytes_done ? formatSize(p.bytes_done) : "",
    p.entries_total ? t("job-progress-entries", { done: p.entries_done, count: p.entries_total }) : p.entries_done ? t("job-progress-entries-done", { count: p.entries_done }) : "",
    formatRate(rate),
  ].filter(Boolean);
}

function JobRow({ job }: { job: JobRecord }) {
  const t = useT();
  const cancel = useJobs((s) => s.cancel);
  const show = useUi((s) => s.show);
  const [logs, setLogs] = useState(false);
  const p = job.progress;
  const numbers = progressNumbers(p, job.rate);
  const icon = didNothing(job) ? (
    <span role="img" aria-label={t("job-not-done")} title={t("job-not-done")}>
      <CircleSlash className="size-4 text-muted" />
    </span>
  ) : (
    {
      running: <LoaderCircle className="size-4 animate-spin text-amber" />,
      finished: <CircleCheck className="size-4 text-ok" />,
      failed: <CircleAlert className="size-4 text-danger" />,
      cancelled: <CircleSlash className="size-4 text-muted" />,
    }[job.status]
  );
  const error = job.error;
  return (
    <li className="flex flex-col gap-1 border-b border-rule px-3 py-2 last:border-b-0">
      <div className="flex items-center gap-2">
        {icon}
        <span className="min-w-0 flex-1 truncate font-semibold" title={job.title}>
          {job.title}
        </span>
        {(job.error || job.logs.length > 0) && <CopyJob job={job} />}
        {job.logs.length > 0 && (
          <Button size="sm" variant="ghost" onClick={() => setLogs(!logs)}>
            {logs ? t("job-hide-log") : t("job-log", { count: job.logs.length })}
          </Button>
        )}
        {job.status === "running" && (
          <Button size="sm" onClick={() => cancel(job.id)}>
            {t("dialog-cancel")}
          </Button>
        )}
      </div>
      {job.status === "running" && (
        <>
          <Bar job={job} />
          <div className="tabular flex gap-4 text-[12px] text-muted">
            {numbers.map((n) => (
              <span key={n}>{n}</span>
            ))}
            {p?.current && (
              <span className="min-w-0 flex-1 truncate text-right" title={p.current}>
                {p.current}
              </span>
            )}
          </div>
        </>
      )}
      {job.status === "finished" && <p className="selectable text-muted">{summary(job)}</p>}
      {job.status === "cancelled" && <p className="text-muted">{t("job-cancelled-line")}</p>}
      {job.status === "failed" && error && (
        <div className="flex items-start gap-2">
          <p className="selectable min-w-0 flex-1 text-danger">{errorText(error)}</p>
          {error.code === "Unsafe" && (
            <Button size="sm" onClick={() => show({ kind: "report", title: job.title, error })}>
              {t("job-show-report")}
            </Button>
          )}
        </div>
      )}
      {/* In full: the jobs list is the one scroller, and its edge makes it taller. */}
      {logs && (
        <ul className="selectable rounded bg-sunken px-2 py-1 font-mono text-[11.5px] break-words" aria-label={t("job-log-label", { title: job.title })}>
          {job.logs.slice(0, LOG_SHOWN).map((l, i) => (
            <li key={i} className={l.level === "Warn" ? "text-amber" : "text-muted"}>
              {l.message}
            </li>
          ))}
          {job.logs.length > LOG_SHOWN && <li className="pt-1 font-sans text-muted">{t("job-log-more", { count: job.logs.length - LOG_SHOWN })}</li>}
        </ul>
      )}
    </li>
  );
}

export function JobsPanel() {
  const t = useT();
  const jobsMap = useJobs((s) => s.jobs);
  const order = useJobs((s) => s.order);
  const clearFinished = useJobs((s) => s.clearFinished);
  const jobs = useMemo(() => orderedJobs({ jobs: jobsMap, order }).filter((j) => !j.quiet), [jobsMap, order]);
  const running = jobs.filter((j) => j.status === "running");
  const [open, setOpen] = useState(false);
  const seen = useRef(0);

  // Opens when a job starts; the person can close it again.
  useEffect(() => {
    if (jobs.length > seen.current) setOpen(true);
    seen.current = jobs.length;
  }, [jobs.length]);

  const latest = running[running.length - 1];
  const status =
    running.length === 0
      ? jobs.length === 0
        ? t("jobs-none")
        : t("jobs-finished", { count: jobs.length })
      : running.length === 1
        ? latest.title
        : t("jobs-running", { count: running.length });
  const share = latest?.progress?.bytes_total
    ? Math.round((100 * latest.progress.bytes_done) / latest.progress.bytes_total)
    : undefined;

  // The list's height: dragged to, or fitting its jobs until then. The window column is measured
  // for how tall it may get; the section's max-height holds it to the same as the window shrinks.
  const panes = usePanes();
  const [columnRef, column] = useSize<HTMLElement>(true);
  const [listRef, list] = useSize<HTMLUListElement>();
  const listed = open && jobs.length > 0;

  return (
    <section
      ref={columnRef}
      className="flex shrink-0 flex-col bg-paper"
      style={{ maxHeight: `calc(100% - ${JOBS_ABOVE_MIN}px)` }}
      aria-label={t("jobs")}
    >
      {listed ? (
        <Splitter
          label={t("jobs-resize")}
          orientation="horizontal"
          size={list.height}
          min={JOBS_MIN}
          max={tallestJobs(column.height)}
          side="after"
          onResize={(h) => panes.resize("jobs", h)}
          onDone={panes.save}
          onReset={() => panes.reset("jobs")}
        />
      ) : (
        <div className="h-px shrink-0 bg-rule" />
      )}
      <div className="flex shrink-0 items-center gap-3 px-3" style={{ height: JOBS_HEADER }}>
        {running.length > 0 && <LoaderCircle className="size-3.5 animate-spin text-amber" />}
        <span className="min-w-0 truncate" title={status}>
          {status}
        </span>
        {share !== undefined && <span className="tabular text-muted">{formatNumber(share / 100, { style: "percent" })}</span>}
        <span className="flex-1" />
        {jobs.some((j) => j.status !== "running") && (
          <Button size="sm" variant="ghost" onClick={clearFinished}>
            {t("jobs-clear")}
          </Button>
        )}
        {jobs.length > 0 && (
          <Button size="sm" variant="ghost" onClick={() => setOpen(!open)} aria-expanded={open}>
            {open ? <ChevronDown /> : <ChevronUp />} {open ? t("jobs-hide") : t("jobs-show")}
          </Button>
        )}
      </div>
      {listed && (
        <ul
          ref={listRef}
          className={cn("min-h-0 overflow-auto border-t border-rule bg-panel", panes.jobs === null && "max-h-[38vh]")}
          style={panes.jobs === null ? undefined : { height: panes.jobs }}
          aria-label={t("jobs-list")}
        >
          {[...jobs].reverse().map((j) => (
            <JobRow key={j.id} job={j} />
          ))}
        </ul>
      )}
    </section>
  );
}
