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
import { Section, Setting } from "./fields";

type Status = { state: "checking" } | { state: "known"; status: AssociationsStatusOutput } | { state: "failed"; message: string };

/** One line of the list: who opens them, and the types. */
function Opens({ who, exts }: { who: string; exts: string[] }) {
  return (
    <div className="flex flex-col">
      <dt className="font-semibold">{who}</dt>
      <dd className="selectable text-[12px] text-muted">{exts.length > 0 ? exts.join(", ") : "No types yet"}</dd>
    </div>
  );
}

export function DefaultAppSettings({ platform }: { platform: string }) {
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
  const where = windows ? "Explorer" : platform === "macos" ? "Finder" : "your file manager";

  return (
    <Section title="Opening archives" description={`The app ${where} opens each type of archive with.`}>
      <Setting label="Now" hint={known?.offer ? chooseLine(platform, known) : undefined}>
        <div className="flex flex-col gap-1.5 pt-1" aria-live="polite">
          {status.state === "checking" && <span className="text-muted">Checking…</span>}
          {status.state === "failed" && <span className="selectable text-danger">Couldn't check: {status.message}</span>}
          {known && !groups && <span className="text-muted">The system doesn't say which app opens each type.</span>}
          {groups && (
            <dl className="flex flex-col gap-1.5">
              <Opens who="BeeZip" exts={groups.beezip} />
              {groups.asks.length > 0 && <Opens who={windows ? "Windows asks" : "No app"} exts={groups.asks} />}
              {groups.others.map((o) => (
                <Opens key={o.app} who={o.app} exts={o.exts} />
              ))}
            </dl>
          )}
          {known && !known.offer && <p className="text-[12px] text-muted">This copy of BeeZip isn't installed, so it leaves file types alone.</p>}
          {known?.offer && (
            <div className="flex gap-2">
              <Button
                size="sm"
                disabled={busy}
                title={windows ? "BeeZip's page in Windows' Settings, where you choose it for each type" : undefined}
                onClick={() => void choose()}
              >
                {windows ? "Default apps" : "Open archives with BeeZip"}
              </Button>
            </div>
          )}
        </div>
      </Setting>
    </Section>
  );
}
