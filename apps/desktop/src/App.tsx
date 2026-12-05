// The window: tabs, the active archive (or Welcome), the jobs panel, and the dialogs.
import { listen } from "@tauri-apps/api/event";
import { getCurrentWebview } from "@tauri-apps/api/webview";
import { lazy, Suspense, useCallback, useEffect, useMemo, useRef, useState } from "react";
import { Toasts } from "./components/ui/toasts";
import { About } from "./features/about/About";
import { Browser, pickAndAdd, testArchive } from "./features/browser/Browser";
import { EncodingDialog } from "./features/browser/EncodingSelect";
import { InfoDialog } from "./features/browser/InfoDialog";
import { TabStrip } from "./features/browser/TabStrip";
import { CreateDialog } from "./features/create/CreateDialog";
import { AddDialog } from "./features/edit/AddDialog";
import { ChangedPrompt } from "./features/edit/ChangedPrompt";
import { RunPrompt } from "./features/edit/RunPrompt";
import { pickAndUpdate, UpdateDialog } from "./features/edit/UpdateDialog";

import { ExtractDialog } from "./features/extract/ExtractDialog";
import { FolderPrompts } from "./features/folders/Folders";
import { JobsPanel } from "./features/jobs/JobsPanel";
import { ReportDialog } from "./features/jobs/ReportDialog";
import { loadCommands, Palette, type PaletteAction, takesOnlyArchive } from "./features/palette/Palette";
import { FormDialog } from "./features/palette/SchemaForm";
import { Prompts } from "./features/prompts/Prompts";
import { RecoveryKeyDialog } from "./features/protection/RecoveryKey";
import { AddRecoveryDataDialog } from "./features/recovery/RecoveryData";
import { RepairDialog } from "./features/recovery/RepairDialog";
import { UpdateBanner } from "./features/update/UpdateBanner";
import { Welcome } from "./features/welcome/Welcome";
import { activeTab, archiveArgs, useArchives } from "./lib/archives";
import { useCloseGuard } from "./lib/closeGuard";
import { browserOf, editBlocked } from "./lib/edit";
import type { GuiCommand } from "./lib/engine";
import { closeFromPalette, foldersCleaned, foldersHere, openTabAsFolder, pickAndOpenAsFolders } from "./lib/folders";
import { baseName } from "./lib/format";
import { pickArchives } from "./lib/formats";
import { t, useT } from "./lib/i18n";
import { useJobs } from "./lib/jobs";
import { encryptedBhive } from "./lib/protection";
import { openRepair } from "./lib/recovery";
import { type EntryChanged, entryChanged } from "./lib/opened";
import { draggingOut } from "./lib/drag";
import { type DropZone, dropPaths, dropZone, isArchive } from "./lib/drop";
import { themeActions, useTheme } from "./lib/settings";
import { type FoldersCleaned, launched, type OpenDialog, startup } from "./lib/startup";
import { toastError, toastInfo, useToasts } from "./lib/toasts";
import { useUi } from "./lib/ui";
import { useUpdate } from "./lib/updates";

/** Paths from the command line, a second instance, or the Open dialog: each archive in a tab. */
export async function openPaths(paths: string[]) {
  for (const path of paths) {
    try {
      if (await isArchive(path)) useArchives.getState().open(path);
      else useToasts.getState().push({ tone: "error", title: t("app-not-archive", { name: baseName(path) }), body: t("app-not-archive-pack") });
    } catch (e) {
      toastError(e, baseName(path));
    }
  }
}

/** "Extract to…" and "Compress to…" from Explorer's menu (docs/M4.md §6.2). */
export async function openDialog(d: OpenDialog) {
  const ui = useUi.getState();
  if (d.dialog === "create") {
    ui.show({ kind: "create", inputs: d.paths });
    return;
  }
  const path = d.paths[0];
  if (!path) return;
  try {
    if (!(await isArchive(path))) {
      useToasts.getState().push({ tone: "error", title: t("app-not-archive", { name: baseName(path) }) });
      return;
    }
    const tab = useArchives.getState().open(path);
    ui.show({ kind: "extract", tab, entries: [] });
  } catch (e) {
    toastError(e, baseName(path));
  }
}

async function chooseArchives() {
  await openPaths(await pickArchives(t("app-open-title")));
}

// Loaded when first opened: the chart and its dialog stay out of the start-up bundle.
const BenchDialog = lazy(() => import("./features/bench/BenchDialog").then((m) => ({ default: m.BenchDialog })));
// Loaded when first opened, as the Benchmark dialog is: it keeps the first bundle under Vite's
// 500 kB warning.
const SettingsDialog = lazy(() => import("./features/settings/Settings").then((m) => ({ default: m.SettingsDialog })));
// "Who can open this" and Sign (docs/M14.md §8, §11), loaded when first opened, for the same reason.
const WhoCanOpenDialog = lazy(() => import("./features/protection/WhoCanOpen").then((m) => ({ default: m.WhoCanOpenDialog })));
const SignDialog = lazy(() => import("./features/protection/SignDialog").then((m) => ({ default: m.SignDialog })));

let started = false;

export default function App() {
  const t = useT();
  const tabs = useArchives((s) => s.tabs);
  const activeId = useArchives((s) => s.active);
  const tab = useMemo(() => activeTab({ tabs, active: activeId }), [tabs, activeId]);
  const dialog = useUi((s) => s.dialog);
  const palette = useUi((s) => s.palette);
  const show = useUi((s) => s.show);
  const closeDialog = useUi((s) => s.closeDialog);
  const setPalette = useUi((s) => s.setPalette);
  // Where a drag is, while one is over the window.
  const [dragging, setDragging] = useState<DropZone | false>(false);
  const [commands, setCommands] = useState<GuiCommand[]>([]);
  const theme = useTheme((s) => s.theme);
  const tabRef = useRef(tab);
  tabRef.current = tab;

  const newArchive = useCallback(() => show({ kind: "create", inputs: [] }), [show]);
  const openSettings = useCallback(() => show({ kind: "settings" }), [show]);
  // The selection, as the toolbar's Extract takes it; everything before the tab's browser is there.
  const extract = useCallback(() => {
    const current = tabRef.current;
    if (!current) return;
    const browser = browserOf(current.id);
    if (browser) browser.extract();
    else show({ kind: "extract", tab: current.id, entries: [] });
  }, [show]);

  // Once per process (StrictMode mounts twice in development).
  useEffect(() => {
    useJobs.setState({ onPassword: (id, password) => useArchives.getState().update(id, { password }) });
    if (started) return;
    started = true;
    const s = startup();
    for (const w of s.warnings) toastInfo("config.toml", w);
    void openPaths(s.paths).then(() => s.dialog && openDialog(s.dialog));
    loadCommands().then(setCommands, () => {});
    // At most once a day, unless Settings turned it off (docs/M6.md §8.2).
    void useUpdate.getState().check(false);
  }, []);

  useEffect(() => {
    if (commands.length === 0) loadCommands().then(setCommands, () => {});
  }, [commands.length]);

  // Paths a second BeeZip.exe forwards, and dialogs Explorer's menu asks for.
  useEffect(() => {
    const paths = listen<string[]>("open-paths", (e) => void openPaths(e.payload));
    const dialogs = listen<OpenDialog>("open-dialog", (e) => void openDialog(e.payload));
    // An entry opened in its app changed (docs/M5.md §8.3).
    const changed = listen<EntryChanged>("entry-changed", (e) => entryChanged(e.payload));
    // Folders left open by a crash or a restart, which BeeZip removed as it started (docs/M18.md §3.2).
    const cleaned = listen<FoldersCleaned>("folders-cleaned", (e) => foldersCleaned(e.payload));
    // What a second BeeZip.exe forwarded before these listened (docs/M6.md §8.1), and the
    // cleanup's result if it came first.
    void Promise.all([paths, dialogs, cleaned])
      .then(launched)
      .then((q) => {
        if (q.cleaned) foldersCleaned(q.cleaned);
        return openPaths(q.paths).then(() => q.dialog && openDialog(q.dialog));
      })
      .catch((e) => toastError(e, t("app-opening")));
    return () => {
      void paths.then((f) => f());
      void dialogs.then((f) => f());
      void changed.then((f) => f());
      void cleaned.then((f) => f());
    };
  }, []);

  useEffect(() => {
    // Positions come in physical pixels.
    const zoneAt = (p: { x: number; y: number }) => dropZone(p.x / window.devicePixelRatio, p.y / window.devicePixelRatio);
    const unlisten = getCurrentWebview().onDragDropEvent((e) => {
      const p = e.payload;
      // BeeZip's own drag-out passing over the window: never a drop here (docs/M6.md §8.4).
      if (draggingOut() && p.type !== "leave") return;
      if (p.type === "enter" || p.type === "over") setDragging(zoneAt(p.position));
      else if (p.type === "leave") setDragging(false);
      else if (p.type === "drop") {
        setDragging(false);
        void dropPaths(p.paths, zoneAt(p.position));
      }
    });
    return () => void unlisten.then((f) => f());
  }, []);

  // Closing with jobs running asks first, then waits for them to remove their partial files.
  useCloseGuard("quit");

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (!(e.ctrlKey || e.metaKey) || e.altKey) return;
      const key = e.key.toLowerCase();
      const current = tabRef.current;
      if (key === "k") setPalette(!useUi.getState().palette);
      else if (key === "o") void chooseArchives();
      else if (key === "n") newArchive();
      else if (key === "e" && current) extract();
      else if (key === "w" && current) useArchives.getState().close(current.id);
      else if (key === ",") openSettings();
      else return;
      e.preventDefault();
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [extract, newArchive, openSettings, setPalette]);

  const blocked = tab ? editBlocked(tab) : undefined;
  // A tab on an earlier version of a .bhive: read-only (docs/M15.md §5).
  const earlier = tab?.atVersion !== undefined;
  // Archives open as folders on Windows only (docs/M18.md §4).
  const folders = foldersHere();
  const name = tab?.name ?? "";
  const actions: PaletteAction[] = [
    { id: "open", label: t("palette-open"), hint: t("key-ctrl-o"), run: () => void chooseArchives() },
    ...(folders ? [{ id: "open-as-folder", label: t("palette-open-as-folder"), run: () => void pickAndOpenAsFolders() }] : []),
    { id: "new", label: t("palette-new"), hint: t("key-ctrl-n"), run: newArchive },
    ...(tab
      ? [
          { id: "extract", label: t("palette-extract", { name }), hint: t("key-ctrl-e"), run: extract },
          { id: "test", label: t("palette-test", { name }), run: () => testArchive(tab) },
          ...(folders && !earlier ? [{ id: "open-folder", label: t("palette-open-folder", { name }), run: () => void openTabAsFolder(tab) }] : []),
          { id: "add-files", label: t("palette-add-files", { name }), disabled: blocked, run: () => void pickAndAdd(tab, false) },
          { id: "add-folder", label: t("palette-add-folder", { name }), disabled: blocked, run: () => void pickAndAdd(tab, true) },
          { id: "update", label: t("palette-update", { name }), disabled: blocked, run: () => void pickAndUpdate(tab) },
          { id: "rename", label: t("palette-rename", { name }), hint: t("key-f2"), disabled: blocked, run: () => browserOf(tab.id)?.rename() },
          { id: "delete", label: t("palette-delete", { name }), hint: t("key-del"), disabled: blocked, run: () => browserOf(tab.id)?.remove() },
          { id: "convert", label: t("palette-convert", { name }), run: () => show({ kind: "convert", tab: tab.id }) },
          { id: "info", label: t("palette-info", { name }), run: () => show({ kind: "info", tab: tab.id }) },
          { id: "encoding", label: t("palette-encoding", { name }), run: () => show({ kind: "encoding", tab: tab.id }) },
          ...(encryptedBhive(tab.info) && !earlier ? [{ id: "protection", label: t("palette-protection", { name }), run: () => show({ kind: "protection", tab: tab.id }) }] : []),
          ...(tab.info?.format === "bhive" ? [{ id: "sign", label: t("palette-sign", { name }), disabled: blocked, run: () => show({ kind: "sign", tab: tab.id }) }] : []),
          // A .bhive's recovery data (docs/M17.md §5): added on its own tab, as an edit is.
          ...(tab.info?.format === "bhive" && !earlier
            ? [
                { id: "recovery-data", label: t("palette-recovery-data", { name }), disabled: blocked, run: () => show({ kind: "recovery-data", tab: tab.id }) },
                { id: "repair", label: t("palette-repair", { name }), run: () => openRepair(tab) },
              ]
            : []),
          { id: "close", label: t("palette-close", { name }), hint: t("key-ctrl-w"), run: () => useArchives.getState().close(tab.id) },
        ]
      : []),
    { id: "bench", label: t("palette-bench"), run: () => show({ kind: "bench", file: tab?.path }) },
    { id: "settings", label: t("palette-settings"), hint: t("key-ctrl-comma"), run: openSettings },
    ...themeActions(theme, (e) => toastError(e, t("settings-theme"))),
    { id: "about", label: t("palette-about"), run: () => show({ kind: "about" }) },
  ];

  const onCommand = (c: GuiCommand) => {
    if (c.name === "archive.extract" && tab) return extract();
    if (c.name === "archive.create") return newArchive();
    if (c.name === "archive.add" && tab && !blocked) return show({ kind: "add", tab: tab.id, inputs: [], dir: tab.dir });
    if (c.name === "archive.update" && tab) return blocked ? toastInfo(t("app-update-title"), blocked) : void pickAndUpdate(tab);
    // A .bhive's versions, compacting and cutting back an edit cut short are in its info, which
    // asks before it writes; mending from recovery data has a dialog of its own.
    if (c.name === "archive.repair" && tab) return openRepair(tab);
    if ((c.name === "archive.versions" || c.name === "archive.compact") && tab) return show({ kind: "info", tab: tab.id });
    if (c.name === "archive.recovery_data" && tab) {
      if (tab.info?.format === "bhive" && !blocked) return show({ kind: "recovery-data", tab: tab.id });
      return toastInfo(
        t("app-recovery-data-title"),
        tab.info?.format === "bhive"
          ? (blocked ?? t("app-recovery-data-not-now", { name }))
          : tab.info
            ? t("app-recovery-data-only-bhive", { name, format: tab.info.format })
            : t("app-still-reading", { name }),
      );
    }
    if (c.name === "archive.convert" && tab) return show({ kind: "convert", tab: tab.id });
    if (c.name === "archive.test" && tab) return testArchive(tab);
    if (c.name === "archive.info" && tab) return show({ kind: "info", tab: tab.id });
    if (c.name === "bench.run") return show({ kind: "bench", file: tab?.path });
    // As the toolbar and the start view offer it: ProjFS offered first, the tab's way in kept.
    if (c.name === "folder.open") return void (tab && !earlier ? openTabAsFolder(tab) : pickAndOpenAsFolders());
    // The tab's folder, or the only one, closes asking about added files; with several the form
    // asks which, and closes it the same way (SchemaForm).
    if (c.name === "folder.close") {
      void closeFromPalette(tab).then((how) => how === "form" && show({ kind: "form", command: c.name }));
      return;
    }
    // As the toolbar offers them: Who can open this for an encrypted .bhive, Sign for any .bhive.
    if ((c.name === "archive.protection" || c.name === "archive.protect") && tab) {
      if (earlier) return toastInfo(t("app-protection-title"), t("app-protection-earlier", { name }));
      if (encryptedBhive(tab.info)) return show({ kind: "protection", tab: tab.id });
      return toastInfo(t("app-protection-title"), tab.info ? t("app-protection-not-encrypted", { name }) : t("app-still-reading", { name }));
    }
    if (c.name === "archive.sign" && tab) {
      if (tab.info?.format === "bhive" && !blocked) return show({ kind: "sign", tab: tab.id });
      return toastInfo(
        t("app-sign-title"),
        tab.info?.format === "bhive"
          ? (blocked ?? t("app-sign-not-now", { name }))
          : tab.info
            ? t("app-sign-only-bhive", { name, format: tab.info.format })
            : t("app-still-reading", { name }),
      );
    }
    if (c.name.startsWith("keys.") || c.name === "certificates.list") return openSettings();
    if (takesOnlyArchive(c) && tab) {
      useJobs
        .getState()
        .track(c.name as "archive.test", { archive: tab.path, ...archiveArgs(tab) }, { title: `${c.name} ${tab.name}`, tab: tab.id })
        .catch((e) => toastError(e, c.name));
      return;
    }
    show({ kind: "form", command: c.name });
  };

  const dialogTab = dialog && "tab" in dialog ? tabs.find((x) => x.id === dialog.tab) : undefined;
  const formCommand = dialog?.kind === "form" ? commands.find((c) => c.name === dialog.command) : undefined;

  return (
    <div className="flex h-full flex-col">
      <TabStrip onOpen={() => void chooseArchives()} onNew={newArchive} />
      <UpdateBanner />
      {tab ? (
        <Browser key={tab.id} tab={tab} />
      ) : (
        <Welcome
          dragging={dragging !== false}
          onOpen={() => void chooseArchives()}
          onNew={newArchive}
          onSettings={openSettings}
          onOpenAsFolder={folders ? () => void pickAndOpenAsFolders() : undefined}
        />
      )}
      <JobsPanel />

      {tab && dragging && (
        <div className="pointer-events-none fixed inset-0 z-30 flex items-center justify-center bg-amber-wash/60">
          <p className="rounded-[8px] border border-amber-fill bg-panel px-5 py-3 text-[15px] font-semibold">
            {dragging === "entries" ? (blocked ? t("app-drop-cant-edit", { name: tab.name }) : t("app-drop-add", { name: tab.name })) : t("app-drop-open")}
          </p>
        </div>
      )}

      {dialog?.kind === "extract" && dialogTab && <ExtractDialog tab={dialogTab} entries={dialog.entries} note={dialog.note} onClose={closeDialog} />}
      {dialog?.kind === "create" && <CreateDialog inputs={dialog.inputs} note={dialog.note} onClose={closeDialog} />}
      {dialog?.kind === "add" && dialogTab && <AddDialog tab={dialogTab} inputs={dialog.inputs} dir={dialog.dir} onClose={closeDialog} />}
      {dialog?.kind === "update" && dialogTab && <UpdateDialog tab={dialogTab} folder={dialog.folder} onClose={closeDialog} />}
      {dialog?.kind === "convert" && dialogTab && <CreateDialog inputs={[]} source={dialogTab} onClose={closeDialog} />}
      {dialog?.kind === "info" && dialogTab && <InfoDialog tab={dialogTab} onClose={closeDialog} />}
      {dialog?.kind === "encoding" && dialogTab && <EncodingDialog tab={dialogTab} onClose={closeDialog} />}
      {dialog?.kind === "protection" && dialogTab && (
        <Suspense fallback={null}>
          <WhoCanOpenDialog tab={dialogTab} onClose={closeDialog} />
        </Suspense>
      )}
      {dialog?.kind === "sign" && dialogTab && (
        <Suspense fallback={null}>
          <SignDialog tab={dialogTab} initial={dialog.sign} note={dialog.note} onClose={closeDialog} />
        </Suspense>
      )}
      {dialog?.kind === "repair" && dialogTab && <RepairDialog tab={dialogTab} onClose={closeDialog} />}
      {dialog?.kind === "recovery-data" && dialogTab && <AddRecoveryDataDialog tab={dialogTab} onClose={closeDialog} />}
      {dialog?.kind === "about" && <About onClose={closeDialog} />}
      {dialog?.kind === "report" && <ReportDialog title={dialog.title} error={dialog.error} onClose={closeDialog} />}
      {dialog?.kind === "settings" && (
        <Suspense fallback={null}>
          <SettingsDialog onClose={closeDialog} />
        </Suspense>
      )}
      {dialog?.kind === "bench" && (
        <Suspense fallback={null}>
          <BenchDialog file={dialog.file} onClose={closeDialog} />
        </Suspense>
      )}
      {formCommand && (
        <FormDialog
          command={formCommand}
          defaults={tab && "archive" in ((formCommand.input_schema.properties ?? {}) as object) ? { archive: tab.path } : {}}
          onClose={closeDialog}
        />
      )}

      <Palette open={palette} onOpenChange={setPalette} actions={actions} onCommand={onCommand} />
      <Prompts />
      <FolderPrompts />
      <RecoveryKeyDialog />
      <ChangedPrompt />
      <RunPrompt />
      <Toasts />
    </div>
  );
}
