// The folder each archive was last updated from (docs/M15.md §2), and the folder inside it, so
// "Update from folder…" offers them again. Kept in the page's local storage, as the panes'
// sizes are: a convenience of this window, not a setting for config.toml.

const KEY = "beezip.update-from";
/** The archives remembered; the oldest go first. */
export const REMEMBERED = 50;

export type UpdateFrom = {
  /** The folder on disk. */
  folder: string;
  /** The folder inside the archive it went into; `""` is the top. */
  dir: string;
};

/** An archive's path as the store keys it: case and separators aside, as tabs compare them. */
function keyOf(archive: string): string {
  return archive.replace(/\//g, "\\").toLowerCase();
}

function load(): Record<string, UpdateFrom> {
  try {
    const saved: unknown = JSON.parse(localStorage.getItem(KEY) ?? "null");
    if (!saved || typeof saved !== "object") return {};
    const out: Record<string, UpdateFrom> = {};
    for (const [k, v] of Object.entries(saved as Record<string, unknown>)) {
      const f = v as Partial<UpdateFrom> | null;
      if (f && typeof f.folder === "string" && typeof f.dir === "string") out[k] = { folder: f.folder, dir: f.dir };
    }
    return out;
  } catch {
    // Storage blocked or the value damaged: nothing remembered.
    return {};
  }
}

/** What `archive` was last updated from, if this window remembers. */
export function lastUpdateFrom(archive: string): UpdateFrom | undefined {
  return load()[keyOf(archive)];
}

/** Remembers that `archive` was updated from `from`, as the latest of at most `REMEMBERED`. */
export function rememberUpdateFrom(archive: string, from: UpdateFrom) {
  const all = load();
  const key = keyOf(archive);
  delete all[key];
  all[key] = from;
  const keys = Object.keys(all);
  for (const old of keys.slice(0, Math.max(0, keys.length - REMEMBERED))) delete all[old];
  try {
    localStorage.setItem(KEY, JSON.stringify(all));
  } catch {
    // Not kept: the next update asks for the folder again.
  }
}
