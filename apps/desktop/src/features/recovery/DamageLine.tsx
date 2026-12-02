// Damage in a .bhive, where the tab shows it (docs/M17.md §5, decision 10): the line at the top
// of a tab whose test or extraction found damage, and the note under "Couldn't open" when a
// .bhive with recovery data won't list. Each says what the recovery data can do about it, and
// offers Repair… when it can mend it.
import { TriangleAlert, Wrench } from "lucide-react";
import { Button } from "../../components/ui/button";
import type { Tab } from "../../lib/archives";
import { damageLine, type Damage, isDamage, recoveryInfoOf } from "../../lib/recovery";
import { useUi } from "../../lib/ui";

/** What the line says of the damage, and whether Repair can help. */
export function damageText(name: string, d: Damage): { text: string; repair: boolean } {
  const c = d.check;
  if (!c) return { text: `${name} looks damaged${d.message ? `: ${d.message}` : ""}. Its recovery data may mend it.`, repair: true };
  if (c.damaged && c.mendable) return { text: `${name}: ${damageLine(c)}`, repair: true };
  if (c.damaged) {
    const lost = d.message ? `What it can't mend is lost: ${d.message}.` : "Every entry still reads in full.";
    return { text: `${name}: ${damageLine(c)} ${lost}`, repair: false };
  }
  // A test that failed where no recovery data covers it.
  return { text: `${name} is damaged where its recovery data doesn't cover it${d.message ? `: ${d.message}` : ""}.`, repair: false };
}

/** The line at the top of a tab whose archive was found damaged. */
export function DamageLine({ tab }: { tab: Tab }) {
  const show = useUi((s) => s.show);
  if (!tab.damage) return null;
  const { text, repair } = damageText(tab.name, tab.damage);
  return (
    <div role="alert" aria-label="Damage" className="flex min-h-8 shrink-0 items-center gap-2 border-b border-rule px-3 py-1 text-[12px] text-danger">
      <TriangleAlert className="size-4 shrink-0" />
      <span className="selectable min-w-0 flex-1 break-words">{text}</span>
      {repair && (
        <Button size="sm" onClick={() => show({ kind: "repair", tab: tab.id })}>
          <Wrench /> Repair…
        </Button>
      )}
    </div>
  );
}

/** Under "Couldn't open": Repair… for a .bhive that won't list because it's damaged, when the
 * error says it has recovery data (`recovery_data_info`), or its info did. */
export function OpenFailedRepair({ tab, error }: { tab: Tab; error: unknown }) {
  const show = useUi((s) => s.show);
  const has = recoveryInfoOf(error) ?? (tab.info?.format === "bhive" ? tab.info.recovery_data : undefined);
  if (!isDamage(error) || !has) return null;
  return (
    <div className="flex max-w-[60ch] flex-col items-center gap-2">
      <p className="text-muted">It has recovery data, which may mend it.</p>
      <Button onClick={() => show({ kind: "repair", tab: tab.id })}>
        <Wrench /> Repair…
      </Button>
    </div>
  );
}
