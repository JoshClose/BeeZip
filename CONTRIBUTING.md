# Contributing to BeeZip

Bug reports, fixes and translations are welcome. Open an issue or a pull request on GitHub.
[README.md](README.md#building) has how to build BeeZip and run its tests.

## Translations

BeeZip's app, Explorer's menu, the preview pane and the installer are translated. The command
line, the website and the docs are in English. Claude (an AI) made each translation, so a
phrase may read oddly or use another word than your language's Windows does. Corrections are
welcome.

### Correcting a phrase

Each language is a folder in [`locales/`](locales), named by its language tag (`de`, `pt-BR`,
`zh-Hans`), with up to three files:

| File | What it holds |
|---|---|
| `app.ftl` | The app's windows: the main window, its dialogs and Settings, and the job windows Explorer's menu opens. |
| `shell.ftl` | Explorer's menu, the preview pane, and the names of file types ("ZIP archive"), which Explorer's Type column and the packages show too. |
| `setup.ftl` | What Windows, macOS and Linux show of BeeZip outside its windows: its description in Windows' Settings and the Microsoft Store package, and Linux's app menus. |

Find the phrase, change the text after its `=`, and open a pull request. On GitHub you can do
all of it in the browser: open the file, click the pencil, and propose the change.

The files are in [Fluent](https://projectfluent.org/fluent/guide/), Mozilla's format:

```ftl
# A comment says where the phrase shows, or what to keep.
welcome-drop-here = Drop files here

# { $error } is a value BeeZip fills in: keep it, and move it where your language needs it.
settings-load-failed = Couldn't read the settings: { $error }

# A plural: one variant for each of your language's plural categories (zero, one, two, few,
# many, other), and * on the one used otherwise.
explorer-preview-skipped = { $count ->
    [one] { $types } keeps its preview from another app.
   *[other] { $types } keep their preview from another app.
}
```

- **Keep the id** (before the `=`) and every `{ $value }` the English phrase has. A phrase may
  leave out none of them, and use no others.
- **Plurals and other choices** (`{ $count -> … }`, `{ $platform -> … }`) may have the variants
  your language needs, not only English's.
- **Terms** (`-name = …`) at the top of a file are that language's own glossary: the words it
  uses for archive, extract, compress and the like. Change a term, and every phrase that uses
  it changes.
- **Windows' own words:** where BeeZip names something of Windows' (Settings → Apps → Default
  apps, Explorer's Extract all), use the name Windows shows in your language.

### Adding a language

Copy `locales/en/` to a folder named by your language's tag, add the language to
[`locales/languages.json`](locales/languages.json) with its name written in itself
("Deutsch", "日本語"), and translate each phrase. Right-to-left languages need the layout
mirrored too, which BeeZip doesn't do yet. Translate the Microsoft Store listing too, from
[`packaging/store/listing/en.md`](packaging/store/listing/en.md) to `<tag>.md` beside it, keeping
its `## Field` headings.

The installer's own pages (its buttons, and the questions it asks before replacing an older
version) are NSIS's and Tauri's, which have their own translations. `xtask/src/locales.rs` names
the new language for NSIS (and for Linux, where its locale name isn't the tag's), and
`crates/beezip-i18n/src/number.rs` says how it writes numbers in Explorer's menu and the preview
pane, as `Intl.NumberFormat` writes them in the app. Where Tauri has no text in it (Polish, for
one), `packaging/windows/nsis/<Language>.nsh` gives Tauri's `LangString`s in it, and `cargo
xtask dist` says so when it's missing.

### Checks

`cargo xtask i18n --check` runs on every pull request. It fails when a file doesn't parse, when
a language lacks a phrase English has or has one English doesn't, or when a phrase uses other
values than English's. A phrase a language lacks shows in English.

### For changes to the code

English (`locales/en/`) is the source. A pull request that adds or changes text in English
translates it into every language too, so no language falls behind. When a phrase's meaning
changes, give it a new id: an old translation must not keep an old meaning under the same id.
The app asks for a phrase with `t("id", { values })`, or `useT()` in a component, which shows
the change at once when the language does. Rust asks with `beezip_i18n::Strings`
(`words.get("id")`, `words.format("id", &[("name", value.into())])`); the check finds an id it
names that English doesn't have. Debug builds offer a pseudo-language in Settings
(English accented, longer and bracketed) that shows any text left in English, and any that
gets cut off.
