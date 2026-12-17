// `archive.info` for a tab's archive, and the encoding its names are read in. A .bhive edited in
// place shows its versions too, with Compact, and Repair after an edit cut short (docs/M15.md
// §3, §5); a .bhive, its recovery data, with Add recovery data… (docs/M17.md §5).
import { useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import type { ArchiveInfoOutput, CmdError } from "../../gen/commands";
import { archiveArgs, type Tab, useArchives, viewArgs } from "../../lib/archives";
import { formatSize, showError } from "../../lib/format";
import { formatNumber, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { EncodingSelect, encodingHint } from "./EncodingSelect";
import { RecoveryDataValue } from "../recovery/RecoveryData";
import { CutShort, hasHistory, versionOf, Versions } from "./Versions";

function Row({ label, children }: { label: string; children: React.ReactNode }) {
  return (
    <div className="grid grid-cols-[10rem_1fr] gap-3 border-t border-rule py-1.5 first:border-t-0">
      <dt className="text-muted">{label}</dt>
      <dd className="selectable min-w-0 break-words">{children}</dd>
    </div>
  );
}

export function InfoDialog({ tab, onClose }: { tab: Tab; onClose: () => void }) {
  const t = useT();
  const update = useArchives((s) => s.update);
  // What this dialog fetched, for the encoding it was fetched with: choosing another reads the
  // archive's comment again.
  const encoding = tab.encoding ?? "";
  const [fetched, setFetched] = useState<{ encoding: string; info: ArchiveInfoOutput }>();
  const [error, setError] = useState<CmdError>();
  const info = tab.info ?? (fetched?.encoding === encoding ? fetched.info : undefined);
  useEffect(() => {
    if (info) return;
    let live = true;
    setError(undefined);
    useJobs
      .getState()
      .track("archive.info", { archive: tab.path, ...archiveArgs(tab), ...viewArgs(tab) }, { title: t("job-reading", { name: tab.name }), quiet: true, tab: tab.id })
      .then(
        (i) => {
          if (!live) return;
          setFetched({ encoding, info: i });
          update(tab.id, { info: i });
        },
        (e) => live && setError(e),
      );
    return () => {
      live = false;
    };
  }, [info, encoding, tab, update, t]);

  return (
    <Dialog open onClose={onClose} title={tab.name} description={tab.path} className="w-[38rem]" footer={<Button onClick={onClose}>{t("dialog-close")}</Button>}>
      {error && <p className="selectable text-danger">{showError(error)}</p>}
      {!info && !error && <p className="text-muted">{t("info-reading")}</p>}
      {info?.history && <CutShort tab={tab} history={info.history} onRepair={onClose} />}
      {info && (
        <dl className="pb-2">
          <Row label={t("info-format")}>{info.chain}</Row>
          {info.history && info.history.versions > 1 && (
            <Row label={t("info-version")}>
              {versionOf(info.history)}
              {tab.atVersion !== undefined && <span className="text-muted">{t("info-read-only")}</span>}
            </Row>
          )}
          {info.levels.length > 1 && <Row label={t("info-levels")}>{info.levels.join(" › ")}</Row>}
          {info.properties.map((p) => (
            <Row key={`${p.level}.${p.name}`} label={p.name}>
              {p.value}
              {info.levels.length > 1 && <span className="text-muted"> ({p.level})</span>}
            </Row>
          ))}
          <Row label={t("info-entries")}>{t("info-entries-value", { entries: info.entries, files: info.files, dirs: info.dirs, links: info.links })}</Row>
          <Row label={t("info-size")}>
            {t("info-size-value", { size: formatSize(info.size), packed: formatSize(info.packed_size), ratio: formatNumber(info.ratio, { style: "percent", maximumFractionDigits: 0 }) })}
          </Row>
          {info.methods.length > 0 && <Row label={t("info-methods")}>{info.methods.join(", ")}</Row>}
          <Row label={t("info-encryption")}>{t(`info-encryption-${info.encryption}`, { names: info.encrypted_headers ? "yes" : "no" })}</Row>
          <Row label={t("info-solid")}>
            {info.solid_blocks !== null ? t("info-solid-blocks", { solid: info.solid ? "yes" : "no", count: info.solid_blocks }) : t(info.solid ? "info-yes" : "info-no")}
          </Row>
          {info.sfx && <Row label={t("info-sfx")}>{t("info-yes")}</Row>}
          {info.volumes.length > 1 && (
            <Row label={t("info-volumes")}>
              <ul>
                {info.volumes.map((v) => (
                  <li key={v}>{v}</li>
                ))}
              </ul>
            </Row>
          )}
          {info.missing_volumes && (
            <Row label={t("info-missing-volumes")}>
              <ul className="text-danger">
                {info.missing_volumes.map((v) => (
                  <li key={v}>{v}</li>
                ))}
              </ul>
              <p className="text-muted">{t("info-missing-volumes-hint")}</p>
            </Row>
          )}
          {info.short_volumes && (
            <Row label={t("info-short-volumes")}>
              <ul className="text-danger">
                {info.short_volumes.map((v) => (
                  <li key={v}>{v}</li>
                ))}
              </ul>
              <p className="text-muted">{t("info-short-volumes-hint")}</p>
            </Row>
          )}
          {info.locked && <Row label={t("info-locked")}>{t("info-locked-value")}</Row>}
          {info.recovery_record && <Row label={t("info-recovery-record")}>{t("info-yes")}</Row>}
          {info.format === "bhive" && (
            <Row label={t("settings-recovery")}>
              <RecoveryDataValue tab={tab} info={info.recovery_data ?? undefined} onLeave={onClose} />
            </Row>
          )}
          {info.comment && (
            <Row label={t("info-comment")}>
              <pre className="font-sans whitespace-pre-wrap">{info.comment}</pre>
            </Row>
          )}
          {info.notes.map((n) => (
            <Row key={n} label={t("info-note")}>
              {n}
            </Row>
          ))}
        </dl>
      )}
      {info && hasHistory(info.history) && <Versions tab={tab} history={info.history} onLeave={onClose} />}
      <div className="grid grid-cols-[10rem_1fr] gap-3 border-t border-rule pt-2 pb-1">
        <label htmlFor="info-encoding" className="pt-1.5 text-muted">
          {t("settings-names")}
        </label>
        <div className="flex min-w-0 flex-col gap-1">
          <EncodingSelect tab={tab} id="info-encoding" />
          <p className="text-[12px] text-muted">{encodingHint()}</p>
        </div>
      </div>
    </Dialog>
  );
}
