// Archives open as folders in the main window (docs/M18.md §4): "Open as folder" offers ProjFS
// first, or a copy instead; an encrypted archive opens with the tab's way in; the start view
// lists the open folders, with Open and Close; closing a folder with files the person added
// asks what to do with them. Windows only.
import { act, render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { open as pickFolder } from "@tauri-apps/plugin-dialog";
import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { Browser } from "../features/browser/Browser";
import { FolderPrompts, OpenFolders } from "../features/folders/Folders";
import { FormDialog } from "../features/palette/SchemaForm";
import { Welcome } from "../features/welcome/Welcome";
import type { Added, CmdError, FolderCloseOutput, FolderOpenOutput, OpenFolder, ProjFs } from "../gen/commands";
import { useArchives } from "../lib/archives";
import type { GuiCommand } from "../lib/engine";
import {
  addedFilesLine,
  addedItems,
  addedQuestion,
  cleanedLine,
  closeAndSay,
  closeFolder,
  closedLine,
  closeFromPalette,
  closeListed,
  foldersCleaned,
  leftOutLine,
  openAsFolder,
  openedLine,
  openTabAsFolder,
  useFolders,
} from "../lib/folders";
import { useJobs } from "../lib/jobs";
import { useToasts } from "../lib/toasts";
import { fake } from "./fakeEngine";
import { inPseudo, untranslated } from "./pseudo";

vi.mock("../lib/engine", () => import("./fakeEngine"));
const focus: { changed?: (e: { payload: boolean }) => void } = {};
vi.mock("@tauri-apps/api/window", () => ({
  getCurrentWindow: () => ({
    onCloseRequested: async () => () => {},
    onFocusChanged: async (handler: (e: { payload: boolean }) => void) => {
      focus.changed = handler;
      return () => {};
    },
  }),
}));
vi.mock("@tauri-apps/plugin-dialog", () => ({ ask: vi.fn(async () => true), open: vi.fn(async () => null), save: vi.fn() }));
vi.mock("@tauri-apps/api/event", () => ({ emit: vi.fn(async () => {}), listen: vi.fn(async () => () => {}) }));
vi.mock("@tauri-apps/api/webview", () => ({ getCurrentWebview: () => ({ onDragDropEvent: async () => () => {} }) }));

const ZIP = String.raw`C:\dl\photos.zip`;
const BHIVE = String.raw`C:\dl\secret.bhive`;
const ROOT = String.raw`C:\Users\me\AppData\Local\BeeZip\Open`;
const NOTHING_LEFT_OUT = { names: 0, links: 0, unsafe_paths: 0 };

const folder = (patch: Partial<OpenFolder> = {}): OpenFolder => ({
  name: "photos",
  path: `${ROOT}\\photos`,
  archive: ZIP,
  mode: "projfs",
  pid: 4242,
  opened: "2026-12-03T10:00:00Z",
  left_out: NOTHING_LEFT_OUT,
  added: null,
  ...patch,
});
const opened = (patch: Partial<OpenFolder> = {}, already_open = false): FolderOpenOutput => ({ folder: folder(patch), already_open });
const closed = (patch: Partial<FolderCloseOutput> = {}): FolderCloseOutput => ({
  name: "photos",
  path: `${ROOT}\\photos`,
  archive: ZIP,
  added: { files: 0, items: [], changed: [], gone: [] },
  added_to: null,
  in_archive: false,
  not_in_archive: null,
  ...patch,
});
const status = (projfs: ProjFs) => ({ projfs, detail: null, root: ROOT });
const conflict = (added: Added, put: { can_put?: boolean; archive?: string } = {}): CmdError => ({
  code: "Conflict",
  message: "photos has files you added",
  details: { added, ...put },
});

const callsTo = (name: string) => fake.calls.filter((c) => c.name === name);
const names = () => fake.calls.map((c) => c.name);

beforeEach(() => {
  fake.reset();
  useJobs.setState({ jobs: {}, order: [] });
  useFolders.setState({ folders: [], closing: {}, copies: false, asking: undefined });
  useToasts.setState({ toasts: [] });
  useArchives.setState({ tabs: [], active: undefined });
  vi.mocked(pickFolder).mockReset().mockResolvedValue(null);
  delete window.__BEEZIP__;
  focus.changed = undefined;
});

afterEach(() => {
  delete window.__BEEZIP__;
});

describe("what a folder says", () => {
  it("counts what it leaves out in one quiet line", () => {
    expect(leftOutLine(NOTHING_LEFT_OUT)).toBeUndefined();
    expect(leftOutLine({ links: 3, names: 2, unsafe_paths: 0 })).toBe("3 links and 2 names Windows can't hold aren't shown");
    expect(leftOutLine({ links: 1, names: 0, unsafe_paths: 0 })).toBe("1 link isn't shown");
    expect(leftOutLine({ links: 0, names: 1, unsafe_paths: 1 })).toBe("1 name Windows can't hold and 1 unsafe path aren't shown");
    expect(leftOutLine({ links: 1, names: 2, unsafe_paths: 3 })).toBe("1 link, 2 names Windows can't hold and 3 unsafe paths aren't shown");
    expect(leftOutLine({ links: 1978, names: 0, unsafe_paths: 0 })).toBe("1,978 links aren't shown");
  });

  it("says where it is, that a copy is a copy, and where added files went", () => {
    expect(openedLine(opened())).toBe(`In ${ROOT}\\photos`);
    expect(openedLine(opened({ mode: "extracted", pid: null }))).toBe(`A copy, extracted into ${ROOT}\\photos; Close removes it`);
    expect(openedLine(opened({}, true))).toBe(`It was open already, in ${ROOT}\\photos`);
    expect(closedLine(closed())).toBe("Closed photos");
    expect(closedLine(closed({ added: { files: 3, items: ["a"], changed: [], gone: [] }, added_to: `${ROOT}\\photos (added files)` }))).toBe(
      `Closed photos. 3 files you added were moved to ${ROOT}\\photos (added files)`,
    );
    expect(closedLine(closed({ added: { files: 1, items: ["a"], changed: [], gone: [] } }))).toBe("Closed photos. The file you added was deleted");
    // The archive's own files the person wrote over are theirs too (§3.6).
    expect(closedLine(closed({ added: { files: 1, items: [], changed: ["src/a.txt"], gone: [] } }))).toBe("Closed photos. The file you changed was deleted");
    expect(addedFilesLine(closed({ added: { files: 3, items: ["a"], changed: ["b"], gone: [] }, added_to: String.raw`D:\kept` }))).toBe(
      String.raw`3 files you added or changed were moved to D:\kept`,
    );
    expect(addedFilesLine(closed())).toBeUndefined();
    expect(addedQuestion({ files: 2, items: [], changed: ["a", "b"], gone: [] })).toBe("This folder has 2 files you changed. Closing removes the folder.");
    expect(addedItems({ files: 3, items: ["new.txt"], changed: ["src/a.txt", "b.txt"], gone: [] })).toEqual(["new.txt", "src/a.txt (changed)", "b.txt (changed)"]);
    // What's gone from the folder matters only when the files can go into the archive.
    const renamed = { files: 1, items: ["b.txt"], changed: [], gone: ["a.txt"] };
    expect(addedItems(renamed)).toEqual(["b.txt"]);
    expect(addedItems(renamed, true)).toEqual(["b.txt", "a.txt (gone)"]);
  });

  it("says when the files went into the archive, or why they couldn't", () => {
    const added = { files: 2, items: ["a"], changed: ["b"], gone: [] };
    expect(closedLine(closed({ added, in_archive: true }))).toBe("Closed photos. 2 files you added or changed were put into photos.zip");
    expect(addedFilesLine(closed({ added: { ...added, files: 1, items: [] }, in_archive: true }))).toBe("The file you changed was put into photos.zip");
    expect(addedFilesLine(closed({ added, added_to: `${ROOT}\\photos (added files)`, not_in_archive: "photos.zip is read-only" }))).toBe(
      `2 files you added or changed were moved to ${ROOT}\\photos (added files), since they couldn't go into photos.zip: photos.zip is read-only`,
    );
  });
});

describe("opening an archive as a folder", () => {
  it("opens it through ProjFS when it's on, without asking", async () => {
    fake.handlers.set("folder.status", () => status("on"));
    fake.handlers.set("folder.open", () => opened());
    render(<FolderPrompts />);
    const out = await openAsFolder(ZIP);
    expect(out?.folder.name).toBe("photos");
    expect(names()).toEqual(["folder.status", "folder.open"]);
    expect(callsTo("folder.open")[0].args).toEqual({ archive: ZIP, open: true });
    expect(screen.queryByRole("dialog")).toBeNull();
  });

  it("offers to turn ProjFS on, and opens through it once it's on", async () => {
    fake.handlers.set("folder.status", () => status("off"));
    fake.handlers.set("folder.enable", () => ({ outcome: "on" }));
    fake.handlers.set("folder.open", () => opened());
    render(<FolderPrompts />);
    const done = openAsFolder(ZIP);
    const dialog = await screen.findByRole("dialog", { name: "Open photos.zip as a folder" });
    expect(dialog).toHaveTextContent("Windows can show archives as folders with its Projected File System, an optional feature. Turn it on? (Windows asks for permission.)");
    expect(within(dialog).getByRole("button", { name: "Turn on" })).toHaveFocus();
    expect(names()).toEqual(["folder.status"]);
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Turn on" }));
    expect((await done)?.folder.mode).toBe("projfs");
    expect(names()).toEqual(["folder.status", "folder.enable", "folder.open"]);
    expect(callsTo("folder.open")[0].args).toEqual({ archive: ZIP, open: true });
    expect(screen.queryByRole("dialog")).toBeNull();
  });

  it("offers a copy when Windows wants a restart first, and doesn't ask again in this window", async () => {
    fake.handlers.set("folder.status", () => status("off"));
    fake.handlers.set("folder.enable", () => ({ outcome: "restart_needed" }));
    fake.handlers.set("folder.open", () => opened({ mode: "extracted", pid: null }));
    render(<FolderPrompts />);
    const user = userEvent.setup();
    const done = openAsFolder(ZIP);
    await user.click(await screen.findByRole("button", { name: "Turn on" }));
    const dialog = await screen.findByRole("dialog", { name: "Windows needs to restart first" });
    expect(dialog).toHaveTextContent("shows archives as folders once Windows restarts. BeeZip can extract a copy of photos.zip into the folder instead.");
    await user.click(within(dialog).getByRole("button", { name: "Extract instead" }));
    expect((await done)?.folder.mode).toBe("extracted");
    expect(callsTo("folder.open")[0].args).toEqual({ archive: ZIP, extract: true, open: true });
    // The job says it's a copy as it runs.
    expect(Object.values(useJobs.getState().jobs).map((j) => j.title)).toEqual(["Turning on Windows' Projected File System", "Extracting photos.zip into a folder"]);

    // The next one is a copy too, asking nothing.
    fake.calls = [];
    await openAsFolder(BHIVE);
    expect(names()).toEqual(["folder.status", "folder.open"]);
    expect(callsTo("folder.open")[0].args).toEqual({ archive: BHIVE, extract: true, open: true });
    expect(screen.queryByRole("dialog")).toBeNull();

    // Once ProjFS is on (Windows restarted), folders go through it again.
    fake.calls = [];
    fake.handlers.set("folder.status", () => status("on"));
    await openAsFolder(BHIVE);
    expect(callsTo("folder.open")[0].args).toEqual({ archive: BHIVE, open: true });
  });

  it("says so when permission was refused, and Cancel opens nothing", async () => {
    fake.handlers.set("folder.status", () => status("off"));
    fake.handlers.set("folder.enable", () => ({ outcome: "declined" }));
    render(<FolderPrompts />);
    const user = userEvent.setup();
    const done = openAsFolder(ZIP);
    await user.click(await screen.findByRole("button", { name: "Turn on" }));
    const dialog = await screen.findByRole("dialog", { name: "The Projected File System wasn't turned on" });
    expect(dialog).toHaveTextContent("Windows didn't get permission to turn it on.");
    await user.click(within(dialog).getByRole("button", { name: "Cancel" }));
    expect(await done).toBeUndefined();
    expect(names()).toEqual(["folder.status", "folder.enable"]);
    expect(useFolders.getState().copies).toBe(false);
  });

  it("extracts a copy instead when asked, and the offer's Cancel does nothing", async () => {
    fake.handlers.set("folder.status", () => status("off"));
    fake.handlers.set("folder.open", () => opened({ mode: "extracted", pid: null }));
    render(<FolderPrompts />);
    const user = userEvent.setup();
    let done = openAsFolder(ZIP);
    await user.click(await screen.findByRole("button", { name: "Cancel" }));
    expect(await done).toBeUndefined();
    expect(names()).toEqual(["folder.status"]);

    done = openAsFolder(ZIP);
    await user.click(await screen.findByRole("button", { name: "Extract instead" }));
    expect((await done)?.folder.mode).toBe("extracted");
    expect(names()).toEqual(["folder.status", "folder.status", "folder.open"]);
    expect(callsTo("folder.open")[0].args).toEqual({ archive: ZIP, extract: true, open: true });
  });

  it("says ProjFS isn't available where Windows hasn't it, and offers a copy", async () => {
    fake.handlers.set("folder.status", () => status("unsupported"));
    fake.handlers.set("folder.open", () => opened({ mode: "extracted", pid: null }));
    render(<FolderPrompts />);
    const done = openAsFolder(ZIP);
    const dialog = await screen.findByRole("dialog", { name: "This Windows can't show archives as folders" });
    expect(dialog).toHaveTextContent("Its Projected File System isn't available here.");
    expect(within(dialog).queryByRole("button", { name: "Turn on" })).toBeNull();
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Extract instead" }));
    await done;
    expect(callsTo("folder.open")[0].args).toEqual({ archive: ZIP, extract: true, open: true });
  });

  it("offers a copy when turning ProjFS on fails, or it went away before the folder opened", async () => {
    fake.handlers.set("folder.status", () => status("off"));
    fake.handlers.set("folder.enable", () => {
      throw { code: "Io", message: "dism exited with 87" };
    });
    fake.handlers.set("folder.open", () => opened({ mode: "extracted", pid: null }));
    render(<FolderPrompts />);
    const user = userEvent.setup();
    let done = openAsFolder(ZIP);
    await user.click(await screen.findByRole("button", { name: "Turn on" }));
    let dialog = await screen.findByRole("dialog", { name: "Couldn't use the Projected File System" });
    expect(dialog).toHaveTextContent("dism exited with 87");
    await user.click(within(dialog).getByRole("button", { name: "Extract instead" }));
    await done;
    expect(callsTo("folder.open")[0].args).toEqual({ archive: ZIP, extract: true, open: true });

    useFolders.setState({ copies: false });
    fake.calls = [];
    fake.handlers.set("folder.status", () => status("on"));
    fake.handlers.set("folder.open", (args) => {
      if ((args as { extract?: boolean }).extract) return opened({ mode: "extracted", pid: null });
      throw { code: "BackendUnavailable", message: "ProjFS is not turned on" };
    });
    done = openAsFolder(ZIP);
    dialog = await screen.findByRole("dialog", { name: "Couldn't use the Projected File System" });
    expect(dialog).toHaveTextContent("ProjFS is not turned on");
    await user.click(within(dialog).getByRole("button", { name: "Extract instead" }));
    expect((await done)?.folder.mode).toBe("extracted");
    expect(callsTo("folder.open").map((c) => c.args)).toEqual([
      { archive: ZIP, open: true },
      { archive: ZIP, extract: true, open: true },
    ]);
  });
});

describe("an encrypted archive's way in", () => {
  it("is the tab's: its password, and what Rust keeps unlocked for it", async () => {
    fake.handlers.set("folder.status", () => status("on"));
    fake.handlers.set("folder.open", () => opened({ name: "secret", archive: BHIVE, left_out: { links: 3, names: 2, unsafe_paths: 0 } }));
    const id = useArchives.getState().open(BHIVE);
    useArchives.getState().update(id, { password: "hunter2" });
    await openTabAsFolder(useArchives.getState().tabs[0]);
    // In the command's input and nowhere else; the job belongs to the tab, so a way in typed
    // into its Unlock prompt is kept for the tab, as for any job on it.
    expect(callsTo("folder.open")).toEqual([{ name: "folder.open", args: { archive: BHIVE, password: "hunter2", open: true }, forTab: true }]);
    expect(Object.values(useJobs.getState().jobs).find((j) => j.command === "folder.open")?.tab).toBe(id);
    // Where it is, and what it leaves out, in one toast.
    expect(useToasts.getState().toasts).toEqual([
      expect.objectContaining({ tone: "info", title: "secret.bhive is open as a folder", body: `In ${ROOT}\\photos. 3 links and 2 names Windows can't hold aren't shown.` }),
    ]);
  });

  it("is asked for by the job when the tab has none", async () => {
    fake.handlers.set("folder.status", () => status("on"));
    fake.handlers.set("folder.open", () => opened({ mode: "extracted", pid: null }));
    useArchives.getState().open(BHIVE);
    await openTabAsFolder(useArchives.getState().tabs[0]);
    expect(callsTo("folder.open")).toEqual([{ name: "folder.open", args: { archive: BHIVE, open: true }, forTab: true }]);
    expect(useToasts.getState().toasts[0]).toMatchObject({ title: "secret.bhive is open as a copy" });
  });
});

describe("the open folders in the start view", () => {
  const music = folder({ name: "music", path: String.raw`C:\Users\me\AppData\Local\Packages\CloseConsultingInc.BeeZip_x5m1y1n6e4ce4\LocalCache\Local\BeeZip\Open\music`, archive: String.raw`C:\dl\music.tar.xz`, mode: "extracted", pid: null, left_out: { links: 3, names: 2, unsafe_paths: 0 } });

  it("leaves no English in the pseudo-language but the folders' names and paths", async () => {
    await inPseudo();
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder(), music] }));
    render(<OpenFolders />);
    await screen.findByText("music");
    expect(untranslated(document.body, ["photos", "music", ZIP, music.path, String.raw`C:\dl\music.tar.xz`, /^C:\\/])).toEqual([]);
  });

  it("lists them, opens each in Explorer and closes it", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder(), music] }));
    render(<OpenFolders />);
    const list = await screen.findByRole("region", { name: "Open folders" });
    expect(within(list).getByText("photos")).toBeInTheDocument();
    expect(within(list).getByText(ZIP)).toBeInTheDocument();
    expect(within(list).getByText(String.raw`A copy of C:\dl\music.tar.xz`)).toBeInTheDocument();
    expect(within(list).getByText("3 links and 2 names Windows can't hold aren't shown")).toBeInTheDocument();
    const user = userEvent.setup();

    // Explorer at its real path, the Store's own folder included, through Rust (cmd_show_folder).
    await user.click(within(list).getByRole("button", { name: "Open music" }));
    expect(fake.shown).toEqual([music.path]);

    fake.handlers.set("folder.close", () => closed());
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [music] }));
    await user.click(within(list).getByRole("button", { name: "Close photos" }));
    await waitFor(() => expect(within(list).queryByText("photos")).toBeNull());
    expect(callsTo("folder.close")[0].args).toEqual({ folder: "photos" });
    // No added files: nothing to say.
    expect(useToasts.getState().toasts).toEqual([]);

    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [] }));
    await user.click(within(list).getByRole("button", { name: "Close music" }));
    await waitFor(() => expect(screen.queryByRole("region", { name: "Open folders" })).toBeNull());
  });

  it("is read again when the window comes to the front", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [] }));
    render(<OpenFolders />);
    await waitFor(() => expect(focus.changed).toBeDefined());
    expect(screen.queryByRole("region", { name: "Open folders" })).toBeNull();
    const lists = callsTo("folder.list").length;

    // Opened from Explorer's menu meanwhile.
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder()] }));
    act(() => focus.changed?.({ payload: false }));
    expect(callsTo("folder.list")).toHaveLength(lists);
    act(() => focus.changed?.({ payload: true }));
    expect(await screen.findByRole("region", { name: "Open folders" })).toHaveTextContent("photos");
    expect(callsTo("folder.list")).toHaveLength(lists + 1);
  });

  it("stays as it was when listing fails", async () => {
    useFolders.setState({ folders: [folder()] });
    fake.handlers.set("folder.list", () => {
      throw { code: "UnsupportedOperation", message: "Listing open folders is not built yet (docs/M18.md)" };
    });
    render(<OpenFolders />);
    await waitFor(() => expect(callsTo("folder.list")).toHaveLength(1));
    expect(screen.getByRole("region", { name: "Open folders" })).toHaveTextContent("photos");
  });
});

describe("closing a folder with files the person added", () => {
  const items = ["notes.txt", "drafts", "~$report.docx", "a.txt", "b.txt", "c.txt", "d.txt"];
  const added: Added = { files: 12, items, changed: [], gone: [] };

  function answering() {
    fake.handlers.set("folder.close", (args) => {
      const a = args as { added?: string; move_to?: string };
      if (!a.added) throw conflict(added);
      return closed({ added, added_to: a.added === "keep" ? `${ROOT}\\photos (added files)` : (a.move_to ?? null) });
    });
  }

  it("asks, naming a few of them, and keeps them beside the folder", async () => {
    answering();
    render(<FolderPrompts />);
    const done = closeFolder("photos", "Closing photos");
    const dialog = await screen.findByRole("dialog", { name: "Close photos?" });
    expect(dialog).toHaveTextContent("This folder has 12 files you added. Closing removes the folder.");
    const list = within(dialog).getByRole("list", { name: "Your files" });
    expect(within(list).getAllByRole("listitem").map((li) => li.textContent)).toEqual(items.slice(0, 5));
    expect(dialog).toHaveTextContent("and 2 more");
    expect(dialog).toHaveTextContent('Keep puts them in “photos (added files)”, beside the folder.');
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Keep" }));
    expect((await done)?.added_to).toBe(`${ROOT}\\photos (added files)`);
    expect(callsTo("folder.close").map((c) => c.args)).toEqual([{ folder: "photos" }, { folder: "photos", added: "keep" }]);
  });

  it("deletes them when asked", async () => {
    answering();
    render(<FolderPrompts />);
    const done = closeFolder(`${ROOT}\\photos`, "Closing photos");
    await userEvent.setup().click(await screen.findByRole("button", { name: "Delete" }));
    await done;
    expect(callsTo("folder.close")[1].args).toEqual({ folder: `${ROOT}\\photos`, added: "delete" });
  });

  it("moves them where the person picks, and asks again when the picker is cancelled", async () => {
    answering();
    render(<FolderPrompts />);
    const user = userEvent.setup();
    const done = closeFolder("photos", "Closing photos");
    await user.click(await screen.findByRole("button", { name: "Move…" }));
    expect(pickFolder).toHaveBeenCalledWith(expect.objectContaining({ directory: true }));
    expect(screen.getByRole("dialog", { name: "Close photos?" })).toBeInTheDocument();
    expect(callsTo("folder.close")).toHaveLength(1);

    vi.mocked(pickFolder).mockResolvedValue(String.raw`D:\kept`);
    await user.click(screen.getByRole("button", { name: "Move…" }));
    expect((await done)?.added_to).toBe(String.raw`D:\kept`);
    expect(callsTo("folder.close")[1].args).toEqual({ folder: "photos", added: "move", move_to: String.raw`D:\kept` });
  });

  it("leaves the folder open on Cancel", async () => {
    answering();
    render(<FolderPrompts />);
    const done = closeFolder("photos", "Closing photos");
    await userEvent.setup().click(await screen.findByRole("button", { name: "Cancel" }));
    expect(await done).toBeUndefined();
    expect(callsTo("folder.close")).toHaveLength(1);
  });

  it("from the start view, says where they went", async () => {
    answering();
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder()] }));
    render(
      <>
        <OpenFolders />
        <FolderPrompts />
      </>,
    );
    const user = userEvent.setup();
    await user.click(await screen.findByRole("button", { name: "Close photos" }));
    const keep = await screen.findByRole("button", { name: "Keep" });
    // The row says it's closing while the question waits (the dialog hides the rest).
    const row = screen.getByRole("button", { name: "Close photos", hidden: true });
    expect(row).toBeDisabled();
    expect(row).toHaveTextContent("Closing…");
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [] }));
    await user.click(keep);
    await waitFor(() => expect(screen.queryByRole("region", { name: "Open folders" })).toBeNull());
    expect(useToasts.getState().toasts).toEqual([
      expect.objectContaining({ title: "Closed photos", body: `12 files you added were moved to ${ROOT}\\photos (added files).` }),
    ]);
  });
});

describe("the cleanup when BeeZip starts (docs/M18.md §3.2)", () => {
  const kept = String.raw`C:\Users\me\AppData\Local\BeeZip\Open\photos (added files)`;

  it("says where the files the person had added went, once", () => {
    expect(cleanedLine({ removed: ["photos"], added_to: [kept], failed: [] })).toBe(
      `photos was left open when BeeZip or Windows last stopped, and is closed now. The files you added or changed are in ${kept}.`,
    );
    expect(cleanedLine({ removed: ["photos", "music"], added_to: [kept, String.raw`C:\Open\music (added files)`], failed: [] })).toBe(
      String.raw`2 folders were left open when BeeZip or Windows last stopped, and are closed now. The files you added or changed are in ${kept} and C:\Open\music (added files).`,
    );
  });

  it("reads the list again, and only kept files get a toast", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [] }));
    foldersCleaned({ removed: ["photos"], added_to: [], failed: [] });
    await waitFor(() => expect(callsTo("folder.list")).toHaveLength(1));
    expect(useToasts.getState().toasts).toEqual([]);

    foldersCleaned({ removed: ["photos"], added_to: [kept], failed: [] });
    await waitFor(() => expect(callsTo("folder.list")).toHaveLength(2));
    expect(useToasts.getState().toasts).toEqual([expect.objectContaining({ tone: "info", title: "Kept the files you added or changed" })]);
  });
});

describe("putting the files into the archive", () => {
  const added = { files: 2, items: ["new.txt"], changed: ["notes.txt"], gone: ["old.txt"] };

  it("is offered when BeeZip can change the archive, and says so after", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder()] }));
    fake.handlers.set("folder.close", (args) => {
      if (!(args as { added?: string }).added) throw conflict(added, { can_put: true, archive: ZIP });
      return closed({ added, in_archive: true });
    });
    render(<FolderPrompts />);
    const done = closeListed(folder());
    const dialog = await screen.findByRole("dialog", { name: "Close photos?" });
    expect(dialog).toHaveTextContent("old.txt (gone)");
    expect(dialog).toHaveTextContent("Put in archive puts them into photos.zip, and takes what's gone from the folder out of it.");
    // The default stays Move….
    expect(within(dialog).getByRole("button", { name: "Move…" })).toHaveFocus();
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Put in archive" }));
    await done;
    expect(callsTo("folder.close").map((c) => c.args)).toEqual([{ folder: "photos" }, { folder: "photos", added: "archive" }]);
    expect(useToasts.getState().toasts).toEqual([
      expect.objectContaining({ tone: "info", title: "Closed photos", body: "2 files you added or changed were put into photos.zip." }),
    ]);
  });

  it("isn't offered when it can't, and a failure says the files were kept", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder()] }));
    fake.handlers.set("folder.close", (args) => {
      if (!(args as { added?: string }).added) throw conflict(added, { can_put: false, archive: String.raw`C:\dl\photos.rar` });
      return closed({ added });
    });
    render(<FolderPrompts />);
    const done = closeListed(folder());
    const dialog = await screen.findByRole("dialog", { name: "Close photos?" });
    expect(within(dialog).queryByRole("button", { name: "Put in archive" })).toBeNull();
    expect(dialog).not.toHaveTextContent("old.txt");
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Cancel" }));
    await done;

    fake.handlers.set("folder.close", () => closed({ added, added_to: `${ROOT}\\photos (added files)`, not_in_archive: "you cancelled it" }));
    await closeAndSay({ folder: "photos", added: "archive" });
    expect(useToasts.getState().toasts.at(-1)).toMatchObject({
      tone: "error",
      title: "Closed photos, but the archive didn't change",
      body: `2 files you added or changed were moved to ${ROOT}\\photos (added files), since they couldn't go into photos.zip: you cancelled it.`,
    });
  });
});

describe("the palette's folder.close", () => {
  const music = folder({ name: "music", path: `${ROOT}\\music`, archive: String.raw`C:\dl\music.tar.xz` });

  it("closes the tab's folder, asking about added files", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder(), music] }));
    fake.handlers.set("folder.close", (args) => {
      if (!(args as { added?: string }).added) throw conflict({ files: 1, items: ["notes.txt"], changed: [], gone: [] });
      return closed({ name: "music", added: { files: 1, items: ["notes.txt"], changed: [], gone: [] }, added_to: null });
    });
    render(<FolderPrompts />);
    const done = closeFromPalette({ path: String.raw`C:\DL\Music.tar.xz` });
    await userEvent.setup().click(await screen.findByRole("button", { name: "Delete" }));
    expect(await done).toBe("done");
    expect(callsTo("folder.close").map((c) => c.args)).toEqual([{ folder: "music" }, { folder: "music", added: "delete" }]);
    expect(useToasts.getState().toasts).toEqual([expect.objectContaining({ title: "Closed music", body: "The file you added was deleted." })]);
  });

  it("closes the only folder, says when none is open, and asks which of several", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder()] }));
    fake.handlers.set("folder.close", () => closed());
    expect(await closeFromPalette()).toBe("done");
    expect(callsTo("folder.close").map((c) => c.args)).toEqual([{ folder: "photos" }]);
    expect(useToasts.getState().toasts.at(-1)).toMatchObject({ title: "Closed photos", body: undefined });

    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [] }));
    expect(await closeFromPalette()).toBe("done");
    expect(useToasts.getState().toasts.at(-1)).toMatchObject({ title: "Close a folder", body: "No archive is open as a folder." });

    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder(), music] }));
    expect(await closeFromPalette()).toBe("form");
    expect(callsTo("folder.close")).toHaveLength(1);
  });

  it("whose form asks about added files rather than failing, unless the form chose", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [] }));
    fake.handlers.set("folder.close", (args) => {
      if (!(args as { added?: string }).added) throw conflict({ files: 2, items: ["a.txt", "b.txt"], changed: [], gone: [] });
      return closed({ added: { files: 2, items: ["a.txt", "b.txt"], changed: [], gone: [] }, added_to: `${ROOT}\\photos (added files)` });
    });
    const command = {
      name: "folder.close",
      description: "Close a folder an archive is open as.",
      cli: null,
      input_schema: { type: "object", properties: { folder: { type: "string" } }, required: ["folder"] },
    } as unknown as GuiCommand;
    const onClose = vi.fn();
    render(
      <>
        <FormDialog command={command} defaults={{ folder: "photos" }} onClose={onClose} />
        <FolderPrompts />
      </>,
    );
    const user = userEvent.setup();
    await user.click(screen.getByRole("button", { name: /Run/ }));
    await user.click(await screen.findByRole("button", { name: "Keep" }));
    await waitFor(() => expect(callsTo("folder.close")).toHaveLength(2));
    expect(callsTo("folder.close")[1].args).toEqual({ folder: "photos", added: "keep" });
    expect(onClose).toHaveBeenCalled();

    // With `added` given, it runs as asked.
    fake.calls = [];
    await closeAndSay({ folder: "photos", added: "delete" });
    expect(callsTo("folder.close").map((c) => c.args)).toEqual([{ folder: "photos", added: "delete" }]);
  });
});

describe("on and off Windows", () => {
  // TanStack Virtual sizes the viewport from clientWidth and clientHeight, which jsdom leaves at 0.
  const sizes = { clientHeight: 600, clientWidth: 1200 };
  beforeAll(() => {
    for (const [k, v] of Object.entries(sizes)) Object.defineProperty(HTMLElement.prototype, k, { configurable: true, get: () => v });
  });
  afterAll(() => {
    for (const k of Object.keys(sizes)) delete (HTMLElement.prototype as unknown as Record<string, unknown>)[k];
  });

  function Live({ id }: { id: string }) {
    const tab = useArchives((s) => s.tabs.find((t) => t.id === id));
    return tab ? <Browser tab={tab} /> : null;
  }

  const welcome = (onOpenAsFolder?: () => void) => <Welcome dragging={false} onOpen={() => {}} onNew={() => {}} onSettings={() => {}} onOpenAsFolder={onOpenAsFolder} />;

  it("a tab's toolbar opens its archive as a folder, with its way in", async () => {
    fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
    fake.handlers.set("archive.info", () => ({ format: "bhive", encryption: "all" }));
    fake.handlers.set("folder.status", () => status("on"));
    fake.handlers.set("folder.open", () => opened());
    const id = useArchives.getState().open(BHIVE);
    useArchives.getState().update(id, { password: "pw" });
    render(<Live id={id} />);
    const button = await screen.findByRole("button", { name: "Open as folder" });
    await waitFor(() => expect(button).toBeEnabled());
    await userEvent.setup().click(button);
    await waitFor(() => expect(callsTo("folder.open")).toEqual([{ name: "folder.open", args: { archive: BHIVE, password: "pw", open: true }, forTab: true }]));
  });

  it("isn't offered on an earlier version's tab", async () => {
    fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
    const id = useArchives.getState().open(BHIVE, 2);
    render(<Live id={id} />);
    await screen.findByRole("button", { name: /Extract all/ });
    expect(screen.queryByRole("button", { name: "Open as folder" })).toBeNull();
  });

  it("isn't there off Windows", async () => {
    window.__BEEZIP__ = { paths: [], cli: "beezip", warnings: [], theme: "system", language: "en", system_language: "en", platform: "linux" };
    fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
    const id = useArchives.getState().open(ZIP);
    render(<Live id={id} />);
    await screen.findByRole("button", { name: /Extract all/ });
    expect(screen.queryByRole("button", { name: "Open as folder" })).toBeNull();
  });

  it("the start view has Open as folder… and the list where the app offers them", async () => {
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder()] }));
    const onOpenAsFolder = vi.fn();
    const { unmount } = render(welcome(onOpenAsFolder));
    await userEvent.setup().click(screen.getByRole("button", { name: /Open as folder…/ }));
    expect(onOpenAsFolder).toHaveBeenCalled();
    expect(await screen.findByRole("region", { name: "Open folders" })).toBeInTheDocument();
    unmount();

    // Off Windows App passes no handler: no button, no list, no `folder.list`.
    fake.calls = [];
    useFolders.setState({ folders: [] });
    render(welcome());
    expect(screen.queryByRole("button", { name: /Open as folder/ })).toBeNull();
    await new Promise((r) => setTimeout(r, 0));
    expect(names()).toEqual([]);
  });
});
