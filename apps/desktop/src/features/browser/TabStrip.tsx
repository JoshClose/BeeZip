// One tab per open archive, with the app's actions at the right.
import { Command, FilePlus2, FolderOpen, Info, Terminal, X } from "lucide-react";
import { Button } from "../../components/ui/button";
import { useArchives } from "../../lib/archives";
import { cn } from "../../lib/cn";
import { useT } from "../../lib/i18n";
import { startup } from "../../lib/startup";
import { useUi } from "../../lib/ui";

export function TabStrip({ onOpen, onNew }: { onOpen: () => void; onNew: () => void }) {
  const t = useT();
  const tabs = useArchives((s) => s.tabs);
  const active = useArchives((s) => s.active);
  const activate = useArchives((s) => s.activate);
  const close = useArchives((s) => s.close);
  const show = useUi((s) => s.show);
  const setPalette = useUi((s) => s.setPalette);
  // ⌘ is the Mac's Command key: elsewhere, where the shortcut is Ctrl+K, the button shows a prompt.
  const CommandsIcon = startup().platform === "macos" ? Command : Terminal;

  return (
    <header className="flex h-10 shrink-0 items-end gap-1 border-b border-rule bg-sunken px-2">
      <div className="flex min-w-0 flex-1 items-end gap-0.5 overflow-x-auto" role="tablist" aria-label={t("tabs-label")}>
        {tabs.map((tab) => (
          <div
            key={tab.id}
            role="tab"
            aria-selected={tab.id === active}
            tabIndex={0}
            title={tab.path}
            onClick={() => activate(tab.id)}
            onKeyDown={(e) => (e.key === "Enter" || e.key === " ") && activate(tab.id)}
            onAuxClick={(e) => e.button === 1 && close(tab.id)}
            className={cn(
              "group flex h-8 max-w-56 min-w-0 cursor-default items-center gap-2 rounded-t-[6px] border border-b-0 pr-1 pl-3",
              tab.id === active ? "border-rule bg-paper" : "border-transparent text-muted hover:bg-paper/60 hover:text-ink",
            )}
          >
            <span className="truncate">{tab.name}</span>
            <button
              className="rounded p-0.5 opacity-60 hover:bg-sunken hover:opacity-100"
              onClick={(e) => {
                e.stopPropagation();
                close(tab.id);
              }}
              aria-label={t("palette-close", { name: tab.name })}
              tabIndex={-1}
            >
              <X className="size-3.5" />
            </button>
          </div>
        ))}
      </div>
      <div className="flex shrink-0 items-center gap-1 pb-1">
        <Button size="sm" variant="ghost" onClick={onOpen} title={t("tabs-open-title")}>
          <FolderOpen /> {t("tabs-open")}
        </Button>
        <Button size="sm" variant="ghost" onClick={onNew} title={t("tabs-new-title")}>
          <FilePlus2 /> {t("tabs-new")}
        </Button>
        <Button size="sm" variant="ghost" onClick={() => setPalette(true)} title={t("tabs-commands-title")}>
          <CommandsIcon /> {t("tabs-commands")}
        </Button>
        <Button size="icon" variant="ghost" onClick={() => show({ kind: "about" })} aria-label={t("palette-about")} title={t("palette-about")}>
          <Info />
        </Button>
      </div>
    </header>
  );
}
