// The create dialog (docs/M3.md §5.3). Fields that don't apply to the chosen format are hidden.
// In its convert mode (docs/M5.md §8.5) the source is an open archive rather than files. A
// .bhive gets a Protection section and "Sign with" (docs/M14.md §8, §11), and recovery data
// beside its level (docs/M17.md §5); zip and 7z, with a password, a line pointing to .bhive
// (decision 1).
import { open as pickFiles, save as pickOutput } from "@tauri-apps/plugin-dialog";
import { FilePlus2, FolderPlus, PackagePlus, ShieldCheck, X } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { Button } from "../../components/ui/button";
import { Checkbox } from "../../components/ui/checkbox";
import { Dialog } from "../../components/ui/dialog";
import { Field, Input, Select, Textarea } from "../../components/ui/input";
import type {
  ArchiveConvertInput,
  ArchiveCreateInput,
  ArchiveFormatName,
  EncryptionName,
  FormatsListOutput,
  LevelName,
  LevelRange,
  MethodName,
} from "../../gen/commands";
import { archiveArgs, type Tab, versionArgs } from "../../lib/archives";
import { baseName, joinPath, parentDir, samePath } from "../../lib/format";
import { codecOfTar, methodsOf, useFormats } from "../../lib/formats";
import { t, useT } from "../../lib/i18n";
import { useJobs } from "../../lib/jobs";
import { checkProtection, encryptedBhive, NO_PROTECTION, protectionArgs, type ProtectionForm } from "../../lib/protection";
import { amountOptions, lastRecoveryData, rememberRecoveryData, useConfiguredRecoveryData } from "../../lib/recovery";
import { loadSettings } from "../../lib/settings";
import { startup } from "../../lib/startup";
import { toastError } from "../../lib/toasts";
import { CopyAsCli } from "../cli/CopyAsCli";
import { NewPasswordField, ProtectionFields, SignWithField } from "../protection/ProtectionFields";
import { showRecoveryKey } from "../protection/RecoveryKey";

export type CreateForm = {
  inputs: string[];
  output: string;
  format: ArchiveFormatName;
  method?: MethodName;
  level?: number;
  solid: boolean;
  threads?: number;
  password: string;
  encryption: EncryptionName;
  encryptHeaders: boolean;
  volumeSize: string;
  exclude: string;
  /** A .bhive's ways in beside the password (docs/M14.md §4). */
  protection?: ProtectionForm;
  /** A .bhive's signers: what `sign` takes (§11). */
  sign?: string[];
  /** Converting an encrypted .bhive into a .bhive: give it new ways in instead of keeping its
   * own (docs/M14.md §3). */
  newWays?: boolean;
  /** A .bhive's recovery data: `off`, `3%`… Unset, `[bhive] recovery_data` from the settings,
   * else none (docs/M17.md §5). */
  recoveryData?: string;
};

/** What the chosen format and method take. */
export function applies(f: Pick<CreateForm, "format" | "method">, formats?: FormatsListOutput) {
  const methods = formats ? methodsOf(formats, f.format) : [];
  const codec = formats ? codecOfTar(formats, f.format) : undefined;
  const method = methods.find((m) => m.id === (f.method ?? defaultMethod(f.format)));
  // A .bhive's levels are its own, and have names (docs/M13.md §4). zip's, 7z's and squashfs's
  // are their methods'; a compressed tar's or cpio's, its codec's.
  const own = formats?.formats.find((x) => x.id === f.format);
  const byMethod = f.format === "zip" || f.format === "7z" || f.format === "squashfs";
  const level: LevelRange | null = own?.levels ?? (byMethod ? (method?.levels ?? null) : (codec?.levels ?? null));
  // The `[levels]` name that sets its default, as the engine looks it up.
  const levelKey = own?.levels ? f.format : ((byMethod ? method?.id : codec?.id) ?? null);
  const archive = f.format === "zip" || f.format === "7z";
  const stored = f.method === "store" || f.method === "copy";
  return {
    methods,
    level,
    levelKey,
    /** The levels' names, lowest first, when they have them: `none` … `max`. */
    levelNames: own?.levels ? own.level_names : [],
    password: archive,
    /** A .bhive's own encryption: a password and every other way in (docs/M14.md §4). */
    protection: f.format === "bhive",
    /** A .bhive's recovery data (docs/M17.md §5). */
    recoveryData: f.format === "bhive",
    encryption: f.format === "zip",
    solid: f.format === "7z",
    encryptHeaders: f.format === "7z",
    threads: f.format === "7z" || f.format === "zip" ? !stored : f.format === "bhive" || (codec?.threads ?? false),
  };
}

/** A .bhive's named levels (docs/M13.md §4): each is called `level-name-<name>` in app.ftl, and
 * what it does is `level-note-<name>`. */
const LEVEL_NAMES = ["none", "fast", "balanced", "high", "max"];

/** What a level is called: its number, or its name when the format's levels have names. */
export function levelLabel(a: Pick<ReturnType<typeof applies>, "levelNames">, value: number): string {
  const name = a.levelNames[value];
  if (!name) return String(value);
  return LEVEL_NAMES.includes(name) ? t(`level-name-${name}`) : `${name[0].toUpperCase()}${name.slice(1)}`;
}

/** What stands beside the slider: what a named level does, or which end is which. */
export function levelNote(a: Pick<ReturnType<typeof applies>, "level" | "levelNames">, value: number): string {
  const name = a.levelNames[value];
  if (name) return LEVEL_NAMES.includes(name) ? t(`level-note-${name}`) : "";
  return a.level ? t("level-ends", { min: a.level.min, max: a.level.max }) : "";
}

/** A level as a command takes it: a named one by its name, so a copied command line reads
 * `--level high`. */
export function levelArg(a: Pick<ReturnType<typeof applies>, "levelNames">, value: number): number | LevelName {
  return (a.levelNames[value] as LevelName | undefined) ?? value;
}

/** The method a format is written with when none is chosen, as the engine picks it. */
export function defaultMethod(format: string): string {
  return format === "7z" ? "lzma2" : format === "cab" ? "mszip" : format === "squashfs" ? "gzip" : "deflate";
}

/** `[levels]` from the settings: a default level by codec or method name. */
export function useConfiguredLevels(): Record<string, number> {
  const [levels, setLevels] = useState<Record<string, number>>({});
  useEffect(() => {
    let live = true;
    loadSettings().then(
      (s) => live && setLevels(s.settings.levels ?? {}),
      () => {},
    );
    return () => {
      live = false;
    };
  }, []);
  return levels;
}

/** The level used when none is chosen: `[levels]`'s for the method or codec, else its own. */
export function defaultLevel(
  a: Pick<ReturnType<typeof applies>, "level" | "levelKey">,
  levels: Record<string, number>,
): { value: number; configured: boolean } | undefined {
  if (!a.level) return undefined;
  const configured = a.levelKey === null ? undefined : levels[a.levelKey];
  return configured === undefined ? { value: a.level.default, configured: false } : { value: configured, configured: true };
}

/** "Default 6.", "Default 19, from the settings." or, for a named level, "Default Balanced." */
export function levelHint(d: { value: number; configured: boolean }, label: string = String(d.value)): string {
  return d.configured ? t("create-default-configured", { value: label }) : t("create-default", { value: label });
}

/** What stands under the recovery data: what it's for, and the default while none is chosen:
 * "Default off." or "Default 3%, from the settings." */
export function recoveryHint(chosen: string | undefined, configured: string | undefined): string {
  if (chosen !== undefined) return t("create-recovery-hint");
  const d = configured ?? "off";
  return d === "off" ? t("create-recovery-hint-off") : t("create-recovery-hint-configured", { amount: d });
}

/** Archive extensions a name may already end with, longest first. */
const KNOWN = [
  ...["tar", "cpio"].flatMap((a) => ["gz", "bz2", "xz", "lzma", "lz", "zst", "lz4", "br", "sz", "z", "lzo"].map((c) => `${a}.${c}`)),
  ...["tgz", "tbz2", "txz", "tzst", "taz", "tzo", "zip", "bhive", "7z", "tar", "cpio", "ar", "cab"],
  ...["iso", "squashfs", "sqfs", "snap", "dmg"],
];

/** The format New archive starts at: BeeZip's own, which encrypts and signs whole archives. */
export const NEW_FORMAT: ArchiveFormatName = "bhive";

/** The new archive's name for a format: `a.zip` → `a.7z`, `a.tar.gz` → `a.tar.zst`. */
export function withFormat(output: string, to: string): string {
  const lower = output.toLowerCase();
  const hit = KNOWN.find((k) => lower.endsWith(`.${k}`));
  const base = hit ? output.slice(0, output.length - hit.length - 1) : output;
  return `${base}.${to}`;
}

/** A converted archive's name: the source's, in its folder, with the new format's extension.
 * Volume sets (`a.7z.001`, `a.part1.rar`) and other extensions (`a.exe`) lose theirs too. An
 * earlier `version` of a .bhive is named for it, "a (version 3).zip" (docs/M15.md §5). */
export function convertOutput(source: string, to: string, version?: number): string {
  const name = baseName(source);
  const lower = name.toLowerCase();
  const set = lower.match(/\.(?:part\d+\.rar|(?:7z|zip|tar)\.\d{3})$/);
  const hit = set ? set[0].slice(1) : KNOWN.find((k) => lower.endsWith(`.${k}`));
  const dot = name.lastIndexOf(".");
  const stem = hit ? name.slice(0, name.length - hit.length - 1) : dot > 0 ? name.slice(0, dot) : name;
  const named = version === undefined ? stem : t("convert-version-name", { name: stem, version: String(version) });
  return joinPath(parentDir(source), `${named}.${to}`);
}

/** A converted archive's name that isn't the source's own: converting `a.bhive` into a .bhive
 * (keeping who can open it, at another level) offers `a (1).bhive`, as BeeZip names a file that
 * would clash, rather than the source's path, which the engine refuses. */
export function apartFrom(source: string, output: string): string {
  if (!samePath(source, output)) return output;
  const lower = output.toLowerCase();
  const hit = KNOWN.find((k) => lower.endsWith(`.${k}`));
  const dot = output.lastIndexOf(".");
  const sep = Math.max(output.lastIndexOf("\\"), output.lastIndexOf("/"));
  const cut = hit ? output.length - hit.length - 1 : dot > sep + 1 ? dot : output.length;
  return `${output.slice(0, cut)} (1)${output.slice(cut)}`;
}

/** The first format offered for converting: another than the source's own. */
export function convertFormat(source: string): ArchiveFormatName {
  return source.toLowerCase().endsWith(".zip") ? "7z" : "zip";
}

/** Whether converting `source` keeps who can open it: an encrypted .bhive into a .bhive keeps
 * its file key and ways in, as core does, unless the person chose new ones (docs/M14.md §3). */
export function keepsWays(source: Tab, f: Pick<CreateForm, "format" | "newWays">): boolean {
  return encryptedBhive(source.info) && f.format === "bhive" && !f.newWays;
}

/** The convert mode's fields as `archive.convert` arguments: the new archive's options, the
 * source's password and name encoding, and `decrypt` when its encrypted entries are to be
 * written without one: only when the new archive gets no way in at all. An encrypted .bhive
 * that keeps its ways in sends neither new ways in nor `decrypt`. A tab on an earlier version
 * converts that version (docs/M15.md §5). */
export function convertArgs(source: Tab, f: CreateForm, decrypt: boolean, formats?: FormatsListOutput): ArchiveConvertInput {
  const keep = keepsWays(source, f);
  const { inputs: _, password, ...rest } = createArgs(keep ? { ...f, password: "", protection: NO_PROTECTION } : f, formats);
  const wayIn = !!password || !!rest.recovery_key || (rest.to?.length ?? 0) > 0 || (rest.to_cert?.length ?? 0) > 0 || !!rest.this_pc || !!rest.security_key || !!rest.windows_hello;
  return {
    archive: source.path,
    ...rest,
    ...(password ? { new_password: password } : {}),
    ...(decrypt && !wayIn && !keep ? { decrypt: true } : {}),
    ...archiveArgs(source),
    ...versionArgs(source),
  };
}

/** What keeping an encrypted .bhive's ways in says: how many, when the tab's info has them. */
export function keepLabel(source: Tab): string {
  const n = source.info?.protection?.ways.length;
  return n === undefined ? t("convert-keep-ways") : t("convert-keep-ways-count", { count: n });
}

/** Why Create (or Convert) can't run yet, said beside the button, or undefined when it can: no
 * files to pack, nowhere to save it, a source's encryption about to be dropped, or what the
 * Protection section refuses. */
export function notReady(b: {
  /** The files and folders to pack; none when converting. */
  inputs?: string[];
  output: string;
  /** The encrypted source whose encryption nothing keeps yet. */
  dropsEncryption?: string;
  /** What the new archive's format takes to stay encrypted. */
  wayIn?: "password" | "way in";
  format: string;
  problem?: string;
}): string | undefined {
  if (b.inputs && b.inputs.length === 0) return t("create-no-inputs");
  if (!b.output.trim()) return t("create-no-output");
  if (b.dropsEncryption) {
    const name = b.dropsEncryption;
    if (b.wayIn === "password") return t("convert-drops-encryption-password", { name });
    if (b.wayIn === "way in") return t("convert-drops-encryption-way", { name });
    return t("convert-drops-encryption-format", { name, format: b.format });
  }
  return b.problem;
}

/** A first guess at the output: next to the first input, named after it or its folder. */
export function defaultOutput(inputs: string[], format: string): string {
  if (inputs.length === 0) return "";
  const first = inputs[0];
  const dir = parentDir(first);
  let name = inputs.length === 1 ? baseName(first) : baseName(dir) || "archive";
  const dot = name.lastIndexOf(".");
  if (inputs.length === 1 && dot > 0) name = name.slice(0, dot);
  return joinPath(dir, `${name}.${format}`);
}

/** The dialog's fields as `archive.create` arguments, with only the ones that apply. */
export function createArgs(f: CreateForm, formats?: FormatsListOutput): ArchiveCreateInput {
  const a = applies(f, formats);
  const exclude = f.exclude
    .split(/\r?\n/)
    .map((s) => s.trim())
    .filter(Boolean);
  const volume = f.volumeSize.trim();
  return {
    output: f.output,
    inputs: f.inputs,
    format: f.format,
    ...(a.methods.length > 0 && f.method ? { method: f.method } : {}),
    ...(a.level && f.level !== undefined ? { level: levelArg(a, f.level) } : {}),
    ...(a.threads && f.threads !== undefined ? { threads: f.threads } : {}),
    ...((a.password || a.protection) && f.password ? { password: f.password } : {}),
    ...(a.protection ? protectionArgs(f.protection ?? NO_PROTECTION, f.password, startup().platform === "windows") : {}),
    ...(a.protection && f.sign && f.sign.length > 0 ? { sign: f.sign } : {}),
    ...(a.recoveryData && f.recoveryData ? { recovery_data: f.recoveryData } : {}),
    ...(a.encryption && f.password && f.encryption !== "aes256" ? { encryption: f.encryption } : {}),
    ...(a.encryptHeaders && f.password && !f.encryptHeaders ? { encrypt_headers: false } : {}),
    ...(a.solid && !f.solid ? { solid: false } : {}),
    ...(exclude.length > 0 ? { exclude } : {}),
    ...(volume ? { volume_size: /^\d+$/.test(volume) ? Number(volume) : volume } : {}),
  };
}

/** Zip's and 7z's encryption, beside a .bhive's (docs/M14.md decision 1): said once a password is
 * typed, with a button to switch. */
export function WeakerThanBhive({ format, onBhive }: { format: string; onBhive: () => void }) {
  const t = useT();
  return (
    <div role="note" className="flex items-start gap-2 text-[12px] text-muted">
      <p className="flex-1">{t(format === "zip" ? "create-weaker-zip" : "create-weaker-7z")}</p>
      <Button size="sm" onClick={onBhive}>
        <ShieldCheck /> {t("create-use-bhive")}
      </Button>
    </div>
  );
}

/** Why a dialog's button is disabled, in the footer beside it, so a greyed-out button never
 * leaves the person guessing. The button points to it with `aria-describedby`. */
export function WhyDisabled({ id, why }: { id: string; why?: string }) {
  if (!why) return null;
  return (
    <p id={id} className="min-w-0 flex-1 text-right text-[12px] text-muted">
      {why}
    </p>
  );
}

/** Files and folders to pack or add, with buttons to pick more. */
export function InputsField({ inputs, onChange }: { inputs: string[]; onChange: (inputs: string[]) => void }) {
  const t = useT();
  const addInputs = async (directory: boolean) => {
    const picked = await pickFiles({ multiple: true, directory, title: t(directory ? "inputs-add-folders-title" : "inputs-add-files-title") });
    const list = picked === null ? [] : Array.isArray(picked) ? picked : [picked];
    if (list.length > 0) onChange([...inputs, ...list.filter((p) => !inputs.includes(p))]);
  };
  return (
    <Field label={t("inputs-label")}>
      <ul className="max-h-32 overflow-auto rounded-[5px] border border-rule bg-paper" aria-label={t("inputs-list")}>
        {inputs.length === 0 && <li className="px-2 py-1.5 text-muted">{t("inputs-empty")}</li>}
        {inputs.map((p) => (
          <li key={p} className="flex items-center gap-2 px-2 py-1 hover:bg-sunken">
            <span className="selectable min-w-0 flex-1 truncate" title={p}>
              {p}
            </span>
            <button className="rounded p-0.5 text-muted hover:text-ink" onClick={() => onChange(inputs.filter((i) => i !== p))} aria-label={t("inputs-remove", { name: baseName(p) })}>
              <X className="size-3.5" />
            </button>
          </li>
        ))}
      </ul>
      <div className="flex gap-2">
        <Button size="sm" onClick={() => addInputs(false)}>
          <FilePlus2 /> {t("browser-add-files")}
        </Button>
        <Button size="sm" onClick={() => addInputs(true)}>
          <FolderPlus /> {t("browser-add-folder")}
        </Button>
      </div>
    </Field>
  );
}

export function CreateDialog({
  inputs: given,
  onClose,
  note,
  source,
}: {
  inputs: string[];
  onClose: () => void;
  /** Why the files go into a new archive: the archive they were dropped on can't take them. */
  note?: string;
  /** Converting this tab's archive, rather than packing files. */
  source?: Tab;
}) {
  const t = useT();
  const formats = useFormats();
  const track = useJobs((s) => s.track);
  const convert = source !== undefined;
  const encryptedSource = convert && source.info !== undefined && source.info.encryption !== "none";
  const [form, setForm] = useState<CreateForm>(() => ({
    inputs: given,
    output: source ? convertOutput(source.path, convertFormat(source.path), source.atVersion) : defaultOutput(given, NEW_FORMAT),
    format: source ? convertFormat(source.path) : NEW_FORMAT,
    solid: true,
    password: "",
    encryption: "aes256",
    encryptHeaders: true,
    volumeSize: "",
    exclude: "",
    // An encrypted source stays encrypted, with its own password if it's known.
    ...(encryptedSource && source.password ? { password: source.password } : {}),
    // The recovery data chosen last, for a .bhive (docs/M17.md decision 2).
    recoveryData: lastRecoveryData(),
  }));
  const [decrypt, setDecrypt] = useState(false);
  const set = (patch: Partial<CreateForm>) => setForm((f) => ({ ...f, ...patch }));

  // Files dropped while the dialog is open arrive as new `given` inputs.
  useEffect(() => {
    setForm((f) => {
      const inputs = [...f.inputs, ...given.filter((g) => !f.inputs.includes(g))];
      return { ...f, inputs, output: f.output || defaultOutput(inputs, f.format) };
    });
  }, [given]);

  const a = applies(form, formats);
  const levels = useConfiguredLevels();
  const shownLevel = defaultLevel(a, levels);
  const configuredRecovery = useConfiguredRecoveryData();
  const args = useMemo(
    () => (source ? convertArgs(source, form, decrypt, formats) : createArgs(form, formats)),
    [source, form, decrypt, formats],
  );
  const protection = form.protection ?? NO_PROTECTION;
  // An encrypted .bhive converted into a .bhive keeps who can open it, unless new ways in are
  // chosen (docs/M14.md §3).
  const keepable = convert && encryptedBhive(source.info);
  const keeping = convert && a.protection && keepsWays(source, form);
  const check = a.protection && !keeping ? checkProtection(protection, form.password, startup().platform === "windows") : undefined;
  // Encryption is never dropped silently: an encrypted source keeps its ways in (a .bhive into a
  // .bhive), or needs a new password (or, for a .bhive, any way in), or the person's word that
  // its entries may go without one.
  const keepsEncryption = !encryptedSource || keeping || (a.password && form.password.length > 0) || (check !== undefined && check.ways > 0) || decrypt;
  const why = notReady({
    inputs: convert ? undefined : form.inputs,
    output: form.output,
    dropsEncryption: keepsEncryption ? undefined : source?.name,
    wayIn: a.password ? "password" : a.protection ? "way in" : undefined,
    format: form.format,
    problem: check?.problem,
  });
  const ready = why === undefined;

  const setInputs = (inputs: string[]) => setForm((f) => ({ ...f, inputs, output: f.output || defaultOutput(inputs, f.format) }));

  const browseOutput = async () => {
    const ext = form.format.split(".").pop() ?? form.format;
    const path = await pickOutput({ defaultPath: form.output || undefined, filters: [{ name: form.format, extensions: [ext] }] });
    if (path) set({ output: path });
  };

  const setFormat = (format: ArchiveFormatName) =>
    setForm((f) => ({
      ...f,
      format,
      method: undefined,
      level: undefined,
      threads: undefined,
      output: f.output ? (source ? apartFrom(source.path, withFormat(f.output, format)) : withFormat(f.output, format)) : f.output,
    }));

  const create = () => {
    if (a.recoveryData && form.recoveryData) rememberRecoveryData(form.recoveryData);
    if (source) {
      const title = t("job-converting", { name: source.name, output: baseName(form.output) });
      track("archive.convert", args as ArchiveConvertInput, { title, tab: source.id }).then(
        (out) => showRecoveryKey(out.path, out),
        (e) => toastError(e, title),
      );
    } else {
      const title = t("job-creating", { name: baseName(form.output) });
      track("archive.create", args as ArchiveCreateInput, { title }).then(
        (out) => showRecoveryKey(out.path, out),
        (e) => toastError(e, title),
      );
    }
    onClose();
  };

  const formatNames = formats?.create ?? ["zip", "7z", "tar"];
  const methodDefault = defaultMethod(form.format);

  return (
    <Dialog
      open
      onClose={onClose}
      title={source ? t("convert-title", { name: source.name }) : t("tabs-new")}
      className="w-[42rem]"
      footer={
        <>
          <CopyAsCli command={source ? "archive.convert" : "archive.create"} args={args} disabled={!ready} />
          <WhyDisabled id="create-why" why={why} />
          <Button onClick={onClose}>{t("dialog-cancel")}</Button>
          <Button variant="primary" onClick={create} disabled={!ready} aria-describedby={why ? "create-why" : undefined}>
            <PackagePlus /> {t(source ? "convert" : "create")}
          </Button>
        </>
      }
    >
      <div className="flex flex-col gap-3 pb-2">
        {note && (
          <p role="note" className="selectable rounded-[5px] border border-rule bg-paper px-3 py-2 text-[12px] text-muted">
            {note}
            <br />
            {t("create-instead")}
          </p>
        )}
        {/* The format first, then what goes in and where it's saved: Save as takes the format's
            extension, so a format chosen after it would rename what was just chosen. A
            conversion's source comes before it, as what's being converted. */}
        {source && (
          <Field label={t("convert-source")}>
            <p className="selectable truncate pt-1.5" title={source.path}>
              {source.path}
            </p>
          </Field>
        )}
        <Field label={t("info-format")} htmlFor="format">
          <Select id="format" value={form.format} onChange={(e) => setFormat(e.target.value as ArchiveFormatName)} className="w-full">
            {formatNames.map((f) => (
              <option key={f} value={f}>
                {f}
              </option>
            ))}
          </Select>
        </Field>
        {!source && <InputsField inputs={form.inputs} onChange={setInputs} />}
        <Field label={t("create-save-as")} htmlFor="output">
          <div className="flex gap-2">
            <Input id="output" className="flex-1" value={form.output} onChange={(e) => set({ output: e.target.value })} />
            <Button onClick={browseOutput}>{t("dialog-browse")}</Button>
          </div>
        </Field>
        {a.methods.length > 0 && (
          <Field label={t("column-method")} htmlFor="method">
            <Select
              id="method"
              className="w-40"
              value={form.method ?? ""}
              onChange={(e) => set({ method: (e.target.value || undefined) as MethodName | undefined, level: undefined })}
            >
              <option value="">{t("level-default", { level: methodDefault })}</option>
              {a.methods
                .filter((m) => m.id !== methodDefault)
                .map((m) => (
                  <option key={m.id} value={m.id}>
                    {m.id}
                  </option>
                ))}
            </Select>
          </Field>
        )}
        {a.level && shownLevel && (
          <Field
            label={t("create-level")}
            htmlFor="level"
            hint={form.level === undefined ? levelHint(shownLevel, levelLabel(a, shownLevel.value)) : undefined}
          >
            <div className="flex items-center gap-3">
              <input
                id="level"
                type="range"
                min={a.level.min}
                max={a.level.max}
                value={form.level ?? shownLevel.value}
                aria-valuetext={levelLabel(a, form.level ?? shownLevel.value)}
                onChange={(e) => set({ level: Number(e.target.value) })}
                className="w-56 shrink-0 accent-[var(--amber)]"
              />
              <span className={a.levelNames.length > 0 ? "w-16 shrink-0" : "tabular w-6 shrink-0"}>{levelLabel(a, form.level ?? shownLevel.value)}</span>
              <span className="text-[12px] text-muted">{levelNote(a, form.level ?? shownLevel.value)}</span>
            </div>
          </Field>
        )}
        {a.recoveryData && (
          <Field label={t("settings-recovery")} htmlFor="recovery-data" hint={recoveryHint(form.recoveryData, configuredRecovery)}>
            <Select
              id="recovery-data"
              className="w-40"
              value={form.recoveryData ?? configuredRecovery ?? "off"}
              onChange={(e) => set({ recoveryData: e.target.value })}
            >
              {amountOptions(configuredRecovery).map((o) => (
                <option key={o.id} value={o.id}>
                  {o.label}
                </option>
              ))}
            </Select>
          </Field>
        )}
        {a.solid && (
          <Field label={t("info-solid")}>
            <div className="pt-1">
              <Checkbox checked={form.solid} onChange={(solid) => set({ solid })} label={t("create-solid")} />
            </div>
          </Field>
        )}
        {a.threads && (
          <Field label={t("settings-threads")} htmlFor="threads" hint={t("create-threads-hint")}>
            <Input
              id="threads"
              type="number"
              min={0}
              className="w-24"
              value={form.threads ?? ""}
              onChange={(e) => set({ threads: e.target.value === "" ? undefined : Math.max(0, Number.parseInt(e.target.value, 10) || 0) })}
            />
          </Field>
        )}
        {a.password && (
          <Field label={t("slot-password")} htmlFor="new-password" hint={form.password ? undefined : t("create-password-hint")}>
            <Input id="new-password" type="password" autoComplete="new-password" value={form.password} onChange={(e) => set({ password: e.target.value })} />
            {form.password && a.encryption && (
              <Select aria-label={t("info-encryption")} value={form.encryption} onChange={(e) => set({ encryption: e.target.value as EncryptionName })} className="w-72">
                <option value="aes256">AES-256</option>
                <option value="zipcrypto">{t("create-zipcrypto")}</option>
              </Select>
            )}
            {form.password && a.encryptHeaders && (
              <Checkbox checked={form.encryptHeaders} onChange={(encryptHeaders) => set({ encryptHeaders })} label={t("create-encrypt-names")} />
            )}
            {form.password && <WeakerThanBhive format={form.format} onBhive={() => setFormat("bhive")} />}
          </Field>
        )}
        {a.protection && (
          <>
            {keepable && (
              <Field label={t("convert-who-can-open")} htmlFor="ways" hint={keeping ? t("convert-keeps-ways-hint", { name: source.name }) : undefined}>
                <Select id="ways" className="w-72" value={form.newWays ? "new" : "keep"} onChange={(e) => set({ newWays: e.target.value === "new" })}>
                  <option value="keep">{keepLabel(source)}</option>
                  <option value="new">{t("convert-new-ways")}</option>
                </Select>
              </Field>
            )}
            {!keeping && (
              <>
                <NewPasswordField
                  id="new-password"
                  value={form.password}
                  onChange={(password) => set({ password })}
                  strength={protection.strength}
                  onStrength={(strength) => set({ protection: { ...protection, strength } })}
                />
                <ProtectionFields id="protect" value={protection} onChange={(p) => set({ protection: p })} password={form.password} />
              </>
            )}
            <SignWithField id="sign" value={form.sign ?? []} onChange={(sign) => set({ sign })} />
          </>
        )}
        {encryptedSource && !keeping && !(a.password && form.password) && !(check && check.ways > 0) && (
          <Field label={t("info-encryption")}>
            <div className="pt-1">
              <Checkbox checked={decrypt} onChange={setDecrypt} label={t("convert-decrypt", { name: source.name })} />
            </div>
            <p className="text-[12px] text-muted">
              {a.password ? t("convert-or-password") : a.protection ? t("convert-or-way") : t("convert-cant-encrypt", { format: form.format })}
            </p>
          </Field>
        )}
        <Field label={t("create-volumes")} htmlFor="volume" hint={t("create-volumes-hint")}>
          <Input id="volume" className="w-32" value={form.volumeSize} onChange={(e) => set({ volumeSize: e.target.value })} placeholder={t("create-volumes-none")} />
        </Field>
        <Field label={t("create-exclude")} htmlFor="exclude" hint={t("create-exclude-hint")}>
          <Textarea id="exclude" value={form.exclude} onChange={(e) => set({ exclude: e.target.value })} rows={2} />
        </Field>
      </div>
    </Dialog>
  );
}
