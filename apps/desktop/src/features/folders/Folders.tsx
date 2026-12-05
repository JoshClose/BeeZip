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
import { baseName, describeError } from "../../lib/format";

/** The start view's open folders, read again whenever the window comes to the front: folders
 * open and close from Explorer's menu too. Nothing shows while none is open. */
export function OpenFolders() {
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
    <section className="w-full" aria-label="Open folders">
      <h2 className="mb-1.5 text-[13px] font-semibold">Open as folders</h2>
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
                  {f.mode === "extracted" ? `A copy of ${f.archive}` : f.archive}
                </p>
                {left && <p className="text-[12px] text-muted">{left}</p>}
              </div>
              <Button size="sm" onClick={() => showFolder(f)} aria-label={`Open ${f.name}`} title={`Open ${f.path} in Explorer`}>
                Open
              </Button>
              <Button size="sm" onClick={() => void closeListed(f)} disabled={busy} aria-label={`Close ${f.name}`} title="Close: the folder goes">
                {busy ? "Closing…" : "Close"}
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
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => q.answer("cancel")}
      title={`Open ${baseName(q.archive)} as a folder`}
      description="Windows can show archives as folders with its Projected File System, an optional feature. Turn it on? (Windows asks for permission.)"
      footer={
        <>
          <Button onClick={() => q.answer("cancel")}>Cancel</Button>
          <span className="flex-1" />
          <Button onClick={() => q.answer("extract")}>Extract instead</Button>
          <Button variant="primary" autoFocus onClick={() => q.answer("turn-on")}>
            Turn on
          </Button>
        </>
      }
    >
      <p className="pb-1 text-[12px] text-muted">Extract instead puts a copy of the archive in the folder: it takes the disk space, and Close removes it.</p>
    </Dialog>
  );
}

/** What each reason ProjFS can't show the archive says. */
const NO_PROJFS: Record<Q<"copy">["why"], { title: string; body: string }> = {
  restart: {
    title: "Windows needs to restart first",
    body: "Its Projected File System is turned on, and shows archives as folders once Windows restarts.",
  },
  declined: {
    title: "The Projected File System wasn't turned on",
    body: "Windows didn't get permission to turn it on.",
  },
  unsupported: {
    title: "This Windows can't show archives as folders",
    body: "Its Projected File System isn't available here.",
  },
  failed: {
    title: "Couldn't use the Projected File System",
    body: "",
  },
};

/** ProjFS can't show the archive: say why, and offer a copy instead. */
function CopyPrompt({ q }: { q: Q<"copy"> }) {
  const { title, body } = NO_PROJFS[q.why];
  const error = q.error ? describeError(q.error) : undefined;
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => q.answer("cancel")}
      title={title}
      description={`${body}${body ? " " : ""}BeeZip can extract a copy of ${baseName(q.archive)} into the folder instead.`}
      footer={
        <>
          <Button onClick={() => q.answer("cancel")}>Cancel</Button>
          <Button variant="primary" autoFocus onClick={() => q.answer("extract")}>
            Extract instead
          </Button>
        </>
      }
    >
      {error && (
        <p className="selectable pb-1 break-words text-danger">
          {error.code}: {error.message}
        </p>
      )}
      <p className="pb-1 text-[12px] text-muted">The copy takes the disk space, and Close removes it.</p>
    </Dialog>
  );
}

/** The folder has files the person added or changed: move them, delete them, keep them beside
 * it, or put them into the archive when BeeZip can change it (§3.6). Short labels, so the
 * buttons fit one row in a job window too; the text says where Keep puts them, and what Put in
 * archive does. */
function AddedPrompt({ q }: { q: Q<"added"> }) {
  const items = addedItems(q.added, q.canPut);
  const shown = items.slice(0, ADDED_SHOWN);
  const more = items.length - shown.length;
  const them = q.added.files === 1 ? "it" : "them";
  const archive = q.archive ? baseName(q.archive) : "the archive";
  const out = q.added.gone.length > 0 ? ", and takes what's gone from the folder out of it" : "";
  const moveTo = async () => {
    const to = await pickFolder({ directory: true, title: `Move the files from ${q.name} to` }).catch(() => null);
    if (typeof to === "string") q.answer({ added: "move", move_to: to });
  };
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => q.answer("cancel")}
      title={`Close ${q.name}?`}
      description={addedQuestion(q.added)}
      footer={
        <>
          <Button onClick={() => q.answer("cancel")}>Cancel</Button>
          <span className="flex-1" />
          <Button variant="danger" onClick={() => q.answer({ added: "delete" })}>
            Delete
          </Button>
          <Button onClick={() => q.answer({ added: "keep" })}>Keep</Button>
          {q.canPut && <Button onClick={() => q.answer({ added: "archive" })}>Put in archive</Button>}
          <Button variant="primary" autoFocus onClick={() => void moveTo()}>
            Move…
          </Button>
        </>
      }
    >
      <ul className="selectable pb-1 pl-3 font-mono text-[12px]" aria-label="Your files">
        {shown.map((item) => (
          <li key={item} className="truncate" title={item}>
            {item}
          </li>
        ))}
      </ul>
      {more > 0 && <p className="pb-1 text-[12px] text-muted">and {more.toLocaleString()} more</p>}
      <p className="pt-1 pb-1 text-[12px] text-muted">
        Keep puts {them} in “{addedFolderName(q.name)}”, beside the folder. Move… puts {them} in a folder you choose.
        {q.canPut && ` Put in archive puts ${them} into ${archive}${out}.`}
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
