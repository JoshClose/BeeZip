# BeeZip in Explorer, in English: the source every other language translates (docs/M19.md).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Open with BeeZip
menu-open-folder = { $count ->
    [one] Open as folder
   *[other] Open as folders
}
menu-extract-here = Extract here
menu-extract-folder = Extract to "{ $name }\"
menu-extract-each = Extract each to its own folder
menu-extract-to = Extract to…
menu-test = { $count ->
    [one] Test archive
   *[other] Test archives
}
menu-close = Close
# { $name } is the new archive's file name: "photos.zip".
menu-add = Add to "{ $name }"
menu-compress-to = Compress to…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Open it in BeeZip to see what's inside.
preview-online-only = This file is online-only. Open it to download it.
preview-turned-off = Previews are turned off in BeeZip's settings.
preview-names-encrypted = The names are encrypted. Open it in BeeZip and enter the password to see what's inside.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Opening it took longer than a preview may take. Open it in BeeZip to see what's inside.
preview-reading = Reading…
preview-empty = There's nothing in it.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip can't read this: { $message }
preview-internal = something went wrong while reading it.
preview-stopped = { $seconds ->
    [one] Stopped after { $seconds } second of reading. Open it in BeeZip to see everything.
   *[other] Stopped after { $seconds } seconds of reading. Open it in BeeZip to see everything.
}

# The summary's labels, left of their values.
preview-label-contents = Contents
preview-label-size = Size
preview-label-packed = Packed
preview-label-method = Method
preview-label-encrypted = Encrypted
preview-label-versions = Versions
preview-label-signed = Signed
preview-label-comment = Comment

# The list's columns.
preview-column-name = Name
preview-column-size = Size

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Yes · check it in BeeZip
preview-encrypted-all = Yes
preview-encrypted-some = Some files

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } file
   *[other] { $count } files
}
preview-folders = { $count ->
    [one] { $count } folder
   *[other] { $count } folders
}
preview-links = { $count ->
    [one] { $count } link
   *[other] { $count } links
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } in { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } so far

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } in { $count } parts
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solid
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · latest { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KiB
size-mib = { $n } MiB
size-gib = { $n } GiB
size-tib = { $n } TiB
size-pib = { $n } PiB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip archive
type-zip = ZIP archive
type-tar = tar archive
type-7z = 7z archive
type-rar = RAR archive
type-cpio = cpio archive
type-ar = ar archive
type-deb = Debian package
type-rpm = RPM package
type-cab = Cabinet file
type-lzh = LHA archive
type-iso = ISO image
type-squashfs = squashfs image
type-dmg = Apple disk image
type-arj = ARJ archive
type-ace = ACE archive
type-zoo = ZOO archive
type-arc = ARC archive
type-pkg = macOS package
type-xar = XAR archive
type-wim = WIM image
type-chm = CHM help file
type-msi = Windows Installer package
type-nsis = NSIS installer
type-vhdx = VHDX disk image
type-vhd = VHD disk image
type-vmdk = VMDK disk image
type-qcow2 = QCOW2 disk image
type-vdi = VDI disk image
type-fat = FAT image
type-ntfs = NTFS image
type-ext = ext2/3/4 image
type-hfs = HFS+ image
type-apfs = APFS image
type-cramfs = CramFS image
type-gpt = GPT disk image
type-mbr = MBR disk image
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Compressed file
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec } compressed file
# The first part of a split archive (.001).
type-split = Split archive, first part
