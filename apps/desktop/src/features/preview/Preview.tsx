// The preview pane, through `entry.read` (docs/M3.md §5.3): text (the first 64 KiB, then
// more), hex, or an image up to 16 MiB. The type comes from the extension, then the bytes. Its
// details show a .bhive file's SHA-256, from the listing, to compare with a published one
// without extracting it (docs/M15.md §4).
import { Check, Copy, FileQuestion } from "lucide-react";
import { useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import type { CmdError, EntryInfo } from "../../gen/commands";
import { archiveArgs, type Tab, useArchives, versionArgs } from "../../lib/archives";
import {
  base64ToBytes,
  baseName,
  describeError,
  formatSize,
  formatTime,
  imageMime,
  looksLikeText,
  previewKind,
  showError,
  sniffImage,
} from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { toastInfo } from "../../lib/toasts";

export const TEXT_CHUNK = 64 * 1024;
export const IMAGE_MAX = 16 * 1024 * 1024;

type Shown =
  | { kind: "loading" }
  | { kind: "text"; text: string; next?: number; lossy: boolean }
  | { kind: "hex"; bytes: Uint8Array; more: boolean }
  | { kind: "image"; src: string }
  | { kind: "too-big" }
  | { kind: "error"; error: CmdError };

/** Rows of `width` bytes: offset, hex, and the printable characters. Eight fit the pane. */
export function hexLines(bytes: Uint8Array, start = 0, width = 8): string {
  const lines: string[] = [];
  for (let i = 0; i < bytes.length; i += width) {
    const chunk = bytes.subarray(i, i + width);
    const hex = Array.from(chunk, (b) => b.toString(16).padStart(2, "0")).join(" ");
    const ascii = Array.from(chunk, (b) => (b >= 0x20 && b < 0x7f ? String.fromCharCode(b) : ".")).join("");
    lines.push(`${(start + i).toString(16).padStart(8, "0")}  ${hex.padEnd(width * 3 - 1)}  ${ascii}`);
  }
  return lines.join("\n");
}

function read(tab: Tab, entry: EntryInfo, args: { offset?: number; max_bytes: number; encoding: "text" | "hex" | "base64" }) {
  return useJobs.getState().track(
    "entry.read",
    { archive: tab.path, index: entry.id ?? undefined, ...args, ...archiveArgs(tab), ...versionArgs(tab) },
    { title: t("job-reading", { name: baseName(entry.path) }), quiet: true, tab: tab.id },
  );
}

function Body({ tab, entry }: { tab: Tab; entry: EntryInfo }) {
  const t = useT();
  const [shown, setShown] = useState<Shown>({ kind: "loading" });

  useEffect(() => {
    let live = true;
    const show = (s: Shown) => live && setShown(s);
    setShown({ kind: "loading" });
    const kind = previewKind(entry.path);
    const fail = (error: CmdError) => show({ kind: "error", error });
    if (kind === "image") {
      if ((entry.size ?? 0) > IMAGE_MAX) {
        show({ kind: "too-big" });
      } else {
        read(tab, entry, { max_bytes: IMAGE_MAX, encoding: "base64" }).then(
          (out) => show({ kind: "image", src: `data:${imageMime(entry.path)};base64,${out.data}` }),
          fail,
        );
      }
    } else if (kind === "text") {
      read(tab, entry, { max_bytes: TEXT_CHUNK, encoding: "text" }).then(
        (out) => show({ kind: "text", text: out.data, lossy: out.lossy, next: out.eof ? undefined : out.offset + out.bytes_read }),
        fail,
      );
    } else {
      // Unknown extension: one read, then decide from the bytes.
      read(tab, entry, { max_bytes: TEXT_CHUNK, encoding: "base64" }).then((out) => {
        const bytes = base64ToBytes(out.data);
        const mime = sniffImage(bytes);
        if (mime && out.eof) {
          show({ kind: "image", src: `data:${mime};base64,${out.data}` });
        } else if (mime && (entry.size ?? 0) <= IMAGE_MAX) {
          read(tab, entry, { max_bytes: IMAGE_MAX, encoding: "base64" }).then(
            (full) => show({ kind: "image", src: `data:${mime};base64,${full.data}` }),
            fail,
          );
        } else if (bytes.length > 0 && looksLikeText(bytes)) {
          const text = new TextDecoder().decode(bytes);
          show({ kind: "text", text, lossy: false, next: out.eof ? undefined : out.bytes_read });
        } else {
          show({ kind: "hex", bytes, more: !out.eof });
        }
      }, fail);
    }
    return () => {
      live = false;
    };
  }, [tab.id, tab.path, entry]);

  const more = (offset: number) => {
    read(tab, entry, { offset, max_bytes: TEXT_CHUNK, encoding: "text" }).then(
      (out) =>
        setShown((s) =>
          s.kind === "text"
            ? { kind: "text", text: s.text + out.data, lossy: s.lossy || out.lossy, next: out.eof ? undefined : out.offset + out.bytes_read }
            : s,
        ),
      (error: CmdError) => setShown({ kind: "error", error }),
    );
  };

  switch (shown.kind) {
    case "loading":
      return <p className="p-3 text-muted">{t("who-reading")}</p>;
    case "too-big":
      return <p className="p-3 text-muted">{t("preview-too-big")}</p>;
    case "error":
      return describeError(shown.error).code === "Cancelled" ? (
        <p className="p-3 text-muted">{t("preview-cancelled")}</p>
      ) : (
        <div className="flex flex-col items-start gap-2 p-3">
          <p className="selectable text-danger">{showError(shown.error)}</p>
        </div>
      );
    case "image":
      return (
        <div className="flex min-h-0 flex-1 items-center justify-center overflow-auto bg-sunken p-3">
          <img src={shown.src} alt={baseName(entry.path)} className="max-h-full max-w-full object-contain" />
        </div>
      );
    case "hex":
      return (
        <div className="min-h-0 flex-1 overflow-auto">
          <pre className="selectable p-3 font-mono text-[11px] leading-[1.5]">{hexLines(shown.bytes)}</pre>
          {shown.more && <p className="px-3 pb-3 text-muted">{t("preview-first-64k")}</p>}
        </div>
      );
    case "text":
      return (
        <div className="min-h-0 flex-1 overflow-auto">
          <pre className="selectable p-3 font-mono text-[12px] leading-[1.55] break-words whitespace-pre-wrap">{shown.text}</pre>
          {shown.lossy && <p className="px-3 text-muted">{t("preview-lossy")}</p>}
          {shown.next !== undefined && (
            <div className="px-3 pb-3">
              <Button size="sm" onClick={() => more(shown.next as number)}>
                {t("preview-load-more")}
              </Button>
            </div>
          )}
        </div>
      );
  }
}

/** A file's SHA-256, with Copy: says "Copied" for a moment, or why it couldn't. */
export function Sha256({ hash }: { hash: string }) {
  const t = useT();
  const [copied, setCopied] = useState(false);
  const copy = async () => {
    try {
      await navigator.clipboard.writeText(hash);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // The clipboard refuses a window without focus; the hash can still be selected.
      toastInfo(t("job-no-clipboard"), t("preview-sha256-no-clipboard"));
    }
  };
  return (
    <div className="flex items-start gap-1 pt-1">
      <p className="min-w-0 flex-1 text-[12px]">
        <span className="text-muted">SHA-256 </span>
        <span className="selectable font-mono text-[11px] break-all" data-testid="sha256">
          {hash}
        </span>
      </p>
      <Button size="sm" variant="ghost" onClick={() => void copy()} aria-label={t("preview-copy-sha256")} title={t("preview-copy-sha256-hint")}>
        {copied ? <Check /> : <Copy />} {copied ? t("job-copied") : t("recovery-key-copy")}
      </Button>
    </div>
  );
}

export function Preview({ tab }: { tab: Tab }) {
  const t = useT();
  const update = useArchives((s) => s.update);
  const entry = tab.preview;
  if (!entry || entry.kind === "dir") {
    return (
      <div className="flex h-full flex-col items-center justify-center gap-2 p-6 text-center text-muted">
        <FileQuestion className="size-6" />
        <p>{t("preview-select")}</p>
      </div>
    );
  }
  const header = (
    <div className="border-b border-rule px-3 py-2">
      <p className="truncate font-semibold" title={entry.path}>
        {baseName(entry.path)}
      </p>
      <p className="tabular text-[12px] text-muted">
        {[formatSize(entry.size), entry.method, formatTime(entry.modified)].filter(Boolean).join(", ")}
      </p>
      {entry.sha256 && <Sha256 hash={entry.sha256} />}
    </div>
  );
  const solid = tab.info?.solid && tab.info.format !== "stream";
  return (
    <div className="flex h-full min-h-0 flex-col">
      {header}
      {solid && !tab.solidOk ? (
        <div className="flex flex-col gap-3 p-3">
          <p className="text-muted">{t("preview-solid")}</p>
          <div>
            <Button size="sm" onClick={() => update(tab.id, { solidOk: true })}>
              {t("preview-files")}
            </Button>
          </div>
        </div>
      ) : (
        <Body tab={tab} entry={entry} />
      )}
    </div>
  );
}
