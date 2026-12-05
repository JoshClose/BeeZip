# BeeZip in Explorer, in Czech (cs).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Otevřít v aplikaci BeeZip
menu-open-folder = { $count ->
    [one] Otevřít jako složku
    [few] Otevřít jako složky
    [many] Otevřít jako složky
   *[other] Otevřít jako složky
}
menu-extract-here = Extrahovat sem
menu-extract-folder = Extrahovat do „{ $name }\“
menu-extract-each = Extrahovat každý do vlastní složky
menu-extract-to = Extrahovat do…
menu-test = { $count ->
    [one] Otestovat archiv
    [few] Otestovat archivy
    [many] Otestovat archivy
   *[other] Otestovat archivy
}
menu-close = Zavřít
# { $name } is the new archive's file name: "photos.zip".
menu-add = Přidat do „{ $name }“
menu-compress-to = Komprimovat do…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Obsah zobrazíte, když archiv otevřete v aplikaci BeeZip.
preview-online-only = Tento soubor je dostupný jen online. Otevřete ho a stáhne se.
preview-turned-off = Náhledy jsou vypnuté v nastavení aplikace BeeZip.
preview-names-encrypted = Názvy jsou zašifrované. Obsah zobrazíte, když archiv otevřete v aplikaci BeeZip a zadáte heslo.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Otevírání trvalo déle, než smí trvat náhled. Obsah zobrazíte, když archiv otevřete v aplikaci BeeZip.
preview-reading = Čtení…
preview-empty = Archiv je prázdný.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip tento soubor nemůže přečíst: { $message }
preview-internal = při čtení došlo k chybě.
preview-stopped = { $seconds ->
    [one] Čtení se zastavilo po { $seconds } sekundě. Celý obsah uvidíte v aplikaci BeeZip.
    [few] Čtení se zastavilo po { $seconds } sekundách. Celý obsah uvidíte v aplikaci BeeZip.
    [many] Čtení se zastavilo po { $seconds } sekundy. Celý obsah uvidíte v aplikaci BeeZip.
   *[other] Čtení se zastavilo po { $seconds } sekundách. Celý obsah uvidíte v aplikaci BeeZip.
}

# The summary's labels, left of their values.
preview-label-contents = Obsah
preview-label-size = Velikost
preview-label-packed = Komprimováno
preview-label-method = Metoda
preview-label-encrypted = Zašifrováno
preview-label-versions = Verze
preview-label-signed = Podepsáno
preview-label-comment = Komentář

# The list's columns.
preview-column-name = Název
preview-column-size = Velikost

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Ano · ověřte v aplikaci BeeZip
preview-encrypted-all = Ano
preview-encrypted-some = Některé soubory

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } soubor
    [few] { $count } soubory
    [many] { $count } souboru
   *[other] { $count } souborů
}
preview-folders = { $count ->
    [one] { $count } složka
    [few] { $count } složky
    [many] { $count } složky
   *[other] { $count } složek
}
preview-links = { $count ->
    [one] { $count } odkaz
    [few] { $count } odkazy
    [many] { $count } odkazu
   *[other] { $count } odkazů
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = zatím { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [one] { $size }, rozděleno na { $count } část
    [few] { $size }, rozděleno na { $count } části
    [many] { $size }, rozděleno na { $count } části
   *[other] { $size }, rozděleno na { $count } částí
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, souvislý
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · nejnovější { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } kB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Archiv BeeZip
type-zip = Archiv ZIP
type-tar = Archiv tar
type-7z = Archiv 7z
type-rar = Archiv RAR
type-cpio = Archiv cpio
type-ar = Archiv ar
type-deb = Balíček Debian
type-rpm = Balíček RPM
type-cab = Soubor Cabinet
type-lzh = Archiv LHA
type-iso = Bitová kopie ISO
type-squashfs = Bitová kopie squashfs
type-dmg = Bitová kopie disku Apple
type-arj = Archiv ARJ
type-ace = Archiv ACE
type-zoo = Archiv ZOO
type-arc = Archiv ARC
type-pkg = Balíček macOS
type-xar = Archiv XAR
type-wim = Bitová kopie WIM
type-chm = Soubor nápovědy CHM
type-msi = Balíček Instalační služby systému Windows
type-nsis = Instalační program NSIS
type-vhdx = Bitová kopie disku VHDX
type-vhd = Bitová kopie disku VHD
type-vmdk = Bitová kopie disku VMDK
type-qcow2 = Bitová kopie disku QCOW2
type-vdi = Bitová kopie disku VDI
type-fat = Bitová kopie FAT
type-ntfs = Bitová kopie NTFS
type-ext = Bitová kopie ext2/3/4
type-hfs = Bitová kopie HFS+
type-apfs = Bitová kopie APFS
type-cramfs = Bitová kopie CramFS
type-gpt = Bitová kopie disku GPT
type-mbr = Bitová kopie disku MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Komprimovaný soubor
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Komprimovaný soubor { $codec }
# The first part of a split archive (.001).
type-split = Rozdělený archiv, první část
