// The job window (docs/M4.md §6.3): one click on Explorer's menu. Its steps run one after
// another, with progress, Cancel and M3's prompts; then the result, "Open folder", and, after a
// clean success, it closes itself. A .bhive whose recovery data can mend the damage a step found
// gets Repair, which mends it beside the archive in the window (docs/M17.md §5). "Open as folder"
// and "Close" on a folder ask what the main window asks (docs/M18.md §4): turning ProjFS on or a
// copy instead, the way in, and what to do with files the person added.
import { LogicalSize } from "@tauri-apps/api/dpi";
import { getCurrentWindow } from "@tauri-apps/api/window";
import { revealItemInDir } from "@tauri-apps/plugin-opener";
import { CircleAlert, CircleCheck, CircleSlash, FolderOpen, TriangleAlert, Wrench } from "lucide-react";
import { Fragment, useCallback, useEffect, useMemo, useRef, useState } from "react";
import { CombMark, type MarkState, markKind } from "../../components/CombMark";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import type {
  ArchiveCreateOutput,
  ArchiveExtractOutput,
  ArchiveInfoOutput,
  ArchiveRepairOutput,
  ArchiveTestOutput,
  CmdError,
  CommandName,
  EditOutput,
  Existing,
  FolderCloseOutput,
  FolderOpenOutput,
  MendOutput,
  Step,
} from "../../gen/commands";
import { useCloseGuard } from "../../lib/closeGuard";
import { showFolder } from "../../lib/engine";
import { cancelQuestion, closedLine, closeFolder, leftOutLine, openAsFolder, openedLine, useFolders } from "../../lib/folders";
import { baseName, formatDuration, formatRate, formatSize, isCancelled, parentDir, samePath } from "../../lib/format";
import { errorText, phrase, t, useT } from "../../lib/i18n";
import { type JobRecord, orderedJobs, stepTab, useJobs } from "../../lib/jobs";
import { damageLine, isDamage, recoveryCheckOf, recoveryInfoOf, withoutHint } from "../../lib/recovery";
import { changedSinceSigned } from "../../lib/signatures";
import type { JobStartup } from "../../lib/startup";
import { FolderPrompts } from "../folders/Folders";
import { Bar, cancelledText, outputSummary } from "../jobs/JobsPanel";
import { ReportDialog } from "../jobs/ReportDialog";
import { Prompts } from "../prompts/Prompts";
import { repairReport, writtenElsewhere } from "../recovery/RepairDialog";

export type RunStep = Extract<Step, { kind: "run" }>;

/** "Open as folder" on an archive, or "Close" on an open folder (docs/M18.md §4). */
export type FolderStep = Extract<Step, { kind: "open_folder" | "close_folder" }>;

/** A step the window runs: a command, or opening or closing a folder. */
export type WorkStep = RunStep | FolderStep;

export function isWork(step: Step | undefined): step is WorkStep {
  return step?.kind === "run" || step?.kind === "open_folder" || step?.kind === "close_folder";
}

/** The command a step runs, for its comb mark and its result. */
export function workCommand(step: WorkStep): string {
  if (step.kind === "open_folder") return "folder.open";
  if (step.kind === "close_folder") return "folder.close";
  return step.command;
}

/** What a folder step's row says once it's done: where the folder is or that it's gone, and
 * what the folder leaves out of its archive. */
export function folderLines(step: FolderStep, output: unknown): { detail: string; note?: string } {
  if (step.kind === "close_folder") return { detail: closedLine(output as FolderCloseOutput) };
  const out = output as FolderOpenOutput;
  return { detail: openedLine(out), note: leftOutLine(out.folder.left_out) };
}

/** How long a clean success stays on screen before the window closes. */
export const CLOSE_AFTER_MS = 2000;

/** The room M3's dialogs need, in logical pixels: a prompt's buttons on one row, the report's list. */
export const PROMPT_SIZE = [640, 360] as const;
export const REPORT_SIZE = [760, 480] as const;

/** Makes the window at least `width` × `height`. It never shrinks: the person may have sized it. */
async function growTo(width: number, height: number) {
  const win = getCurrentWindow();
  const size = (await win.innerSize()).toLogical(await win.scaleFactor());
  if (size.width >= width && size.height >= height) return;
  await win.setSize(new LogicalSize(Math.max(size.width, width), Math.max(size.height, height)));
}

export type Outcome =
  | { status: "pending" }
  | { status: "asking" }
  | { status: "running" }
  /** `command` is what ran, when an answer changed it (Add to it). */
  | { status: "done"; output: unknown; command?: string }
  | { status: "failed"; error: CmdError }
  /** `why` when it wasn't an archive already there that was left. */
  | { status: "skipped"; why?: string }
  | { status: "cancelled" };

/** The answer about an archive that's already there. */
export type ExistingChoice = "add" | "replace" | "keep-both" | "skip" | "cancel";

/** A run step's arguments after that answer: replace it, or write the free name beside it. */
export function argsFor(step: RunStep, choice?: ExistingChoice): Record<string, unknown> {
  const args = { ...(step.args as Record<string, unknown>) };
  if (choice === "replace") args.overwrite = true;
  if (choice === "keep-both" && step.existing) args.output = step.existing.keep_both;
  return args;
}

/** A step's title in the language shown: Rust's English `title`, as a phrase. */
export function stepTitle(step: WorkStep): string {
  return phrase(step.title_text);
}

/** What a run step runs after that answer. "Add to it" (docs/M5.md §9) adds the selection to
 * the archive that's there, into its top folder, asking about entries already in it. */
export function runFor(step: RunStep, choice?: ExistingChoice): { command: string; args: Record<string, unknown>; title: string } {
  if (choice === "add" && step.existing) {
    const inputs = (step.args as { inputs?: unknown }).inputs;
    return {
      command: "archive.add",
      args: { archive: step.existing.path, inputs, overwrite: "ask" },
      title: t("job-adding-to", { name: baseName(step.existing.path) }),
    };
  }
  return { command: step.command, args: argsFor(step, choice), title: stepTitle(step) };
}

/** What "Open folder" shows: the folder files went into (or the archive, when they went beside it), or the archive written. */
export function revealTarget(step: RunStep, output: unknown, command = step.command): string | undefined {
  if (command === "archive.add") return (output as EditOutput).path;
  if (step.command === "archive.extract") {
    const dest = (output as ArchiveExtractOutput).dest;
    const archive = (step.args as { archive?: string }).archive;
    if (archive && samePath(dest, parentDir(archive))) return archive;
    return dest;
  }
  if (step.command === "archive.create") {
    const o = output as ArchiveCreateOutput;
    return o.volumes?.[0] ?? o.path;
  }
  return undefined;
}

/** The .bhive a step extracts: its signatures are read first, so one that changed after it was
 * signed is asked about before anything is written (docs/M14.md decision 26). */
export function signedArchive(step: RunStep): string | undefined {
  if (step.command !== "archive.extract") return undefined;
  const archive = (step.args as { archive?: unknown }).archive;
  return typeof archive === "string" && /\.bhive$/i.test(archive) ? archive : undefined;
}

/** A run's arguments with the way in typed while its step read the archive, unless it has one. */
export function withKept(args: Record<string, unknown>, kept: string | undefined): Record<string, unknown> {
  return kept && args.password === undefined ? { ...args, password: kept } : args;
}

/** Whether a finished step lets the window close itself: nothing was skipped or renamed, and a
 * test found no damage. */
export function isClean(step: RunStep, output: unknown, command = step.command): boolean {
  if (command === "archive.add") return (output as EditOutput).skipped === 0;
  if (command === "archive.test") return !(output as ArchiveTestOutput).recovery_data?.damaged;
  if (step.command !== "archive.extract") return true;
  const o = output as ArchiveExtractOutput;
  return o.skipped_total === 0 && o.renamed_total === 0 && o.unsafe_total === 0;
}

/** The archive a run step works on: the one it added to, after "Add to it", else its own. */
export function stepArchive(step: RunStep, command = step.command): string | undefined {
  if (command === "archive.add") return step.existing?.path;
  const archive = (step.args as { archive?: unknown }).archive;
  return typeof archive === "string" ? archive : undefined;
}

/** What a .bhive's recovery data says of the damage a step met (docs/M17.md §5): the line the
 * row adds (a test that passed says it in its result already), and whether Repair can mend it. */
export function stepDamage(step: Step, outcome: Outcome): { line?: string; repair: boolean } | undefined {
  if (step.kind !== "run") return undefined;
  if (outcome.status === "done") {
    if ((outcome.command ?? step.command) !== "archive.test") return undefined;
    const check = (outcome.output as ArchiveTestOutput).recovery_data;
    return check?.damaged ? { repair: check.mendable } : undefined;
  }
  if (outcome.status !== "failed") return undefined;
  const check = recoveryCheckOf(outcome.error);
  if (check?.damaged) return { line: damageLine(check), repair: check.mendable };
  // Any other command's error says only that the archive has recovery data, which may mend it.
  if (!check && isDamage(outcome.error) && recoveryInfoOf(outcome.error)) return { line: t("damage-has-recovery-data"), repair: true };
  return undefined;
}

/** "Repairing backup.bhive". */
export function repairTitle(archive: string): string {
  return t("job-repairing", { name: baseName(archive) });
}

/** A repair that failed after mending what it could into the new file (`details.mended`): as
 * its output, which says what was rebuilt, where, and what couldn't be. */
export function partlyMended(archive: string, error: CmdError): ArchiveRepairOutput | undefined {
  const mended = (error.details as { mended?: MendOutput } | null | undefined)?.mended;
  if (!mended || typeof mended !== "object" || typeof mended.out !== "string") return undefined;
  return { archive, bytes_before: 0, bytes_after: 0, version: 0, mended };
}

/** What a repair that wrote nothing says: damage past what the recovery data mends, in the
 * main window's words, else the error. */
export function repairFailure(error: CmdError): string {
  const check = recoveryCheckOf(error);
  if (check?.damaged && !check.mendable) return t("repair-failed-unmendable", { line: damageLine(check) });
  return errorText(error);
}

function initial(steps: Step[]): Outcome[] {
  return steps.map((s) => (s.kind === "failed" ? { status: "failed", error: s.error } : { status: "pending" }));
}

/** Runs the steps once, in order, and reports each one's outcome. */
function useSteps(steps: Step[]) {
  const track = useJobs((s) => s.track);
  const [outcomes, setOutcomes] = useState<Outcome[]>(() => initial(steps));
  // Each step's title, as an answer may change it: "Adding to a.zip".
  const [titles, setTitles] = useState<string[]>(() => steps.map((s) => (isWork(s) ? stepTitle(s) : s.kind === "failed" ? s.title : "")));
  const [current, setCurrent] = useState<number>();
  const [finished, setFinished] = useState(false);
  const answer = useRef<(c: ExistingChoice) => void>(undefined);
  // The .bhive being asked about, which changed after it was signed, and the answer's resolver.
  const [changed, setChanged] = useState<string>();
  const extractAnyway = useRef<(go: boolean) => void>(undefined);
  // What was typed while a step read its archive, for that step's run (lib/jobs.ts `stepTab`).
  const kept = useRef(new Map<string, string>());
  const stopped = useRef(false);
  const started = useRef(false);
  // Each step's answer about an existing archive, for running it again.
  const choices = useRef<(ExistingChoice | undefined)[]>([]);

  const set = useCallback((i: number, o: Outcome) => setOutcomes((all) => all.map((x, j) => (j === i ? o : x))), []);

  /** Runs step `i` and records how it ended. */
  const runStep = useCallback(
    async (i: number, step: RunStep, choice?: ExistingChoice) => {
      const run = runFor(step, choice);
      if (run.title !== stepTitle(step)) setTitles((all) => all.map((x, j) => (j === i ? run.title : x)));
      set(i, { status: "running" });
      try {
        const args = withKept(run.args, kept.current.get(stepTab(i)));
        const output = await track(run.command as CommandName, args as never, { title: run.title });
        set(i, { status: "done", output, command: run.command });
      } catch (e) {
        if (isCancelled(e)) {
          stopped.current = true;
          set(i, { status: "cancelled" });
        } else {
          set(i, { status: "failed", error: e as CmdError });
        }
      }
    },
    [set, track],
  );

  /** Opens or closes a folder for step `i`. A question the person cancels stops the steps left,
   * as Cancel does. */
  const runFolderStep = useCallback(
    async (i: number, step: FolderStep) => {
      set(i, { status: "running" });
      try {
        const output = step.kind === "open_folder" ? await openAsFolder(step.archive) : await closeFolder(step.folder, stepTitle(step));
        if (output === undefined) {
          stopped.current = true;
          set(i, { status: "cancelled" });
          return;
        }
        set(i, { status: "done", output, command: workCommand(step) });
      } catch (e) {
        if (isCancelled(e)) {
          stopped.current = true;
          set(i, { status: "cancelled" });
        } else {
          set(i, { status: "failed", error: e as CmdError });
        }
      }
    },
    [set],
  );

  /** Reads a .bhive's signatures before step `i` extracts it, and asks when it changed after it
   * was signed. A read that fails for another reason leaves it to the extraction to say. */
  const signedOk = useCallback(
    async (i: number, archive: string): Promise<"go" | "skip" | "cancel"> => {
      let info: ArchiveInfoOutput;
      try {
        info = await track("archive.info", { archive }, { title: t("job-reading", { name: baseName(archive) }), quiet: true, tab: stepTab(i) });
      } catch (e) {
        return isCancelled(e) ? "cancel" : "go";
      }
      if (!changedSinceSigned(info)) return "go";
      setChanged(archive);
      const go = await new Promise<boolean>((resolve) => (extractAnyway.current = resolve));
      extractAnyway.current = undefined;
      setChanged(undefined);
      return stopped.current ? "cancel" : go ? "go" : "skip";
    },
    [track],
  );

  useEffect(() => {
    // Once, however often React mounts the window (StrictMode does twice in development).
    if (started.current) return;
    started.current = true;
    useJobs.setState({ onPassword: (tab, secret) => kept.current.set(tab, secret) });
    void (async () => {
      for (let i = 0; i < steps.length; i++) {
        const step = steps[i];
        if (!isWork(step)) continue;
        if (stopped.current) {
          set(i, { status: "cancelled" });
          continue;
        }
        setCurrent(i);
        if (step.kind !== "run") {
          await runFolderStep(i, step);
          continue;
        }
        let choice: ExistingChoice | undefined;
        if (step.existing) {
          set(i, { status: "asking" });
          choice = await new Promise<ExistingChoice>((resolve) => (answer.current = resolve));
          answer.current = undefined;
          if (choice === "skip") {
            set(i, { status: "skipped" });
            continue;
          }
          if (choice === "cancel") {
            stopped.current = true;
            set(i, { status: "cancelled" });
            continue;
          }
        }
        choices.current[i] = choice;
        const archive = signedArchive(step);
        if (archive) {
          const ok = await signedOk(i, archive);
          if (ok === "cancel") {
            stopped.current = true;
            set(i, { status: "cancelled" });
            continue;
          }
          if (ok === "skip") {
            set(i, { status: "skipped", why: t("job-window-not-extracted") });
            continue;
          }
        }
        await runStep(i, step, choice);
      }
      setCurrent(undefined);
      setFinished(true);
    })();
  }, [steps, set, runStep, runFolderStep, signedOk]);

  const cancelAll = useCallback(() => {
    stopped.current = true;
    if (answer.current) answer.current("cancel");
    if (extractAnyway.current) extractAnyway.current(false);
    cancelQuestion();
    for (const job of Object.values(useJobs.getState().jobs)) {
      if (job.status === "running") void useJobs.getState().cancel(job.id);
    }
  }, []);

  const choose = useCallback((c: ExistingChoice) => answer.current?.(c), []);

  const decide = useCallback((go: boolean) => extractAnyway.current?.(go), []);

  return { outcomes, titles, current, finished, cancelAll, choose, changed, decide };
}

/** A .bhive that changed after it was signed, before it's extracted (docs/M14.md decision 26). */
function ChangedSincePrompt({ archive, onChoose }: { archive: string; onChoose: (go: boolean) => void }) {
  const t = useT();
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => onChoose(false)}
      title={t("job-window-changed-title", { name: baseName(archive) })}
      description={parentDir(archive)}
      footer={
        <>
          <Button variant="primary" autoFocus onClick={() => onChoose(false)}>
            {t("job-window-dont-extract")}
          </Button>
          <Button variant="danger" onClick={() => onChoose(true)}>
            {t("job-window-extract-anyway")}
          </Button>
        </>
      }
    >
      <p className="pb-1 text-danger">{t("job-window-changed-warning")}</p>
    </Dialog>
  );
}

function ExistingPrompt({ existing, onChoose }: { existing: Existing; onChoose: (c: ExistingChoice) => void }) {
  const t = useT();
  // Adding to it comes first when it can be added to; replacing it otherwise.
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => onChoose("cancel")}
      title={t("job-window-already-there", { name: baseName(existing.path) })}
      description={parentDir(existing.path)}
      footer={
        <>
          <Button onClick={() => onChoose("skip")}>{t("job-window-skip")}</Button>
          <span className="flex-1" />
          <Button onClick={() => onChoose("keep-both")}>{t("job-window-keep-both")}</Button>
          <Button variant={existing.can_add ? "default" : "primary"} onClick={() => onChoose("replace")}>
            {t("job-window-replace")}
          </Button>
          {existing.can_add && (
            <Button variant="primary" autoFocus onClick={() => onChoose("add")}>
              {t("job-window-add-to-it")}
            </Button>
          )}
        </>
      }
    >
      <p className="pb-1 text-[12px] text-muted">
        {existing.can_add && `${t("job-window-add-to-it-hint")} `}
        {t("job-window-keep-both-hint", { name: baseName(existing.keep_both) })}
      </p>
    </Dialog>
  );
}

function Progress({ job }: { job: JobRecord }) {
  const t = useT();
  const p = job.progress;
  const left = p?.bytes_total && job.rate ? (p.bytes_total - p.bytes_done) / job.rate : undefined;
  const numbers = p
    ? [
        p.bytes_total ? t("job-progress-bytes", { done: formatSize(p.bytes_done), total: formatSize(p.bytes_total) }) : p.bytes_done ? formatSize(p.bytes_done) : "",
        formatRate(job.rate),
        left !== undefined && formatDuration(left) ? t("job-time-left", { time: formatDuration(left) }) : "",
      ].filter(Boolean)
    : [];
  return (
    <div className="flex flex-col gap-1.5 px-4 pb-2">
      <Bar job={job} />
      <div className="tabular flex gap-3 text-[12px] text-muted">
        {numbers.map((n) => (
          <span key={n}>{n}</span>
        ))}
      </div>
      <p className="selectable truncate font-mono text-[11.5px] text-muted" title={p?.current ?? undefined}>
        {p?.current ?? " "}
      </p>
    </div>
  );
}

const ICONS = {
  done: <CircleCheck className="size-4 shrink-0 text-ok" />,
  failed: <CircleAlert className="size-4 shrink-0 text-danger" />,
  cancelled: <CircleSlash className="size-4 shrink-0 text-muted" />,
  skipped: <CircleSlash className="size-4 shrink-0 text-muted" />,
};

/** "Open folder": Explorer showing `path` in its folder, or, with `inside`, showing what's in
 * `path`, a folder an archive is open as (Rust opens only such a folder). */
function OpenFolder({ path, inside = false }: { path: string; inside?: boolean }) {
  const t = useT();
  return (
    <Button size="sm" onClick={() => void (inside ? showFolder(path) : revealItemInDir(path)).catch(() => {})}>
      <FolderOpen /> {t("job-window-open-folder")}
    </Button>
  );
}

function Row({
  step,
  title,
  outcome,
  onReport,
  onRepair,
}: {
  step: Step;
  title: string;
  outcome: Outcome;
  onReport: (title: string, error: CmdError) => void;
  /** Runs Repair, offered when the recovery data can mend the damage found; unset while a job
   * runs, and once a repair has run. */
  onRepair?: () => void;
}) {
  const t = useT();
  let detail = "";
  let note: string | undefined;
  let reveal: string | undefined;
  let inside = false;
  const damage = stepDamage(step, outcome);
  if (outcome.status === "done" && step.kind === "run") {
    const command = outcome.command ?? step.command;
    detail = outputSummary(command, outcome.output);
    reveal = revealTarget(step, outcome.output, command);
  } else if (outcome.status === "done" && (step.kind === "open_folder" || step.kind === "close_folder")) {
    const lines = folderLines(step, outcome.output);
    detail = lines.detail;
    note = lines.note;
    // The folder itself, or where the files the person added went.
    if (step.kind === "open_folder") {
      reveal = (outcome.output as FolderOpenOutput).folder.path;
      inside = true;
    } else reveal = (outcome.output as FolderCloseOutput).added_to ?? undefined;
  } else if (outcome.status === "failed") {
    // The row says what the recovery data can do, so the error needn't point to `beezip repair`.
    detail = errorText(damage?.line ? (withoutHint(outcome.error) as CmdError) : outcome.error);
  } else if (outcome.status === "cancelled") detail = cancelledText();
  else if (outcome.status === "skipped") detail = outcome.why ?? t("job-window-skipped");
  else return null;
  return (
    <li className="flex items-start gap-2 border-t border-rule py-2 first:border-t-0">
      {damage && outcome.status === "done" ? <TriangleAlert className="size-4 shrink-0 text-danger" /> : ICONS[outcome.status]}
      <div className="min-w-0 flex-1">
        <p className="truncate font-semibold">{title}</p>
        <p className={`selectable break-words ${outcome.status === "failed" ? "text-danger" : "text-muted"}`}>{detail}</p>
        {note && <p className="selectable break-words text-muted">{note}</p>}
        {damage?.line && <p className="selectable break-words text-danger">{damage.line}</p>}
      </div>
      {reveal && <OpenFolder path={reveal} inside={inside} />}
      {outcome.status === "failed" && outcome.error.code === "Unsafe" && (
        <Button size="sm" onClick={() => onReport(title, outcome.error)}>
          {t("job-show-report")}
        </Button>
      )}
      {damage?.repair && onRepair && (
        <Button size="sm" onClick={onRepair}>
          <Wrench /> {t("repair")}
        </Button>
      )}
    </li>
  );
}

/** A repair run from a step's row, as the main window's Repair… says it: what was rebuilt and
 * where, what couldn't be, or that damage past what the recovery data mends left it as it was. */
function RepairRow({ archive, outcome }: { archive: string; outcome: Outcome }) {
  const t = useT();
  if (outcome.status !== "done" && outcome.status !== "failed" && outcome.status !== "cancelled") return null;
  const out = outcome.status === "done" ? (outcome.output as ArchiveRepairOutput) : outcome.status === "failed" ? partlyMended(archive, outcome.error) : undefined;
  const report = out ? repairReport(out) : undefined;
  const elsewhere = out ? writtenElsewhere(out) : undefined;
  const failed = outcome.status === "failed" || !!report?.lost;
  return (
    <li className="flex items-start gap-2 border-t border-rule py-2">
      {outcome.status === "cancelled" ? ICONS.cancelled : failed ? ICONS.failed : ICONS.done}
      <div role="status" className="selectable min-w-0 flex-1 break-words">
        <p className="truncate font-semibold">{repairTitle(archive)}</p>
        {outcome.status === "cancelled" && <p className="text-muted">{t("job-cancelled-line")}</p>}
        {outcome.status === "failed" && !report && <p className="text-danger">{repairFailure(outcome.error)}</p>}
        {report && (
          <>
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
          </>
        )}
      </div>
      {elsewhere && <OpenFolder path={elsewhere} />}
    </li>
  );
}

/** What the header says. */
function heading(steps: Step[], titles: string[], outcomes: Outcome[], current: number | undefined, finished: boolean): string {
  if (!finished) {
    // Before the first step starts, its title: the one Rust gave the window.
    const i = current ?? steps.findIndex(isWork);
    return isWork(steps[i]) ? titles[i] : "BeeZip";
  }
  const all = outcomes.length;
  const count = (s: Outcome["status"]) => outcomes.filter((o) => o.status === s).length;
  if (count("done") === all) return t("job-window-done");
  if (count("cancelled") > 0) return t("job-window-cancelled");
  if (all === 1 && outcomes[0].status === "failed") return t("job-window-failed", { title: titles[0] });
  if (count("failed") > 0) return t("job-window-some-failed", { failed: count("failed"), count: all });
  return t("job-window-done");
}

export function JobWindow({ job }: { job: JobStartup }) {
  const t = useT();
  const steps = job.steps;
  const { outcomes, titles, current, finished, cancelAll, choose, changed, decide } = useSteps(steps);
  const [report, setReport] = useState<{ title: string; error: CmdError }>();
  // Repair, run from a step's row: the archive it mends beside itself, and how that went.
  const [repairs, setRepairs] = useState<Record<number, { archive: string; outcome: Outcome }>>({});
  const jobs = useJobs((s) => s.jobs);
  const order = useJobs((s) => s.order);
  const running = useMemo(() => orderedJobs({ jobs, order }).find((j) => j.status === "running"), [jobs, order]);
  const close = useCallback(() => void getCurrentWindow().destroy().catch(() => {}), []);
  useCloseGuard("close");

  const repair = useCallback(async (i: number, archive: string) => {
    const put = (outcome: Outcome) => setRepairs((all) => ({ ...all, [i]: { archive, outcome } }));
    put({ status: "running" });
    try {
      // Beside the archive, as `name (repaired).bhive`: the damaged one is left as it was.
      const output = await useJobs.getState().track("archive.repair", { archive }, { title: repairTitle(archive) });
      put({ status: "done", output, command: "archive.repair" });
    } catch (e) {
      put(isCancelled(e) ? { status: "cancelled" } : { status: "failed", error: e as CmdError });
    }
  }, []);
  const repairing = Object.values(repairs).find((r) => r.outcome.status === "running");
  const repaired = Object.values(repairs).some((r) => r.outcome.status !== "running");

  const runSteps = steps.filter(isWork).length;
  const position = current === undefined ? undefined : steps.slice(0, current + 1).filter(isWork).length;
  const title = repairing ? repairTitle(repairing.archive) : heading(steps, titles, outcomes, current, finished);
  const step = current === undefined ? undefined : steps[current];
  const asking = step?.kind === "run" && outcomes[current ?? -1]?.status === "asking" ? step.existing : undefined;

  // The native title follows the step that runs. One call at a time: two in flight can land
  // in either order.
  const titled = useRef(Promise.resolve());
  useEffect(() => {
    const text = title === t("job-window-done") && steps.length === 1 && isWork(steps[0]) ? titles[0] : title;
    titled.current = titled.current.then(() => getCurrentWindow().setTitle(text)).catch(() => {});
  }, [title, titles, steps, t]);

  // A prompt or the report gets the room it needs; the window starts small.
  const prompting = useJobs((s) => Object.values(s.jobs).some((j) => j.prompts.length > 0));
  const folderAsking = useFolders((s) => s.asking !== undefined);
  const [needW, needH] = report ? REPORT_SIZE : prompting || asking || changed || repaired || folderAsking ? PROMPT_SIZE : [0, 0];
  useEffect(() => {
    if (needW > 0) void growTo(needW, needH).catch(() => {});
  }, [needW, needH]);

  // A clean success closes the window, unless the person asked to keep it. A folder opened is
  // one: Explorer shows it by now.
  const clean =
    finished &&
    job.close_when_done &&
    steps.every((s, i) => {
      const o = outcomes[i];
      if (o.status !== "done" || !isWork(s)) return false;
      return s.kind !== "run" || isClean(s, o.output, o.command);
    });
  useEffect(() => {
    if (!clean) return;
    const timer = setTimeout(close, CLOSE_AFTER_MS);
    return () => clearTimeout(timer);
  }, [clean, close]);

  // The comb shows what the job does (the step running, or the first), and a badge how it ended.
  const all = [...outcomes, ...Object.values(repairs).map((r) => r.outcome)];
  const ended: Exclude<MarkState, "running"> = all.every((o) => o.status === "done") ? "done" : all.some((o) => o.status === "failed") ? "failed" : "cancelled";
  const shown = (isWork(step) ? step : undefined) ?? steps.find(isWork);
  const kind = markKind(repairing ? "archive.repair" : shown ? workCommand(shown) : "");
  const done = finished && !repairing;
  // Repair is offered once nothing runs: one job at a time, as the steps are.
  const canRepair = finished && !running && !repairing;

  return (
    <div className="flex h-full flex-col bg-paper">
      <header className="flex items-center gap-3 px-4 pt-3 pb-2">
        <span className="relative shrink-0">
          <CombMark kind={kind} state={done ? ended : "running"} className="size-9" />
          {done && <span className="absolute -right-1 -bottom-1 rounded-full bg-paper">{ICONS[ended]}</span>}
        </span>
        <h1 className="min-w-0 flex-1 truncate text-[15px] font-semibold">{title}</h1>
        {!finished && runSteps > 1 && position !== undefined && (
          <span className="tabular shrink-0 text-muted">{t("job-window-position", { position, count: runSteps })}</span>
        )}
      </header>
      {running && <Progress job={running} />}
      <ul className="min-h-0 flex-1 overflow-auto px-4" aria-label={t("job-window-results")}>
        {steps.map((s, i) => {
          const o = outcomes[i];
          const archive = s.kind === "run" ? stepArchive(s, o.status === "done" ? o.command : undefined) : undefined;
          const mend = repairs[i];
          const offer = canRepair && archive && (!mend || mend.outcome.status === "cancelled");
          return (
            <Fragment key={i}>
              <Row
                step={s}
                title={titles[i]}
                outcome={o}
                onReport={(title, error) => setReport({ title, error })}
                onRepair={offer ? () => void repair(i, archive) : undefined}
              />
              {mend && <RepairRow archive={mend.archive} outcome={mend.outcome} />}
            </Fragment>
          );
        })}
      </ul>
      <footer className="flex items-center justify-end gap-2 border-t border-rule bg-panel px-4 py-2.5">
        {clean && <span className="mr-auto text-[12px] text-muted">{t("folders-closing-busy")}</span>}
        {finished && !running ? (
          <Button variant="primary" onClick={close}>
            {t("dialog-close")}
          </Button>
        ) : (
          <Button onClick={cancelAll}>{t("dialog-cancel")}</Button>
        )}
      </footer>
      {asking && <ExistingPrompt existing={asking} onChoose={choose} />}
      {changed && <ChangedSincePrompt archive={changed} onChoose={decide} />}
      {report && <ReportDialog title={report.title} error={report.error} onClose={() => setReport(undefined)} />}
      <Prompts />
      <FolderPrompts />
    </div>
  );
}
