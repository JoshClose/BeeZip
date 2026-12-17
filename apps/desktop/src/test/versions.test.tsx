// A .bhive's versions in the app (docs/M15.md §3, §5): an earlier version open read-only in a
// tab, the versions in the archive's info with Open, Compact and Repair, each asking first, and
// the archive's tabs listing again afterwards.
import { ask } from "@tauri-apps/plugin-dialog";
import { fireEvent, render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterAll, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { Browser } from "../features/browser/Browser";
import { InfoDialog } from "../features/browser/InfoDialog";
import { compactArgs, repairArgs, repairQuestion } from "../features/browser/Versions";
import { convertArgs, convertOutput } from "../features/create/CreateDialog";
import { extractArgs } from "../features/extract/ExtractDialog";
import { outputSummary } from "../features/jobs/JobsPanel";
import type { ArchiveInfoOutput, ArchiveVersionsOutput, EntryInfo, HistoryInfo } from "../gen/commands";
import { formatTime } from "../lib/format";
import { earlierVersion, editBlocked } from "../lib/edit";
import { type Tab, useArchives, viewArgs } from "../lib/archives";
import { useOpened } from "../lib/opened";
import { dragArgs } from "../lib/drag";
import { dropPaths } from "../lib/drop";
import { useJobs } from "../lib/jobs";
import { useToasts } from "../lib/toasts";
import { useUi } from "../lib/ui";
import { fake } from "./fakeEngine";

vi.mock("../lib/engine", () => import("./fakeEngine"));
vi.mock("@tauri-apps/plugin-dialog", () => ({ ask: vi.fn(async () => true), open: vi.fn(async () => null), save: vi.fn() }));
vi.mock("@tauri-apps/api/event", () => ({ emit: vi.fn(async () => {}), listen: vi.fn(async () => () => {}) }));
vi.mock("@tauri-apps/api/window", () => ({ getCurrentWindow: () => ({ onCloseRequested: async () => () => {} }) }));

const BHIVE = String.raw`C:\work\backup.bhive`;
const MiB = 1024 * 1024;

const history = (patch: Partial<HistoryInfo> = {}): HistoryInfo => ({ version: 5, versions: 5, earlier_bytes: 3 * MiB, ...patch });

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
    history: history(),
    ...patch,
  }) as ArchiveInfoOutput;

const versions: ArchiveVersionsOutput = {
  archive: BHIVE,
  versions: [1, 2, 3, 4, 5].map((n) => ({
    number: n,
    written: n === 1 ? null : `2026-11-0${n}T10:00:00Z`,
    entries: n * 10,
    length: n * MiB,
    signed: n === 2,
    current: n === 5,
  })),
  earlier_bytes: 3 * MiB,
};

const entry = (path: string, kind: EntryInfo["kind"] = "file", patch: Partial<EntryInfo> = {}): EntryInfo => ({
  id: 1,
  path,
  kind,
  size: kind === "dir" ? null : 10,
  packed_size: kind === "dir" ? null : 5,
  modified: null,
  crc32: null,
  method: null,
  encrypted: false,
  target: null,
  ...patch,
});

function openTab(version?: number, patch: Partial<Tab> = {}): Tab {
  const id = useArchives.getState().open(BHIVE, version);
  useArchives.getState().update(id, { info: info(version ? { history: history({ version }) } : {}), ...patch });
  return useArchives.getState().tabs.find((t) => t.id === id)!;
}

const tabNow = (id: string) => useArchives.getState().tabs.find((t) => t.id === id)!;
const callsTo = (name: string) => fake.calls.filter((c) => c.name === name);

beforeEach(() => {
  fake.reset();
  fake.handlers.set("archive.versions", () => versions);
  useArchives.setState({ tabs: [], active: undefined });
  useJobs.setState({ jobs: {}, order: [] });
  useUi.setState({ dialog: undefined, palette: false });
  useToasts.setState({ toasts: [] });
  vi.mocked(ask).mockReset().mockResolvedValue(true);
});

describe("a tab on an earlier version", () => {
  it("is a tab of its own, named for the version, with the way in of the tab it came from", () => {
    const main = useArchives.getState().open(BHIVE);
    useArchives.getState().update(main, { password: "pw", encoding: "cp932" });
    const three = useArchives.getState().open(BHIVE, 3, tabNow(main));
    expect(three).not.toBe(main);
    expect(tabNow(three)).toMatchObject({ name: "backup.bhive (version 3)", atVersion: 3, password: "pw", encoding: "cp932", path: BHIVE });
    // Each opens once: the archive's own tab, and each version's.
    expect(useArchives.getState().open(BHIVE)).toBe(main);
    expect(useArchives.getState().open("c:/work/BACKUP.bhive", 3)).toBe(three);
    expect(useArchives.getState().tabs).toHaveLength(2);
    expect(viewArgs(tabNow(three))).toEqual({ version: 3 });
    expect(viewArgs(tabNow(main))).toEqual({});
  });

  it("is read-only, and reads that version when it lists, extracts or drags out", async () => {
    const tab = openTab(3);
    expect(editBlocked(tab)).toBe(earlierVersion());
    expect(extractArgs(BHIVE, ["a.txt"], { dest: "C:\\out", selectedOnly: true, smart: true, password: "", strip: 0 }, false, undefined, { version: 3 })).toMatchObject({ version: 3, entries: ["a.txt"] });
    expect(dragArgs(tab, { all: true })).toEqual({ archive: BHIVE, version: 3 });
    // Files dropped on it go into a new archive, saying why.
    await dropPaths(["C:\\in\\x.txt"], "entries");
    expect(useUi.getState().dialog).toEqual({ kind: "create", inputs: ["C:\\in\\x.txt"], note: earlierVersion() });
  });
});

describe("the browser on an earlier version", () => {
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

  it("lists, previews, opens and converts that version, with editing off", async () => {
    fake.handlers.set("archive.list", () => ({ entries: [entry("docs", "dir"), entry("a.txt")], total: 2, offset: 0, has_more: false }));
    fake.handlers.set("entry.read", () => ({ entry: "a.txt", index: 1, data: "as it was in version 3", encoding: "text", offset: 0, bytes_read: 22, eof: true, lossy: false }));
    fake.handlers.set("entry.open", () => ({ path: "C:\\Temp\\BeeZip\\a.txt" }));
    fake.handlers.set("archive.info", () => info({ history: history({ version: 3 }) }));
    const tab = openTab(3, { info: undefined });
    render(<Live id={tab.id} />);
    const name = await within(await screen.findByTestId("entry-scroller")).findByText("a.txt");
    expect(callsTo("archive.list")[0].args).toMatchObject({ archive: BHIVE, version: 3, hashes: true });
    await waitFor(() => expect(callsTo("archive.info")[0]?.args).toEqual({ archive: BHIVE, version: 3 }));
    expect(await screen.findByText("Version 3 of 5, read-only")).toBeInTheDocument();

    for (const label of ["Add files…", "Add folder…", "Update from folder…", "Rename", "Delete", "Sign…"]) {
      const button = screen.getByRole("button", { name: label });
      expect(button).toBeDisabled();
      expect(button.parentElement).toHaveAttribute("title", earlierVersion());
    }
    expect(screen.getByRole("button", { name: /Extract all/ })).toBeEnabled();

    // The preview and opening a file read that version.
    fireEvent.mouseDown(name.closest("[role=row]")!, { button: 0 });
    expect(await screen.findByText("as it was in version 3")).toBeInTheDocument();
    expect(callsTo("entry.read")[0].args).toMatchObject({ archive: BHIVE, index: 1, version: 3 });
    fireEvent.keyDown(screen.getByTestId("entry-scroller"), { key: "Enter" });
    await waitFor(() => expect(callsTo("entry.open")[0]?.args).toEqual({ archive: BHIVE, entry: "a.txt", version: 3 }));
    // It's read-only, so a change to the opened file isn't offered back to the archive.
    await new Promise((r) => setTimeout(r, 0));
    expect(useOpened.getState().files).toEqual({});

    // Convert writes that version, named for it.
    const convert = screen.getByRole("button", { name: "Convert…" });
    expect(convert).toBeEnabled();
    await userEvent.setup().click(convert);
    expect(useUi.getState().dialog).toEqual({ kind: "convert", tab: tab.id });
    expect(convertOutput(BHIVE, "zip", 3)).toBe("C:\\work\\backup (version 3).zip");
    const form = { inputs: [], output: "C:\\work\\backup (version 3).zip", format: "zip" as const, solid: true, password: "", encryption: "aes256" as const, encryptHeaders: false, volumeSize: "", exclude: "" };
    expect(convertArgs(tabNow(tab.id), form, false)).toMatchObject({ archive: BHIVE, output: "C:\\work\\backup (version 3).zip", version: 3 });

    // Testing reads that version.
    fake.handlers.set("archive.test", () => ({ entries: 2, bytes: 10, note: null }));
    await userEvent.setup().click(screen.getByRole("button", { name: "Test" }));
    await waitFor(() => expect(callsTo("archive.test")[0]?.args).toEqual({ archive: BHIVE, version: 3 }));
  });

  it("says when the last edit was cut short, and the note opens the info", async () => {
    fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
    const tab = openTab(undefined, { info: info({ history: history({ cut_short: 4096 }) }) });
    render(<Live id={tab.id} />);
    await userEvent.setup().click(await screen.findByRole("button", { name: /The last edit was cut short/ }));
    expect(useUi.getState().dialog).toEqual({ kind: "info", tab: tab.id });
  });

  // A split .bhive opens with a volume missing between its first and its last (volume.rs).
  const gone = String.raw`C:\work\backup.bhive.003`;
  const gapped = () =>
    info({
      volumes: [String.raw`C:\work\backup.bhive.001`, String.raw`C:\work\backup.bhive.002`, String.raw`C:\work\backup.bhive.004`],
      missing_volumes: [gone],
    });

  it("says when a volume is missing, and the note opens the info", async () => {
    fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
    const tab = openTab(undefined, { info: gapped() });
    render(<Live id={tab.id} />);
    await userEvent.setup().click(await screen.findByRole("button", { name: /Not every volume is here/ }));
    expect(useUi.getState().dialog).toEqual({ kind: "info", tab: tab.id });
  });

  it("lists the missing volumes in the info, and what they cost", () => {
    const tab = openTab(undefined, { info: gapped() });
    render(<InfoDialog tab={tab} onClose={vi.fn()} />);
    const row = screen.getByText("Missing volumes").parentElement!;
    expect(row).toHaveTextContent(gone);
    expect(row).toHaveTextContent("Files with any of their bytes in these can't be extracted. The rest can.");
  });

  it("says nothing of missing volumes when none is", async () => {
    fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
    const tab = openTab();
    render(<Live id={tab.id} />);
    await screen.findByRole("button", { name: "Test" });
    expect(screen.queryByText(/Not every volume is here/)).toBeNull();
  });

  // A volume shorter than the others was cut short: the files past its end are lost.
  const cut = String.raw`C:\work\backup.bhive.002`;
  const shortened = () =>
    info({
      volumes: [String.raw`C:\work\backup.bhive.001`, cut, String.raw`C:\work\backup.bhive.003`],
      short_volumes: [cut],
    });

  it("says when a volume is cut short, and the info lists it", async () => {
    fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
    const tab = openTab(undefined, { info: shortened() });
    const { unmount } = render(<Live id={tab.id} />);
    await userEvent.setup().click(await screen.findByRole("button", { name: /Not every volume is whole/ }));
    expect(useUi.getState().dialog).toEqual({ kind: "info", tab: tab.id });
    unmount();
    render(<InfoDialog tab={tab} onClose={vi.fn()} />);
    const row = screen.getByText("Volumes cut short").parentElement!;
    expect(row).toHaveTextContent(cut);
    expect(row).toHaveTextContent("Files with any of their bytes past the end of these can't be extracted. The rest can.");
    expect(screen.queryByText("Missing volumes")).toBeNull();
  });

  // A .bhive whose end is missing (its last volume, a download cut short) opens from the
  // records before its cells, when asked (docs/bhive.md §8).
  const incomplete = {
    code: "Corrupt",
    message: "bhive: the file doesn't end with a .bhive footer: the archive is incomplete or damaged. Opened with `recover`, it lists what is left of it.",
    details: { param: "recover" },
  };

  it("offers to open what's left of a .bhive whose end is missing, and then reads it so", async () => {
    fake.handlers.set("archive.list", (args) => {
      if (!(args as { recover?: boolean }).recover) throw incomplete;
      return { entries: [entry("a.txt")], total: 1, offset: 0, has_more: false };
    });
    fake.handlers.set("archive.info", () => info({ not_editable: "the archive is incomplete" }));
    const tab = openTab(undefined, { info: undefined });
    render(<Live id={tab.id} />);
    const user = userEvent.setup();
    expect(await screen.findByText(/The end of this archive is missing/)).toBeInTheDocument();
    await user.click(screen.getByRole("button", { name: "Open what's left" }));
    await within(await screen.findByTestId("entry-scroller")).findByText("a.txt");
    expect(tabNow(tab.id).recover).toBe(true);
    expect(callsTo("archive.list").at(-1)?.args).toMatchObject({ archive: BHIVE, recover: true });
    await waitFor(() => expect(callsTo("archive.info").at(-1)?.args).toEqual({ archive: BHIVE, recover: true }));
    expect(screen.getByText(/Incomplete: showing what's left/)).toBeInTheDocument();
    expect(viewArgs(tabNow(tab.id))).toEqual({ recover: true });
    expect(extractArgs(BHIVE, [], { dest: "C:\\out", selectedOnly: false, smart: true, password: "", strip: 0 }, false, undefined, viewArgs(tabNow(tab.id)))).toMatchObject({ recover: true });

    // Testing reads what's left too.
    fake.handlers.set("archive.test", () => ({ entries: 1, bytes: 10, note: null }));
    await user.click(screen.getByRole("button", { name: "Test" }));
    await waitFor(() => expect(callsTo("archive.test")[0]?.args).toEqual({ archive: BHIVE, recover: true }));
  });

  it("offers nothing of the kind for other damage", async () => {
    fake.handlers.set("archive.list", () => {
      throw { code: "Corrupt", message: "bhive: cell 3 fails its checksum" };
    });
    const tab = openTab(undefined, { info: undefined });
    render(<Live id={tab.id} />);
    await screen.findByText(/Couldn't open/);
    expect(screen.queryByRole("button", { name: "Open what's left" })).toBeNull();
    expect(screen.queryByText(/The end of this archive is missing/)).toBeNull();
  });
});

describe("the info of a .bhive with versions", () => {
  it("lists them, and Open shows one read-only in a tab", async () => {
    const tab = openTab(undefined, { password: "pw" });
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<InfoDialog tab={tab} onClose={onClose} />);
    expect(screen.getByText("5 of 5")).toBeInTheDocument();
    const table = await screen.findByRole("table");
    const rows = within(table).getAllByRole("row");
    // The newest first, the current one marked and shown here.
    expect(rows[1]).toHaveTextContent("5 (current)");
    expect(rows[1]).toHaveTextContent("Shown here");
    expect(rows[1]).toHaveAttribute("aria-current", "true");
    expect(within(rows[4]).getAllByRole("cell").map((c) => c.textContent?.trim())).toEqual(["2", formatTime("2026-11-02T10:00:00Z"), "20", "2.0 MiB", "Yes", "Open"]);
    expect(rows[5]).toHaveTextContent("Not recorded");
    expect(callsTo("archive.versions")[0]).toMatchObject({ args: { archive: BHIVE, password: "pw" }, forTab: true });
    expect(screen.getByText("Earlier versions use").parentElement).toHaveTextContent("Earlier versions use 3.0 MiB");

    await user.click(within(rows[3]).getByRole("button", { name: "Open version 3" }));
    expect(onClose).toHaveBeenCalled();
    const opened = useArchives.getState().tabs.find((t) => t.atVersion === 3);
    expect(opened).toMatchObject({ name: "backup.bhive (version 3)", password: "pw" });
    expect(useArchives.getState().active).toBe(opened?.id);
  });

  it("in an earlier version's tab, marks that one, opens the current one, and has no Compact", async () => {
    const main = openTab();
    const tab = openTab(3);
    const onClose = vi.fn();
    render(<InfoDialog tab={tab} onClose={onClose} />);
    expect(screen.getByText("3 of 5")).toHaveTextContent("3 of 5, read-only");
    const rows = within(await screen.findByRole("table")).getAllByRole("row");
    expect(rows[3]).toHaveTextContent("Shown here");
    expect(screen.queryByRole("button", { name: /Compact/ })).toBeNull();
    await userEvent.setup().click(within(rows[1]).getByRole("button", { name: "Open the current version" }));
    expect(useArchives.getState().active).toBe(main.id);
    expect(useArchives.getState().tabs).toHaveLength(2);
  });

  it("compacts after asking, keeping the latest earlier versions asked for, and lists again", async () => {
    fake.handlers.set("archive.compact", () => ({ archive: BHIVE, bytes_before: 5 * MiB, bytes_after: 3 * MiB, versions: 3 }));
    const tab = openTab(undefined, { password: "pw" });
    const earlier = openTab(3);
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<InfoDialog tab={tab} onClose={onClose} />);
    await screen.findByRole("table");
    await user.click(screen.getByRole("button", { name: "Compact…" }));

    const dialog = screen.getByRole("dialog", { name: "Compact backup.bhive?" });
    expect(dialog).toHaveAccessibleDescription(/without what only its earlier versions use \(3\.0 MiB if it keeps none\)/);
    expect(within(dialog).getByText("Only the current version stays.")).toBeInTheDocument();
    const keep = within(dialog).getByLabelText("Earlier versions to keep");
    await user.clear(keep);
    await user.type(keep, "9");
    // At most the earlier versions there are.
    expect(keep).toHaveValue(4);
    await user.clear(keep);
    await user.type(keep, "2");
    expect(within(dialog).getByText("The current version stays, with the 2 before it.")).toBeInTheDocument();
    await user.click(within(dialog).getByRole("button", { name: "Compact" }));

    expect(onClose).toHaveBeenCalled();
    await waitFor(() => expect(callsTo("archive.compact")[0]?.args).toEqual({ archive: BHIVE, keep_versions: 2, password: "pw" }));
    // Every tab on the archive lists again.
    await waitFor(() => expect(tabNow(tab.id).version).toBe(1));
    expect(tabNow(earlier.id).version).toBe(1);
    expect(tabNow(tab.id).info).toBeUndefined();
    const job = Object.values(useJobs.getState().jobs).find((j) => j.command === "archive.compact");
    expect(job?.title).toBe("Compacting backup.bhive");
    expect(outputSummary("archive.compact", job?.output)).toBe("Compacted backup.bhive, keeping 3 versions; 5.0 MiB → 3.0 MiB");
    expect(compactArgs(tab, 0)).toEqual({ archive: BHIVE, password: "pw" });
  });

  it("cancelling Compact changes nothing; a .bhive that can't be edited can't be compacted", async () => {
    const tab = openTab();
    const user = userEvent.setup();
    const { unmount } = render(<InfoDialog tab={tab} onClose={() => {}} />);
    await user.click(screen.getByRole("button", { name: "Compact…" }));
    await user.click(within(screen.getByRole("dialog", { name: "Compact backup.bhive?" })).getByRole("button", { name: "Cancel" }));
    expect(screen.queryByRole("dialog", { name: "Compact backup.bhive?" })).toBeNull();
    expect(callsTo("archive.compact")).toHaveLength(0);
    unmount();

    const locked = openTab(undefined, { info: info({ not_editable: "backup.bhive is read-only" }) });
    render(<InfoDialog tab={locked} onClose={() => {}} />);
    const compact = screen.getByRole("button", { name: "Compact…" });
    expect(compact).toBeDisabled();
    expect(compact.parentElement).toHaveAttribute("title", "backup.bhive is read-only");
  });

  it("warns of an edit cut short, and Repair asks first", async () => {
    fake.handlers.set("archive.repair", () => ({ archive: BHIVE, bytes_before: 6 * MiB, bytes_after: 5 * MiB, version: 5 }));
    const cut = history({ cut_short: MiB });
    const tab = openTab(undefined, { info: info({ history: cut }) });
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<InfoDialog tab={tab} onClose={onClose} />);
    const alert = screen.getByRole("alert");
    expect(alert).toHaveTextContent("An edit of backup.bhive was cut short.");
    expect(alert).toHaveTextContent("BeeZip shows version 5, the last complete one. The 1.0 MiB the edit left after it can be cut off.");

    vi.mocked(ask).mockResolvedValueOnce(false);
    await user.click(within(alert).getByRole("button", { name: "Repair…" }));
    expect(onClose).toHaveBeenCalled();
    await waitFor(() => expect(ask).toHaveBeenCalledWith(repairQuestion("backup.bhive", cut), expect.objectContaining({ okLabel: "Repair", kind: "warning" })));
    expect(callsTo("archive.repair")).toHaveLength(0);

    await user.click(within(alert).getByRole("button", { name: "Repair…" }));
    await waitFor(() => expect(callsTo("archive.repair")[0]).toMatchObject({ args: { archive: BHIVE }, forTab: true }));
    // An encrypted archive's versions are checked with the way in typed for the tab.
    expect(repairArgs({ ...tab, id: openTab(undefined, { password: "pw" }).id })).toEqual({ archive: BHIVE, password: "pw" });
    await waitFor(() => expect(tabNow(tab.id).version).toBe(1));
    expect(repairQuestion("backup.bhive", cut)).toBe(
      "Repair backup.bhive?\n\nAn edit of it was cut short. BeeZip cuts it back to version 5, the last complete one, as it was before that edit. What the edit wrote (1.0 MiB) is lost.",
    );
    const job = Object.values(useJobs.getState().jobs).find((j) => j.command === "archive.repair");
    expect(outputSummary("archive.repair", job?.output)).toBe("Cut backup.bhive back to version 5; 6.0 MiB → 5.0 MiB");
  });

  it("shows nothing of versions for a .bhive that has none, nor for other formats", () => {
    const tab = openTab(undefined, { info: info({ history: history({ version: 1, versions: 1, earlier_bytes: 0 }), comment: "nightly" }) });
    render(<InfoDialog tab={tab} onClose={() => {}} />);
    expect(screen.queryByRole("heading", { name: "Versions" })).toBeNull();
    expect(screen.queryByText("Version")).toBeNull();
    // Its comment shows, as a zip's does.
    expect(screen.getByText("nightly")).toBeInTheDocument();
    expect(callsTo("archive.versions")).toHaveLength(0);
  });

  it("summarises the versions command", () => {
    expect(outputSummary("archive.versions", versions)).toBe("5 versions");
    expect(outputSummary("archive.versions", { ...versions, cut_short: 10 })).toBe("5 versions; the last edit was cut short");
    expect(outputSummary("archive.repair", { archive: BHIVE, bytes_before: 5, bytes_after: 5, version: 5 })).toBe("backup.bhive needed no repair");
  });
});
