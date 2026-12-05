// `formats.list`, fetched once: the Open dialog's filter, the create dialog's choices and the
// About page all read it.
import { open as pickFiles } from "@tauri-apps/plugin-dialog";
import { useEffect, useState } from "react";
import type { FormatsListOutput, LevelRange } from "../gen/commands";
import { run } from "./engine";
import { t } from "./i18n";

let cached: Promise<FormatsListOutput> | undefined;

export function loadFormats(): Promise<FormatsListOutput> {
  cached ??= run("formats.list", {}).catch((e) => {
    cached = undefined;
    throw e;
  });
  return cached;
}

export function useFormats(): FormatsListOutput | undefined {
  const [formats, setFormats] = useState<FormatsListOutput>();
  useEffect(() => {
    let live = true;
    loadFormats().then(
      (f) => live && setFormats(f),
      () => {},
    );
    return () => {
      live = false;
    };
  }, []);
  return formats;
}

/** Every extension BeeZip reads, for the Open dialog: `zip`, `7z`, `rar`, `tgz`, `001`… */
export function readableExtensions(f: FormatsListOutput): string[] {
  const all = new Set<string>(["001"]);
  for (const format of f.formats) if (format.caps.list) for (const e of format.extensions) all.add(e.replace(/^\./, ""));
  for (const codec of f.codecs) for (const e of codec.extensions) all.add(e.replace(/^\./, ""));
  return [...all].sort();
}

/** Asks for archives with the Open dialog, filtered to what BeeZip reads; none when it's
 * cancelled. */
export async function pickArchives(title: string): Promise<string[]> {
  let extensions = ["zip", "bhive", "7z", "rar", "tar", "gz", "tgz", "zst", "xz", "bz2", "001"];
  try {
    extensions = readableExtensions(await loadFormats());
  } catch {
    // The short list above will do.
  }
  const picked = await pickFiles({
    multiple: true,
    title,
    filters: [
      { name: t("filter-archives"), extensions },
      { name: t("filter-all-files"), extensions: ["*"] },
    ],
  });
  return picked === null ? [] : Array.isArray(picked) ? picked : [picked];
}

/** The codec a `tar.*` or `cpio.*` format compresses with: `tar.zst` → zstd's entry, `tar.Z` →
 * compress's (extensions are listed in lower case). */
export function codecOfTar(f: FormatsListOutput, format: string) {
  const m = /^(?:tar|cpio)\.(.+)$/.exec(format);
  if (!m) return undefined;
  const ext = m[1].toLowerCase();
  return f.codecs.find((c) => c.extensions.some((e) => e.replace(/^\./, "") === ext));
}

/** The methods a format takes, and the level range of each. */
export function methodsOf(f: FormatsListOutput, format: string): { id: string; levels: LevelRange | null }[] {
  return f.formats.find((x) => x.id === format)?.methods ?? [];
}
