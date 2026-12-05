// The settings page's Opening archives section (pre-1.0 item 9): which app opens each type BeeZip
// opens, as the system says, checked each time the page shows and again when the window comes
// back to the front (from Windows' Settings, say). Then the button that makes it BeeZip, on an
// installed copy: Default apps on Windows, BeeZip's page in Settings, the page the welcome
// screen's card opens; on macOS and Linux the system is asked.
import { useCallback, useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import type { AssociationsStatusOutput } from "../../gen/commands";
import { chooseBeeZip, chooseLine, groupTypes } from "../../lib/defaultApp";
import { run } from "../../lib/engine";
import { describeError } from "../../lib/format";
import { useT } from "../../lib/i18n";
import { Section, Setting } from "./fields";

type Status = { state: "checking" } | { state: "known"; status: AssociationsStatusOutput } | { state: "failed"; message: string };

/** One line of the list: who opens them, and the types. */
function Opens({ who, exts }: { who: string; exts: string[] }) {
  const t = useT();
  return (
    <div className="flex flex-col">
      <dt className="font-semibold">{who}</dt>
      <dd className="selectable text-[12px] text-muted">{exts.length > 0 ? exts.join(", ") : t("opening-no-types")}</dd>
    </div>
  );
}

export function DefaultAppSettings({ platform }: { platform: string }) {
  const t = useT();
  const [status, setStatus] = useState<Status>({ state: "checking" });
  const [busy, setBusy] = useState(false);

  const refresh = useCallback(async () => {
    try {
      setStatus({ state: "known", status: await run("associations.status", {}) });
    } catch (e) {
      setStatus({ state: "failed", message: describeError(e).message });
    }
  }, []);

  useEffect(() => {
    void refresh();
    const again = () => void refresh();
    window.addEventListener("focus", again);
    return () => window.removeEventListener("focus", again);
  }, [refresh]);

  const choose = async () => {
    setBusy(true);
    try {
      await chooseBeeZip();
      await refresh();
    } finally {
      setBusy(false);
    }
  };

  const windows = platform === "windows";
  const known = status.state === "known" ? status.status : undefined;
  const groups = known && known.types.length > 0 ? groupTypes(known.types) : undefined;

  return (
    <Section title={t("opening-title")} description={t("opening-description", { platform })}>
      <Setting label={t("opening-now")} hint={known?.offer ? chooseLine(platform, known) : undefined}>
        <div className="flex flex-col gap-1.5 pt-1" aria-live="polite">
          {status.state === "checking" && <span className="text-muted">{t("opening-checking")}</span>}
          {status.state === "failed" && <span className="selectable text-danger">{t("opening-check-failed", { error: status.message })}</span>}
          {known && !groups && <span className="text-muted">{t("opening-unknown")}</span>}
          {groups && (
            <dl className="flex flex-col gap-1.5">
              <Opens who="BeeZip" exts={groups.beezip} />
              {groups.asks.length > 0 && <Opens who={windows ? t("opening-windows-asks") : t("opening-no-app")} exts={groups.asks} />}
              {groups.others.map((o) => (
                <Opens key={o.app} who={o.app} exts={o.exts} />
              ))}
            </dl>
          )}
          {known && !known.offer && <p className="text-[12px] text-muted">{t("opening-not-installed")}</p>}
          {known?.offer && (
            <div className="flex gap-2">
              <Button
                size="sm"
                disabled={busy}
                title={windows ? t("opening-default-apps-title") : undefined}
                onClick={() => void choose()}
              >
                {windows ? t("opening-default-apps") : t("opening-with-beezip")}
              </Button>
            </div>
          )}
        </div>
      </Setting>
    </Section>
  );
}
