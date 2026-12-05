// The app in the pseudo-language (docs/M19.md §3.6): the main window with an archive open, then
// each of its dialogs and the palette, shows no text that isn't a phrase, but for the names,
// paths and values it shows as they are. The job window, the jobs panel, prompts and the
// .bhive dialogs are checked in their own test files, with their fixtures.
import { act, render, screen, waitFor } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import App from "../App";
import { useRecoveryKeys } from "../features/protection/RecoveryKey";
import type { ArchiveInfoOutput, Config, EntryInfo, FormatsListOutput, Prompt, RecoveryDataInfo } from "../gen/commands";
import { useArchives } from "../lib/archives";
import { LANGUAGES } from "../lib/i18n";
import { type JobRecord, newJob, useJobs } from "../lib/jobs";
import { useUpdate } from "../lib/updates";
import { useUi } from "../lib/ui";
import { fake } from "./fakeEngine";
import { inPseudo, untranslated } from "./pseudo";

vi.mock("../lib/engine", () => import("./fakeEngine"));
vi.mock("@tauri-apps/api/core", () => ({
  Channel: class {},
  invoke: vi.fn(async (cmd: string) => (cmd === "cmd_launched" ? { paths: [], dialog: null } : { status: "off", reason: "test" })),
}));
vi.mock("@tauri-apps/api/event", () => ({ emit: vi.fn(async () => {}), listen: vi.fn(async () => () => {}) }));
vi.mock("@tauri-apps/api/webview", () => ({ getCurrentWebview: () => ({ onDragDropEvent: async () => () => {} }) }));
vi.mock("@tauri-apps/api/window", () => ({ getCurrentWindow: () => ({ onCloseRequested: async () => () => {}, onFocusChanged: async () => () => {} }) }));
vi.mock("@tauri-apps/api/app", () => ({ setTheme: vi.fn(async () => {}) }));
vi.mock("@tauri-apps/plugin-dialog", () => ({ ask: vi.fn(async () => true), open: vi.fn(async () => null), save: vi.fn() }));

const ZIP = String.raw`C:\work\a.zip`;
const levels = (min: number, max: number, d: number) => ({ min, max, default: d });
const caps = { list: true, extract: true, create: true, append: true, delete: true, rename: true, encrypt: true, encrypt_headers: true, solid: true, volumes: true, random_access: true };
const format = (id: string, methods: { id: string; levels: ReturnType<typeof levels> | null }[]) => ({ id, name: id, extensions: [`.${id}`], caps, methods, encryption: ["aes256"], menu: true });
const formats = {
  formats: [format("zip", [{ id: "store", levels: null }, { id: "deflate", levels: levels(1, 9, 6) }]), format("7z", [{ id: "lzma2", levels: levels(0, 9, 5) }]), format("bhive", [])],
  codecs: [{ id: "zstd", name: "Zstandard", extensions: [".zst"], levels: levels(1, 22, 3), threads: true, detected: true }],
  create: ["bhive", "zip", "7z", "tar.zst"],
} as unknown as FormatsListOutput;

const entry = (path: string, id: number, kind: EntryInfo["kind"] = "file"): EntryInfo => ({
  id,
  path,
  kind,
  size: 1536,
  packed_size: 700,
  modified: "2026-11-03T14:05:00Z",
  crc32: 0x1234abcd,
  method: "deflate",
  encrypted: false,
  target: null,
});

const settings: Config = {
  extract: { overwrite: "rename", links: false, mark_of_the_web: "all", threads: 0 },
  edit: { overwrite: "ask" },
  names: { encoding: "auto" },
  create: { threads: 0 },
  bhive: { recovery_data: "off" },
  levels: { zstd: 19 },
  stream: { codec: "zstd" },
  limits: { max_ratio: 10000, max_entries: 10000000, decoder_memory_mib: 1024, max_total_bytes: null },
  mcp: { roots: [], read_only: false },
  shell: {
    cascade: true,
    preview: true,
    items: {
      open: true,
      "open-folder": true,
      "extract-here": true,
      "extract-folder": true,
      "extract-to": true,
      test: true,
      "close-folder": true,
      "add-zip": true,
      "add-bhive": true,
      "add-7z": true,
      "add-tar-zst": true,
      "compress-to": true,
    },
  },
  jobs: { close_when_done: true },
  desktop: { theme: "system", language: "system" },
  updates: { check: true },
};
const CONFIG = String.raw`C:\Users\me\AppData\Roaming\BeeZip\config.toml`;

const info = {
  path: ZIP,
  format: "zip",
  chain: "zip",
  codecs: [],
  size: 4096,
  packed_size: 2048,
  ratio: 0.5,
  entries: 3,
  files: 2,
  dirs: 1,
  links: 0,
  methods: ["Deflate"],
  encryption: "none",
  encrypted_headers: false,
  solid: false,
  solid_blocks: null,
  sfx: false,
  volumes: [ZIP],
  locked: false,
  recovery_record: false,
  comment: null,
  levels: [],
  properties: [],
  notes: [],
  not_editable: null,
} as unknown as ArchiveInfoOutput;

/** What the screens show as it is: the archive's and its entries' names, paths, format and
 * method names, BeeZip's own name, and the values the fakes give. */
const DATA: (string | RegExp)[] = [
  "BeeZip",
  ZIP,
  "a.zip",
  "docs",
  "a.txt",
  "b.txt",
  String.raw`C:\work`,
  String.raw`C:\work\src`,
  String.raw`C:\in\x.txt`,
  CONFIG,
  "Deflate",
  /^(zip|7z|bhive|tar\.zst|deflate|store|lzma2|zstd|Zstandard)$/,
  /^[0-9a-f]{8}$/,
  // About's third-party notices stay as their authors wrote them.
  /^# Third-party notices/,
  // Each language is named in itself.
  ...LANGUAGES.map((l) => l.name),
];

beforeEach(() => {
  fake.reset();
  fake.handlers.set("formats.list", () => formats);
  fake.handlers.set("settings.get", () => ({ path: CONFIG, exists: true, settings, warnings: [], error: null }));
  fake.handlers.set("archive.list", () => ({ entries: [entry("docs", 1, "dir"), entry("a.txt", 2), entry("b.txt", 3)], total: 3, offset: 0, has_more: false }));
  fake.handlers.set("archive.info", () => info);
  useArchives.setState({ tabs: [], active: undefined });
  useJobs.setState({ jobs: {}, order: [] });
  useUi.setState({ dialog: undefined, palette: false });
  useRecoveryKeys.setState({ queue: [] });
});

type Shown = NonNullable<ReturnType<typeof useUi.getState>["dialog"]>;

/** Lets what a dialog loads arrive. */
const settle = () => act(() => new Promise((r) => setTimeout(r, 30)));

describe("the app in the pseudo-language", () => {
  it("leaves no English on the welcome screen with open folders, or in the recovery key shown once", async () => {
    const ROOT = String.raw`C:\Users\me\AppData\Local\BeeZip\Open`;
    const folder = { name: "photos", path: `${ROOT}\\photos`, archive: String.raw`C:\dl\photos.zip`, mode: "extracted", pid: null, read_only: false, left_out: { links: 3, names: 2, unsafe_paths: 1 } };
    fake.handlers.set("folder.list", () => ({ root: ROOT, folders: [folder] }));
    await inPseudo();
    render(<App />);
    expect(await screen.findByText("photos")).toBeInTheDocument();
    await settle();
    expect(untranslated(document.body, [...DATA, "photos", folder.path, folder.archive, /^C:\\/])).toEqual([]);

    act(() => useRecoveryKeys.getState().show(String.raw`C:\work\a.bhive`, "000011-000022-000033-000044-000055-000066-000077-720885"));
    await screen.findByRole("dialog");
    expect(untranslated(document.body, [...DATA, "photos", folder.path, folder.archive, /^C:\\/, "a.bhive"])).toEqual([]);
  });

  it("leaves no English on the main window, in its dialogs or in the palette", async () => {
    await inPseudo();
    render(<App />);
    const id = useArchives.getState().open(ZIP);
    expect(await screen.findByText("b.txt")).toBeInTheDocument();
    await settle();
    expect(untranslated(document.body, DATA)).toEqual([]);

    const dialogs: Shown[] = [
      { kind: "extract", tab: id, entries: [] },
      { kind: "create", inputs: [String.raw`C:\work\src`] },
      { kind: "add", tab: id, inputs: [String.raw`C:\in\x.txt`], dir: "" },
      { kind: "update", tab: id },
      { kind: "convert", tab: id },
      { kind: "info", tab: id },
      { kind: "encoding", tab: id },
      { kind: "about" },
      { kind: "settings" },
      { kind: "bench" },
      { kind: "report", title: "Extracting a.zip", error: { code: "Unsafe", message: "1 entry refused", details: { skipped: [{ path: "../x", reason: "traversal", refused: true }], skipped_total: 1 } } },
    ];
    for (const dialog of dialogs) {
      act(() => useUi.setState({ dialog }));
      await screen.findByRole("dialog");
      await settle();
      expect({ dialog: dialog.kind, english: untranslated(document.body, [...DATA, "Extracting a.zip", "../x"]) }).toEqual({ dialog: dialog.kind, english: [] });
      act(() => useUi.setState({ dialog: undefined }));
      await waitFor(() => expect(screen.queryByRole("dialog")).toBeNull());
    }

    act(() => useUi.setState({ palette: true }));
    await screen.findByRole("dialog");
    await settle();
    expect(untranslated(document.body, DATA)).toEqual([]);
  });

  it("leaves no English for a .bhive: its lines, its dialogs, the jobs, their prompts and an update", async () => {
    const BHIVE = String.raw`C:\work\backup.bhive`;
    const MiB = 1024 * 1024;
    const recovery: RecoveryDataInfo = { amount: "3%", bytes: 3 * MiB, places: 128, run: 3 * MiB, parts: 1, uncovered: 0 };
    const signature = { algorithm: "ml-dsa65-ed25519", status: "valid", trust: "yours", signer: "Mine", fingerprint: "VCPC-QSVP-2XKC-VCIZ", post_quantum: true };
    fake.handlers.set("archive.info", () => ({ ...info, path: BHIVE, format: "bhive", chain: "bhive", encryption: "all", volumes: [BHIVE], signatures: [signature], recovery_data: recovery }) as unknown as ArchiveInfoOutput);
    fake.handlers.set("archive.protection", () => ({
      ways: [
        { slot: 0, kind: "password", label: "Password", machine_bound: false, post_quantum: true },
        { slot: 1, kind: "post-quantum-key", label: "Ann", recipient: `age1pq1${"a".repeat(60)}`, machine_bound: false, post_quantum: true },
        { slot: 2, kind: "ec-p256", label: "This PC", machine_bound: true, post_quantum: false },
      ],
      post_quantum: false,
    }));
    fake.handlers.set("keys.list", () => ({ keys: [{ name: "Mine", kind: "signing", public: "bzsig1mine", fingerprint: "VCPC-QSVP-2XKC-VCIZ", own: true, created: 0 }] }));
    fake.handlers.set("certificates.list", () => ({ certificates: [] }));
    const job = (id: number, patch: Partial<JobRecord>): JobRecord => ({ ...newJob(id, "archive.extract", {}, { title: `Job ${id}` }, 0), ...patch });
    useJobs.setState({
      jobs: {
        1: job(1, { status: "failed", error: { code: "Corrupt", message: "bad CRC" }, logs: [{ level: "Warn", message: "skipped x" }] }),
        2: job(2, { status: "cancelled" }),
        3: job(3, { status: "finished", command: "archive.test", output: { entries: 2, bytes: 10, note: null } as never }),
      },
      order: [1, 2, 3],
    });
    useUpdate.setState({ checked: { status: "available", version: "1.0.0", current: "0.9.0", notes_url: "https://example.com" } });
    const data = [...DATA, BHIVE, "backup.bhive", "Mine", "Ann", "VCPC-QSVP-2XKC-VCIZ", /^Job \d$/, "skipped x", /^age1pq1a+$/, /\(repaired\)\.bhive$/];

    await inPseudo();
    render(<App />);
    const id = useArchives.getState().open(BHIVE, undefined, { password: "pw" });
    expect(await screen.findByText("b.txt")).toBeInTheDocument();
    act(() => useArchives.getState().update(id, { damage: { message: "a.txt: checksum mismatch" } }));
    await settle();
    expect(untranslated(document.body, [...data, "a.txt: checksum mismatch"])).toEqual([]);

    const dialogs: Shown[] = [{ kind: "protection", tab: id }, { kind: "sign", tab: id }, { kind: "repair", tab: id }, { kind: "recovery-data", tab: id }, { kind: "info", tab: id }];
    for (const dialog of dialogs) {
      act(() => useUi.setState({ dialog }));
      await screen.findByRole("dialog");
      await settle();
      expect({ dialog: dialog.kind, english: untranslated(document.body, data) }).toEqual({ dialog: dialog.kind, english: [] });
      act(() => useUi.setState({ dialog: undefined }));
      await waitFor(() => expect(screen.queryByRole("dialog")).toBeNull());
    }

    const prompts: Prompt[] = [
      { kind: "Unlock", ways: [{ slot: 0, kind: "password", here: false }, { slot: 1, kind: "recovery-key", here: false }, { slot: 2, kind: "ec-p256", here: true }, { slot: 3, kind: "security-key", here: true }], attempt: 1, failed: "the PIN is wrong" },
      { kind: "Password", entry: "docs/a.txt" },
      { kind: "Overwrite", path: "docs/a.txt", archive: BHIVE },
    ];
    for (const prompt of prompts) {
      act(() => useJobs.setState((s) => ({ jobs: { ...s.jobs, 4: job(4, { status: "running", tab: id, prompts: [{ id: 1, prompt }] }) }, order: [...s.order.filter((o) => o !== 4), 4] })));
      await screen.findByRole("dialog");
      await settle();
      expect({ prompt: prompt.kind, english: untranslated(document.body, [...data, "the PIN is wrong", "docs/a.txt"]) }).toEqual({ prompt: prompt.kind, english: [] });
      act(() => useJobs.setState((s) => ({ jobs: { ...s.jobs, 4: { ...s.jobs[4], prompts: [] } } })));
      await waitFor(() => expect(screen.queryByRole("dialog")).toBeNull());
    }
  });
});
