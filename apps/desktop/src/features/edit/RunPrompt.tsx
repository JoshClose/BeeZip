// "Run setup.exe from a.zip?" (docs/M5.md §8.3): a program opened from an archive asks first.
// Cancel has the focus, so Enter doesn't run it.
import { Play } from "lucide-react";
import { Button } from "../../components/ui/button";
import { Dialog } from "../../components/ui/dialog";
import { useT } from "../../lib/i18n";
import { useOpened } from "../../lib/opened";

export function RunPrompt() {
  const t = useT();
  const q = useOpened((s) => s.asking);
  if (!q) return null;
  return (
    <Dialog
      open
      dismissable={false}
      onClose={() => q.answer(false)}
      title={t("run-title", { name: q.name, archive: q.archive })}
      description={t("run-description")}
      footer={
        <>
          <Button autoFocus onClick={() => q.answer(false)}>
            {t("dialog-cancel")}
          </Button>
          <Button variant="danger" onClick={() => q.answer(true)}>
            <Play /> {t("run")}
          </Button>
        </>
      }
    >
      <span />
    </Dialog>
  );
}
