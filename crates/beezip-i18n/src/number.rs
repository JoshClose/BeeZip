//! Numbers as each language writes them (docs/M19.md §3.4): the separators the app's page gets
//! from `Intl.NumberFormat`, so a number reads the same in the app, Explorer's menu and the
//! preview pane. Fluent's Rust side has no grouping of its own.

use fluent_bundle::FluentValue;

/// How a language writes a number.
struct Style {
    group: char,
    decimal: char,
    /// Grouping starts at this many digits before the last three: `1234` in Spanish, `12.345`.
    min_grouping: usize,
}

const STYLES: [Style; 6] = [
    // English, Chinese, Japanese, Korean, Thai.
    Style {
        group: ',',
        decimal: '.',
        min_grouping: 1,
    },
    // German, Dutch, Brazil's Portuguese, Turkish, Danish, Greek, Croatian, Romanian, Serbian.
    Style {
        group: '.',
        decimal: ',',
        min_grouping: 1,
    },
    // Spanish, Italian, Slovenian.
    Style {
        group: '.',
        decimal: ',',
        min_grouping: 2,
    },
    // French: a narrow no-break space.
    Style {
        group: '\u{202F}',
        decimal: ',',
        min_grouping: 1,
    },
    // Russian, Ukrainian, Czech, Finnish, Lithuanian, Norwegian, Slovak, Swedish: a no-break
    // space.
    Style {
        group: '\u{A0}',
        decimal: ',',
        min_grouping: 1,
    },
    // Polish, Bulgarian, Estonian, Hungarian, Latvian, Portugal's Portuguese.
    Style {
        group: '\u{A0}',
        decimal: ',',
        min_grouping: 2,
    },
];

/// The style of a language tag, by its language subtag, and for Portuguese its region: Portugal's
/// groups as Polish does, Brazil's as German does. Any other is English's.
pub(crate) fn style_of(tag: &str) -> usize {
    let mut subtags = tag.split(['-', '_']).map(str::to_ascii_lowercase);
    let language = subtags.next().unwrap_or_default();
    match language.as_str() {
        "pt" if subtags.next().is_some_and(|r| r != "br") => 5,
        "de" | "nl" | "pt" | "tr" | "da" | "el" | "hr" | "ro" | "sr" => 1,
        "es" | "it" | "sl" => 2,
        "fr" => 3,
        "ru" | "uk" | "cs" | "fi" | "lt" | "nb" | "sk" | "sv" => 4,
        "pl" | "bg" | "et" | "hu" | "lv" => 5,
        _ => 0,
    }
}

/// `value` with at least `min` and at most `max` digits after the separator, as
/// `Intl.NumberFormat` writes it.
pub(crate) fn write(style: usize, value: f64, min: usize, max: usize, grouping: bool) -> String {
    if !value.is_finite() {
        return value.to_string();
    }
    let style = &STYLES[style.min(STYLES.len() - 1)];
    let mut s = format!("{:.*}", max.max(min), value.abs());
    if let Some(dot) = s.find('.') {
        let keep = dot + 1 + min;
        while s.len() > keep && s.ends_with('0') {
            s.pop();
        }
        if s.ends_with('.') {
            s.pop();
        }
    }
    let (int, fraction) = match s.split_once('.') {
        Some((i, f)) => (i, Some(f)),
        None => (s.as_str(), None),
    };
    let mut out = String::with_capacity(s.len() + 4);
    // -0.0001 shown with no digits left is 0, not -0.
    if value < 0.0 && s.bytes().any(|b| b.is_ascii_digit() && b != b'0') {
        out.push('-');
    }
    let n = int.len();
    let group = grouping && n >= 3 + style.min_grouping;
    for (i, c) in int.chars().enumerate() {
        if group && i > 0 && (n - i).is_multiple_of(3) {
            out.push(style.group);
        }
        out.push(c);
    }
    if let Some(f) = fraction {
        out.push(style.decimal);
        out.push_str(f);
    }
    out
}

/// Fluent's formatter for a style: numbers only, everything else as Fluent writes it.
fn formatter<M, const S: usize>(value: &FluentValue<'_>, _: &M) -> Option<String> {
    let FluentValue::Number(n) = value else {
        return None;
    };
    let o = &n.options;
    let min = o.minimum_fraction_digits.unwrap_or(0);
    // Intl's default: up to three digits after the separator.
    let max = o.maximum_fraction_digits.unwrap_or(3).max(min);
    Some(write(S, n.value, min, max, o.use_grouping))
}

/// The formatter a bundle takes, for a style from [`style_of`].
pub(crate) fn formatter_for<M>(style: usize) -> fn(&FluentValue<'_>, &M) -> Option<String> {
    match style {
        1 => formatter::<M, 1>,
        2 => formatter::<M, 2>,
        3 => formatter::<M, 3>,
        4 => formatter::<M, 4>,
        5 => formatter::<M, 5>,
        _ => formatter::<M, 0>,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// What `Intl.NumberFormat` gives in Node for each language (docs/M19.md §3.4).
    #[test]
    fn numbers_read_as_intl_writes_them() {
        let int = |tag: &str, v: f64| write(style_of(tag), v, 0, 3, true);
        let one = |tag: &str, v: f64| write(style_of(tag), v, 1, 1, true);
        for (tag, a, b, c) in [
            ("en", "1,234", "1,234,567", "1.5"),
            ("zh-Hans", "1,234", "1,234,567", "1.5"),
            ("ja", "1,234", "1,234,567", "1.5"),
            ("de", "1.234", "1.234.567", "1,5"),
            ("fr", "1\u{202F}234", "1\u{202F}234\u{202F}567", "1,5"),
            ("es", "1234", "1.234.567", "1,5"),
            ("it", "1234", "1.234.567", "1,5"),
            ("pt-BR", "1.234", "1.234.567", "1,5"),
            ("nl", "1.234", "1.234.567", "1,5"),
            ("pl", "1234", "1\u{A0}234\u{A0}567", "1,5"),
            ("ru", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("uk", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("tr", "1.234", "1.234.567", "1,5"),
            ("bg", "1234", "1\u{A0}234\u{A0}567", "1,5"),
            ("cs", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("da", "1.234", "1.234.567", "1,5"),
            ("el", "1.234", "1.234.567", "1,5"),
            ("et", "1234", "1\u{A0}234\u{A0}567", "1,5"),
            ("fi", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("hr", "1.234", "1.234.567", "1,5"),
            ("hu", "1234", "1\u{A0}234\u{A0}567", "1,5"),
            ("lt", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("lv", "1234", "1\u{A0}234\u{A0}567", "1,5"),
            ("nb", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("pt-PT", "1234", "1\u{A0}234\u{A0}567", "1,5"),
            ("ro", "1.234", "1.234.567", "1,5"),
            ("sk", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("sl", "1234", "1.234.567", "1,5"),
            ("sr-Latn", "1.234", "1.234.567", "1,5"),
            ("sv", "1\u{A0}234", "1\u{A0}234\u{A0}567", "1,5"),
            ("th", "1,234", "1,234,567", "1.5"),
        ] {
            assert_eq!(int(tag, 1234.0), a, "{tag}");
            assert_eq!(int(tag, 1_234_567.0), b, "{tag}");
            assert_eq!(one(tag, 1.5), c, "{tag}");
        }
        assert_eq!(int("es", 12_345.0), "12.345");
        assert_eq!(int("en", 999.0), "999");
        assert_eq!(int("en", 1.23456), "1.235");
        assert_eq!(int("en", 2.5000), "2.5");
        assert_eq!(int("en", -1234.0), "-1,234");
        assert_eq!(int("en", -0.0001), "0");
        assert_eq!(one("en", 99.96), "100.0");
        assert_eq!(write(0, 1234.0, 0, 0, false), "1234");
    }
}
