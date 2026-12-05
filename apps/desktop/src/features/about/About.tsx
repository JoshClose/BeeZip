// About BeeZip: the version and "Check for updates", the formats, the licenses and the
// third-party notices, which Vite imports from the repository at build time.
import { useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import type { AppVersionOutput } from "../../gen/commands";
import { run } from "../../lib/engine";
import { useFormats } from "../../lib/formats";
import { listOf, t, useT } from "../../lib/i18n";
import { startup } from "../../lib/startup";
import { useUpdate } from "../../lib/updates";

function yes(v: boolean) {
  return v ? t("info-yes") : "";
}

// The notices are some 400 KB: a chunk of their own, loaded when the page opens (docs/M6.md §9.1).
// They stay in English, as their licenses are written.
function Notices() {
  const t = useT();
  const [text, setText] = useState<string>();
  const [failed, setFailed] = useState(false);
  useEffect(() => {
    import("../../../../../THIRD_PARTY_NOTICES.md?raw").then(
      (m) => setText(m.default),
      () => setFailed(true),
    );
  }, []);
  return (
    <pre className="selectable max-h-72 overflow-auto rounded-[5px] bg-sunken p-3 font-mono text-[11.5px] whitespace-pre-wrap">
      {failed ? t("about-notices-failed") : (text ?? t("about-loading"))}
    </pre>
  );
}

/** "Check for updates": asks GitHub now, whatever the setting and the day (docs/M6.md §8.2). The
 * Store copy says who updates it instead (docs/M12.md §3.3). */
function UpdateCheck() {
  const t = useT();
  const checked = useUpdate((s) => s.checked);
  const checking = useUpdate((s) => s.checking);
  const error = useUpdate((s) => s.error);
  const check = useUpdate((s) => s.check);
  const [asked, setAsked] = useState(false);
  let answer = "";
  if (checking) answer = t("about-checking");
  else if (asked && error) answer = error;
  else if (asked && checked?.status === "up_to_date") answer = t("about-up-to-date", { version: checked.version });
  else if (asked && checked?.status === "available")
    answer = t(checked.download_url ? "about-available-download" : "about-available-install", { version: checked.version });
  else if (asked && checked?.status === "off") answer = checked.reason;
  if (startup().store) return <p className="text-muted">{t("about-store")}</p>;
  return (
    <div className="flex items-center gap-3">
      <Button
        size="sm"
        disabled={checking}
        onClick={() => {
          setAsked(true);
          void check(true);
        }}
      >
        {t("about-check")}
      </Button>
      <span role="status" aria-label={t("about-update-check")} className="text-muted">
        {answer}
      </span>
    </div>
  );
}

export function About({ onClose }: { onClose: () => void }) {
  const t = useT();
  const [version, setVersion] = useState<AppVersionOutput>();
  const formats = useFormats();
  useEffect(() => {
    run("app.version", {}).then(setVersion, () => {});
  }, []);

  return (
    <Dialog open onClose={onClose} title={t("about-title")} className="w-[46rem]" footer={<Button onClick={onClose}>{t("dialog-close")}</Button>}>
      <div className="flex flex-col gap-4 pb-2">
        <p>
          {version
            ? version.commit
              ? t("about-version-commit", { version: version.version, platform: version.platform, profile: version.profile, commit: version.commit.slice(0, 12) })
              : t("about-version", { version: version.version, platform: version.platform, profile: version.profile })
            : "BeeZip"}{" "}
          {t("about-license")}
        </p>
        <UpdateCheck />
        <section>
          <h3 className="mb-1.5 font-semibold">{t("about-formats")}</h3>
          <table className="w-full text-left">
            <thead className="text-[12px] text-muted">
              <tr>
                <th className="py-1 font-normal">{t("info-format")}</th>
                <th className="font-normal">{t("about-read")}</th>
                <th className="font-normal">{t("create")}</th>
                <th className="font-normal">{t("about-encrypt")}</th>
              </tr>
            </thead>
            <tbody>
              {formats?.formats.map((f) => (
                <tr key={f.id} className="border-t border-rule">
                  <td className="py-1">{f.name}</td>
                  <td>{yes(f.caps.list)}</td>
                  <td>{yes(f.caps.create)}</td>
                  <td>{yes(f.caps.encrypt)}</td>
                </tr>
              ))}
            </tbody>
          </table>
          {formats && (
            <p className="mt-1.5 text-muted">{t("about-codecs", { codecs: listOf(formats.codecs.map((c) => c.name)) })}</p>
          )}
        </section>
        <section>
          <h3 className="mb-1.5 font-semibold">{t("about-notices")}</h3>
          <Notices />
        </section>
      </div>
    </Dialog>
  );
}
