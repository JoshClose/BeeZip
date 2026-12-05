// Name encodings (docs/M5.md §6, §8.4): how names an archive stores as bytes are read. A tab
// can choose one; otherwise the engine uses `[names] encoding` from the settings.
import type { NameEncoding } from "../gen/commands";
import { t } from "./i18n";

/** In the order the lists show them; each is named by `encoding-<id>` in app.ftl. */
const IDS: NameEncoding[] = [
  "auto",
  "utf-8",
  "cp437",
  "cp850",
  "cp852",
  "cp866",
  "cp932",
  "euc-jp",
  "cp936",
  "gb18030",
  "cp950",
  "cp949",
  "cp874",
  "cp1250",
  "cp1251",
  "cp1252",
  "cp1253",
  "cp1254",
  "cp1255",
  "cp1256",
  "cp1257",
  "cp1258",
  "koi8-r",
  "koi8-u",
  "iso-8859-1",
  "iso-8859-2",
  "iso-8859-5",
  "iso-8859-7",
];

/** The encodings and their names in the language shown. */
export function nameEncodings(): { id: NameEncoding; label: string }[] {
  return IDS.map((id) => ({ id, label: encodingLabel(id) }));
}

export function encodingLabel(id: NameEncoding): string {
  return IDS.includes(id) ? t(`encoding-${id}`) : id;
}
