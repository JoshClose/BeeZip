// Archives open as folders (docs/M18.md §4): "Open as folder" from a tab, the start view and a
// job window, and the start view's list of open folders, each with Open and Close. Windows only.
// Windows' Projected File System (ProjFS) shows the archive as a folder; where it's off, BeeZip
// offers to turn it on (one UAC prompt), or extracts a copy into the folder instead (§3.3).
// Closing a folder the person added files to asks what to do with them (§3.6): keep them, move
// them, delete them, or put them into the archive when BeeZip can change it. Folders left open
// by a crash or a restart go when BeeZip starts (§3.2); the page hears what went.
import { create } from "zustand";
import type { Added, CmdError, FolderCloseInput, FolderCloseOutput, FolderOpenOutput, LeftOut, OpenFolder } from "../gen/commands";
import { keptWayIn, type Tab } from "./archives";
import { run, showFolder as explorerOn } from "./engine";
import { baseName, describeError, isCancelled, samePath } from "./format";
import { pickArchives } from "./formats";
import { listOf, t } from "./i18n";
import { useJobs } from "./jobs";
import { type FoldersCleaned, startup } from "./startup";
import { toastError, toastInfo, useToasts } from "./toasts";

/** Whether this window offers archives as folders: on Windows only (docs/M18.md decision 13). */
export function foldersHere(): boolean {
  return startup().platform === "windows";
}

/** Why ProjFS can't show an archive now, so BeeZip offers a copy instead. */
export type NoProjFs = "restart" | "declined" | "unsupported" | "failed";

/** What to do with the files the person added, as `folder.close` takes it. */
export type AddedAnswer = Pick<FolderCloseInput, "added" | "move_to">;

/** A question about a folder, waiting for its answer. One at a time; a new one cancels the last. */
export type FolderQuestion =
  /** ProjFS is off: turn it on, extract a copy instead, or neither. */
  | { kind: "offer"; archive: string; answer: (a: "turn-on" | "extract" | "cancel") => void }
  /** ProjFS can't show it (`why`; `error` when turning it on or opening failed): extract a copy
   * instead, or not. */
  | { kind: "copy"; archive: string; why: NoProjFs; error?: CmdError; answer: (a: "extract" | "cancel") => void }
  /** The folder has files the person added: closing removes the folder, so where do they go.
   * `canPut` when they could go into its archive, `archive`. */
  | { kind: "added"; name: string; added: Added; archive?: string; canPut: boolean; answer: (a: AddedAnswer | "cancel") => void };

type FoldersState = {
  /** The open folders, by name, as `folder.list` last said. */
  folders: OpenFolder[];
  /** Folders being closed, by name. */
  closing: Record<string, true>;
  /** The person chose a copy instead of ProjFS in this window: later folders are copies too,
   * without asking again, until ProjFS is on. */
  copies: boolean;
  asking?: FolderQuestion;
};

export const useFolders = create<FoldersState>(() => ({ folders: [], closing: {}, copies: false }));

type Answer<K extends FolderQuestion["kind"]> = Parameters<Extract<FolderQuestion, { kind: K }>["answer"]>[0];

/** Asks a question and waits for its answer. */
function ask<K extends FolderQuestion["kind"]>(question: Omit<Extract<FolderQuestion, { kind: K }>, "answer">): Promise<Answer<K>> {
  cancelQuestion();
  return new Promise((resolve) => {
    const answer = (a: Answer<K>) => {
      if (useFolders.getState().asking?.answer === answer) useFolders.setState({ asking: undefined });
      resolve(a);
    };
    useFolders.setState({ asking: { ...question, answer } as unknown as FolderQuestion });
  });
}

/** Answers the question showing, if any, with Cancel: the job window's Cancel. */
export function cancelQuestion() {
  useFolders.getState().asking?.answer("cancel" as never);
}

let listed = 0;

/** Lists the open folders again. A failure leaves the list as it was. */
export async function refreshFolders(): Promise<void> {
  if (!foldersHere()) return;
  const n = ++listed;
  try {
    const out = await run("folder.list", {});
    if (n === listed) useFolders.setState({ folders: out.folders });
  } catch {
    // Nothing to show: the list stays as it was until the next try.
  }
}

/** How the folder shows the archive, once ProjFS's state and the person's answers are in;
 * `undefined` when the person cancelled. */
async function chooseWay(archive: string): Promise<"projfs" | "extract" | undefined> {
  const status = await useJobs.getState().track("folder.status", {}, { title: t("folders-checking-projfs"), quiet: true });
  if (status.projfs === "on") return "projfs";
  if (useFolders.getState().copies) return "extract";
  switch (status.projfs) {
    case "restart_needed":
      return copyInstead(archive, "restart");
    case "unsupported":
      return copyInstead(archive, "unsupported");
    case "off":
      break;
  }
  const offer = await ask<"offer">({ kind: "offer", archive });
  if (offer === "cancel") return undefined;
  if (offer === "extract") {
    useFolders.setState({ copies: true });
    return "extract";
  }
  try {
    const { outcome } = await useJobs.getState().track("folder.enable", {}, { title: t("folders-turning-on-projfs") });
    if (outcome === "on") return "projfs";
    return copyInstead(archive, outcome === "restart_needed" ? "restart" : "declined");
  } catch (e) {
    if (isCancelled(e)) return undefined;
    return copyInstead(archive, "failed", e as CmdError);
  }
}

/** Says why ProjFS can't show the archive and offers a copy instead. */
async function copyInstead(archive: string, why: NoProjFs, error?: CmdError): Promise<"extract" | undefined> {
  const a = await ask<"copy">({ kind: "copy", archive, why, ...(error ? { error } : {}) });
  if (a === "cancel") return undefined;
  useFolders.setState({ copies: true });
  return "extract";
}

/** What opening an archive as a folder takes besides it: the tab whose archive it is (its jobs
 * keep what unlocks it, docs/M14.md §8) and the password the tab keeps (§3.7). */
export type WayIn = { tab?: string; password?: string };

/**
 * Opens `archive` as a folder, and Explorer on it: through ProjFS, or as a copy where ProjFS is
 * off and the person agrees. An encrypted archive opens with the way in given, what the main
 * window kept unlocked, or the job's own Unlock prompt; it goes nowhere but the command's input.
 * Resolves with `folder.open`'s output, or `undefined` when the person cancelled a question.
 */
export async function openAsFolder(archive: string, way: WayIn = {}): Promise<FolderOpenOutput | undefined> {
  const how = await chooseWay(archive);
  if (!how) return undefined;
  const name = baseName(archive);
  const meta = (copy: boolean) => ({ title: t(copy ? "folders-extracting-into" : "folders-opening-as", { name }), tab: way.tab });
  const password = way.password ? { password: way.password } : {};
  if (how === "extract") return useJobs.getState().track("folder.open", { archive, ...password, extract: true, open: true }, meta(true));
  try {
    return await useJobs.getState().track("folder.open", { archive, ...password, open: true }, meta(false));
  } catch (e) {
    // ProjFS went away since it was checked: a copy is still possible.
    if (describeError(e).code !== "BackendUnavailable") throw e;
    if (!(await copyInstead(archive, "failed", e as CmdError))) return undefined;
    return useJobs.getState().track("folder.open", { archive, ...password, extract: true, open: true }, meta(true));
  }
}

/** The files the person added, when `folder.close` refused for them. */
export function addedOf(e: unknown): Added | undefined {
  const err = e as Partial<CmdError> | undefined;
  if (err?.code !== "Conflict") return undefined;
  const added = (err.details as { added?: Partial<Added> } | null | undefined)?.added;
  if (!added || typeof added.files !== "number" || !Array.isArray(added.items)) return undefined;
  const list = (l: unknown) => (Array.isArray(l) ? (l as string[]) : []);
  return { files: added.files, items: added.items, changed: list(added.changed), gone: list(added.gone) };
}

/** Whether the files could go into the archive, and which it is, as that refusal says. */
function putOf(e: unknown): { canPut: boolean; archive?: string } {
  const details = (e as Partial<CmdError> | undefined)?.details as { can_put?: unknown; archive?: unknown } | null | undefined;
  return { canPut: details?.can_put === true, ...(typeof details?.archive === "string" ? { archive: details.archive } : {}) };
}

/**
 * Closes a folder (`folder`: its name or path, as `folder.close` takes it). Files the person
 * added are asked about first. Resolves with `folder.close`'s output, or `undefined` when the
 * person cancelled.
 */
export async function closeFolder(folder: string, title: string, quiet = false): Promise<FolderCloseOutput | undefined> {
  const track = useJobs.getState().track;
  try {
    return await track("folder.close", { folder }, { title, quiet: true });
  } catch (e) {
    const added = addedOf(e);
    if (!added) throw e;
    const answer = await ask<"added">({ kind: "added", name: baseName(folder), added, ...putOf(e) });
    if (answer === "cancel") return undefined;
    return track("folder.close", { folder, ...answer }, { title, quiet });
  }
}

/** What a folder leaves out of its archive, as one quiet line: "3 links and 2 names Windows
 * can't hold aren't shown" (§3.4). */
export function leftOutLine(l: LeftOut): string | undefined {
  const counts: [number, string][] = [
    [l.links, "folders-left-out-links"],
    [l.names, "folders-left-out-names"],
    [l.unsafe_paths, "folders-left-out-unsafe"],
  ];
  const parts = counts.filter(([n]) => n > 0).map(([count, id]) => t(id, { count }));
  if (parts.length === 0) return undefined;
  return t("folders-left-out", { list: listOf(parts), count: l.links + l.names + l.unsafe_paths });
}

/** What opening said: where the folder is, and that a copy is a copy. */
export function openedLine(out: FolderOpenOutput): string {
  const f = out.folder;
  if (out.already_open) return t("folders-open-already", { path: f.path });
  if (f.mode === "extracted") return t("folders-opened-copy", { path: f.path });
  return t("folders-opened-in", { path: f.path });
}

/** Whose the files are, as the person made them: `added`, `changed`, or `both`, which the
 * phrases choose their words by. The archive's own files they replaced or wrote over count as
 * theirs (§3.6). */
function yours(a: Added): "added" | "changed" | "both" {
  const added = a.items.length > 0;
  const changed = a.changed.length > 0;
  return added && changed ? "both" : changed ? "changed" : "added";
}

/** What closing did with the files the person added or changed: "The file you added was
 * deleted", "3 files you added or changed were moved to …", "… were put into photos.zip", or
 * kept because they couldn't go into it, and why. None when there were none. */
export function addedFilesLine(out: FolderCloseOutput): string | undefined {
  const count = out.added.files;
  if (count === 0) return undefined;
  const subject = t("folders-added-subject", { count, whose: yours(out.added) });
  const archive = baseName(out.archive);
  if (out.in_archive) return t("folders-added-put", { subject, count, archive });
  if (out.not_in_archive && out.added_to) return t("folders-added-moved-instead", { subject, count, folder: out.added_to, archive, why: out.not_in_archive });
  return out.added_to ? t("folders-added-moved", { subject, count, folder: out.added_to }) : t("folders-added-deleted", { subject, count });
}

/** What closing said, for a job's result: that the folder closed, and what became of the files
 * the person added or changed. */
export function closedLine(out: FolderCloseOutput): string {
  const line = addedFilesLine(out);
  return line ? t("folders-closed-line", { name: out.name, line }) : t("folders-closed", { name: out.name });
}

/** The question's words about the files the person added or changed: "This folder has 3
 * files you added or changed." */
export function addedQuestion(added: Added): string {
  return t("folders-added-question", { count: added.files, whose: yours(added) });
}

/** The items the question names: those added, then the archive's files changed, marked so;
 * with `canPut`, then the archive's files gone from the folder, which putting them in takes
 * out of it. */
export function addedItems(added: Added, canPut = false): string[] {
  return [
    ...added.items,
    ...added.changed.map((name) => t("folders-item-changed", { name })),
    ...(canPut ? added.gone.map((name) => t("folders-item-gone", { name })) : []),
  ];
}

/** How many of the items the question names. */
export const ADDED_SHOWN = 5;

/** Where Keep puts the files the person added: `<name> (added files)`, beside the folder. */
export function addedFolderName(name: string): string {
  return `${name} (added files)`;
}

/** Opens a tab's archive as a folder, with the way in the tab keeps, and says how it went. */
export async function openTabAsFolder(tab: Tab): Promise<void> {
  await openAndSay(tab.path, { tab: tab.id, ...keptWayIn(tab) });
}

/** Asks for archives, then opens each as a folder: the start view's "Open as folder…". */
export async function pickAndOpenAsFolders(): Promise<void> {
  for (const archive of await pickArchives(t("folders-pick-title"))) {
    if (!(await openAndSay(archive))) return;
  }
}

/** Opens an archive as a folder from the main window: a toast says where, that a copy is a
 * copy, and what was left out. False when the person cancelled. */
async function openAndSay(archive: string, way: WayIn = {}): Promise<boolean> {
  const name = baseName(archive);
  try {
    const out = await openAsFolder(archive, way);
    if (!out) return false;
    const left = leftOutLine(out.folder.left_out);
    const title = t(out.folder.mode === "extracted" && !out.already_open ? "folders-open-as-copy" : "folders-open-as-folder", { name });
    const opened = openedLine(out);
    toastInfo(title, left ? t("folders-opened-left-out", { opened, left }) : t("sentence", { text: opened }));
    return true;
  } catch (e) {
    toastError(e, t("folders-opening-as", { name }));
    return !isCancelled(e);
  } finally {
    void refreshFolders();
  }
}

/** The start view's Open: Explorer at the folder's real path (§3.1), which Rust opens only for
 * a folder that is open. */
export function showFolder(f: Pick<OpenFolder, "name" | "path">): void {
  explorerOn(f.path).catch((e) => toastError(e, t("folders-opening", { name: f.name })));
}

/** The start view's Close, asking about added files; the list is read again after. A toast
 * says where added files went, or, with `say`, that it closed at all (the palette has no list
 * to show it). */
export async function closeListed(f: OpenFolder, say = false): Promise<void> {
  useFolders.setState((s) => ({ closing: { ...s.closing, [f.name]: true } }));
  try {
    const out = await closeFolder(f.name, t("folders-closing", { name: f.name }));
    if (out && (say || out.added.files > 0)) toastClosed(out);
  } catch (e) {
    toastError(e, t("folders-closing", { name: f.name }));
  } finally {
    useFolders.setState((s) => {
      const { [f.name]: _, ...closing } = s.closing;
      return { closing };
    });
    await refreshFolders();
  }
}

/** "Closed photos", and what became of the files the person added or changed, if any; as an
 * error when they couldn't go into the archive. */
function toastClosed(out: FolderCloseOutput) {
  const line = addedFilesLine(out);
  if (out.not_in_archive) {
    useToasts.getState().push({ tone: "error", title: t("folders-closed-unchanged", { name: out.name }), body: line ? t("sentence", { text: line }) : out.not_in_archive });
    return;
  }
  toastInfo(t("folders-closed", { name: out.name }), line ? t("sentence", { text: line }) : undefined);
}

/** `folder.close` as the palette's form gives it: with `added` chosen there it runs as is;
 * without, files the person added are asked about, as Close in the start view asks. */
export async function closeAndSay(input: FolderCloseInput): Promise<void> {
  const name = baseName(input.folder);
  const title = t("folders-closing", { name });
  try {
    const out = input.added ? await useJobs.getState().track("folder.close", input, { title }) : await closeFolder(input.folder, title);
    if (out) toastClosed(out);
  } catch (e) {
    toastError(e, title);
  } finally {
    void refreshFolders();
  }
}

/** The palette's `folder.close`: the folder of the tab's archive, else the only folder open,
 * closes as Close in the start view does. With none open it says so; with several, "form": the
 * palette's form asks which, and runs it through {@link closeAndSay}. */
export async function closeFromPalette(tab?: Pick<Tab, "path">): Promise<"done" | "form"> {
  await refreshFolders();
  const folders = useFolders.getState().folders;
  const target = (tab && folders.find((f) => samePath(f.archive, tab.path))) ?? (folders.length === 1 ? folders[0] : undefined);
  if (target) {
    await closeListed(target, true);
    return "done";
  }
  if (folders.length === 0) {
    toastInfo(t("folders-close-title"), t("folders-none-open"));
    return "done";
  }
  return "form";
}

/** What the cleanup at start did, in a toast's words: where the files the person had added to
 * the folders it removed went. */
export function cleanedLine(c: FoldersCleaned): string {
  const where = listOf(c.added_to);
  if (c.removed.length === 1) return t("folders-cleaned-named", { name: c.removed[0], where });
  if (c.removed.length > 1) return t("folders-cleaned-several", { count: c.removed.length, where });
  return t("folders-cleaned-one", { where });
}

/** The cleanup when BeeZip started (src-tauri/src/folders.rs) removed folders or kept files:
 * the list is read again, and kept files get one quiet toast saying where they are. */
export function foldersCleaned(c: FoldersCleaned): void {
  void refreshFolders();
  if (c.added_to.length > 0) toastInfo(t("folders-kept-title"), cleanedLine(c));
}
