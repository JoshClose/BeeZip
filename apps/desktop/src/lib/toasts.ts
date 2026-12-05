// Short messages in the corner: errors, and confirmations.
import { create } from "zustand";
import { describeError, isCancelled } from "./format";
import { errorParts, errorText } from "./i18n";

/** `error` is the command's error a toast shows. */
export type Toast = { id: number; tone: "error" | "info"; title: string; body?: string; error?: unknown };

type ToastState = {
  toasts: Toast[];
  push: (toast: Omit<Toast, "id">) => void;
  dismiss: (id: number) => void;
};

let next = 1;

export const useToasts = create<ToastState>((set) => ({
  toasts: [],
  push(toast) {
    const id = next++;
    set((s) => ({ toasts: [...s.toasts.slice(-4), { ...toast, id }] }));
    setTimeout(() => set((s) => ({ toasts: s.toasts.filter((t) => t.id !== id) })), toast.tone === "error" ? 10_000 : 5_000);
  },
  dismiss(id) {
    set((s) => ({ toasts: s.toasts.filter((t) => t.id !== id) }));
  },
}));

/** Shows a command's error, except a cancellation, which the person asked for. `context` says
 * what failed; the error, without its code, is the body (docs/M19.md §3.3). */
export function toastError(err: unknown, context?: string): void {
  if (isCancelled(err)) return;
  const e = describeError(err);
  if (context) {
    useToasts.getState().push({ tone: "error", title: context, body: errorText(e), error: err });
    return;
  }
  const { text, detail } = errorParts(e);
  useToasts.getState().push({ tone: "error", title: text, body: detail, error: err });
}

export function toastInfo(title: string, body?: string): void {
  useToasts.getState().push({ tone: "info", title, body });
}
