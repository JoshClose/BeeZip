# BeeZip in Explorer, in Slovak (sk).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Otvoriť pomocou BeeZip
menu-open-folder = { $count ->
    [one] Otvoriť ako priečinok
    [few] Otvoriť ako priečinky
   *[other] Otvoriť ako priečinky
}
menu-extract-here = Extrahovať sem
menu-extract-folder = Extrahovať do „{ $name }\“
menu-extract-each = Extrahovať každý do vlastného priečinka
menu-extract-to = Extrahovať do…
menu-test = { $count ->
    [one] Otestovať archív
    [few] Otestovať archívy
   *[other] Otestovať archívy
}
menu-close = Zavrieť
# { $name } is the new archive's file name: "photos.zip".
menu-add = Pridať do „{ $name }“
menu-compress-to = Komprimovať do…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Ak chcete vidieť, čo obsahuje, otvorte ho v BeeZip.
preview-online-only = Tento súbor je k dispozícii iba online. Otvorením ho stiahnete.
preview-turned-off = Ukážky sú vypnuté v nastaveniach BeeZip.
preview-names-encrypted = Názvy sú zašifrované. Ak chcete vidieť, čo obsahuje, otvorte ho v BeeZip a zadajte heslo.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Otváranie trvalo dlhšie, ako môže trvať ukážka. Ak chcete vidieť, čo obsahuje, otvorte ho v BeeZip.
preview-reading = Číta sa…
preview-empty = Neobsahuje nič.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip tento súbor nedokáže prečítať: { $message }
preview-internal = pri čítaní sa niečo pokazilo.
preview-stopped = { $seconds ->
    [one] Zastavené po { $seconds } sekunde čítania. Ak chcete vidieť všetko, otvorte ho v BeeZip.
    [few] Zastavené po { $seconds } sekundách čítania. Ak chcete vidieť všetko, otvorte ho v BeeZip.
   *[other] Zastavené po { $seconds } sekundách čítania. Ak chcete vidieť všetko, otvorte ho v BeeZip.
}

# The summary's labels, left of their values.
preview-label-contents = Obsah
preview-label-size = Veľkosť
preview-label-packed = Komprimované
preview-label-method = Metóda
preview-label-encrypted = Zašifrované
preview-label-versions = Verzie
preview-label-signed = Podpísané
preview-label-comment = Komentár

# The list's columns.
preview-column-name = Názov
preview-column-size = Veľkosť

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Áno · overte v BeeZip
preview-encrypted-all = Áno
preview-encrypted-some = Niektoré súbory

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } súbor
    [few] { $count } súbory
   *[other] { $count } súborov
}
preview-folders = { $count ->
    [one] { $count } priečinku
    [few] { $count } priečinkoch
   *[other] { $count } priečinkoch
}
preview-links = { $count ->
    [one] { $count } prepojenie
    [few] { $count } prepojenia
   *[other] { $count } prepojení
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } v { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = zatiaľ { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } v { $count } častiach
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, súvislý
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · najnovšia { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Archív BeeZip
type-zip = Archív ZIP
type-tar = Archív tar
type-7z = Archív 7z
type-rar = Archív RAR
type-cpio = Archív cpio
type-ar = Archív ar
type-deb = Balík Debian
type-rpm = Balík RPM
type-cab = Súbor Cabinet
type-lzh = Archív LHA
type-iso = Obraz ISO
type-squashfs = Obraz squashfs
type-dmg = Obraz disku Apple
type-arj = Archív ARJ
type-ace = Archív ACE
type-zoo = Archív ZOO
type-arc = Archív ARC
type-pkg = Balík macOS
type-xar = Archív XAR
type-wim = Obraz WIM
type-chm = Súbor Pomocníka CHM
type-msi = Balík Inštalátora systému Windows
type-nsis = Inštalátor NSIS
type-vhdx = Obraz disku VHDX
type-vhd = Obraz disku VHD
type-vmdk = Obraz disku VMDK
type-qcow2 = Obraz disku QCOW2
type-vdi = Obraz disku VDI
type-fat = Obraz FAT
type-ntfs = Obraz NTFS
type-ext = Obraz ext2/3/4
type-hfs = Obraz HFS+
type-apfs = Obraz APFS
type-cramfs = Obraz CramFS
type-gpt = Obraz disku GPT
type-mbr = Obraz disku MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Komprimovaný súbor
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Komprimovaný súbor { $codec }
# The first part of a split archive (.001).
type-split = Rozdelený archív, prvá časť
