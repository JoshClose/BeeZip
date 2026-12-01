// "Update from folder…" (docs/M15.md §2): bring an open archive up to date with a folder on
// disk. It offers the folder this archive was last updated from, checks what would change with
// a dry run of `archive.update` as the options change, and shows the counts; Update then runs it
// in the jobs panel, as Add does. New files go in, changed ones are replaced, and with "Take out
// files that are gone" entries whose files are gone are taken out. A .bhive is written in place.
import { open as pickFolder } from "@tauri-apps/plugin-dialog";
import { FolderSync } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { Button } from "../../components/ui/button";
import { Checkbox } from "../../components/ui/checkbox";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input } from "../../components/ui/input";
import type { ArchiveUpdateInput, EditOutput, EncryptionName, FormatsListOutput } from "../../gen/commands";
import type { Tab } from "../../lib/archives";
import { runEdit } from "../../lib/edit";
import { baseName, describeError, normalize, samePath } from "../../lib/format";
import { useFormats } from "../../lib/formats";
import { useJobs } from "../../lib/jobs";
import { ownSigners, signaturesOf } from "../../lib/signatures";
import { toastError } from "../../lib/toasts";
import { useUi } from "../../lib/ui";
import { lastUpdateFrom, rememberUpdateFrom } from "../../lib/updateFrom";
import { CopyAsCli } from "../cli/CopyAsCli";
import { applies, WhyDisabled } from "../create/CreateDialog";
import { SignWithField } from "../protection/ProtectionFields";
import { addArgs, editFormat, encryptionOf, NewFilesPassword } from "./AddDialog";

export type UpdateForm = {
  /** The folder on disk. */
  folder: string;
  /** The folder inside the archive it goes into, as typed; empty is the top. */
  dir: string;
  /** "Take out files that are gone": `delete`. */
  remove: boolean;
  /** "Compare contents (slower)": `compare: "content"`. */
  content: boolean;
  /** Encrypt the new and changed files (zip, 7z), as the add dialog has it. */
  encrypt: boolean;
  password: string;
  encryption: EncryptionName;
  /** Sign a .bhive again afterwards: what `sign` takes. */
  sign?: string[];
};

/** How long the dry run waits for typing to stop. */
export const CHECK_AFTER_MS = 250;

/** Picks the folder to update the tab's archive from, then opens the dialog; with a folder
 * remembered for it, the dialog opens on that one straight away. */
export async function pickAndUpdate(tab: Tab) {
  const last = lastUpdateFrom(tab.path);
  if (last) {
    useUi.getState().show({ kind: "update", tab: tab.id });
    return;
  }
  const picked = await pickFolder({ directory: true, multiple: false, title: `Update ${tab.name} from a folder` });
  const folder = Array.isArray(picked) ? picked[0] : picked;
  if (folder) useUi.getState().show({ kind: "update", tab: tab.id, folder });
}

/** The dialog's starting fields: the folder given, or the one remembered with the folder inside
 * the archive it went into. */
export function initialUpdate(tab: Tab, folder?: string): UpdateForm {
  const last = lastUpdateFrom(tab.path);
  const same = last !== undefined && (folder === undefined || samePath(folder, last.folder));
  const { encrypted, headers } = encryptionOf(tab.info);
  return {
    folder: folder ?? last?.folder ?? "",
    dir: same ? last.dir : "",
    remove: false,
    content: false,
    encrypt: encrypted || headers,
    password: encrypted || headers ? (tab.password ?? "") : "",
    encryption: "aes256",
    sign: ownSigners(signaturesOf(tab.info)),
  };
}

/** The dialog's fields as `archive.update` arguments: `archive.add`'s that apply (the folder
 * inside the archive, the new files' password, signing again), and the update's own. */
export function updateArgs(tab: Tab, f: UpdateForm, formats?: FormatsListOutput): ArchiveUpdateInput {
  const { inputs: _, overwrite: __, ...add } = addArgs(tab, { ...f, inputs: [], dir: f.dir }, formats);
  return {
    ...add,
    inputs: [f.folder.trim()],
    ...(f.remove ? { delete: true } : {}),
    ...(f.content ? { compare: "content" } : {}),
  };
}

/** The dry run's arguments: the same, writing nothing and signing nothing (a signer could ask
 * for a PIN or a touch). */
export function checkArgs(args: ArchiveUpdateInput): ArchiveUpdateInput {
  const { sign: _, ...rest } = args;
  return { ...rest, dry_run: true };
}

/** Why Update can't run yet, said beside its button, or undefined when it can. */
export function updateNotReady(tab: Tab, f: UpdateForm, plan: EditOutput | undefined, formats?: FormatsListOutput): string | undefined {
  const a = applies({ format: editFormat(tab.info, formats) }, formats);
  const { headers } = encryptionOf(tab.info);
  if (!f.folder.trim()) return "Choose the folder to update it from.";
  if (a.password && (f.encrypt || headers) && f.password.length === 0)
    return headers ? "Type the archive's password: its names are encrypted." : "Type a password for the new files, or don't encrypt them.";
  if (plan && changes(plan, f.remove) === 0) return "Nothing to update: the archive matches the folder.";
  return undefined;
}

/** What an update would change: new, changed and, when they're taken out, gone. */
export function changes(o: EditOutput, remove: boolean): number {
  return o.added + o.replaced + (remove ? o.removed : 0);
}

/** The dry run's counts, as the dialog lists them: gone only when they're taken out. */
export function planCounts(o: EditOutput, remove: boolean): { label: string; count: number }[] {
  return [
    { label: "New", count: o.added },
    { label: "Changed", count: o.replaced },
    { label: "Unchanged", count: o.unchanged },
    ...(remove ? [{ label: "Gone", count: o.removed }] : []),
  ];
}

const ACTIONS: Partial<Record<string, string>> = { add: "New", replace: "Changed", remove: "Gone" };

/** At most this many of the dry run's paths are listed. */
export const PLAN_SHOWN = 200;

type Check = { key: string; out?: EditOutput; error?: unknown };

export function UpdateDialog({ tab, folder, onClose }: { tab: Tab; folder?: string; onClose: () => void }) {
  const formats = useFormats();
  const [form, setForm] = useState<UpdateForm>(() => initialUpdate(tab, folder));
  const set = (patch: Partial<UpdateForm>) => setForm((f) => ({ ...f, ...patch }));
  const format = editFormat(tab.info, formats);
  const a = applies({ format }, formats);
  const { encrypted } = encryptionOf(tab.info);
  const signed = signaturesOf(tab.info).length;
  const args = useMemo(() => updateArgs(tab, form, formats), [tab, form, formats]);

  // The dry run, again whenever what it checks changes, once typing stops. Its arguments as
  // text are what it depends on: the tab changes as its info comes in, they don't.
  const key = JSON.stringify(checkArgs(args));
  const [checked, setChecked] = useState<Check>();
  useEffect(() => {
    const input = JSON.parse(key) as ArchiveUpdateInput;
    if (input.inputs[0] === "") return;
    let live = true;
    const timer = setTimeout(() => {
      useJobs
        .getState()
        .track("archive.update", input, { title: `Checking ${tab.name}`, quiet: true, tab: tab.id })
        .then(
          (out) => live && setChecked({ key, out }),
          (error) => live && setChecked({ key, error }),
        );
    }, CHECK_AFTER_MS);
    return () => {
      live = false;
      clearTimeout(timer);
    };
  }, [key, tab.id, tab.name]);
  const current = checked?.key === key && form.folder.trim() ? checked : undefined;
  const plan = current?.out;

  const why = updateNotReady(tab, form, plan, formats);
  const ready = why === undefined;

  const browse = async () => {
    const picked = await pickFolder({ directory: true, multiple: false, defaultPath: form.folder || undefined, title: `Update ${tab.name} from a folder` });
    const dir = Array.isArray(picked) ? picked[0] : picked;
    if (dir) set({ folder: dir });
  };

  const update = () => {
    const title = `Updating ${tab.name}`;
    rememberUpdateFrom(tab.path, { folder: form.folder.trim(), dir: normalize(form.dir.trim()) });
    runEdit(tab, "archive.update", args, title).catch((e) => toastError(e, title));
    onClose();
  };

  const listed = (plan?.plan ?? []).filter((c) => ACTIONS[c.action] !== undefined);
  // Where its files go: under the folder's own name, as Add folder stores them.
  const storedAs = [normalize(form.dir.trim()), baseName(form.folder.trim())].filter(Boolean).join("/");

  return (
    <Dialog
      open
      onClose={onClose}
      title={`Update ${tab.name} from a folder`}
      description="New files go in and changed ones are replaced. The rest of the archive isn't touched."
      className="w-[42rem]"
      footer={
        <>
          <CopyAsCli command="archive.update" args={args} disabled={!form.folder.trim()} />
          <WhyDisabled id="update-why" why={why} />
          <Button onClick={onClose}>Cancel</Button>
          <Button variant="primary" onClick={update} disabled={!ready} aria-describedby={why ? "update-why" : undefined}>
            <FolderSync /> Update
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        <Field label="Folder" htmlFor="update-folder" hint={storedAs ? `Its files are in the archive under ${storedAs}/, as Add folder stores them.` : undefined}>
          <div className="flex gap-2">
            <Input id="update-folder" className="flex-1" value={form.folder} onChange={(e) => set({ folder: e.target.value })} placeholder="The folder on disk" />
            <Button onClick={() => void browse()}>Browse…</Button>
          </div>
        </Field>
        <Field label="Into the folder" htmlFor="update-dir" hint="The folder inside the archive it was added to; empty for the top.">
          <Input id="update-dir" value={form.dir} onChange={(e) => set({ dir: e.target.value })} placeholder="The top of the archive" />
        </Field>
        <Field label="Changes">
          <div className="flex flex-col gap-1.5 pt-1">
            <Checkbox checked={form.remove} onChange={(remove) => set({ remove })} label="Take out files that are gone" />
            <Checkbox checked={form.content} onChange={(content) => set({ content })} label="Compare contents (slower)" />
          </div>
          <p className="text-[12px] text-muted">
            {form.content ? "A file whose bytes differ is changed." : "A file whose size or modified time differs is changed."}
          </p>
        </Field>
        {a.password && <NewFilesPassword id="update-password" info={tab.info} form={form} set={set} encryption={a.encryption} />}
        {format === "bhive" && encrypted && (
          <Field label="Protection">
            <p className="text-[12px] text-muted">The new files are encrypted like the rest, and the same ways in open them.</p>
          </Field>
        )}
        {format === "bhive" && (
          <SignWithField
            id="update-sign"
            value={form.sign ?? []}
            onChange={(sign) => set({ sign })}
            hint={
              signed > 0
                ? `Updating changes what's in it, so its ${signed === 1 ? "signature is" : `${signed} signatures are`} dropped. Sign it again here.`
                : "Sign the archive once it's updated."
            }
          />
        )}
        {form.folder.trim() && (
          <section aria-label="What would change" aria-live="polite" className="rounded-[5px] border border-rule">
            {!current && <p className="px-3 py-2 text-muted">Checking {baseName(form.folder.trim()) || form.folder.trim()}…</p>}
            {current?.error !== undefined && (
              <p className="selectable px-3 py-2 text-danger">{`${describeError(current.error).code}: ${describeError(current.error).message}`}</p>
            )}
            {plan && (
              <>
                <dl className="tabular flex flex-wrap gap-x-6 gap-y-1 px-3 py-2">
                  {planCounts(plan, form.remove).map((c) => (
                    <div key={c.label} className="flex gap-1.5">
                      <dt className="text-muted">{c.label}</dt>
                      <dd>{c.count.toLocaleString()}</dd>
                    </div>
                  ))}
                </dl>
                {listed.length > 0 && (
                  <ul className="selectable max-h-40 overflow-auto border-t border-rule px-3 py-1 font-mono text-[12px]" aria-label="Changes">
                    {listed.slice(0, PLAN_SHOWN).map((c, i) => (
                      <li key={i} className="truncate" title={c.path}>
                        <span className="inline-block w-20 font-sans text-muted">{ACTIONS[c.action]}</span>
                        {c.path}
                      </li>
                    ))}
                    {listed.length > PLAN_SHOWN && (
                      <li className="pt-1 font-sans text-muted">
                        {(listed.length - PLAN_SHOWN).toLocaleString()} more {listed.length - PLAN_SHOWN === 1 ? "change" : "changes"}
                      </li>
                    )}
                  </ul>
                )}
              </>
            )}
          </section>
        )}
      </div>
    </Dialog>
  );
}
