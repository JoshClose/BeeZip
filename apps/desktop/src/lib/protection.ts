// A .bhive's protection as the dialogs build it (docs/M14.md §4, §5, §8): the ways in, the
// arguments `archive.create`, `archive.convert` and `archive.protect` take for them, and the
// checks and warnings the dialogs show. Pure, so the tests see what the dialogs do.
import type { ArchiveCreateInput, ArchiveProtectInput, KeyInfo, SlotKindName, StrengthName, WayIn } from "../gen/commands";
import { listOf, t } from "./i18n";

/** A .bhive with ways in: "Who can open this" applies to it. */
export function encryptedBhive(info: { format: string; encryption: string } | undefined): boolean {
  return info?.format === "bhive" && info.encryption !== "none";
}

/** Someone the archive is encrypted to. */
export type Recipient =
  /** A public key pasted in: `age1…` or `age1pq1…`. */
  | { kind: "key"; text: string }
  /** A contact's key, or one of yours, from Settings → Keys, by name. */
  | { kind: "contact"; name: string; postQuantum: boolean; own: boolean }
  /** A certificate in the system's stores, by thumbprint. */
  | { kind: "certificate"; thumbprint: string; subject: string; warning?: string }
  /** A certificate file: `.cer`, `.crt`, `.der` or `.pem`. */
  | { kind: "certificate-file"; path: string };

export type ProtectionForm = {
  strength: StrengthName;
  recoveryKey: boolean;
  recipients: Recipient[];
  thisPc: boolean;
  thisPcPin: string;
  securityKey: boolean;
  windowsHello: boolean;
};

export const NO_PROTECTION: ProtectionForm = { strength: "standard", recoveryKey: false, recipients: [], thisPc: false, thisPcPin: "", securityKey: false, windowsHello: false };

/** What each kind of way in is called: `slot-<kind>` in app.ftl. */
export function slotName(kind: SlotKindName): string {
  return t(`slot-${kind}`);
}

/** What a way in is called, telling This PC from a certificate and Windows Hello from a
 * security key by whether it works only on this machine. */
export function wayKindName(w: Pick<WayIn, "kind" | "machine_bound">): string {
  if (w.machine_bound && w.kind === "security-key") return t("way-windows-hello");
  if (w.machine_bound && w.kind === "ec-p256") return t("way-this-pc");
  if (w.kind === "security-key") return t("way-security-key");
  if (w.kind === "ec-p256") return t("way-ec-p256");
  return slotName(w.kind);
}

/** Ways in a quantum computer couldn't open (docs/M14.md §1): passwords, recovery keys,
 * post-quantum keys and security keys. */
export function slotPostQuantum(kind: SlotKindName): boolean {
  return kind === "password" || kind === "recovery-key" || kind === "post-quantum-key" || kind === "security-key";
}

/** `age1pq1…` is post-quantum, `age1…` classic; anything else isn't a public key. */
export function publicKeyKind(text: string): "post-quantum" | "classic" | undefined {
  const t = text.trim().toLowerCase();
  if (t.startsWith("age1pq1")) return "post-quantum";
  if (t.startsWith("age1") && t.length > 8) return "classic";
  return undefined;
}

/** Keys an archive can be encrypted to: contacts' (their keys and certificates) and your own,
 * not signing keys, nor a certificate that only signs. */
export function encryptionKeys(keys: KeyInfo[]): KeyInfo[] {
  return keys.filter((k) => k.kind !== "signing" && !k.refused);
}

/** What the person typed into "Public key or contact": a key, a contact's name, or why neither. */
export function parseRecipient(text: string, keys: KeyInfo[]): Recipient | { error: string } {
  const typed = text.trim();
  if (!typed) return { error: t("recipient-empty") };
  if (/^AGE-SECRET-KEY-|^BZSIG-SECRET-KEY-/i.test(typed)) return { error: t("recipient-private-key") };
  if (/^bzsig1/i.test(typed)) return { error: t("recipient-signing-key") };
  const byText = encryptionKeys(keys).find((k) => k.public === typed);
  if (byText) return { kind: "contact", name: byText.name, postQuantum: byText.kind === "post-quantum", own: byText.own };
  if (publicKeyKind(typed)) return { kind: "key", text: typed };
  const byName = encryptionKeys(keys).find((k) => k.name.toLowerCase() === typed.toLowerCase());
  if (byName) return { kind: "contact", name: byName.name, postQuantum: byName.kind === "post-quantum", own: byName.own };
  return { error: t("recipient-unknown") };
}

/** Two recipients that are the same person's key. */
export function sameRecipient(a: Recipient, b: Recipient): boolean {
  if (a.kind !== b.kind) return false;
  switch (a.kind) {
    case "key":
      return a.text === (b as typeof a).text;
    case "contact":
      return a.name === (b as typeof a).name;
    case "certificate":
      return a.thumbprint === (b as typeof a).thumbprint;
    case "certificate-file":
      return a.path === (b as typeof a).path;
  }
}

/** How a recipient is shown in its chip. */
export function recipientLabel(r: Recipient): string {
  switch (r.kind) {
    case "key":
      return r.text.length > 28 ? `${r.text.slice(0, 16)}…${r.text.slice(-8)}` : r.text;
    case "contact":
      return r.own ? t("recipient-yours", { name: r.name }) : r.name;
    case "certificate":
      return r.subject;
    case "certificate-file": {
      const parts = r.path.split(/[\\/]/);
      return parts[parts.length - 1] || r.path;
    }
  }
}

function recipientPostQuantum(r: Recipient): boolean {
  if (r.kind === "key") return publicKeyKind(r.text) === "post-quantum";
  if (r.kind === "contact") return r.postQuantum;
  return false; // every certificate is classic
}

/** The `to` and `to_cert` arguments: keys and contacts' names, thumbprints and files. */
export function recipientArgs(recipients: Recipient[]): { to?: string[]; to_cert?: string[] } {
  const to = recipients.flatMap((r) => (r.kind === "key" ? [r.text] : r.kind === "contact" ? [r.name] : []));
  const certs = recipients.flatMap((r) => (r.kind === "certificate" ? [r.thumbprint] : r.kind === "certificate-file" ? [r.path] : []));
  return { ...(to.length > 0 ? { to } : {}), ...(certs.length > 0 ? { to_cert: certs } : {}) };
}

type ProtectionArgs = Pick<ArchiveCreateInput, "recovery_key" | "to" | "to_cert" | "this_pc" | "this_pc_pin" | "security_key" | "windows_hello" | "strength">;

/** The protection fields as `archive.create` and `archive.convert` take them, beside the
 * password (which goes in `password` or `new_password`). Only what is set. */
export function protectionArgs(p: ProtectionForm, password: string, windows = true): ProtectionArgs {
  return {
    ...(p.recoveryKey ? { recovery_key: true } : {}),
    ...recipientArgs(p.recipients),
    ...(windows && p.thisPc ? { this_pc: true } : {}),
    ...(windows && p.thisPc && p.thisPcPin ? { this_pc_pin: p.thisPcPin } : {}),
    ...(windows && p.securityKey ? { security_key: true } : {}),
    ...(windows && p.windowsHello ? { windows_hello: true } : {}),
    ...(password && p.strength !== "standard" ? { strength: p.strength } : {}),
  };
}

/** The same, as ways to add with `archive.protect`. */
export function addWaysArgs(p: ProtectionForm, password: string, windows = true): Omit<ArchiveProtectInput, "archive"> {
  const { strength, ...rest } = protectionArgs(p, password, windows);
  return { ...(password ? { add_password: password } : {}), ...rest, ...(strength ? { strength } : {}) };
}

/** A way in's fingerprint: of its public key or certificate, for a recipient. The public key
 * text or the certificate's subject beside it is a claim anyone who held the file key could
 * rewrite (docs/bhive.md §12.9); the fingerprint is what people compare. */
export function wayFingerprint(w: WayIn): string | undefined {
  return w.fingerprint || undefined;
}

/** The contact or key of yours a way in is to: by its fingerprint when there is one, else by
 * its public key. A certificate's subject alone never matches. */
export function contactFor(w: WayIn, keys: KeyInfo[]): KeyInfo | undefined {
  const fingerprint = wayFingerprint(w);
  if (fingerprint) return keys.find((k) => k.fingerprint === fingerprint);
  return w.recipient === undefined ? undefined : keys.find((k) => k.public === w.recipient);
}

/** A way in that is someone's key or certificate, not one of your own: what decision 12's
 * warning is about. This PC and security keys are yours, wherever they are. */
export function someoneElses(w: WayIn, keys: KeyInfo[]): boolean {
  if (w.kind === "password" || w.kind === "recovery-key" || w.kind === "security-key" || w.machine_bound) return false;
  return contactFor(w, keys)?.own !== true;
}

export type ProtectionCheck = {
  /** How many ways in the form adds. */
  ways: number;
  /** Why it can't go ahead: This PC alone (docs/M14.md decision 11). */
  problem?: string;
  /** Things to know that don't stop it. */
  warnings: string[];
  /** Whether it resists quantum computers, once there is a way in. */
  quantum?: string;
  postQuantum?: boolean;
};

/** What the dialogs say about the ways in chosen. `existing` are the archive's ways when adding,
 * and `keys` yours and your contacts', to tell which of them are someone else's. */
export function checkProtection(p: ProtectionForm, password: string, windows = true, existing: WayIn[] = [], keys: KeyInfo[] = []): ProtectionCheck {
  const thisPc = windows && p.thisPc;
  const securityKey = windows && p.securityKey;
  const hello = windows && p.windowsHello;
  const ways = (password ? 1 : 0) + (p.recoveryKey ? 1 : 0) + p.recipients.length + (thisPc ? 1 : 0) + (securityKey ? 1 : 0) + (hello ? 1 : 0);
  const warnings: string[] = [];
  // A security key goes with its holder; This PC and Windows Hello stay on this machine.
  const portable = password !== "" || p.recoveryKey || p.recipients.length > 0 || securityKey || existing.some((w) => !w.machine_bound);
  let problem: string | undefined;
  if ((thisPc || hello) && !portable) problem = t(thisPc && hello ? "protection-only-here-both" : thisPc ? "protection-only-here-this-pc" : "protection-only-here-hello");
  // Decision 12, either way round: a password added beside someone else's key, new or already
  // there, or someone else's key added beside a password.
  const newOthers = p.recipients.some((r) => !(r.kind === "contact" && r.own));
  const oldOthers = existing.some((w) => someoneElses(w, keys));
  const oldPassword = existing.some((w) => w.kind === "password");
  if ((password !== "" && (newOthers || oldOthers)) || (newOthers && oldPassword)) warnings.push(t("protection-others-could-forge"));
  // A certificate's warning comes from the system, in its own words.
  for (const r of p.recipients) if (r.kind === "certificate" && r.warning) warnings.push(t("protection-certificate-warning", { subject: r.subject, warning: r.warning }));
  if (ways + existing.length === 0) return { ways, problem, warnings };
  const classic = [
    ...p.recipients.filter((r) => !recipientPostQuantum(r)).map(recipientLabel),
    ...(thisPc ? [t("way-this-pc")] : []),
    ...existing.filter((w) => !w.post_quantum).map((w) => w.label ?? wayKindName(w)),
  ];
  const postQuantum = classic.length === 0;
  const quantum = postQuantum ? t("protection-quantum-resists") : t("protection-quantum-classic", { count: classic.length, names: listOf(classic) });
  return { ways, problem, warnings, quantum, postQuantum };
}

/** A recovery key's 48 digits, in their 8 groups of 6 (docs/bhive.md §12.5): any separators,
 * and as much as has been typed. */
export function formatRecoveryKey(input: string): string {
  const digits = input.replace(/\D/g, "").slice(0, 48);
  return (digits.match(/.{1,6}/g) ?? []).join("-");
}

/** Why a typed recovery key can't be right, or undefined: 48 digits, each group of 6 a multiple
 * of 11 below 720,896, so a typo shows before anything is tried. */
export function recoveryKeyProblem(input: string): string | undefined {
  const digits = input.replace(/\D/g, "");
  if (digits.length !== 48) return t("recovery-key-length", { count: digits.length });
  const groups = digits.match(/.{6}/g) ?? [];
  const bad = groups.findIndex((g) => Number(g) % 11 !== 0 || Number(g) >= 720896);
  return bad >= 0 ? t("recovery-key-typo", { group: bad + 1, digits: groups[bad] }) : undefined;
}
