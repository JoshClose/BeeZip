// A stand-in for ../lib/engine: tests register a handler per command and see every call.
// Use it with `vi.mock("../lib/engine", () => import("./fakeEngine"))`.
import { vi } from "vitest";
import type { JobEvent, PromptReply } from "../gen/commands";
import type { GuiCommand } from "../lib/engine";

type Handler = (args: unknown, emit: (e: JobEvent) => void) => unknown | Promise<unknown>;

export const fake = {
  handlers: new Map<string, Handler>(),
  /** Every job run, with `forTab` when it belongs to a tab (`run`'s 4th argument). */
  calls: [] as { name: string; args: unknown; forTab?: true }[],
  replies: [] as { job: number; prompt: number; reply: PromptReply }[],
  commands: [] as GuiCommand[],
  /** The archives locked again, in order (`lock`). */
  locked: [] as string[],
  /** The folders Explorer was opened on, in order (`showFolder`). */
  shown: [] as string[],
  nextJob: 1,
  reset() {
    this.handlers.clear();
    this.calls = [];
    this.replies = [];
    this.commands = [];
    this.locked = [];
    this.shown = [];
    this.nextJob = 1;
  },
};

export const run = vi.fn(async (name: string, args: unknown, onEvent?: (e: JobEvent) => void, forTab?: boolean) => {
  fake.calls.push({ name, args, ...(forTab ? { forTab: true as const } : {}) });
  const job = fake.nextJob++;
  const emit = (e: JobEvent) => onEvent?.(e);
  emit({ type: "Started", job });
  const handler = fake.handlers.get(name);
  try {
    if (!handler) throw { code: "NotFound", message: `no fake for ${name}` };
    const output = await handler(args, emit);
    emit({ type: "Finished", output: output as never });
    return output;
  } catch (error) {
    // As the engine does: a cancelled job ends with `Cancelled`, not `Failed`.
    const cancelled = (error as { code?: string } | undefined)?.code === "Cancelled";
    emit(cancelled ? { type: "Cancelled" } : { type: "Failed", error: error as never });
    throw error;
  }
});

export const cancel = vi.fn(async () => true);

export const respond = vi.fn(async (job: number, prompt: number, reply: PromptReply) => {
  fake.replies.push({ job, prompt, reply });
});

export const listCommands = vi.fn(async () => fake.commands);

export const showFolder = vi.fn(async (folder: string) => {
  fake.shown.push(folder);
});

export const lock = vi.fn(async (path: string) => {
  fake.locked.push(path);
  return 0;
});
