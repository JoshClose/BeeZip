# BeeZip's MCP server

`beezip mcp` serves BeeZip's commands as [MCP](https://modelcontextprotocol.io) tools over stdin/stdout. An assistant such as Claude can then list, test, read, extract, create, change and convert archives. The tools are the same commands as the CLI's and the desktop app's, with the same arguments; see `beezip schema <command>` for any of them.

It speaks MCP 2026-07-28, as well as 2025-11-25 and older through the `initialize` handshake.

## Setting it up

Give the full path to `beezip.exe`, and name the directories BeeZip may write to with `--root`. Without a root, the assistant can read archives but can't extract, create or change anything. BeeZip from the Microsoft Store (0.8.0 and later) is plain `beezip` (`"command": "beezip"`): its alias in `%LOCALAPPDATA%\Microsoft\WindowsApps` is on PATH, and the program inside the package isn't meant to be started by its path (docs/M12.md §3.4).

**Claude Code:**
```powershell
claude mcp add beezip -- C:\path\to\beezip.exe mcp --root C:\Users\you\Unpacked
# for every project:  claude mcp add --scope user beezip -- …
```

**Claude Desktop:** open Settings → Developer → Edit Config (`%APPDATA%\Claude\claude_desktop_config.json`), add the server, then restart Claude Desktop:
```json
{
  "mcpServers": {
    "beezip": {
      "command": "C:\\path\\to\\beezip.exe",
      "args": ["mcp", "--root", "C:\\Users\\you\\Unpacked"]
    }
  }
}
```

**MCP Inspector**, for trying the tools by hand:
```powershell
npx @modelcontextprotocol/inspector C:\path\to\beezip.exe mcp --root C:\tmp\sbx
npx @modelcontextprotocol/inspector --cli C:\path\to\beezip.exe mcp --method tools/list
```

## Options

| Flag | |
|---|---|
| `--root <DIR>` | A directory commands may write under. Repeat it for more. It replaces `[mcp] roots` from the config. |
| `--read-only` | Offer only the tools that don't write. |
| `--unrestricted` | Let commands write anywhere. Use it only with a client you trust to ask before every call. |

The same settings can live in `config.toml` (see the README), so every client gets them:
```toml
[mcp]
roots = ['C:\Users\you\Unpacked']
read_only = false
```
The rest of the config (default levels, the overwrite policy, limits) applies too.

## Tools

| Tool | Writes | What it does |
|---|---|---|
| `formats_list` | | The formats and codecs BeeZip reads and writes: zip, its own `.bhive`, 7z, tar, cpio, ar, CAB, ISO, squashfs and DMG, RAR, Debian packages, RPMs, LHA, UDF, ARJ, ACE, ZOO, ARC, XAR and macOS packages (read only), tar and cpio under any codec, and bare compressed files (Unix `.Z` and lzop among them). |
| `file_detect` | | What a file is: `zstd → tar`, `gzip → cpio`, a deb, RPM or macOS package, a 7z, a RAR, zip, CAB or LHA SFX, a volume set (`a.7z.001`…, `a.part1.rar`…, `a.arj` with `a.a01`…, `a.ace` with `a.c00`…), a disk image, an installer (`msi`, `nsis`) or a help file, or not an archive. |
| `archive_info` | | Counts, sizes, ratio, methods, encryption, solid blocks, the volumes of a split archive, and why the edit tools would refuse it (`not_editable`). For a disk image, an installer or a help file, also the `levels` it opened (`vhdx`, `gpt`, `ntfs`), their `properties` (a volume's label, a cluster size) and `notes` (where an MSI lists its files). For a `.bhive`, the `properties` are the level it was made at, its cells, and the bytes that storing repeated content once saved; an encrypted one's `protection` (its ways in), a signed one's `signatures`, each with its status and signer, and its `recovery_data`: the amount, its size, what it mends (`places`, and the longest `run` of damage) and the bytes it doesn't cover (`uncovered`, written by a BeeZip without it). |
| `archive_list` | | Entries, one folder level at a time or `flat`, with `glob` filters, `kind`, and `sort` (folders first). |
| `archive_test` | | Reads everything back and checks CRCs. For a format that stores no checksums of its files (a disk image's FAT, a CHM help file, an MSI patch), `note` says that the test shows only that every file can be read. A signed `.bhive`'s cells are checked against what was signed; `require_signer` refuses it unless it is signed, validly, by each signer named. A `.bhive` with recovery data is read against it too: `recovery_data` says whether it found damage and whether `archive_repair` can mend it, and so does the `Corrupt` error of a test that found damaged entries (`details.recovery_data`, and the end of its message). Damage only in bytes no entry uses (unused bytes, the recovery data itself) passes the test with `recovery_data.damaged` true. |
| `archive_verify` | | A `.bhive`'s signatures: fails with `SignatureRequired` when one failed (the archive changed after it was signed), or unless one is valid: from each of `require_signer` when given, otherwise from someone the user trusts (their own key, a contact, a certificate the system trusts). Then reads every entry as `archive_test` does. |
| `archive_protection` | | An encrypted `.bhive`'s ways in (passwords, recovery keys, public keys, certificates, This PC, security keys), with their labels, and whether it is safe from quantum computers. |
| `keys_list` | | The user's keys and contacts: names, kinds and public keys only, never a private key. `archive_create`'s `to` takes their names. Making, importing, exporting and deleting keys isn't offered: do that in the app or the CLI (`beezip keys`). |
| `certificates_list` | | The certificates in the user's stores (Personal and Other People on Windows) that archives can be encrypted to or signed with, and why the others can't. |
| `entry_read` | | Part of one entry, as text, hex or base64. |
| `archive_extract` | ✓ | All entries, or selected ones, into `dest`. `require_signer` refuses a `.bhive` that isn't signed, validly, by each signer named, before anything is written. |
| `archive_create` | ✓ | A zip, `.bhive`, 7z, tar or cpio (those two optionally compressed), ar, CAB, ISO, squashfs or DMG from files and folders (ar and CAB hold files only), optionally split into volumes (`volume_size`). A 7z with a password encrypts the names too, unless `encrypt_headers` is false. A `.bhive`'s `level` is 0 to 4, or `none`, `fast`, `balanced` (the default), `high` or `max`; it takes no method. A `.bhive` with a `password`, `to` public keys (`age1…`, `age1pq1…`, a contact's name) or `to_cert` certificates is encrypted with AES-256-GCM, names and all (see below). `recovery_data` (`3%`, up to `50%`, a size such as `50MiB`, or `off`; `archive_convert` and `archive_compact` take it too) gives a `.bhive` recovery data that `archive_repair` rebuilds damaged parts of it from, byte for byte; the config's `[bhive] recovery_data` is the default. |
| `archive_add` | ✓ (destructive) | Files and folders added to a zip, `.bhive`, 7z, tar, cpio or ar (tar and cpio compressed or not), in `dir` if given. An entry already there is asked about, or follows `overwrite`. |
| `archive_remove` | ✓ (destructive) | Entries removed, by path (a folder takes everything under it) or `glob`. |
| `archive_rename` | ✓ (destructive) | One entry, or a folder and everything under it, renamed or moved (`from`, `to`). |
| `archive_update` | ✓ (destructive) | An archive brought up to date with files and folders on disk (docs/M15.md §2): each input is stored under its own name, in `dir` if given, and only entries under those paths change. New files are added and changed ones replaced (`compare`: `time`, a different size or modification time, the default; or `content`, the bytes); with `delete`, entries whose files are gone are taken out. `exclude`d paths are neither. The output counts what was `added`, `replaced`, `removed` and `unchanged`, and `plan` lists each change. |
| `archive_convert` | ✓ | A zip, `.bhive`, 7z, tar, cpio, ar, CAB, ISO, squashfs or DMG written from any archive BeeZip reads, RAR, packages, disk images and split archives included, all of it or `entries`/`glob`. The source isn't changed. |
| `archive_repair` | ✓ (destructive) | A `.bhive` repaired: damage its recovery data covers is mended into a new file beside it (`name (repaired).bhive`), or `to` another file, or `in_place`; `mended` says what was rebuilt and where it went. An edit in place that was cut short is cut back to the last complete version, after any mending. Damage the recovery data can't mend fails with `Corrupt`, saying so in `details.recovery_data`, and nothing is cut. |
| `archive_recovery_data` | ✓ (destructive) | Recovery data added to a `.bhive`, or more of it (`amount`: `3%` or `50MiB`), appended with a copy of its index: no password needed, signatures and versions kept. One whose recovery data already finds damage is refused with `Corrupt`; repair it first. |
| `stream_compress` | ✓ | One file through one codec: `a.txt` → `a.txt.zst`. |
| `stream_decompress` | ✓ | One codec layer off: `a.tar.zst` → `a.tar`. |
| `bench_run` | | The codecs compared in memory on a sample (a file's, read as 16 slices across it, or BeeZip's own): size, speed and memory each way, at the levels and threads of `grid` (`default`, `full`, `threads`, or a list of `{codec, level, threads}`). Every round trip is checked. |
| `app_version` | | BeeZip's version. |

Each tool has an output schema, and its results come back as structured content plus the same JSON as text. The tools that read an archive take `name_encoding` for names it stores as bytes (zips and CABs without the UTF-8 flag, tars, cpio, ar, LHA, ARJ, ACE, ZOO, ARC, squashfs, and ISO names outside Joliet): `auto`, the default, reads UTF-8 and otherwise Windows' code page; `cp932`, `cp936`, `cp866` and the rest read the names that system wrote. The archive tools read zip, `.bhive`, 7z, tar, cpio, ar, CAB (sets too), RAR 1.5–7, Debian packages (listed as `dpkg-deb -R` unpacks them), RPMs, LHA, ISO and UDF, squashfs and DMG, ARJ, ACE, ZOO and ARC, XAR, and macOS packages (listed as `pkgutil --expand-full` unpacks them), and any part of a split archive (`a.7z.002`, `a.part3.rar`) opens the whole set. A `.bhive` whose index is missing (a download cut short) fails as `Corrupt`; with `recover: true`, the tools that read (`archive_list`, `archive_info`, `archive_test`, `archive_extract`, `entry_read`, `archive_convert`) open it from the records before its cells, with the entries they still hold.

They read disk images and installers themselves too: the virtual disks VHD, VHDX, VMDK, QCOW2 and VDI, GPT and MBR disks, FAT, NTFS, ext2/3/4, HFS+ and APFS volumes, WIM, ESD and SWM images (ESD's LZMS through Windows' decoder, or wimlib's library on Linux and macOS), and MSI installers, patches, transforms and merge modules. A disk is opened through its levels (`vhdx > gpt > ntfs`); one with several partitions lists each it reads as a folder.

**No other program reads anything** (since 0.6.0, docs/M11.md): BeeZip's own readers read every format, and what one doesn't support (an encrypted disk image, an ext volume over 16 TiB) fails with `UnsupportedOperation`, saying what. Without wimlib's library, an ESD on Linux or macOS fails the same way, saying how to install it. These formats are never changed: the edit tools refuse them, and `archive_convert` copies them into a format BeeZip writes.

## Changing archives

- **Nothing is written in place.** `archive_add`, `archive_remove`, `archive_rename` and `archive_update` write a new archive beside the old one and swap it in, so a failed or cancelled change leaves the archive as it was. They are marked `destructiveHint`, since what they replace can't be had back, and `--read-only` hides them.
- **Entries that stay are copied as they are,** without decoding: zip entries byte for byte, whole 7z blocks, `.bhive` cells, tar, cpio and ar members. A 7z solid block that loses an entry is decoded and encoded again, and so is what is left of a `.bhive` cell that lost more than half its bytes; a compressed tar's or cpio's stream is encoded again at the config's level. The output's `copied` and `recompressed` say how much was which.
- **Encryption is never dropped.** Adding to an archive whose entries are encrypted needs `password` for the new files (the call fails with `PasswordRequired` otherwise), or `unencrypted: true` to add them in the clear, which the output counts. Converting an encrypted archive needs `new_password` or `decrypt`.
- **Not changed:** split archives (`a.7z.001`…), self-extracting ones, RAR, Debian packages, RPMs, LHA, ARJ, ACE, ZOO, ARC, XAR, macOS packages, CAB, the disk images, installers and help files, and bare compressed files fail with `UnsupportedOperation`; `archive_convert` makes a single archive of them.
- **`dry_run: true`** reports each change (`plan`) and writes nothing; `archive_update` with `compare: "content"` and `dry_run` checks an archive against a folder.
- **The archive must be under a root,** since it is rewritten. `archive_add`'s and `archive_update`'s inputs are reads, and aren't confined.

## Where it may write

- **Writes go only under the roots.** Every path a command writes to (an extraction's `dest`, a new archive, a compressed file) is resolved first, following junctions and symlinks. A path outside every root fails with `OutsideSandbox`, and the error names the roots.
- **Reads aren't confined.** The assistant can open an archive anywhere the user can.
- **Paths should be absolute.** Relative ones resolve against the server's working directory, which depends on the client. The server tells the assistant this, and names that directory.
- **Client roots:** clients on MCP 2025-11-25 or older can share roots of their own. If a client shares some, writes must fall inside both its roots and `--root`. If it shares none, `--root` applies as it is. MCP 2026-07-28 deprecates client roots, so those sessions use `--root` alone.

## Questions and passwords

- **Existing files:** when an extraction meets a file that already exists, or `archive_add` an entry already in the archive, and no `overwrite` policy was given, BeeZip asks the user through the client: replace, replace all, keep, keep all, or keep both. For an add the question names the archive (`[edit] overwrite` in the config sets the default). This only happens in clients that support elicitation forms; elsewhere the call fails with `Conflict` and the assistant can retry with `overwrite`.
  - On MCP 2026-07-28 the question comes back as an `input_required` result, and the job waits for the client's retry. If no retry arrives within 10 minutes, the job is cancelled.
  - Declining the question cancels the job.
- **Passwords are never asked for over MCP.** The spec forbids asking for secrets in elicitation forms. An encrypted archive fails with `PasswordRequired` (with `details.param = "password"`). The assistant asks the user and calls again with `password`. That means the password passes through the assistant's context, so only give it one you are willing to share there.
- **What's left of a `.bhive`.** One whose index is missing (its last volume, or a download cut short) fails with `Corrupt` and `details.param = "recover"`. Called again with `recover`, it lists and extracts the files in what is there. A split one with another part missing or cut short opens without that, with a warning naming the part.

## Encrypted and signed `.bhive`

- **Opening.** BeeZip first tries the user's own stored keys, silently; never a certificate store's, a smart card's or a TPM's key over MCP. When none opens the archive, the call fails with `PasswordRequired` if the archive has a password or a recovery key (`details.ways` lists its ways in): the assistant asks the user and calls again with `password`, which takes the password or the 48-digit recovery key. An archive that only keys, certificates or devices open fails with `KeyRequired`: the user opens it in the app or the CLI.
- **No devices.** Nobody is there to touch a security key, use Windows Hello or type a TPM's PIN, so the MCP server never uses them, to open an archive or to make one: `this_pc`, `security_key` and `windows_hello` fail with `UnsupportedOperation`.
- **Memory.** A password slot whose Argon2 would take more than half the machine's memory (one made on a much bigger machine) isn't tried over MCP, since nobody is there to agree to it: the call fails with `LimitExceeded`. The app and the CLI ask first.
- **No new recovery keys.** A recovery key made over MCP would pass through the assistant's context, so `recovery_key` fails with `UnsupportedOperation`; make one in the app or the CLI.
- **No signing.** A signature says that the user made the archive, so the MCP server never signs: `sign` fails with `UnsupportedOperation`, and `archive_sign` isn't offered. It shows and checks signatures (`archive_info`, `archive_test`, `archive_verify`) and can require a signer (`require_signer`), which is matched by the whole SHA-256 of a `bzsig1…` key, a certificate file or a contact, never by a fingerprint.
- **Changing who can open an archive** (`archive_protect`) isn't offered either: it can make recovery keys, touch devices and lock people out.
- **What an archive says of its ways in** (the labels and keys `archive_protection` shows) is a claim anyone who could open it could have changed.

## Limits

- **`archive_list`** returns at most 500 entries per call, whatever `limit` asks for. While `has_more` is true, call it again with a larger `offset`.
- **`entry_read`** returns at most 256 KiB per call (64 KiB by default). Continue from `offset + bytes_read` until `eof` is true.
- **The config's `[limits]`** (compression ratio, entry count, decoder memory, total bytes) apply as they do in the CLI.

## Progress, cancellation and errors

- **Progress:** jobs send `notifications/progress` (bytes read so far, and the entry being processed) to clients that pass a `progressToken`.
- **Cancellation:** cancelling a call (`notifications/cancelled`) cancels its job, which removes its partly written file. When the client disconnects, running jobs are cancelled too.
- **Errors:** failures come back as tool results with `isError: true`. Their structured content is `{code, message, details?}`, where `code` is stable:
  - `NotFound`, `InvalidArgs`, `UnsupportedFormat`, `UnsupportedOperation`;
  - `PasswordRequired`, `WrongPassword`, `KeyRequired` (an encrypted `.bhive` nothing given opens), `SignatureRequired` (not signed by the signer `require_signer` names);
  - `Corrupt`;
  - `OutsideSandbox`, `Conflict`, `LimitExceeded`, `Unsafe`;
  - `BackendUnavailable` (only from a build without the `rar` feature, for a RAR archive; before 0.6.0, also a format that needed 7-Zip);
  - `Cancelled`, `Io`, `Internal`.

  `Unsafe` means the archive held entries BeeZip refused to extract, such as paths climbing out with `..`. The rest were extracted, and `details` lists both.

  `Corrupt` from a `.bhive` that has recovery data says so at the end of its message. From `archive_test`, `archive_repair` and `archive_recovery_data`, which read the whole file against it, `details.recovery_data` says what it found and whether it mends it (`damaged`, `mendable`, `blocks`, `bytes`); from the other tools, `details.recovery_data_info` says only that it has some, and `archive_repair` may mend it.
