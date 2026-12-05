// "Who can open this" for an encrypted .bhive (docs/M14.md §3, §8): its ways in, from
// `archive.protection`, with ways to add or remove and "New key" through `archive.protect`.
// Nothing is recompressed. New key rebuilds only the recipients the person confirms, and shows
// each one's key or certificate first, since the archive's descriptions of them are claims.
import { ask } from "@tauri-apps/plugin-dialog";
import { KeyRound, LockKeyhole, Plus, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import { Checkbox } from "../../components/ui/checkbox";
import { Dialog } from "../../components/ui/dialog";
import type { ArchiveProtectInput, ArchiveProtectionOutput, KeyInfo, WayIn } from "../../gen/commands";
import { keptWayIn, type Tab, useArchives } from "../../lib/archives";
import { showError } from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { useKeys } from "../../lib/keyring";
import { addWaysArgs, checkProtection, contactFor, NO_PROTECTION, type ProtectionForm, wayFingerprint, wayKindName } from "../../lib/protection";
import { startup } from "../../lib/startup";
import { NewPasswordField, ProtectionFields } from "./ProtectionFields";
import { showRecoveryKey } from "./RecoveryKey";

/** A way in, by what it is and what the writer called it. */
export function wayTitle(w: WayIn): string {
  const kind = wayKindName(w);
  return w.label && w.label !== kind ? t("way-title", { kind, label: w.label }) : kind;
}

/** Ways in that New key rebuilds from the archive's own description of them: someone's key or
 * certificate, which the person confirms first (docs/bhive.md §12.9). */
export function recipientWays(ways: WayIn[]): WayIn[] {
  return ways.filter((w) => w.recipient !== undefined && w.kind !== "password" && w.kind !== "recovery-key" && !w.machine_bound && w.kind !== "security-key");
}

export { contactFor };

/** A way in that is a certificate's: what the archive says of it is only the subject. */
export function certificateWay(w: WayIn): boolean {
  return (w.kind === "rsa-certificate" || w.kind === "ec-p256" || w.kind === "ec-p384") && !w.machine_bound;
}

/** Whether removing these leaves a way in that works on another machine (decision 11). */
export function leavesPortable(ways: WayIn[], removing: number[]): boolean {
  return ways.some((w) => !removing.includes(w.slot) && !w.machine_bound);
}

/** What New key sends beside `new_key`: the slots to drop, the recipients the person confirmed
 * that aren't contacts or your keys, and the password the one password slot is rebuilt with. */
export type NewKeyChoice = { remove: number[]; confirm: number[]; password: string };

/** The New key confirmation: each recipient's key or certificate, ticked when it's a contact,
 * and the password again, since the old one can't be read back: the new key has one. */
function NewKeyDialog({ ways, keys, onCancel, onConfirm }: { ways: WayIn[]; keys: KeyInfo[]; onCancel: () => void; onConfirm: (choice: NewKeyChoice) => void }) {
  const t = useT();
  const recipients = recipientWays(ways);
  const [keep, setKeep] = useState<number[]>(() => recipients.filter((w) => contactFor(w, keys)).map((w) => w.slot));
  const [password, setPassword] = useState("");
  const passwords = ways.filter((w) => w.kind === "password");
  const drop = [...recipients.filter((w) => !keep.includes(w.slot)), ...(password ? [] : passwords)].map((w) => w.slot).sort((a, b) => a - b);
  const confirm = recipients.filter((w) => keep.includes(w.slot) && !contactFor(w, keys)).map((w) => w.slot);
  const others = ways.filter((w) => !recipients.includes(w));
  return (
    <Dialog
      open
      onClose={onCancel}
      title={t("new-key-title")}
      description={t("new-key-description")}
      className="w-[42rem]"
      footer={
        <>
          <Button onClick={onCancel}>{t("dialog-cancel")}</Button>
          <Button variant="primary" disabled={!leavesPortable(ways, drop)} onClick={() => onConfirm({ remove: drop, confirm, password })}>
            <KeyRound /> {t("new-key-title")}
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        {recipients.length > 0 && (
          <div>
            <p className="pb-1.5">{t("new-key-recipients")}</p>
            <ul className="flex flex-col gap-2" aria-label={t("new-key-recipients-list")}>
              {recipients.map((w) => {
                const contact = contactFor(w, keys);
                const fingerprint = wayFingerprint(w) ?? contact?.fingerprint;
                return (
                  <li key={w.slot} className="rounded-[5px] border border-rule px-3 py-2">
                    <Checkbox
                      checked={keep.includes(w.slot)}
                      onChange={(on) => setKeep((k) => (on ? [...k, w.slot] : k.filter((s) => s !== w.slot)))}
                      label={contact ? t(contact.own ? "new-key-recipient-own" : "new-key-recipient-contact", { way: wayTitle(w), name: contact.name }) : wayTitle(w)}
                    />
                    {fingerprint && <p className="selectable pt-1 pl-6 font-mono text-[12px]">{fingerprint}</p>}
                    <p className="selectable pt-1 pl-6 font-mono text-[11px] break-all text-muted">{w.recipient}</p>
                    {certificateWay(w) && !fingerprint && (
                      <p className="pt-1 pl-6 text-[12px] text-muted">{t("new-key-certificate")}</p>
                    )}
                  </li>
                );
              })}
            </ul>
          </div>
        )}
        {passwords.length > 0 && (
          <NewPasswordField
            id="new-key-password"
            value={password}
            onChange={setPassword}
            hint={t("new-key-password-hint", { count: passwords.length })}
          />
        )}
        <ul className="flex flex-col gap-0.5 text-[12px] text-muted">
          {others.some((w) => w.kind === "recovery-key") && <li>{t("new-key-recovery-key")}</li>}
          {others.some((w) => w.kind === "security-key" && !w.machine_bound) && <li>{t("new-key-security-key")}</li>}
          {others.some((w) => w.kind === "security-key" && w.machine_bound) && <li>{t("new-key-windows-hello")}</li>}
          {others.some((w) => w.machine_bound && w.kind !== "security-key") && <li>{t("new-key-this-pc")}</li>}
        </ul>
        {!leavesPortable(ways, drop) && (
          <p role="alert" className="text-[12px] text-danger">
            {t("new-key-keep-portable")}
          </p>
        )}
      </div>
    </Dialog>
  );
}

export function WhoCanOpenDialog({ tab, onClose }: { tab: Tab; onClose: () => void }) {
  const t = useT();
  const { keys = [] } = useKeys();
  const windows = startup().platform === "windows";
  // archive.info reports the ways in of an encrypted .bhive it opened: no second read.
  const [state, setState] = useState<ArchiveProtectionOutput | undefined>(() => tab.info?.protection);
  const [error, setError] = useState<string>();
  const [busy, setBusy] = useState(false);
  const [adding, setAdding] = useState(false);
  const [newKey, setNewKey] = useState(false);
  const [password, setPassword] = useState("");
  const [form, setForm] = useState<ProtectionForm>(NO_PROTECTION);

  // Read once for the archive, not on every change to its tab: a way in typed into this read's
  // own prompt is kept on the tab, and reading again would ask again.
  useEffect(() => {
    if (state) return;
    let live = true;
    useJobs
      .getState()
      .track("archive.protection", { archive: tab.path, ...keptWayIn(tab) }, { title: t("job-reading-who-can-open", { name: tab.name }), quiet: true, tab: tab.id })
      .then(
        (out) => live && setState(out),
        (e) => live && setError(showError(e)),
      );
    return () => {
      live = false;
    };
  }, [tab.id, tab.path]);

  const protect = async (args: Omit<ArchiveProtectInput, "archive" | "password">, title: string) => {
    setBusy(true);
    setError(undefined);
    try {
      const out = await useJobs.getState().track("archive.protect", { archive: tab.path, ...args, ...keptWayIn(tab) }, { title, tab: tab.id });
      const now = { encrypted: true, ways: out.ways, post_quantum: out.post_quantum };
      setState(now);
      const info = useArchives.getState().tabs.find((x) => x.id === tab.id)?.info;
      if (info) useArchives.getState().update(tab.id, { info: { ...info, protection: now } });
      showRecoveryKey(tab.path, out);
      return true;
    } catch (e) {
      setError(showError(e));
      return false;
    } finally {
      setBusy(false);
    }
  };

  const ways = state?.ways ?? [];
  const check = checkProtection(form, password, windows, ways, keys);
  const remove = async (w: WayIn) => {
    const sure = await ask(`${t("who-remove-question", { way: wayTitle(w), name: tab.name })}\n\n${t("who-remove-body")}`, {
      title: "BeeZip",
      kind: "warning",
      okLabel: t("remove"),
      cancelLabel: t("dialog-cancel"),
    });
    if (sure) await protect({ remove: [w.slot] }, t("job-removing-way", { name: tab.name }));
  };
  const add = async () => {
    if (await protect(addWaysArgs(form, password, windows), t("job-adding-ways", { name: tab.name }))) {
      setAdding(false);
      setPassword("");
      setForm(NO_PROTECTION);
    }
  };

  return (
    <Dialog
      open
      onClose={onClose}
      title={t("who-title", { name: tab.name })}
      className="w-[44rem]"
      footer={
        <>
          <Button onClick={() => setNewKey(true)} disabled={!state || busy} title={t("who-new-key-hint")}>
            <KeyRound /> {t("who-new-key")}
          </Button>
          <span className="flex-1" />
          {adding ? (
            <>
              <Button onClick={() => setAdding(false)}>{t("dialog-cancel")}</Button>
              <Button variant="primary" disabled={busy || check.ways === 0 || !!check.problem} onClick={() => void add()}>
                <Plus /> {t("who-add-to-archive")}
              </Button>
            </>
          ) : (
            <>
              <Button onClick={() => setAdding(true)} disabled={!state || busy}>
                <Plus /> {t("who-add-way")}
              </Button>
              <Button variant="primary" onClick={onClose}>
                {t("dialog-done")}
              </Button>
            </>
          )}
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        {error && (
          <p role="alert" className="selectable text-danger">
            {error}
          </p>
        )}
        {!state && !error && <p className="text-muted">{t("who-reading")}</p>}
        {state && (
          <>
            <ul className="flex flex-col divide-y divide-rule rounded-[5px] border border-rule" aria-label={t("who-ways")}>
              {ways.map((w) => {
                const contact = contactFor(w, keys);
                const fingerprint = wayFingerprint(w);
                const last = !leavesPortable(ways, [w.slot]);
                return (
                  <li key={w.slot} className="flex items-start gap-3 px-3 py-2">
                    <LockKeyhole className="mt-0.5 size-4 shrink-0 text-muted" />
                    <div className="min-w-0 flex-1">
                      <p>
                        {wayTitle(w)}
                        {contact && <span className="text-muted"> {t(contact.own ? "who-your-key" : "who-contact", { name: contact.name })}</span>}
                      </p>
                      {w.recipient && (
                        <p className="selectable truncate font-mono text-[11px] text-muted" title={w.recipient}>
                          {w.recipient}
                        </p>
                      )}
                      {fingerprint && <p className="selectable font-mono text-[11px] text-muted">{fingerprint}</p>}
                      <p className="text-[12px] text-muted">
                        {w.machine_bound ? `${t("who-this-pc-only")} ` : ""}
                        {t(w.post_quantum ? "who-post-quantum" : "who-classic")}
                      </p>
                    </div>
                    <Button
                      size="sm"
                      variant="danger"
                      disabled={busy || last}
                      title={last ? t("who-last-stays") : undefined}
                      onClick={() => void remove(w)}
                      aria-label={t("inputs-remove", { name: wayTitle(w) })}
                    >
                      <Trash2 /> {t("remove")}
                    </Button>
                  </li>
                );
              })}
            </ul>
            <p className="text-[12px]">
              {t(state.post_quantum ? "who-resists-quantum" : "who-doesnt-resist-quantum")}
            </p>
            <p className="text-[12px] text-muted">{t("who-removing-note")}</p>
          </>
        )}
        {adding && (
          <div className="flex flex-col gap-3 border-t border-rule pt-3">
            <NewPasswordField
              id="add-way-password"
              label={t("who-add-password")}
              value={password}
              onChange={setPassword}
              hint={t("who-add-password-hint")}
              strength={form.strength}
              onStrength={(strength) => setForm({ ...form, strength })}
            />
            <ProtectionFields id="add-way" value={form} onChange={setForm} password={password} existing={ways} />
          </div>
        )}
      </div>
      {newKey && state && (
        <NewKeyDialog
          ways={ways}
          keys={keys}
          onCancel={() => setNewKey(false)}
          onConfirm={async ({ remove, confirm, password: again }) => {
            setNewKey(false);
            const args = { new_key: true, ...(again ? { add_password: again } : {}), ...(confirm.length > 0 ? { confirm } : {}), ...(remove.length > 0 ? { remove } : {}) };
            // The old password or recovery key kept for the tab no longer opens it; the new
            // password does.
            if (await protect(args, t("job-new-key", { name: tab.name }))) useArchives.getState().update(tab.id, { password: again || undefined });
          }}
        />
      )}
    </Dialog>
  );
}
