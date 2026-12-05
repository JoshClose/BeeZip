// A .bhive's signatures in the archive window (docs/M14.md §11): the line at its top, and the
// details behind it, with "Add to contacts" for a signer BeeZip doesn't know. Sign is in
// SignDialog.tsx.
import { BadgeCheck, ShieldAlert, ShieldX, UserPlus } from "lucide-react";
import { useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Input } from "../../components/ui/input";
import { type Tab, useArchives } from "../../lib/archives";
import { formatDateTime } from "../../lib/format";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { useKeyring } from "../../lib/keyring";
import { algorithmName, contactKey, type Signature, signaturesOf, signerPhrase, suggestedName, summarize, unknownSubject } from "../../lib/signatures";
import { toastError, toastInfo } from "../../lib/toasts";

/** What a signature's status is called: `signature-status-<status>` in app.ftl. */
function statusText(status: Signature["status"]): string {
  return t(`signature-status-${status}`);
}

/** The time a signer claims, as the person reads dates. */
function claimed(seconds: number): string {
  return formatDateTime(new Date(seconds * 1000));
}

/** "Add to contacts": the signer's `bzsig1…` key or certificate, under a name, with `keys.import`. */
function AddContact({ sig, tab }: { sig: Signature; tab: Tab }) {
  const t = useT();
  const [name, setName] = useState(suggestedName(sig));
  const [busy, setBusy] = useState(false);
  const text = contactKey(sig);
  if (!text) return null;
  const add = async () => {
    setBusy(true);
    try {
      await useJobs.getState().track("keys.import", { name: name.trim(), text }, { title: t("job-adding-contact", { name: name.trim() }) });
      await useKeyring.getState().load(true);
      // Read again, so the signature shows as a contact's.
      useArchives.getState().update(tab.id, { info: undefined });
      toastInfo(t("contact-added", { name: name.trim() }), t("contact-added-body"));
    } catch (e) {
      toastError(e, t("contact-adding"));
    } finally {
      setBusy(false);
    }
  };
  return (
    <form
      className="flex items-center gap-2"
      onSubmit={(e) => {
        e.preventDefault();
        if (name.trim()) void add();
      }}
    >
      <Input aria-label={t("contact-name")} placeholder={t("contact-name-placeholder")} value={name} onChange={(e) => setName(e.target.value)} className="w-56" />
      <Button size="sm" type="submit" disabled={!name.trim() || busy}>
        <UserPlus /> {t("contact-add")}
      </Button>
    </form>
  );
}

/** What to compare with an unknown signer before adding them: a certificate's own fingerprint,
 * which its owner can read out and the contact will show, whatever chain the signature carries. */
function checkWith(s: Signature): string {
  if (s.certificate_fingerprint) return t("signature-check-certificate", { fingerprint: s.certificate_fingerprint });
  return t("signature-check-fingerprint");
}

function Row({ label, children }: { label: string; children: React.ReactNode }) {
  return (
    <div className="grid grid-cols-[8rem_1fr] gap-3 py-0.5">
      <dt className="text-muted">{label}</dt>
      <dd className="selectable min-w-0 break-words">{children}</dd>
    </div>
  );
}

/** Every signature, in full. */
export function SignatureDetails({ tab, sigs, onClose }: { tab: Tab; sigs: Signature[]; onClose: () => void }) {
  const t = useT();
  return (
    <Dialog open onClose={onClose} title={t("signatures-title", { name: tab.name })} className="w-[40rem]" footer={<Button onClick={onClose}>{t("dialog-close")}</Button>}>
      <ul className="flex flex-col gap-3 pb-2">
        {sigs.map((s, i) => (
          <li key={i} className="rounded-[5px] border border-rule px-3 py-2">
            <dl className="text-[13px]">
              <Row label={t("signature-signed-by")}>{s.status === "valid" ? signerPhrase(s) : s.signer}</Row>
              {s.status === "valid" && unknownSubject(s) && <Row label={t("signature-certificate-for")}>{t("signature-as-certificate-says", { subject: unknownSubject(s) })}</Row>}
              <Row label={t("signature-status")}>
                <span className={s.status === "changed" ? "text-danger" : undefined}>{statusText(s.status)}</span>
              </Row>
              {s.status === "valid" && s.trust === "unknown" && <Row label={t("signature-known")}>{t("signature-not-known")}</Row>}
              <Row label={t("signature-fingerprint")}>
                <span className="font-mono">{s.fingerprint}</span>
              </Row>
              {s.certificate_fingerprint && (
                <Row label={t("signature-certificate-fingerprint")}>
                  <span className="font-mono">{s.certificate_fingerprint}</span>
                </Row>
              )}
              {s.issuer && <Row label={t("signature-issued-by")}>{s.issuer}</Row>}
              <Row label={t("signature-algorithm")}>{s.post_quantum ? t("signature-algorithm-post-quantum", { name: algorithmName(s.algorithm) }) : algorithmName(s.algorithm)}</Row>
              {s.claimed_time !== undefined && <Row label={t("signature-signed-at")}>{t("signature-claimed", { time: claimed(s.claimed_time) })}</Row>}
              {s.note && <Row label={t("signature-note")}>{s.note}</Row>}
            </dl>
            {s.status === "valid" && s.trust === "unknown" && contactKey(s) && (
              <div className="pt-2">
                <p className="pb-1.5 text-[12px] text-muted">{checkWith(s)}</p>
                <AddContact sig={s} tab={tab} />
              </div>
            )}
            {s.status === "valid" && s.trust === "unknown" && !contactKey(s) && s.issuer && (
              <p className="pt-2 text-[12px] text-muted">{s.note ? t("signature-cant-add", { note: s.note }) : t("signature-untrusted")}</p>
            )}
          </li>
        ))}
      </ul>
    </Dialog>
  );
}

/** The line at the top of the archive window, for a signed archive. */
export function SignatureLine({ tab }: { tab: Tab }) {
  const t = useT();
  const [details, setDetails] = useState(false);
  const sigs = signaturesOf(tab.info);
  const summary = summarize(sigs);
  if (!summary) return null;
  const Icon = summary.tone === "good" ? BadgeCheck : summary.tone === "bad" ? ShieldX : ShieldAlert;
  const color = summary.tone === "bad" ? "text-danger" : "text-ink";
  const unknown = sigs.find((s) => s.status === "valid" && s.trust === "unknown");
  // A certificate's subject says whose it claims to be; a key has only its fingerprint.
  const subject = unknown && unknownSubject(unknown);
  return (
    <div role="status" aria-label={t("signature")} className={`flex h-8 shrink-0 items-center gap-2 border-b border-rule px-3 text-[12px] ${color}`}>
      <Icon className={`size-4 shrink-0 ${summary.tone === "good" ? "text-amber" : ""}`} />
      <span className={`min-w-0 truncate ${summary.tone === "bad" ? "font-semibold" : ""}`}>{summary.text}</span>
      {unknown && (subject ? <span className="min-w-0 shrink truncate text-muted">{t("signature-line-certificate-for", { subject })}</span> : <span className="shrink-0 font-mono text-muted">{unknown.fingerprint}</span>)}
      <Button size="sm" variant="ghost" className="ml-auto" onClick={() => setDetails(true)}>
        {t("signature-details")}
      </Button>
      {details && <SignatureDetails tab={tab} sigs={sigs} onClose={() => setDetails(false)} />}
    </div>
  );
}
