# BeeZip in Explorer, in Romanian (ro).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Deschidere cu BeeZip
menu-open-folder = { $count ->
    [one] Deschidere ca folder
    [few] Deschidere ca foldere
   *[other] Deschidere ca foldere
}
menu-extract-here = Extragere aici
menu-extract-folder = Extragere în „{ $name }\”
menu-extract-each = Extragere în foldere separate
menu-extract-to = Extragere în…
menu-test = { $count ->
    [one] Testare arhivă
    [few] Testare arhive
   *[other] Testare arhive
}
menu-close = Închidere
# { $name } is the new archive's file name: "photos.zip".
menu-add = Adăugare la „{ $name }”
menu-compress-to = Comprimare în…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Deschideți arhiva în BeeZip pentru a vedea ce conține.
preview-online-only = Acest fișier este disponibil doar online. Deschideți-l pentru a-l descărca.
preview-turned-off = Previzualizările sunt dezactivate în setările BeeZip.
preview-names-encrypted = Numele sunt criptate. Deschideți arhiva în BeeZip și introduceți parola pentru a vedea ce conține.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Deschiderea a durat mai mult decât îi este permis unei previzualizări. Deschideți arhiva în BeeZip pentru a vedea ce conține.
preview-reading = Se citește…
preview-empty = Nu conține nimic.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip nu poate citi acest fișier: { $message }
preview-internal = a apărut o eroare la citire.
preview-stopped = { $seconds ->
    [one] Citirea s-a oprit după { $seconds } secundă. Deschideți arhiva în BeeZip pentru a vedea tot.
    [few] Citirea s-a oprit după { $seconds } secunde. Deschideți arhiva în BeeZip pentru a vedea tot.
   *[other] Citirea s-a oprit după { $seconds } de secunde. Deschideți arhiva în BeeZip pentru a vedea tot.
}

# The summary's labels, left of their values.
preview-label-contents = Conținut
preview-label-size = Dimensiune
preview-label-packed = Comprimat
preview-label-method = Metodă
preview-label-encrypted = Criptat
preview-label-versions = Versiuni
preview-label-signed = Semnat
preview-label-comment = Comentariu

# The list's columns.
preview-column-name = Nume
preview-column-size = Dimensiune

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Da · verificați în BeeZip
preview-encrypted-all = Da
preview-encrypted-some = Unele fișiere

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } fișier
    [few] { $count } fișiere
   *[other] { $count } de fișiere
}
preview-folders = { $count ->
    [one] { $count } folder
    [few] { $count } foldere
   *[other] { $count } de foldere
}
preview-links = { $count ->
    [one] { $count } legătură
    [few] { $count } legături
   *[other] { $count } de legături
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } în { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } până acum

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [few] { $size } în { $count } părți
   *[other] { $size } în { $count } de părți
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solidă
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · cea mai recentă: { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Arhivă BeeZip
type-zip = Arhivă ZIP
type-tar = Arhivă tar
type-7z = Arhivă 7z
type-rar = Arhivă RAR
type-cpio = Arhivă cpio
type-ar = Arhivă ar
type-deb = Pachet Debian
type-rpm = Pachet RPM
type-cab = Fișier Cabinet
type-lzh = Arhivă LHA
type-iso = Imagine ISO
type-squashfs = Imagine squashfs
type-dmg = Imagine de disc Apple
type-arj = Arhivă ARJ
type-ace = Arhivă ACE
type-zoo = Arhivă ZOO
type-arc = Arhivă ARC
type-pkg = Pachet macOS
type-xar = Arhivă XAR
type-wim = Imagine WIM
type-chm = Fișier de ajutor CHM
type-msi = Pachet Windows Installer
type-nsis = Program de instalare NSIS
type-vhdx = Imagine de disc VHDX
type-vhd = Imagine de disc VHD
type-vmdk = Imagine de disc VMDK
type-qcow2 = Imagine de disc QCOW2
type-vdi = Imagine de disc VDI
type-fat = Imagine FAT
type-ntfs = Imagine NTFS
type-ext = Imagine ext2/3/4
type-hfs = Imagine HFS+
type-apfs = Imagine APFS
type-cramfs = Imagine CramFS
type-gpt = Imagine de disc GPT
type-mbr = Imagine de disc MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Fișier comprimat
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Fișier comprimat { $codec }
# The first part of a split archive (.001).
type-split = Arhivă divizată, prima parte
