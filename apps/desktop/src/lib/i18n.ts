// The app's text in the person's language (docs/M19.md §3): Fluent files at the repository's
// root, `locales/<tag>/app.ftl`, English the source. English is in the bundle; another language
// is loaded when chosen. A phrase that language lacks shows in English.
import { FluentBundle, FluentResource, type FluentVariable } from "@fluent/bundle";
import { create } from "zustand";
import type { CmdError, Text } from "../gen/commands";
import english from "../../../../locales/en/app.ftl?raw";
// format.ts imports this module too; each only calls the other's functions after both loaded.
import { formatSize } from "./format";
import languageList from "../../../../locales/languages.json";

export const ENGLISH = "en";
/** The pseudo-language (§3.6): English accented, longer and bracketed. Debug builds only. */
export const PSEUDO = "qps-ploc";

const DIR = "../../../../locales";

/** Each other language's `app.ftl`, loaded when it's chosen; English's is in the bundle. */
const files = import.meta.glob<string>(["../../../../locales/*/app.ftl", "!../../../../locales/en/app.ftl"], {
  query: "?raw",
  import: "default",
});

/** A language BeeZip has: its tag and its name, in itself ("Deutsch"). */
export type Language = { tag: string; name: string };

/** The languages in `locales/`, English first. */
export const LANGUAGES: Language[] = languageList;

/** A phrase's values: `{ $name }`, `{ $count }`. One given as `undefined` or `null` (a field the
 * engine left out) shows as nothing; one not given at all is a mistake, which fails a test. */
export type Values = Record<string, FluentVariable | null | undefined>;

function given(values: Values | undefined): Record<string, FluentVariable> | undefined {
  if (!values) return undefined;
  const out: Record<string, FluentVariable> = {};
  for (const [k, v] of Object.entries(values)) out[k] = v ?? "";
  return out;
}

function bundleOf(tag: string, text: string, pseudo = false): FluentBundle {
  // Left to right only, for now (decision 12): no isolation marks around values.
  const bundle = new FluentBundle(pseudo ? ENGLISH : tag, {
    useIsolating: false,
    transform: pseudo ? pseudoText : undefined,
  });
  bundle.addResource(new FluentResource(text));
  return bundle;
}

/** The chosen language's bundle, then English's. */
let bundles: FluentBundle[] = [bundleOf(ENGLISH, english)];
let pseudo = false;

/** The language shown; components re-render when it changes ({@link useT}). */
export const useLanguage = create<{ language: string }>(() => ({ language: ENGLISH }));

const testing = import.meta.env.MODE === "test";

/**
 * The phrase `id` in the language shown, with its values. One no file has shows as its id (and
 * fails a test); `cargo xtask i18n --check` finds ids the code uses that English lacks.
 */
export function t(id: string, values?: Values): string {
  for (const bundle of bundles) {
    const message = bundle.getMessage(id);
    if (!message?.value) continue;
    const errors: Error[] = [];
    const text = bundle.formatPattern(message.value, given(values), errors);
    if (testing && errors.length > 0) throw new Error(`${id}: ${errors.map(String).join("; ")}`);
    return pseudo ? pseudoWrap(text) : text;
  }
  if (testing) throw new Error(`no phrase \`${id}\` in locales/en/app.ftl`);
  return id;
}

/** Whether the language shown, or English, has the phrase `id`. */
export function has(id: string): boolean {
  return bundles.some((b) => b.hasMessage(id));
}

/** {@link t}, for a component, which then re-renders when the language changes. */
export function useT(): typeof t {
  useLanguage((s) => s.language);
  return t;
}

/** The language shown now. */
export function language(): string {
  return useLanguage.getState().language;
}

/**
 * Shows `tag`'s text: one of {@link LANGUAGES}, or {@link PSEUDO}; any other shows English. The
 * page's `lang` follows, which picks the right glyphs for Japanese and Chinese.
 */
export async function setLanguage(tag: string): Promise<void> {
  let shown = ENGLISH;
  if (tag === PSEUDO) {
    bundles = [bundleOf(ENGLISH, english, true)];
    pseudo = true;
    shown = PSEUDO;
  } else {
    const load = tag === ENGLISH ? undefined : files[`${DIR}/${tag}/app.ftl`];
    const own = load ? [bundleOf(tag, await load())] : [];
    bundles = [...own, bundleOf(ENGLISH, english)];
    pseudo = false;
    if (load) shown = tag;
  }
  document.documentElement.lang = shown === PSEUDO ? ENGLISH : shown;
  useLanguage.setState({ language: shown });
}

/** What an error shows (§3.3): its phrase, or else its message in English, or else, in
 * another language, the sentence for its code with the English message as the detail. */
export function errorParts(e: Pick<CmdError, "code" | "message" | "text">): { text: string; detail?: string } {
  if (e.text && has(e.text.id)) return { text: phrase(e.text) };
  if (language() === ENGLISH) return { text: e.message };
  return { text: t(`error-${e.code}`), detail: e.message };
}

/** Values a phrase from Rust gives in bytes, written as sizes the language's way. */
const SIZES = new Set(["size", "run"]);

/** A phrase from Rust, with any phrase among its values (an error's own, which the recovery
 * data's words add to) shown in its place, and its sizes written as the language writes them. */
export function phrase(text: Text): string {
  const values = Object.fromEntries(
    Object.entries(text.args).map(([k, v]) => [k, typeof v === "object" ? phrase(v) : SIZES.has(k) && typeof v === "number" ? formatSize(v) : v]),
  );
  return t(text.id, values);
}

/** {@link errorParts} on one line. */
export function errorText(e: Pick<CmdError, "code" | "message" | "text">): string {
  const { text, detail } = errorParts(e);
  return detail ? t("error-with-detail", { text, detail }) : text;
}

const FROM = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
const TO = [..."áƀçðéƒĝĥîĵķļɱñöþǫŕšţûṽŵẋýžÅƁÇÐÉƑĜĤÎĴĶĻṀÑÖÞǪŔŠŢÛṼŴẊÝŽ"];

/** The pseudo-language's letters, as Rust's `beezip_i18n::pseudo_text`: each ASCII letter accented. */
export function pseudoText(s: string): string {
  return [...s].map((c) => (FROM.includes(c) ? TO[FROM.indexOf(c)] : c)).join("");
}

/** A pseudo-language phrase, as Rust's `beezip_i18n::pseudo_wrap`: bracketed, 40% longer. */
export function pseudoWrap(s: string): string {
  return `[${s}${"·".repeat(Math.ceil(([...s].length * 2) / 5))}]`;
}

/** The locale lists and numbers are written in: the language shown, and British English for
 * English and the pseudo-language, which BeeZip's English follows. */
function locale(): string {
  const shown = language();
  return shown === ENGLISH || shown === PSEUDO ? "en-GB" : shown;
}

/** "a", "a and b", "a, b and c", as the language shown joins a list (English without the
 * comma before "and", as BeeZip writes it). */
export function listOf(items: string[]): string {
  return joined(new Intl.ListFormat(locale(), { style: "long", type: "conjunction" }), items);
}

/** A list in `format`'s words. Thai writes no space between words ("ไฟล์และโฟลเดอร์"), and
 * `Intl`'s Thai list has none, but Thai sets a name in Latin letters apart with a space
 * ("zip และ SquashFS"): a word of the list's own gets one beside such a name (docs/M21.md). */
function joined(format: Intl.ListFormat, items: string[]): string {
  if (language() !== "th") return format.format(items);
  const thai = (c: string | undefined) => c === undefined || /\p{Script=Thai}/u.test(c);
  const parts = format.formatToParts(items);
  return parts
    .map((part, i) => {
      if (part.type !== "literal") return part.value;
      let words = part.value;
      if (!thai(parts[i - 1]?.value.at(-1)) && !words.startsWith(" ")) words = ` ${words}`;
      if (!thai(parts[i + 1]?.value.at(0)) && !words.endsWith(" ")) words = `${words} `;
      return words;
    })
    .join("");
}

/** Sentences one after another: a space between them, except after a full-width full stop,
 * question or exclamation mark, as Chinese and Japanese write them ("…。…"). */
export function sentences(items: string[]): string {
  return items.reduce((all, s) => (all === "" ? s : /[。！？]$/u.test(all) ? all + s : `${all} ${s}`), "");
}

/** "a or b", "a, b or c", likewise. */
export function listOr(items: string[]): string {
  return joined(new Intl.ListFormat(locale(), { style: "long", type: "disjunction" }), items);
}

/** A number as the language shown writes it: `1,234.5` in English, `1 234,5` in French. */
export function formatNumber(n: number, options?: Intl.NumberFormatOptions): string {
  return new Intl.NumberFormat(locale(), options).format(n);
}

/** The locale dates are written in: in English, the system's own (as before translations), and
 * otherwise the language shown. */
export function dateLocale(): string | undefined {
  const shown = language();
  return shown === ENGLISH || shown === PSEUDO ? undefined : shown;
}
