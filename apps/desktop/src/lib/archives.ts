// The open archives, one tab each (docs/M3.md §5.2). A password typed for an archive is kept
// here, in memory only, and passed to later calls on it, as is the name encoding chosen for it
// (docs/M5.md §8.4). Rust keeps an encrypted .bhive unlocked for the main window's jobs, however
// it was opened (a password, a recovery key, a key or device); closing its tab locks it again
// (docs/M14.md §8). A tab can show an earlier version of a .bhive, read-only (docs/M15.md §5).
import { create } from "zustand";
import type { ArchiveInfoOutput, EntryInfo, NameEncoding, SortKey } from "../gen/commands";
import { lock } from "./engine";
import { baseName } from "./format";

export type Tab = {
  id: string;
  path: string;
  name: string;
  /** The folder shown, normalised; `""` is the root. */
  dir: string;
  sort?: SortKey;
  reverse: boolean;
  password?: string;
  /** How its names are read; unset, the settings' default. */
  encoding?: NameEncoding;
  info?: ArchiveInfoOutput;
  /** Selected rows, by index in the current listing. */
  selected: number[];
  /** Every row is selected (Ctrl+A), however many there are. */
  all: boolean;
  /** The row Shift extends from, and the one the keyboard is on. */
  anchor?: number;
  focus?: number;
  /** The entry the preview pane shows. */
  preview?: EntryInfo;
  /** The person agreed to decode a solid block for previews. */
  solidOk: boolean;
  /** Bumped to list again (after a password, Retry, or an edit). */
  version: number;
  /** Paths to select once the listing after an edit arrives (docs/M5.md §8.1). */
  reselect?: string[];
  /** The row being renamed in place, while its name is a field. */
  renaming?: Renaming;
  /** An earlier version of a .bhive, numbered from 1, which the tab shows read-only
   * (docs/M15.md §5); unset, the archive as it is now. */
  atVersion?: number;
};

export type Renaming = {
  index: number;
  /** The entry's path, which the rename starts from. */
  path: string;
  /** The rename is running. */
  busy: boolean;
  /** Why the last try failed. */
  error?: string;
};

type ArchivesState = {
  tabs: Tab[];
  active?: string;
  /** The tab on `path` (on its earlier `version`, if given), opened if there's none. A new tab
   * starts with `from`'s password and name encoding: another tab's on the same file. */
  open: (path: string, version?: number, from?: Pick<Tab, "password" | "encoding">) => string;
  close: (id: string) => void;
  activate: (id: string) => void;
  update: (id: string, patch: Partial<Tab> | ((t: Tab) => Partial<Tab>)) => void;
  setDir: (id: string, dir: string) => void;
  setSort: (id: string, key: SortKey) => void;
  /** Reads the tab's names another way: it lists again from the top. */
  setEncoding: (id: string, encoding: NameEncoding | undefined) => void;
};

let nextTab = 1;

const sameFile = (a: string, b: string) => a.replace(/\//g, "\\").toLowerCase() === b.replace(/\//g, "\\").toLowerCase();

export const useArchives = create<ArchivesState>((set, get) => ({
  tabs: [],

  open(path, version, from) {
    const existing = get().tabs.find((t) => sameFile(t.path, path) && t.atVersion === version);
    if (existing) {
      set({ active: existing.id });
      return existing.id;
    }
    const tab: Tab = {
      id: `tab-${nextTab++}`,
      path,
      name: version === undefined ? baseName(path) : versionName(path, version),
      ...(version === undefined ? {} : { atVersion: version }),
      ...(from?.password ? { password: from.password } : {}),
      ...(from?.encoding ? { encoding: from.encoding } : {}),
      dir: "",
      reverse: false,
      selected: [],
      all: false,
      solidOk: false,
      version: 0,
    };
    set((s) => ({ tabs: [...s.tabs, tab], active: tab.id }));
    return tab.id;
  },

  close(id) {
    const closing = get().tabs.find((t) => t.id === id);
    set((s) => {
      const i = s.tabs.findIndex((t) => t.id === id);
      const tabs = s.tabs.filter((t) => t.id !== id);
      const active = s.active === id ? (tabs[Math.min(i, tabs.length - 1)]?.id ?? undefined) : s.active;
      return { tabs, active };
    });
    // Locked again, unless another tab shows the same file. A failure leaves nothing to do:
    // the app is closing, which forgets it anyway.
    if (closing && !get().tabs.some((t) => sameFile(t.path, closing.path))) lock(closing.path).catch(() => {});
  },

  activate(id) {
    set({ active: id });
  },

  update(id, patch) {
    set((s) => ({
      tabs: s.tabs.map((t) => (t.id === id ? { ...t, ...(typeof patch === "function" ? patch(t) : patch) } : t)),
    }));
  },

  setDir(id, dir) {
    get().update(id, { dir, selected: [], all: false, anchor: undefined, focus: undefined, preview: undefined, renaming: undefined });
  },

  setSort(id, key) {
    get().update(id, (t) => ({
      sort: key,
      reverse: t.sort === key ? !t.reverse : false,
      selected: [],
      all: false,
      anchor: undefined,
      focus: undefined,
      renaming: undefined,
    }));
  },

  setEncoding(id, encoding) {
    // Folder names change with the encoding, so the folder shown may no longer exist.
    get().update(id, (t) => ({
      encoding,
      dir: "",
      selected: [],
      all: false,
      anchor: undefined,
      focus: undefined,
      preview: undefined,
      info: undefined,
      renaming: undefined,
      version: t.version + 1,
    }));
  },
}));

/** What every command on a tab's archive passes: its password and name encoding, if set. Read
 * from the store when called, so a password typed since still applies. */
export function archiveArgs(tab: Pick<Tab, "id">): { password?: string; name_encoding?: NameEncoding } {
  const t = useArchives.getState().tabs.find((x) => x.id === tab.id);
  return {
    ...(t?.password ? { password: t.password } : {}),
    ...(t?.encoding ? { name_encoding: t.encoding } : {}),
  };
}

/** `version` for the commands that read a .bhive's earlier versions (`archive.list`, `info`,
 * `extract`, `test` and `verify`), when the tab shows one. `entry.read`, `entry.open` and
 * `archive.convert` don't take it: an earlier version's tab doesn't preview, open files or
 * convert, rather than show the current version's. */
export function versionArgs(tab: Pick<Tab, "atVersion">): { version?: number } {
  return tab.atVersion === undefined ? {} : { version: tab.atVersion };
}

/** Why an earlier version's files don't open or preview: `entry.open` and `entry.read` read the
 * current one. */
export const NOT_IN_EARLIER = "Files from an earlier version don't open or preview yet: extract them to see them.";

/** Why an earlier version can't be converted: `archive.convert` reads the current one. */
export const NO_CONVERT_EARLIER = "An earlier version can't be converted yet: extract it, or convert the current version.";

/** A tab's name for an earlier version: "a.bhive (version 3)". */
export function versionName(path: string, version: number): string {
  return `${baseName(path)} (version ${version})`;
}

/** Only the way in kept for the tab, for the commands that take no name encoding:
 * `archive.protection`, `archive.protect` and `archive.sign` (docs/M14.md §8, §11). */
export function keptWayIn(tab: Pick<Tab, "id">): { password?: string } {
  const { password } = archiveArgs(tab);
  return password ? { password } : {};
}

export function activeTab(s: Pick<ArchivesState, "tabs" | "active">): Tab | undefined {
  return s.tabs.find((t) => t.id === s.active);
}
