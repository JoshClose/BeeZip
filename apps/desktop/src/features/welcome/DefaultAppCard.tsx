// The welcome screen's card (pre-1.0 item 9): an installed copy (`default_app` in the startup
// data) asks once whether BeeZip should open archives, unless it opens every type already.
// Either button, or closing the card, ends it for good. "Choose BeeZip…" opens BeeZip's page in
// Windows' Settings, where each type is chosen, or asks macOS or Linux.
import { X } from "lucide-react";
import { useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import type { AssociationsStatusOutput } from "../../gen/commands";
import { chooseBeeZip, chooseLine, defaultAppAsked, rememberDefaultAppAsked, worthAsking } from "../../lib/defaultApp";
import { run } from "../../lib/engine";
import { useT } from "../../lib/i18n";
import { startup } from "../../lib/startup";

export function DefaultAppCard() {
  const t = useT();
  const [status, setStatus] = useState<AssociationsStatusOutput>();

  useEffect(() => {
    if (!startup().default_app || defaultAppAsked()) return;
    let live = true;
    run("associations.status", {}).then(
      (s) => {
        if (live && worthAsking(s)) setStatus(s);
      },
      // Without an answer there's nothing to ask; the next start asks again.
      () => {},
    );
    return () => {
      live = false;
    };
  }, []);

  if (!status) return null;
  const done = () => {
    rememberDefaultAppAsked();
    setStatus(undefined);
  };

  return (
    <section aria-labelledby="default-app-title" className="relative w-full rounded-[8px] border border-rule bg-panel py-3 pr-9 pl-4">
      <button type="button" className="absolute top-2 right-2 rounded p-1 text-muted hover:bg-sunken hover:text-ink" aria-label={t("default-app-close")} onClick={done}>
        <X className="size-3.5" />
      </button>
      <h2 id="default-app-title" className="text-[13px] font-semibold">
        {t("default-app-title")}
      </h2>
      <p className="mt-0.5 text-[12px] text-muted">{chooseLine(startup().platform, status)}</p>
      <div className="mt-2.5 flex gap-2">
        <Button
          size="sm"
          variant="primary"
          onClick={() => {
            done();
            void chooseBeeZip();
          }}
        >
          {t("default-app-choose")}
        </Button>
        <Button size="sm" onClick={done}>
          {t("default-app-not-now")}
        </Button>
      </div>
    </section>
  );
}
