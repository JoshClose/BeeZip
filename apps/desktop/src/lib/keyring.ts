// Your keys, your contacts' and the system's certificates (docs/M14.md §6): `keys.list` and
// `certificates.list`, read once when a dialog first needs them and again after a change in
// Settings → Keys. A failure leaves the lists empty and says why where they are shown.
import { useEffect } from "react";
import { create } from "zustand";
import type { CertificateInfo, KeyInfo } from "../gen/commands";
import { showError } from "./format";
import { t } from "./i18n";
import { useJobs } from "./jobs";

type KeyringState = {
  keys?: KeyInfo[];
  certificates?: CertificateInfo[];
  keysError?: string;
  certificatesError?: string;
  loading: boolean;
  /** Reads both lists, unless they are already here and `again` isn't set. */
  load: (again?: boolean) => Promise<void>;
};

let inflight: Promise<void> | undefined;
// Each load's number: only the latest one's lists are kept, so a load started again (after a key
// is made) isn't overwritten by an earlier one that ends later.
let latest = 0;

export const useKeyring = create<KeyringState>((set, get) => ({
  loading: false,

  load(again = false) {
    const s = get();
    if (!again && s.keys !== undefined && s.certificates !== undefined) return Promise.resolve();
    if (inflight && !again) return inflight;
    set({ loading: true });
    const mine = ++latest;
    const keep = (patch: Partial<KeyringState>) => mine === latest && set(patch);
    const track = useJobs.getState().track;
    const keys = track("keys.list", {}, { title: t("keys-reading"), quiet: true }).then(
      (out) => keep({ keys: out.keys, keysError: undefined }),
      (e) => keep({ keys: [], keysError: showError(e) }),
    );
    const certificates = track("certificates.list", { purpose: "all" }, { title: t("certificates-reading"), quiet: true }).then(
      (out) => keep({ certificates: out.certificates, certificatesError: undefined }),
      (e) => keep({ certificates: [], certificatesError: showError(e) }),
    );
    const done = Promise.all([keys, certificates]).then(() => {
      if (mine !== latest) return;
      inflight = undefined;
      set({ loading: false });
    });
    inflight = done;
    return done;
  },
}));

/** The lists, read when the component first shows. */
export function useKeys(): KeyringState {
  const state = useKeyring();
  useEffect(() => {
    void useKeyring.getState().load();
  }, []);
  return state;
}

/** A certificate's warning, when it can encrypt but something about it is off: encryption
 * doesn't depend on trust, so these are allowed (docs/M14.md §4). */
export function certificateWarning(c: CertificateInfo, now = Date.now()): string | undefined {
  if (c.not_after * 1000 < now) return t("certificate-expired-warning");
  if (!c.trusted) return t("certificate-untrusted-warning");
  return undefined;
}

/** Your signing keys and the certificates whose keys are here and may sign: what "Sign with" offers. */
export function signers(keys: KeyInfo[] = [], certificates: CertificateInfo[] = []): { id: string; label: string }[] {
  return [
    ...keys.filter((k) => k.own && k.kind === "signing").map((k) => ({ id: k.name, label: t("signer-own-key", { name: k.name }) })),
    ...certificates.filter((c) => c.can_sign && c.key !== undefined).map((c) => ({ id: c.thumbprint, label: t("signer-certificate", { subject: c.subject }) })),
  ];
}
