// Archives open as folders (docs/M18.md §4): the start view's list of them, with Open and
// Close, and the questions opening and closing one ask: turning ProjFS on or extracting a copy
// instead (§3.3), and what to do with files the person added (§3.6). The questions show in the
// main window and in a job window alike.
import { getCurrentWindow } from "@tauri-apps/api/window";
import { open as pickFolder } from "@tauri-apps/plugin-dialog";
import { FolderSymlink } from "lucide-react";
import { useEffect } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import {
  ADDED_SHOWN,
  addedFolderName,
  addedItems,
  addedQuestion,
  closeListed,
  type FolderQuestion,
  leftOutLine,
  refreshFolders,
  showFolder,
  useFolders,
} from "../../lib/folders";
import { baseName, showError } from "../../lib/format";
import { useT } from "../../lib/i18n";

/** The start view's open folders, read again whenever the window comes to the front: folders
 * open and close from Explorer's menu too. Nothing shows while none is open. */
export function OpenFolders() {
  const t = useT();
  const folders = useFolders((s) => s.folders);
  const closing = useFolders((s) => s.closing);

  useEffect(() => {
    void refreshFolders();
    let gone = false;
    let unlisten: (() => void) | undefined;
    getCurrentWindow()
      .onFocusChanged(({ payload: focused }) => {
        if (focused) void refreshFolders();
      })
      .then(
        (f) => (gone ? f() : (unlisten = f)),
        () => {},
      );
    return () => {
      gone = true;
      unlisten?.();
    };
  }, []);

  if (folders.length === 0) return null;
  return (
    <section className="w-full" aria-label={t("folders-list")}>
      <h2 className="mb-1.5 text-[13px] font-semibold">{t("folders-heading")}</h2>
      <ul className="divide-y divide-rule rounded-[8px] border border-rule bg-panel">
        {folders.map((f) => {
          const left = leftOutLine(f.left_out);
          const busy = closing[f.name] === true;
          return (
            <li key={f.name} className="flex items-start gap-3 px-3 py-2">
              <FolderSymlink className="mt-0.5 size-4 shrink-0 text-amber" aria-hidden />
              <div className="min-w-0 flex-1">
                <p className="truncate font-semibold" title={f.path}>
                  {f.name}
                </p>
                <p className="truncate text-[12px] text-muted" title={f.archive}>
                  {f.mode === "extracted" ? t("folders-copy-of", { archive: f.archive }) : f.archive}
                </p>
                {left && <p className="text-[12px] text-muted">{left}</p>}
              </div>
              <Button size="sm" onClick={() => showFolder(f)} aria-label={t("folders-open-name", { name: f.name })} title={t("folders-open-in-explorer", { path: f.path })}>
                {t("folders-open")}
              </Button>
              <Button size="sm" onClick={() => void closeListed(f)} disabled={busy} aria-label={t("folders-close-name", { name: f.name })} title={t("folders-close-hint")}>
                {busy ? t("folders-closing-busy") : t("dialog-close")}
              </Button>
            </li>
          );
        })}
      </ul>
    </section>
  );
}

type Q<K extends FolderQuestion["kind"]> = Extract<FolderQuestion, { kind: K }>;

/** ProjFS is off: turn it on, or extract a copy instead (§3.3). */
function OfferPrompt({ q }: { q: Q<"offer"> }) {
  const t = useT();
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => q.answer("cancel")}
      title={t("folders-offer-title", { name: baseName(q.archive) })}
      description={t("folders-offer-description")}
      footer={
        <>
          <Button onClick={() => q.answer("cancel")}>{t("dialog-cancel")}</Button>
          <span className="flex-1" />
          <Button onClick={() => q.answer("extract")}>{t("folders-extract-instead")}</Button>
          <Button variant="primary" autoFocus onClick={() => q.answer("turn-on")}>
            {t("folders-turn-on")}
          </Button>
        </>
      }
    >
      <p className="pb-1 text-[12px] text-muted">{t("folders-offer-note")}</p>
    </Dialog>
  );
}

/** ProjFS can't show the archive: say why (`folders-no-projfs-<why>` and its `-title` in
 * app.ftl), and offer a copy instead. */
function CopyPrompt({ q }: { q: Q<"copy"> }) {
  const t = useT();
  const error = q.error ? showError(q.error) : undefined;
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => q.answer("cancel")}
      title={t(`folders-no-projfs-${q.why}-title`)}
      description={t(`folders-no-projfs-${q.why}`, { name: baseName(q.archive) })}
      footer={
        <>
          <Button onClick={() => q.answer("cancel")}>{t("dialog-cancel")}</Button>
          <Button variant="primary" autoFocus onClick={() => q.answer("extract")}>
            {t("folders-extract-instead")}
          </Button>
        </>
      }
    >
      {error && <p className="selectable pb-1 break-words text-danger">{error}</p>}
      <p className="pb-1 text-[12px] text-muted">{t("folders-copy-note")}</p>
    </Dialog>
  );
}

/** The folder has files the person added or changed: move them, delete them, keep them beside
 * it, or put them into the archive when BeeZip can change it (§3.6). Short labels, so the
 * buttons fit one row in a job window too; the text says where Keep puts them, and what Put in
 * archive does. */
function AddedPrompt({ q }: { q: Q<"added"> }) {
  const t = useT();
  const items = addedItems(q.added, q.canPut);
  const shown = items.slice(0, ADDED_SHOWN);
  const more = items.length - shown.length;
  const count = q.added.files;
  const archive = q.archive ? baseName(q.archive) : t("folders-the-archive");
  const gone = q.added.gone.length > 0 ? "yes" : "no";
  const moveTo = async () => {
    const to = await pickFolder({ directory: true, title: t("folders-move-title", { name: q.name }) }).catch(() => null);
    if (typeof to === "string") q.answer({ added: "move", move_to: to });
  };
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => q.answer("cancel")}
      title={t("folders-close-question", { name: q.name })}
      description={addedQuestion(q.added)}
      footer={
        <>
          <Button onClick={() => q.answer("cancel")}>{t("dialog-cancel")}</Button>
          <span className="flex-1" />
          <Button variant="danger" onClick={() => q.answer({ added: "delete" })}>
            {t("browser-delete")}
          </Button>
          <Button onClick={() => q.answer({ added: "keep" })}>{t("folders-keep")}</Button>
          {q.canPut && <Button onClick={() => q.answer({ added: "archive" })}>{t("folders-put")}</Button>}
          <Button variant="primary" autoFocus onClick={() => void moveTo()}>
            {t("folders-move")}
          </Button>
        </>
      }
    >
      <ul className="selectable pb-1 pl-3 font-mono text-[12px]" aria-label={t("folders-your-files")}>
        {shown.map((item) => (
          <li key={item} className="truncate" title={item}>
            {item}
          </li>
        ))}
      </ul>
      {more > 0 && <p className="pb-1 text-[12px] text-muted">{t("folders-more", { count: more })}</p>}
      <p className="pt-1 pb-1 text-[12px] text-muted">
        {t("folders-added-help", { count, folder: addedFolderName(q.name) })}
        {q.canPut && ` ${t("folders-added-help-put", { count, archive, gone })}`}
      </p>
    </Dialog>
  );
}

/** The question a folder is waiting on, if any. */
export function FolderPrompts() {
  const q = useFolders((s) => s.asking);
  if (!q) return null;
  if (q.kind === "offer") return <OfferPrompt q={q} />;
  if (q.kind === "copy") return <CopyPrompt q={q} />;
  return <AddedPrompt q={q} />;
}
