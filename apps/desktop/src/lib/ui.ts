// Which dialog is open. One at a time; prompts are separate and sit above them.
import { create } from "zustand";
import type { CmdError } from "../gen/commands";

export type DialogState =
  /** `note` says why it opened: a drag-out too big to drag (docs/M6.md §8.4). */
  | { kind: "extract"; tab: string; entries: string[]; note?: string }
  /** `note` says why the files go into a new archive: the open one can't take them. */
  | { kind: "create"; inputs: string[]; note?: string }
  /** Files to add to a tab's archive, into its folder `dir` (docs/M5.md §8.1). */
  | { kind: "add"; tab: string; inputs: string[]; dir: string }
  /** Update a tab's archive from a folder (docs/M15.md §2): `folder` when one was just picked;
   * otherwise the one it was last updated from. */
  | { kind: "update"; tab: string; folder?: string }
  /** The create dialog's convert mode, for a tab's archive (§8.5). */
  | { kind: "convert"; tab: string }
  | { kind: "about" }
  | { kind: "info"; tab: string }
  | { kind: "encoding"; tab: string }
  | { kind: "form"; command: string }
  | { kind: "report"; title: string; error: CmdError }
  | { kind: "settings" }
  /** The Benchmark dialog, offering `file` as its sample (docs/M6.md §7). */
  | { kind: "bench"; file?: string }
  /** "Who can open this", for an encrypted .bhive (docs/M14.md §8). */
  | { kind: "protection"; tab: string }
  /** Sign a .bhive, or remove its signatures (docs/M14.md §11). After an edit that dropped them,
   * `sign` are your keys that had signed it, ticked, and `note` says why it opened. */
  | { kind: "sign"; tab: string; sign?: string[]; note?: string }
  /** Mend a .bhive from its recovery data (docs/M17.md §5). */
  | { kind: "repair"; tab: string }
  /** Add recovery data to a .bhive, or more of it. */
  | { kind: "recovery-data"; tab: string };

type UiState = {
  dialog?: DialogState;
  palette: boolean;
  show: (dialog: DialogState) => void;
  closeDialog: () => void;
  setPalette: (open: boolean) => void;
};

export const useUi = create<UiState>((set) => ({
  palette: false,
  show(dialog) {
    set({ dialog, palette: false });
  },
  closeDialog() {
    set({ dialog: undefined });
  },
  setPalette(palette) {
    set({ palette });
  },
}));
