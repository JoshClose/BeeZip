// The pseudo-language check (docs/M19.md §3.6): a screen rendered in it shows every phrase
// bracketed, so text without brackets is English left in the code. Each test file checks the
// screens it renders, with its own fixtures; the language goes back to English after each test
// (setup.ts).
import { PSEUDO, setLanguage } from "../lib/i18n";

/** Shows the app in the pseudo-language from here on, in this test. */
export async function inPseudo(): Promise<void> {
  await setLanguage(PSEUDO);
}

/**
 * The text a screen shows that isn't a phrase of the pseudo-language: text nodes, and the
 * labels, titles and placeholders people read. Each phrase is bracketed, and values inside one
 * are part of it. Text without letters (sizes' digits, `·`, `/`) passes, and so does `data`:
 * the names, paths and other values the screen shows as they are.
 */
export function untranslated(root: ParentNode, data: (string | RegExp)[] = []): string[] {
  const found: string[] = [];
  const passes = (s: string) => {
    const text = s.trim();
    return /^\[.*\]$/s.test(text) || !/\p{L}/u.test(text) || data.some((d) => (typeof d === "string" ? text === d : d.test(text)));
  };
  const walker = document.createTreeWalker(root as Node, NodeFilter.SHOW_TEXT);
  for (let node = walker.nextNode(); node; node = walker.nextNode()) {
    const text = node.textContent ?? "";
    // A <style> or <script> isn't read.
    if (node.parentElement?.closest("style, script")) continue;
    if (!passes(text)) found.push(text.slice(0, 160));
  }
  for (const el of root.querySelectorAll("[aria-label], [title], [placeholder]")) {
    for (const attr of ["aria-label", "title", "placeholder"]) {
      const value = el.getAttribute(attr);
      if (value && !passes(value)) found.push(`${attr}=${value}`);
    }
  }
  return found;
}
