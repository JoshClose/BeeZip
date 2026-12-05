// Password, unlock and overwrite prompts (docs/M3.md §5.3, docs/M14.md §8): modal, one at a
// time, queued when several jobs ask. Each answer goes back through `cmd_respond`.
import { Eye, EyeOff, KeyRound } from "lucide-react";
import { useMemo, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Input } from "../../components/ui/input";
import type { OverwriteChoice, PromptReply } from "../../gen/commands";
import { baseName } from "../../lib/format";
import { useT } from "../../lib/i18n";
import { forTab, nextPrompt, orderedJobs, useJobs } from "../../lib/jobs";
import { UnlockPrompt } from "../protection/UnlockPrompt";

export function PasswordPrompt({
  entry,
  title,
  onReply,
  kept = true,
}: {
  entry: string | null;
  title: string;
  onReply: (reply: PromptReply) => void;
  /** The archive stays unlocked for its tab. A job window has no tab, so it doesn't. */
  kept?: boolean;
}) {
  const t = useT();
  const [password, setPassword] = useState("");
  const [visible, setVisible] = useState(false);
  const submit = () => onReply({ kind: "Password", password });
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => onReply({ kind: "Cancel" })}
      title={t("password-needed")}
      description={entry ? t("password-entry-encrypted", { title, name: baseName(entry) }) : t("unlock-description", { title })}
      footer={
        <>
          <Button onClick={() => onReply({ kind: "Cancel" })}>{t("dialog-cancel")}</Button>
          <Button variant="primary" onClick={submit} disabled={password.length === 0}>
            <KeyRound /> {t("unlock")}
          </Button>
        </>
      }
    >
      <form
        className="flex items-center gap-2 pb-2"
        onSubmit={(e) => {
          e.preventDefault();
          if (password) submit();
        }}
      >
        <Input
          autoFocus
          aria-label={t("slot-password")}
          type={visible ? "text" : "password"}
          value={password}
          onChange={(e) => setPassword(e.target.value)}
          className="flex-1"
        />
        <Button size="icon" onClick={() => setVisible(!visible)} aria-label={t(visible ? "password-hide" : "password-show")}>
          {visible ? <EyeOff /> : <Eye />}
        </Button>
      </form>
      <p className="pb-1 text-[12px] text-muted">{t(kept ? "unlock-kept" : "password-this-job")}</p>
    </Dialog>
  );
}

/** The answers, each labelled `overwrite-<choice>` in app.ftl. */
const CHOICES: OverwriteChoice[] = ["Replace", "ReplaceAll", "Skip", "SkipAll", "Rename"];

export function OverwritePrompt({
  path,
  archive,
  title,
  onReply,
}: {
  path: string;
  /** Set when adding to an archive: `path` is an entry in it (docs/M5.md §7.1). */
  archive?: string;
  title: string;
  onReply: (reply: PromptReply) => void;
}) {
  const t = useT();
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => onReply({ kind: "Cancel" })}
      title={archive ? t("overwrite-already-in", { name: baseName(path), archive: baseName(archive) }) : t("overwrite-exists")}
      description={title}
      className="w-[38rem]"
      footer={
        <>
          <Button onClick={() => onReply({ kind: "Cancel" })}>{t("dialog-cancel")}</Button>
          <span className="flex-1" />
          {CHOICES.map((choice) => (
            <Button key={choice} variant={choice === "Replace" ? "primary" : "default"} onClick={() => onReply({ kind: "Overwrite", choice })}>
              {t(`overwrite-${choice}`)}
            </Button>
          ))}
        </>
      }
    >
      <p className="selectable pb-2 break-all">{path}</p>
      <p className="pb-1 text-[12px] text-muted">{t(archive ? "overwrite-adding-hint" : "overwrite-extracting-hint")}</p>
    </Dialog>
  );
}

/** The prompt in front, if any job is asking. */
export function Prompts() {
  const jobs = useJobs((s) => s.jobs);
  const order = useJobs((s) => s.order);
  const answer = useJobs((s) => s.answer);
  const next = useMemo(() => nextPrompt(orderedJobs({ jobs, order })), [jobs, order]);
  if (!next) return null;
  const { job, pending } = next;
  const reply = (r: PromptReply) => void answer(job.id, pending.id, r);
  const key = `${job.id}-${pending.id}`;
  // A tab keeps what's typed until it closes, as Rust keeps what unlocks its archive; a job
  // window's step only for its own run, and a job of no tab not at all.
  const kept = forTab(job.tab);
  if (pending.prompt.kind === "Unlock")
    return (
      <UnlockPrompt
        key={key}
        ways={pending.prompt.ways}
        attempt={pending.prompt.attempt}
        failed={pending.prompt.failed}
        title={job.title}
        onReply={reply}
        kept={kept}
      />
    );
  return pending.prompt.kind === "Password" ? (
    <PasswordPrompt key={key} entry={pending.prompt.entry} title={job.title} onReply={reply} kept={kept} />
  ) : (
    <OverwritePrompt key={key} path={pending.prompt.path} archive={pending.prompt.archive} title={job.title} onReply={reply} />
  );
}
