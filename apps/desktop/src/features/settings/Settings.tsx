// The settings page (docs/M4.md §7.4): config.toml's settings, each saved as it changes,
// Explorer's menu, updates (docs/M6.md §8.2), your keys (docs/M14.md §6), and which app opens
// archives (pre-1.0 item 9). Off Windows it leaves out Explorer's menu and its job windows, and
// on Linux the downloaded mark, which nothing there sets (§8.3).
import { openPath, openUrl, revealItemInDir } from "@tauri-apps/plugin-opener";
import { FileCog, FolderOpen } from "lucide-react";
import { useCallback, useEffect, useRef, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import type { CodecName, FormatsListOutput, LevelRange, MarkOfTheWeb, OverwritePolicy, SettingsGetOutput } from "../../gen/commands";
import { nameEncodings } from "../../lib/encodings";
import { useFormats } from "../../lib/formats";
import { ENGLISH, LANGUAGES, listOf, PSEUDO, sentences, setLanguage, t, useLanguage, useT } from "../../lib/i18n";
import { amountOptions, configuredRecoveryData } from "../../lib/recovery";
import { chooseTheme, errorMessage, loadSettings, saveSettings, THEMES, useTheme } from "../../lib/settings";
import { startup } from "../../lib/startup";
import { toastError } from "../../lib/toasts";
import { ExplorerSettings } from "./ExplorerSettings";
import { editOverwriteOptions } from "../edit/AddDialog";
import { DefaultAppSettings } from "./DefaultAppSettings";
import { CheckSetting, ChoiceSetting, LevelSetting, NumberSetting, PathsSetting, Section, Segmented, Setting } from "./fields";
import { KeysSettings } from "./KeysSettings";

function overwrite(): { id: OverwritePolicy; label: string }[] {
  return (["ask", "always", "newer", "rename", "never"] as const).map((id) => ({ id, label: t(`overwrite-${id}`) }));
}

/** The downloaded mark's setting, as each platform calls its mark (docs/M6.md §8.3); Linux has none. */
function motw(platform: string): { hint: string; options: { id: MarkOfTheWeb; label: string }[] } | null {
  if (platform === "linux") return null;
  return {
    hint: t("settings-motw-hint", { platform }),
    options: [
      { id: "all", label: t("settings-motw-all", { platform }) },
      { id: "none", label: t("settings-motw-none") },
    ],
  };
}

/** Where people send corrections to a translation (docs/M19.md §3.5). */
const TRANSLATIONS_URL = "https://github.com/JoshClose/BeeZip/blob/master/CONTRIBUTING.md#translations";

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
        ...(codec
          ? [codec.files.length > 0 ? t("settings-levels-files", { list: listOf(codec.files) }) : t("settings-levels-streams", { name: codec.name })]
          : []),
        ...(archives.length > 0 ? [t("settings-levels-archives", { list: listOf(archives.map((a) => a.name)) })] : []),
      ];
      const others = archives
        .filter((a) => a.levels.default !== own)
        .map((a) => t("settings-levels-default-of", { name: a.name, level: a.levels.default }));
      return {
        name,
        range: { min: Math.max(...ranges.map((r) => r.min)), max: Math.min(...ranges.map((r) => r.max)) },
        own,
        applies: t("settings-levels-for", { what: parts.length > 1 ? t("settings-levels-and", { first: parts[0], second: parts[1] }) : parts[0] }),
        others: others.length > 0 ? sentences(others) : null,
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
  const t = useT();
  const shown = useLanguage((s) => s.language);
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

  const pickTheme = (theme: (typeof THEMES)[number]) => {
    setErrors((e) => without(e, "desktop.theme"));
    chooseTheme(theme).catch((e) => setErrors((x) => ({ ...x, "desktop.theme": errorMessage(e) })));
  };

  // Saved, and shown at once in this window; job windows opened later take it too (docs/M19.md §3.2).
  const pickLanguage = (tag: string) => {
    save("desktop.language", tag === "system" ? null : tag);
    void setLanguage(tag === "system" ? startup().system_language : tag).catch(() => {});
  };
  const systemName = LANGUAGES.find((l) => l.tag === startup().system_language)?.name ?? startup().system_language;
  const languages = [
    { id: "system", label: t("settings-language-system", { platform, name: systemName }) },
    ...LANGUAGES.map((l) => ({ id: l.tag, label: l.name })),
    ...(import.meta.env.DEV ? [{ id: PSEUDO, label: t("settings-language-pseudo") }] : []),
  ];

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
      title={t("settings-title")}
      description={t("settings-description")}
      className="w-[46rem]"
      footer={
        <>
          <span className="selectable mr-auto min-w-0 flex-1 truncate text-[12px] text-muted" title={path}>
            {path}
            {data && !data.exists && ` ${t("settings-created-later")}`}
          </span>
          <Button size="sm" disabled={!path || !data?.exists} onClick={() => path && openPath(path).catch((e) => toastError(e, t("settings-opening-config")))}>
            <FileCog /> {t("settings-open-config")}
          </Button>
          <Button size="sm" disabled={!path || !data?.exists} onClick={() => path && revealItemInDir(path).catch((e) => toastError(e, t("settings-showing-config")))}>
            <FolderOpen /> {t("settings-show-in-folder")}
          </Button>
          <Button variant="primary" onClick={onClose}>
            {t("settings-done")}
          </Button>
        </>
      }
    >
      {loadError && (
        <p role="alert" className="selectable pb-2 text-danger">
          {t("settings-load-failed", { error: loadError })}
        </p>
      )}
      {data?.error && (
        <p role="alert" className="selectable mb-1 rounded-[5px] border border-danger/40 px-3 py-2 text-[12px] text-danger">
          {t("settings-config-broken")}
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

      <Section title={t("settings-appearance")}>
        <Setting label={t("settings-theme")} hint={t("settings-theme-hint", { platform })} error={errors["desktop.theme"]}>
          <Segmented label={t("settings-theme")} value={theme} options={THEMES.map((id) => ({ id, label: t(`theme-${id}`) }))} onChange={pickTheme} />
        </Setting>
        {s && (
          <Setting label={t("settings-language")} htmlFor="desktop-language" hint={t("settings-language-hint", { platform })} error={errors["desktop.language"]}>
            <ChoiceSetting id="desktop-language" value={s.desktop.language} options={languages} onCommit={pickLanguage} />
            {shown !== ENGLISH && shown !== PSEUDO && (
              <p className="text-[12px] text-muted">
                {t("settings-language-ai")}{" "}
                <button
                  type="button"
                  className="text-amber underline-offset-2 hover:underline"
                  onClick={() => void openUrl(TRANSLATIONS_URL).catch((e) => toastError(e))}
                >
                  {t("settings-language-correct")}
                </button>
              </p>
            )}
          </Setting>
        )}
      </Section>

      {s && (
        <>
          <Section title={t("settings-extracting")}>
            <Setting label={t("settings-extract-overwrite")} htmlFor="extract-overwrite" error={errors["extract.overwrite"]}>
              <ChoiceSetting id="extract-overwrite" value={s.extract.overwrite} options={overwrite()} onCommit={(v) => save("extract.overwrite", v)} />
            </Setting>
            <Setting label={t("settings-links")} hint={t("settings-links-hint")} error={errors["extract.links"]}>
              <CheckSetting checked={s.extract.links} label={t("settings-links-check")} onCommit={(v) => save("extract.links", v)} />
            </Setting>
            {mark && (
              <Setting label={t("settings-motw")} htmlFor="extract-motw" hint={mark.hint} error={errors["extract.mark_of_the_web"]}>
                <ChoiceSetting id="extract-motw" value={s.extract.mark_of_the_web} options={mark.options} onCommit={(v) => save("extract.mark_of_the_web", v)} />
              </Setting>
            )}
            <Setting
              label={t("settings-names")}
              htmlFor="names-encoding"
              hint={t("settings-names-hint")}
              error={errors["names.encoding"]}
            >
              <ChoiceSetting id="names-encoding" value={s.names.encoding} options={nameEncodings()} onCommit={(v) => save("names.encoding", v)} />
            </Setting>
            <Setting label={t("settings-threads")} htmlFor="extract-threads" hint={t("settings-extract-threads-hint")} error={errors["extract.threads"]}>
              <NumberSetting id="extract-threads" value={s.extract.threads} placeholder="0" onCommit={(v) => save("extract.threads", v)} />
            </Setting>
          </Section>

          <Section title={t("settings-editing")} description={t("settings-editing-description")}>
            <Setting label={t("settings-edit-overwrite")} htmlFor="edit-overwrite" error={errors["edit.overwrite"]}>
              <ChoiceSetting id="edit-overwrite" value={s.edit.overwrite} options={editOverwriteOptions()} onCommit={(v) => save("edit.overwrite", v)} />
            </Setting>
          </Section>

          <Section title={t("settings-creating")}>
            <Setting label={t("settings-threads")} htmlFor="create-threads" hint={t("settings-create-threads-hint")} error={errors["create.threads"]}>
              <NumberSetting id="create-threads" value={s.create.threads} placeholder="0" onCommit={(v) => save("create.threads", v)} />
            </Setting>
            {recovery !== undefined && (
              <Setting
                label={t("settings-recovery")}
                htmlFor="bhive-recovery"
                hint={t("settings-recovery-hint")}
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
              label={t("settings-codec")}
              htmlFor="stream-codec"
              hint={t("settings-codec-hint")}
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
              title={t("settings-levels")}
              description={t("settings-levels-description", { platform })}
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

          <Section title={t("settings-limits")} description={t("settings-limits-description")}>
            <Setting label={t("settings-expansion")} htmlFor="limits-ratio" hint={t("settings-expansion-hint")} error={errors["limits.max_ratio"]}>
              <NumberSetting id="limits-ratio" min={1} value={s.limits.max_ratio} onCommit={(v) => save("limits.max_ratio", v)} />
            </Setting>
            <Setting label={t("settings-entries")} htmlFor="limits-entries" hint={t("settings-entries-hint")} error={errors["limits.max_entries"]}>
              <NumberSetting id="limits-entries" min={1} value={s.limits.max_entries} onCommit={(v) => save("limits.max_entries", v)} />
            </Setting>
            <Setting label={t("settings-memory")} htmlFor="limits-memory" hint={t("settings-memory-hint")} error={errors["limits.decoder_memory_mib"]}>
              <NumberSetting id="limits-memory" min={1} value={s.limits.decoder_memory_mib} onCommit={(v) => save("limits.decoder_memory_mib", v)} />
            </Setting>
            <Setting label={t("settings-total")} htmlFor="limits-total" hint={t("settings-total-hint")} error={errors["limits.max_total_bytes"]}>
              <NumberSetting
                id="limits-total"
                min={1}
                value={s.limits.max_total_bytes}
                placeholder={t("settings-unlimited")}
                onCommit={(v) => save("limits.max_total_bytes", v)}
              />
            </Setting>
          </Section>

          <KeysSettings />

          {platform === "windows" && (
            <Section title={t("settings-job-windows")} description={t("settings-job-windows-description")}>
              <Setting label={t("settings-when-done")} error={errors["jobs.close_when_done"]}>
                <CheckSetting
                  checked={s.jobs.close_when_done}
                  label={t("settings-close-when-done")}
                  onCommit={(v) => save("jobs.close_when_done", v)}
                />
              </Setting>
            </Section>
          )}

          {store ? (
            <Section
              title={t("settings-store")}
              description={`${t("settings-store-description")}${path?.includes("\\LocalCache\\") ? ` ${t("settings-store-local-cache")}` : ""}`}
            />
          ) : (
            <Section title={t("settings-updates")} description={t("settings-updates-description")}>
              <Setting label={t("settings-look-for-updates")} error={errors["updates.check"]}>
                <CheckSetting checked={s.updates.check} label={t("settings-updates-check")} onCommit={(v) => save("updates.check", v)} />
              </Setting>
            </Section>
          )}

          <DefaultAppSettings platform={platform} />

          {platform === "windows" && <ExplorerSettings shell={s.shell} errors={errors} save={save} />}

          <Section title={t("settings-mcp")} description={t("settings-mcp-description")}>
            <Setting label={t("settings-mcp-roots")} htmlFor="mcp-roots" hint={t("settings-mcp-roots-hint")} error={errors["mcp.roots"]}>
              <PathsSetting id="mcp-roots" value={s.mcp.roots} onCommit={(v) => save("mcp.roots", v.length > 0 ? v : null)} />
            </Setting>
            <Setting label={t("settings-read-only")} error={errors["mcp.read_only"]}>
              <CheckSetting checked={s.mcp.read_only} label={t("settings-read-only-check")} onCommit={(v) => save("mcp.read_only", v)} />
            </Setting>
          </Section>
        </>
      )}
    </Dialog>
  );
}
