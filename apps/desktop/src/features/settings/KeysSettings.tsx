// Settings → Keys (docs/M14.md §6, §11): your keys (for opening archives and for signing them),
// your contacts' public keys and certificates, and the system's certificates. `keys.create`, `keys.import`,
// `keys.export` and `keys.delete` change them; the private keys stay sealed by the system.
import { ask, open as pickFile } from "@tauri-apps/plugin-dialog";
import { Copy, KeyRound, Plus, Trash2, Upload } from "lucide-react";
import { useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input, Select, Textarea } from "../../components/ui/input";
import type { CertificateInfo, KeyInfo, KeyKindName } from "../../gen/commands";
import { formatDate, showError } from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { useKeyring, useKeys } from "../../lib/keyring";
import { startup } from "../../lib/startup";
import { toastError, toastInfo } from "../../lib/toasts";
import { Section } from "./fields";

/** The kinds of key Make a key makes, each described by `key-kind-<id>` in app.ftl. */
export const KEY_KINDS: KeyKindName[] = ["post-quantum", "classic", "signing"];

/** A contact's certificate in a line: whose it says it is, who issued it, and until when. */
export function contactCertificate(k: KeyInfo, now = Date.now()): string {
  const who = k.subject ?? k.name;
  const text = k.issuer && k.issuer !== k.subject ? t("contact-certificate-issued", { who, issuer: k.issuer }) : t("contact-certificate-self", { who });
  if (k.not_after === undefined) return text;
  const day = formatDate(new Date(k.not_after * 1000));
  return t(k.not_after * 1000 < now ? "contact-certificate-expired" : "contact-certificate-until", { text, day });
}

/** Where this system keeps your private keys (decision 14). */
export function sealedBy(platform: string): string {
  return t(`keys-sealed-${platform === "windows" || platform === "macos" ? platform : "other"}`);
}

/** Copies `text`, and says so: `copied` is the toast's title. */
async function copyText(text: string, copied: string) {
  try {
    await navigator.clipboard.writeText(text);
    toastInfo(copied);
  } catch {
    toastInfo(t("job-no-clipboard"), t("keys-no-clipboard-body"));
  }
}

/** A key's private half, shown for a backup once the person has agreed. */
function BackupDialog({ name, text, onClose }: { name: string; text: string; onClose: () => void }) {
  const t = useT();
  return (
    <Dialog
      open
      onClose={onClose}
      title={t("keys-backup-title", { name })}
      description={t("keys-backup-description")}
      className="w-[40rem]"
      footer={
        <>
          <Button onClick={() => void copyText(text, t("keys-private-copied"))}>
            <Copy /> {t("recovery-key-copy")}
          </Button>
          <Button variant="primary" onClick={onClose}>
            {t("dialog-done")}
          </Button>
        </>
      }
    >
      <p data-testid="secret-key" className="selectable mb-2 max-h-40 overflow-auto rounded-[5px] border border-rule bg-paper px-3 py-2 font-mono text-[12px] break-all">
        {text}
      </p>
    </Dialog>
  );
}

function KeyRow({ k, onChanged }: { k: KeyInfo; onChanged: () => void }) {
  const t = useT();
  const [backup, setBackup] = useState<string>();
  const track = useJobs((s) => s.track);
  const exportKey = async (secret: boolean) => {
    try {
      const out = await track("keys.export", { name: k.name, ...(secret ? { secret: true } : {}) }, { title: t("job-exporting", { name: k.name }), quiet: true });
      if (secret) setBackup(out.text);
      else await copyText(out.text, t(k.kind === "certificate" ? "keys-certificate-copied" : "keys-public-copied", { name: k.name }));
    } catch (e) {
      toastError(e, t("job-exporting", { name: k.name }));
    }
  };
  const backUp = async () => {
    const question = t("keys-show-private-question", { name: k.name });
    const body = t("keys-show-private-body", { signing: k.kind === "signing" ? "yes" : "no" });
    const yes = await ask(`${question}\n\n${body}`, {
      title: "BeeZip",
      kind: "warning",
      okLabel: t("keys-show-it"),
      cancelLabel: t("dialog-cancel"),
    });
    if (yes) await exportKey(true);
  };
  const remove = async () => {
    const what = k.own ? (k.kind === "signing" ? t("keys-delete-own-signing") : t("keys-delete-own")) : t("keys-delete-contact");
    const question = t("keys-delete-question", { name: k.name });
    if (!(await ask(`${question}\n\n${what}`, { title: "BeeZip", kind: "warning", okLabel: t("browser-delete"), cancelLabel: t("dialog-cancel") }))) return;
    try {
      await track("keys.delete", { name: k.name }, { title: t("job-deleting", { name: k.name }) });
      onChanged();
    } catch (e) {
      toastError(e, t("job-deleting", { name: k.name }));
    }
  };
  return (
    <li className="flex items-start gap-3 px-3 py-2">
      <KeyRound className="mt-0.5 size-4 shrink-0 text-muted" />
      <div className="min-w-0 flex-1">
        <p className="font-semibold">{k.name}</p>
        <p className="text-[12px] text-muted">
          {k.created > 0 ? t("keys-kind-added", { kind: t(`key-kind-short-${k.kind}`), date: formatDate(new Date(k.created * 1000)) }) : t(`key-kind-short-${k.kind}`)}
        </p>
        {k.kind === "certificate" && <p className="text-[12px]">{contactCertificate(k)}</p>}
        {k.refused && <p className="text-[12px] text-muted">{t("keys-refused", { reason: k.refused })}</p>}
        <p className="selectable font-mono text-[12px]">{k.fingerprint}</p>
        {k.kind !== "certificate" && (
          <p className="selectable truncate font-mono text-[11px] text-muted" title={k.public}>
            {k.public}
          </p>
        )}
      </div>
      <div className="flex shrink-0 gap-1">
        <Button
          size="sm"
          onClick={() => void exportKey(false)}
          aria-label={t(k.kind === "certificate" ? "keys-copy-certificate" : "keys-copy-public", { name: k.name })}
          title={t(k.kind === "certificate" ? "keys-copy-certificate-hint" : "keys-copy-public-hint")}
        >
          <Copy /> {t("recovery-key-copy")}
        </Button>
        {k.own && (
          <Button size="sm" onClick={() => void backUp()} aria-label={t("keys-backup-title", { name: k.name })} title={t("keys-backup-hint")}>
            {t("keys-backup")}
          </Button>
        )}
        <Button size="sm" variant="danger" onClick={() => void remove()} aria-label={t("keys-delete-name", { name: k.name })}>
          <Trash2 />
        </Button>
      </div>
      {backup && <BackupDialog name={k.name} text={backup} onClose={() => setBackup(undefined)} />}
    </li>
  );
}

function KeyList({ keys, empty, label, onChanged }: { keys: KeyInfo[]; empty: string; label: string; onChanged: () => void }) {
  if (keys.length === 0) return <p className="text-[12px] text-muted">{empty}</p>;
  return (
    <ul className="flex flex-col divide-y divide-rule rounded-[5px] border border-rule" aria-label={label}>
      {keys.map((k) => (
        <KeyRow key={k.name} k={k} onChanged={onChanged} />
      ))}
    </ul>
  );
}

function MakeKey({ onChanged }: { onChanged: () => void }) {
  const t = useT();
  const [name, setName] = useState("");
  const [kind, setKind] = useState<KeyKindName>("post-quantum");
  const [error, setError] = useState<string>();
  const make = async () => {
    setError(undefined);
    try {
      const k = await useJobs.getState().track("keys.create", { name: name.trim(), ...(kind !== "post-quantum" ? { kind } : {}) }, { title: t("job-making", { name: name.trim() }) });
      setName("");
      onChanged();
      toastInfo(t("keys-ready", { name: k.name }), kind === "signing" ? t("keys-ready-signing") : t("keys-ready-share"));
    } catch (e) {
      setError(showError(e));
    }
  };
  return (
    <Field label={t("keys-make")} htmlFor="key-name">
      <form
        className="flex flex-wrap items-center gap-2"
        onSubmit={(e) => {
          e.preventDefault();
          if (name.trim()) void make();
        }}
      >
        <Input id="key-name" className="w-48" placeholder={t("keys-name-placeholder")} value={name} onChange={(e) => setName(e.target.value)} />
        <Select aria-label={t("keys-what-for")} value={kind} onChange={(e) => setKind(e.target.value as KeyKindName)}>
          {KEY_KINDS.map((k) => (
            <option key={k} value={k}>
              {t(`key-kind-${k}`)}
            </option>
          ))}
        </Select>
        <Button size="sm" type="submit" disabled={!name.trim()}>
          <Plus /> {t("keys-make-button")}
        </Button>
      </form>
      {error && (
        <p role="alert" className="selectable text-[12px] text-danger">
          {error}
        </p>
      )}
    </Field>
  );
}

function ImportKey({ onChanged }: { onChanged: () => void }) {
  const t = useT();
  const [name, setName] = useState("");
  const [text, setText] = useState("");
  const [file, setFile] = useState<string>();
  const [error, setError] = useState<string>();
  const ready = name.trim().length > 0 && (text.trim().length > 0 || file !== undefined);
  const choose = async () => {
    const picked = await pickFile({
      multiple: false,
      title: t("keys-add"),
      filters: [
        { name: t("filter-keys-certificates"), extensions: ["txt", "key", "age", "cer", "crt", "der", "pem"] },
        { name: t("filter-all-files"), extensions: ["*"] },
      ],
    });
    const path = Array.isArray(picked) ? picked[0] : picked;
    if (path) {
      setFile(path);
      setText("");
    }
  };
  const add = async () => {
    setError(undefined);
    try {
      const k = await useJobs.getState().track("keys.import", { name: name.trim(), ...(file ? { file } : { text: text.trim() }) }, { title: t("job-adding", { name: name.trim() }) });
      setName("");
      setText("");
      setFile(undefined);
      onChanged();
      toastInfo(k.own ? t("keys-one-of-yours", { name: k.name }) : t("contact-added", { name: k.name }));
    } catch (e) {
      setError(showError(e));
    }
  };
  return (
    <Field label={t("keys-add")} htmlFor="import-name" hint={t("keys-add-hint")}>
      <Input id="import-name" className="w-48" placeholder={t("keys-whose")} value={name} onChange={(e) => setName(e.target.value)} />
      {file ? (
        <p className="selectable flex items-center gap-2 text-[12px]">
          {file}
          <Button size="sm" variant="ghost" onClick={() => setFile(undefined)}>
            {t("keys-paste-instead")}
          </Button>
        </p>
      ) : (
        <Textarea aria-label={t("keys-key")} rows={2} className="font-mono text-[12px]" placeholder={t("keys-paste-placeholder")} value={text} onChange={(e) => setText(e.target.value)} />
      )}
      <div className="flex gap-2">
        <Button size="sm" onClick={() => void choose()}>
          <Upload /> {t("keys-from-file")}
        </Button>
        <Button size="sm" disabled={!ready} onClick={() => void add()}>
          <Plus /> {t("add")}
        </Button>
      </div>
      {error && (
        <p role="alert" className="selectable text-[12px] text-danger">
          {error}
        </p>
      )}
    </Field>
  );
}

/** What a certificate can do here, in a few words: "Can encrypt to; its private key is in the
 * TPM; expired". Where its key is reads `certificate-key-<home>` in app.ftl. */
export function certificateUse(c: CertificateInfo): string {
  const sign = c.can_sign && c.key !== undefined;
  const can = c.can_encrypt && sign ? "certificate-can-both" : c.can_encrypt ? "certificate-can-encrypt" : sign ? "certificate-can-sign" : "certificate-cant";
  const parts = [t(can), c.key ? t(`certificate-key-${c.key}`) : t("certificate-no-key")];
  if (!c.trusted) parts.push(t("certificate-untrusted"));
  if (c.not_after * 1000 < Date.now()) parts.push(t("certificate-expired"));
  return parts.join(t("list-clause-separator"));
}

function Certificates({ certificates, error }: { certificates: CertificateInfo[]; error?: string }) {
  const t = useT();
  const platform = startup().platform;
  if (error) return <p className="selectable text-[12px] text-danger">{t("certificates-list-failed", { error })}</p>;
  if (certificates.length === 0)
    return <p className="text-[12px] text-muted">{t(`certificates-none-${platform === "windows" || platform === "macos" ? platform : "other"}`)}</p>;
  return (
    <ul className="flex flex-col divide-y divide-rule rounded-[5px] border border-rule" aria-label={t("certificates-title")}>
      {certificates.map((c) => {
        const line = { issuer: c.issuer, algorithm: c.algorithm, date: formatDate(new Date(c.not_after * 1000)) };
        return (
          <li key={c.thumbprint} className="px-3 py-2">
            <p className="font-semibold">{c.subject}</p>
            <p className="text-[12px] text-muted">
              {c.store ? t("certificate-line-store", { ...line, store: t(c.store === "other-people" ? "certificate-store-other-people" : "certificate-store-personal") }) : t("certificate-line", line)}
            </p>
            <p className="text-[12px]">{t("sentence", { text: certificateUse(c) })}</p>
            {c.refused && <p className="text-[12px] text-muted">{t("certificate-cant-encrypt", { reason: c.refused })}</p>}
            <p className="selectable font-mono text-[11px] text-muted">{c.thumbprint}</p>
          </li>
        );
      })}
    </ul>
  );
}

export function KeysSettings() {
  const t = useT();
  const { keys = [], certificates = [], keysError, certificatesError } = useKeys();
  const reload = () => void useKeyring.getState().load(true);
  const yours = keys.filter((k) => k.own);
  const contacts = keys.filter((k) => !k.own);
  return (
    <>
      <Section title={t("keys-yours")} description={t("keys-yours-description", { sealed: sealedBy(startup().platform) })}>
        {keysError ? (
          <p className="selectable text-[12px] text-danger">{t("keys-list-failed", { error: keysError })}</p>
        ) : (
          <KeyList keys={yours} label={t("keys-yours")} empty={t("keys-none")} onChanged={reload} />
        )}
        <MakeKey onChanged={reload} />
      </Section>
      <Section title={t("keys-contacts")} description={t("keys-contacts-description")}>
        {!keysError && <KeyList keys={contacts} label={t("keys-contacts")} empty={t("keys-no-contacts")} onChanged={reload} />}
        <ImportKey onChanged={reload} />
      </Section>
      <Section title={t("certificates-title")} description={t("certificates-description")}>
        <Certificates certificates={certificates} error={certificatesError} />
      </Section>
    </>
  );
}
