# `.bhive` fixtures of M17

Recovery data (docs/bhive.md §14): Reed–Solomon blocks inside the archive that mend damage byte
for byte. Written by `cargo xtask gen-fixtures` (`xtask/src/fixtures/bhive.rs`, `m17_fixtures`);
`--check` fails when a file here differs from what it would write. `manifest.json` says what
each archive must list and hold (those of M17's tree) and where its recovery data is: every
part, first first, with its block's shape and amount, and the ranges no part covers.
`vectors.json` works one small part through the code, and one mend.
`crates/beezip-core/tests/bhive_recovery.rs` checks BeeZip against both, and so do
`docs/bhive_reader.py`, the reader written from the specification alone, and
`tests/bhive_reader/test_reader.py`, which also damages each archive and mends it.

| File | What |
|---|---|
| `plain.bhive` | M15's tree and 150 KB of noise at Balanced, with 3 % recovery data: one part, the whole file, whose 64 KiB floor makes 128 recovery blocks of 512 bytes |
| `sealed.bhive` | the same tree at Fast, encrypted with the password `honey`, 3 % recovery data: found, checked and mended without the password |
| `uncovered.bhive` | `plain.bhive` and a version a writer without recovery data appended (a copy of its index block and a footer): those bytes are uncovered |
| `signed.bhive` | `../bhive-m14/spec-signed.bhive` with 5 % recovery data added (a block, a copy of its index block and a footer): its signature still checks |
| `added.bhive` | `../bhive-m15/versions-plain.bhive` with 3 % recovery data added: its five versions, as before |
| `versions.bhive` | Balanced, 3 %: created from a tree, then a file added, one renamed and one removed, each edit in place with a part of its own: four parts, end to end |
| `vectors.json` | the field's first powers of 2 and a few inverses, one chunk's symbols, a part of 300 bytes in blocks of 128 with its two recovery blocks and every checksum, and a mend of two data blocks: what is left of the recovery blocks used, the inverse, the blocks rebuilt |

`versions.bhive` and `versions.json`, which says what each of its versions holds, are written
once by `write_the_fixtures` in `crates/beezip-core/tests/bhive_recovery.rs`
(`cargo test -p beezip-core --test bhive_recovery write_the_fixtures -- --ignored`): section 7
records when each version was written, so writing them again gives other bytes.

Every reader of version 1 reads these files as it reads them without their recovery blocks,
which nothing in them points at. They are drafts of §14 until BeeZip 1.0.0 is released; from
then on they stay as they are, as the M13 fixtures in `../bhive/` do.
