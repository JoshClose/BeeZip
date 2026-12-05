// The settings page's Explorer menu section (docs/M4.md §7.4): what `shell.status` reports,
// Install, Repair and Remove (each asked first, since they change Explorer), and `[shell]`'s
// settings, which the backend passes on to an installed menu itself. In the Store copy the
// package provides the menu, so there's nothing to install or remove (docs/M12.md §3.2); its
// Default apps button is in Opening archives now (DefaultAppSettings). Another copy's menu is
// noted (§4).
// The preview pane's switch is here too (docs/M16.md §4): the backend adds or takes away its
// file types; the Store package's preview can't be taken away, so there off shows a line.
import { ask } from "@tauri-apps/plugin-dialog";
import { useCallback, useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import { Checkbox } from "../../components/ui/checkbox";
import type { MenuItem, OtherCopy, ShellConfig, ShellInstallInput, ShellStatusOutput } from "../../gen/commands";
import { run } from "../../lib/engine";
import { describeError, showError } from "../../lib/format";
import { errorText, listOf, t, useT } from "../../lib/i18n";
import { CheckSetting, Section, Setting } from "./fields";

/** The menu's items in menu order; each is titled by `menu-item-<id>` in app.ftl, as Explorer
 * shows it for `a.zip`, and "Close" as it shows on a folder an archive is open as
 * (docs/M18.md §4). */
export const MENU_ITEMS: MenuItem[] = [
  "open",
  "open-folder",
  "extract-here",
  "extract-folder",
  "extract-to",
  "test",
  "close-folder",
  "add-zip",
  "add-bhive",
  "add-7z",
  "add-tar-zst",
  "compress-to",
];

type Status =
  | { state: "checking" }
  | { state: "known"; status: ShellStatusOutput }
  | { state: "unsupported" }
  | { state: "failed"; message: string };

/** The one-line summary of what is registered. */
export function statusLine(s: ShellStatusOutput): string {
  switch (s.mode) {
    case "classic":
      return s.classic?.cascade === false ? t("explorer-installed-top") : t("explorer-installed-submenu");
    case "modern":
      return s.package?.development ? t("explorer-installed-modern-dev") : t("explorer-installed-modern");
    case "store":
      return t("explorer-from-store");
    default:
      return t("explorer-not-installed");
  }
}

/** Why Explorer shows BeeZip twice: another copy's menu is there too. */
export function otherLine(o: OtherCopy): string {
  return o.kind === "store" ? t("explorer-other-store") : t("explorer-other-installer");
}

/** What the preview pane's switch does: in the Store copy, the package's preview stays. */
export function previewHint(store: boolean): string {
  return store ? t("explorer-preview-store-hint") : t("explorer-preview-hint");
}

/** Each action's question is `explorer-<action>-question`, its button `explorer-<action>`. */
const ACTIONS = {
  install: { kind: "info", command: "shell.install" },
  repair: { kind: "info", command: "shell.install" },
  remove: { kind: "warning", command: "shell.uninstall" },
} as const;

type Action = keyof typeof ACTIONS;

export function ExplorerSettings({
  shell,
  errors,
  save,
}: {
  shell: ShellConfig;
  errors: Record<string, string>;
  save: (key: string, value: unknown) => void;
}) {
  const t = useT();
  const [status, setStatus] = useState<Status>({ state: "checking" });
  const [busy, setBusy] = useState(false);
  const [actionError, setActionError] = useState<string>();
  const [note, setNote] = useState<string>();

  const refresh = useCallback(async () => {
    try {
      setStatus({ state: "known", status: await run("shell.status", {}) });
    } catch (e) {
      const error = describeError(e);
      setStatus(error.code === "UnsupportedOperation" ? { state: "unsupported" } : { state: "failed", message: errorText(error) });
    }
  }, []);

  // Again whenever `[shell]` changes: the backend re-registers the menu, so the line can change.
  const items = MENU_ITEMS.map((i) => shell.items[i]).join();
  useEffect(() => {
    void refresh();
  }, [refresh, shell.cascade, shell.preview, items]);

  const act = async (action: Action) => {
    const a = ACTIONS[action];
    const ok = await ask(t(`explorer-${action}-question`), {
      title: "BeeZip",
      kind: a.kind,
      okLabel: t(`explorer-${action}`),
      cancelLabel: t("explorer-cancel"),
    });
    if (!ok) return;
    setBusy(true);
    setActionError(undefined);
    setNote(undefined);
    try {
      if (a.command === "shell.install") {
        // Install lets the backend choose (`auto`); Repair keeps the menu that is there, so a
        // development package stays one rather than turning into the classic menu.
        const now = status.state === "known" ? status.status : undefined;
        const input: ShellInstallInput =
          action === "repair" && now?.mode && now.mode !== "store"
            ? { mode: now.mode, ...(now.package?.development ? { dev: true } : {}) }
            : {};
        const out = await run("shell.install", input);
        setNote(out.fallback ?? undefined);
      } else {
        await run("shell.uninstall", {});
      }
    } catch (e) {
      setActionError(showError(e));
    } finally {
      await refresh();
      setBusy(false);
    }
  };

  const unsupported = status.state === "unsupported";
  const known = status.state === "known" ? status.status : undefined;
  const installed = known?.mode != null;
  const store = known?.mode === "store";
  const skipped = known?.preview?.skipped.map((s) => `.${s.ext}`) ?? [];

  return (
    <Section title={t("explorer-title")} description={t("explorer-description")}>
      <Setting label={t("explorer-menu")}>
        <div className="flex flex-col gap-1.5 pt-1">
          <p aria-live="polite">
            {status.state === "checking" && <span className="text-muted">{t("explorer-checking")}</span>}
            {status.state === "unsupported" && <span className="text-muted">{t("explorer-only-windows")}</span>}
            {status.state === "failed" && <span className="selectable text-danger">{t("explorer-check-failed", { error: status.message })}</span>}
            {known && statusLine(known)}
          </p>
          {known && known.problems.length > 0 && (
            <ul className="selectable flex flex-col gap-0.5 text-[12px] text-danger">
              {known.problems.map((p) => (
                <li key={p}>{p}</li>
              ))}
            </ul>
          )}
          {known && known.others.length > 0 && (
            <ul className="flex flex-col gap-0.5 text-[12px] text-muted">
              {known.others.map((o) => (
                <li key={o.detail} title={o.detail}>
                  {otherLine(o)}
                </li>
              ))}
            </ul>
          )}
          {!store && (
            <div className="flex gap-2">
              {installed ? (
                <>
                  <Button size="sm" disabled={busy} onClick={() => void act("repair")}>
                    {t("explorer-repair")}
                  </Button>
                  <Button size="sm" variant="danger" disabled={busy} onClick={() => void act("remove")}>
                    {t("explorer-remove")}
                  </Button>
                </>
              ) : (
                <Button size="sm" variant="primary" disabled={busy || !known} onClick={() => void act("install")}>
                  {t("explorer-install")}
                </Button>
              )}
            </div>
          )}
          {actionError && (
            <p role="alert" className="selectable text-[12px] text-danger">
              {actionError}
            </p>
          )}
          {note && <p className="text-[12px] text-muted">{note}</p>}
        </div>
      </Setting>
      {!store && (
        <Setting
          label={t("explorer-layout")}
          hint={known?.mode === "modern" ? t("explorer-layout-modern-hint") : t("explorer-layout-hint")}
          error={errors["shell.cascade"]}
        >
          <CheckSetting
            checked={shell.cascade}
            label={t("explorer-layout-check")}
            disabled={unsupported || known?.mode === "modern"}
            onCommit={(v) => save("shell.cascade", v)}
          />
        </Setting>
      )}
      <Setting label={t("explorer-items")} hint={t("explorer-items-hint")}>
        <div className="flex flex-col gap-1.5 pt-1">
          {MENU_ITEMS.map((i) => (
            <div key={i} className="flex flex-col gap-0.5">
              <Checkbox checked={shell.items[i]} label={t(`menu-item-${i}`)} disabled={unsupported} onChange={(v) => save(`shell.items.${i}`, v)} />
              {errors[`shell.items.${i}`] && (
                <p role="alert" className="selectable text-[12px] text-danger">
                  {errors[`shell.items.${i}`]}
                </p>
              )}
            </div>
          ))}
        </div>
      </Setting>
      <Setting label={t("explorer-preview")} hint={previewHint(store)} error={errors["shell.preview"]}>
        <CheckSetting
          checked={shell.preview}
          label={t("explorer-preview-check")}
          disabled={unsupported}
          onCommit={(v) => save("shell.preview", v)}
        />
        {shell.preview && skipped.length > 0 && (
          <p className="selectable text-[12px] text-muted">
            {t("explorer-preview-skipped", { count: skipped.length, types: listOf(skipped) })}
          </p>
        )}
      </Setting>
    </Section>
  );
}
