// The app's text (docs/M19.md): phrases from locales/en/app.ftl, the pseudo-language that finds
// text left out of it, and how errors show in a language other than English.
import { render } from "@testing-library/react";
import { afterEach, describe, expect, it } from "vitest";
import { Welcome } from "../features/welcome/Welcome";
import { ENGLISH, errorParts, errorText, language, LANGUAGES, listOf, listOr, PSEUDO, pseudoText, pseudoWrap, sentences, setLanguage, t } from "../lib/i18n";
import { withoutHint } from "../lib/recovery";
import { untranslated } from "./pseudo";

afterEach(async () => {
  await setLanguage(ENGLISH);
});

describe("phrases", () => {
  it("come from English's app.ftl, with their values", () => {
    expect(t("welcome-drop-here")).toBe("Drop files here");
    expect(t("settings-load-failed", { error: "denied" })).toBe("Couldn't read the settings: denied");
    expect(t("explorer-preview-skipped", { count: 1, types: ".zip" })).toBe(".zip keeps its preview from another app.");
    expect(t("explorer-preview-skipped", { count: 2, types: ".zip, .7z" })).toBe(".zip, .7z keep their preview from another app.");
    expect(t("settings-language-system", { platform: "windows", name: "English" })).toBe("Same as Windows (English)");
  });

  it("fail a test when the phrase isn't there, or misses a value", () => {
    expect(() => t("no-such-phrase")).toThrow(/no-such-phrase/);
    expect(() => t("settings-load-failed")).toThrow(/settings-load-failed/);
  });

  it("list English first, each language named in itself", () => {
    expect(LANGUAGES[0]).toEqual({ tag: "en", name: "English" });
    expect(new Set(LANGUAGES.map((l) => l.tag)).size).toBe(LANGUAGES.length);
  });

  it("join lists as the language does, English without a comma before its last and", () => {
    expect(listOf([".zst"])).toBe(".zst");
    expect(listOf([".gz", ".tar.gz", ".cpio.gz"])).toBe(".gz, .tar.gz and .cpio.gz");
  });

  it("set Latin-script names apart in a Thai list, which joins Thai words with no space", async () => {
    await setLanguage("th");
    expect(listOf(["zip", "SquashFS"])).toBe("zip และ SquashFS");
    expect(listOf([".zst", ".tar.zst", ".cpio.zst"])).toBe(".zst .tar.zst และ .cpio.zst");
    expect(listOf(["ไฟล์", "โฟลเดอร์"])).toBe("ไฟล์และโฟลเดอร์");
    expect(listOr(["zip", "7z"])).toBe("zip หรือ 7z");
  });

  it("show English for a language BeeZip doesn't have", async () => {
    await setLanguage("xx");
    expect(language()).toBe(ENGLISH);
    expect(document.documentElement.lang).toBe(ENGLISH);
  });
});

describe("the pseudo-language", () => {
  it("accents the words but not the values, as Rust's does", async () => {
    expect(pseudoWrap(pseudoText("Extract here"))).toBe("[Éẋţŕáçţ ĥéŕé·····]");
    await setLanguage(PSEUDO);
    expect(language()).toBe(PSEUDO);
    expect(t("settings-load-failed", { error: "denied" })).toBe("[Çöûļðñ'ţ ŕéáð ţĥé šéţţîñĝš: denied··············]");
  });

  // The other screens: pseudoApp.test.tsx, and each dialog's own test file.
  it("leaves no English on the welcome screen", async () => {
    await setLanguage(PSEUDO);
    const { container } = render(<Welcome dragging={false} onOpen={() => {}} onNew={() => {}} onSettings={() => {}} />);
    const english = untranslated(container);
    expect(english).toEqual([]);
  });
});

describe("errors", () => {
  const corrupt = { code: "Corrupt" as const, message: "bad CRC in a.txt" };

  it("show their message in English", () => {
    expect(errorParts(corrupt)).toEqual({ text: "bad CRC in a.txt" });
    expect(errorText(corrupt)).toBe("bad CRC in a.txt");
  });

  it("show their code's sentence in another language, the message as the detail", async () => {
    await setLanguage(PSEUDO);
    expect(errorParts(corrupt)).toEqual({ text: "[Ţĥé áŕçĥîṽé îš ðáɱáĝéð.··········]", detail: "bad CRC in a.txt" });
  });

  it("show their own phrase where they have one", () => {
    const e = { code: "Io" as const, message: "Couldn't read the settings: x", text: { id: "settings-load-failed", args: { error: "x" } } };
    expect(errorText(e)).toBe("Couldn't read the settings: x");
  });

  it("show a phrase among a phrase's values, as the recovery data's words add to an error's own", async () => {
    const own = { id: "error-test-damaged", args: { count: 1, what: "a.txt: bad CRC" } };
    const e = {
      code: "Corrupt" as const,
      message: "1 damaged entry (a.txt: bad CRC). The archive has recovery data, which may mend it: `beezip repair a.bhive`",
      text: { id: "error-recovery-may-mend", args: { error: own, command: "`beezip repair a.bhive`" } },
    };
    // English reads as the message does.
    expect(errorText(e)).toBe(e.message);
    // Beside the app's own Repair…, the error is what it was before the pointer.
    const without = withoutHint(e) as typeof e;
    expect(without.text).toEqual(own);
    expect(errorText(without)).toBe("1 damaged entry (a.txt: bad CRC)");
    expect(errorText(withoutHint({ ...e, text: { ...e.text, args: { ...e.text.args, error: "bad" } } }) as typeof e)).toBe("1 damaged entry (a.txt: bad CRC)");
    await setLanguage(PSEUDO);
    // The error's own phrase, bracketed, inside the recovery data's.
    expect(errorText(e)).toMatch(/^\[\[1 ðáɱáĝéð éñţŕý \(a\.txt: bad CRC\)·+\]\. Ţĥé /);
  });
});

describe("sentences", () => {
  it("puts a space between sentences, but none after a full-width full stop", () => {
    expect(sentences([])).toBe("");
    expect(sentences(["One.", "Two."])).toBe("One. Two.");
    expect(sentences(["一。", "二。", "Three."])).toBe("一。二。Three.");
    expect(sentences(["何？", "はい！", "x"])).toBe("何？はい！x");
  });
});

describe("a phrase from Rust", () => {
  it("writes its sizes, given in bytes, as the language writes sizes", () => {
    const text = { id: "error-recovery-mends", args: { error: "Bad", places: 2, size: 480 * 1024, command: "`beezip repair a.bhive`" } };
    expect(errorText({ code: "Corrupt", message: "Bad. It is damaged…", text })).toBe(
      "Bad. It is damaged in 2 places (480 KiB), and the recovery data can mend it: `beezip repair a.bhive`",
    );
  });
});
