# `.bhive` fixtures of M15

Index sections 4 and 6 (docs/bhive.md §6.1, §6.2): a SHA-256 of every file, and the archive's
comment. Written by `cargo xtask gen-fixtures` (`xtask/src/fixtures/bhive.rs`, `m15_fixtures`);
`--check` fails when a file here differs from what it would write. `manifest.json` says what
each archive must list and hold, its comment, and the files whose bytes don't match their hash.
`crates/beezip-core/tests/bhive.rs` checks BeeZip against it, and `docs/bhive_reader.py`, the
reader written from the specification alone; `tests/bhive_reader/test_reader.py` reads them too.

| File | What |
|---|---|
| `hashes.bhive` | a small tree at Balanced, written by BeeZip with a comment: a file and a copy of it (the copy is the file's extents, docs/bhive.md §10), two copies of a file too small to share, an empty file, text beyond ASCII, noise, folders, and no link, so every system extracts all of it |
| `hashes-none.bhive` | the same tree at None, without a comment |
| `damaged-hash.bhive` | `hashes.bhive` with one bit of `honey/a.txt`'s SHA-256 in section 4 changed, and the index written again (stored) around it: testing and extracting find that file damaged, and only it; its copy, whose hash is still right, reads |
| `bad-section-4.bhive` | `hashes.bhive` with section 4 one byte short: a reader ignores it as a whole, so no file has a hash, and everything reads |

The tree is the same in each, so a test can compare them. These are drafts of version 1's
sections 4 and 6 until BeeZip 1.0.0 is released; from then on they stay as they are, as the M13
fixtures in `../bhive/` do.
