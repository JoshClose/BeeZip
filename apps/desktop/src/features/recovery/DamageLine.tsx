// Damage in a .bhive, where the tab shows it (docs/M17.md §5, decision 10): the line at the top
// of a tab whose test or extraction found damage, and the note under "Couldn't open" when a
// .bhive with recovery data won't list. Each says what the recovery data can do about it, and
// offers Repair… when it can mend it.
import { TriangleAlert, Wrench } from "lucide-react";
import { useEffect, useState } from "react";
import { Button } from "../../components/ui/button";
import { archiveArgs, type Tab, useArchives, versionArgs } from "../../lib/archives";
import { useJobs } from "../../lib/jobs";
import { damageLine, type Damage, isBhive } from "../../lib/recovery";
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

/** Under "Couldn't open": for a .bhive that won't list because it's damaged, whether it has
 * recovery data, from its info (read here, since the browser reads it only once it lists), and
 * Repair… when it has or when its info can't be read either. */
export function OpenFailedRepair({ tab }: { tab: Tab }) {
  const show = useUi((s) => s.show);
  const update = useArchives((s) => s.update);
  const [unreadable, setUnreadable] = useState(false);
  const bhive = isBhive(tab);
  const known = tab.info !== undefined;
  // Again after List again (the tab's `version`).
  useEffect(() => {
    if (!bhive || known) return;
    let live = true;
    setUnreadable(false);
    useJobs
      .getState()
      .track("archive.info", { archive: tab.path, ...archiveArgs({ id: tab.id }), ...versionArgs(tab) }, { title: `Reading ${tab.name}`, quiet: true, tab: tab.id })
      .then(
        (info) => live && update(tab.id, { info }),
        () => live && setUnreadable(true),
      );
    return () => {
      live = false;
    };
  }, [bhive, known, tab.id, tab.path, tab.name, tab.version, tab.atVersion, update]);
  if (!bhive) return null;
  const has = tab.info?.recovery_data !== undefined && tab.info.recovery_data !== null;
  if (!has && !unreadable) return null;
  return (
    <div className="flex max-w-[60ch] flex-col items-center gap-2">
      <p className="text-muted">{has ? "It has recovery data, which may mend it." : "If it has recovery data, Repair can mend it."}</p>
      <Button onClick={() => show({ kind: "repair", tab: tab.id })}>
        <Wrench /> Repair…
      </Button>
    </div>
  );
}
