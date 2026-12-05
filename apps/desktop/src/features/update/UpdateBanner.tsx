// The banner a new version shows (docs/M6.md §8.2): its version, a link to its release notes,
// and "Update and restart". Nothing downloads before that click, and while jobs run the update
// waits for them rather than cancelling them. A portable copy doesn't install updates: its
// banner's Download opens the new zip in the browser instead.
import { openUrl } from "@tauri-apps/plugin-opener";
import { X } from "lucide-react";
import { Button } from "../../components/ui/button";
import { formatNumber, t, useT } from "../../lib/i18n";
import { runningCount, useJobs } from "../../lib/jobs";
import { type Progress, useUpdate } from "../../lib/updates";

function progressText(p: Progress): string {
  switch (p.stage) {
    case "downloading":
      return p.total ? t("update-downloading-share", { share: formatNumber(Math.floor((p.done / p.total) * 100) / 100, { style: "percent" }) }) : t("update-downloading");
    case "waiting":
      return t("update-waiting", { count: p.jobs });
    case "installing":
      return t("update-installing");
  }
}

export function UpdateBanner() {
  const t = useT();
  const checked = useUpdate((s) => s.checked);
  const dismissed = useUpdate((s) => s.dismissed);
  const progress = useUpdate((s) => s.progress);
  const error = useUpdate((s) => s.error);
  const install = useUpdate((s) => s.install);
  const dismiss = useUpdate((s) => s.dismiss);
  const running = useJobs(runningCount);
  if (checked?.status !== "available" || (dismissed && !progress)) return null;
  const download = checked.download_url;

  return (
    <div role="status" aria-label={t("update")} className="flex items-center gap-3 border-b border-rule bg-amber-wash px-3 py-1.5 text-[13px]">
      <span className="font-semibold">{t("update-available", { version: checked.version })}</span>
      <button type="button" className="text-amber underline-offset-2 hover:underline" onClick={() => void openUrl(checked.notes_url)}>
        {t("update-whats-new")}
      </button>
      {error && <span className="text-danger">{error}</span>}
      <span className="flex-1" />
      {download ? (
        <Button variant="primary" size="sm" onClick={() => void openUrl(download)}>
          {t("update-download")}
        </Button>
      ) : progress ? (
        <span className="text-muted">{progressText(progress)}</span>
      ) : (
        <Button variant="primary" size="sm" onClick={() => void install()}>
          {running > 0 ? t("update-when-jobs-finish") : t("update-and-restart")}
        </Button>
      )}
      {!progress && (
        <Button variant="ghost" size="icon" aria-label={t("default-app-not-now")} title={t("default-app-not-now")} onClick={dismiss}>
          <X />
        </Button>
      )}
    </div>
  );
}
