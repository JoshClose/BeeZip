<!--
BeeZip's Microsoft Store listing in English (en-us), the source of every listing/<tag>.md:
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: English

## ShortDescription

Open, extract and create archives from Explorer's right-click menu or a fast desktop app: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtual disks and dozens more, and BeeZip's own .bhive, with encryption, signatures and recovery data. In 33 languages. A `beezip` command line and an MCP server for AI assistants come with it.

## Description

BeeZip is an archive manager for Windows, on PCs with an Intel, AMD or ARM processor. Right-click files in Explorer to extract or compress them, or open archives in BeeZip's own window to look inside, preview, extract, edit and convert them.

Explorer's right-click menu, on Windows 10 and 11

Open with BeeZip, Open as folder, Extract here, Extract to "a\", Extract to…, Test archive, Add to "a.zip", Add to "a.bhive", Add to "a.7z", Add to "a.tar.zst" and Compress to…, on files and folders, one or many, and Close on an archive you opened as a folder. Extract here is smart: an archive holding more than one item goes into a folder named after it. Each job gets a small window with its progress, the password when one is needed, and what to do with files already there. Choose which items show in Settings. With Explorer's preview pane open, selecting an archive shows what's inside it.

A desktop app for big archives

Tabs, one per archive, with a folder tree, the entries and a preview of text, hex or images. A million entries list without a pause. Extract everything or what you select, drag entries out onto Explorer, open an entry in its app and put your changes back. Edit zip, 7z, tar, cpio and ar archives in place, and update an archive from a folder on disk: new and changed files go in. Test, Info, Convert and Benchmark. Light and dark themes. Open an archive as a folder that any program can use, and put your changes back into it when you close it.

BeeZip's own format: .bhive

A .bhive can be encrypted, names and all, with any number of ways in: a password, a 48-digit recovery key, someone's public key, a certificate, or a key kept in this PC's TPM. It can be signed, to show who made it. It can carry recovery data that mends damage. Adding to it writes only what you add, and each edit is kept as a version. Every file has a SHA-256, and a file the archive already holds is stored once.

Formats

Reads and writes .bhive, zip (with AES-256), 7z (with AES-256 that hides the names), tar, cpio, ar, CAB, ISO 9660, squashfs and DMG, and tar under gzip, bzip2, xz, Zstandard, LZ4, Brotli and more. Reads RAR 1.5 to 7, Debian packages, RPMs, LHA, UDF and XAR, Windows' WIM and ESD images, MSI installers and their patches, transforms and merge modules, NSIS installers, CHM help files, virtual disks (VHD, VHDX, VMDK, QCOW2, VDI) and the disks and file systems inside them (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Split and self-extracting archives open from any part. BeeZip reads every one of these itself and runs no other program.

Careful by default

Paths that try to escape the folder you extract to are refused, partly written files are removed when a job is cancelled, files you download keep Windows' mark of the web when they're extracted, and limits you can change stop archives that expand out of all proportion.

In your language

The app, Explorer's menu and the preview pane follow Windows' display language, or the one you choose in Settings: English, Bulgarian, Chinese (Simplified and Traditional), Croatian, Czech, Danish, Dutch, Estonian, Finnish, French, German, Greek, Hungarian, Italian, Japanese, Korean, Latvian, Lithuanian, Norwegian, Polish, Portuguese (Brazil and Portugal), Romanian, Russian, Serbian, Slovak, Slovenian, Spanish, Swedish, Thai, Turkish and Ukrainian. The command line stays in English.

For the command line and AI assistants

`beezip` works in any terminal: list, extract, create, test and convert, with JSON output for scripts. `beezip mcp` serves the same commands to AI assistants such as Claude, writing only under the folders you allow.

BeeZip is open source, under the MIT or Apache 2.0 license.

## Features

1. Extract and compress from Explorer's right-click menu, on Windows 10 and 11
2. Smart Extract here: one folder per archive when it holds more than one item
3. Opens zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtual disks and dozens more
4. Creates .bhive, zip and 7z with encryption, and tar with gzip, xz, Zstandard and more
5. A desktop app with tabs, a folder tree, previews and a million entries without a pause
6. Edit .bhive, zip, 7z and tar archives: add, delete and rename entries in place
7. Drag entries out onto Explorer, or open one in its app and put your changes back
8. The `beezip` command line in any terminal, with JSON output for scripts
9. An MCP server for AI assistants, confined to the folders you allow
10. Safe by default: escaping paths refused, the mark of the web kept, cancelled jobs cleaned up
11. Light and dark themes, a command palette, and Copy as CLI on every dialog
12. Open source, with no ads, no accounts and no data collected
13. Encrypt a .bhive with a password, public keys, certificates or this PC's TPM, and sign it
14. Recovery data that mends a damaged .bhive, and a version kept for every edit
15. See what's in an archive in Explorer's preview pane
16. Open an archive as a folder that any program can use
17. In 33 languages, following Windows' display language or your choice in Settings

## SearchTerms

- zip
- 7z
- rar
- archive
- extract
- compress
- unzip

## ReleaseNotes

BeeZip 1.0.1. A split .bhive now opens with a volume missing or cut short: BeeZip names that volume and extracts every file that has no data in it. If the end of a .bhive is gone, "Open what's left" shows the files that are still there. The Commands button now has a prompt icon instead of a Mac key.

## AdditionalLicenseTerms

BeeZip is open source, licensed under the MIT License or the Apache License 2.0, at your option. Source code and license texts: https://github.com/JoshClose/BeeZip
