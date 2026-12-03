// A .bhive's recovery data in the app (docs/M17.md §5): the amount beside the level in New archive,
// remembered; the info's row with Add recovery data…; Compact keeping it; a test or an extraction
// that finds damage, with Repair… in the tab; and Repair mending beside the archive, into a file
// chosen, or in place. The commands are fakes: the core behind them is built elsewhere.
import { ask, save as pickOutput } from "@tauri-apps/plugin-dialog";
import { render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterAll, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { Browser, testArchive } from "../features/browser/Browser";
import { InfoDialog } from "../features/browser/InfoDialog";
import { compactArgs, compactRecoveryOptions } from "../features/browser/Versions";
import { type CreateForm, CreateDialog, convertArgs, createArgs, recoveryHint } from "../features/create/CreateDialog";
import { ExtractDialog } from "../features/extract/ExtractDialog";
import { outputSummary } from "../features/jobs/JobsPanel";
import { damageText } from "../features/recovery/DamageLine";
import { AddRecoveryDataDialog, removeQuestion, startingAmount } from "../features/recovery/RecoveryData";
import { repairNotReady, repairReport, RepairDialog } from "../features/recovery/RepairDialog";
import { SettingsDialog } from "../features/settings/Settings";
import type { ArchiveInfoOutput, ArchiveRepairOutput, Config, FormatsListOutput, HistoryInfo, RecoveryDataCheck, RecoveryDataInfo } from "../gen/commands";
import { type Tab, useArchives } from "../lib/archives";
import { useJobs } from "../lib/jobs";
import {
  amountOptions,
  configuredRecoveryData,
  damageLine,
  lastRecoveryData,
  mendArgs,
  noteDamage,
  openRepair,
  recoveryCheckOf,
  recoveryInfoOf,
  recoveryLine,
  rememberRecoveryData,
  repairedPath,
  repairSummary,
  uncoveredLine,
  withoutRepairHint,
} from "../lib/recovery";
import { useToasts } from "../lib/toasts";
import { useUi } from "../lib/ui";
import { fake } from "./fakeEngine";

vi.mock("../lib/engine", () => import("./fakeEngine"));
vi.mock("@tauri-apps/plugin-dialog", () => ({ ask: vi.fn(async () => true), open: vi.fn(async () => null), save: vi.fn(async () => null) }));
vi.mock("@tauri-apps/plugin-opener", () => ({ openPath: vi.fn(async () => {}), revealItemInDir: vi.fn(async () => {}) }));
vi.mock("@tauri-apps/api/event", () => ({ emit: vi.fn(async () => {}), listen: vi.fn(async () => () => {}) }));
vi.mock("@tauri-apps/api/window", () => ({ getCurrentWindow: () => ({ onCloseRequested: async () => () => {} }) }));
vi.mock("@tauri-apps/api/app", () => ({ setTheme: vi.fn(async () => {}) }));

const BHIVE = String.raw`C:\work\backup.bhive`;
const REPAIRED = String.raw`C:\work\backup (repaired).bhive`;
const KiB = 1024;
const MiB = 1024 * KiB;

const recovery = (patch: Partial<RecoveryDataInfo> = {}): RecoveryDataInfo => ({ amount: "3%", bytes: 3 * MiB, places: 128, run: 3 * MiB, parts: 1, uncovered: 0, ...patch });

const check = (patch: Partial<RecoveryDataCheck> = {}): RecoveryDataCheck => ({
  info: recovery(),
  damaged: true,
  mendable: true,
  blocks: 2,
  bytes: 480 * KiB,
  unmendable_parts: 0,
  ...patch,
});

const history = (patch: Partial<HistoryInfo> = {}): HistoryInfo => ({ version: 1, versions: 1, earlier_bytes: 0, ...patch });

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

function openTab(patch: Partial<Tab> = {}, path = BHIVE, version?: number): Tab {
  const id = useArchives.getState().open(path, version);
  useArchives.getState().update(id, { info: info({ recovery_data: recovery() }), ...patch });
  return tabNow(id);
}

const tabNow = (id: string) => useArchives.getState().tabs.find((t) => t.id === id)!;
const callsTo = (name: string) => fake.calls.filter((c) => c.name === name);
const toasts = () => useToasts.getState().toasts;

function Live({ id }: { id: string }) {
  const tab = useArchives((s) => s.tabs.find((t) => t.id === id));
  return tab ? <Browser tab={tab} /> : null;
}

beforeEach(() => {
  fake.reset();
  fake.handlers.set("archive.list", () => ({ entries: [], total: 0, offset: 0, has_more: false }));
  useArchives.setState({ tabs: [], active: undefined });
  useJobs.setState({ jobs: {}, order: [] });
  useUi.setState({ dialog: undefined, palette: false });
  useToasts.setState({ toasts: [] });
  localStorage.clear();
});

describe("what the app says of recovery data", () => {
  it("says what it mends, in the part that mends least", () => {
    expect(recoveryLine(recovery())).toBe("3% · mends up to 128 damaged places, or 3.0 MiB in a row");
    // A size has no percentage: its bytes stand for it.
    expect(recoveryLine(recovery({ amount: null, bytes: 50 * MiB, places: 1, run: 64 * KiB }))).toBe("50 MiB · mends up to 1 damaged place, or 64 KiB in a row");
    expect(recoveryLine(recovery({ parts: 3 }))).toBe("3% · mends up to 128 damaged places, or 3.0 MiB in a row, in each of its 3 parts");
    expect(uncoveredLine(recovery())).toBeUndefined();
    expect(uncoveredLine(recovery({ uncovered: 1.5 * MiB }))).toBe("The last edit isn't covered: 1.5 MiB written by a BeeZip without recovery data.");
  });

  it("says what a test found, as beezip test does", () => {
    expect(damageLine(check())).toBe("Damaged in 2 places (480 KiB); the recovery data can mend it.");
    expect(damageLine(check({ mendable: false, blocks: 9, bytes: 2.25 * MiB, unmendable_parts: 1 }))).toBe(
      "Damaged in 9 places (2.3 MiB): more than the recovery data mends (up to 128 places, or 3.0 MiB in a row).",
    );
    expect(damageLine(check({ mendable: false, blocks: 1, unmendable_parts: 1, info: recovery({ places: 1, run: 64 * KiB }) }))).toBe(
      "Damaged in 1 place (480 KiB): more than the recovery data mends (up to 1 place, or 64 KiB in a row).",
    );
    // Only the recovery data's own blocks.
    expect(damageLine(check({ blocks: 2, bytes: 0 }))).toBe("Damaged in 2 places of the recovery data itself; the recovery data can mend it.");
    expect(damageLine(check({ damaged: false, blocks: 0, bytes: 0 }))).toBe("No damage in what the recovery data covers.");
  });

  it("reads a Corrupt error's recovery data from its details", () => {
    const c = check();
    expect(recoveryCheckOf({ code: "Corrupt", message: "1 damaged entry", details: { errors_total: 1, recovery_data: c } })).toEqual(c);
    expect(recoveryCheckOf({ code: "Corrupt", message: "1 damaged entry", details: { errors_total: 1 } })).toBeUndefined();
    expect(recoveryCheckOf({ code: "Corrupt", message: "x", details: [1] })).toBeUndefined();
    expect(recoveryCheckOf("boom")).toBeUndefined();
  });

  it("reads the recovery data any other command's Corrupt error says the archive has, and drops its pointer to beezip repair", () => {
    const err = { code: "Corrupt", message: `a.txt: checksum mismatch. The archive has recovery data, which may mend it: beezip repair "${BHIVE}"`, details: { recovery_data_info: recovery() } };
    expect(recoveryInfoOf(err)).toEqual(recovery());
    expect(recoveryInfoOf({ code: "Corrupt", message: "x", details: { recovery_data_info: "3%" } })).toBeUndefined();
    expect(recoveryCheckOf(err)).toBeUndefined();
    expect(withoutRepairHint(err.message)).toBe("a.txt: checksum mismatch");
    expect(withoutRepairHint("a.txt: checksum mismatch")).toBe("a.txt: checksum mismatch");
    // A test's or a repair's verdict, which the tab's line says in its own words.
    expect(withoutRepairHint("1 damaged entry (a.txt: checksum mismatch). It is damaged in 2 places (480.0 KiB), and the recovery data can mend it: `beezip repair a.bhive`")).toBe(
      "1 damaged entry (a.txt: checksum mismatch)",
    );
    expect(withoutRepairHint("1 damaged entry (a.txt: x). Its recovery data finds no damage in what it covers, so it can't mend this")).toBe("1 damaged entry (a.txt: x)");
  });

  it("offers Off and 1, 3 (suggested), 5 and 10 %, and a setting's own amount", () => {
    expect(amountOptions().map((o) => o.label)).toEqual(["Off", "1%", "3% (suggested)", "5%", "10%"]);
    expect(amountOptions("50MiB").map((o) => o.id)).toEqual(["off", "1%", "3%", "5%", "10%", "50MiB"]);
    expect(amountOptions("3%")).toHaveLength(5);
    expect(amountOptions("off")).toHaveLength(5);
  });

  it("names the mended archive beside the damaged one", () => {
    expect(repairedPath(BHIVE)).toBe(REPAIRED);
    expect(repairedPath(String.raw`C:\w\X.BHIVE`)).toBe(String.raw`C:\w\X (repaired).BHIVE`);
    expect(repairedPath(String.raw`C:\w.d\backup`)).toBe(String.raw`C:\w.d\backup (repaired)`);
  });

  it("gives Repair the tab's way in and where to write", () => {
    const tab = openTab({ password: "pw" });
    expect(mendArgs(tab, { kind: "beside" })).toEqual({ archive: BHIVE, password: "pw" });
    expect(mendArgs(tab, { kind: "file", path: "D:\\safe\\b.bhive" })).toEqual({ archive: BHIVE, password: "pw", to: "D:\\safe\\b.bhive" });
    expect(mendArgs(tab, { kind: "in-place" })).toEqual({ archive: BHIVE, password: "pw", in_place: true });
  });

  it("reads `[bhive] recovery_data` from the settings", () => {
    const config = (recovery_data: string) => ({ bhive: { recovery_data } }) as unknown as Config;
    expect(configuredRecoveryData(undefined)).toBeUndefined();
    expect(configuredRecoveryData(config("off"))).toBe("off");
    expect(configuredRecoveryData(config(" "))).toBe("off");
    expect(configuredRecoveryData(config("5%"))).toBe("5%");
  });

  it("opens Repair from the palette, or the info for an edit cut short", () => {
    openRepair({ id: "t1", info: info() });
    expect(useUi.getState().dialog).toEqual({ kind: "repair", tab: "t1" });
    openRepair({ id: "t1", info: info({ history: history({ cut_short: 10 }) }) });
    expect(useUi.getState().dialog).toEqual({ kind: "info", tab: "t1" });
    openRepair({ id: "t2", info: info({ format: "zip" }) });
    expect(useUi.getState().dialog).toEqual({ kind: "info", tab: "t2" });
    // Damage known as well: Repair mends first, then cuts back the mended file.
    openRepair({ id: "t1", info: info({ history: history({ cut_short: 10 }) }), damage: { check: check() } });
    expect(useUi.getState().dialog).toEqual({ kind: "repair", tab: "t1" });
  });
});

describe("New archive", () => {
  const levels = (min: number, max: number, d: number) => ({ min, max, default: d });
  const caps = { list: true, extract: true, create: true, append: true, delete: true, rename: true, encrypt: false, encrypt_headers: false, solid: false, volumes: true, random_access: true };
  const formats = {
    formats: [
      { id: "bhive", name: "BeeZip", extensions: [".bhive"], caps, methods: [], encryption: [], menu: true, levels: levels(0, 4, 2), level_names: ["none", "fast", "balanced", "high", "max"] },
      { id: "zip", name: "Zip", extensions: [".zip"], caps, methods: [{ id: "deflate", levels: levels(1, 9, 6) }], encryption: ["aes256"], menu: true, levels: null, level_names: [] },
    ],
    codecs: [],
    create: ["bhive", "zip"],
  } as unknown as FormatsListOutput;
  const form = (patch: Partial<CreateForm>): CreateForm => ({
    inputs: [String.raw`C:\work\src`],
    output: String.raw`C:\work\src.bhive`,
    format: "bhive",
    solid: true,
    password: "",
    encryption: "aes256",
    encryptHeaders: true,
    volumeSize: "",
    exclude: "",
    ...patch,
  });

  beforeEach(() => {
    fake.handlers.set("formats.list", () => formats);
    fake.handlers.set("archive.create", () => ({ path: String.raw`C:\work\src.bhive` }));
  });

  it("passes recovery data only for a .bhive, and only when it's chosen", () => {
    const base = { output: String.raw`C:\work\src.bhive`, inputs: [String.raw`C:\work\src`], format: "bhive" };
    expect(createArgs(form({}), formats)).toEqual(base);
    expect(createArgs(form({ recoveryData: "3%" }), formats)).toEqual({ ...base, recovery_data: "3%" });
    expect(createArgs(form({ recoveryData: "off" }), formats)).toEqual({ ...base, recovery_data: "off" });
    expect(createArgs(form({ format: "zip", output: "C:\\work\\src.zip", recoveryData: "3%" }), formats)).not.toHaveProperty("recovery_data");
    // Converting into a .bhive takes it too.
    const source = openTab({}, String.raw`C:\work\old.zip`);
    expect(convertArgs(source, form({ recoveryData: "5%" }), false, formats)).toMatchObject({ archive: String.raw`C:\work\old.zip`, format: "bhive", recovery_data: "5%" });
    expect(recoveryHint(undefined, undefined)).toBe("Lets Repair rebuild damaged parts of the archive byte for byte. Default off.");
    expect(recoveryHint(undefined, "5%")).toBe("Lets Repair rebuild damaged parts of the archive byte for byte. Default 5%, from the settings.");
    expect(recoveryHint(undefined, "off")).toBe("Lets Repair rebuild damaged parts of the archive byte for byte. Default off.");
    expect(recoveryHint("3%", "5%")).toBe("Lets Repair rebuild damaged parts of the archive byte for byte.");
  });

  it("offers it beside the level, off by default, and remembers the last chosen", async () => {
    const user = userEvent.setup();
    const { unmount } = render(<CreateDialog inputs={[String.raw`C:\work\src`]} onClose={() => {}} />);
    await waitFor(() => expect(screen.getByRole("option", { name: "zip" })).toBeInTheDocument());
    const select = screen.getByLabelText("Recovery data");
    expect(select).toHaveValue("off");
    expect(screen.getByText("Lets Repair rebuild damaged parts of the archive byte for byte. Default off.")).toBeInTheDocument();
    // Right after the level.
    const level = screen.getByLabelText("Level");
    expect(level.compareDocumentPosition(select) & Node.DOCUMENT_POSITION_FOLLOWING).toBeTruthy();
    expect(within(select).getAllByRole("option").map((o) => o.textContent)).toEqual(["Off", "1%", "3% (suggested)", "5%", "10%"]);

    // Only a .bhive has it.
    await user.selectOptions(screen.getByLabelText("Format"), "zip");
    expect(screen.queryByLabelText("Recovery data")).toBeNull();
    await user.selectOptions(screen.getByLabelText("Format"), "bhive");

    await user.selectOptions(screen.getByLabelText("Recovery data"), "3%");
    await user.click(screen.getByRole("button", { name: "Create" }));
    await waitFor(() => expect(callsTo("archive.create")[0]?.args).toMatchObject({ format: "bhive", recovery_data: "3%" }));
    expect(lastRecoveryData()).toBe("3%");
    unmount();

    render(<CreateDialog inputs={[String.raw`C:\work\src`]} onClose={() => {}} />);
    await waitFor(() => expect(screen.getByRole("option", { name: "zip" })).toBeInTheDocument());
    expect(screen.getByLabelText("Recovery data")).toHaveValue("3%");
  });

  it("starts at `[bhive] recovery_data` from the settings until one is chosen", async () => {
    fake.handlers.set("settings.get", () => ({ path: null, exists: true, settings: { levels: {}, bhive: { recovery_data: "5%" } }, warnings: [], error: null }));
    const user = userEvent.setup();
    render(<CreateDialog inputs={[String.raw`C:\work\src`]} onClose={() => {}} />);
    await waitFor(() => expect(screen.getByLabelText("Recovery data")).toHaveValue("5%"));
    expect(screen.getByText(/Default 5%, from the settings\./)).toBeInTheDocument();
    // Left alone, the engine takes the setting itself: nothing to pass.
    await user.click(screen.getByRole("button", { name: "Create" }));
    await waitFor(() => expect(callsTo("archive.create")).toHaveLength(1));
    expect(callsTo("archive.create")[0].args).not.toHaveProperty("recovery_data");
    expect(lastRecoveryData()).toBeUndefined();
  });
});

describe("the info's recovery data", () => {
  it("says what it mends, and offers no more when it covers the whole archive", () => {
    const tab = openTab();
    render(<InfoDialog tab={tab} onClose={() => {}} />);
    const row = screen.getByText("Recovery data").parentElement!;
    expect(row).toHaveTextContent("3% · mends up to 128 damaged places, or 3.0 MiB in a row");
    // Only Remove…: nothing to add.
    expect(within(row).getAllByRole("button").map((b) => b.textContent?.trim())).toEqual(["Remove…"]);
  });

  it("says the last edit isn't covered, and offers Add recovery data…", async () => {
    const tab = openTab({ info: info({ recovery_data: recovery({ uncovered: 2 * MiB }) }) });
    render(<InfoDialog tab={tab} onClose={() => {}} />);
    const row = screen.getByText("Recovery data").parentElement!;
    expect(row).toHaveTextContent("The last edit isn't covered: 2.0 MiB written by a BeeZip without recovery data.");
    await userEvent.setup().click(within(row).getByRole("button", { name: "Add recovery data…" }));
    expect(useUi.getState().dialog).toEqual({ kind: "recovery-data", tab: tab.id });
  });

  it("says when there's none, with Add recovery data…, except on an earlier version or a file that can't be edited", () => {
    const tab = openTab({ info: info() });
    const { unmount } = render(<InfoDialog tab={tab} onClose={() => {}} />);
    let row = screen.getByText("Recovery data").parentElement!;
    expect(row).toHaveTextContent("None");
    expect(within(row).getByRole("button", { name: "Add recovery data…" })).toBeEnabled();
    unmount();

    const locked = openTab({ info: info({ not_editable: "backup.bhive is read-only" }) }, String.raw`C:\work\locked.bhive`);
    const second = render(<InfoDialog tab={locked} onClose={() => {}} />);
    const add = screen.getByRole("button", { name: "Add recovery data…" });
    expect(add).toBeDisabled();
    expect(add.parentElement).toHaveAttribute("title", "backup.bhive is read-only");
    second.unmount();

    const earlier = openTab({ info: info({ history: history({ version: 2, versions: 3 }) }) }, BHIVE, 2);
    render(<InfoDialog tab={earlier} onClose={() => {}} />);
    row = screen.getByText("Recovery data").parentElement!;
    expect(row).toHaveTextContent("None");
    expect(within(row).queryByRole("button", { name: "Add recovery data…" })).toBeNull();
  });

  it("removes it from an archive with no earlier versions, after asking, by compacting without it", async () => {
    fake.handlers.set("archive.compact", () => ({ archive: BHIVE, bytes_before: 105 * MiB, bytes_after: 100 * MiB, versions: 1 }));
    vi.mocked(ask).mockReset().mockResolvedValueOnce(false).mockResolvedValueOnce(true);
    const tab = openTab({ password: "pw" });
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<InfoDialog tab={tab} onClose={onClose} />);
    const row = screen.getByText("Recovery data").parentElement!;
    await user.click(within(row).getByRole("button", { name: "Remove…" }));
    expect(onClose).toHaveBeenCalled();
    await waitFor(() => expect(ask).toHaveBeenCalledWith(removeQuestion("backup.bhive"), expect.objectContaining({ okLabel: "Remove", kind: "warning" })));
    expect(callsTo("archive.compact")).toHaveLength(0);
    await user.click(within(row).getByRole("button", { name: "Remove…" }));
    await waitFor(() => expect(callsTo("archive.compact")[0]?.args).toEqual({ archive: BHIVE, password: "pw", recovery_data: "off" }));
    await waitFor(() => expect(tabNow(tab.id).version).toBe(1));
    expect(removeQuestion("backup.bhive")).toBe(
      "Remove the recovery data from backup.bhive?\n\nBeeZip writes the archive again without it, as compacting does. Repair can't mend damage to it afterwards.",
    );
  });

  it("leaves removing it to Compact… when the archive has earlier versions", async () => {
    fake.handlers.set("archive.versions", () => ({ archive: BHIVE, versions: [], earlier_bytes: MiB }));
    const tab = openTab({ info: info({ recovery_data: recovery(), history: history({ version: 2, versions: 2, earlier_bytes: MiB }) }) });
    render(<InfoDialog tab={tab} onClose={() => {}} />);
    expect(screen.queryByRole("button", { name: "Remove…" })).toBeNull();
    expect(screen.getByRole("button", { name: "Compact…" })).toBeInTheDocument();
    await screen.findByText("Earlier versions use");
  });

  it("has no row for other formats", () => {
    const tab = openTab({ info: info({ format: "zip", chain: "zip", history: undefined }) }, String.raw`C:\work\a.zip`);
    render(<InfoDialog tab={tab} onClose={() => {}} />);
    expect(screen.queryByText("Recovery data")).toBeNull();
  });
});

describe("Add recovery data…", () => {
  const added = { archive: BHIVE, bytes_before: 100 * MiB, bytes_after: 105 * MiB, recovery_data: recovery({ amount: "5%", bytes: 5 * MiB, run: 5 * MiB }) };

  it("adds the amount chosen, needing no password, then lists the archive again", async () => {
    fake.handlers.set("archive.recovery_data", () => added);
    const tab = openTab({ info: info(), password: "pw" });
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<AddRecoveryDataDialog tab={tab} onClose={onClose} />);
    const dialog = screen.getByRole("dialog", { name: "Add recovery data to backup.bhive" });
    expect(dialog).toHaveAccessibleDescription(/needs no password, keeps the signatures and adds no version/);
    const amount = within(dialog).getByLabelText("Amount");
    expect(amount).toHaveValue("3%");
    // Off isn't an amount to add.
    expect(within(amount).getAllByRole("option").map((o) => o.textContent)).toEqual(["1%", "3% (suggested)", "5%", "10%"]);
    await user.selectOptions(amount, "5%");
    await user.click(within(dialog).getByRole("button", { name: "Add" }));

    await waitFor(() => expect(onClose).toHaveBeenCalled());
    expect(callsTo("archive.recovery_data")[0]).toEqual({ name: "archive.recovery_data", args: { archive: BHIVE, amount: "5%" }, forTab: true });
    expect(tabNow(tab.id)).toMatchObject({ version: 1, info: undefined });
    expect(toasts()[0]).toMatchObject({ tone: "info", title: "Added recovery data to backup.bhive", body: "It mends up to 128 damaged places, or 5.0 MiB in a row; 100 MiB → 105 MiB." });
    const job = Object.values(useJobs.getState().jobs).find((j) => j.command === "archive.recovery_data");
    expect(job?.title).toBe("Adding recovery data to backup.bhive");
    expect(outputSummary("archive.recovery_data", job?.output)).toBe("Added recovery data to backup.bhive: it mends up to 128 damaged places, or 5.0 MiB in a row; 100 MiB → 105 MiB");
  });

  it("starts at the archive's own amount, says what it has, and shows a failure in place", async () => {
    fake.handlers.set("archive.recovery_data", () => {
      throw { code: "Conflict", message: "backup.bhive is being edited" };
    });
    const tab = openTab({ info: info({ recovery_data: recovery({ amount: "10%", uncovered: MiB }) }) });
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<AddRecoveryDataDialog tab={tab} onClose={onClose} />);
    expect(screen.getByLabelText("Amount")).toHaveValue("10%");
    expect(screen.getByRole("note")).toHaveTextContent("It has recovery data now: 10% · mends up to 128 damaged places");
    await user.click(screen.getByRole("button", { name: "Add" }));
    expect(await screen.findByRole("alert")).toHaveTextContent("Conflict: backup.bhive is being edited");
    expect(onClose).not.toHaveBeenCalled();
    expect(screen.getByRole("button", { name: "Add" })).toBeEnabled();
  });

  it("says why it can't add to an archive that can't be edited", () => {
    const tab = openTab({ info: info({ not_editable: "backup.bhive is read-only" }) });
    render(<AddRecoveryDataDialog tab={tab} onClose={() => {}} />);
    const add = screen.getByRole("button", { name: "Add" });
    expect(add).toBeDisabled();
    expect(add).toHaveAccessibleDescription("backup.bhive is read-only");
  });

  it("starts at the amount last chosen for a new archive, else the suggested one", () => {
    expect(startingAmount(undefined)).toBe("3%");
    rememberRecoveryData("off");
    expect(startingAmount(undefined)).toBe("3%");
    rememberRecoveryData("10%");
    expect(startingAmount(undefined)).toBe("10%");
    // An amount given as a size isn't offered: the last chosen, then.
    expect(startingAmount(recovery({ amount: null }))).toBe("10%");
    expect(startingAmount(recovery({ amount: "1%" }))).toBe("1%");
  });
});

describe("Compact", () => {
  it("keeps the archive's recovery data, or leaves it out, or takes another amount", async () => {
    expect(compactRecoveryOptions(recovery()).map((o) => o.label)).toEqual(["Keep its own: 3%", "Off: leave it out", "1%", "3% (suggested)", "5%", "10%"]);
    expect(compactRecoveryOptions(recovery({ amount: null, bytes: 50 * MiB }))[0].label).toBe("Keep its own: 50 MiB");
    expect(compactRecoveryOptions(undefined).map((o) => o.id)).toEqual(["", "1%", "3%", "5%", "10%"]);

    fake.handlers.set("archive.versions", () => ({ archive: BHIVE, versions: [], earlier_bytes: 3 * MiB }));
    fake.handlers.set("archive.compact", () => ({ archive: BHIVE, bytes_before: 5 * MiB, bytes_after: 3 * MiB, versions: 1 }));
    const tab = openTab({ info: info({ history: history({ version: 2, versions: 2, earlier_bytes: 3 * MiB }), recovery_data: recovery() }) });
    expect(compactArgs(tab, 0)).toEqual({ archive: BHIVE });
    expect(compactArgs(tab, 1, "off")).toEqual({ archive: BHIVE, keep_versions: 1, recovery_data: "off" });
    const user = userEvent.setup();
    render(<InfoDialog tab={tab} onClose={() => {}} />);
    await user.click(screen.getByRole("button", { name: "Compact…" }));
    const dialog = screen.getByRole("dialog", { name: "Compact backup.bhive?" });
    const select = within(dialog).getByLabelText("Recovery data");
    expect(select).toHaveValue("");
    expect(within(dialog).getByText("One block for the whole compacted archive, at its amount.")).toBeInTheDocument();
    await user.selectOptions(select, "off");
    expect(within(dialog).getByText("The compacted archive has none.")).toBeInTheDocument();
    await user.click(within(dialog).getByRole("button", { name: "Compact" }));
    await waitFor(() => expect(callsTo("archive.compact")[0]?.args).toEqual({ archive: BHIVE, recovery_data: "off" }));
  });
});

describe("a test or an extraction that finds damage", () => {
  // TanStack Virtual sizes the viewport from clientWidth and clientHeight, which jsdom leaves at 0.
  const sizes = { clientHeight: 600, clientWidth: 1200 };
  beforeAll(() => {
    for (const [k, v] of Object.entries(sizes)) Object.defineProperty(HTMLElement.prototype, k, { configurable: true, get: () => v });
  });
  afterAll(() => {
    for (const k of Object.keys(sizes)) delete (HTMLElement.prototype as unknown as Record<string, unknown>)[k];
  });

  it("says the recovery data can mend it, and Repair… opens Repair", async () => {
    fake.handlers.set("archive.test", () => ({ archive: BHIVE, entries: 3, bytes: 10, note: null, recovery_data: check() }));
    const tab = openTab();
    render(<Live id={tab.id} />);
    testArchive(tab);
    const line = await screen.findByRole("alert", { name: "Damage" });
    expect(line).toHaveTextContent("backup.bhive: Damaged in 2 places (480 KiB); the recovery data can mend it.");
    expect(toasts()[0]).toMatchObject({ tone: "error", title: "backup.bhive is damaged", body: "Damaged in 2 places (480 KiB); the recovery data can mend it. Every entry still reads." });
    const job = Object.values(useJobs.getState().jobs).find((j) => j.command === "archive.test");
    expect(outputSummary("archive.test", job?.output)).toBe("All 3 entries are OK (10 B read). Damaged in 2 places (480 KiB); the recovery data can mend it.");

    await userEvent.setup().click(within(line).getByRole("button", { name: "Repair…" }));
    expect(useUi.getState().dialog).toEqual({ kind: "repair", tab: tab.id });

    // A test that finds nothing takes the line away.
    fake.handlers.set("archive.test", () => ({ archive: BHIVE, entries: 3, bytes: 10, note: null, recovery_data: check({ damaged: false, blocks: 0, bytes: 0 }) }));
    testArchive(tabNow(tab.id));
    await waitFor(() => expect(screen.queryByRole("alert", { name: "Damage" })).toBeNull());
    expect(toasts().at(-1)).toMatchObject({ tone: "info", title: "backup.bhive is OK" });
  });

  it("says what is lost when a Corrupt test's recovery data can't mend it", async () => {
    const failure = {
      code: "Corrupt",
      message:
        "3 damaged entries (docs/a.txt: checksum mismatch). It is damaged in 9 places (2.3 MiB), and that's more than the recovery data mends (up to 128 places, or 3.0 MiB in a row), so it can't mend it",
      details: { errors: [], errors_total: 3, recovery_data: check({ mendable: false, blocks: 9, bytes: 2.25 * MiB, unmendable_parts: 1 }) },
    };
    fake.handlers.set("archive.test", () => {
      throw failure;
    });
    const tab = openTab();
    render(<Live id={tab.id} />);
    testArchive(tab);
    const line = await screen.findByRole("alert", { name: "Damage" });
    expect(line).toHaveTextContent(
      "backup.bhive: Damaged in 9 places (2.3 MiB): more than the recovery data mends (up to 128 places, or 3.0 MiB in a row). What it can't mend is lost: 3 damaged entries (docs/a.txt: checksum mismatch).",
    );
    expect(within(line).queryByRole("button")).toBeNull();
    // The line says what the recovery data can do; the toast, what the test found.
    expect(toasts()[0]).toMatchObject({ tone: "error", title: "Testing backup.bhive: Corrupt", body: "3 damaged entries (docs/a.txt: checksum mismatch)" });
  });

  it("uses a Corrupt test's recovery data that can mend it, and says when the damage is where none covers", () => {
    const tab = openTab();
    expect(noteDamage(tab, { code: "Corrupt", message: "1 damaged entry (a.txt: checksum mismatch)", details: { recovery_data: check() } })).toBe(true);
    expect(damageText("backup.bhive", tabNow(tab.id).damage!)).toEqual({ text: "backup.bhive: Damaged in 2 places (480 KiB); the recovery data can mend it.", repair: true });
    const outside = { check: check({ damaged: false, mendable: true, blocks: 0, bytes: 0 }), message: "1 damaged entry (b.txt: checksum mismatch)" };
    expect(damageText("backup.bhive", outside)).toEqual({ text: "backup.bhive is damaged where its recovery data doesn't cover it: 1 damaged entry (b.txt: checksum mismatch).", repair: false });
    // Mendable damage a passing test found: the entries all read.
    expect(damageText("backup.bhive", { check: check({ mendable: false, unmendable_parts: 1 }) }).text).toMatch(/Every entry still reads in full\.$/);
  });

  it("offers Repair after an extraction of a .bhive with recovery data fails, and not without it", async () => {
    fake.handlers.set("archive.extract", () => {
      throw {
        code: "Corrupt",
        message: `a.txt: checksum mismatch. The archive has recovery data, which may mend it: beezip repair "${BHIVE}"`,
        details: { recovery_data_info: recovery() },
      };
    });
    // The error says it has recovery data, whatever the tab's info knew.
    const tab = openTab({ info: info() });
    const user = userEvent.setup();
    const { unmount } = render(<ExtractDialog tab={tab} entries={[]} onClose={() => {}} />);
    await user.click(screen.getByRole("button", { name: "Extract" }));
    await waitFor(() => expect(tabNow(tab.id).damage).toEqual({ message: "a.txt: checksum mismatch" }));
    expect(toasts()[0]).toMatchObject({ tone: "error", title: "Extracting backup.bhive: Corrupt", body: "a.txt: checksum mismatch" });
    unmount();
    render(<Live id={tab.id} />);
    const line = screen.getByRole("alert", { name: "Damage" });
    expect(line).toHaveTextContent("backup.bhive looks damaged: a.txt: checksum mismatch. Its recovery data may mend it.");
    expect(within(line).getByRole("button", { name: "Repair…" })).toBeInTheDocument();

    const bare = openTab({ info: info() }, String.raw`C:\work\bare.bhive`);
    expect(noteDamage(bare, { code: "Corrupt", message: "x" })).toBe(false);
    // Its info's recovery data will do when the error doesn't say.
    const known = openTab({}, String.raw`C:\work\known.bhive`);
    expect(noteDamage(known, { code: "Io", message: "a sector won't read" })).toBe(true);
    // Not damage: a wrong password.
    expect(noteDamage(tab, { code: "WrongPassword", message: "x" })).toBe(false);
  });

  it("offers Repair when a .bhive won't open and the error says it has recovery data", async () => {
    fake.handlers.set("archive.list", () => {
      throw {
        code: "Corrupt",
        message: `the index is damaged. The archive has recovery data, which may mend it: beezip repair "${BHIVE}"`,
        details: { recovery_data_info: recovery() },
      };
    });
    const tab = openTab({ info: undefined });
    const { unmount } = render(<Live id={tab.id} />);
    expect(await screen.findByText("Couldn't open backup.bhive")).toBeInTheDocument();
    // The app's own Repair… stands for the pointer to the command line.
    expect(screen.getByText("Corrupt: the index is damaged")).toBeInTheDocument();
    expect(screen.getByText("It has recovery data, which may mend it.")).toBeInTheDocument();
    await userEvent.setup().click(screen.getByRole("button", { name: "Repair…" }));
    expect(useUi.getState().dialog).toEqual({ kind: "repair", tab: tab.id });
    unmount();

    // Without it, nothing is offered, and the info isn't read for it.
    fake.handlers.set("archive.list", () => {
      throw { code: "Corrupt", message: "the index is damaged" };
    });
    const bare = openTab({ info: undefined }, String.raw`C:\work\bare.bhive`);
    const second = render(<Live id={bare.id} />);
    await screen.findByText("Couldn't open bare.bhive");
    expect(screen.queryByRole("button", { name: "Repair…" })).toBeNull();
    second.unmount();
    // Nor for an error that isn't damage.
    fake.handlers.set("archive.list", () => {
      throw { code: "WrongPassword", message: "wrong password", details: { recovery_data_info: recovery() } };
    });
    const locked = openTab({ info: undefined }, String.raw`C:\work\locked.bhive`);
    render(<Live id={locked.id} />);
    await screen.findByText("Couldn't open locked.bhive");
    expect(screen.queryByRole("button", { name: "Repair…" })).toBeNull();
    expect(callsTo("archive.info")).toHaveLength(0);
  });
});

describe("Repair…", () => {
  const mended = (patch: Partial<NonNullable<ArchiveRepairOutput["mended"]>> = {}): ArchiveRepairOutput => ({
    archive: BHIVE,
    bytes_before: 5 * MiB,
    bytes_after: 5 * MiB,
    version: 1,
    mended: { out: REPAIRED, blocks: 12, bytes: 768 * KiB, recovery_blocks: 0, unmendable_parts: 0, ...patch },
  });

  it("writes the mended archive beside the damaged one, says what it did, and opens it", async () => {
    fake.handlers.set("archive.repair", () => mended());
    const tab = openTab({ damage: { check: check() } });
    const onClose = vi.fn();
    const user = userEvent.setup();
    render(<RepairDialog tab={tab} onClose={onClose} />);
    const dialog = screen.getByRole("dialog", { name: "Repair backup.bhive" });
    expect(within(dialog).getByRole("note")).toHaveTextContent("Damaged in 2 places (480 KiB); the recovery data can mend it.");
    expect(within(dialog).getByRole("radio", { name: "Beside it, as backup (repaired).bhive" })).toBeChecked();
    expect(within(dialog).getByText("On a failing disk, a new file elsewhere is safer.")).toBeInTheDocument();
    await user.click(within(dialog).getByRole("button", { name: "Repair" }));

    const result = await screen.findByRole("status");
    expect(result).toHaveTextContent("Rebuilt 12 damaged places (768 KiB), byte for byte.");
    expect(result).toHaveTextContent(`The mended archive: ${REPAIRED}`);
    expect(callsTo("archive.repair")[0]).toEqual({ name: "archive.repair", args: { archive: BHIVE }, forTab: true });
    // The damaged archive is as it was: its tab doesn't list again, and still says it's damaged.
    expect(tabNow(tab.id).version).toBe(0);
    expect(tabNow(tab.id).damage).toBeDefined();
    const job = Object.values(useJobs.getState().jobs).find((j) => j.command === "archive.repair");
    expect(job?.title).toBe("Repairing backup.bhive");
    expect(outputSummary("archive.repair", job?.output)).toBe("Mended backup.bhive into backup (repaired).bhive: rebuilt 12 damaged places (768 KiB)");

    await user.click(screen.getByRole("button", { name: "Open it" }));
    expect(useArchives.getState().tabs.find((t) => t.id === useArchives.getState().active)?.path).toBe(REPAIRED);
    expect(onClose).toHaveBeenCalled();
  });

  it("writes into a file chosen, and says why it can't until one is", async () => {
    fake.handlers.set("archive.repair", () => mended({ out: "D:\\safe\\backup.bhive" }));
    vi.mocked(pickOutput).mockResolvedValueOnce("D:\\safe\\backup.bhive");
    const tab = openTab();
    const user = userEvent.setup();
    render(<RepairDialog tab={tab} onClose={() => {}} />);
    await user.click(screen.getByRole("radio", { name: "To another file" }));
    const repair = screen.getByRole("button", { name: "Repair" });
    expect(repair).toBeDisabled();
    expect(repair).toHaveAccessibleDescription("Choose the file to write.");
    await user.type(screen.getByLabelText("The mended archive"), BHIVE);
    expect(repair).toHaveAccessibleDescription("Choose another file, or mend it in place.");
    await user.clear(screen.getByLabelText("The mended archive"));
    await user.click(screen.getByRole("button", { name: "Browse…" }));
    await waitFor(() => expect(screen.getByLabelText("The mended archive")).toHaveValue("D:\\safe\\backup.bhive"));
    expect(pickOutput).toHaveBeenCalledWith(expect.objectContaining({ defaultPath: REPAIRED }));
    await user.click(repair);
    await waitFor(() => expect(callsTo("archive.repair")[0]?.args).toEqual({ archive: BHIVE, to: "D:\\safe\\backup.bhive" }));
    expect(await screen.findByRole("status")).toHaveTextContent("The mended archive: D:\\safe\\backup.bhive");
    expect(repairNotReady(tab, "beside", "")).toBeUndefined();
  });

  it("mends in place, lists the archive again and forgets the damage", async () => {
    fake.handlers.set("archive.repair", () => mended({ out: BHIVE }));
    const tab = openTab({ damage: { check: check() } });
    const user = userEvent.setup();
    render(<RepairDialog tab={tab} onClose={() => {}} />);
    await user.click(screen.getByRole("radio", { name: "Over backup.bhive, in place" }));
    await user.click(screen.getByRole("button", { name: "Repair" }));
    const result = await screen.findByRole("status");
    expect(callsTo("archive.repair")[0].args).toEqual({ archive: BHIVE, in_place: true });
    expect(result).toHaveTextContent("backup.bhive is mended where it is.");
    expect(screen.queryByRole("button", { name: "Open it" })).toBeNull();
    expect(tabNow(tab.id)).toMatchObject({ version: 1, info: undefined, damage: undefined });
    expect(outputSummary("archive.repair", mended({ out: BHIVE }))).toBe("Mended backup.bhive in place: rebuilt 12 damaged places (768 KiB)");
  });

  it("says what it couldn't mend, and shows a failure in place", async () => {
    expect(repairReport(mended({ unmendable_parts: 1 })).lost).toBe(
      "1 part had more damage than the recovery data mends, and was left as it was: the files with bytes there can't be read.",
    );
    expect(repairReport(mended({ blocks: 0, bytes: 0, unmendable_parts: 2 }))).toEqual({
      done: "Nothing in backup.bhive could be mended.",
      lost: "2 parts had more damage than the recovery data mends, and were left as they were: the files with bytes there can't be read.",
    });
    expect(repairReport(mended({ blocks: 0, bytes: 0 })).done).toBe("Nothing in backup.bhive needed mending.");
    // Only the recovery data's own blocks, and both, as beezip repair says them.
    expect(repairReport(mended({ blocks: 0, bytes: 0, recovery_blocks: 1 })).done).toBe("Rebuilt 1 block of the recovery data itself, byte for byte.");
    expect(repairReport(mended({ recovery_blocks: 2 })).done).toBe("Rebuilt 12 damaged places (768 KiB) and 2 blocks of the recovery data itself, byte for byte.");
    // Mended beside it, then cut back where an edit had been cut short.
    const cut = { ...mended(), bytes_before: 6 * MiB, bytes_after: 5 * MiB, version: 4 };
    expect(repairReport(cut).cut).toBe("An edit of it had been cut short: the mended archive is cut back to version 4, the last complete one (6.0 MiB → 5.0 MiB).");
    expect(repairSummary(cut)).toBe("Mended backup.bhive into backup (repaired).bhive: rebuilt 12 damaged places (768 KiB); cut backup (repaired).bhive back to version 4; 6.0 MiB → 5.0 MiB");
    expect(repairReport({ archive: BHIVE, bytes_before: 5, bytes_after: 5, version: 3 })).toEqual({ done: "backup.bhive needed no repair." });
    expect(repairSummary({ archive: BHIVE, bytes_before: 5, bytes_after: 5, version: 3, recovery_data: check({ damaged: false, blocks: 0, bytes: 0 }) })).toBe(
      "backup.bhive needed no repair: its recovery data finds no damage",
    );
    expect(repairSummary(mended({ blocks: 0, bytes: 0, unmendable_parts: 1 }))).toBe("Couldn't mend backup.bhive; 1 part with more damage than its recovery data mends left as it was");
    expect(repairSummary({ archive: BHIVE, bytes_before: 6 * MiB, bytes_after: 5 * MiB, version: 4 })).toBe("Cut backup.bhive back to version 4; 6.0 MiB → 5.0 MiB");

    fake.handlers.set("archive.repair", () => mended({ unmendable_parts: 1 }));
    const tab = openTab();
    const user = userEvent.setup();
    const { unmount } = render(<RepairDialog tab={tab} onClose={() => {}} />);
    await user.click(screen.getByRole("button", { name: "Repair" }));
    expect(await screen.findByRole("status")).toHaveTextContent("1 part had more damage than the recovery data mends");
    unmount();

    // Damage past what it mends fails, writing nothing; the tab's line then says what is lost.
    const past = check({ mendable: false, blocks: 200, bytes: 50 * MiB, unmendable_parts: 1 });
    fake.handlers.set("archive.repair", () => {
      throw { code: "Corrupt", message: "more damage than the recovery data mends", details: { recovery_data: past } };
    });
    render(<RepairDialog tab={tab} onClose={() => {}} />);
    await user.click(screen.getByRole("button", { name: "Repair" }));
    expect(await screen.findByRole("alert")).toHaveTextContent("Corrupt: more damage than the recovery data mends");
    expect(screen.getByRole("button", { name: "Repair" })).toBeEnabled();
    expect(tabNow(tab.id).damage).toEqual({ check: past, message: "more damage than the recovery data mends" });
  });
});

describe("the settings' recovery data", () => {
  const settings = {
    extract: { overwrite: "rename", links: false, mark_of_the_web: "all", threads: 0 },
    edit: { overwrite: "ask" },
    names: { encoding: "auto" },
    create: { threads: 0 },
    levels: {},
    stream: { codec: "zstd" },
    limits: { max_ratio: 10000, max_entries: 10000000, decoder_memory_mib: 1024, max_total_bytes: null },
    mcp: { roots: [], read_only: false },
    shell: { cascade: true, preview: true, items: {} },
    jobs: { close_when_done: true },
    desktop: { theme: "system" },
    updates: { check: true },
  } as unknown as Config;
  const got = (s: unknown) => ({ path: "C:\\config.toml", exists: true, settings: s, warnings: [], error: null });

  it("sets the default for new .bhive archives, Off putting it back", async () => {
    let saved: Config = { ...settings, bhive: { recovery_data: "off" } } as unknown as Config;
    fake.handlers.set("formats.list", () => ({ formats: [], codecs: [], create: [] }));
    fake.handlers.set("settings.get", () => got(saved));
    fake.handlers.set("settings.set", (args) => {
      const v = (args as { set: Record<string, unknown> }).set["bhive.recovery_data"];
      // null puts it back to its default.
      saved = { ...saved, bhive: { recovery_data: v ?? "off" } } as unknown as Config;
      return got(saved);
    });
    const user = userEvent.setup();
    render(<SettingsDialog onClose={() => {}} />);
    const select = await screen.findByLabelText("Recovery data");
    expect(select).toHaveValue("off");
    await user.selectOptions(select, "3%");
    await waitFor(() => expect(callsTo("settings.set")[0]?.args).toEqual({ set: { "bhive.recovery_data": "3%" } }));
    await waitFor(() => expect(screen.getByLabelText("Recovery data")).toHaveValue("3%"));
    await user.selectOptions(screen.getByLabelText("Recovery data"), "off");
    await waitFor(() => expect(callsTo("settings.set")[1]?.args).toEqual({ set: { "bhive.recovery_data": null } }));
  });
});
