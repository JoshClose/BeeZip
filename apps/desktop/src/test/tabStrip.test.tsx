import { render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import { TabStrip } from "../features/browser/TabStrip";
import { startup } from "../lib/startup";

vi.mock("../lib/engine", () => import("./fakeEngine"));

// The first path of the Commands button's icon: lucide's Terminal (a prompt) or Command (⌘).
const PROMPT = "M12 19h8";
const COMMAND_KEY = "M15 6v12a3 3 0 1 0 3-3H6a3 3 0 1 0 3 3V6a3 3 0 1 0-3 3h12a3 3 0 1 0-3-3";

function commandsIcon(platform: string): string | null | undefined {
  window.__BEEZIP__ = { ...startup(), platform };
  render(<TabStrip onOpen={() => {}} onNew={() => {}} />);
  return screen.getByRole("button", { name: "Commands" }).querySelector("svg path")?.getAttribute("d");
}

describe("the Commands button", () => {
  afterEach(() => {
    delete window.__BEEZIP__;
  });

  it("shows a prompt on Windows, which has no ⌘ key", () => {
    expect(commandsIcon("windows")).toBe(PROMPT);
  });

  it("shows a prompt on Linux", () => {
    expect(commandsIcon("linux")).toBe(PROMPT);
  });

  it("keeps ⌘ on macOS", () => {
    expect(commandsIcon("macos")).toBe(COMMAND_KEY);
  });
});
