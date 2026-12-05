// The Benchmark dialog (docs/M6.md §7): `bench.run` on a file or the built-in sample, its
// cells arriving in the chart as each finishes.
import { open as pickFile } from "@tauri-apps/plugin-dialog";
import { Gauge, Square } from "lucide-react";
import { useEffect, useRef, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input, Select } from "../../components/ui/input";
import type { BenchCell, BenchGridName, BenchRunInput, BenchRunOutput, JobId, Progress } from "../../gen/commands";
import { showError } from "../../lib/format";
import { formatNumber, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { CopyAsCli } from "../cli/CopyAsCli";
import { BenchChart } from "./BenchChart";

/** The grids, each described by `bench-grid-<name>` in app.ftl. */
const GRIDS: BenchGridName[] = ["default", "full", "threads"];

export type BenchForm = { useFile: boolean; file: string; grid: BenchGridName };

export function benchArgs(f: BenchForm): BenchRunInput {
  return { ...(f.useFile && f.file ? { sample: f.file } : {}), grid: f.grid };
}

type Run =
  | { state: "idle" }
  | { state: "running"; progress?: Progress }
  | { state: "done"; output: BenchRunOutput }
  | { state: "failed"; message: string };

export function BenchDialog({ file, onClose }: { file?: string; onClose: () => void }) {
  const t = useT();
  const [form, setForm] = useState<BenchForm>({ useFile: false, file: file ?? "", grid: "default" });
  const [run, setRun] = useState<Run>({ state: "idle" });
  const [cells, setCells] = useState<BenchCell[]>([]);
  const job = useRef<JobId | undefined>(undefined);
  const live = useRef(true);
  const args = benchArgs(form);
  const running = run.state === "running";

  // A run doesn't outlive its dialog.
  useEffect(() => {
    live.current = true;
    return () => {
      live.current = false;
      if (job.current !== undefined) void useJobs.getState().cancel(job.current);
    };
  }, []);

  const start = () => {
    setCells([]);
    setRun({ state: "running" });
    useJobs
      .getState()
      .track("bench.run", args, {
        title: t("bench"),
        quiet: true,
        onEvent: (e) => {
          if (!live.current) return;
          if (e.type === "Started") job.current = e.job;
          else if (e.type === "Partial") setCells((c) => [...c, e.output as BenchCell]);
          else if (e.type === "Progress") setRun((r) => (r.state === "running" ? { state: "running", progress: e } : r));
        },
      })
      .then(
        (output) => {
          if (!live.current) return;
          setCells(output.cells);
          setRun({ state: "done", output });
        },
        (e) => {
          if (!live.current) return;
          setRun({ state: "failed", message: showError(e) });
        },
      )
      .finally(() => {
        job.current = undefined;
      });
  };

  const stop = () => {
    if (job.current !== undefined) void useJobs.getState().cancel(job.current);
  };

  const browse = async () => {
    const picked = await pickFile({ multiple: false, directory: false, title: t("bench-pick-title") });
    if (typeof picked === "string") setForm((f) => ({ ...f, useFile: true, file: picked }));
  };

  // Until the output says, the page's own count of logical CPUs: the same number.
  const cpus = run.state === "done" ? run.output.cpus : navigator.hardwareConcurrency || 1;

  return (
    <Dialog
      open
      onClose={onClose}
      title={t("bench")}
      description={t("bench-description")}
      className="w-[52rem]"
      footer={
        <>
          <CopyAsCli command="bench.run" args={args} disabled={form.useFile && !form.file} />
          <Button onClick={onClose}>{t("dialog-close")}</Button>
          {running ? (
            <Button variant="danger" onClick={stop}>
              <Square /> {t("dialog-cancel")}
            </Button>
          ) : (
            <Button variant="primary" onClick={start} disabled={form.useFile && !form.file}>
              <Gauge /> {t("run")}
            </Button>
          )}
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        <Field label={t("bench-sample")}>
          <div className="flex flex-col gap-1.5 pt-1">
            <label className="flex items-center gap-2">
              <input
                type="radio"
                name="sample"
                checked={!form.useFile}
                disabled={running}
                onChange={() => setForm((f) => ({ ...f, useFile: false }))}
                className="accent-[var(--amber)]"
              />
              {t("bench-sample-own")}
            </label>
            <label className="flex items-center gap-2">
              <input
                type="radio"
                name="sample"
                checked={form.useFile}
                disabled={running}
                onChange={() => setForm((f) => ({ ...f, useFile: true }))}
                className="accent-[var(--amber)]"
              />
              {t("bench-sample-file")}
            </label>
            {form.useFile && (
              <div className="flex gap-2 pl-6">
                <Input
                  aria-label={t("bench-file")}
                  className="flex-1"
                  value={form.file}
                  disabled={running}
                  onChange={(e) => setForm((f) => ({ ...f, file: e.target.value }))}
                />
                <Button onClick={browse} disabled={running}>
                  {t("dialog-browse")}
                </Button>
              </div>
            )}
          </div>
        </Field>
        <Field label={t("bench-cells-label")} htmlFor="bench-grid">
          <Select
            id="bench-grid"
            value={form.grid}
            disabled={running}
            onChange={(e) => setForm((f) => ({ ...f, grid: e.target.value as BenchGridName }))}
          >
            {GRIDS.map((g) => (
              <option key={g} value={g}>
                {t(`bench-grid-${g}`)}
              </option>
            ))}
          </Select>
        </Field>
        <Status run={run} />
        <BenchChart cells={cells} cpus={cpus} />
      </div>
    </Dialog>
  );
}

function Status({ run }: { run: Run }) {
  const t = useT();
  if (run.state === "idle") return null;
  if (run.state === "failed") return <p className="selectable text-danger">{run.message}</p>;
  if (run.state === "done") {
    const { output } = run;
    const cells = output.cells.length;
    const secs = formatNumber(output.total_ms / 1000, { minimumFractionDigits: 1, maximumFractionDigits: 1 });
    const failed = output.cells.filter((c) => c.error !== null).length;
    return (
      <p role="status" className={failed > 0 ? "text-danger" : "text-muted"}>
        {output.cancelled ? t("bench-cancelled", { cells, secs }) : t("bench-done", { cells, secs, cpus: output.cpus })}
        {failed > 0 && ` ${t("bench-failed", { count: failed })}`}
      </p>
    );
  }
  const p = run.progress;
  const share = p?.bytes_total ? Math.round((100 * p.bytes_done) / p.bytes_total) : 0;
  return (
    <div className="flex flex-col gap-1">
      <p role="status" className="text-muted">
        {p?.entries_total ? t("bench-cell-of", { cell: Math.min(p.entries_done + 1, p.entries_total), count: p.entries_total, current: p.current ?? "" }) : t("bench-preparing")}
      </p>
      <div role="progressbar" aria-valuenow={share} aria-valuemin={0} aria-valuemax={100} aria-label={t("bench")} className="h-1.5 overflow-hidden rounded-full bg-sunken">
        <div className="h-full bg-amber-fill" style={{ width: `${share}%` }} />
      </div>
    </div>
  );
}
