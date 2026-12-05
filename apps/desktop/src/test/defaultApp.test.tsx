import { render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { DefaultAppSettings } from "../features/settings/DefaultAppSettings";
import { Welcome } from "../features/welcome/Welcome";
import type { AssociationsStatusOutput } from "../gen/commands";
import { chooseLine, defaultAppAsked, groupTypes, worthAsking } from "../lib/defaultApp";
import { t } from "../lib/i18n";
import { useToasts } from "../lib/toasts";
import { fake } from "./fakeEngine";
import { inPseudo } from "./pseudo";

vi.mock("../lib/engine", () => import("./fakeEngine"));

const OWN_PAGE = "ms-settings:defaultapps?registeredAppUser=BeeZip";

/** An installed copy on Windows 11: BeeZip opens .7z, Windows asks about .rar, Explorer has .zip. */
const status = (patch: Partial<AssociationsStatusOutput> = {}): AssociationsStatusOutput => ({
  offer: true,
  page: OWN_PAGE,
  types: [
    { ext: "7z", opener: "beezip", app: null },
    { ext: "bhive", opener: "beezip", app: null },
    { ext: "rar", opener: "asks", app: null },
    { ext: "zip", opener: "other", app: "Windows Explorer" },
  ],
  ...patch,
});

const welcome = () => render(<Welcome dragging={false} onOpen={() => {}} onNew={() => {}} onSettings={() => {}} />);
const names = () => fake.calls.map((c) => c.name);

describe("asking once to open archives (pre-1.0 item 9)", () => {
  beforeEach(() => {
    fake.reset();
    localStorage.clear();
    window.__BEEZIP__ = { paths: [], cli: "beezip", warnings: [], theme: "system", language: "en", system_language: "en", platform: "windows", default_app: true };
    useToasts.setState({ toasts: [] });
    fake.handlers.set("associations.status", () => status());
    fake.handlers.set("associations.choose", () => ({ page: OWN_PAGE, set: [], problems: [] }));
  });

  it("asks on the welcome screen, saying Windows lets you choose BeeZip for each type", async () => {
    welcome();
    const card = await screen.findByRole("region", { name: "Open archives with BeeZip?" });
    expect(within(card).getByText("Windows lets you choose BeeZip for each type you use, on BeeZip's page in Settings.")).toBeInTheDocument();
    expect(within(card).getByRole("button", { name: "Choose BeeZip…" })).toBeInTheDocument();
    expect(within(card).getByRole("button", { name: "Not now" })).toBeInTheDocument();
  });

  it("Choose BeeZip… opens BeeZip's page, and the card never comes back", async () => {
    const user = userEvent.setup();
    const { unmount } = welcome();
    await user.click(await screen.findByRole("button", { name: "Choose BeeZip…" }));
    await waitFor(() => expect(names()).toContain("associations.choose"));
    expect(screen.queryByRole("region", { name: "Open archives with BeeZip?" })).toBeNull();
    expect(defaultAppAsked()).toBe(true);
    unmount();
    fake.reset();
    fake.handlers.set("associations.status", () => status());
    welcome();
    await new Promise((r) => setTimeout(r, 20));
    expect(screen.queryByRole("region", { name: "Open archives with BeeZip?" })).toBeNull();
    expect(names()).not.toContain("associations.status");
  });

  it("Not now and closing it end it too, changing nothing", async () => {
    const user = userEvent.setup();
    const { unmount } = welcome();
    await user.click(await screen.findByRole("button", { name: "Not now" }));
    expect(screen.queryByRole("region", { name: "Open archives with BeeZip?" })).toBeNull();
    expect(defaultAppAsked()).toBe(true);
    unmount();
    localStorage.clear();
    welcome();
    const card = await screen.findByRole("region", { name: "Open archives with BeeZip?" });
    await user.click(within(card).getByRole("button", { name: "Close" }));
    expect(screen.queryByRole("region", { name: "Open archives with BeeZip?" })).toBeNull();
    expect(defaultAppAsked()).toBe(true);
    expect(names()).not.toContain("associations.choose");
  });

  it("a choice that fails shows a toast", async () => {
    fake.handlers.set("associations.choose", () => {
      throw { code: "Io", message: "opening ms-settings:defaultapps: denied" };
    });
    const user = userEvent.setup();
    welcome();
    await user.click(await screen.findByRole("button", { name: "Choose BeeZip…" }));
    await waitFor(() => expect(useToasts.getState().toasts.map((t) => t.title)).toEqual(["Choosing BeeZip"]));
  });

  it("doesn't ask from a portable copy, nor when BeeZip opens every type already", async () => {
    window.__BEEZIP__ = { ...window.__BEEZIP__!, default_app: false };
    const { unmount } = welcome();
    await new Promise((r) => setTimeout(r, 20));
    expect(screen.queryByRole("region", { name: "Open archives with BeeZip?" })).toBeNull();
    expect(names()).not.toContain("associations.status");
    unmount();
    window.__BEEZIP__ = { ...window.__BEEZIP__!, default_app: true };
    fake.handlers.set("associations.status", () => status({ types: [{ ext: "zip", opener: "beezip", app: null }] }));
    welcome();
    await new Promise((r) => setTimeout(r, 20));
    expect(screen.queryByRole("region", { name: "Open archives with BeeZip?" })).toBeNull();
    // Unanswered, so a later start can still ask.
    expect(defaultAppAsked()).toBe(false);
  });

  afterEach(() => {
    delete window.__BEEZIP__;
  });

  it("says what each platform does", () => {
    expect(chooseLine("windows", status({ page: "ms-settings:defaultapps" }))).toBe(
      "Windows lets you choose BeeZip for each type you use, in Settings → Apps → Default apps.",
    );
    expect(chooseLine("macos", status({ page: null }))).toMatch(/macOS may ask you to confirm\.$/);
    expect(chooseLine("linux", status({ page: null }))).toBe("BeeZip becomes the app for zip, 7z, tar and the other archives it reads.");
    expect(worthAsking(status({ types: [] }))).toBe(true);
  });

  it("groups the types by what opens them", () => {
    const groups = groupTypes([
      ...status().types,
      { ext: "cbz", opener: "other", app: "Comics" },
      { ext: "gz", opener: "other", app: "Windows Explorer" },
    ]);
    expect(groups.beezip).toEqual([".7z", ".bhive"]);
    expect(groups.asks).toEqual([".rar"]);
    expect(groups.others).toEqual([
      { app: "Windows Explorer", exts: [".zip", ".gz"] },
      { app: "Comics", exts: [".cbz"] },
    ]);
  });

  it("names another copy of BeeZip in the language shown", async () => {
    await inPseudo();
    const groups = groupTypes([
      { ext: "zip", opener: "other", app: String.raw`BeeZip in C:\Tools`, app_text: { id: "opening-copy-in", args: { folder: String.raw`C:\Tools` } } },
      { ext: "7z", opener: "other", app: "BeeZip from the Microsoft Store", app_text: { id: "opening-store-copy", args: {} } },
    ]);
    const copyIn = t("opening-copy-in", { folder: String.raw`C:\Tools` });
    expect(groups.others.map((o) => o.app).sort()).toEqual([copyIn, t("opening-store-copy")].sort());
    expect(copyIn).toMatch(/^\[.*C:\\Tools.*\]$/);
  });
});

describe("the settings page's Opening archives section", () => {
  beforeEach(() => {
    fake.reset();
    fake.handlers.set("associations.status", () => status());
    fake.handlers.set("associations.choose", () => ({ page: OWN_PAGE, set: [], problems: [] }));
  });

  it("lists which app opens each type, and Default apps opens BeeZip's page", async () => {
    const user = userEvent.setup();
    render(<DefaultAppSettings platform="windows" />);
    expect(await screen.findByText(".7z, .bhive")).toBeInTheDocument();
    expect(screen.getByText("Windows asks")).toBeInTheDocument();
    expect(screen.getByText(".rar")).toBeInTheDocument();
    expect(screen.getByText("Windows Explorer")).toBeInTheDocument();
    expect(screen.getByText(".zip")).toBeInTheDocument();
    expect(screen.getByText("Windows lets you choose BeeZip for each type you use, on BeeZip's page in Settings.")).toBeInTheDocument();
    await user.click(screen.getByRole("button", { name: "Default apps" }));
    await waitFor(() => expect(names().slice(-2)).toEqual(["associations.choose", "associations.status"]));
  });

  it("checks again when the window comes back to the front", async () => {
    render(<DefaultAppSettings platform="windows" />);
    await screen.findByText(".7z, .bhive");
    window.dispatchEvent(new Event("focus"));
    await waitFor(() => expect(names().filter((n) => n === "associations.status")).toHaveLength(2));
  });

  it("offers nothing from a portable copy", async () => {
    fake.handlers.set("associations.status", () => status({ offer: false, page: "ms-settings:defaultapps" }));
    render(<DefaultAppSettings platform="windows" />);
    expect(await screen.findByText("This copy of BeeZip isn't installed, so it leaves file types alone.")).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: "Default apps" })).toBeNull();
  });

  it("asks the system on Linux, and says when it can't tell", async () => {
    fake.handlers.set("associations.status", () => status({ page: null, types: [] }));
    const user = userEvent.setup();
    render(<DefaultAppSettings platform="linux" />);
    expect(await screen.findByText("The system doesn't say which app opens each type.")).toBeInTheDocument();
    await user.click(screen.getByRole("button", { name: "Open archives with BeeZip" }));
    await waitFor(() => expect(names()).toContain("associations.choose"));
  });
});
