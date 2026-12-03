// The settings page's Explorer menu section (docs/M4.md §7.4): what `shell.status` reports,
// Install, Repair and Remove (each asked first, since they change Explorer), and `[shell]`'s
// settings, which the backend passes on to an installed menu itself. In the Store copy the
// package provides the menu, so there's nothing to install or remove, and a button opens
// Windows' Default apps page instead (docs/M12.md §3.2). Another copy's menu is noted (§4).
// The preview pane's switch is here too (docs/M16.md §4): the backend adds or takes away its
// file types; the Store package's preview can't be taken away, so there off shows a line.
import { ask } from "@tauri-apps/plugin-dialog";
import { openUrl } from "@tauri-apps/plugin-opener";
import { useCallback, useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import { Checkbox } from "../../components/ui/checkbox";
import type { MenuItem, OtherCopy, ShellConfig, ShellInstallInput, ShellStatusOutput } from "../../gen/commands";
import { run } from "../../lib/engine";
import { describeError } from "../../lib/format";
import { CheckSetting, Section, Setting } from "./fields";

/** The menu's items in menu order, titled as Explorer shows them for `a.zip`, and "Close" as
 * it shows on a folder an archive is open as (docs/M18.md §4). */
export const MENU_ITEMS: { id: MenuItem; label: string }[] = [
  { id: "open", label: "Open with BeeZip" },
  { id: "open-folder", label: "Open as folder" },
  { id: "extract-here", label: "Extract here" },
  { id: "extract-folder", label: 'Extract to "a\\"' },
  { id: "extract-to", label: "Extract to…" },
  { id: "test", label: "Test archive" },
  { id: "close-folder", label: "Close (on an open folder)" },
  { id: "add-zip", label: 'Add to "a.zip"' },
  { id: "add-bhive", label: 'Add to "a.bhive"' },
  { id: "add-7z", label: 'Add to "a.7z"' },
  { id: "add-tar-zst", label: 'Add to "a.tar.zst"' },
  { id: "compress-to", label: "Compress to…" },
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
      return s.classic?.cascade === false ? "Installed: items at the top level" : 'Installed: a "BeeZip" submenu';
    case "modern":
      return s.package?.development ? "Installed: Windows 11's menu, as a development package" : "Installed: Windows 11's menu";
    case "store":
      return "Provided by the Microsoft Store package";
    default:
      return "Not installed";
  }
}

/** Why Explorer shows BeeZip twice: another copy's menu is there too. */
export function otherLine(o: OtherCopy): string {
  return o.kind === "store"
    ? "BeeZip from the Microsoft Store is also installed, so Explorer shows two BeeZip menus. Uninstall one of them."
    : "BeeZip from the installer or a portable copy also has a menu, so Explorer shows two BeeZip menus. Uninstall one of them, or remove its menu in its Settings.";
}

/** Windows' Default apps page: BeeZip's own on Windows 11, the whole page on Windows 10. */
export function defaultAppsUrl(s: ShellStatusOutput): string {
  const win11 = (s.windows_build ?? 0) >= 22000;
  return win11 && s.store ? `ms-settings:defaultapps?registeredAUMID=${encodeURIComponent(s.store.aumid)}` : "ms-settings:defaultapps";
}

/** What the preview pane's switch does: in the Store copy, the package's preview stays. */
export function previewHint(store: boolean): string {
  return store
    ? "Explorer's preview pane (Alt+P) lists what's inside an archive you select. The Microsoft Store package always has its preview, so with this off the pane says previews are turned off instead."
    : "Explorer's preview pane (Alt+P) lists what's inside an archive you select, even where another app opens that type.";
}

const ACTIONS = {
  install: {
    question: "Add BeeZip to Explorer's right-click menu?",
    ok: "Install",
    kind: "info",
    command: "shell.install",
  },
  repair: {
    question: "Register BeeZip's Explorer menu again? This fixes a menu that has stopped working.",
    ok: "Repair",
    kind: "info",
    command: "shell.install",
  },
  remove: {
    question: "Remove BeeZip from Explorer's right-click menu? These settings stay, for when you install it again.",
    ok: "Remove",
    kind: "warning",
    command: "shell.uninstall",
  },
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
  const [status, setStatus] = useState<Status>({ state: "checking" });
  const [busy, setBusy] = useState(false);
  const [actionError, setActionError] = useState<string>();
  const [note, setNote] = useState<string>();

  const refresh = useCallback(async () => {
    try {
      setStatus({ state: "known", status: await run("shell.status", {}) });
    } catch (e) {
      const error = describeError(e);
      setStatus(error.code === "UnsupportedOperation" ? { state: "unsupported" } : { state: "failed", message: error.message });
    }
  }, []);

  // Again whenever `[shell]` changes: the backend re-registers the menu, so the line can change.
  const items = MENU_ITEMS.map((i) => shell.items[i.id]).join();
  useEffect(() => {
    void refresh();
  }, [refresh, shell.cascade, shell.preview, items]);

  const act = async (action: Action) => {
    const a = ACTIONS[action];
    const ok = await ask(a.question, { title: "BeeZip", kind: a.kind, okLabel: a.ok, cancelLabel: "Cancel" });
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
      setActionError(describeError(e).message);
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
    <Section title="Explorer menu" description="BeeZip's entries in Explorer's right-click menu, and its preview pane, for your Windows account.">
      <Setting label="Menu">
        <div className="flex flex-col gap-1.5 pt-1">
          <p aria-live="polite">
            {status.state === "checking" && <span className="text-muted">Checking…</span>}
            {status.state === "unsupported" && <span className="text-muted">Explorer's menu is only on Windows.</span>}
            {status.state === "failed" && <span className="selectable text-danger">Couldn't check the menu: {status.message}</span>}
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
          <div className="flex gap-2">
            {store && known ? (
              <Button
                size="sm"
                title="Windows' page where BeeZip becomes the app that opens archives"
                onClick={() => void openUrl(defaultAppsUrl(known)).catch((e) => setActionError(describeError(e).message))}
              >
                Default apps
              </Button>
            ) : installed ? (
              <>
                <Button size="sm" disabled={busy} onClick={() => void act("repair")}>
                  Repair
                </Button>
                <Button size="sm" variant="danger" disabled={busy} onClick={() => void act("remove")}>
                  Remove
                </Button>
              </>
            ) : (
              <Button size="sm" variant="primary" disabled={busy || !known} onClick={() => void act("install")}>
                Install
              </Button>
            )}
          </div>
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
          label="Layout"
          hint={known?.mode === "modern" ? "Windows 11's own menu always shows a submenu." : "Off, each item is at the top of the menu."}
          error={errors["shell.cascade"]}
        >
          <CheckSetting
            checked={shell.cascade}
            label='Show the items in a "BeeZip" submenu'
            disabled={unsupported || known?.mode === "modern"}
            onCommit={(v) => save("shell.cascade", v)}
          />
        </Setting>
      )}
      <Setting label="Items" hint="Archive items show only for archives.">
        <div className="flex flex-col gap-1.5 pt-1">
          {MENU_ITEMS.map((i) => (
            <div key={i.id} className="flex flex-col gap-0.5">
              <Checkbox
                checked={shell.items[i.id]}
                label={i.label}
                disabled={unsupported}
                onChange={(v) => save(`shell.items.${i.id}`, v)}
              />
              {errors[`shell.items.${i.id}`] && (
                <p role="alert" className="selectable text-[12px] text-danger">
                  {errors[`shell.items.${i.id}`]}
                </p>
              )}
            </div>
          ))}
        </div>
      </Setting>
      <Setting label="Preview pane" hint={previewHint(store)} error={errors["shell.preview"]}>
        <CheckSetting
          checked={shell.preview}
          label="Show archive contents in the preview pane"
          disabled={unsupported}
          onCommit={(v) => save("shell.preview", v)}
        />
        {shell.preview && skipped.length > 0 && (
          <p className="selectable text-[12px] text-muted">
            {skipped.join(", ")} {skipped.length === 1 ? "keeps its" : "keep their"} preview from another app.
          </p>
        )}
      </Setting>
    </Section>
  );
}
