// The settings page (docs/M4.md §7.4): config.toml's settings, each saved as it changes,
// Explorer's menu, updates (docs/M6.md §8.2), your keys (docs/M14.md §6), and which app opens
// archives (pre-1.0 item 9). Off Windows it leaves out Explorer's menu and its job windows, and
// on Linux the downloaded mark, which nothing there sets (§8.3).
import { openPath, revealItemInDir } from "@tauri-apps/plugin-opener";
import { FileCog, FolderOpen } from "lucide-react";
import { useCallback, useEffect, useRef, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import type { CodecName, FormatsListOutput, LevelRange, MarkOfTheWeb, OverwritePolicy, SettingsGetOutput } from "../../gen/commands";
import { NAME_ENCODINGS } from "../../lib/encodings";
import { useFormats } from "../../lib/formats";
import { amountOptions, configuredRecoveryData } from "../../lib/recovery";
import { chooseTheme, errorMessage, loadSettings, saveSettings, THEMES, useTheme } from "../../lib/settings";
import { startup } from "../../lib/startup";
import { toastError } from "../../lib/toasts";
import { ExplorerSettings } from "./ExplorerSettings";
import { EDIT_OVERWRITE } from "../edit/AddDialog";
import { DefaultAppSettings } from "./DefaultAppSettings";
import { CheckSetting, ChoiceSetting, LevelSetting, NumberSetting, PathsSetting, Section, Segmented, Setting } from "./fields";
import { KeysSettings } from "./KeysSettings";

const OVERWRITE: { id: OverwritePolicy; label: string }[] = [
  { id: "ask", label: "Ask" },
  { id: "always", label: "Replace it" },
  { id: "newer", label: "Replace it if the archive's copy is newer" },
  { id: "rename", label: "Keep both, renaming the new one" },
  { id: "never", label: "Keep the existing file" },
];

/** The downloaded mark's setting, as each platform calls its mark (docs/M6.md §8.3); Linux has none. */
function motw(platform: string): { hint: string; options: { id: MarkOfTheWeb; label: string }[] } | null {
  if (platform === "linux") return null;
  const mac = platform === "macos";
  return {
    hint: mac
      ? "macOS checks an app marked as downloaded from the internet before it first opens."
      : "Windows warns before opening files marked as downloaded from the internet.",
    options: [
      { id: "all", label: mac ? "Keep it on the extracted files, as Archive Utility does" : "Keep it on the extracted files, as Explorer does" },
      { id: "none", label: "Leave it off" },
    ],
  };
}

/** A name `[levels]` takes, and everything it sets the level of. */
export type LevelTarget = {
  name: string;
  /** The levels everything it applies to takes: zip's deflate starts at 1, raw deflate at 0. */
  range: { min: number; max: number };
  /** Its own default: the codec's, else the first format's. */
  own: number;
  /** "For .zst, .tar.zst and .cpio.zst files, and zip and SquashFS archives." */
  applies: string;
  /** The formats whose own default isn't `own`: "SquashFS's default is 15." */
  others: string | null;
  /** The levels' names, lowest first, when they have them: a .bhive's `none` … `max`. */
  names?: string[];
};

/** How the levels name a format that has methods. */
const ARCHIVE_NAMES: Record<string, string> = { zip: "zip", "7z": "7z", squashfs: "SquashFS", bhive: ".bhive" };

/** "a", "a and b", "a, b and c". */
function list(items: string[]): string {
  return items.length < 2 ? (items[0] ?? "") : `${items.slice(0, -1).join(", ")} and ${items[items.length - 1]}`;
}

/** Every codec and method with levels, once by the name `[levels]` takes, with what it applies to. */
export function levelTargets(f: FormatsListOutput): LevelTarget[] {
  type Uses = { codec?: { files: string[]; name: string; levels: LevelRange }; archives: { name: string; levels: LevelRange }[]; names?: string[] };
  const all = new Map<string, Uses>();
  const uses = (name: string) => all.get(name) ?? all.set(name, { archives: [] }).get(name)!;
  for (const c of f.codecs) {
    if (!c.levels) continue;
    // A codec's own files (`.zst`), and the tars and cpios it compresses (`.tar.zst`).
    const ext = c.extensions[0];
    const files = ext ? [ext, ...["tar", "cpio"].filter((a) => f.create.includes(`${a}${ext}`)).map((a) => `.${a}${ext}`)] : [];
    uses(c.id).codec = { files, name: c.name, levels: c.levels };
  }
  for (const format of f.formats) {
    // A format with levels of its own, under its own name: `[levels] bhive`.
    if (format.levels) {
      const own = uses(format.id);
      own.archives.push({ name: ARCHIVE_NAMES[format.id] ?? format.name, levels: format.levels });
      if (format.level_names.length > 0) own.names = format.level_names;
    }
    for (const m of format.methods) if (m.levels) uses(m.id).archives.push({ name: ARCHIVE_NAMES[format.id] ?? format.name, levels: m.levels });
  }
  return [...all]
    .map(([name, { codec, archives, names }]) => {
      const ranges = [...(codec ? [codec.levels] : []), ...archives.map((a) => a.levels)];
      const own = codec?.levels.default ?? archives[0].levels.default;
      const parts = [
        ...(codec ? [codec.files.length > 0 ? `${list(codec.files)} files` : `${codec.name} streams`] : []),
        ...(archives.length > 0 ? [`${list(archives.map((a) => a.name))} archives`] : []),
      ];
      const others = archives
        .filter((a) => a.levels.default !== own)
        .map((a, i) => `${a.name}'s ${i === 0 ? "default " : ""}is ${a.levels.default}`);
      return {
        name,
        range: { min: Math.max(...ranges.map((r) => r.min)), max: Math.min(...ranges.map((r) => r.max)) },
        own,
        applies: `For ${parts.join(", and ")}.`,
        others: others.length > 0 ? `${others.join("; ")}.` : null,
        ...(names ? { names } : {}),
      };
    })
    .sort((a, b) => a.name.localeCompare(b.name));
}

function without(errors: Record<string, string>, key: string): Record<string, string> {
  const rest = { ...errors };
  delete rest[key];
  return rest;
}

export function SettingsDialog({ onClose }: { onClose: () => void }) {
  const [data, setData] = useState<SettingsGetOutput>();
  const [loadError, setLoadError] = useState<string>();
  const [errors, setErrors] = useState<Record<string, string>>({});
  const theme = useTheme((s) => s.theme);
  const formats = useFormats();
  const platform = startup().platform;
  const store = startup().store;
  const mark = motw(platform);
  // One save at a time, in order, so a slow answer can't overwrite a newer one.
  const queue = useRef(Promise.resolve());

  useEffect(() => {
    let live = true;
    loadSettings().then(
      (d) => live && setData(d),
      (e) => live && setLoadError(errorMessage(e)),
    );
    return () => {
      live = false;
    };
  }, []);

  const save = useCallback((key: string, value: unknown) => {
    queue.current = queue.current.then(async () => {
      try {
        setData(await saveSettings({ [key]: value }));
        setErrors((e) => without(e, key));
      } catch (e) {
        setErrors((x) => ({ ...x, [key]: errorMessage(e) }));
      }
    });
  }, []);

  const pickTheme = (t: (typeof THEMES)[number]["id"]) => {
    setErrors((e) => without(e, "desktop.theme"));
    chooseTheme(t).catch((e) => setErrors((x) => ({ ...x, "desktop.theme": errorMessage(e) })));
  };

  const s = data?.settings;
  const codecs = (formats?.codecs.map((c) => c.id) ?? [s?.stream.codec ?? "zstd"]) as CodecName[];
  const levels = formats ? levelTargets(formats) : [];
  // `[bhive] recovery_data`, when the engine has it (docs/M17.md §5).
  const recovery = configuredRecoveryData(s);
  const path = data?.path ?? undefined;

  return (
    <Dialog
      open
      onClose={onClose}
      title="Settings"
      description="Changes are saved as you make them."
      className="w-[46rem]"
      footer={
        <>
          <span className="selectable mr-auto min-w-0 flex-1 truncate text-[12px] text-muted" title={path}>
            {path}
            {data && !data.exists && " (created when you change a setting)"}
          </span>
          <Button size="sm" disabled={!path || !data?.exists} onClick={() => path && openPath(path).catch((e) => toastError(e, "Opening config.toml"))}>
            <FileCog /> Open config.toml
          </Button>
          <Button size="sm" disabled={!path || !data?.exists} onClick={() => path && revealItemInDir(path).catch((e) => toastError(e, "Showing config.toml"))}>
            <FolderOpen /> Show in folder
          </Button>
          <Button variant="primary" onClick={onClose}>
            Done
          </Button>
        </>
      }
    >
      {loadError && (
        <p role="alert" className="selectable pb-2 text-danger">
          Couldn't read the settings: {loadError}
        </p>
      )}
      {data?.error && (
        <p role="alert" className="selectable mb-1 rounded-[5px] border border-danger/40 px-3 py-2 text-[12px] text-danger">
          config.toml can't be used, so BeeZip uses the defaults until it's fixed. Changing a setting here fixes the file if it's still valid TOML.
          <br />
          {data.error}
        </p>
      )}
      {data && data.warnings.length > 0 && (
        <ul className="selectable mb-1 rounded-[5px] border border-rule bg-paper px-3 py-2 text-[12px] text-muted">
          {data.warnings.map((w) => (
            <li key={w}>{w}</li>
          ))}
        </ul>
      )}

      <Section title="Appearance">
        <Setting label="Theme" hint="System follows Windows' light or dark mode." error={errors["desktop.theme"]}>
          <Segmented label="Theme" value={theme} options={THEMES} onChange={pickTheme} />
        </Setting>
      </Section>

      {s && (
        <>
          <Section title="Extracting">
            <Setting label="A file is already there" htmlFor="extract-overwrite" error={errors["extract.overwrite"]}>
              <ChoiceSetting id="extract-overwrite" value={s.extract.overwrite} options={OVERWRITE} onCommit={(v) => save("extract.overwrite", v)} />
            </Setting>
            <Setting label="Links" hint="Off, an archive's symbolic and hard links are skipped." error={errors["extract.links"]}>
              <CheckSetting checked={s.extract.links} label="Create the links an archive holds" onCommit={(v) => save("extract.links", v)} />
            </Setting>
            {mark && (
              <Setting label="Downloaded mark" htmlFor="extract-motw" hint={mark.hint} error={errors["extract.mark_of_the_web"]}>
                <ChoiceSetting id="extract-motw" value={s.extract.mark_of_the_web} options={mark.options} onCommit={(v) => save("extract.mark_of_the_web", v)} />
              </Setting>
            )}
            <Setting
              label="Name encoding"
              htmlFor="names-encoding"
              hint="For names an archive stores as bytes: zips without the UTF-8 flag, and tars. Each tab can choose its own."
              error={errors["names.encoding"]}
            >
              <ChoiceSetting id="names-encoding" value={s.names.encoding} options={NAME_ENCODINGS} onCommit={(v) => save("names.encoding", v)} />
            </Setting>
            <Setting label="Threads" htmlFor="extract-threads" hint="For zips and xz. 0 is one per core; 1 uses one." error={errors["extract.threads"]}>
              <NumberSetting id="extract-threads" value={s.extract.threads} placeholder="0" onCommit={(v) => save("extract.threads", v)} />
            </Setting>
          </Section>

          <Section title="Editing" description="Adding files to an archive, from the add dialog or beezip add.">
            <Setting label="An entry is already there" htmlFor="edit-overwrite" error={errors["edit.overwrite"]}>
              <ChoiceSetting id="edit-overwrite" value={s.edit.overwrite} options={EDIT_OVERWRITE} onCommit={(v) => save("edit.overwrite", v)} />
            </Setting>
          </Section>

          <Section title="Creating">
            <Setting label="Threads" htmlFor="create-threads" hint="0 is one per core." error={errors["create.threads"]}>
              <NumberSetting id="create-threads" value={s.create.threads} placeholder="0" onCommit={(v) => save("create.threads", v)} />
            </Setting>
            {recovery !== undefined && (
              <Setting
                label="Recovery data"
                htmlFor="bhive-recovery"
                hint="For new .bhive archives, from New archive and the command line: lets Repair rebuild damaged parts byte for byte."
                error={errors["bhive.recovery_data"]}
              >
                <ChoiceSetting
                  id="bhive-recovery"
                  value={recovery}
                  options={amountOptions(recovery)}
                  onCommit={(v) => save("bhive.recovery_data", v === "off" ? null : v)}
                />
              </Setting>
            )}
            <Setting
              label="Single-file codec"
              htmlFor="stream-codec"
              hint="What beezip compress uses when no codec is given."
              error={errors["stream.codec"]}
            >
              <ChoiceSetting
                id="stream-codec"
                value={s.stream.codec}
                options={codecs.map((c) => ({ id: c, label: c }))}
                onCommit={(v) => save("stream.codec", v)}
              />
            </Setting>
          </Section>

          {levels.length > 0 && (
            <Section
              title="Compression levels"
              description={`The level BeeZip compresses at when you don't choose one, as from ${platform === "windows" ? "Explorer's menu or " : ""}the command line. New archive and Add files start at it too. Lower is faster; higher makes smaller files. Until you move a slider, each format keeps its own default.`}
            >
              {levels.map((l) => (
                <LevelSetting
                  key={l.name}
                  name={l.name}
                  range={l.range}
                  own={l.own}
                  applies={l.applies}
                  others={l.others}
                  names={l.names}
                  value={s.levels[l.name]}
                  error={errors[`levels.${l.name}`]}
                  onCommit={(v) => save(`levels.${l.name}`, v)}
                />
              ))}
            </Section>
          )}

          <Section title="Limits" description="What stops zip bombs and runaway archives. Empty puts a limit back to its default.">
            <Setting label="Expansion" htmlFor="limits-ratio" hint="The most an archive may grow: unpacked size over packed size." error={errors["limits.max_ratio"]}>
              <NumberSetting id="limits-ratio" min={1} value={s.limits.max_ratio} onCommit={(v) => save("limits.max_ratio", v)} />
            </Setting>
            <Setting label="Entries" htmlFor="limits-entries" hint="The most entries an archive may hold." error={errors["limits.max_entries"]}>
              <NumberSetting id="limits-entries" min={1} value={s.limits.max_entries} onCommit={(v) => save("limits.max_entries", v)} />
            </Setting>
            <Setting label="Decoder memory" htmlFor="limits-memory" hint="In MiB, for each decoder." error={errors["limits.decoder_memory_mib"]}>
              <NumberSetting id="limits-memory" min={1} value={s.limits.decoder_memory_mib} onCommit={(v) => save("limits.decoder_memory_mib", v)} />
            </Setting>
            <Setting label="Total size" htmlFor="limits-total" hint="The most one job may unpack, in bytes." error={errors["limits.max_total_bytes"]}>
              <NumberSetting
                id="limits-total"
                min={1}
                value={s.limits.max_total_bytes}
                placeholder="Unlimited"
                onCommit={(v) => save("limits.max_total_bytes", v)}
              />
            </Setting>
          </Section>

          <KeysSettings />

          {platform === "windows" && (
            <Section title="Job windows" description="Explorer's menu opens one for each click: Extract here, Test archive, Add to…">
              <Setting label="When it's done" error={errors["jobs.close_when_done"]}>
                <CheckSetting
                  checked={s.jobs.close_when_done}
                  label="Close the window after a success where nothing was skipped or renamed"
                  onCommit={(v) => save("jobs.close_when_done", v)}
                />
              </Setting>
            </Section>
          )}

          {store ? (
            <Section
              title="Microsoft Store"
              description={`The Microsoft Store keeps this copy of BeeZip up to date.${
                path?.includes("\\LocalCache\\") ? " These settings are in the Store package's own folder, which Windows removes when BeeZip is uninstalled." : ""
              }`}
            />
          ) : (
            <Section title="Updates" description="BeeZip asks GitHub for its newest release. An update is downloaded and installed only when you click it.">
              <Setting label="Look for updates" error={errors["updates.check"]}>
                <CheckSetting checked={s.updates.check} label="When BeeZip starts, at most once a day" onCommit={(v) => save("updates.check", v)} />
              </Setting>
            </Section>
          )}

          <DefaultAppSettings platform={platform} />

          {platform === "windows" && <ExplorerSettings shell={s.shell} errors={errors} save={save} />}

          <Section title="MCP server" description="For beezip mcp, which AI assistants use. Its --root and --read-only flags win over these.">
            <Setting label="May write under" htmlFor="mcp-roots" hint="One folder per line. With none, assistants can read archives but write nothing." error={errors["mcp.roots"]}>
              <PathsSetting id="mcp-roots" value={s.mcp.roots} onCommit={(v) => save("mcp.roots", v.length > 0 ? v : null)} />
            </Setting>
            <Setting label="Read only" error={errors["mcp.read_only"]}>
              <CheckSetting checked={s.mcp.read_only} label="Offer only the commands that don't write" onCommit={(v) => save("mcp.read_only", v)} />
            </Setting>
          </Section>
        </>
      )}
    </Dialog>
  );
}
