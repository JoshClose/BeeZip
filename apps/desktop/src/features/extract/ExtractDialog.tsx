// The extract dialog (docs/M3.md §5.3). A .bhive that changed after it was signed asks before
// it extracts (docs/M14.md decision 26); one that turns out damaged offers Repair in its tab
// when it has recovery data (docs/M17.md §5).
import { open as pickFolder } from "@tauri-apps/plugin-dialog";
import { FolderOutput, ListTree } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { Button } from "../../components/ui/button";
import { Checkbox } from "../../components/ui/checkbox";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input, Select } from "../../components/ui/input";
import type { ArchiveExtractInput, ArchiveExtractOutput, NameEncoding, OverwritePolicy } from "../../gen/commands";
import type { Tab } from "../../lib/archives";
import { describeError, parentDir, showError } from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { noteDamage, withoutHint } from "../../lib/recovery";
import { loadSettings } from "../../lib/settings";
import { changedSinceSigned } from "../../lib/signatures";
import { toastError } from "../../lib/toasts";
import { CopyAsCli } from "../cli/CopyAsCli";

export type ExtractForm = {
  dest: string;
  selectedOnly: boolean;
  smart: boolean;
  /** Unset, `[extract] overwrite` from the settings. */
  overwrite?: OverwritePolicy;
  /** Unset, `[extract] links` from the settings. */
  links?: boolean;
  password: string;
  strip: number;
};

/** The dialog's fields as `archive.extract` arguments; `encoding` is the tab's, which the selected
 * paths are in, and `version` the earlier version of a .bhive it shows (docs/M15.md §5). */
export function extractArgs(archive: string, entries: string[], f: ExtractForm, dryRun = false, encoding?: NameEncoding, version?: number): ArchiveExtractInput {
  return {
    archive,
    ...(encoding ? { name_encoding: encoding } : {}),
    ...(version !== undefined ? { version } : {}),
    ...(f.selectedOnly && entries.length > 0 ? { entries } : {}),
    dest: f.dest,
    smart: f.smart,
    ...(f.overwrite ? { overwrite: f.overwrite } : {}),
    ...(f.links !== undefined ? { links: f.links } : {}),
    ...(f.password ? { password: f.password } : {}),
    ...(f.strip > 0 ? { strip_components: f.strip } : {}),
    ...(dryRun ? { dry_run: true } : {}),
  };
}

/** The choices for files already there; each is named by `extract-overwrite-<value>` in app.ftl. */
const POLICIES: OverwritePolicy[] = ["ask", "always", "newer", "rename", "never"];

function policyLabel(value: OverwritePolicy): string {
  return t(`extract-overwrite-${value}`);
}

export function ExtractDialog({ tab, entries, note, onClose }: { tab: Tab; entries: string[]; note?: string; onClose: () => void }) {
  const t = useT();
  const track = useJobs((s) => s.track);
  const [form, setForm] = useState<ExtractForm>({
    dest: parentDir(tab.path),
    selectedOnly: entries.length > 0,
    smart: true,
    password: tab.password ?? "",
    strip: 0,
  });
  // What the settings say, to name the defaults the extraction gets when they're left alone.
  const [configured, setConfigured] = useState<{ overwrite: OverwritePolicy; links: boolean }>();
  useEffect(() => {
    let live = true;
    loadSettings().then(
      (s) => live && s.settings.extract && setConfigured({ overwrite: s.settings.extract.overwrite, links: s.settings.extract.links }),
      () => {},
    );
    return () => {
      live = false;
    };
  }, []);
  const configuredLabel = configured && POLICIES.includes(configured.overwrite) ? policyLabel(configured.overwrite) : undefined;
  const changed = changedSinceSigned(tab.info);
  const [anyway, setAnyway] = useState(false);
  const [plan, setPlan] = useState<ArchiveExtractOutput["plan"]>();
  const [planError, setPlanError] = useState<unknown>();
  const set = (patch: Partial<ExtractForm>) => {
    setForm((f) => ({ ...f, ...patch }));
    setPlan(undefined);
  };
  const args = useMemo(() => extractArgs(tab.path, entries, form, false, tab.encoding, tab.atVersion), [tab.path, entries, form, tab.encoding, tab.atVersion]);

  const browse = async () => {
    const dir = await pickFolder({ directory: true, defaultPath: form.dest, title: t("extract-to-title") });
    if (typeof dir === "string") set({ dest: dir });
  };

  const extract = () => {
    track("archive.extract", args, { title: t("job-extracting", { name: tab.name }), tab: tab.id }).catch((e) => {
      // A damaged .bhive with recovery data: the tab offers Repair (docs/M17.md §5), so the
      // error needn't point to `beezip repair`.
      const damaged = noteDamage(tab, e);
      // Unsafe and Corrupt get their details in the jobs panel; others also show here.
      const { code } = describeError(e);
      if (code !== "Unsafe") toastError(damaged ? withoutHint(e) : e, t("job-extracting", { name: tab.name }));
    });
    onClose();
  };

  const dryRun = async () => {
    setPlanError(undefined);
    try {
      const out = await track("archive.extract", extractArgs(tab.path, entries, form, true, tab.encoding, tab.atVersion), {
        title: t("job-planning", { name: tab.name }),
        quiet: true,
        tab: tab.id,
      });
      setPlan(out.plan ?? []);
    } catch (e) {
      setPlanError(e);
    }
  };

  return (
    <Dialog
      open
      onClose={onClose}
      title={t("extract-title", { name: tab.name })}
      className="w-[40rem]"
      footer={
        <>
          <CopyAsCli command="archive.extract" args={args} disabled={!form.dest} />
          <Button onClick={dryRun} disabled={!form.dest}>
            <ListTree /> {t("extract-show-plan")}
          </Button>
          <Button onClick={onClose}>{t("dialog-cancel")}</Button>
          <Button variant="primary" onClick={extract} disabled={!form.dest || (changed && !anyway)}>
            <FolderOutput /> {t("extract")}
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        {note && (
          <p role="note" className="selectable rounded-[5px] border border-rule bg-paper px-3 py-2 text-[12px] text-muted">
            {note}
          </p>
        )}
        {changed && (
          <div role="alert" className="flex flex-col gap-1.5 rounded-[5px] border border-danger/40 px-3 py-2 text-[12px]">
            <p className="text-danger">{t("extract-changed-since-signed", { name: tab.name })}</p>
            <Checkbox checked={anyway} onChange={setAnyway} label={t("extract-anyway")} />
          </div>
        )}
        <Field label={t("extract-destination")} htmlFor="dest">
          <div className="flex gap-2">
            <Input id="dest" className="flex-1" value={form.dest} onChange={(e) => set({ dest: e.target.value })} />
            <Button onClick={browse}>{t("dialog-browse")}</Button>
          </div>
          <Checkbox checked={form.smart} onChange={(smart) => set({ smart })} label={t("extract-smart")} />
        </Field>
        <Field label={t("info-entries")}>
          <div className="flex flex-col gap-1.5 pt-1">
            <label className="flex items-center gap-2">
              <input type="radio" name="which" checked={!form.selectedOnly} onChange={() => set({ selectedOnly: false })} className="accent-[var(--amber)]" />
              {t("extract-all-entries")}
            </label>
            <label className={entries.length === 0 ? "flex items-center gap-2 text-muted" : "flex items-center gap-2"}>
              <input
                type="radio"
                name="which"
                checked={form.selectedOnly}
                disabled={entries.length === 0}
                onChange={() => set({ selectedOnly: true })}
                className="accent-[var(--amber)]"
              />
              {entries.length === 0 ? t("extract-selected-none") : t("extract-selected", { count: entries.length })}
            </label>
          </div>
        </Field>
        <Field label={t("extract-existing")} htmlFor="overwrite">
          <Select
            id="overwrite"
            value={form.overwrite ?? ""}
            onChange={(e) => set({ overwrite: (e.target.value || undefined) as OverwritePolicy | undefined })}
          >
            <option value="">{configuredLabel ? t("as-in-settings-value", { value: configuredLabel }) : t("encoding-as-settings")}</option>
            {POLICIES.map((p) => (
              <option key={p} value={p}>
                {policyLabel(p)}
              </option>
            ))}
          </Select>
        </Field>
        <Field label={t("slot-password")} htmlFor="password" hint={t("extract-password-hint")}>
          <Input id="password" type="password" value={form.password} onChange={(e) => set({ password: e.target.value })} autoComplete="off" />
        </Field>
        <Field label={t("extract-strip")} htmlFor="strip" hint={t("extract-strip-hint")}>
          <Input
            id="strip"
            type="number"
            min={0}
            className="w-24"
            value={form.strip}
            onChange={(e) => set({ strip: Math.max(0, Number.parseInt(e.target.value, 10) || 0) })}
          />
        </Field>
        <Field label={t("settings-links")}>
          <div className="pt-1">
            <Checkbox checked={form.links ?? configured?.links ?? false} onChange={(links) => set({ links })} label={t("extract-links")} />
          </div>
        </Field>
        {planError !== undefined && (
          <div className="flex flex-col items-start gap-2">
            <p className="selectable text-danger">{showError(planError)}</p>
          </div>
        )}
        {plan && (
          <div className="rounded-[5px] border border-rule">
            <p className="border-b border-rule px-2 py-1 text-muted">{plan.length === 0 ? t("extract-plan-empty") : t("extract-plan", { count: plan.length })}</p>
            <ul className="selectable max-h-40 overflow-auto px-2 py-1 font-mono text-[12px]">
              {plan.slice(0, 500).map((p, i) => (
                <li key={i} className={p.skip ? "truncate text-muted" : "truncate"} title={p.skip ?? undefined}>
                  {p.skip ? t("extract-plan-skipped", { path: p.to ?? p.path, why: p.skip }) : (p.to ?? p.path)}
                </li>
              ))}
            </ul>
          </div>
        )}
      </div>
    </Dialog>
  );
}
