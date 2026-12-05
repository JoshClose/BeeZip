//! Putting what changed in a folder an archive was open as back into the archive (docs/M18.md
//! §3.6): [`EditOp::Put`](super::EditOp::Put). The folder names the archive's entries as
//! extraction makes them (`safefs::sanitize`), so a changed file goes back to the entry it
//! shows, a new one goes in at its place under the archive's own names for the folders it is
//! in, and the archive's files no longer in the folder come out. All of it is one rewrite.

use std::{
    collections::{HashMap, HashSet},
    path::{Path, PathBuf},
};

use super::{Action, Change, Plan, key, place, refuse_orphans, shown};
use crate::{
    Ctx, Error, Result,
    format::{Entry, normalize},
    ops::CreateOptions,
    safefs::{OverwritePolicy, sanitize::sanitize},
};

/// What to put into an archive from a folder it was open as.
#[derive(Debug, Clone, Default)]
pub struct PutOptions {
    /// The folder.
    pub folder: PathBuf,
    /// Files and folders in it, relative to it (`\` or `/` separated): each replaces the entry
    /// of the archive it shows, or goes in where it is. A folder goes with everything in it.
    pub items: Vec<PathBuf>,
    /// The archive's files and folders no longer in the folder, by the path the folder showed
    /// them at: taken out, a folder with everything under it. A path the archive doesn't have
    /// is passed over.
    pub gone: Vec<PathBuf>,
}

/// The archive's own paths, by the path the folder shows each at, folded: every entry's, and
/// the folders' its path goes through.
struct Names(HashMap<String, String>);

/// A path the folder shows, as a key: `\`-separated, folded as Windows compares names.
fn fold(components: &[String]) -> String {
    components.join("\\").to_lowercase()
}

/// A path relative to the folder, as its components. `..` isn't one a folder shows.
fn components(rel: &Path) -> Result<Vec<String>> {
    let text = rel.to_string_lossy().replace('\\', "/");
    let comps: Vec<String> = text
        .split('/')
        .filter(|c| !c.is_empty() && *c != ".")
        .map(str::to_owned)
        .collect();
    if comps.iter().any(|c| c == "..") {
        return Err(Error::invalid_args(format!(
            "`{}` climbs out of the folder",
            rel.display()
        )));
    }
    Ok(comps)
}

impl Names {
    fn of(entries: &[Entry]) -> Self {
        let mut map = HashMap::new();
        for e in entries {
            let Ok(safe) = sanitize(&e.path) else {
                continue;
            };
            let path = normalize(&e.path);
            let raw: Vec<&str> = path
                .split('/')
                .filter(|c| !c.is_empty() && *c != ".")
                .collect();
            if raw.len() == safe.components.len() {
                for i in 1..=raw.len() {
                    map.entry(fold(&safe.components[..i]))
                        .or_insert_with(|| raw[..i].join("/"));
                }
            } else if !safe.components.is_empty() {
                // A prefix was stripped (`C:`, `/`): only the whole path is known.
                map.entry(fold(&safe.components)).or_insert(path);
            }
        }
        Self(map)
    }

    /// The archive's path for one the folder shows, when the archive has it.
    fn exact(&self, comps: &[String]) -> Option<&String> {
        self.0.get(&fold(comps))
    }

    /// Where `comps` goes in the archive: under the archive's own names for as much of it as
    /// the archive has, the rest as the folder names it.
    fn place(&self, comps: &[String]) -> String {
        for i in (1..=comps.len()).rev() {
            if let Some(have) = self.exact(&comps[..i]) {
                let rest = &comps[i..];
                return if rest.is_empty() {
                    have.clone()
                } else {
                    format!("{have}/{}", rest.join("/"))
                };
            }
        }
        comps.join("/")
    }
}

pub(super) fn plan_put(
    archive: &Path,
    entries: &[Entry],
    put: &PutOptions,
    cx: &mut dyn Ctx,
) -> Result<Plan> {
    let names = Names::of(entries);
    let mut removed: HashSet<usize> = HashSet::new();
    let mut changes = Vec::new();
    for rel in &put.gone {
        let Some(path) = names.exact(&components(rel)?) else {
            continue;
        };
        let k = key(path);
        let under = format!("{k}/");
        for e in entries {
            let ek = key(&e.path);
            if (ek == k || ek.starts_with(&under)) && removed.insert(e.id) {
                changes.push(Change {
                    action: Action::Remove,
                    path: e.path.clone(),
                    from: None,
                });
            }
        }
    }
    refuse_orphans(&shown(archive), entries, &removed)?;
    let mut planned = Vec::new();
    for rel in &put.items {
        let comps = components(rel)?;
        if comps.is_empty() {
            continue;
        }
        let to = names.place(&comps);
        let on_disk = put.folder.join(comps.join(std::path::MAIN_SEPARATOR_STR));
        for mut p in crate::ops::plan(&[on_disk], archive, &CreateOptions::default())? {
            // Planned as `name/rest`, under the name it has on disk: `to/rest`.
            p.entry.path = match p.entry.path.split_once('/') {
                Some((_, rest)) => format!("{to}/{rest}"),
                None => to.clone(),
            };
            planned.push(p);
        }
    }
    place(
        archive,
        entries,
        planned,
        OverwritePolicy::Always,
        removed,
        changes,
        cx,
    )
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::EntryKind;

    fn entries(paths: &[&str]) -> Vec<Entry> {
        paths
            .iter()
            .enumerate()
            .map(|(i, p)| {
                let kind = if p.ends_with('/') {
                    EntryKind::Dir
                } else {
                    EntryKind::File
                };
                Entry::new(i, (*p).to_owned(), kind)
            })
            .collect()
    }

    fn comps(rel: &str) -> Vec<String> {
        components(Path::new(rel)).unwrap()
    }

    #[test]
    fn the_folders_names_lead_back_to_the_archives() {
        let names = Names::of(&entries(&["Docs/a:b.txt", "Docs/notes/", "x/y/z.txt"]));
        let safe = sanitize("a:b.txt").unwrap().components.join("");
        assert_ne!(safe, "a:b.txt", "a name Windows can't hold");
        // A changed file goes back to its own entry, whatever the case and separators.
        assert_eq!(
            names.place(&comps(&format!(r"docs\{safe}"))),
            "Docs/a:b.txt"
        );
        assert_eq!(
            names.exact(&comps(&format!("DOCS/{safe}"))).unwrap(),
            "Docs/a:b.txt"
        );
        // A new one goes under the archive's own folder names, implied ones too.
        assert_eq!(
            names.place(&comps(r"docs\notes\new.txt")),
            "Docs/notes/new.txt"
        );
        assert_eq!(names.place(&comps(r"X\Y\new\deep.txt")), "x/y/new/deep.txt");
        assert_eq!(names.place(&comps(r"mine\a.txt")), "mine/a.txt");
        // Only what the archive has is taken out.
        assert!(names.exact(&comps(r"docs\gone.txt")).is_none());
        assert_eq!(names.exact(&comps("x")).unwrap(), "x");
    }

    #[test]
    fn paths_climbing_out_are_refused() {
        assert!(components(Path::new(r"a\..\..\b")).is_err());
        assert_eq!(comps(r".\a\\b\"), ["a", "b"]);
    }
}
