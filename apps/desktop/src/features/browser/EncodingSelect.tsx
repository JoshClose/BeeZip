// The name encoding a tab reads its archive's names in (docs/M5.md §8.4), in the info dialog
// and in a dialog of its own from the palette.
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { Field, Select } from "../../components/ui/input";
import type { NameEncoding } from "../../gen/commands";
import { type Tab, useArchives } from "../../lib/archives";
import { nameEncodings } from "../../lib/encodings";
import { t, useT } from "../../lib/i18n";

const DEFAULT = "";

export function EncodingSelect({ tab, id }: { tab: Tab; id: string }) {
  const t = useT();
  const setEncoding = useArchives((s) => s.setEncoding);
  return (
    <Select
      id={id}
      className="w-80 max-w-full"
      value={tab.encoding ?? DEFAULT}
      onChange={(e) => setEncoding(tab.id, e.target.value === DEFAULT ? undefined : (e.target.value as NameEncoding))}
    >
      <option value={DEFAULT}>{t("encoding-as-settings")}</option>
      {nameEncodings().map((o) => (
        <option key={o.id} value={o.id}>
          {o.label}
        </option>
      ))}
    </Select>
  );
}

/** The hint under a tab's encoding, in the language shown. */
export function encodingHint(): string {
  return t("encoding-hint");
}

export function EncodingDialog({ tab, onClose }: { tab: Tab; onClose: () => void }) {
  const t = useT();
  return (
    <Dialog
      open
      onClose={onClose}
      title={t("encoding-title", { name: tab.name })}
      className="w-[32rem]"
      footer={
        <Button variant="primary" onClick={onClose}>
          {t("dialog-done")}
        </Button>
      }
    >
      <Field label={t("encoding-read-as")} htmlFor="tab-encoding" hint={encodingHint()}>
        <EncodingSelect tab={tab} id="tab-encoding" />
      </Field>
    </Dialog>
  );
}
