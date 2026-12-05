import { revealItemInDir } from "@tauri-apps/plugin-opener";
import { act, render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { beforeEach, describe, expect, it, vi } from "vitest";
import {
  argsFor,
  isClean,
  JobWindow,
  partlyMended,
  repairFailure,
  revealTarget,
  type RunStep,
  signedArchive,
  stepArchive,
  stepDamage,
  withKept,
} from "../features/job/JobWindow";
import type { ArchiveExtractOutput, ArchiveRepairOutput, ArchiveTestOutput, CmdError, FolderCloseOutput, FolderOpenOutput, JobEvent, OpenFolder, RecoveryDataCheck, RecoveryDataInfo, Step } from "../gen/commands";
import { cancel } from "../lib/engine";
import { useFolders } from "../lib/folders";
import { useJobs } from "../lib/jobs";
import { t } from "../lib/i18n";
import { fake } from "./fakeEngine";
import { inPseudo, untranslated } from "./pseudo";

vi.mock("../lib/engine", () => import("./fakeEngine"));
const win = {
  destroy: vi.fn(async () => {}),
  setTitle: vi.fn(async (_title: string) => {}),
  onCloseRequested: vi.fn(async () => () => {}),
  scaleFactor: vi.fn(async () => 1.5),
  innerSize: vi.fn(async () => ({ toLogical: (_scale: number) => ({ width: 480, height: 260 }) })),
  setSize: vi.fn(async (_size: { width: number; height: number }) => {}),
};
vi.mock("@tauri-apps/api/window", () => ({ getCurrentWindow: () => win }));
vi.mock("@tauri-apps/plugin-opener", () => ({ revealItemInDir: vi.fn(async () => {}) }));
vi.mock("@tauri-apps/plugin-dialog", () => ({ ask: vi.fn(async () => true), open: vi.fn(async () => null) }));

const extracted = (patch: Partial<ArchiveExtractOutput> = {}): ArchiveExtractOutput => ({
  dest: String.raw`C:\dl`,
  files: 3,
  dirs: 0,
  links: 0,
  bytes: 2048,
  skipped: [],
  skipped_total: 0,
  renamed: [],
  renamed_total: 0,
  unsafe_total: 0,
  dry_run: false,
  plan: null,
  ...patch,
});

const extract = (name: string): RunStep => ({
  kind: "run",
  title: `Extracting ${name}`,
  title_text: { id: "job-extracting", args: { name } },
  command: "archive.extract",
  args: { archive: `C:\\dl\\${name}`, dest: String.raw`C:\dl`, smart: true },
});

const create: RunStep = {
  kind: "run",
  title: "Creating work.zip",
  title_text: { id: "job-creating", args: { name: "work.zip" } },
  command: "archive.create",
  args: { output: String.raw`C:\w\work.zip`, inputs: [String.raw`C:\w\a.txt`] },
  existing: { path: String.raw`C:\w\work.zip`, keep_both: String.raw`C:\w\work (1).zip`, can_add: false },
};

const testing = (name: string): RunStep => ({
  kind: "run",
  title: `Testing ${name}`,
  title_text: { id: "job-testing", args: { name } },
  command: "archive.test",
  args: { archive: `C:\\dl\\${name}` },
});

const BHIVE = String.raw`C:\dl\backup.bhive`;
const REPAIRED = String.raw`C:\dl\backup (repaired).bhive`;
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
const tested = (patch: Partial<ArchiveTestOutput> = {}): ArchiveTestOutput => ({ archive: BHIVE, entries: 3, bytes: 10, note: null, recovery_data: check(), ...patch }) as ArchiveTestOutput;
const mended = (patch: Partial<NonNullable<ArchiveRepairOutput["mended"]>> = {}): ArchiveRepairOutput => ({
  archive: BHIVE,
  bytes_before: 5 * MiB,
  bytes_after: 5 * MiB,
  version: 1,
  mended: { out: REPAIRED, blocks: 12, bytes: 768 * KiB, recovery_blocks: 0, unmendable_parts: 0, ...patch },
});

function deferred<T>() {
  let resolve!: (v: T) => void;
  let reject!: (e: unknown) => void;
  const promise = new Promise<T>((res, rej) => {
    resolve = res;
    reject = rej;
  });
  return { promise, resolve, reject };
}

function show(steps: Step[], closeWhenDone = true) {
  return render(<JobWindow job={{ steps, close_when_done: closeWhenDone }} />);
}

describe("the job window's helpers", () => {
  it("answers an existing archive by replacing it or writing beside it", () => {
    expect(argsFor(create)).toEqual(create.args);
    expect(argsFor(create, "replace")).toMatchObject({ overwrite: true, output: String.raw`C:\w\work.zip` });
    expect(argsFor(create, "keep-both")).toMatchObject({ output: String.raw`C:\w\work (1).zip` });
    expect(argsFor(create, "keep-both")).not.toHaveProperty("overwrite");
  });

  it("reveals the archive when files went beside it, else what was written", () => {
    expect(revealTarget(extract("a.zip"), extracted())).toBe(String.raw`C:\dl\a.zip`);
    expect(revealTarget(extract("a.zip"), extracted({ dest: String.raw`C:\dl\a` }))).toBe(String.raw`C:\dl\a`);
    expect(revealTarget(create, { path: String.raw`C:\w\work.zip`, volumes: null })).toBe(String.raw`C:\w\work.zip`);
    expect(revealTarget(create, { path: "x", volumes: ["x.001", "x.002"] })).toBe("x.001");
    expect(revealTarget({ ...extract("a.zip"), command: "archive.test" }, {})).toBeUndefined();
  });

  it("reads a .bhive's signatures before extracting it, with what was typed meanwhile", () => {
    expect(signedArchive(extract("a.bhive"))).toBe(String.raw`C:\dl\a.bhive`);
    expect(signedArchive(extract("A.BHIVE"))).toBe(String.raw`C:\dl\A.BHIVE`);
    expect(signedArchive(extract("a.zip"))).toBeUndefined();
    expect(signedArchive({ ...extract("a.bhive"), command: "archive.test" })).toBeUndefined();
    expect(withKept({ archive: "a" }, "pw")).toEqual({ archive: "a", password: "pw" });
    expect(withKept({ archive: "a", password: "given" }, "pw")).toEqual({ archive: "a", password: "given" });
    expect(withKept({ archive: "a" }, undefined)).toEqual({ archive: "a" });
  });

  it("calls an extraction clean only when nothing was skipped or renamed", () => {
    expect(isClean(extract("a.zip"), extracted())).toBe(true);
    expect(isClean(extract("a.zip"), extracted({ skipped_total: 1 }))).toBe(false);
    expect(isClean(extract("a.zip"), extracted({ renamed_total: 2 }))).toBe(false);
    expect(isClean(create, {})).toBe(true);
    // A test that found damage keeps the window open, for Repair.
    expect(isClean(testing("backup.bhive"), tested())).toBe(false);
    expect(isClean(testing("backup.bhive"), tested({ recovery_data: check({ damaged: false, blocks: 0, bytes: 0 }) }))).toBe(true);
    expect(isClean(testing("a.zip"), tested({ recovery_data: undefined }))).toBe(true);
  });

  it("says what the recovery data can do with the damage a step met (docs/M17.md §5)", () => {
    const step = testing("backup.bhive");
    // A test that passed says it in its result: only Repair is added.
    expect(stepDamage(step, { status: "done", output: tested() })).toEqual({ repair: true });
    expect(stepDamage(step, { status: "done", output: tested({ recovery_data: check({ mendable: false }) }) })).toEqual({ repair: false });
    expect(stepDamage(step, { status: "done", output: tested({ recovery_data: check({ damaged: false }) }) })).toBeUndefined();
    // A Corrupt test carries what the recovery data found.
    const corrupt: CmdError = { code: "Corrupt", message: "1 damaged entry", details: { recovery_data: check() } };
    expect(stepDamage(step, { status: "failed", error: corrupt })).toEqual({ line: "Damaged in 2 places (480 KiB); the recovery data can mend it.", repair: true });
    // Any other command's, that the archive has some.
    const info: CmdError = { code: "Corrupt", message: "a.txt: checksum mismatch", details: { recovery_data_info: recovery() } };
    expect(stepDamage(extract("backup.bhive"), { status: "failed", error: info })).toEqual({ line: "It has recovery data, which may mend it.", repair: true });
    // Nothing to say without recovery data, for an error that isn't damage, or a step planned to fail.
    expect(stepDamage(step, { status: "failed", error: { code: "Corrupt", message: "x" } })).toBeUndefined();
    expect(stepDamage(step, { status: "failed", error: { ...info, code: "WrongPassword" } })).toBeUndefined();
    expect(stepDamage({ kind: "failed", title: "x", error: info }, { status: "failed", error: info })).toBeUndefined();
    // The archive Repair mends: the step's, or the one added to.
    expect(stepArchive(step)).toBe(BHIVE);
    expect(stepArchive({ ...create, existing: { ...create.existing!, can_add: true } }, "archive.add")).toBe(String.raw`C:\w\work.zip`);
    expect(stepArchive(create)).toBeUndefined();
  });

  it("says what a repair that failed did, in the main window's words", () => {
    const past: CmdError = { code: "Corrupt", message: "backup.bhive is damaged…", details: { recovery_data: check({ mendable: false, blocks: 200, bytes: 50 * MiB, unmendable_parts: 1 }) } };
    expect(repairFailure(past)).toBe(
      "Damaged in 200 places (50 MiB): more than the recovery data mends (up to 128 places, or 3.0 MiB in a row). Nothing was written. What it can't mend is lost; extracting still takes out every file the damage doesn't reach.",
    );
    expect(partlyMended(BHIVE, past)).toBeUndefined();
    expect(repairFailure({ code: "Io", message: "the disk is full" })).toBe("the disk is full");
    const partly: CmdError = { ...past, details: { recovery_data: check(), mended: mended({ unmendable_parts: 1 }).mended! } };
    expect(partlyMended(BHIVE, partly)?.mended).toMatchObject({ out: REPAIRED, unmendable_parts: 1 });
  });
});

describe("the job window", () => {
  beforeEach(() => {
    fake.reset();
    useJobs.setState({ jobs: {}, order: [] });
    win.destroy.mockClear();
    win.setTitle.mockClear();
    win.setSize.mockClear();
    vi.mocked(revealItemInDir).mockClear();
    vi.mocked(cancel).mockReset().mockResolvedValue(true);
  });

  it("runs the steps in order with their progress, then closes itself", async () => {
    const first = deferred<ArchiveExtractOutput>();
    fake.handlers.set("archive.extract", (args, emit) => {
      if ((args as { archive: string }).archive.endsWith("a.zip")) {
        emit({ type: "Progress", bytes_done: 1024, bytes_total: 4096, entries_done: 1, entries_total: 3, current: "docs/readme.txt" } as JobEvent);
        return first.promise;
      }
      return extracted();
    });
    show([extract("a.zip"), extract("b.zip")]);

    expect(await screen.findByText("docs/readme.txt")).toBeInTheDocument();
    expect(screen.getByRole("heading", { name: "Extracting a.zip" })).toBeInTheDocument();
    // The comb shows an extraction, its cell coming out while it runs.
    const mark = () => document.querySelector(".comb-mark");
    expect(mark()).toHaveAttribute("data-kind", "extract");
    expect(mark()).toHaveAttribute("data-state", "running");
    expect(screen.getByText("1 of 2")).toBeInTheDocument();
    expect(screen.getByText("1.0 KiB of 4.0 KiB")).toBeInTheDocument();
    // The native title is the step's from the start, never a placeholder.
    expect(win.setTitle.mock.calls.map((c) => c[0])).toEqual(["Extracting a.zip"]);
    expect(fake.calls).toHaveLength(1);

    first.resolve(extracted());
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(mark()).toHaveAttribute("data-state", "done");
    expect(fake.calls.map((c) => (c.args as { archive: string }).archive)).toEqual([String.raw`C:\dl\a.zip`, String.raw`C:\dl\b.zip`]);
    expect(screen.getAllByText(/Extracted 3 files/)).toHaveLength(2);

    await userEvent.setup().click(screen.getAllByRole("button", { name: /Open folder/ })[0]);
    expect(revealItemInDir).toHaveBeenCalledWith(String.raw`C:\dl\a.zip`);
    await waitFor(() => expect(win.destroy).toHaveBeenCalled(), { timeout: 3000 });
  });

  it("stays open after a success with skipped files, or when asked to", async () => {
    fake.handlers.set("archive.extract", () => extracted({ skipped_total: 1 }));
    const { unmount } = show([extract("a.zip")]);
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(screen.queryByText("Closing…")).toBeNull();
    unmount();

    fake.handlers.set("archive.extract", () => extracted());
    show([extract("a.zip")], false);
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(screen.queryByText("Closing…")).toBeNull();
    await new Promise((r) => setTimeout(r, 2200));
    expect(win.destroy).not.toHaveBeenCalled();
  });

  it("cancels the running step and the rest", async () => {
    const running = deferred<unknown>();
    fake.handlers.set("archive.extract", () => running.promise);
    vi.mocked(cancel).mockImplementation(async () => {
      running.reject({ code: "Cancelled", message: "cancelled" });
      return true;
    });
    show([extract("a.zip"), extract("b.zip")]);
    await screen.findByRole("heading", { name: "Extracting a.zip" });
    await waitFor(() => expect(Object.keys(useJobs.getState().jobs)).toHaveLength(1));
    await userEvent.setup().click(screen.getByRole("button", { name: "Cancel" }));

    expect(await screen.findByRole("heading", { name: "Cancelled" })).toBeInTheDocument();
    expect(cancel).toHaveBeenCalledTimes(1);
    expect(fake.calls).toHaveLength(1);
    expect(screen.getAllByText(/^Cancelled\. Files it had started writing were removed\./)).toHaveLength(2);
    expect(win.destroy).not.toHaveBeenCalled();
  });

  it("asks for a password in the window", async () => {
    fake.handlers.set("archive.extract", async (_args, emit) => {
      emit({ type: "Prompt", id: 1, prompt: { kind: "Password", entry: null } });
      await waitFor(() => expect(fake.replies).toHaveLength(1));
      return extracted();
    });
    show([extract("secret.zip")], false);
    const user = userEvent.setup();
    await user.type(await screen.findByLabelText("Password"), "hunter2");
    expect(screen.getByText(/for this job only/)).toBeInTheDocument();
    // The window grows to fit the prompt.
    await waitFor(() => expect(win.setSize).toHaveBeenCalledWith(expect.objectContaining({ width: 640, height: 360 })));
    await user.click(screen.getByRole("button", { name: /Unlock/ }));
    expect(fake.replies[0]).toMatchObject({ prompt: 1, reply: { kind: "Password", password: "hunter2" } });
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
  });

  it("asks before extracting a .bhive that changed after it was signed (decision 26)", async () => {
    const changed = { format: "bhive", encryption: "none", signatures: [{ status: "changed", signer: "Ann", fingerprint: "AAAA-BBBB-CCCC-DDDD" }] };
    fake.handlers.set("archive.info", () => changed);
    fake.handlers.set("archive.extract", () => extracted());
    const { unmount } = show([extract("signed.bhive")], false);
    expect(await screen.findByRole("dialog", { name: "signed.bhive changed after it was signed" })).toBeInTheDocument();
    expect(fake.calls.map((c) => c.name)).toEqual(["archive.info"]);
    await userEvent.setup().click(screen.getByRole("button", { name: "Don't extract" }));
    expect(await screen.findByText("Not extracted: it changed after it was signed.")).toBeInTheDocument();
    expect(fake.calls.map((c) => c.name)).toEqual(["archive.info"]);
    unmount();

    fake.calls = [];
    useJobs.setState({ jobs: {}, order: [] });
    show([extract("signed.bhive")], false);
    await userEvent.setup().click(await screen.findByRole("button", { name: "Extract it anyway" }));
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(fake.calls.map((c) => c.name)).toEqual(["archive.info", "archive.extract"]);
  });

  it("extracts a .bhive with the way in typed while its signatures were read", async () => {
    fake.handlers.set("archive.info", async (_args, emit) => {
      emit({ type: "Prompt", id: 1, prompt: { kind: "Password", entry: null } });
      await waitFor(() => expect(fake.replies).toHaveLength(1));
      return { format: "bhive", encryption: "all", signatures: [] };
    });
    fake.handlers.set("archive.extract", () => extracted());
    show([extract("locked.bhive")], false);
    const user = userEvent.setup();
    await user.type(await screen.findByLabelText("Password"), "honey");
    expect(screen.getByText(/for this job only/)).toBeInTheDocument();
    await user.click(screen.getByRole("button", { name: /Unlock/ }));
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(fake.calls.find((c) => c.name === "archive.extract")?.args).toMatchObject({ archive: String.raw`C:\dl\locked.bhive`, password: "honey" });
    expect(screen.queryByRole("dialog")).toBeNull();
  });

  it.each([
    ["Replace", { overwrite: true, output: String.raw`C:\w\work.zip` }],
    ["Keep both", { output: String.raw`C:\w\work (1).zip` }],
  ])("asks about an archive that's there: %s", async (label, args) => {
    fake.handlers.set("archive.create", () => ({ path: "x", files: 1, bytes_in: 1, bytes_out: 1, ratio: 1, volumes: null }));
    show([create], false);
    expect(await screen.findByText("work.zip is already there")).toBeInTheDocument();
    expect(fake.calls).toHaveLength(0);
    await userEvent.setup().click(screen.getByRole("button", { name: label }));
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(fake.calls[0].args).toMatchObject(args);
  });

  it("adds to an archive that's there, asking about entries already in it", async () => {
    // docs/M5.md §9: Add to it comes first when the archive can be added to.
    const addable: RunStep = { ...create, existing: { ...create.existing!, can_add: true } };
    fake.handlers.set("archive.add", async (_args, emit) => {
      emit({ type: "Prompt", id: 1, prompt: { kind: "Overwrite", path: "a.txt", archive: String.raw`C:\w\work.zip` } });
      await waitFor(() => expect(fake.replies).toHaveLength(1));
      return { path: String.raw`C:\w\work.zip`, format: "zip", added: 0, replaced: 1, removed: 0, renamed: 0, skipped: 0, entries: 3, copied: 2, recompressed: 0, bytes_before: 100, bytes_after: 150, unencrypted: 0, dry_run: false, plan: null };
    });
    show([addable], false);
    const user = userEvent.setup();
    expect(await screen.findByText("work.zip is already there")).toBeInTheDocument();
    expect(screen.getByRole("button", { name: "Add to it" })).toHaveFocus();
    await user.click(screen.getByRole("button", { name: "Add to it" }));

    // The entry already there is asked about in the window, naming the archive.
    expect(await screen.findByText("a.txt is already in work.zip")).toBeInTheDocument();
    await user.click(screen.getByRole("button", { name: "Replace" }));
    expect(fake.replies[0].reply).toEqual({ kind: "Overwrite", choice: "Replace" });
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(fake.calls).toEqual([
      { name: "archive.add", args: { archive: String.raw`C:\w\work.zip`, inputs: [String.raw`C:\w\a.txt`], overwrite: "ask" } },
    ]);
    expect(win.setTitle).toHaveBeenCalledWith("Adding to work.zip");
    expect(screen.getByText("Adding to work.zip")).toBeInTheDocument();
    expect(screen.getByText("Replaced 1 entry in work.zip (2 entries copied as they were); 100 B → 150 B")).toBeInTheDocument();
    await user.click(screen.getByRole("button", { name: /Open folder/ }));
    expect(revealItemInDir).toHaveBeenCalledWith(String.raw`C:\w\work.zip`);
  });

  it("doesn't offer to add to an archive that can't be added to", async () => {
    show([create], false);
    expect(await screen.findByText("work.zip is already there")).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: "Add to it" })).toBeNull();
    expect(screen.queryByText(/Add to it/)).toBeNull();
  });

  it("skips an archive that's there when asked to", async () => {
    show([create], false);
    await userEvent.setup().click(await screen.findByRole("button", { name: "Skip" }));
    expect(await screen.findByText(/^Skipped/)).toBeInTheDocument();
    expect(fake.calls).toHaveLength(0);
  });

  it("offers Repair when a test finds damage the recovery data can mend, and mends it beside the archive", async () => {
    fake.handlers.set("archive.test", () => tested());
    const repaired = deferred<ArchiveRepairOutput>();
    fake.handlers.set("archive.repair", () => repaired.promise);
    show([testing("backup.bhive")]);
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(screen.getByText("All 3 entries are OK (10 B read). Damaged in 2 places (480 KiB); the recovery data can mend it.")).toBeInTheDocument();
    // Damage keeps the window open.
    expect(screen.queryByText("Closing…")).toBeNull();
    const user = userEvent.setup();
    await user.click(screen.getByRole("button", { name: "Repair" }));

    // It runs as the window's job: its title, its progress and Cancel.
    expect(await screen.findByRole("heading", { name: "Repairing backup.bhive" })).toBeInTheDocument();
    await waitFor(() => expect(win.setTitle).toHaveBeenLastCalledWith("Repairing backup.bhive"));
    expect(screen.getByRole("button", { name: "Cancel" })).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: "Repair" })).toBeNull();
    expect(fake.calls.at(-1)).toEqual({ name: "archive.repair", args: { archive: BHIVE } });

    repaired.resolve(mended());
    const result = await screen.findByRole("status");
    expect(result).toHaveTextContent("Repairing backup.bhive");
    expect(result).toHaveTextContent("Rebuilt 12 damaged places (768 KiB), byte for byte.");
    expect(result).toHaveTextContent(`The mended archive: ${REPAIRED}`);
    expect(screen.getByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: "Repair" })).toBeNull();
    // The window grows for the result, and Open folder shows the mended archive.
    await waitFor(() => expect(win.setSize).toHaveBeenCalledWith(expect.objectContaining({ width: 640, height: 360 })));
    await user.click(within(result.closest("li")!).getByRole("button", { name: /Open folder/ }));
    expect(revealItemInDir).toHaveBeenCalledWith(REPAIRED);
    await new Promise((r) => setTimeout(r, 2200));
    expect(win.destroy).not.toHaveBeenCalled();
  });

  it("offers Repair after an extraction fails on a .bhive with recovery data, and says what is lost when it can't mend it", async () => {
    fake.handlers.set("archive.info", () => ({ format: "bhive", encryption: "none", signatures: [] }));
    fake.handlers.set("archive.extract", () => {
      throw {
        code: "Corrupt",
        message: `a.txt: checksum mismatch. The archive has recovery data, which may mend it: \`beezip repair "${BHIVE}"\``,
        details: { recovery_data_info: recovery() },
      };
    });
    fake.handlers.set("archive.repair", () => {
      throw {
        code: "Corrupt",
        message: `${BHIVE} is damaged in 200 places (50.0 MiB): that's more than the recovery data mends`,
        details: { recovery_data: check({ mendable: false, blocks: 200, bytes: 50 * MiB, unmendable_parts: 1 }) },
      };
    });
    show([extract("backup.bhive")]);
    expect(await screen.findByRole("heading", { name: "Extracting backup.bhive failed" })).toBeInTheDocument();
    // The window's own Repair stands for the pointer to the command line.
    expect(screen.getByText("a.txt: checksum mismatch")).toBeInTheDocument();
    expect(screen.getByText("It has recovery data, which may mend it.")).toBeInTheDocument();
    const user = userEvent.setup();
    await user.click(screen.getByRole("button", { name: "Repair" }));

    const result = await screen.findByRole("status");
    expect(result).toHaveTextContent(
      "Damaged in 200 places (50 MiB): more than the recovery data mends (up to 128 places, or 3.0 MiB in a row). Nothing was written. What it can't mend is lost",
    );
    expect(within(result.closest("li")!).queryByRole("button")).toBeNull();
    expect(document.querySelector(".comb-mark")).toHaveAttribute("data-state", "failed");
    // The same again finds the same: Repair isn't offered twice.
    expect(screen.queryByRole("button", { name: "Repair" })).toBeNull();
  });

  it("shows what a repair mended before it met damage past what it mends", async () => {
    fake.handlers.set("archive.test", () => {
      throw { code: "Corrupt", message: "1 damaged entry (a.txt). It is damaged in 2 places (480 KiB), and the recovery data can mend it", details: { recovery_data: check() } };
    });
    fake.handlers.set("archive.repair", () => {
      throw {
        code: "Corrupt",
        message: "Mended what the recovery data could, but 1 part has more damage than its recovery data mends",
        details: { recovery_data: check(), mended: mended({ unmendable_parts: 1 }).mended },
      };
    });
    show([testing("backup.bhive")]);
    expect(await screen.findByText("1 damaged entry (a.txt)")).toBeInTheDocument();
    expect(screen.getByText("Damaged in 2 places (480 KiB); the recovery data can mend it.")).toBeInTheDocument();
    const user = userEvent.setup();
    await user.click(screen.getByRole("button", { name: "Repair" }));
    const result = await screen.findByRole("status");
    expect(result).toHaveTextContent("Rebuilt 12 damaged places (768 KiB), byte for byte.");
    expect(result).toHaveTextContent("1 part had more damage than the recovery data mends, and was left as it was: the files with bytes there can't be read.");
    await user.click(within(result.closest("li")!).getByRole("button", { name: /Open folder/ }));
    expect(revealItemInDir).toHaveBeenCalledWith(REPAIRED);
  });

  it("offers Repair again after a repair is cancelled, and never for damage it can't mend", async () => {
    fake.handlers.set("archive.test", () => tested());
    const running = deferred<unknown>();
    fake.handlers.set("archive.repair", () => running.promise);
    vi.mocked(cancel).mockImplementation(async () => {
      running.reject({ code: "Cancelled", message: "cancelled" });
      return true;
    });
    const { unmount } = show([testing("backup.bhive")]);
    const user = userEvent.setup();
    await user.click(await screen.findByRole("button", { name: "Repair" }));
    await screen.findByRole("heading", { name: "Repairing backup.bhive" });
    await waitFor(() => expect(Object.values(useJobs.getState().jobs).some((j) => j.command === "archive.repair")).toBe(true));
    await user.click(screen.getByRole("button", { name: "Cancel" }));
    expect(await screen.findByText(/^Cancelled\. Files it had started writing were removed\./)).toBeInTheDocument();
    expect(await screen.findByRole("button", { name: "Repair" })).toBeInTheDocument();
    unmount();

    fake.handlers.set("archive.test", () => tested({ recovery_data: check({ mendable: false, unmendable_parts: 1 }) }));
    useJobs.setState({ jobs: {}, order: [] });
    show([testing("backup.bhive")]);
    expect(await screen.findByText(/more than the recovery data mends/)).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: "Repair" })).toBeNull();
  });

  it("leaves no English in the pseudo-language, the steps' titles included", async () => {
    await inPseudo();
    fake.handlers.set("archive.extract", () => {
      throw { code: "Unsafe", message: "1 entry refused", details: { skipped: [{ path: "../x", reason: "traversal", refused: true }], skipped_total: 1 } };
    });
    fake.handlers.set("archive.test", () => tested({ recovery_data: check({ mendable: false, blocks: 9 }) }));
    const data = ["gone.zip", "work.zip", "BeeZip", /\.(zip|bhive)$/, /^C:\\/];
    // A step that stops to ask about the archive that's there.
    const { unmount } = show([create], false);
    expect(await screen.findByText(t("job-window-already-there", { name: "work.zip" }))).toBeInTheDocument();
    expect(untranslated(document.body, data)).toEqual([]);
    unmount();

    show([{ kind: "failed", title: "gone.zip", error: { code: "NotFound", message: "gone" } }, extract("bad.zip"), testing("backup.bhive")], false);
    const reports = await screen.findAllByRole("button", { name: t("job-show-report") });
    await act(() => new Promise((r) => setTimeout(r, 30)));
    expect(untranslated(document.body, data)).toEqual([]);
    await userEvent.setup().click(reports[0]);
    await screen.findByText("../x");
    expect(untranslated(document.body, [...data, "../x"])).toEqual([]);
  });

  it("shows failures, planned or not, and the report of an unsafe archive", async () => {
    fake.handlers.set("archive.extract", () => {
      throw { code: "Unsafe", message: "1 entry refused", details: { skipped: [{ path: "../x", reason: "traversal", refused: true }], skipped_total: 1 } };
    });
    show([{ kind: "failed", title: "gone.zip", error: { code: "NotFound", message: "`C:\\dl\\gone.zip` isn't there any more" } }, extract("bad.zip")]);
    expect(await screen.findByRole("heading", { name: "Done, with 2 of 2 failed" })).toBeInTheDocument();
    expect(screen.getByText(/^`C:\\dl\\gone.zip` isn't there any more$/)).toBeInTheDocument();
    await userEvent.setup().click(screen.getByRole("button", { name: "Show report" }));
    expect(await screen.findByText("../x")).toBeInTheDocument();
    await waitFor(() => expect(win.setSize).toHaveBeenLastCalledWith(expect.objectContaining({ width: 760, height: 480 })));
    expect(win.destroy).not.toHaveBeenCalled();
  });
});

describe("the job window's folder steps (docs/M18.md §4)", () => {
  const ROOT = String.raw`C:\Users\me\AppData\Local\BeeZip\Open`;
  const openFolder = (name: string): Step => ({
    kind: "open_folder",
    title: `Opening ${name} as a folder`,
    title_text: { id: "folders-opening-as", args: { name } },
    archive: `C:\\dl\\${name}`,
  });
  const closeFolder = (name: string): Step => ({
    kind: "close_folder",
    title: `Closing ${name}`,
    title_text: { id: "folders-closing", args: { name } },
    folder: `${ROOT}\\${name}`,
  });
  const folder = (name: string, patch: Partial<OpenFolder> = {}): OpenFolder => ({
    name,
    path: `${ROOT}\\${name}`,
    archive: `C:\\dl\\${name}.zip`,
    mode: "projfs",
    pid: 7,
    opened: "2026-12-03T10:00:00Z",
    left_out: { names: 0, links: 0, unsafe_paths: 0 },
    added: null,
    ...patch,
  });
  const opened = (name: string, patch: Partial<OpenFolder> = {}): FolderOpenOutput => ({ folder: folder(name, patch), already_open: false });
  const status = (projfs: string) => () => ({ projfs, detail: null, root: ROOT });

  beforeEach(() => {
    fake.reset();
    useJobs.setState({ jobs: {}, order: [] });
    useFolders.setState({ folders: [], closing: {}, copies: false, asking: undefined });
    win.destroy.mockClear();
    win.setTitle.mockClear();
    win.setSize.mockClear();
    vi.mocked(revealItemInDir).mockClear();
  });

  it("opens an archive as a folder, then closes itself: Explorer shows it by now", async () => {
    fake.handlers.set("folder.status", status("on"));
    fake.handlers.set("folder.open", (args) => opened((args as { archive: string }).archive.endsWith("a.zip") ? "a" : "b", { left_out: { names: 0, links: 978, unsafe_paths: 0 } }));
    show([openFolder("a.zip"), openFolder("b.zip")]);
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    // One step each, in order, opening Explorer.
    expect(fake.calls.filter((c) => c.name === "folder.open").map((c) => c.args)).toEqual([
      { archive: String.raw`C:\dl\a.zip`, open: true },
      { archive: String.raw`C:\dl\b.zip`, open: true },
    ]);
    expect(screen.getByText(`In ${ROOT}\\a`)).toBeInTheDocument();
    expect(screen.getAllByText("978 links aren't shown")).toHaveLength(2);
    expect(document.querySelector(".comb-mark")).toHaveAttribute("data-kind", "extract");
    await userEvent.setup().click(screen.getAllByRole("button", { name: /Open folder/ })[1]);
    // Explorer on the folder itself, through Rust (cmd_show_folder).
    expect(fake.shown).toEqual([`${ROOT}\\b`]);
    expect(screen.getByText("Closing…")).toBeInTheDocument();
    await waitFor(() => expect(win.destroy).toHaveBeenCalled(), { timeout: 3000 });
  });

  it("offers ProjFS in the window, and a copy instead, for every step after", async () => {
    fake.handlers.set("folder.status", status("off"));
    fake.handlers.set("folder.open", (args) => opened((args as { archive: string }).archive.endsWith("a.zip") ? "a" : "b", { mode: "extracted", pid: null }));
    show([openFolder("a.zip"), openFolder("b.zip")], false);
    const dialog = await screen.findByRole("dialog", { name: "Open a.zip as a folder" });
    // The window grows to fit the question.
    await waitFor(() => expect(win.setSize).toHaveBeenCalledWith(expect.objectContaining({ width: 640, height: 360 })));
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Extract instead" }));
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(fake.calls.map((c) => c.name)).toEqual(["folder.status", "folder.open", "folder.status", "folder.open"]);
    expect(fake.calls.filter((c) => c.name === "folder.open").every((c) => (c.args as { extract?: boolean }).extract)).toBe(true);
    expect(screen.getByText(`A copy, extracted into ${ROOT}\\a; Close removes it`)).toBeInTheDocument();
  });

  it("stops at the offer's Cancel, the steps left with it", async () => {
    fake.handlers.set("folder.status", status("off"));
    show([openFolder("a.zip"), openFolder("b.zip")]);
    const dialog = await screen.findByRole("dialog", { name: "Open a.zip as a folder" });
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Cancel" }));
    expect(await screen.findByRole("heading", { name: "Cancelled" })).toBeInTheDocument();
    expect(fake.calls.map((c) => c.name)).toEqual(["folder.status"]);
    expect(win.destroy).not.toHaveBeenCalled();
  });

  it("the window's Cancel answers a question that's waiting", async () => {
    fake.handlers.set("folder.status", status("off"));
    show([openFolder("a.zip")]);
    await screen.findByRole("dialog", { name: "Open a.zip as a folder" });
    // The footer's Cancel, behind the question: as closing the window asks it.
    await act(async () => {
      screen.getAllByRole("button", { name: "Cancel", hidden: true }).at(-1)!.click();
    });
    expect(await screen.findByRole("heading", { name: "Cancelled" })).toBeInTheDocument();
    expect(useFolders.getState().asking).toBeUndefined();
  });

  it("closes a folder, asking about the files the person added", async () => {
    const added = { files: 2, items: ["notes.txt"], changed: ["src/a.txt"], gone: [] };
    fake.handlers.set("folder.close", (args): FolderCloseOutput => {
      const a = args as { folder: string; added?: string };
      if (!a.added) throw { code: "Conflict", message: "photos has files you added", details: { added } };
      return { name: "photos", path: a.folder, archive: String.raw`C:\dl\photos.zip`, added, added_to: `${ROOT}\\photos (added files)`, in_archive: false, not_in_archive: null };
    });
    show([closeFolder("photos")], false);
    const dialog = await screen.findByRole("dialog", { name: "Close photos?" });
    expect(dialog).toHaveTextContent("This folder has 2 files you added or changed. Closing removes the folder.");
    expect(dialog).toHaveTextContent("src/a.txt (changed)");
    await userEvent.setup().click(within(dialog).getByRole("button", { name: "Keep" }));
    expect(await screen.findByRole("heading", { name: "Done" })).toBeInTheDocument();
    expect(fake.calls.map((c) => c.args)).toEqual([{ folder: `${ROOT}\\photos` }, { folder: `${ROOT}\\photos`, added: "keep" }]);
    expect(screen.getByText(`Closed photos. 2 files you added or changed were moved to ${ROOT}\\photos (added files)`)).toBeInTheDocument();
    await userEvent.setup().click(screen.getByRole("button", { name: /Open folder/ }));
    expect(revealItemInDir).toHaveBeenCalledWith(`${ROOT}\\photos (added files)`);
  });

  it("closes folders one step each, and says what failed", async () => {
    fake.handlers.set("folder.close", (args) => {
      const folder = (args as { folder: string }).folder;
      if (folder.endsWith("gone")) throw { code: "NotFound", message: "no folder is open by that name" };
      return { name: "photos", path: folder, archive: String.raw`C:\dl\photos.zip`, added: { files: 0, items: [], changed: [], gone: [] }, added_to: null, in_archive: false, not_in_archive: null };
    });
    show([closeFolder("photos"), closeFolder("gone")]);
    expect(await screen.findByRole("heading", { name: "Done, with 1 of 2 failed" })).toBeInTheDocument();
    expect(screen.getByText("Closed photos")).toBeInTheDocument();
    expect(screen.getByText("no folder is open by that name")).toBeInTheDocument();
    expect(document.querySelector(".comb-mark")).toHaveAttribute("data-kind", "test");
    expect(win.destroy).not.toHaveBeenCalled();
  });
});
