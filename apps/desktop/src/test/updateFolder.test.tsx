// "Update from folder…" (docs/M15.md §2): the folder each archive was updated from, the dry
// run's counts, the options, and the update itself, run in the jobs panel as Add's is.
import { open as pickFolder } from "@tauri-apps/plugin-dialog";
import { render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { beforeEach, describe, expect, it, vi } from "vitest";
import { checkArgs, initialUpdate, pickAndUpdate, planCounts, UpdateDialog, updateArgs, updateNotReady } from "../features/edit/UpdateDialog";
import { editSummary, outputSummary } from "../features/jobs/JobsPanel";
import type { ArchiveInfoOutput, ArchiveUpdateInput, EditOutput, FormatsListOutput } from "../gen/commands";
import { type Tab, useArchives } from "../lib/archives";
import { useJobs } from "../lib/jobs";
import { useUi } from "../lib/ui";
import { lastUpdateFrom, REMEMBERED, rememberUpdateFrom } from "../lib/updateFrom";
import { fake } from "./fakeEngine";

vi.mock("../lib/engine", () => import("./fakeEngine"));
vi.mock("@tauri-apps/plugin-dialog", () => ({ ask: vi.fn(async () => true), open: vi.fn(async () => null), save: vi.fn() }));

const BHIVE = String.raw`C:\work\backup.bhive`;
const ZIP = String.raw`C:\work\a.zip`;
const SRC = String.raw`C:\data\src`;

const caps = { list: true, extract: true, create: true, append: true, delete: true, rename: true, encrypt: true, encrypt_headers: false, solid: false, volumes: true, random_access: true };
const formats: FormatsListOutput = {
  formats: [
    { id: "zip", name: "Zip", extensions: [".zip"], caps, methods: [{ id: "deflate", levels: { min: 1, max: 9, default: 6 } }], encryption: ["aes256", "zipcrypto"], menu: true, levels: null, level_names: [] },
    { id: "bhive", name: "BeeZip hive", extensions: [".bhive"], caps, methods: [], encryption: [], menu: true, levels: { min: 0, max: 4, default: 2 }, level_names: ["none", "fast", "balanced", "high", "max"] },
  ],
  codecs: [],
  create: ["zip", "bhive"],
};

const info = (patch: Partial<ArchiveInfoOutput> = {}): ArchiveInfoOutput =>
  ({
    archive: BHIVE,
    format: "bhive",
    chain: "bhive",
    codecs: [],
    entries: 3,
    files: 2,
    dirs: 1,
    links: 0,
    size: 10,
    packed_size: 5,
    ratio: 0.5,
    methods: [],
    encryption: "none",
    solid: false,
    sfx: false,
    comment: null,
    volumes: [BHIVE],
    solid_blocks: null,
    encrypted_headers: false,
    locked: false,
    recovery_record: false,
    not_editable: null,
    levels: [],
    properties: [],
    notes: [],
    ...patch,
  }) as ArchiveInfoOutput;

const edited = (patch: Partial<EditOutput> = {}): EditOutput => ({
  path: BHIVE,
  format: "bhive",
  added: 0,
  replaced: 0,
  removed: 0,
  renamed: 0,
  skipped: 0,
  entries: 3,
  copied: 0,
  recompressed: 0,
  bytes_before: 100,
  bytes_after: 120,
  unencrypted: 0,
  unchanged: 0,
  in_place: false,
  dry_run: false,
  plan: null,
  ...patch,
});

function openTab(path = BHIVE, patch: Partial<Tab> = {}): Tab {
  const id = useArchives.getState().open(path);
  useArchives.getState().update(id, { info: info({ archive: path, format: path.endsWith(".zip") ? "zip" : "bhive" }), ...patch });
  return useArchives.getState().tabs.find((t) => t.id === id)!;
}

const tabNow = (id: string) => useArchives.getState().tabs.find((t) => t.id === id)!;
const updates = () => fake.calls.filter((c) => c.name === "archive.update").map((c) => c.args as ArchiveUpdateInput);

beforeEach(() => {
  fake.reset();
  fake.handlers.set("formats.list", () => formats);
  fake.handlers.set("keys.list", () => ({ keys: [] }));
  fake.handlers.set("certificates.list", () => ({ certificates: [] }));
  useArchives.setState({ tabs: [], active: undefined });
  useJobs.setState({ jobs: {}, order: [] });
  useUi.setState({ dialog: undefined, palette: false });
  vi.mocked(pickFolder).mockReset().mockResolvedValue(null);
  localStorage.clear();
});

describe("the folder an archive was updated from", () => {
  it("is remembered per archive, case and separators aside, for the latest archives", () => {
    expect(lastUpdateFrom(BHIVE)).toBeUndefined();
    rememberUpdateFrom(BHIVE, { folder: SRC, dir: "" });
    rememberUpdateFrom(ZIP, { folder: "C:\\data\\docs", dir: "backup" });
    expect(lastUpdateFrom("c:/WORK/backup.bhive")).toEqual({ folder: SRC, dir: "" });
    expect(lastUpdateFrom(ZIP)).toEqual({ folder: "C:\\data\\docs", dir: "backup" });

    // Updating again moves it to the end; the oldest go past the limit.
    rememberUpdateFrom(BHIVE, { folder: SRC, dir: "x" });
    for (let i = 0; i < REMEMBERED - 1; i++) rememberUpdateFrom(`C:\\many\\${i}.zip`, { folder: "C:\\f", dir: "" });
    expect(lastUpdateFrom(ZIP)).toBeUndefined();
    expect(lastUpdateFrom(BHIVE)).toEqual({ folder: SRC, dir: "x" });
  });

  it("is forgotten when the storage is damaged, and nothing breaks", () => {
    localStorage.setItem("beezip.update-from", "{not json");
    expect(lastUpdateFrom(BHIVE)).toBeUndefined();
    localStorage.setItem("beezip.update-from", JSON.stringify({ [BHIVE.toLowerCase()]: { folder: 3 } }));
    expect(lastUpdateFrom(BHIVE)).toBeUndefined();
    rememberUpdateFrom(BHIVE, { folder: SRC, dir: "" });
    expect(lastUpdateFrom(BHIVE)).toEqual({ folder: SRC, dir: "" });
  });

  it("opens the dialog on it straight away, or asks for a folder first", async () => {
    const tab = openTab();
    vi.mocked(pickFolder).mockResolvedValueOnce(SRC);
    await pickAndUpdate(tab);
    expect(pickFolder).toHaveBeenCalledWith(expect.objectContaining({ directory: true, title: "Update backup.bhive from a folder" }));
    expect(useUi.getState().dialog).toEqual({ kind: "update", tab: tab.id, folder: SRC });

    // Cancelling the picker opens nothing.
    useUi.setState({ dialog: undefined });
    await pickAndUpdate(tab);
    expect(useUi.getState().dialog).toBeUndefined();

    // Once it has been updated from a folder, that one is offered, with the folder inside it.
    rememberUpdateFrom(BHIVE, { folder: SRC, dir: "projects" });
    vi.mocked(pickFolder).mockClear();
    await pickAndUpdate(tab);
    expect(pickFolder).not.toHaveBeenCalled();
    expect(useUi.getState().dialog).toEqual({ kind: "update", tab: tab.id });
    expect(initialUpdate(tab)).toMatchObject({ folder: SRC, dir: "projects", remove: false, content: false });
    // Another folder picked starts at the top.
    expect(initialUpdate(tab, "C:\\elsewhere")).toMatchObject({ folder: "C:\\elsewhere", dir: "" });
    expect(initialUpdate(tab, "c:\\DATA\\src")).toMatchObject({ dir: "projects" });
  });
});

describe("archive.update's arguments", () => {
  it("are the folder, the folder inside the archive, the options and the tab's own", () => {
    const tab = openTab(BHIVE, { encoding: "cp932", password: "pw" });
    const form = { ...initialUpdate(tab, `  ${SRC} `), dir: "/projects/" };
    expect(updateArgs(tab, form, formats)).toEqual({ archive: BHIVE, inputs: [SRC], dir: "projects", password: "pw", name_encoding: "cp932" });
    expect(updateArgs(tab, { ...form, remove: true, content: true, sign: ["work"] }, formats)).toEqual({
      archive: BHIVE,
      inputs: [SRC],
      dir: "projects",
      password: "pw",
      name_encoding: "cp932",
      sign: ["work"],
      delete: true,
      compare: "content",
    });
    // The dry run signs nothing: a signer could ask for a PIN or a touch.
    expect(checkArgs(updateArgs(tab, { ...form, sign: ["work"] }, formats))).toEqual({
      archive: BHIVE,
      inputs: [SRC],
      dir: "projects",
      password: "pw",
      name_encoding: "cp932",
      dry_run: true,
    });
  });

  it("take a password for a zip's new files, as Add does", () => {
    const tab = openTab(ZIP);
    useArchives.getState().update(tab.id, { info: info({ archive: ZIP, format: "zip", encryption: "some" }) });
    const t = tabNow(tab.id);
    const form = initialUpdate(t, SRC);
    expect(form).toMatchObject({ encrypt: true, password: "" });
    expect(updateNotReady(t, form, undefined, formats)).toBe("Type a password for the new files, or don't encrypt them.");
    expect(updateArgs(t, { ...form, password: "new" }, formats)).toEqual({ archive: ZIP, inputs: [SRC], password: "new" });
    expect(updateArgs(t, { ...form, encrypt: false }, formats)).toEqual({ archive: ZIP, inputs: [SRC], unencrypted: true });
    expect(updateNotReady(t, { ...form, folder: " " }, undefined, formats)).toBe("Choose the folder to update it from.");
  });

  it("count gone files only when they're taken out", () => {
    const plan = edited({ added: 2, replaced: 1, unchanged: 7, removed: 3, dry_run: true });
    expect(planCounts(plan, false)).toEqual([
      { label: "New", count: 2 },
      { label: "Changed", count: 1 },
      { label: "Unchanged", count: 7 },
    ]);
    expect(planCounts(plan, true).at(-1)).toEqual({ label: "Gone", count: 3 });
  });
});

describe("the update dialog", () => {
  it("checks the folder with a dry run, shows the counts, and updates as Add does", async () => {
    fake.handlers.set("cli.line", () => ({ line: "beezip update C:\\work\\backup.bhive C:\\data\\src", omitted: [] }));
    fake.handlers.set("archive.update", (args) => {
      const a = args as ArchiveUpdateInput;
      if (!a.dry_run) return edited({ added: 2, replaced: 1, removed: a.delete ? 1 : 0, unchanged: 5, in_place: true });
      return edited({
        added: 2,
        replaced: 1,
        removed: a.delete ? 1 : 0,
        unchanged: a.compare === "content" ? 4 : 5,
        dry_run: true,
        plan: [
          { action: "add", path: "src/new.rs", from: null },
          { action: "add", path: "src/lib.rs", from: null },
          { action: "replace", path: "src/main.rs", from: null },
          ...(a.delete ? [{ action: "remove" as const, path: "src/old.rs", from: null }] : []),
        ],
      });
    });
    const tab = openTab();
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<UpdateDialog tab={tab} folder={SRC} onClose={onClose} />);

    expect(screen.getByRole("heading", { name: "Update backup.bhive from a folder" })).toBeInTheDocument();
    expect(screen.getByLabelText("Folder")).toHaveValue(SRC);
    expect(screen.getByText("Its files are in the archive under src/, as Add folder stores them.")).toBeInTheDocument();
    const changes = screen.getByRole("region", { name: "What would change" });
    const count = async (label: string) => (await within(changes).findByText(label, { selector: "dt" })).nextElementSibling;
    expect(await count("New")).toHaveTextContent("2");
    expect(await count("Changed")).toHaveTextContent("1");
    expect(await count("Unchanged")).toHaveTextContent("5");
    expect(within(changes).queryByText("Gone", { selector: "dt" })).toBeNull();
    expect(within(changes).getByRole("list", { name: "Changes" })).toHaveTextContent("Changedsrc/main.rs");
    expect(updates()[0]).toEqual({ archive: BHIVE, inputs: [SRC], dry_run: true });

    await user.click(screen.getByRole("checkbox", { name: "Take out files that are gone" }));
    expect(await count("Gone")).toHaveTextContent("1");
    expect(within(changes).getByRole("list", { name: "Changes" })).toHaveTextContent("Gonesrc/old.rs");
    await user.click(screen.getByRole("checkbox", { name: "Compare contents (slower)" }));
    await waitFor(async () => expect(await count("Unchanged")).toHaveTextContent("4"));
    expect(screen.getByText("A file whose bytes differ is changed.")).toBeInTheDocument();
    expect(updates().at(-1)).toEqual({ archive: BHIVE, inputs: [SRC], delete: true, compare: "content", dry_run: true });

    await user.click(screen.getByRole("button", { name: /copy as cli/i }));
    expect(fake.calls.find((c) => c.name === "cli.line")?.args).toMatchObject({ command: "archive.update", args: { archive: BHIVE, inputs: [SRC], delete: true, compare: "content" } });

    await user.click(screen.getByRole("button", { name: "Update" }));
    expect(onClose).toHaveBeenCalled();
    await waitFor(() => expect(updates().some((a) => !a.dry_run)).toBe(true));
    expect(updates().find((a) => !a.dry_run)).toEqual({ archive: BHIVE, inputs: [SRC], delete: true, compare: "content" });
    // The tab lists again, and the folder is offered next time.
    await waitFor(() => expect(tabNow(tab.id).version).toBe(1));
    expect(lastUpdateFrom(BHIVE)).toEqual({ folder: SRC, dir: "" });
    // The jobs panel says what it did, and that the .bhive was saved in place.
    const job = Object.values(useJobs.getState().jobs).find((j) => j.command === "archive.update" && !j.quiet);
    expect(job?.title).toBe("Updating backup.bhive");
    expect(outputSummary("archive.update", job?.output)).toBe(
      "Added 2 files, replaced 1 entry, removed 1 entry from backup.bhive (5 files unchanged, saved in place); 100 B → 120 B",
    );
  });

  it("says when there's nothing to update, and shows why a check failed", async () => {
    let fail = false;
    fake.handlers.set("archive.update", () => {
      if (fail) throw { code: "NotFound", message: "C:\\data\\gone doesn't exist" };
      return edited({ unchanged: 9, dry_run: true, plan: [] });
    });
    const tab = openTab();
    const user = userEvent.setup();
    render(<UpdateDialog tab={tab} folder={SRC} onClose={() => {}} />);
    const button = screen.getByRole("button", { name: "Update" });
    await waitFor(() => expect(button).toBeDisabled());
    expect(button).toHaveAccessibleDescription("Nothing to update: the archive matches the folder.");

    fail = true;
    await user.clear(screen.getByLabelText("Folder"));
    expect(button).toHaveAccessibleDescription("Choose the folder to update it from.");
    expect(screen.queryByRole("region", { name: "What would change" })).toBeNull();
    await user.type(screen.getByLabelText("Folder"), "C:\\data\\gone");
    expect(await screen.findByText("NotFound: C:\\data\\gone doesn't exist")).toBeInTheDocument();
    // One check once typing stopped, not one a key.
    expect(updates().filter((a) => a.inputs[0] === "C:\\data\\gone")).toHaveLength(1);
    expect(button).toBeEnabled();
  });

  it("offers to sign a signed .bhive again, and Browse… picks another folder", async () => {
    fake.handlers.set("archive.update", () => edited({ added: 1, dry_run: true, plan: [] }));
    const tab = openTab();
    vi.mocked(pickFolder).mockResolvedValueOnce("C:\\data\\other");
    const user = userEvent.setup();
    render(<UpdateDialog tab={tab} folder={SRC} onClose={() => {}} />);
    expect(screen.getByLabelText("Sign with")).toBeInTheDocument();
    expect(screen.getByText("Sign the archive once it's updated.")).toBeInTheDocument();
    await user.click(screen.getByRole("button", { name: "Browse…" }));
    expect(pickFolder).toHaveBeenCalledWith(expect.objectContaining({ directory: true, defaultPath: SRC }));
    await waitFor(() => expect(screen.getByLabelText("Folder")).toHaveValue("C:\\data\\other"));
  });
});

describe("an edit's summary", () => {
  it("says what an update left alone, and when a .bhive was saved in place", () => {
    expect(editSummary(edited({ added: 1, in_place: true }))).toBe("Added 1 file to backup.bhive (saved in place); 100 B → 120 B");
    expect(editSummary(edited({ unchanged: 12 }))).toBe("Nothing changed in backup.bhive (12 files unchanged)");
    expect(editSummary(edited({ removed: 2, copied: 4 }))).toBe("Removed 2 entries from backup.bhive (4 entries copied as they were); 100 B → 120 B");
  });
});
