# BeeZip in Explorer, in Slovenian (sl).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Odpri z BeeZip
menu-open-folder = { $count ->
    [1] Odpri kot mapo
    [2] Odpri kot mapi
    [one] Odpri kot mape
    [two] Odpri kot mape
    [few] Odpri kot mape
   *[other] Odpri kot mape
}
menu-extract-here = Ekstrahiraj sem
menu-extract-folder = Ekstrahiraj v »{ $name }\«
menu-extract-each = Ekstrahiraj vsak arhiv v svojo mapo
menu-extract-to = Ekstrahiraj v …
menu-test = { $count ->
    [1] Preizkusi arhiv
    [2] Preizkusi arhiva
    [one] Preizkusi arhive
    [two] Preizkusi arhive
    [few] Preizkusi arhive
   *[other] Preizkusi arhive
}
menu-close = Zapri
# { $name } is the new archive's file name: "photos.zip".
menu-add = Dodaj v »{ $name }«
menu-compress-to = Stisni v …

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Odprite ga v aplikaciji BeeZip, da vidite, kaj je v njem.
preview-online-only = Ta datoteka je na voljo samo v spletu. Odprite jo, da jo prenesete.
preview-turned-off = Predogledi so izklopljeni v nastavitvah aplikacije BeeZip.
preview-names-encrypted = Imena so šifrirana. Odprite ga v aplikaciji BeeZip in vnesite geslo, da vidite, kaj je v njem.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Odpiranje je trajalo dlje, kot sme trajati predogled. Odprite ga v aplikaciji BeeZip, da vidite, kaj je v njem.
preview-reading = Branje …
preview-empty = V njem ni ničesar.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip tega ne more prebrati: { $message }
preview-internal = med branjem je prišlo do napake.
preview-stopped = { $seconds ->
    [one] Ustavljeno po { $seconds } sekundi branja. Odprite ga v aplikaciji BeeZip, da vidite vse.
    [two] Ustavljeno po { $seconds } sekundah branja. Odprite ga v aplikaciji BeeZip, da vidite vse.
    [few] Ustavljeno po { $seconds } sekundah branja. Odprite ga v aplikaciji BeeZip, da vidite vse.
   *[other] Ustavljeno po { $seconds } sekundah branja. Odprite ga v aplikaciji BeeZip, da vidite vse.
}

# The summary's labels, left of their values.
preview-label-contents = Vsebina
preview-label-size = Velikost
preview-label-packed = Stisnjeno
preview-label-method = Metoda
preview-label-encrypted = Šifrirano
preview-label-versions = Različice
preview-label-signed = Podpisano
preview-label-comment = Komentar

# The list's columns.
preview-column-name = Ime
preview-column-size = Velikost

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Da · preverite v aplikaciji BeeZip
preview-encrypted-all = Da
preview-encrypted-some = Nekatere datoteke

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } datoteka
    [two] { $count } datoteki
    [few] { $count } datoteke
   *[other] { $count } datotek
}
preview-folders = { $count ->
    [one] { $count } mapi
    [two] { $count } mapah
    [few] { $count } mapah
   *[other] { $count } mapah
}
preview-links = { $count ->
    [one] { $count } povezava
    [two] { $count } povezavi
    [few] { $count } povezave
   *[other] { $count } povezav
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } v { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } doslej

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [one] { $size } v { $count } delu
    [two] { $size } v { $count } delih
    [few] { $size } v { $count } delih
   *[other] { $size } v { $count } delih
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, neprekinjeno
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · zadnja { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Arhiv BeeZip
type-zip = Arhiv ZIP
type-tar = Arhiv tar
type-7z = Arhiv 7z
type-rar = Arhiv RAR
type-cpio = Arhiv cpio
type-ar = Arhiv ar
type-deb = Paket Debian
type-rpm = Paket RPM
type-cab = Datoteka Cabinet
type-lzh = Arhiv LHA
type-iso = Slika ISO
type-squashfs = Slika squashfs
type-dmg = Slika diska Apple
type-arj = Arhiv ARJ
type-ace = Arhiv ACE
type-zoo = Arhiv ZOO
type-arc = Arhiv ARC
type-pkg = Paket macOS
type-xar = Arhiv XAR
type-wim = Slika WIM
type-chm = Datoteka pomoči CHM
type-msi = Paket Windows Installer
type-nsis = Namestitveni program NSIS
type-vhdx = Slika diska VHDX
type-vhd = Slika diska VHD
type-vmdk = Slika diska VMDK
type-qcow2 = Slika diska QCOW2
type-vdi = Slika diska VDI
type-fat = Slika FAT
type-ntfs = Slika NTFS
type-ext = Slika ext2/3/4
type-hfs = Slika HFS+
type-apfs = Slika APFS
type-cramfs = Slika CramFS
type-gpt = Slika diska GPT
type-mbr = Slika diska MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Stisnjena datoteka
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Stisnjena datoteka { $codec }
# The first part of a split archive (.001).
type-split = Razdeljen arhiv, prvi del
