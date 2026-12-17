// A .bhive's recovery data in the app (docs/M17.md §5, docs/bhive.md §14): the amounts offered,
// what the info and a test say of it, the damage a tab knows of, and Repair's arguments. The
// amount chosen last in New archive is kept in the page's local storage, as the panes' sizes
// are; `[bhive] recovery_data` in config.toml is the default until one is chosen.
import { useEffect, useState } from "react";
import type { ArchiveRepairInput, ArchiveRepairOutput, CmdError, Config, MendOutput, RecoveryDataCheck, RecoveryDataInfo } from "../gen/commands";
import { keptWayIn, type Tab, useArchives } from "./archives";
import { baseName, describeError, formatSize, samePath } from "./format";
import { t } from "./i18n";
import { loadSettings } from "./settings";
import { useUi } from "./ui";

/** What the app offers, smallest first (docs/M17.md decision 2). */
export const AMOUNTS = ["1%", "3%", "5%", "10%"] as const;

/** The amount suggested beside the others. */
export const SUGGESTED = "3%";

/** The choices for a new archive: Off and the amounts, with `extra` (a size or percentage from
 * config.toml that isn't among them) as it is. */
export function amountOptions(extra?: string | null): { id: string; label: string }[] {
  const ids = ["off", ...AMOUNTS, ...(extra && extra !== "off" && !(AMOUNTS as readonly string[]).includes(extra) ? [extra] : [])];
  return ids.map((id) => ({ id, label: amountLabel(id) }));
}

/** "Off", "3% (suggested)", "50MiB". */
export function amountLabel(id: string): string {
  if (id === "off") return t("recovery-amount-off");
  return id === SUGGESTED ? t("recovery-amount-suggested", { amount: id }) : id;
}

/** "mends up to 128 damaged places, or 31.2 MiB in a row": what the part that mends least
 * mends, so every part mends at least that. */
export function mendsLine(r: RecoveryDataInfo): string {
  const values = { places: r.places, run: formatSize(r.run), parts: r.parts };
  return r.parts > 1 ? t("recovery-mends-each-part", values) : t("recovery-mends", values);
}

/** "3% · mends up to 128 damaged places, or 31.2 MiB in a row": what it was written with (its
 * size, when that was a size), and what it mends. */
export function recoveryLine(r: RecoveryDataInfo): string {
  return t("recovery-line", { amount: r.amount ?? formatSize(r.bytes), mends: mendsLine(r) });
}

/** What no recovery data covers: an edit by a BeeZip without it. */
export function uncoveredLine(r: RecoveryDataInfo): string | undefined {
  if (r.uncovered <= 0) return undefined;
  return t("recovery-uncovered", { size: formatSize(r.uncovered) });
}

/** What a test found against the recovery data, as `beezip test` says it: "Damaged in 2 places
 * (480 KiB); the recovery data can mend it.", or that it's more than it mends. */
export function damageLine(c: RecoveryDataCheck): string {
  if (!c.damaged) return t("recovery-no-damage");
  const where = c.bytes === 0 ? t("recovery-damaged-own", { count: c.blocks }) : t("recovery-damaged", { count: c.blocks, size: formatSize(c.bytes) });
  if (c.mendable) return t("recovery-damage-mendable", { where });
  return t("recovery-damage-too-much", { where, places: c.info.places, run: formatSize(c.info.run) });
}

/** An error's `details`, when they're an object. */
function detailsOf(err: unknown): Record<string, unknown> | undefined {
  const details = (err as Partial<CmdError> | undefined)?.details;
  return details && typeof details === "object" && !Array.isArray(details) ? (details as Record<string, unknown>) : undefined;
}

/** What a `Corrupt` error from a test or a repair says the recovery data found, in its details
 * (`recovery_data`): they read the whole file against it. */
export function recoveryCheckOf(err: unknown): RecoveryDataCheck | undefined {
  const check = detailsOf(err)?.recovery_data;
  if (!check || typeof check !== "object" || typeof (check as RecoveryDataCheck).damaged !== "boolean") return undefined;
  return check as RecoveryDataCheck;
}

/** The recovery data a `Corrupt` error from any other command on a .bhive says it has
 * (`recovery_data_info`): found from the blocks' heads alone, so it may mend the damage. */
export function recoveryInfoOf(err: unknown): RecoveryDataInfo | undefined {
  const info = detailsOf(err)?.recovery_data_info;
  if (!info || typeof info !== "object" || typeof (info as RecoveryDataInfo).places !== "number") return undefined;
  return info as RecoveryDataInfo;
}

/** An error's message without what the engine adds of the recovery data, which the app says
 * itself, with Repair… for `beezip repair`: "The archive has recovery data, which may mend
 * it: …" on most commands' errors, and a test's or a repair's verdict. */
export function withoutRepairHint(message: string): string {
  return message.replace(
    /\.? (?:The archive has recovery data, which may mend it: [\s\S]*|It is damaged in [\s\S]*|Its recovery data finds no damage in what it covers, so it can't mend this)$/,
    "",
  );
}

/** The error as the app shows it beside its own Repair…: without that pointer, in its message
 * and its phrase (`error-recovery-…`, whose `$error` is what the error said before). */
export function withoutHint(err: unknown): unknown {
  const e = err as Partial<CmdError> | undefined;
  if (!e || typeof e !== "object" || typeof e.message !== "string") return err;
  const message = withoutRepairHint(e.message);
  if (!e.text?.id.startsWith("error-recovery-")) return { ...e, message };
  const before = e.text.args.error;
  return { ...e, message, text: typeof before === "object" ? before : undefined };
}

/** A .bhive that doesn't open as it is, but lists what is left of it opened with `recover`
 * (`details.param`): its index is missing or damaged, as when a download was cut short. */
export function opensWithRecover(err: unknown): boolean {
  return detailsOf(err)?.param === "recover";
}

/** An error that says the archive's bytes are damaged: a checksum that fails, or a read that
 * fails (a sector that won't read is damage, docs/M17.md decision 8). */
export function isDamage(err: unknown): boolean {
  const { code } = describeError(err);
  return code === "Corrupt" || code === "Io";
}

/** Damage a tab knows of, for the line at its top (features/recovery/DamageLine.tsx). */
export type Damage = {
  /** What a test found against the recovery data; unset when an extraction failed and nothing
   * has checked it yet. */
  check?: RecoveryDataCheck;
  /** The failure's message: the damaged entries a test or an extraction met. */
  message?: string;
};

/** Notes what a failed test, extraction or repair says of the tab's archive: what the recovery
 * data found, when the error carries it, or that a .bhive with recovery data (the error's, or
 * its info's) may be damaged. Returns whether it noted anything. */
export function noteDamage(tab: Pick<Tab, "id" | "path" | "info">, err: unknown): boolean {
  const check = recoveryCheckOf(err);
  const message = withoutRepairHint(describeError(err).message);
  if (check && (check.damaged || isDamage(err))) {
    useArchives.getState().update(tab.id, { damage: { check, message } });
    return true;
  }
  const has = recoveryInfoOf(err) ?? (tab.info?.format === "bhive" ? tab.info.recovery_data : undefined);
  if (!check && isDamage(err) && has) {
    useArchives.getState().update(tab.id, { damage: { message } });
    return true;
  }
  return false;
}

/** Forgets the damage the tabs on `path` knew of: a test found none, or it was mended in place. */
export function clearDamage(path: string) {
  for (const t of useArchives.getState().tabs) if (t.damage && samePath(t.path, path)) useArchives.getState().update(t.id, { damage: undefined });
}

/** Where Repair writes the mended archive when nothing else is chosen: beside it, as
 * "name (repaired).bhive", which the engine picks too. */
export function repairedPath(path: string): string {
  const m = /\.bhive$/i.exec(path);
  const dot = path.lastIndexOf(".");
  const sep = Math.max(path.lastIndexOf("\\"), path.lastIndexOf("/"));
  const cut = m ? m.index : dot > sep + 1 ? dot : path.length;
  return `${path.slice(0, cut)} (repaired)${path.slice(cut)}`;
}

/** Repair, from the palette: an edit cut short, with no damage known, is cut back from the
 * info, which asks first (docs/M15.md §3); anything else goes to Repair's dialog, whose repair
 * mends first and then cuts back what an edit cut short left in the mended file. */
export function openRepair(tab: Pick<Tab, "id" | "info" | "damage">) {
  const ui = useUi.getState();
  const cutShort = tab.info?.history?.cut_short !== undefined;
  if (tab.info?.format !== "bhive" || (cutShort && !tab.damage)) ui.show({ kind: "info", tab: tab.id });
  else ui.show({ kind: "repair", tab: tab.id });
}

/** Where Repair writes: beside the archive, into a file chosen, or over it. */
export type RepairTo = { kind: "beside" } | { kind: "file"; path: string } | { kind: "in-place" };

/** `archive.repair`'s arguments for mending: the archive, with the tab's way in (an encrypted
 * one's versions are checked before an edit cut short is cut back), and where the mended
 * archive goes. */
export function mendArgs(tab: Pick<Tab, "id" | "path">, to: RepairTo): ArchiveRepairInput {
  return {
    archive: tab.path,
    ...keptWayIn(tab),
    ...(to.kind === "file" ? { to: to.path } : to.kind === "in-place" ? { in_place: true } : {}),
  };
}

/** What a mend rebuilt, as `beezip repair` says it: "2 damaged places (480 KiB)", and the
 * recovery data's own blocks. Empty when it rebuilt nothing. */
export function mendedText(m: MendOutput): string {
  const own = m.recovery_blocks;
  const ownText = t("repair-own-blocks", { count: own });
  if (m.blocks === 0) return own === 0 ? "" : ownText;
  const places = t("repair-places", { count: m.blocks, size: formatSize(m.bytes) });
  return own === 0 ? places : t("repair-places-and-own", { places, own: ownText });
}

/** What a repair did, in a line: mended, cut back (the mended file, when it was mended), or
 * nothing. */
export function repairSummary(o: ArchiveRepairOutput): string {
  const name = baseName(o.archive);
  const m = o.mended;
  const said: string[] = [];
  let repaired = name;
  if (m) {
    const rebuilt = mendedText(m);
    if (rebuilt) {
      said.push(samePath(m.out, o.archive) ? t("repair-mended-in-place", { name, rebuilt }) : t("repair-mended-into", { name, out: baseName(m.out), rebuilt }));
    } else if (m.unmendable_parts > 0) said.push(t("repair-couldnt-mend", { name }));
    if (m.unmendable_parts > 0) said.push(t("repair-unmendable-parts", { count: m.unmendable_parts }));
    repaired = baseName(m.out);
  }
  if (o.bytes_after !== o.bytes_before) {
    const values = { name: repaired, version: o.version, before: formatSize(o.bytes_before), after: formatSize(o.bytes_after) };
    said.push(said.length ? t("repair-then-cut-back", values) : t("repair-cut-back", values));
  }
  if (said.length) return said.reduce((first, second) => t("repair-join", { first, second }));
  return o.recovery_data ? t("repair-not-needed-checked", { name }) : t("repair-not-needed", { name });
}

/** `[bhive] recovery_data` from the settings: what a new .bhive gets when nothing is chosen,
 * `"off"` unless it's set; `undefined` until the settings are in. */
export function configuredRecoveryData(settings: Config | undefined): string | undefined {
  if (!settings) return undefined;
  return settings.bhive?.recovery_data?.trim() || "off";
}

/** `[bhive] recovery_data`, read once the settings are in. */
export function useConfiguredRecoveryData(): string | undefined {
  const [value, setValue] = useState<string>();
  useEffect(() => {
    let live = true;
    loadSettings().then(
      (s) => live && setValue(configuredRecoveryData(s.settings)),
      () => {},
    );
    return () => {
      live = false;
    };
  }, []);
  return value;
}

const KEY = "beezip.recovery-data";

/** The amount chosen last for a new .bhive, if this window remembers one. */
export function lastRecoveryData(): string | undefined {
  try {
    const v = localStorage.getItem(KEY);
    return v && v.trim() ? v : undefined;
  } catch {
    // Storage blocked: nothing remembered.
    return undefined;
  }
}

/** Remembers the amount chosen for a new .bhive, which New archive starts at next time. */
export function rememberRecoveryData(value: string) {
  try {
    localStorage.setItem(KEY, value);
  } catch {
    // Not kept: New archive starts at the default again.
  }
}
