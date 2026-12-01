# `.bhive` files added to in place (docs/M15.md §3, §5)

`versions-` and `cut-` files: archives BeeZip edited in place, each edit kept as a version, and
the same with one more append cut short. `versions-manifest.json` says what each version holds
(its entries, with each file's size and SHA-256) and where it ends, and for a `cut-` file how
many bytes follow its last complete version.

Written once by `write_the_fixtures` in `crates/beezip-core/tests/bhive_versions.rs`
(`cargo test -p beezip-core --test bhive_versions write_the_fixtures -- --ignored`). Section 7
records when each version was written, so writing them again gives other bytes: they are kept
as they are, and checked against the manifest by `the_fixtures_read_as_their_records_say` and
`the_python_reader_reads_every_version` (same file), by `recovery_reaches_the_cells_of_a_cut_short_file`
(`crates/beezip-core/src/format/bhive/tests.rs`) and by `tests/bhive_reader/test_reader.py`.

| File | What |
|---|---|
| `versions-plain.bhive` | Balanced, cells of 8 KiB: created from a tree (a text, noise, a small file, an empty folder), then a file added, one renamed, one removed, and the text replaced by a copy with ten bytes changed, which dedups against the old one: five versions |
| `versions-sealed.bhive` | Fast, encrypted with the password `honey` and a recovery key: created, a file added, one removed: three versions |
| `cut-cell.bhive` | `versions-plain.bhive` and an add of 30,000 bytes of noise cut inside its second cell: the first new cell whole |
| `cut-index.bhive` | `versions-plain.bhive` and a rename whose index is whole and whose footer wasn't written |
| `cut-sealed.bhive` | `versions-sealed.bhive` and an add cut inside its sealed index |

Every reader of version 1 reads the `versions-` files as their last version. A reader that looks
back (docs/bhive.md §3.3) reads a `cut-` file as its `versions-` file and says how many bytes
follow; one that doesn't recovers it from its records (§8), which reach the same cells.
