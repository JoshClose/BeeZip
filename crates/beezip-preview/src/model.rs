//! What the reading thread hands the window (docs/M16.md §3): the summary as label/value rows,
//! the notes under it, and the tree. All of it is made on the reading thread, so the window only
//! draws.

use std::time::SystemTime;

use beezip_core::Encryption;
use beezip_core::preview::{PreviewOptions, Summary};
use windows::Win32::Foundation::{FILETIME, SYSTEMTIME};
use windows::Win32::System::Time::{FileTimeToSystemTime, SystemTimeToTzSpecificLocalTime};

use crate::strings::{self, Label, label};
use crate::tree::Tree;

/// At most this many lines of a comment show.
const COMMENT_LINES: usize = 3;

#[derive(Debug)]
pub struct Prepared {
    /// `ZIP archive`, `tar archive, Zstandard`.
    pub type_line: String,
    /// Label and value; a comment's later lines have an empty label.
    pub rows: Vec<(String, String)>,
    /// Paragraphs under the rows: the time limit, encrypted names, an empty archive.
    pub notes: Vec<String>,
    pub tree: Tree,
}

/// The summary made ready to show. The entries go into the tree.
pub fn prepare(mut summary: Summary, opts: &PreviewOptions) -> Prepared {
    let entries = std::mem::take(&mut summary.entries);
    let tree = Tree::build(&entries);
    drop(entries);
    describe(&summary, tree, opts)
}

fn describe(s: &Summary, tree: Tree, opts: &PreviewOptions) -> Prepared {
    let mut rows = Vec::new();
    let mut notes = Vec::new();
    let listed = !s.names_encrypted && (s.complete || tree.rows() > 0);
    if listed {
        rows.push((
            label(Label::Contents),
            strings::contents(tree.files, tree.folders, tree.links, s.complete),
        ));
        if let Some(size) = tree.size {
            rows.push((label(Label::Size), strings::size(size)));
        }
    }
    let unpacked = tree.size.filter(|_| s.complete && listed);
    rows.push((
        label(Label::Packed),
        strings::packed(s.packed, unpacked, s.volumes),
    ));
    if !s.methods.is_empty() {
        rows.push((label(Label::Method), strings::method(&s.methods, s.solid)));
    }
    if !s.names_encrypted
        && let Some(e) = strings::encrypted(s.encryption)
    {
        rows.push((label(Label::Encrypted), e));
    }
    if let Some(v) = &s.versions {
        let latest = v.latest.and_then(local_time);
        rows.push((
            label(Label::Versions),
            strings::versions(v.count, latest.as_deref()),
        ));
    }
    if s.signed {
        rows.push((label(Label::Signed), strings::signed_yes()));
    }
    if let Some(comment) = &s.comment {
        let lines: Vec<&str> = comment.lines().collect();
        for (i, line) in lines.iter().take(COMMENT_LINES).enumerate() {
            let label = if i == 0 {
                label(Label::Comment)
            } else {
                String::new()
            };
            let mut line = (*line).to_owned();
            if i + 1 == COMMENT_LINES && lines.len() > COMMENT_LINES {
                line.push('…');
            }
            rows.push((label, line));
        }
    }
    if s.names_encrypted || s.encryption == Encryption::All && tree.rows() == 0 {
        notes.push(strings::names_encrypted());
    } else if !s.complete {
        notes.push(strings::stopped(limit_seconds(!s.codecs.is_empty(), opts)));
    } else if tree.rows() == 0 {
        notes.push(strings::empty());
    }
    Prepared {
        type_line: strings::type_line(s.format, &s.codecs),
        rows,
        notes,
        tree,
    }
}

/// The limit that stopped it, as `summarize` picks it: a second for an archive inside a
/// compression layer, the safety stop otherwise.
pub fn limit_seconds(layered: bool, opts: &PreviewOptions) -> u64 {
    let limit = if layered {
        opts.decode_limit
    } else {
        opts.limit
    };
    limit.as_secs().max(1)
}

/// `2026-11-03 14:05` in local time, as the app writes times.
fn local_time(t: SystemTime) -> Option<String> {
    let ticks = beezip_core::time::to_ntfs(t);
    let ft = FILETIME {
        dwLowDateTime: ticks as u32,
        dwHighDateTime: (ticks >> 32) as u32,
    };
    let mut utc = SYSTEMTIME::default();
    let mut local = SYSTEMTIME::default();
    // SAFETY: plain conversions between structs on the stack.
    unsafe {
        FileTimeToSystemTime(&ft, &mut utc).ok()?;
        SystemTimeToTzSpecificLocalTime(None, &utc, &mut local).ok()?;
    }
    Some(format!(
        "{:04}-{:02}-{:02} {:02}:{:02}",
        local.wYear, local.wMonth, local.wDay, local.wHour, local.wMinute
    ))
}

#[cfg(test)]
mod tests {
    use beezip_core::preview::{PreviewEntry, PreviewKind, Versions};
    use beezip_core::{CodecId, FormatId};

    use super::*;

    fn summary() -> Summary {
        Summary {
            format: FormatId::SevenZ,
            codecs: Vec::new(),
            methods: vec!["LZMA2:24".into()],
            entries: vec![
                PreviewEntry {
                    path: "a/b.txt".into(),
                    kind: PreviewKind::File,
                    size: Some(3000),
                },
                PreviewEntry {
                    path: "a/c.txt".into(),
                    kind: PreviewKind::File,
                    size: Some(1000),
                },
            ],
            complete: true,
            names_encrypted: false,
            encryption: Encryption::None,
            solid: true,
            size: 4000,
            packed: 1000,
            volumes: 1,
            comment: Some("one\ntwo\nthree\nfour".into()),
            versions: Some(Versions {
                count: 3,
                latest: None,
            }),
            signed: true,
        }
    }

    #[test]
    fn a_summary_becomes_rows() {
        let p = prepare(summary(), &PreviewOptions::default());
        assert_eq!(p.type_line, "7z archive");
        let rows: Vec<String> = p.rows.iter().map(|(l, v)| format!("{l}: {v}")).collect();
        assert_eq!(
            rows,
            [
                "Contents: 2 files in 1 folder",
                "Size: 3.9 KiB",
                "Packed: 1000 B (25%)",
                "Method: LZMA2:24, solid",
                "Versions: 3",
                "Signed: Yes · check it in BeeZip",
                "Comment: one",
                ": two",
                ": three…",
            ]
        );
        assert!(p.notes.is_empty());
        assert_eq!(p.tree.rows(), 3, "the single top folder starts open");
    }

    #[test]
    fn a_cut_listing_says_so() {
        let mut s = summary();
        s.format = FormatId::Tar;
        s.codecs = vec![CodecId::Zstd];
        s.complete = false;
        let p = prepare(s, &PreviewOptions::default());
        assert_eq!(p.type_line, "tar archive, Zstandard");
        assert_eq!(p.rows[0].1, "2 files in 1 folder so far");
        assert_eq!(p.rows[2].1, "1000 B", "no share of a size not all read");
        assert_eq!(p.notes, [strings::stopped(1)]);
    }

    #[test]
    fn encrypted_names_leave_only_the_note() {
        let mut s = summary();
        s.entries.clear();
        s.names_encrypted = true;
        s.encryption = Encryption::All;
        s.comment = None;
        let p = prepare(s, &PreviewOptions::default());
        assert!(!p.rows.iter().any(|(l, _)| *l == label(Label::Contents)));
        assert!(!p.rows.iter().any(|(l, _)| *l == label(Label::Encrypted)));
        assert_eq!(p.notes, [strings::names_encrypted()]);
        assert_eq!(p.tree.rows(), 0);
    }
}
