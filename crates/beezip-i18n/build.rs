//! Embeds `locales/<tag>/{app,shell,setup}.ftl` (docs/M19.md §3.1): one table per file name, so
//! a binary keeps only the tables it reads. Explorer's DLL reads `shell.ftl` alone.

use std::{env, fmt::Write as _, fs, path::PathBuf};

const FILES: [(&str, &str); 3] = [
    ("APP", "app.ftl"),
    ("SHELL", "shell.ftl"),
    ("SETUP", "setup.ftl"),
];

fn main() {
    let manifest = PathBuf::from(env::var_os("CARGO_MANIFEST_DIR").expect("set by cargo"));
    let locales = manifest.join("../../locales");
    println!("cargo:rerun-if-changed={}", locales.display());
    let mut tags: Vec<String> = fs::read_dir(&locales)
        .map(|dir| {
            dir.filter_map(Result::ok)
                .filter(|e| e.path().is_dir())
                .filter_map(|e| e.file_name().to_str().map(str::to_owned))
                .collect()
        })
        .unwrap_or_default();
    // English first: it's the source, and what every other language falls back to.
    tags.sort_by_key(|t| (t != "en", t.clone()));
    let mut out = String::new();
    let _ = writeln!(out, "/// Every language in `locales/`, English first.");
    let _ = writeln!(out, "pub(crate) const TAGS: &[&str] = &{tags:?};");
    for (table, file) in FILES {
        let _ = writeln!(out, "/// Each language's `{file}`.");
        let _ = writeln!(out, "pub(crate) const {table}: &[(&str, &str)] = &[");
        for tag in &tags {
            let path = locales.join(tag).join(file);
            println!("cargo:rerun-if-changed={}", path.display());
            if path.is_file() {
                let _ = writeln!(
                    out,
                    "    ({tag:?}, include_str!({:?})),",
                    path.display().to_string()
                );
            }
        }
        let _ = writeln!(out, "];");
    }
    let dest = PathBuf::from(env::var_os("OUT_DIR").expect("set by cargo")).join("locales.rs");
    fs::write(dest, out).expect("OUT_DIR is writable");
}
