//! BeeZip's text for the installer and the packages (docs/M19.md §4), from `locales/`:
//! `setup.ftl`'s phrases and `shell.ftl`'s file types, in each language BeeZip has, and each
//! language's name in the installer's and the packages' own terms.

use std::sync::Arc;

use beezip_i18n::{Domain, ENGLISH, Strings};

/// Every language BeeZip has, English first.
pub fn languages() -> &'static [&'static str] {
    beezip_i18n::languages()
}

/// `setup.ftl` in `tag`.
pub fn setup(tag: &str) -> Arc<Strings> {
    beezip_i18n::shared(tag, Domain::Setup)
}

/// A language as NSIS names it, and its language ID, which LangString takes before the
/// installer's languages are loaded.
pub struct Nsis {
    pub name: &'static str,
    pub id: u16,
    /// Tauri's NSIS template has its own text in this language; otherwise
    /// `packaging/windows/nsis/<name>.nsh` must give it.
    pub tauris: bool,
}

/// The NSIS language for `tag`, one of [`languages`].
pub fn nsis(tag: &str) -> Option<Nsis> {
    let (name, id, tauris) = match tag {
        ENGLISH => ("English", 1033, true),
        "zh-Hans" => ("SimpChinese", 2052, true),
        "zh-Hant" => ("TradChinese", 1028, true),
        "ja" => ("Japanese", 1041, true),
        "ko" => ("Korean", 1042, true),
        "de" => ("German", 1031, true),
        "fr" => ("French", 1036, true),
        "es" => ("Spanish", 1034, true),
        "it" => ("Italian", 1040, true),
        "pt-BR" => ("PortugueseBR", 1046, true),
        "nl" => ("Dutch", 1043, true),
        "pl" => ("Polish", 1045, false),
        "ru" => ("Russian", 1049, true),
        "uk" => ("Ukrainian", 1058, true),
        "tr" => ("Turkish", 1055, true),
        // docs/M21.md: Tauri has text of its own in Bulgarian, Norwegian, Portuguese and
        // Swedish; `packaging/windows/nsis/` gives the rest.
        "bg" => ("Bulgarian", 1026, true),
        "cs" => ("Czech", 1029, false),
        "da" => ("Danish", 1030, false),
        "el" => ("Greek", 1032, false),
        "et" => ("Estonian", 1061, false),
        "fi" => ("Finnish", 1035, false),
        "hr" => ("Croatian", 1050, false),
        "hu" => ("Hungarian", 1038, false),
        "lt" => ("Lithuanian", 1063, false),
        "lv" => ("Latvian", 1062, false),
        "nb" => ("Norwegian", 1044, true),
        "pt-PT" => ("Portuguese", 2070, true),
        "ro" => ("Romanian", 1048, false),
        "sk" => ("Slovak", 1051, false),
        "sl" => ("Slovenian", 1060, false),
        "sr-Latn" => ("SerbianLatin", 2074, false),
        "sv" => ("Swedish", 1053, true),
        "th" => ("Thai", 1054, false),
        _ => return None,
    };
    Some(Nsis { name, id, tauris })
}

/// A language as Linux names locales in desktop entries and shared-mime-info: `pt_BR`, `zh_CN`.
/// Portugal's Portuguese is plain `pt`, which the other Portuguese-speaking countries' locales
/// (`pt_AO`) fall back to as well, and Serbian in Latin script `sr@latin` (docs/M21.md §3.4).
pub fn posix(tag: &str) -> String {
    match tag {
        "zh-Hans" => "zh_CN".into(),
        "zh-Hant" => "zh_TW".into(),
        "pt-PT" => "pt".into(),
        "sr-Latn" => "sr@latin".into(),
        _ => tag.replace('-', "_"),
    }
}

/// A language as a Windows package's manifest names it.
pub fn appx(tag: &str) -> &str {
    if tag == ENGLISH { "en-us" } else { tag }
}

/// A language's `.lproj` folder in a macOS app.
pub fn lproj(tag: &str) -> String {
    format!("{tag}.lproj")
}

/// An NSIS string: `$` doubled, quotes escaped, and each line end NSIS's `$\n`, so the string
/// stays on its line.
pub fn nsis_text(s: &str) -> String {
    s.replace('$', "$$")
        .replace('"', "$\\\"")
        .replace('\r', "")
        .replace('\n', "$\\n")
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_language_has_its_names() {
        for tag in languages() {
            assert!(nsis(tag).is_some(), "{tag} has no NSIS language");
            assert!(!setup(tag).get("setup-description").is_empty());
        }
        assert_eq!(posix("pt-BR"), "pt_BR");
        assert_eq!(posix("zh-Hant"), "zh_TW");
        assert_eq!(posix("pt-PT"), "pt");
        assert_eq!(posix("sr-Latn"), "sr@latin");
        assert_eq!(posix("nb"), "nb");
        assert_eq!(appx("en"), "en-us");
        assert_eq!(nsis_text("a \"$x\"\nb"), "a $\\\"$$x$\\\"$\\nb");
    }
}
