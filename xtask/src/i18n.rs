//! `cargo xtask i18n --check` (docs/M19.md §3.5): the translations in `locales/` against English,
//! their source, and the app's code against English.
//!
//! It fails when:
//! - a file doesn't parse, or gives a phrase twice;
//! - `locales/languages.json` doesn't list exactly the languages in `locales/`, English first;
//! - a language lacks a phrase English has, has one English doesn't, or uses other values
//!   (`{ $name }`) than English's: every pull request translates the text it adds;
//! - a phrase refers to a term (`-name`) its file doesn't define;
//! - the app's code asks for a phrase English doesn't have (`t("id")`, or either of
//!   `t(open ? "tree-close" : "tree-open")`), or for a family of them (`` t(`theme-${id}`) ``)
//!   English has none of.
//!
//! Phrases nothing asks for by name are listed, but pass: a family's members are asked for by
//! their prefix, and a table's (`[l.links, "folders-left-out-links"]`) by being named.

use std::{
    collections::{BTreeMap, BTreeSet},
    fs,
    path::{Path, PathBuf},
};

use anyhow::{Context, Result, bail};
use fluent_syntax::{
    ast::{Entry, Expression, InlineExpression, Pattern, PatternElement},
    parser,
};

const ENGLISH: &str = "en";
const FILES: [&str; 3] = ["app.ftl", "shell.ftl", "setup.ftl"];

pub fn run() -> Result<()> {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("..");
    let mut problems = check(&root.join("locales"), &root.join("apps/desktop/src"))?;
    problems.extend(check_rust(&root)?);
    if problems.is_empty() {
        println!("locales/ is complete and consistent");
        return Ok(());
    }
    for p in &problems {
        eprintln!("{p}");
    }
    bail!(
        "{} problem(s) in locales/ (docs/M19.md §3.5)",
        problems.len()
    )
}

/// One file's phrases: each message's values, and the terms it refers to and defines.
#[derive(Debug, Default)]
struct Phrases {
    /// id → the `$` values its value and attributes use.
    messages: BTreeMap<String, BTreeSet<String>>,
    terms: BTreeSet<String>,
    /// id → the terms it refers to.
    term_refs: BTreeMap<String, BTreeSet<String>>,
}

fn check(locales: &Path, app: &Path) -> Result<Vec<String>> {
    let mut problems = Vec::new();
    let mut dirs: Vec<String> = fs::read_dir(locales)
        .with_context(|| format!("reading {}", locales.display()))?
        .filter_map(Result::ok)
        .filter(|e| e.path().is_dir())
        .filter_map(|e| e.file_name().to_str().map(str::to_owned))
        .collect();
    dirs.sort();
    if !dirs.iter().any(|d| d == ENGLISH) {
        bail!("locales/en/, the source, is missing");
    }

    #[derive(serde::Deserialize)]
    struct Listed {
        tag: String,
        name: String,
    }
    let list = locales.join("languages.json");
    let listed: Vec<Listed> = serde_json::from_str(
        &fs::read_to_string(&list).with_context(|| format!("reading {}", list.display()))?,
    )
    .with_context(|| format!("parsing {}", list.display()))?;
    if listed.first().map(|l| l.tag.as_str()) != Some(ENGLISH) {
        problems.push("languages.json: English (en) must be first".to_owned());
    }
    let tags: BTreeSet<&str> = listed.iter().map(|l| l.tag.as_str()).collect();
    if tags.len() != listed.len() {
        problems.push("languages.json: a language is listed twice".to_owned());
    }
    for l in &listed {
        if l.name.trim().is_empty() {
            problems.push(format!("languages.json: {} has no name", l.tag));
        }
        if !dirs.contains(&l.tag) {
            problems.push(format!(
                "languages.json: {} has no folder in locales/",
                l.tag
            ));
        }
    }
    for d in &dirs {
        if !tags.contains(d.as_str()) {
            problems.push(format!("locales/{d}/ isn't in languages.json"));
        }
    }

    let mut english: BTreeMap<&str, Phrases> = BTreeMap::new();
    for file in FILES {
        let path = locales.join(ENGLISH).join(file);
        if path.is_file() {
            english.insert(file, read(&path, &mut problems)?);
        }
    }
    for lang in dirs.iter().filter(|d| *d != ENGLISH) {
        for entry in fs::read_dir(locales.join(lang))?.filter_map(Result::ok) {
            let name = entry.file_name().to_string_lossy().into_owned();
            if !english.contains_key(name.as_str()) {
                problems.push(format!("locales/{lang}/{name}: English has no such file"));
            }
        }
        for (file, en) in &english {
            let path = locales.join(lang).join(file);
            let theirs = if path.is_file() {
                read(&path, &mut problems)?
            } else {
                Phrases::default()
            };
            compare(
                &format!("locales/{lang}/{file}"),
                en,
                &theirs,
                &mut problems,
            );
        }
    }

    if let Some(en) = english.get("app.ftl") {
        let (ids, prefixes, named) = asked_for(app)?;
        for (id, at) in &ids {
            if !en.messages.contains_key(id) {
                problems.push(format!(
                    "{at}: asks for `{id}`, which locales/en/app.ftl doesn't have"
                ));
            }
        }
        for (prefix, at) in &prefixes {
            if !en.messages.keys().any(|id| id.starts_with(prefix.as_str())) {
                problems.push(format!(
                    "{at}: asks for `{prefix}…`, and locales/en/app.ftl has none"
                ));
            }
        }
        let unused: Vec<&String> = en
            .messages
            .keys()
            .filter(|id| {
                !ids.contains_key(*id)
                    && !named.contains(*id)
                    && !prefixes.keys().any(|p| id.starts_with(p.as_str()))
            })
            .collect();
        if !unused.is_empty() {
            println!(
                "Not asked for by name in apps/desktop/src (fine if the Rust side asks): {}",
                unused
                    .iter()
                    .map(|s| s.as_str())
                    .collect::<Vec<_>>()
                    .join(", ")
            );
        }
    }
    Ok(problems)
}

/// A file's phrases; its parse errors and repeated ids go to `problems`.
fn read(path: &Path, problems: &mut Vec<String>) -> Result<Phrases> {
    let text = fs::read_to_string(path).with_context(|| format!("reading {}", path.display()))?;
    let shown = shown(path);
    let resource = match parser::parse(text.as_str()) {
        Ok(r) => r,
        Err((r, errors)) => {
            for e in errors {
                let line = text[..e.pos.start.min(text.len())].lines().count().max(1);
                problems.push(format!("{shown}:{line}: doesn't parse: {:?}", e.kind));
            }
            r
        }
    };
    let mut out = Phrases::default();
    for entry in &resource.body {
        match entry {
            Entry::Message(m) => {
                let id = m.id.name.to_owned();
                let mut vars = BTreeSet::new();
                let mut terms = BTreeSet::new();
                if let Some(v) = &m.value {
                    walk(v, &mut vars, &mut terms);
                }
                for a in &m.attributes {
                    walk(&a.value, &mut vars, &mut terms);
                }
                if out.messages.insert(id.clone(), vars).is_some() {
                    problems.push(format!("{shown}: `{id}` is given twice"));
                }
                out.term_refs.entry(id).or_default().extend(terms);
            }
            Entry::Term(t) if !out.terms.insert(t.id.name.to_owned()) => {
                problems.push(format!("{shown}: the term `-{}` is given twice", t.id.name));
            }
            _ => {}
        }
    }
    for (id, terms) in &out.term_refs {
        for term in terms.difference(&out.terms) {
            problems.push(format!(
                "{shown}: `{id}` refers to `-{term}`, which the file doesn't define"
            ));
        }
    }
    Ok(out)
}

/// The values (`$name`) and terms (`-name`) a pattern uses.
fn walk(p: &Pattern<&str>, vars: &mut BTreeSet<String>, terms: &mut BTreeSet<String>) {
    for el in &p.elements {
        if let PatternElement::Placeable { expression } = el {
            expr(expression, vars, terms);
        }
    }
}

fn expr(e: &Expression<&str>, vars: &mut BTreeSet<String>, terms: &mut BTreeSet<String>) {
    match e {
        Expression::Select { selector, variants } => {
            inline(selector, vars, terms);
            for v in variants {
                walk(&v.value, vars, terms);
            }
        }
        Expression::Inline(i) => inline(i, vars, terms),
    }
}

fn inline(i: &InlineExpression<&str>, vars: &mut BTreeSet<String>, terms: &mut BTreeSet<String>) {
    match i {
        InlineExpression::VariableReference { id } => {
            vars.insert(id.name.to_owned());
        }
        InlineExpression::FunctionReference { arguments, .. } => {
            for a in &arguments.positional {
                inline(a, vars, terms);
            }
            for a in &arguments.named {
                inline(&a.value, vars, terms);
            }
        }
        InlineExpression::TermReference { id, .. } => {
            terms.insert(id.name.to_owned());
        }
        InlineExpression::Placeable { expression } => expr(expression, vars, terms),
        _ => {}
    }
}

/// A language's file against English's.
fn compare(shown: &str, en: &Phrases, theirs: &Phrases, problems: &mut Vec<String>) {
    for (id, vars) in &en.messages {
        match theirs.messages.get(id) {
            None => problems.push(format!("{shown}: `{id}` isn't translated")),
            Some(v) if v != vars => problems.push(format!(
                "{shown}: `{id}` uses {}, English {}",
                names(v),
                names(vars)
            )),
            Some(_) => {}
        }
    }
    for id in theirs.messages.keys() {
        if !en.messages.contains_key(id) {
            problems.push(format!("{shown}: `{id}` isn't in English"));
        }
    }
}

fn names(vars: &BTreeSet<String>) -> String {
    if vars.is_empty() {
        "no values".to_owned()
    } else {
        vars.iter()
            .map(|v| format!("${v}"))
            .collect::<Vec<_>>()
            .join(", ")
    }
}

/// Ids by name, and the prefixes of families, each with where it was first asked for.
type Asked = BTreeMap<String, String>;

/// What the app's code asks for: ids by name, and the prefixes of families asked for with a
/// template (`` t(`theme-${id}`) ``), each with where it was first asked; and every id-like
/// `"…"` it names anywhere, for tables of ids. Tests and generated files are left out.
fn asked_for(app: &Path) -> Result<(Asked, Asked, BTreeSet<String>)> {
    let mut ids = BTreeMap::new();
    let mut prefixes = BTreeMap::new();
    let mut named = BTreeSet::new();
    let mut files = Vec::new();
    if app.is_dir() {
        sources(app, &mut files)?;
    }
    for file in files {
        let text = fs::read_to_string(&file)?;
        let at = shown(&file);
        for (i, _) in text.match_indices("t(") {
            // `t(`, not `set(` or `format(`.
            if text[..i]
                .chars()
                .next_back()
                .is_some_and(|c| c.is_alphanumeric() || c == '_' || c == '.' || c == '$')
            {
                continue;
            }
            let line = text[..i].lines().count().max(1);
            for (quote, literal) in choices(first_argument(&text[i + 2..])) {
                if quote != '`' {
                    if is_id(literal) {
                        ids.entry(literal.to_owned())
                            .or_insert(format!("{at}:{line}"));
                    }
                    continue;
                }
                match literal.find("${") {
                    Some(0) => {}
                    Some(at_var) => {
                        prefixes
                            .entry(literal[..at_var].to_owned())
                            .or_insert(format!("{at}:{line}"));
                    }
                    None if is_id(literal) => {
                        ids.entry(literal.to_owned())
                            .or_insert(format!("{at}:{line}"));
                    }
                    None => {}
                }
            }
        }
        for line in text.lines() {
            named.extend(
                line.split('"')
                    .skip(1)
                    .step_by(2)
                    .filter(|s| is_id(s))
                    .map(str::to_owned),
            );
        }
    }
    Ok((ids, prefixes, named))
}

/// A call's first argument, from just after its `(`: up to the `,` or `)` that ends it, past
/// brackets and strings.
fn first_argument(s: &str) -> &str {
    let mut depth = 0_usize;
    let mut quote = None;
    let mut escaped = false;
    for (i, c) in s.char_indices() {
        if let Some(q) = quote {
            if escaped {
                escaped = false;
            } else if c == '\\' {
                escaped = true;
            } else if c == q {
                quote = None;
            }
            continue;
        }
        match c {
            '"' | '\'' | '`' => quote = Some(c),
            '(' | '[' | '{' => depth += 1,
            ')' | ']' | '}' | ',' if depth == 0 => return &s[..i],
            ')' | ']' | '}' => depth -= 1,
            _ => {}
        }
    }
    s
}

/// The literals an argument can be, with their quotes: itself, or a branch of a `?:`, `??` or
/// `||`; not what is compared (`k === "certificate" ? …`).
fn choices(arg: &str) -> Vec<(char, &str)> {
    let mut out = Vec::new();
    let mut quote: Option<(char, usize)> = None;
    let mut escaped = false;
    for (i, c) in arg.char_indices() {
        match quote {
            Some((q, start)) => {
                if escaped {
                    escaped = false;
                } else if c == '\\' {
                    escaped = true;
                } else if c == q {
                    quote = None;
                    let before = arg[..start - 1].trim_end();
                    if before.is_empty() || before.ends_with(['?', ':']) || before.ends_with("||") {
                        out.push((q, &arg[start..i]));
                    }
                }
            }
            None if matches!(c, '"' | '\'' | '`') => quote = Some((c, i + 1)),
            None => {}
        }
    }
    out
}

fn is_id(s: &str) -> bool {
    let mut chars = s.chars();
    chars.next().is_some_and(|c| c.is_ascii_alphabetic())
        && chars.all(|c| c.is_ascii_alphanumeric() || c == '-' || c == '_')
}

fn sources(dir: &Path, out: &mut Vec<PathBuf>) -> Result<()> {
    for entry in fs::read_dir(dir)?.filter_map(Result::ok) {
        let path = entry.path();
        let name = entry.file_name().to_string_lossy().into_owned();
        if path.is_dir() {
            if name != "test" && name != "gen" {
                sources(&path, out)?;
            }
        } else if name.ends_with(".ts") || name.ends_with(".tsx") {
            out.push(path);
        }
    }
    Ok(())
}

/// The Rust code that shows phrases, the file it reads, and the families of phrases it asks
/// for (`menu-…`).
const RUST: [(&str, &str, &[&str]); 6] = [
    ("crates/beezip-menu/src", "shell.ftl", &["menu"]),
    (
        "crates/beezip-preview/src",
        "shell.ftl",
        &["preview", "size", "type"],
    ),
    ("crates/beezip-commands/src", "shell.ftl", &["type"]),
    // The phrases the commands give their errors (`CmdError::with_text`), for the app.
    ("crates/beezip-commands/src", "app.ftl", &["error"]),
    (
        "apps/desktop/src-tauri/src",
        "app.ftl",
        &["memory", "update"],
    ),
    ("xtask/src", "setup.ftl", &["setup"]),
];

/// The phrases the Rust side asks for that English doesn't have. Rust names its phrases as
/// string literals (`words.get("menu-open")`, a `match` of ids), so in each place any literal
/// that looks like an id of one of its families must be one; ids made at run time
/// (`type-{format}`) are their crates' tests' to check.
fn check_rust(root: &Path) -> Result<Vec<String>> {
    let mut problems = Vec::new();
    for (dir, file, families) in RUST {
        let path = root.join("locales").join(ENGLISH).join(file);
        if !path.is_file() {
            continue;
        }
        let en = read(&path, &mut problems)?;
        let mut files = Vec::new();
        rust_sources(&root.join(dir), &mut files)?;
        for source in files {
            let text = fs::read_to_string(&source)?;
            for (i, literal) in literals(&text) {
                let Some((family, _)) = literal.split_once('-') else {
                    continue;
                };
                if is_id(literal)
                    && !literal.ends_with('-')
                    && families.contains(&family)
                    && !en.messages.contains_key(literal)
                {
                    let line = text[..i].lines().count().max(1);
                    problems.push(format!(
                        "{}:{line}: asks for `{literal}`, which locales/en/{file} doesn't have",
                        shown(&source)
                    ));
                }
            }
        }
    }
    Ok(problems)
}

/// Every `"…"` string literal in Rust code without an escape, with where it starts. Line
/// comments are skipped; a quote in a character (`'"'`) isn't a literal's.
fn literals(text: &str) -> Vec<(usize, &str)> {
    let bytes = text.as_bytes();
    let mut out = Vec::new();
    let mut i = 0;
    while i < bytes.len() {
        match bytes[i] {
            b'/' if bytes.get(i + 1) == Some(&b'/') => {
                i = text[i..].find('\n').map_or(bytes.len(), |n| i + n);
            }
            b'\'' if bytes.get(i + 1) == Some(&b'"') && bytes.get(i + 2) == Some(&b'\'') => {
                i += 3;
            }
            b'"' => {
                let start = i + 1;
                let mut end = start;
                let mut escaped = false;
                while end < bytes.len() && bytes[end] != b'"' {
                    escaped |= bytes[end] == b'\\';
                    end += if bytes[end] == b'\\' { 2 } else { 1 };
                }
                let end = end.min(bytes.len());
                if !escaped {
                    out.push((i, &text[start..end]));
                }
                i = end + 1;
            }
            _ => i += 1,
        }
    }
    out
}

fn rust_sources(dir: &Path, out: &mut Vec<PathBuf>) -> Result<()> {
    if !dir.is_dir() {
        return Ok(());
    }
    for entry in fs::read_dir(dir)?.filter_map(Result::ok) {
        let path = entry.path();
        if path.is_dir() {
            rust_sources(&path, out)?;
        } else if path.extension().is_some_and(|e| e == "rs") {
            out.push(path);
        }
    }
    Ok(())
}

/// A path as the repository names it.
fn shown(path: &Path) -> String {
    let s = path.to_string_lossy().replace('\\', "/");
    s.find("locales/")
        .or_else(|| s.find("apps/"))
        .or_else(|| s.find("crates/"))
        .or_else(|| s.find("xtask/"))
        .map_or(s.clone(), |at| s[at..].to_owned())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn tree(files: &[(&str, &str)]) -> tempfile::TempDir {
        let dir = tempfile::tempdir().expect("temp dir");
        for (path, text) in files {
            let p = dir.path().join(path);
            fs::create_dir_all(p.parent().expect("has a parent")).expect("mkdir");
            fs::write(p, text).expect("write");
        }
        dir
    }

    const EN: &str = "hello = Hello, { $name }.\nbye = Bye\nfiles = { $count ->\n    [one] One file\n   *[other] { $count } files\n}\n";

    fn problems(files: &[(&str, &str)]) -> Vec<String> {
        let dir = tree(files);
        check(&dir.path().join("locales"), &dir.path().join("apps")).expect("checks")
    }

    #[test]
    fn a_complete_language_passes() {
        let found = problems(&[
            (
                "locales/languages.json",
                r#"[{"tag":"en","name":"English"},{"tag":"de","name":"Deutsch"}]"#,
            ),
            ("locales/en/app.ftl", EN),
            (
                "locales/de/app.ftl",
                "-app = BeeZip\nhello = Hallo, { $name }, von { -app }.\nbye = Tschüss\nfiles = { $count ->\n    [one] Eine Datei\n   *[other] { $count } Dateien\n}\n",
            ),
            (
                "apps/a.tsx",
                "t(\"hello\", { name }); t(\"bye\"); t(`fil${x}`); set(\"nothing\")",
            ),
        ]);
        assert_eq!(found, Vec::<String>::new());
    }

    #[test]
    fn missing_extra_and_mismatched_phrases_fail() {
        let found = problems(&[
            (
                "locales/languages.json",
                r#"[{"tag":"en","name":"English"},{"tag":"de","name":"Deutsch"},{"tag":"fr","name":"Français"}]"#,
            ),
            ("locales/en/app.ftl", EN),
            (
                "locales/de/app.ftl",
                "hello = Hallo, { $nom }.\nextra = Mehr\nfiles = { -gone }\nfiles = x\n",
            ),
            ("locales/it/app.ftl", EN),
            ("apps/a.tsx", "t(\"nope\"); t(`zzz-${x}`)"),
        ]);
        let expected = [
            "languages.json: fr has no folder in locales/",
            "locales/it/ isn't in languages.json",
            "locales/de/app.ftl: `files` is given twice",
            "locales/de/app.ftl: `files` refers to `-gone`, which the file doesn't define",
            "locales/de/app.ftl: `bye` isn't translated",
            "locales/de/app.ftl: `files` uses no values, English $count",
            "locales/de/app.ftl: `hello` uses $nom, English $name",
            "locales/de/app.ftl: `extra` isn't in English",
            "apps/a.tsx:1: asks for `nope`, which locales/en/app.ftl doesn't have",
        ];
        for e in expected {
            assert!(
                found.iter().any(|f| f.ends_with(e) || f == e),
                "missing {e:?} in {found:#?}"
            );
        }
        assert!(
            found.iter().any(|f| f.contains("asks for `zzz-…`")),
            "{found:#?}"
        );
    }

    /// Each phrase a choice can ask for is checked, not what it compares; a table's ids count
    /// as asked for.
    #[test]
    fn choices_are_checked_and_tables_count() {
        let files = [
            (
                "locales/languages.json",
                r#"[{"tag":"en","name":"English"}]"#,
            ),
            ("locales/en/app.ftl", EN),
            (
                "apps/a.tsx",
                "t(k === \"x\" ? \"hello\" : m ?? \"gone\", { name: f(\"y\", 1) });\nt(a || `fil${b}`);\nconst T = [n, \"bye\"];",
            ),
        ];
        let found = problems(&files);
        assert_eq!(
            found,
            ["apps/a.tsx:1: asks for `gone`, which locales/en/app.ftl doesn't have"]
        );
        let dir = tree(&files);
        let (ids, prefixes, named) = asked_for(&dir.path().join("apps")).expect("reads");
        assert_eq!(ids.keys().collect::<Vec<_>>(), ["gone", "hello"]);
        assert_eq!(prefixes.keys().collect::<Vec<_>>(), ["fil"]);
        assert!(named.contains("bye"));
    }

    #[test]
    fn a_file_that_doesnt_parse_fails_with_its_line() {
        let found = problems(&[
            (
                "locales/languages.json",
                r#"[{"tag":"en","name":"English"}]"#,
            ),
            ("locales/en/app.ftl", "ok = Fine\nbroken = { $x\n"),
        ]);
        assert!(
            found
                .iter()
                .any(|f| f.starts_with("locales/en/app.ftl:2: doesn't parse")),
            "{found:#?}"
        );
    }

    #[test]
    fn the_repositorys_locales_pass() {
        let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("..");
        let found = check(&root.join("locales"), &root.join("apps/desktop/src")).expect("checks");
        assert_eq!(found, Vec::<String>::new());
        assert_eq!(check_rust(&root).expect("checks"), Vec::<String>::new());
    }

    #[test]
    fn rust_literals_are_found_whole() {
        let code = r#"let a = words.get("menu-open"); // "menu-not-this"
let q = '"'; let b = "say \"menu-x\""; let c = match x { A => "preview-label-size", _ => "" };"#;
        let found: Vec<&str> = literals(code).into_iter().map(|(_, s)| s).collect();
        assert_eq!(found, ["menu-open", "preview-label-size", ""]);
    }
}
