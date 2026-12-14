//! `cargo xtask store-listing EXPORTED.csv`: the Microsoft Store listing in each of BeeZip's
//! languages, from `packaging/store/listing/<tag>.md`, filled into the CSV Partner Center
//! exports (docs/M19.md §4). Partner Center's rows carry ids only it knows, so the import starts
//! from its own export. A language without a column gets one, headed by the code the package
//! declares, which is how Partner Center adds a listing in a new language.

use std::path::{Path, PathBuf};

use anyhow::{Context, Result, bail};

use crate::codegen::workspace_root;
use crate::locales;

/// Partner Center's limits on a listing's fields, in characters
/// (learn.microsoft.com, "Add and edit Store listing info" for MSIX apps).
const SHORT_DESCRIPTION_MAX: usize = 1_000;
const DESCRIPTION_MAX: usize = 10_000;
const FEATURE_MAX: usize = 200;
const FEATURES_MAX: usize = 20;
const RELEASE_NOTES_MAX: usize = 1_500;
const SEARCH_TERMS_MAX: usize = 7;

pub fn run(exported: &str) -> Result<()> {
    let input = PathBuf::from(exported);
    let raw = std::fs::read(&input).with_context(|| format!("reading {}", input.display()))?;
    let (bom, text) = match raw.strip_prefix(b"\xEF\xBB\xBF") {
        Some(rest) => (true, rest),
        None => (false, raw.as_slice()),
    };
    let text = std::str::from_utf8(text).context("Partner Center's export is UTF-8")?;
    let mut rows = parse_csv(text)?;
    let dir = workspace_root().join("packaging/store/listing");
    let mut filled = Vec::new();
    for tag in locales::languages() {
        let listing = read_listing_file(&dir, tag)?;
        let added = fill(&mut rows, locales::appx(tag), &listing)?;
        filled.push(format!(
            "{}{}",
            locales::appx(tag),
            if added { " (new column)" } else { "" }
        ));
    }
    let output = input.with_file_name(format!(
        "{}-beezip.csv",
        input
            .file_stem()
            .map_or_else(|| "listings".into(), |s| s.to_string_lossy())
    ));
    let mut out = if bom {
        "\u{FEFF}".to_owned()
    } else {
        String::new()
    };
    out.push_str(&write_csv(&rows));
    std::fs::write(&output, out).with_context(|| format!("writing {}", output.display()))?;
    println!(
        "{}: {} languages filled in: {}",
        output.display(),
        filled.len(),
        filled.join(", ")
    );
    println!(
        "Import it in Partner Center: Application overview, Store listings, Import listings. A new \
         picture goes in a folder with the CSV, named from the folder down (import/1.png)."
    );
    Ok(())
}

/// One language's listing file.
fn read_listing_file(dir: &Path, tag: &str) -> Result<Vec<(String, String)>> {
    let path = dir.join(format!("{tag}.md"));
    let text =
        std::fs::read_to_string(&path).with_context(|| format!("reading {}", path.display()))?;
    read_listing(&text).with_context(|| format!("in {}", path.display()))
}

/// A listing's fields, as Partner Center names them: `## Field` sections, with the features as
/// a numbered list (`Feature1`…) and the search terms as `- ` lines (`SearchTerms1`…). Text
/// fields keep their lines, without the blank ones around them.
fn read_listing(text: &str) -> Result<Vec<(String, String)>> {
    let text = match text.find("-->") {
        Some(end) if text.trim_start().starts_with("<!--") => &text[end + 3..],
        _ => text,
    };
    let mut fields = Vec::new();
    let mut section: Option<(&str, Vec<&str>)> = None;
    let mut sections = Vec::new();
    for line in text.lines() {
        if let Some(name) = line.strip_prefix("## ") {
            sections.extend(section.take());
            section = Some((name.trim(), Vec::new()));
        } else if let Some((_, lines)) = &mut section {
            lines.push(line);
        }
    }
    sections.extend(section);
    for (name, lines) in sections {
        match name {
            "Features" => {
                for (i, line) in lines.iter().filter(|l| !l.trim().is_empty()).enumerate() {
                    let (n, feature) = line
                        .split_once(". ")
                        .with_context(|| format!("a feature isn't `N. text`: {line}"))?;
                    if n.trim().parse::<usize>().ok() != Some(i + 1) {
                        bail!("features aren't numbered 1, 2, 3…: {line}");
                    }
                    fields.push((format!("Feature{}", i + 1), feature.trim().to_owned()));
                }
            }
            "SearchTerms" => {
                for (i, line) in lines.iter().filter(|l| !l.trim().is_empty()).enumerate() {
                    let term = line
                        .strip_prefix("- ")
                        .with_context(|| format!("a search term isn't `- term`: {line}"))?;
                    fields.push((format!("SearchTerms{}", i + 1), term.trim().to_owned()));
                }
            }
            _ => {
                let body = lines.join("\n");
                fields.push((name.to_owned(), body.trim().to_owned()));
            }
        }
    }
    check_limits(&fields)?;
    Ok(fields)
}

/// Partner Center's limits, and the fields every listing has.
fn check_limits(fields: &[(String, String)]) -> Result<()> {
    let get = |name: &str| fields.iter().find(|(n, _)| n == name).map(|(_, v)| v);
    let len = |s: &str| s.chars().count();
    for (name, max) in [
        ("ShortDescription", SHORT_DESCRIPTION_MAX),
        ("Description", DESCRIPTION_MAX),
        ("ReleaseNotes", RELEASE_NOTES_MAX),
        ("AdditionalLicenseTerms", usize::MAX),
    ] {
        let value = get(name).with_context(|| format!("no `## {name}`"))?;
        if value.is_empty() || len(value) > max {
            bail!("{name} is {} characters; it must be 1 to {max}", len(value));
        }
    }
    let features: Vec<_> = fields
        .iter()
        .filter(|(n, _)| n.starts_with("Feature"))
        .collect();
    if features.is_empty() || features.len() > FEATURES_MAX {
        bail!(
            "{} features; Partner Center takes 1 to {FEATURES_MAX}",
            features.len()
        );
    }
    if let Some((n, f)) = features.iter().find(|(_, f)| len(f) > FEATURE_MAX) {
        bail!("{n} is {} characters, over {FEATURE_MAX}", len(f));
    }
    let terms = fields
        .iter()
        .filter(|(n, _)| n.starts_with("SearchTerms"))
        .count();
    if terms == 0 || terms > SEARCH_TERMS_MAX {
        bail!("{terms} search terms; Partner Center takes 1 to {SEARCH_TERMS_MAX}");
    }
    Ok(())
}

/// The names a field may have in Partner Center's export: its documented name, and for the
/// search terms, which the documentation doesn't name, the forms it might take.
fn names_of(field: &str) -> Vec<String> {
    match field.strip_prefix("SearchTerms") {
        Some(n) => vec![field.to_owned(), format!("SearchTerm{n}")],
        None => vec![field.to_owned()],
    }
}

/// Fills `code`'s column with `listing`, adding the column if the export has none. True if it
/// added one.
fn fill(rows: &mut [Vec<String>], code: &str, listing: &[(String, String)]) -> Result<bool> {
    let Some((header, body)) = rows.split_first_mut() else {
        bail!("the export is empty");
    };
    if !header
        .first()
        .is_some_and(|h| h.eq_ignore_ascii_case("Field"))
    {
        bail!("this isn't Partner Center's listing export: its first column isn't `Field`");
    }
    let (column, added) = match header.iter().position(|h| h.eq_ignore_ascii_case(code)) {
        Some(c) => (c, false),
        None => {
            header.push(code.to_owned());
            (header.len() - 1, true)
        }
    };
    // Every row as wide as the header, the new column empty where this listing has nothing.
    for row in body.iter_mut().filter(|r| r.len() < header.len()) {
        row.resize(header.len(), String::new());
    }
    let mut missing = Vec::new();
    for (field, value) in listing {
        let names = names_of(field);
        let Some(row) = body
            .iter_mut()
            .find(|r| r.first().is_some_and(|f| names.iter().any(|n| n == f)))
        else {
            missing.push(field.as_str());
            continue;
        };
        if row.len() <= column {
            row.resize(column + 1, String::new());
        }
        row[column] = value.clone();
    }
    if !missing.is_empty() {
        let known: Vec<&str> = body
            .iter()
            .filter_map(|r| r.first().map(String::as_str))
            .collect();
        bail!(
            "the export has no row for {} (its fields: {}); name them in listing.rs's names_of",
            missing.join(", "),
            known.join(", ")
        );
    }
    Ok(added)
}

/// RFC 4180: fields in double quotes may hold commas, line breaks and `""`.
fn parse_csv(text: &str) -> Result<Vec<Vec<String>>> {
    let mut rows = Vec::new();
    let mut row = Vec::new();
    let mut field = String::new();
    let mut quoted = false;
    let mut chars = text.chars().peekable();
    while let Some(c) = chars.next() {
        if quoted {
            match c {
                '"' if chars.peek() == Some(&'"') => {
                    chars.next();
                    field.push('"');
                }
                '"' => quoted = false,
                _ => field.push(c),
            }
            continue;
        }
        match c {
            '"' if field.is_empty() => quoted = true,
            ',' => row.push(std::mem::take(&mut field)),
            '\r' if chars.peek() == Some(&'\n') => {}
            '\n' => {
                row.push(std::mem::take(&mut field));
                rows.push(std::mem::take(&mut row));
            }
            _ => field.push(c),
        }
    }
    if quoted {
        bail!("the CSV ends inside a quoted field");
    }
    if !field.is_empty() || !row.is_empty() {
        row.push(field);
        rows.push(row);
    }
    Ok(rows)
}

/// The rows as CSV, with Windows line ends between rows, as Excel writes it.
fn write_csv(rows: &[Vec<String>]) -> String {
    let mut out = String::new();
    for row in rows {
        let cells: Vec<String> = row
            .iter()
            .map(|f| {
                if f.contains([',', '"', '\r', '\n']) || f.trim() != f {
                    format!("\"{}\"", f.replace('"', "\"\""))
                } else {
                    f.clone()
                }
            })
            .collect();
        out.push_str(&cells.join(","));
        out.push_str("\r\n");
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Every language's listing reads, within Partner Center's limits, with as many features as
    /// English.
    #[test]
    fn every_listing_reads_within_the_limits() {
        let dir = workspace_root().join("packaging/store/listing");
        let english = read_listing_file(&dir, beezip_i18n::ENGLISH).unwrap();
        let count =
            |l: &[(String, String)]| l.iter().filter(|(n, _)| n.starts_with("Feature")).count();
        for tag in locales::languages() {
            let listing = read_listing_file(&dir, tag).unwrap();
            assert_eq!(count(&listing), count(&english), "{tag}'s features");
            let names = |l: &[(String, String)]| {
                l.iter()
                    .filter(|(n, _)| !n.starts_with("Feature") && !n.starts_with("SearchTerms"))
                    .map(|(n, _)| n.clone())
                    .collect::<Vec<_>>()
            };
            assert_eq!(names(&listing), names(&english), "{tag}'s fields");
        }
    }

    #[test]
    fn a_listing_reads_its_sections() {
        let text = "<!--\n## not a field\n-->\n# Title\n\n## ShortDescription\n\nShort.\n\n## Description\n\nOne.\n\nTwo, \"quoted\".\n\n## Features\n\n1. A\n2. B\n\n## SearchTerms\n\n- zip\n- 7z\n\n## ReleaseNotes\n\nNew.\n\n## AdditionalLicenseTerms\n\nMIT.\n";
        let fields = read_listing(text).unwrap();
        let get = |n: &str| fields.iter().find(|(f, _)| f == n).unwrap().1.as_str();
        assert_eq!(get("ShortDescription"), "Short.");
        assert_eq!(get("Description"), "One.\n\nTwo, \"quoted\".");
        assert_eq!(get("Feature2"), "B");
        assert_eq!(get("SearchTerms2"), "7z");
        assert!(read_listing(&text.replace("2. B", "3. B")).is_err());
        assert!(read_listing(&text.replace("Short.", &"x".repeat(1001))).is_err());
    }

    /// The export's rows and ids stay; a language gets its column, new or not, and a field the
    /// export names another way is an error that lists the export's fields.
    #[test]
    fn a_listing_fills_the_export() {
        let export = "Field,ID,Type (Type),default,en-us\r\nDescription,2,Text,,Old\r\nShortDescription,3,Text,,\r\nFeature1,4,Text,,\r\nSearchTerm1,5,Text,,\r\nScreenshot1,6,Relative path (or URL to file in Partner Center),\"a, b.png\",\r\n";
        let mut rows = parse_csv(export).unwrap();
        let listing = vec![
            ("Description".to_owned(), "Eins.\n\n\"Zwei\"".to_owned()),
            ("ShortDescription".to_owned(), "Kurz".to_owned()),
            ("Feature1".to_owned(), "A, B".to_owned()),
            ("SearchTerms1".to_owned(), "zip".to_owned()),
        ];
        assert!(fill(&mut rows, "de", &listing).unwrap());
        assert!(!fill(&mut rows, "en-us", &listing).unwrap());
        let out = write_csv(&rows);
        assert!(
            out.starts_with("Field,ID,Type (Type),default,en-us,de\r\n"),
            "{out}"
        );
        assert!(
            out.contains(
                "Description,2,Text,,\"Eins.\n\n\"\"Zwei\"\"\",\"Eins.\n\n\"\"Zwei\"\"\"\r\n"
            ),
            "{out}"
        );
        assert!(out.contains("SearchTerm1,5,Text,,zip,zip\r\n"), "{out}");
        assert!(
            out.contains(
                "Screenshot1,6,Relative path (or URL to file in Partner Center),\"a, b.png\",,\r\n"
            ),
            "{out}"
        );
        assert_eq!(parse_csv(&out).unwrap(), rows);

        let unknown = vec![("AdditionalLicenseTerms".to_owned(), "MIT".to_owned())];
        let err = fill(&mut rows, "de", &unknown).unwrap_err().to_string();
        assert!(err.contains("no row for AdditionalLicenseTerms"), "{err}");
        assert!(err.contains("SearchTerm1"), "{err}");
        assert!(fill(&mut parse_csv("Name,ID\r\n").unwrap(), "de", &listing).is_err());
    }
}
