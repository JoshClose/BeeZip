//! A SHA-256 of every file and the archive's comment (docs/M15.md §4, §6; docs/bhive.md §6.1,
//! §6.2), and whole-file dedup (docs/M15.md §5, decision 7; docs/bhive.md §10).
//!
//! - **Section 4** holds a value for each entry: `0`, or `1` and the SHA-256 of the file's bytes.
//!   A writer hashes every new file from the bytes it reads anyway; an edit copies a kept
//!   entry's hash. A reader checks a whole file against it (`check.rs`), and ignores a section 4
//!   that breaks its rules rather than refusing the archive.
//! - **Section 6** is the comment, UTF-8 text of at most 64 KiB.
//! - **[`WholeFiles`]** is what a writer knows of the files it holds, by size and SHA-256, so a
//!   new file with the same bytes as one of them stores nothing.

use std::{
    collections::{HashMap, HashSet},
    hash::{BuildHasherDefault, Hasher},
};

use sha2::Digest;
use xxhash_rust::xxh3::xxh3_64;

use super::layout::{Extent, Item, Kind};
use crate::{Error, Result};

/// Index section 4: each file's SHA-256 (docs/bhive.md §6.1). Even, so signatures cover it.
pub const SECTION_FILE_HASHES: u64 = 4;
/// Index section 6: the archive's comment (docs/bhive.md §6.2). Even, so signatures cover it.
pub const SECTION_COMMENT: u64 = 6;
/// The longest comment, in bytes of UTF-8.
pub const MAX_COMMENT: usize = 65_536;

/// A SHA-256.
pub type Sha = [u8; 32];

/// The SHA-256 of `data`.
pub fn sha256(data: &[u8]) -> Sha {
    let mut h = FileHasher::default();
    h.update(data);
    h.finish()
}

/// A file's SHA-256 as its bytes go by. sha2 uses the processor's SHA instructions where it has
/// them: about 2.8 GB/s on one thread (docs/M15.md §7).
#[derive(Clone, Default)]
pub struct FileHasher(sha2::Sha256);

impl FileHasher {
    pub fn update(&mut self, data: &[u8]) {
        self.0.update(data);
    }

    pub fn finish(self) -> Sha {
        let mut out = [0; 32];
        out.copy_from_slice(&self.0.finalize());
        out
    }
}

/// Section 4 as a writer builds it, an entry at a time in the index's order.
#[derive(Debug, Clone, Default)]
pub struct FileHashes {
    bytes: Vec<u8>,
    /// Whether any entry has a hash: an archive none of whose files has one (every entry kept
    /// from an archive written before M15) gets no section 4, so its signatures' manifest stays
    /// the one they were made over.
    any: bool,
}

impl FileHashes {
    /// The next entry's value: its hash, or none for a folder, a link, or a file kept from an
    /// archive that had none for it.
    pub fn push(&mut self, sha: Option<&Sha>) {
        match sha {
            Some(sha) => {
                self.bytes.push(1);
                self.bytes.extend_from_slice(sha);
                self.any = true;
            }
            None => self.bytes.push(0),
        }
    }

    /// The section's bytes, when any entry has a hash.
    pub fn section(&self) -> Option<&[u8]> {
        self.any.then_some(self.bytes.as_slice())
    }

    /// [`FileHashes::section`], taken.
    pub fn into_section(self) -> Option<Vec<u8>> {
        self.any.then_some(self.bytes)
    }
}

/// Section 4's values, one for each of `items`, or `None` when it breaks a rule and is ignored
/// as a whole (docs/bhive.md §6.1): a value that is neither `0` nor `1`, a count that isn't the
/// entries', a hash for an entry that isn't a file, bytes left over.
pub fn parse_file_hashes(body: &[u8], items: &[Item]) -> Option<Vec<Option<Sha>>> {
    let mut out = Vec::with_capacity(items.len().min(body.len()));
    let mut rest = body;
    for item in items {
        let (&value, after) = rest.split_first()?;
        match value {
            0 => {
                out.push(None);
                rest = after;
            }
            1 if item.kind == Kind::File => {
                let sha: Sha = after.get(..32)?.try_into().ok()?;
                out.push(Some(sha));
                rest = &after[32..];
            }
            _ => return None,
        }
    }
    rest.is_empty().then_some(out)
}

/// The comment section 6 holds, shown as text whatever its bytes: what isn't UTF-8 is replaced.
/// An empty one is none.
pub fn parse_comment(body: &[u8]) -> Option<String> {
    (!body.is_empty()).then(|| String::from_utf8_lossy(body).into_owned())
}

/// Refuses a comment longer than docs/bhive.md §6.2 allows.
pub fn check_comment(comment: &str) -> Result<()> {
    if comment.len() > MAX_COMMENT {
        return Err(Error::invalid_args(format!(
            "a comment of {} bytes; a .bhive's comment is at most 64 KiB",
            comment.len()
        )));
    }
    Ok(())
}

/// What a file's first 4 MiB look like, cheaply: an XXH3 of 16 pieces of 4 KiB spread over
/// them (all of them, when there are no more than 64 KiB) and their length. Two files of one
/// size whose first bytes print alike are likely the same file, and worth hashing whole before
/// the second is stored ([`WholeFiles::might_hold`]).
pub fn head_print(head: &[u8]) -> u64 {
    const PIECE: usize = 4 << 10;
    const PIECES: usize = 16;
    let head = &head[..head.len().min(super::chunk::SEGMENT)];
    if head.len() <= PIECE * PIECES {
        return xxh3_64(head) ^ head.len() as u64;
    }
    let mut sample = Vec::with_capacity(PIECE * PIECES);
    let step = (head.len() - PIECE) / (PIECES - 1);
    for i in 0..PIECES {
        sample.extend_from_slice(&head[i * step..i * step + PIECE]);
    }
    xxh3_64(&sample) ^ head.len() as u64
}

/// Keys that are hashes already: their first eight bytes are the table's hash.
#[derive(Default)]
struct FirstBytes(u64);

impl Hasher for FirstBytes {
    fn finish(&self) -> u64 {
        self.0
    }

    fn write(&mut self, bytes: &[u8]) {
        for &b in bytes {
            self.0 = self.0.rotate_left(8) ^ u64::from(b);
        }
    }

    fn write_u64(&mut self, v: u64) {
        self.0 ^= v;
    }
}

/// A SHA-256 as a table key, hashed by its first eight bytes.
#[derive(Clone, Copy, PartialEq, Eq)]
struct Key(Sha);

impl std::hash::Hash for Key {
    fn hash<H: Hasher>(&self, state: &mut H) {
        let mut first = [0u8; 8];
        first.copy_from_slice(&self.0[..8]);
        state.write_u64(u64::from_le_bytes(first));
    }
}

/// Files smaller than this are stored where they fall, as chunks are (`chunk::MIN_SHARED`): an
/// extent into another cell costs a reader that cell, and saves little.
pub const MIN_WHOLE: u64 = super::chunk::MIN_SHARED as u64;
/// The files remembered at most: about 300 MiB of table. Past it, files are still stored, and no
/// longer looked for.
const MAX_WHOLE: usize = 4 << 20;

/// Whole-file dedup (docs/M15.md §5, decision 7; docs/bhive.md §10): the files an archive holds,
/// by size and SHA-256, and their extents. A writer feeds it every file it keeps from the archive
/// it edits ([`WholeFiles::insert`] with the kept entry's hash and its extents in the new file),
/// and every file it writes; before it stores a new file, it looks for one with the same size
/// and hash ([`WholeFiles::find`]), and if there is one, the new entry takes that one's extents
/// and stores nothing: a moved, renamed, copied or restored file costs no bytes.
///
/// The extents must name cells of the file being written, which an edit in place keeps under
/// their numbers (docs/bhive.md §3.3) and a rewrite renumbers, so a rewrite inserts a kept
/// entry's extents as they are after the copy. Files under [`MIN_WHOLE`] are left out.
///
/// The hash is known before a file is stored when it is read whole first, as the loaders read
/// files that fit in a cell. A bigger file is stored as it is read, so a writer hashes it first
/// only when [`WholeFiles::might_hold`] says an entry may have its bytes: one of its size whose
/// first bytes print alike ([`head_print`]), or of its size and kept from an archive, whose
/// first bytes aren't known.
pub struct WholeFiles {
    /// Each file's size, and its extents as `extents[first..first + count]`.
    files: HashMap<Key, Vec<(u64, usize, usize)>, BuildHasherDefault<FirstBytes>>,
    extents: Vec<Extent>,
    /// From this size on a file is streamed rather than read whole, and these say which sizes
    /// and first bytes a file may be found with before it is hashed.
    big: u64,
    printed: HashSet<(u64, u64)>,
    unprinted: HashSet<u64>,
    count: usize,
}

impl WholeFiles {
    /// An empty map for a writer that reads files of more than `big` bytes as it stores them:
    /// its cell size.
    pub fn new(big: u64) -> Self {
        Self {
            files: HashMap::default(),
            extents: Vec::new(),
            big,
            printed: HashSet::new(),
            unprinted: HashSet::new(),
            count: 0,
        }
    }

    /// A file the archive holds: `size` bytes with this SHA-256, at `extents`. `print` is its
    /// [`head_print`] when it was written here; `None` for a file kept from an archive. The
    /// first file with a size and hash is the one later ones find.
    pub fn insert(&mut self, size: u64, sha: &Sha, extents: &[Extent], print: Option<u64>) {
        if size < MIN_WHOLE || self.count >= MAX_WHOLE {
            return;
        }
        let same = self.files.entry(Key(*sha)).or_default();
        if same.iter().any(|&(s, _, _)| s == size) {
            return;
        }
        same.push((size, self.extents.len(), extents.len()));
        self.extents.extend_from_slice(extents);
        self.count += 1;
        if size > self.big {
            match print {
                Some(p) => self.printed.insert((size, p)),
                None => self.unprinted.insert(size),
            };
        }
    }

    /// The extents of a file of `size` bytes with this SHA-256, if the archive holds one.
    pub fn find(&self, size: u64, sha: &Sha) -> Option<&[Extent]> {
        let &(_, first, count) = self
            .files
            .get(&Key(*sha))?
            .iter()
            .find(|&&(s, _, _)| s == size)?;
        Some(&self.extents[first..first + count])
    }

    /// Whether a file of `size` bytes (more than the cell size) whose first bytes print as
    /// `print` may be one the archive holds, and so worth hashing before it is stored.
    pub fn might_hold(&self, size: u64, print: u64) -> bool {
        size >= MIN_WHOLE
            && (self.unprinted.contains(&size) || self.printed.contains(&(size, print)))
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::format::bhive::layout::Item;

    fn item(kind: Kind) -> Item {
        Item {
            kind,
            path: b"x".to_vec(),
            modified: None,
            created: None,
            mode: None,
            attrs: None,
            first: 0,
            count: 0,
            size: 0,
            target: Vec::new(),
        }
    }

    #[test]
    fn sha256_is_sha256() {
        // FIPS 180-2's "abc".
        assert_eq!(
            sha256(b"abc"),
            [
                0xba, 0x78, 0x16, 0xbf, 0x8f, 0x01, 0xcf, 0xea, 0x41, 0x41, 0x40, 0xde, 0x5d, 0xae,
                0x22, 0x23, 0xb0, 0x03, 0x61, 0xa3, 0x96, 0x17, 0x7a, 0x9c, 0xb4, 0x10, 0xff, 0x61,
                0xf2, 0x00, 0x15, 0xad
            ]
        );
        let mut h = FileHasher::default();
        h.update(b"a");
        h.update(b"bc");
        assert_eq!(h.finish(), sha256(b"abc"));
    }

    #[test]
    fn section_4_round_trips_and_breaks_as_a_whole() {
        let items = [item(Kind::Folder), item(Kind::File), item(Kind::File)];
        let mut s = FileHashes::default();
        assert_eq!(s.section(), None);
        s.push(None);
        assert_eq!(s.section(), None, "no hash: no section");
        s.push(Some(&[7; 32]));
        s.push(None);
        let body = s.section().unwrap().to_vec();
        assert_eq!(body.len(), 1 + 33 + 1);
        assert_eq!(
            parse_file_hashes(&body, &items),
            Some(vec![None, Some([7; 32]), None])
        );
        // Too few values, too many, bytes left, a value of 2, a hash cut short.
        assert_eq!(parse_file_hashes(&body, &items[..2]), None);
        assert_eq!(parse_file_hashes(&body[..body.len() - 1], &items), None);
        assert_eq!(
            parse_file_hashes(&[body.clone(), vec![0]].concat(), &items),
            None
        );
        assert_eq!(parse_file_hashes(&[0, 2, 0], &items), None);
        assert_eq!(parse_file_hashes(&[0, 1, 0, 0], &items), None);
        // A hash for a folder.
        let mut folder = vec![1];
        folder.extend_from_slice(&[7; 32]);
        folder.extend_from_slice(&[0, 0]);
        assert_eq!(parse_file_hashes(&folder, &items), None);
        assert_eq!(parse_file_hashes(&[], &[]), Some(Vec::new()));
    }

    #[test]
    fn comments() {
        assert_eq!(parse_comment(b""), None);
        assert_eq!(parse_comment(b"hi\n").as_deref(), Some("hi\n"));
        assert_eq!(parse_comment(b"a\xffb").as_deref(), Some("a\u{fffd}b"));
        assert!(check_comment(&"x".repeat(MAX_COMMENT)).is_ok());
        assert!(check_comment(&"x".repeat(MAX_COMMENT + 1)).is_err());
    }

    #[test]
    fn whole_files_are_found_by_size_and_hash() {
        let x = |cell| Extent {
            cell,
            offset: 0,
            len: 600,
        };
        let mut w = WholeFiles::new(1000);
        w.insert(600, &[1; 32], &[x(0)], None);
        w.insert(600, &[1; 32], &[x(9)], None);
        w.insert(100, &[2; 32], &[x(1)], None);
        w.insert(5000, &[3; 32], &[x(2), x(3)], Some(77));
        w.insert(6000, &[4; 32], &[x(4)], None);
        assert_eq!(w.find(600, &[1; 32]), Some(&[x(0)][..]), "the first stays");
        assert_eq!(w.find(601, &[1; 32]), None);
        assert_eq!(w.find(100, &[2; 32]), None, "too small to share");
        assert_eq!(w.find(5000, &[3; 32]), Some(&[x(2), x(3)][..]));
        assert!(w.might_hold(5000, 77));
        assert!(!w.might_hold(5000, 78));
        assert!(w.might_hold(6000, 1), "kept: its first bytes aren't known");
        assert!(!w.might_hold(7000, 77));
    }

    #[test]
    fn head_prints_tell_files_apart() {
        let a = crate::format::bhive::chunk::tests::noise(5 << 20, 1);
        let mut b = a.clone();
        assert_eq!(head_print(&a), head_print(&b));
        b[2 << 20] ^= 1;
        // A byte outside the pieces may not change it; one inside does.
        let step = ((4 << 20) - (4 << 10)) / 15;
        b[step * 3 + 5] ^= 1;
        assert_ne!(head_print(&a), head_print(&b));
        assert_eq!(
            head_print(&a[..4 << 20]),
            head_print(&a),
            "the first 4 MiB only"
        );
        assert_ne!(head_print(b"short"), head_print(b"shorter"));
    }
}
