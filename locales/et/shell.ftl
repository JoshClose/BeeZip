# BeeZip in Explorer, in Estonian (et).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Ava rakendusega BeeZip
menu-open-folder = { $count ->
    [one] Ava kaustana
   *[other] Ava kaustadena
}
menu-extract-here = Ekstrakti siia
menu-extract-folder = Ekstrakti kausta „{ $name }\“
menu-extract-each = Ekstrakti igaüks oma kausta
menu-extract-to = Ekstrakti asukohta…
menu-test = { $count ->
    [one] Testi arhiivi
   *[other] Testi arhiive
}
menu-close = Sule
# { $name } is the new archive's file name: "photos.zip".
menu-add = Lisa arhiivi „{ $name }“
menu-compress-to = Tihenda arhiiviks…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Sisu nägemiseks avage see rakenduses BeeZip.
preview-online-only = See fail on ainult võrgus. Allalaadimiseks avage see.
preview-turned-off = Eelvaated on BeeZipi sätetes välja lülitatud.
preview-names-encrypted = Nimed on krüptitud. Sisu nägemiseks avage see rakenduses BeeZip ja sisestage parool.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Avamine võttis kauem aega, kui eelvaade tohib võtta. Sisu nägemiseks avage see rakenduses BeeZip.
preview-reading = Lugemine…
preview-empty = Selles pole midagi.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip ei saa seda lugeda: { $message }
preview-internal = lugemisel läks midagi valesti.
preview-stopped = { $seconds ->
    [one] Lugemine peatati { $seconds } sekundi järel. Kõige nägemiseks avage see rakenduses BeeZip.
   *[other] Lugemine peatati { $seconds } sekundi järel. Kõige nägemiseks avage see rakenduses BeeZip.
}

# The summary's labels, left of their values.
preview-label-contents = Sisu
preview-label-size = Suurus
preview-label-packed = Pakitud
preview-label-method = Meetod
preview-label-encrypted = Krüptitud
preview-label-versions = Versioonid
preview-label-signed = Allkirjastatud
preview-label-comment = Kommentaar

# The list's columns.
preview-column-name = Nimi
preview-column-size = Suurus

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Jah · kontrollige rakenduses BeeZip
preview-encrypted-all = Jah
preview-encrypted-some = Mõned failid

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } fail
   *[other] { $count } faili
}
preview-folders = { $count ->
    [one] { $count } kaust
   *[other] { $count } kausta
}
preview-links = { $count ->
    [one] { $count } link
   *[other] { $count } linki
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (seni)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }, { $count } osas
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, pidev
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · viimane { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZipi arhiiv
type-zip = ZIP-arhiiv
type-tar = tar-arhiiv
type-7z = 7z-arhiiv
type-rar = RAR-arhiiv
type-cpio = cpio-arhiiv
type-ar = ar-arhiiv
type-deb = Debiani pakett
type-rpm = RPM-pakett
type-cab = Cabinet-fail
type-lzh = LHA-arhiiv
type-iso = ISO-tõmmis
type-squashfs = squashfs-tõmmis
type-dmg = Apple'i kettatõmmis
type-arj = ARJ-arhiiv
type-ace = ACE-arhiiv
type-zoo = ZOO-arhiiv
type-arc = ARC-arhiiv
type-pkg = macOS-i pakett
type-xar = XAR-arhiiv
type-wim = WIM-tõmmis
type-chm = CHM-spikrifail
type-msi = Windows Installeri pakett
type-nsis = NSIS-i installiprogramm
type-vhdx = VHDX-kettatõmmis
type-vhd = VHD-kettatõmmis
type-vmdk = VMDK-kettatõmmis
type-qcow2 = QCOW2-kettatõmmis
type-vdi = VDI-kettatõmmis
type-fat = FAT-tõmmis
type-ntfs = NTFS-tõmmis
type-ext = ext2/3/4-tõmmis
type-hfs = HFS+-tõmmis
type-apfs = APFS-tõmmis
type-cramfs = CramFS-tõmmis
type-gpt = GPT-kettatõmmis
type-mbr = MBR-kettatõmmis
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Tihendatud fail
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec }-tihendatud fail
# The first part of a split archive (.001).
type-split = Tükeldatud arhiiv, esimene osa
