// Damage in a .bhive, where the tab shows it (docs/M17.md §5, decision 10): the line at the top
// of a tab whose test or extraction found damage, and the note under "Couldn't open" when a
// .bhive with recovery data won't list. Each says what the recovery data can do about it, and
// offers Repair… when it can mend it.
import { TriangleAlert, Wrench } from "lucide-react";
import { Button } from "../../components/ui/button";
import type { Tab } from "../../lib/archives";
import { t, useT } from "../../lib/i18n";
import { damageLine, type Damage, isDamage, recoveryInfoOf } from "../../lib/recovery";
import { useUi } from "../../lib/ui";

/** What the line says of the damage, and whether Repair can help. */
export function damageText(name: string, d: Damage): { text: string; repair: boolean } {
  const c = d.check;
  if (!c) return { text: d.message ? t("damage-looks-because", { name, message: d.message }) : t("damage-looks", { name }), repair: true };
  if (c.damaged && c.mendable) return { text: t("damage-line", { name, line: damageLine(c) }), repair: true };
  if (c.damaged) {
    const more = d.message ? t("damage-lost", { message: d.message }) : t("damage-reads-in-full");
    return { text: t("damage-line-more", { name, line: damageLine(c), more }), repair: false };
  }
  // A test that failed where no recovery data covers it.
  return { text: d.message ? t("damage-uncovered-because", { name, message: d.message }) : t("damage-uncovered", { name }), repair: false };
}

/** The line at the top of a tab whose archive was found damaged. */
export function DamageLine({ tab }: { tab: Tab }) {
  const t = useT();
  const show = useUi((s) => s.show);
  if (!tab.damage) return null;
  const { text, repair } = damageText(tab.name, tab.damage);
  return (
    <div role="alert" aria-label={t("damage")} className="flex min-h-8 shrink-0 items-center gap-2 border-b border-rule px-3 py-1 text-[12px] text-danger">
      <TriangleAlert className="size-4 shrink-0" />
      <span className="selectable min-w-0 flex-1 break-words">{text}</span>
      {repair && (
        <Button size="sm" onClick={() => show({ kind: "repair", tab: tab.id })}>
          <Wrench /> {t("repair-button")}
        </Button>
      )}
    </div>
  );
}

/** Under "Couldn't open": Repair… for a .bhive that won't list because it's damaged, when the
 * error says it has recovery data (`recovery_data_info`), or its info did. */
export function OpenFailedRepair({ tab, error }: { tab: Tab; error: unknown }) {
  const t = useT();
  const show = useUi((s) => s.show);
  const has = recoveryInfoOf(error) ?? (tab.info?.format === "bhive" ? tab.info.recovery_data : undefined);
  if (!isDamage(error) || !has) return null;
  return (
    <div className="flex max-w-[60ch] flex-col items-center gap-2">
      <p className="text-muted">{t("damage-has-recovery-data")}</p>
      <Button onClick={() => show({ kind: "repair", tab: tab.id })}>
        <Wrench /> {t("repair-button")}
      </Button>
    </div>
  );
}
