// The Unlock panel (docs/M14.md §8): an encrypted .bhive that none of your own keys opened asks
// for a way in. It lists the archive's ways in, a password and a recovery key to type, and a
// button for each key or device this machine has. BeeZip never touches a device (a PIN dialog,
// a touch, Windows Hello) unless the person chose it here. A This PC key with a PIN gets a PIN
// field of its own instead: BeeZip asks for that PIN itself, never through Windows' dialog
// (docs/M14.md §4).
import { Eye, EyeOff, KeyRound, LockKeyhole } from "lucide-react";
import { useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input } from "../../components/ui/input";
import type { PromptReply, SlotKindName, UnlockWay } from "../../gen/commands";
import { t, useT } from "../../lib/i18n";
import { formatRecoveryKey, recoveryKeyProblem, slotName } from "../../lib/protection";

/** What the button for a key or device here says. */
export function wayButton(kind: SlotKindName): string {
  switch (kind) {
    case "security-key":
      return t("unlock-use-security-key");
    case "ec-p256":
      return t("unlock-use-this-pc");
    case "rsa-certificate":
    case "ec-p384":
      return t("unlock-use-certificate");
    case "public-key":
    case "post-quantum-key":
      return t("unlock-use-key");
    default:
      return t(`unlock-use-${kind}`);
  }
}

/** What may follow choosing a key or device. */
function wayNote(kind: SlotKindName): string | undefined {
  if (kind === "security-key") return t("unlock-note-security-key");
  if (kind === "ec-p256" || kind === "ec-p384" || kind === "rsa-certificate") return t("unlock-note-pin");
  return undefined;
}

/** A This PC key whose PIN BeeZip asks for: a PIN field and its own Unlock button. */
function PinWay({ slot, autoFocus, onUnlock }: { slot: number; autoFocus: boolean; onUnlock: (pin: string) => void }) {
  const t = useT();
  const [pin, setPin] = useState("");
  return (
    <form
      className="flex flex-col gap-1"
      onSubmit={(e) => {
        e.preventDefault();
        if (pin) onUnlock(pin);
      }}
    >
      <div className="flex items-center gap-2">
        <Input
          id={`unlock-pin-${slot}`}
          aria-label={t("protection-pin")}
          placeholder={t("protection-pin")}
          className="w-48"
          type="password"
          autoComplete="off"
          autoFocus={autoFocus}
          value={pin}
          onChange={(e) => setPin(e.target.value)}
        />
        <Button type="submit" disabled={!pin}>
          <LockKeyhole /> {t("unlock-with-this-pc")}
        </Button>
      </div>
      <p className="text-[12px] text-muted">{t("unlock-pin-warning")}</p>
    </form>
  );
}

export function UnlockPrompt({
  ways,
  attempt,
  failed,
  title,
  onReply,
  kept = true,
}: {
  ways: UnlockWay[];
  /** 0 the first time; more after a way in that didn't open it. */
  attempt: number;
  /** Why the way in last chosen didn't open it: a wrong PIN, a TPM that Windows is blocking. */
  failed?: string;
  title: string;
  onReply: (reply: PromptReply) => void;
  /** The archive stays unlocked for its tab, whichever way in opens it; a job window has no
   * tab. */
  kept?: boolean;
}) {
  const t = useT();
  const passwords = ways.some((w) => w.kind === "password");
  const recovery = ways.some((w) => w.kind === "recovery-key");
  const devices = ways.filter((w) => w.here && w.kind !== "password" && w.kind !== "recovery-key");
  const elsewhere = ways.filter((w) => !w.here && w.kind !== "password" && w.kind !== "recovery-key");
  const [password, setPassword] = useState("");
  const [visible, setVisible] = useState(false);
  const [key, setKey] = useState("");
  const keyProblem = key ? recoveryKeyProblem(key) : undefined;
  const reply = (answer: Extract<PromptReply, { kind: "Unlock" }>["answer"]) => onReply({ kind: "Unlock", answer });
  const unlock = () => {
    if (password) reply({ way: "password", password });
    else if (key && !keyProblem) reply({ way: "recovery-key", key: formatRecoveryKey(key) });
  };
  const canUnlock = password.length > 0 || (key.length > 0 && !keyProblem);

  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => onReply({ kind: "Cancel" })}
      title={t("unlock")}
      description={t("unlock-description", { title })}
      className="w-[38rem]"
      footer={
        <>
          <Button onClick={() => onReply({ kind: "Cancel" })}>{t("dialog-cancel")}</Button>
          {(passwords || recovery) && (
            <Button variant="primary" onClick={unlock} disabled={!canUnlock}>
              <KeyRound /> {t("unlock")}
            </Button>
          )}
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        {attempt > 0 && (
          <p role="alert" className="text-danger">
            {failed ? t("unlock-failed-because", { reason: failed }) : t("unlock-failed")}
          </p>
        )}
        {passwords && (
          <form
            onSubmit={(e) => {
              e.preventDefault();
              if (password) unlock();
            }}
          >
            <Field label={t("slot-password")} htmlFor="unlock-password">
              <div className="flex items-center gap-2">
                <Input
                  id="unlock-password"
                  autoFocus
                  className="flex-1"
                  type={visible ? "text" : "password"}
                  value={password}
                  onChange={(e) => {
                    setPassword(e.target.value);
                    if (e.target.value) setKey("");
                  }}
                />
                <Button size="icon" onClick={() => setVisible(!visible)} aria-label={t(visible ? "password-hide" : "password-show")}>
                  {visible ? <EyeOff /> : <Eye />}
                </Button>
              </div>
            </Field>
          </form>
        )}
        {recovery && (
          <form
            onSubmit={(e) => {
              e.preventDefault();
              if (key && !keyProblem) unlock();
            }}
          >
            <Field label={t("slot-recovery-key")} htmlFor="unlock-recovery" hint={keyProblem ? undefined : t("unlock-recovery-key-hint")}>
              <Input
                id="unlock-recovery"
                className="font-mono"
                inputMode="numeric"
                autoComplete="off"
                spellCheck={false}
                placeholder="000000-000000-000000-000000-000000-000000-000000-000000"
                value={key}
                onChange={(e) => {
                  setKey(formatRecoveryKey(e.target.value));
                  if (e.target.value) setPassword("");
                }}
              />
              {keyProblem && key.replace(/\D/g, "").length >= 6 && <p className="text-[12px] text-danger">{keyProblem}</p>}
            </Field>
          </form>
        )}
        {devices.length > 0 && (
          <Field label={t("unlock-here")}>
            <ul className="flex flex-col gap-1.5">
              {devices.map((w) =>
                w.needs_pin ? (
                  <li key={w.slot}>
                    <PinWay
                      slot={w.slot}
                      autoFocus={!passwords && !recovery && w === devices.find((d) => d.needs_pin)}
                      onUnlock={(pin) => reply({ way: "slot", slot: w.slot, pin })}
                    />
                  </li>
                ) : (
                  <li key={w.slot} className="flex items-center gap-3">
                    <Button onClick={() => reply({ way: "slot", slot: w.slot })}>
                      <LockKeyhole /> {wayButton(w.kind)}
                    </Button>
                    <span className="text-[12px] text-muted">{wayNote(w.kind)}</span>
                  </li>
                ),
              )}
            </ul>
          </Field>
        )}
        {elsewhere.length > 0 && (
          <Field label={t("unlock-elsewhere")}>
            <ul className="pt-1.5 text-[12px] text-muted" aria-label={t("unlock-elsewhere")}>
              {elsewhere.map((w) => (
                <li key={w.slot}>{t("unlock-not-here", { way: slotName(w.kind) })}</li>
              ))}
            </ul>
          </Field>
        )}
        <p className="text-[12px] text-muted">{t(kept ? "unlock-kept" : "unlock-this-job")}</p>
      </div>
    </Dialog>
  );
}
