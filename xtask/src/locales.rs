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
        _ => return None,
    };
    Some(Nsis { name, id, tauris })
}

/// A language as Linux names locales in desktop entries and shared-mime-info: `pt_BR`, `zh_CN`.
pub fn posix(tag: &str) -> String {
    match tag {
        "zh-Hans" => "zh_CN".into(),
        "zh-Hant" => "zh_TW".into(),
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
        assert_eq!(appx("en"), "en-us");
        assert_eq!(nsis_text("a \"$x\"\nb"), "a $\\\"$$x$\\\"$\\nb");
    }
}
