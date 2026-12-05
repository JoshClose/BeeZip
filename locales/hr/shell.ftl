# BeeZip in Explorer, in Croatian (hr).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Otvori pomoću aplikacije BeeZip
menu-open-folder = { $count ->
    [1] Otvori kao mapu
    [one] Otvori kao mape
    [few] Otvori kao mape
   *[other] Otvori kao mape
}
menu-extract-here = Izdvoji ovdje
menu-extract-folder = Izdvoji u „{ $name }\“
menu-extract-each = Izdvoji svaku u zasebnu mapu
menu-extract-to = Izdvoji u…
menu-test = { $count ->
    [1] Testiraj arhivu
    [one] Testiraj arhive
    [few] Testiraj arhive
   *[other] Testiraj arhive
}
menu-close = Zatvori
# { $name } is the new archive's file name: "photos.zip".
menu-add = Dodaj u „{ $name }“
menu-compress-to = Komprimiraj u…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Otvorite je u aplikaciji BeeZip da biste vidjeli što sadrži.
preview-online-only = Ova je datoteka dostupna samo na mreži. Otvorite je da biste je preuzeli.
preview-turned-off = Pretpregledi su isključeni u postavkama aplikacije BeeZip.
preview-names-encrypted = Nazivi su šifrirani. Otvorite je u aplikaciji BeeZip i unesite lozinku da biste vidjeli što sadrži.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Otvaranje je trajalo dulje nego što pretpregled smije trajati. Otvorite je u aplikaciji BeeZip da biste vidjeli što sadrži.
preview-reading = Čitanje…
preview-empty = Unutra nema ničega.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip ovo ne može pročitati: { $message }
preview-internal = došlo je do pogreške pri čitanju.
preview-stopped = { $seconds ->
    [one] Zaustavljeno nakon { $seconds } sekunde čitanja. Otvorite je u aplikaciji BeeZip da biste vidjeli sve.
    [few] Zaustavljeno nakon { $seconds } sekunde čitanja. Otvorite je u aplikaciji BeeZip da biste vidjeli sve.
   *[other] Zaustavljeno nakon { $seconds } sekundi čitanja. Otvorite je u aplikaciji BeeZip da biste vidjeli sve.
}

# The summary's labels, left of their values.
preview-label-contents = Sadržaj
preview-label-size = Veličina
preview-label-packed = Komprimirano
preview-label-method = Metoda
preview-label-encrypted = Šifrirano
preview-label-versions = Verzije
preview-label-signed = Potpisano
preview-label-comment = Komentar

# The list's columns.
preview-column-name = Naziv
preview-column-size = Veličina

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Da · provjerite u aplikaciji BeeZip
preview-encrypted-all = Da
preview-encrypted-some = Neke datoteke

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } datoteka
    [few] { $count } datoteke
   *[other] { $count } datoteka
}
preview-folders = { $count ->
    [one] { $count } mapa
    [few] { $count } mape
   *[other] { $count } mapa
}
preview-links = { $count ->
    [one] { $count } veza
    [few] { $count } veze
   *[other] { $count } veza
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (zasad)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [one] { $size } u { $count } dijelu
    [few] { $size } u { $count } dijela
   *[other] { $size } u { $count } dijelova
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, kontinuirano
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · najnovija { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip arhiva
type-zip = ZIP arhiva
type-tar = tar arhiva
type-7z = 7z arhiva
type-rar = RAR arhiva
type-cpio = cpio arhiva
type-ar = ar arhiva
type-deb = Debian paket
type-rpm = RPM paket
type-cab = Cabinet datoteka
type-lzh = LHA arhiva
type-iso = ISO slika
type-squashfs = squashfs slika
type-dmg = Appleova slika diska
type-arj = ARJ arhiva
type-ace = ACE arhiva
type-zoo = ZOO arhiva
type-arc = ARC arhiva
type-pkg = macOS paket
type-xar = XAR arhiva
type-wim = WIM slika
type-chm = CHM datoteka pomoći
type-msi = Paket programa Windows Installer
type-nsis = NSIS instalacijski program
type-vhdx = VHDX slika diska
type-vhd = VHD slika diska
type-vmdk = VMDK slika diska
type-qcow2 = QCOW2 slika diska
type-vdi = VDI slika diska
type-fat = FAT slika
type-ntfs = NTFS slika
type-ext = ext2/3/4 slika
type-hfs = HFS+ slika
type-apfs = APFS slika
type-cramfs = CramFS slika
type-gpt = GPT slika diska
type-mbr = MBR slika diska
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Komprimirana datoteka
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Komprimirana datoteka { $codec }
# The first part of a split archive (.001).
type-split = Podijeljena arhiva, prvi dio
