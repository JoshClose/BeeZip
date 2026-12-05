# BeeZip in Explorer, in Hungarian (hu).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Megnyitás a BeeZippel
menu-open-folder = { $count ->
    [one] Megnyitás mappaként
   *[other] Megnyitás mappákként
}
menu-extract-here = Kibontás ide
menu-extract-folder = Kibontás ide: „{ $name }\”
menu-extract-each = Mindegyik kibontása saját mappába
menu-extract-to = Kibontás…
menu-test = { $count ->
    [one] Archívum tesztelése
   *[other] Archívumok tesztelése
}
menu-close = Bezárás
# { $name } is the new archive's file name: "photos.zip".
menu-add = Hozzáadás ehhez: „{ $name }”
menu-compress-to = Tömörítés…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Nyissa meg a BeeZipben, hogy lássa, mi van benne.
preview-online-only = Ez a fájl csak online érhető el. Nyissa meg a letöltéséhez.
preview-turned-off = Az előnézetek ki vannak kapcsolva a BeeZip beállításaiban.
preview-names-encrypted = A nevek titkosítottak. Nyissa meg a BeeZipben, és adja meg a jelszót, hogy lássa, mi van benne.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = A megnyitás tovább tartott, mint amennyi egy előnézetre jut. Nyissa meg a BeeZipben, hogy lássa, mi van benne.
preview-reading = Beolvasás…
preview-empty = Nincs benne semmi.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = A BeeZip nem tudja beolvasni: { $message }
preview-internal = hiba történt a beolvasás közben.
preview-stopped = { $seconds ->
    [one] { $seconds } másodpercnyi olvasás után leállt. Nyissa meg a BeeZipben, hogy mindent lásson.
   *[other] { $seconds } másodpercnyi olvasás után leállt. Nyissa meg a BeeZipben, hogy mindent lásson.
}

# The summary's labels, left of their values.
preview-label-contents = Tartalom
preview-label-size = Méret
preview-label-packed = Tömörítve
preview-label-method = Módszer
preview-label-encrypted = Titkosított
preview-label-versions = Verziók
preview-label-signed = Aláírva
preview-label-comment = Megjegyzés

# The list's columns.
preview-column-name = Név
preview-column-size = Méret

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Igen · ellenőrizze a BeeZipben
preview-encrypted-all = Igen
preview-encrypted-some = Néhány fájl

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } fájl
   *[other] { $count } fájl
}
preview-folders = { $count ->
    [one] { $count } mappa
   *[other] { $count } mappa
}
preview-links = { $count ->
    [one] { $count } hivatkozás
   *[other] { $count } hivatkozás
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (eddig)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }, { $count } részben
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, tömör
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · legutóbbi: { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } bájt
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip-archívum
type-zip = ZIP-archívum
type-tar = tar-archívum
type-7z = 7z-archívum
type-rar = RAR-archívum
type-cpio = cpio-archívum
type-ar = ar-archívum
type-deb = Debian-csomag
type-rpm = RPM-csomag
type-cab = Cabinet-fájl
type-lzh = LHA-archívum
type-iso = ISO-lemezkép
type-squashfs = squashfs-lemezkép
type-dmg = Apple-lemezkép
type-arj = ARJ-archívum
type-ace = ACE-archívum
type-zoo = ZOO-archívum
type-arc = ARC-archívum
type-pkg = macOS-csomag
type-xar = XAR-archívum
type-wim = WIM-lemezkép
type-chm = CHM-súgófájl
type-msi = Windows Installer-csomag
type-nsis = NSIS-telepítő
type-vhdx = VHDX-lemezkép
type-vhd = VHD-lemezkép
type-vmdk = VMDK-lemezkép
type-qcow2 = QCOW2-lemezkép
type-vdi = VDI-lemezkép
type-fat = FAT-lemezkép
type-ntfs = NTFS-lemezkép
type-ext = ext2/3/4-lemezkép
type-hfs = HFS+-lemezkép
type-apfs = APFS-lemezkép
type-cramfs = CramFS-lemezkép
type-gpt = GPT-lemezkép
type-mbr = MBR-lemezkép
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Tömörített fájl
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Tömörített fájl ({ $codec })
# The first part of a split archive (.001).
type-split = Darabolt archívum, első rész
