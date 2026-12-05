// The app that opens archives (pre-1.0 item 9): the welcome screen asks once whether it should
// be BeeZip, and Settings shows which app opens each type now. Whether the card was answered is
// kept in the page's local storage, which updates keep, as the panes' sizes are: the window's
// state, not a setting for config.toml.
import type { AssociationsStatusOutput, TypeOpener } from "../gen/commands";
import { run } from "./engine";
import { phrase, sentences, t } from "./i18n";
import { toastError, useToasts } from "./toasts";

const KEY = "beezip.default-app-asked";

/** Whether the card was answered or closed. With storage blocked it counts as answered, so the card never nags. */
export function defaultAppAsked(): boolean {
  try {
    return localStorage.getItem(KEY) !== null;
  } catch {
    return true;
  }
}

/** Remembers, for good, that the card was answered or closed. */
export function rememberDefaultAppAsked() {
  try {
    localStorage.setItem(KEY, "1");
  } catch {
    // Not kept: the card asks again at the next start.
  }
}

/** Whether the card has something to ask: this copy offers, and some type doesn't open with BeeZip (or the system doesn't say). */
export function worthAsking(s: AssociationsStatusOutput): boolean {
  return s.offer && (s.types.length === 0 || s.types.some((t) => t.opener !== "beezip"));
}

/** What choosing BeeZip does here, for the card and Settings. Windows has no one-click default for archives: you pick BeeZip for each type. */
export function chooseLine(platform: string, s: AssociationsStatusOutput): string {
  if (platform === "windows") {
    return s.page?.includes("?registered") ? t("default-app-windows-page") : t("default-app-windows-settings");
  }
  return platform === "macos" ? t("default-app-macos") : t("default-app-other");
}

/** "Choose BeeZip…": BeeZip's page in Windows' Settings, or macOS or Linux asked. A failure, or a type the system refused, shows in a toast. */
export async function chooseBeeZip(): Promise<void> {
  try {
    const out = await run("associations.choose", {});
    if (out.problems.length > 0) useToasts.getState().push({ tone: "error", title: t("default-app-choosing"), body: sentences(out.problems) });
  } catch (e) {
    toastError(e, t("default-app-choosing"));
  }
}

export type OpenerGroups = {
  /** `.ext` for each type this copy opens. */
  beezip: string[];
  /** Each type Windows asks about, or that no app opens. */
  asks: string[];
  /** Each other app with its types, the app with the most first. */
  others: { app: string; exts: string[] }[];
};

/** The types by what opens them. */
export function groupTypes(types: TypeOpener[]): OpenerGroups {
  const groups: OpenerGroups = { beezip: [], asks: [], others: [] };
  for (const type of types) {
    const ext = `.${type.ext}`;
    if (type.opener === "beezip") groups.beezip.push(ext);
    else if (type.opener === "asks") groups.asks.push(ext);
    else {
      // A name BeeZip gave it (another copy of BeeZip) in the language shown; the system's as it is.
      const app = type.app_text ? phrase(type.app_text) : (type.app ?? t("default-app-another"));
      const other = groups.others.find((o) => o.app === app);
      if (other) other.exts.push(ext);
      else groups.others.push({ app, exts: [ext] });
    }
  }
  groups.others.sort((a, b) => b.exts.length - a.exts.length || a.app.localeCompare(b.app));
  return groups;
}
