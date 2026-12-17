// One archive's view: breadcrumb and actions, folder tree, entry table, preview.
import { open as pickFiles } from "@tauri-apps/plugin-dialog";
import { ArrowRightLeft, ArrowUp, ChevronRight, FilePlus2, FolderOutput, FolderPlus, FolderSymlink, FolderSync, Info, LockKeyhole, PackageOpen, PencilLine, RotateCw, ShieldCheck, Signature, Trash2, TriangleAlert } from "lucide-react";
import { type KeyboardEvent, type MouseEvent, type ReactNode, useCallback, useEffect, useRef } from "react";
import { Button } from "../../components/ui/button";
import { Splitter } from "../../components/ui/splitter";
import type { EntryInfo } from "../../gen/commands";
import { archiveArgs, type Tab, useArchives, viewArgs } from "../../lib/archives";
import { startDrag } from "../../lib/drag";
import { editBlocked, registerBrowser, type SelectionByPath } from "../../lib/edit";
import { foldersHere, openTabAsFolder } from "../../lib/folders";
import { archiveParent, describeError, formatSize, normalize, showError } from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { openEntry } from "../../lib/opened";
import { fit, MIN_WIDTHS, PREVIEW_FROM, usePanes, widest } from "../../lib/panes";
import { encryptedBhive } from "../../lib/protection";
import { useSize } from "../../lib/size";
import { startup } from "../../lib/startup";
import { clearDamage, damageLine, noteDamage, opensWithRecover, withoutHint } from "../../lib/recovery";
import { toastError, toastInfo, useToasts } from "../../lib/toasts";
import { useUi } from "../../lib/ui";
import { deleteSelection } from "../edit/confirmDelete";
import { cancelRename, saveRename, startRename } from "../edit/rename";
import { pickAndUpdate } from "../edit/UpdateDialog";
import { Preview } from "../preview/Preview";
import { SignatureLine } from "../protection/Signatures";
import { DamageLine, OpenFailedRepair } from "../recovery/DamageLine";
import { EntryTable } from "./EntryTable";
import { FolderTree } from "./FolderTree";
import { click, count, moveTo, NONE, type Selection, selectAll } from "./select";
import { useListing } from "./useListing";

/** The archive paths the selection names, for `archive.extract --entries`. */
export function selectedPaths(tab: Tab, loaded: Map<number, EntryInfo>): string[] {
  if (tab.all) return tab.dir ? [tab.dir] : [];
  return tab.selected
    .map((i) => loaded.get(i))
    .filter((e): e is EntryInfo => e !== undefined)
    .map((e) => normalize(e.path));
}

/** Picks files or a folder, then opens the add dialog with them, into the folder shown. */
export async function pickAndAdd(tab: Tab, directory: boolean) {
  const picked = await pickFiles({ multiple: true, directory, title: t(directory ? "browser-pick-folder-title" : "browser-pick-files-title", { name: tab.name }) });
  const inputs = picked === null ? [] : Array.isArray(picked) ? picked : [picked];
  if (inputs.length > 0) useUi.getState().show({ kind: "add", tab: tab.id, inputs, dir: tab.dir });
}

/** A tab's entry, opened with its app or as a tab (docs/M5.md §8.3); an earlier version's
 * tab opens that version's (docs/M15.md §5). */
export function openFile(tab: Tab, entry: EntryInfo) {
  openEntry(tab, entry).catch((e) => toastError(e, t("job-opening", { name: entry.path })));
}

/** A disabled command still says why on hover: a disabled button gets no pointer events. */
function Why({ reason, children }: { reason?: string; children: ReactNode }) {
  return reason ? (
    <span title={reason} className="inline-flex">
      {children}
    </span>
  ) : (
    children
  );
}

/** Runs `archive.test` on a tab's archive, from the toolbar or the palette. A .bhive's recovery
 * data may find damage its entries' checksums don't, and says whether it can mend it: the tab
 * then shows a line with Repair… (docs/M17.md §5). */
export function testArchive(tab: Tab) {
  useJobs
    .getState()
    .track("archive.test", { archive: tab.path, ...archiveArgs(tab), ...viewArgs(tab) }, { title: t("job-testing", { name: tab.name }), tab: tab.id })
    .then(
      (out) => {
        const check = out.recovery_data;
        if (check?.damaged) {
          useArchives.getState().update(tab.id, { damage: { check } });
          useToasts.getState().push({ tone: "error", title: t("browser-test-damaged", { name: tab.name }), body: t("browser-test-damaged-body", { damage: damageLine(check) }) });
          return;
        }
        clearDamage(tab.path);
        // A format that stores no checksums (a CHM, a compound file): the note says what was checked.
        const checked = t("browser-test-checked", { count: out.entries, size: formatSize(out.bytes) });
        toastInfo(t("browser-test-ok", { name: tab.name }), out.note ? t("browser-test-checked-note", { checked, note: out.note }) : checked);
      },
      (e) => {
        // A .bhive with recovery data: the tab's line says what it can do, with Repair… for the
        // engine's `beezip repair`.
        const damaged = noteDamage(tab, e);
        toastError(damaged ? withoutHint(e) : e, t("job-testing", { name: tab.name }));
      },
    );
}

function Breadcrumb({ tab }: { tab: Tab }) {
  const t = useT();
  const setDir = useArchives((s) => s.setDir);
  const parts = tab.dir ? tab.dir.split("/") : [];
  return (
    <nav className="flex min-w-0 items-center gap-0.5" aria-label={t("browser-path")}>
      <Button size="icon" variant="ghost" disabled={!tab.dir} onClick={() => setDir(tab.id, archiveParent(tab.dir))} aria-label={t("browser-up")} title={t("browser-up-title")}>
        <ArrowUp />
      </Button>
      <button className="truncate rounded px-1.5 py-0.5 font-semibold hover:bg-sunken" onClick={() => setDir(tab.id, "")}>
        {tab.name}
      </button>
      {parts.map((p, i) => (
        <span key={i} className="flex min-w-0 items-center gap-0.5">
          <ChevronRight className="size-3.5 shrink-0 text-muted" />
          <button className="truncate rounded px-1.5 py-0.5 hover:bg-sunken" onClick={() => setDir(tab.id, parts.slice(0, i + 1).join("/"))}>
            {p}
          </button>
        </span>
      ))}
    </nav>
  );
}

export function Browser({ tab }: { tab: Tab }) {
  const t = useT();
  const update = useArchives((s) => s.update);
  const setDir = useArchives((s) => s.setDir);
  const setSort = useArchives((s) => s.setSort);
  const show = useUi((s) => s.show);
  const listing = useListing(tab);
  const total = listing.total ?? 0;
  const ready = listing.total !== undefined;

  // Info, for the solid-archive note and the status line, once the first page is in.
  useEffect(() => {
    if (!ready || tab.info) return;
    useJobs
      .getState()
      .track("archive.info", { archive: tab.path, ...archiveArgs(tab), ...viewArgs(tab) }, { title: t("job-reading", { name: tab.name }), quiet: true, tab: tab.id })
      .then((info) => update(tab.id, { info }), () => {});
  }, [ready, tab.id, tab.path, tab.name, tab.info, tab.password, tab.encoding, tab.atVersion, update, t]);

  const selection: Selection = { selected: tab.selected, all: tab.all, anchor: tab.anchor, focus: tab.focus };

  const apply = useCallback(
    (sel: Selection) => {
      // One file selected shows it; one folder clears the pane; several keep what it shows.
      const one = !sel.all && sel.selected.length === 1 ? listing.row(sel.selected[0]) : undefined;
      const preview = one ? (one.kind === "dir" ? undefined : one) : tab.preview;
      update(tab.id, { ...sel, preview, reselect: undefined, renaming: undefined });
    },
    [listing, tab.id, tab.preview, update],
  );

  // The selection by path, for an edit to find again afterwards.
  const byPath = useCallback((): SelectionByPath => {
    const current = useArchives.getState().tabs.find((x) => x.id === tab.id);
    if (!current) return { all: false, paths: [] };
    const rows = listing.loaded();
    const paths = current.selected.map((i) => rows.get(i)).filter((e): e is EntryInfo => e !== undefined).map((e) => normalize(e.path));
    return { all: current.all, paths };
  }, [listing, tab.id]);

  // After an edit, the listing comes back with the rows that were selected (docs/M5.md §8.1).
  useEffect(() => {
    if (!tab.reselect || !ready || listing.stale) return;
    const want = new Set(tab.reselect);
    const found = [...listing.loaded()].filter(([, e]) => want.has(normalize(e.path))).map(([i]) => i);
    const one = found.length === 1 ? listing.row(found[0]) : undefined;
    update(tab.id, {
      reselect: undefined,
      selected: found,
      anchor: found[0],
      focus: found[0],
      preview: one && one.kind !== "dir" ? one : undefined,
    });
  }, [tab.reselect, ready, listing, tab.id, update]);

  const blocked = editBlocked(tab);
  // An earlier version of a .bhive, read-only (docs/M15.md §5).
  const earlier = tab.atVersion !== undefined;
  const history = tab.info?.history;

  const open = (index: number) => {
    const e = listing.row(index);
    if (e?.kind === "dir") setDir(tab.id, normalize(e.path));
    else if (e) openFile(tab, e);
  };

  /** The row F2 and the toolbar rename: the focused one, else the one selected. */
  const renameRow = (): number | undefined => {
    if (selection.focus !== undefined && (tab.all || tab.selected.includes(selection.focus))) return selection.focus;
    return !tab.all && tab.selected.length === 1 ? tab.selected[0] : undefined;
  };
  const rename = () => {
    const i = renameRow();
    if (i !== undefined) startRename(tab, i, listing.row(i)?.path);
  };
  const remove = () => {
    if (!blocked) void deleteSelection(tab, count(selection, total), byPath());
  };

  const extract = () => show({ kind: "extract", tab: tab.id, entries: selectedPaths(tab, listing.loaded()) });

  // The palette's Rename, Delete and Extract, and Ctrl+E, act through the browser, which has the rows.
  const latest = useRef({ selection: byPath, rename, remove, extract });
  latest.current = { selection: byPath, rename, remove, extract };
  useEffect(
    () =>
      registerBrowser(tab.id, {
        selection: () => latest.current.selection(),
        rename: () => latest.current.rename(),
        remove: () => latest.current.remove(),
        extract: () => latest.current.extract(),
      }),
    [tab.id],
  );

  const onClick = (index: number, e: MouseEvent) => apply(click(selection, index, { ctrl: e.ctrlKey || e.metaKey, shift: e.shiftKey }));

  const onKeyDown = (e: KeyboardEvent<HTMLDivElement>) => {
    const at = selection.focus ?? -1;
    const page = 20;
    const go = (to: number) => {
      e.preventDefault();
      apply(moveTo(selection, to, total, e.shiftKey));
    };
    switch (e.key) {
      case "ArrowDown":
        return go(at + 1);
      case "ArrowUp":
        return go(Math.max(0, at - 1));
      case "PageDown":
        return go(at + page);
      case "PageUp":
        return go(at - page);
      case "Home":
        return go(0);
      case "End":
        return go(total - 1);
      case "Enter":
        e.preventDefault();
        if (at >= 0) open(at);
        return;
      case "Backspace":
        e.preventDefault();
        if (tab.dir) setDir(tab.id, archiveParent(tab.dir));
        return;
      case "Escape":
        return apply(NONE);
      case "a":
        if (e.ctrlKey || e.metaKey) {
          e.preventDefault();
          apply(selectAll(selection));
        }
        return;
      case "Delete":
        e.preventDefault();
        remove();
        return;
      case "F2":
        e.preventDefault();
        if (!blocked) rename();
        return;
    }
  };

  /** A `dragstart` on row `index`: the selection, as it is now, goes out to Explorer (docs/M6.md §8.4). */
  const dragOut = (index: number) => {
    const current = useArchives.getState().tabs.find((x) => x.id === tab.id);
    if (!current || !(current.all || current.selected.includes(index))) return;
    const rows = listing.loaded();
    const picked = current.selected.map((i) => rows.get(i)).filter((e): e is EntryInfo => e !== undefined);
    void startDrag(current, current.all ? { all: true } : { all: false, rows: picked });
  };
  // Explorer is Windows's; elsewhere rows don't drag.
  const canDrag = startup().platform === "windows";
  const selected = count(selection, total);

  // The panes' widths: the ones dragged to, narrowed to fit the row as it is now.
  const panes = usePanes();
  const [rowRef, { width: row }] = useSize<HTMLDivElement>();
  const hasPreview = row === 0 || row >= PREVIEW_FROM;
  const shown = fit(panes, row, hasPreview);

  let table;
  if (listing.error && !ready) {
    // A .bhive with recovery data offers Repair… below, rather than `beezip repair`.
    const shownError = withoutHint(listing.error);
    const { code } = describeError(shownError);
    table = (
      <div className="flex flex-1 flex-col items-center justify-center gap-3 p-8 text-center">
        <p className="font-semibold">{code === "Cancelled" ? t("browser-listing-cancelled") : t("browser-couldnt-open", { name: tab.name })}</p>
        {code !== "Cancelled" && <p className="selectable max-w-[60ch] text-muted">{showError(shownError)}</p>}
        <div className="flex gap-2">
          <Button onClick={() => update(tab.id, (x) => ({ version: x.version + 1 }))}>
            <RotateCw /> {t("browser-list-again")}
          </Button>
        </div>
        {opensWithRecover(listing.error) && tab.atVersion === undefined && !tab.recover && (
          // Its end is missing (the last volume, or a download cut short): the records before
          // its cells still list what is there (docs/bhive.md §8).
          <div className="flex max-w-[60ch] flex-col items-center gap-2">
            <p className="text-muted">{t("browser-open-left-hint")}</p>
            <Button onClick={() => update(tab.id, (x) => ({ recover: true, info: undefined, version: x.version + 1 }))}>
              <PackageOpen /> {t("browser-open-left")}
            </Button>
          </div>
        )}
        <OpenFailedRepair tab={tab} error={listing.error} />
      </div>
    );
  } else if (!ready) {
    table = <p className="p-4 text-muted">{t("browser-opening", { name: tab.name })}</p>;
  } else {
    table = (
      <EntryTable
        total={total}
        row={listing.row}
        ensure={listing.ensure}
        sort={tab.sort}
        reverse={tab.reverse}
        selection={selection}
        onSort={(key) => setSort(tab.id, key)}
        onClick={onClick}
        onOpen={open}
        onKeyDown={onKeyDown}
        onDragOut={canDrag ? dragOut : undefined}
        renaming={tab.renaming}
        onRenameSave={(name) => void saveRename(tab, name)}
        onRenameCancel={() => cancelRename(tab)}
      />
    );
  }

  return (
    <div className="flex min-h-0 flex-1 flex-col">
      <div className="flex h-11 shrink-0 items-center justify-between gap-3 border-b border-rule px-2">
        <Breadcrumb tab={tab} />
        <div className="flex shrink-0 items-center gap-1.5">
          <Button variant="primary" onClick={extract} disabled={!ready} title={t("browser-extract-title")}>
            <FolderOutput /> {selected > 0 ? t("browser-extract-selected", { count: selected }) : t("browser-extract-all")}
          </Button>
          <Button onClick={() => testArchive(tab)} disabled={!ready} title={t("browser-test-title")}>
            <ShieldCheck /> {t("browser-test")}
          </Button>
          {/* Windows only, and the archive as it is now, not an earlier version (docs/M18.md §4). */}
          {foldersHere() && !earlier && (
            <Button size="icon" onClick={() => void openTabAsFolder(tab)} disabled={!ready} aria-label={t("browser-open-folder")} title={t("browser-open-folder-title")}>
              <FolderSymlink />
            </Button>
          )}
          <Button size="icon" onClick={() => show({ kind: "info", tab: tab.id })} disabled={!ready} aria-label={t("browser-info")} title={t("browser-info")}>
            <Info />
          </Button>
          <span className="mx-1 h-5 w-px bg-rule" aria-hidden />
          <Why reason={blocked}>
            <Button size="icon" onClick={() => void pickAndAdd(tab, false)} disabled={!!blocked} aria-label={t("browser-add-files")} title={t("browser-add-files")}>
              <FilePlus2 />
            </Button>
          </Why>
          <Why reason={blocked}>
            <Button size="icon" onClick={() => void pickAndAdd(tab, true)} disabled={!!blocked} aria-label={t("browser-add-folder")} title={t("browser-add-folder")}>
              <FolderPlus />
            </Button>
          </Why>
          <Why reason={blocked}>
            <Button size="icon" onClick={() => void pickAndUpdate(tab)} disabled={!!blocked} aria-label={t("browser-update")} title={t("browser-update")}>
              <FolderSync />
            </Button>
          </Why>
          <Why reason={blocked}>
            <Button size="icon" onClick={rename} disabled={!!blocked || renameRow() === undefined} aria-label={t("browser-rename")} title={t("browser-rename-title")}>
              <PencilLine />
            </Button>
          </Why>
          <Why reason={blocked}>
            <Button size="icon" variant="danger" onClick={remove} disabled={!!blocked || selected === 0} aria-label={t("browser-delete")} title={t("browser-delete-title")}>
              <Trash2 />
            </Button>
          </Why>
          <Button size="icon" onClick={() => show({ kind: "convert", tab: tab.id })} disabled={!ready} aria-label={t("browser-convert")} title={t("browser-convert-title")}>
            <ArrowRightLeft />
          </Button>
          {tab.info?.format === "bhive" && (
            <>
              <span className="mx-1 h-5 w-px bg-rule" aria-hidden />
              {encryptedBhive(tab.info) && !earlier && (
                <Button size="icon" onClick={() => show({ kind: "protection", tab: tab.id })} aria-label={t("app-protection-title")} title={t("app-protection-title")}>
                  <LockKeyhole />
                </Button>
              )}
              <Why reason={blocked}>
                <Button size="icon" onClick={() => show({ kind: "sign", tab: tab.id })} disabled={!!blocked} aria-label={t("browser-sign")} title={t("browser-sign-title")}>
                  <Signature />
                </Button>
              </Why>
            </>
          )}
        </div>
      </div>
      <SignatureLine tab={tab} />
      <DamageLine tab={tab} />
      <div ref={rowRef} className="flex min-h-0 flex-1">
        <aside className="min-w-0 shrink-0" style={{ width: shown.tree }}>
          {ready && <FolderTree tab={tab} ready={ready} />}
        </aside>
        <Splitter
          label={t("browser-resize-tree")}
          size={shown.tree}
          min={MIN_WIDTHS.tree}
          max={widest("tree", shown, row, hasPreview)}
          side="before"
          onResize={(w) => panes.resize("tree", w)}
          onDone={panes.save}
          onReset={() => panes.reset("tree")}
        />
        <main
          data-drop="entries"
          className={`flex min-w-0 flex-1 flex-col bg-panel transition-opacity ${listing.stale ? "opacity-60" : ""}`}
          aria-busy={listing.stale}
        >
          {table}
        </main>
        {hasPreview && (
          <>
            <Splitter
              label={t("browser-resize-preview")}
              size={shown.preview}
              min={MIN_WIDTHS.preview}
              max={widest("preview", shown, row, hasPreview)}
              side="after"
              onResize={(w) => panes.resize("preview", w)}
              onDone={panes.save}
              onReset={() => panes.reset("preview")}
            />
            <aside className="min-w-0 shrink-0" style={{ width: shown.preview }}>
              <Preview tab={tab} />
            </aside>
          </>
        )}
      </div>
      <div className="tabular flex h-6 shrink-0 items-center gap-4 border-t border-rule px-3 text-[12px] text-muted">
        <span>{ready ? t("browser-items", { count: total }) : ""}</span>
        {selected > 0 && <span>{t("browser-selected", { count: selected })}</span>}
        {earlier && (
          <span className="shrink-0">
            {history ? t("browser-version-of", { version: history.version, versions: history.versions }) : t("browser-version", { version: tab.atVersion ?? 0 })}
          </span>
        )}
        {history?.cut_short !== undefined && (
          <button className="flex shrink-0 items-center gap-1 text-danger hover:underline" onClick={() => show({ kind: "info", tab: tab.id })}>
            <TriangleAlert className="size-3.5" /> {t("browser-cut-short")}
          </button>
        )}
        {tab.recover && (
          <span className="flex shrink-0 items-center gap-1 text-danger">
            <TriangleAlert className="size-3.5" /> {t("browser-incomplete")}
          </span>
        )}
        {(tab.info?.missing_volumes || tab.info?.short_volumes) && (
          <button className="flex shrink-0 items-center gap-1 text-danger hover:underline" onClick={() => show({ kind: "info", tab: tab.id })}>
            <TriangleAlert className="size-3.5" /> {t(tab.info.missing_volumes ? "browser-missing-volumes" : "browser-short-volumes")}
          </button>
        )}
        {tab.info?.not_editable && (
          <span className="min-w-0 truncate" title={tab.info.not_editable}>
            {t("browser-not-editable", { reason: tab.info.not_editable })}
          </span>
        )}
        {tab.info && (
          <span className="ml-auto truncate">
            {t("browser-summary", {
              chain: tab.info.chain,
              size: formatSize(tab.info.size),
              packed: formatSize(tab.info.packed_size),
              encrypted: tab.info.encryption !== "none" ? "yes" : "no",
              solid: tab.info.solid ? "yes" : "no",
            })}
          </span>
        )}
      </div>
    </div>
  );
}
