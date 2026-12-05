//! BeeZip's translations (docs/M19.md): which language to show, and the text in it.
//!
//! The text is in `locales/<tag>/`, in Fluent's format, English (`en`) the source:
//! - `app.ftl`: the app's windows, which its page reads itself; and the app's Rust side.
//! - `shell.ftl`: Explorer's menu, the preview pane, and the names of file types, which
//!   Explorer's Type column and the packages show too.
//! - `setup.ftl`: the installer and the packages.
//!
//! Each binary embeds the files it reads ([`Domain`]). A phrase a language lacks shows in English.

mod number;
mod system;

use std::{
    borrow::Cow,
    sync::{Arc, Mutex, OnceLock},
};

use fluent_bundle::{FluentArgs, FluentResource, FluentValue, concurrent::FluentBundle};
use unic_langid::LanguageIdentifier;

include!(concat!(env!("OUT_DIR"), "/locales.rs"));

/// English: the source, and what every other language falls back to.
pub const ENGLISH: &str = "en";

/// The pseudo-language, in debug builds only (docs/M19.md §3.6): English, every letter accented,
/// longer and in brackets, so that text left in English and text cut off both show.
pub const PSEUDO: &str = "qps-ploc";

/// What `[desktop] language` holds when it follows the system.
pub const SYSTEM: &str = "system";

/// Every language BeeZip has, by tag, English first.
pub fn languages() -> &'static [&'static str] {
    TAGS
}

/// The system's display languages, most preferred first, as it gives them (`de-DE`, `zh-Hant-TW`).
pub fn system_languages() -> Vec<String> {
    system::languages()
}

/// The first of `wanted` BeeZip has, by [`matching`]; English when it has none of them.
pub fn best(wanted: &[impl AsRef<str>]) -> &'static str {
    best_in(TAGS, wanted)
}

/// The language `[desktop] language` means: a language BeeZip has, or the system's ([`best`] of
/// [`system_languages`]) for `system` and for one it doesn't have. The pseudo-language only in
/// debug builds.
pub fn resolve(setting: &str) -> &'static str {
    resolve_in(TAGS, setting, &system_languages())
}

/// The language BeeZip has for `tag` (docs/M19.md §3.2): the same tag, or the one language with
/// its language subtag (`de-AT` gets `de`, `sr-Cyrl-RS` gets `sr-Latn`). Where it has several,
/// the script decides, given or as the region writes it (`zh-TW` gets `zh-Hant`, `zh-CN` gets
/// `zh-Hans`), then the region: Brazil and plain `pt` get `pt-BR`, Portugal and the other
/// countries `pt-PT` (docs/M21.md §3.2). Norwegian `no` and Nynorsk `nn` get Bokmål, `nb`. POSIX
/// locale names work too (`de_DE.UTF-8`, `sr_RS@latin`).
pub fn matching(tag: &str) -> Option<&'static str> {
    matching_in(TAGS, tag)
}

fn resolve_in(
    available: &'static [&'static str],
    setting: &str,
    system: &[String],
) -> &'static str {
    if setting == PSEUDO && cfg!(debug_assertions) {
        return PSEUDO;
    }
    if setting != SYSTEM
        && let Some(lang) = matching_in(available, setting)
    {
        return lang;
    }
    best_in(available, system)
}

fn best_in(available: &'static [&'static str], wanted: &[impl AsRef<str>]) -> &'static str {
    wanted
        .iter()
        .find_map(|w| matching_in(available, w.as_ref()))
        .unwrap_or(ENGLISH)
}

fn matching_in(available: &'static [&'static str], tag: &str) -> Option<&'static str> {
    let tag = tag.trim().replace('_', "-");
    let tag = tag.split(['.', '@']).next().unwrap_or_default();
    if let Some(same) = available.iter().find(|a| a.eq_ignore_ascii_case(tag)) {
        return Some(same);
    }
    let mut wanted: LanguageIdentifier = tag.parse().ok()?;
    if matches!(wanted.language.as_str(), "no" | "nn") {
        wanted.language = "nb".parse().ok()?;
    }
    let same_language: Vec<(&'static str, LanguageIdentifier)> = available
        .iter()
        .filter_map(|a| Some((*a, a.parse::<LanguageIdentifier>().ok()?)))
        .filter(|(_, l)| l.language == wanted.language)
        .collect();
    let script = wanted
        .script
        .map(|s| s.as_str().to_owned())
        .or_else(|| likely_script(&wanted));
    let region = likely_region(&wanted);
    let pick = match same_language.as_slice() {
        [] => None,
        [one] => Some(one),
        many => many
            .iter()
            .find(|(_, l)| script.is_some() && l.script.map(|s| s.as_str().to_owned()) == script)
            .or_else(|| {
                many.iter().find(|(_, l)| {
                    region.is_some() && l.region.map(|r| r.as_str().to_owned()) == region
                })
            })
            .or_else(|| many.first()),
    };
    pick.map(|(a, _)| *a)
}

/// The script a language is written in where BeeZip has it in more than one: Chinese is written
/// in Traditional characters in Taiwan, Hong Kong and Macao, and Simplified elsewhere.
fn likely_script(l: &LanguageIdentifier) -> Option<String> {
    (l.language.as_str() == "zh").then(|| {
        match l.region.as_ref().map(|r| r.as_str()) {
            Some("TW" | "HK" | "MO") => "Hant",
            _ => "Hans",
        }
        .to_owned()
    })
}

/// The region whose form of a language suits a reader where BeeZip has it in more than one:
/// Portuguese is written as Brazil writes it in Brazil, and as Portugal does elsewhere (Angola,
/// Mozambique…). Plain `pt` gets Brazil's, which most readers write.
fn likely_region(l: &LanguageIdentifier) -> Option<String> {
    let region = l.region.as_ref().map(|r| r.as_str().to_owned());
    if l.language.as_str() == "pt" {
        return Some(match region.as_deref() {
            None | Some("BR") => "BR".to_owned(),
            Some(_) => "PT".to_owned(),
        });
    }
    region
}

/// Which of each language's files a binary reads.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Domain {
    /// `app.ftl`: the app's Rust side (its native dialogs, the update's messages).
    App,
    /// `shell.ftl`: Explorer's menu and the preview pane.
    Shell,
    /// `setup.ftl`: the installer, the packages, the names of file types.
    Setup,
}

impl Domain {
    fn files(self) -> &'static [(&'static str, &'static str)] {
        match self {
            Self::App => APP,
            Self::Shell => SHELL,
            Self::Setup => SETUP,
        }
    }
}

/// A value a phrase takes: `{ $name }`, `{ $count }`.
#[derive(Debug, Clone, PartialEq)]
pub enum Arg<'a> {
    Text(Cow<'a, str>),
    Number(f64),
}

impl<'a> From<&'a str> for Arg<'a> {
    fn from(s: &'a str) -> Self {
        Self::Text(Cow::Borrowed(s))
    }
}

impl From<String> for Arg<'_> {
    fn from(s: String) -> Self {
        Self::Text(Cow::Owned(s))
    }
}

macro_rules! number_arg {
    ($($t:ty),*) => {$(
        impl From<$t> for Arg<'_> {
            #[allow(clippy::cast_precision_loss, clippy::cast_lossless)]
            fn from(n: $t) -> Self {
                Self::Number(n as f64)
            }
        }
    )*};
}
number_arg!(u8, u16, u32, u64, usize, i32, i64, f64);

/// The text of `language` for `domain`, made once per process and shared: Explorer asks for the
/// menu on every right-click.
pub fn shared(language: &str, domain: Domain) -> Arc<Strings> {
    type Made = Vec<(String, Domain, Arc<Strings>)>;
    static MADE: OnceLock<Mutex<Made>> = OnceLock::new();
    let mut made = MADE
        .get_or_init(Mutex::default)
        .lock()
        .unwrap_or_else(std::sync::PoisonError::into_inner);
    if let Some((_, _, s)) = made.iter().find(|(l, d, _)| l == language && *d == domain) {
        return Arc::clone(s);
    }
    let strings = Arc::new(Strings::new(language, domain));
    made.push((language.to_owned(), domain, Arc::clone(&strings)));
    strings
}

/// One language's text for a [`Domain`], with English behind it.
pub struct Strings {
    language: &'static str,
    /// The language's, then English's.
    bundles: Vec<FluentBundle<FluentResource>>,
    pseudo: bool,
    /// How the language writes numbers (`number.rs`).
    style: usize,
}

impl std::fmt::Debug for Strings {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.debug_struct("Strings")
            .field("language", &self.language)
            .finish_non_exhaustive()
    }
}

impl Strings {
    /// The text of `language`, one of [`languages`] or [`PSEUDO`]; English for any other.
    pub fn new(language: &str, domain: Domain) -> Self {
        Self::from_files(language, domain.files())
    }

    fn from_files(language: &str, files: &'static [(&'static str, &'static str)]) -> Self {
        let pseudo = language == PSEUDO;
        let file = |tag: &str| files.iter().find(|(t, _)| *t == tag).map(|(_, text)| *text);
        let chosen = files
            .iter()
            .find(|(t, _)| !pseudo && *t == language && *t != ENGLISH);
        let shown = if pseudo {
            PSEUDO
        } else {
            chosen.map_or(ENGLISH, |(t, _)| *t)
        };
        // English behind a language writes its numbers as that language does.
        let style = number::style_of(shown);
        let mut bundles = Vec::new();
        if let Some((tag, text)) = chosen {
            bundles.extend(bundle(tag, text, false, style));
        }
        if let Some(text) = file(ENGLISH) {
            bundles.extend(bundle(ENGLISH, text, pseudo, style));
        }
        Self {
            language: shown,
            bundles,
            pseudo,
            style,
        }
    }

    /// `value` as the language writes it, with exactly `fraction_digits` digits after the
    /// separator: `1,234.5`, `1.234,5`.
    pub fn number(&self, value: f64, fraction_digits: usize) -> String {
        number::write(self.style, value, fraction_digits, fraction_digits, true)
    }

    /// The language shown.
    pub fn language(&self) -> &'static str {
        self.language
    }

    /// Whether the language, or English behind it, has the phrase `id`.
    pub fn has(&self, id: &str) -> bool {
        self.bundles.iter().any(|b| b.has_message(id))
    }

    /// The phrase `id`, which takes no values.
    pub fn get(&self, id: &str) -> String {
        self.format(id, &[])
    }

    /// The phrase `id` with its values. A phrase no file has is its id, so it shows, and the
    /// check (`cargo xtask i18n --check`) finds it.
    pub fn format(&self, id: &str, args: &[(&str, Arg<'_>)]) -> String {
        let mut values = FluentArgs::new();
        for (name, arg) in args {
            match arg {
                Arg::Text(s) => values.set(*name, FluentValue::from(s.as_ref())),
                Arg::Number(n) => values.set(*name, FluentValue::from(*n)),
            }
        }
        for b in &self.bundles {
            if let Some(pattern) = b.get_message(id).and_then(|m| m.value()) {
                let mut errors = Vec::new();
                let text = b.format_pattern(pattern, Some(&values), &mut errors);
                return if self.pseudo {
                    pseudo_wrap(&text)
                } else {
                    text.into_owned()
                };
            }
        }
        id.to_owned()
    }
}

fn bundle(
    tag: &str,
    text: &'static str,
    pseudo: bool,
    style: usize,
) -> Option<FluentBundle<FluentResource>> {
    let lang: LanguageIdentifier = tag.parse().ok()?;
    let mut b = FluentBundle::new_concurrent(vec![lang]);
    // Left to right only, for now (docs/M19.md §8, decision 12): no isolation marks around values.
    b.set_use_isolating(false);
    b.set_formatter(Some(number::formatter_for(style)));
    if pseudo {
        b.set_transform(Some(pseudo_text));
    }
    let resource = FluentResource::try_new(text.to_owned()).unwrap_or_else(|(r, _)| r);
    // A phrase given twice keeps its first; the check refuses such files.
    let _ = b.add_resource(resource);
    Some(b)
}

/// The pseudo-language's letters: each ASCII letter accented, the rest as it is. The app's
/// page does the same (apps/desktop/src/lib/i18n.ts).
pub fn pseudo_text(s: &str) -> Cow<'_, str> {
    Cow::Owned(s.chars().map(accent).collect())
}

/// A pseudo-language phrase: in brackets, and 40% longer, as German and French often are.
pub fn pseudo_wrap(s: &str) -> String {
    let pad = (s.chars().count() * 2).div_ceil(5);
    format!("[{s}{}]", "·".repeat(pad))
}

fn accent(c: char) -> char {
    const FROM: &str = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    const TO: &str = "áƀçðéƒĝĥîĵķļɱñöþǫŕšţûṽŵẋýžÅƁÇÐÉƑĜĤÎĴĶĻṀÑÖÞǪŔŠŢÛṼŴẊÝŽ";
    FROM.chars()
        .position(|f| f == c)
        .and_then(|i| TO.chars().nth(i))
        .unwrap_or(c)
}

#[cfg(test)]
mod tests {
    use super::*;

    const SOME: &[&str] = &["en", "de", "pt-BR", "zh-Hans", "zh-Hant"];

    #[test]
    fn a_language_is_found_by_tag_region_and_script() {
        let m = |t| matching_in(SOME, t);
        assert_eq!(m("de"), Some("de"));
        assert_eq!(m("de-AT"), Some("de"));
        assert_eq!(m("DE-de"), Some("de"));
        assert_eq!(m("de_DE.UTF-8"), Some("de"));
        assert_eq!(m("pt-PT"), Some("pt-BR"));
        assert_eq!(m("pt-br"), Some("pt-BR"));
        assert_eq!(m("zh-TW"), Some("zh-Hant"));
        assert_eq!(m("zh-HK"), Some("zh-Hant"));
        assert_eq!(m("zh-Hant-SG"), Some("zh-Hant"));
        assert_eq!(m("zh-CN"), Some("zh-Hans"));
        assert_eq!(m("zh"), Some("zh-Hans"));
        assert_eq!(m("zh_SG"), Some("zh-Hans"));
        assert_eq!(m("en-GB"), Some("en"));
        assert_eq!(m("fr-FR"), None);
        assert_eq!(m("C"), None);
        assert_eq!(m(""), None);
    }

    /// docs/M21.md §3.2: Portuguese by region, Norwegian, and Serbian in either script.
    #[test]
    fn portuguese_norwegian_and_serbian() {
        const MORE: &[&str] = &["en", "nb", "pt-BR", "pt-PT", "sr-Latn"];
        let m = |t| matching_in(MORE, t);
        assert_eq!(m("pt-BR"), Some("pt-BR"));
        assert_eq!(m("pt"), Some("pt-BR"));
        assert_eq!(m("pt_BR.UTF-8"), Some("pt-BR"));
        assert_eq!(m("pt-PT"), Some("pt-PT"));
        assert_eq!(m("pt_PT.UTF-8"), Some("pt-PT"));
        assert_eq!(m("pt-AO"), Some("pt-PT"));
        assert_eq!(m("pt-MZ"), Some("pt-PT"));
        assert_eq!(m("nb-NO"), Some("nb"));
        assert_eq!(m("no"), Some("nb"));
        assert_eq!(m("nn-NO"), Some("nb"));
        assert_eq!(m("no_NO.UTF-8"), Some("nb"));
        assert_eq!(m("sr-Latn-RS"), Some("sr-Latn"));
        assert_eq!(m("sr-Cyrl-RS"), Some("sr-Latn"));
        assert_eq!(m("sr"), Some("sr-Latn"));
        assert_eq!(m("sr_RS@latin"), Some("sr-Latn"));
        assert_eq!(m("hr-HR"), None);
    }

    #[test]
    fn the_setting_or_the_systems_first_language_beezip_has() {
        let system = |l: &[&str]| l.iter().map(|s| (*s).to_owned()).collect::<Vec<_>>();
        assert_eq!(
            resolve_in(SOME, "system", &system(&["eu-ES", "de-DE"])),
            "de"
        );
        assert_eq!(resolve_in(SOME, "system", &system(&["fr-FR"])), "en");
        assert_eq!(resolve_in(SOME, "system", &[]), "en");
        assert_eq!(resolve_in(SOME, "zh-Hant", &system(&["de-DE"])), "zh-Hant");
        assert_eq!(resolve_in(SOME, "xx", &system(&["de-DE"])), "de");
        assert_eq!(
            resolve_in(SOME, PSEUDO, &[]),
            if cfg!(debug_assertions) { PSEUDO } else { "en" }
        );
    }

    #[test]
    fn english_is_first_and_always_there() {
        assert_eq!(languages().first(), Some(&ENGLISH));
        assert!(APP.iter().any(|(t, _)| *t == ENGLISH));
    }

    const FILES: &[(&str, &str)] = &[
        (
            "en",
            "hello = Hello, { $name }.\n\
             files = { $count ->\n    [one] { $count } file\n   *[other] { $count } files\n}\n\
             only-english = Only in English\n",
        ),
        ("de", "hello = Hallo, { $name }.\n"),
    ];

    #[test]
    fn a_phrase_is_the_languages_then_englishs_then_its_id() {
        let de = Strings::from_files("de", FILES);
        assert_eq!(de.language(), "de");
        assert_eq!(de.format("hello", &[("name", "Ana".into())]), "Hallo, Ana.");
        assert_eq!(de.get("only-english"), "Only in English");
        assert_eq!(de.get("nowhere"), "nowhere");
        // English's phrase, behind German, writes the number as German does.
        assert_eq!(
            de.format("files", &[("count", 1_234_567u32.into())]),
            "1.234.567 files"
        );
        assert_eq!(de.number(36.45, 1), "36,5");
        let en = Strings::from_files("en", FILES);
        assert_eq!(en.format("files", &[("count", 1.into())]), "1 file");
        assert_eq!(en.format("files", &[("count", 2500.into())]), "2,500 files");
        let en = Strings::from_files("en", FILES);
        assert_eq!(en.format("files", &[("count", 1u64.into())]), "1 file");
        assert_eq!(en.format("files", &[("count", 3u64.into())]), "3 files");
        assert_eq!(Strings::from_files("fr", FILES).language(), "en");
    }

    #[test]
    fn the_pseudo_language_accents_the_words_but_not_the_values() {
        let p = Strings::from_files(PSEUDO, FILES);
        assert_eq!(p.language(), PSEUDO);
        assert_eq!(
            p.format("hello", &[("name", "Ana".into())]),
            "[Ĥéļļö, Ana.·····]"
        );
        assert_eq!(
            pseudo_wrap(&pseudo_text("Extract here")),
            "[Éẋţŕáçţ ĥéŕé·····]"
        );
    }
}
