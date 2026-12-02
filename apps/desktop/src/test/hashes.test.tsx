// A .bhive file's SHA-256 in the preview's details (docs/M15.md §4): the listing asks for it on
// a .bhive only, and Copy puts it on the clipboard.
// fireEvent, not user-event: user-event puts its own clipboard in place of setup.ts's spy.
import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import { wantsHashes } from "../features/browser/useListing";
import { Preview } from "../features/preview/Preview";
import type { ArchiveInfoOutput, EntryInfo } from "../gen/commands";
import { type Tab, useArchives } from "../lib/archives";
import { useJobs } from "../lib/jobs";
import { useToasts } from "../lib/toasts";
import { fake } from "./fakeEngine";

vi.mock("../lib/engine", () => import("./fakeEngine"));

const HASH = "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08";

const file = (patch: Partial<EntryInfo> = {}): EntryInfo => ({
  id: 4,
  path: "docs/readme.txt",
  kind: "file",
  size: 2048,
  packed_size: 900,
  modified: null,
  crc32: null,
  method: "zstd",
  encrypted: false,
  target: null,
  ...patch,
});

function tab(patch: Partial<Tab> = {}): Tab {
  return { id: "t1", path: "C:\\work\\a.bhive", name: "a.bhive", dir: "", reverse: false, selected: [], all: false, solidOk: false, version: 0, ...patch };
}

beforeEach(() => {
  fake.reset();
  fake.handlers.set("entry.read", () => ({ entry: "docs/readme.txt", index: 4, data: "hello", encoding: "text", offset: 0, bytes_read: 5, eof: true, lossy: false }));
  useArchives.setState({ tabs: [], active: undefined });
  useJobs.setState({ jobs: {}, order: [] });
  useToasts.setState({ toasts: [] });
  vi.mocked(navigator.clipboard.writeText).mockClear();
});

describe("the listing", () => {
  it("asks a .bhive for its files' SHA-256s, by its info once that's in, by its name until then", () => {
    expect(wantsHashes(tab())).toBe(true);
    expect(wantsHashes(tab({ path: "C:\\work\\A.BHIVE" }))).toBe(true);
    expect(wantsHashes(tab({ path: "C:\\work\\a.zip" }))).toBe(false);
    expect(wantsHashes(tab({ path: "C:\\work\\backup", info: { format: "bhive" } as ArchiveInfoOutput }))).toBe(true);
    expect(wantsHashes(tab({ info: { format: "zip" } as ArchiveInfoOutput }))).toBe(false);
  });
});

describe("the preview's details", () => {
  it("show a file's SHA-256 when the archive has one, with Copy", async () => {
    render(<Preview tab={tab({ preview: file({ sha256: HASH }) })} />);
    expect(screen.getByTestId("sha256")).toHaveTextContent(HASH);
    fireEvent.click(screen.getByRole("button", { name: "Copy the SHA-256" }));
    expect(navigator.clipboard.writeText).toHaveBeenCalledWith(HASH);
    expect(await screen.findByText("Copied")).toBeInTheDocument();
    // The preview itself still reads the file.
    expect(await screen.findByText("hello")).toBeInTheDocument();
  });

  it("say so when the clipboard can't be reached", async () => {
    vi.mocked(navigator.clipboard.writeText).mockRejectedValueOnce(new Error("no focus"));
    render(<Preview tab={tab({ preview: file({ sha256: HASH }) })} />);
    fireEvent.click(screen.getByRole("button", { name: "Copy the SHA-256" }));
    await waitFor(() => expect(useToasts.getState().toasts.at(-1)).toMatchObject({ title: "Couldn't reach the clipboard" }));
  });

  it("leave it out for a file without one: another format's, or one kept from before hashes", () => {
    render(<Preview tab={tab({ preview: file() })} />);
    expect(screen.queryByTestId("sha256")).toBeNull();
    expect(screen.queryByRole("button", { name: "Copy the SHA-256" })).toBeNull();
  });
});
