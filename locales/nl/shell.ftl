# BeeZip in Explorer, in Dutch (nl).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Openen met BeeZip
menu-open-folder = { $count ->
    [one] Openen als map
   *[other] Openen als mappen
}
menu-extract-here = Hier uitpakken
menu-extract-folder = Uitpakken naar "{ $name }\"
menu-extract-each = Elk uitpakken naar een eigen map
menu-extract-to = Uitpakken naar…
menu-test = { $count ->
    [one] Archief testen
   *[other] Archieven testen
}
menu-close = Sluiten
# { $name } is the new archive's file name: "photos.zip".
menu-add = Toevoegen aan "{ $name }"
menu-compress-to = Comprimeren naar…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Open het in BeeZip om te zien wat erin zit.
preview-online-only = Dit bestand is alleen online beschikbaar. Open het om het te downloaden.
preview-turned-off = Voorbeelden zijn uitgeschakeld in de instellingen van BeeZip.
preview-names-encrypted = De namen zijn versleuteld. Open het in BeeZip en voer het wachtwoord in om te zien wat erin zit.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Het openen duurde langer dan een voorbeeld mag duren. Open het in BeeZip om te zien wat erin zit.
preview-reading = Lezen…
preview-empty = Er zit niets in.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip kan dit niet lezen: { $message }
preview-internal = er is iets misgegaan bij het lezen.
preview-stopped = { $seconds ->
    [one] Gestopt na { $seconds } seconde lezen. Open het in BeeZip om alles te zien.
   *[other] Gestopt na { $seconds } seconden lezen. Open het in BeeZip om alles te zien.
}

# The summary's labels, left of their values.
preview-label-contents = Inhoud
preview-label-size = Grootte
preview-label-packed = Gecomprimeerd
preview-label-method = Methode
preview-label-encrypted = Versleuteld
preview-label-versions = Versies
preview-label-signed = Ondertekend
preview-label-comment = Opmerking

# The list's columns.
preview-column-name = Naam
preview-column-size = Grootte

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Ja · controleer het in BeeZip
preview-encrypted-all = Ja
preview-encrypted-some = Sommige bestanden

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } bestand
   *[other] { $count } bestanden
}
preview-folders = { $count ->
    [one] { $count } map
   *[other] { $count } mappen
}
preview-links = { $count ->
    [one] { $count } koppeling
   *[other] { $count } koppelingen
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } in { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } tot nu toe

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } in { $count } delen
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solide
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · laatste { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } kB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip-archief
type-zip = ZIP-archief
type-tar = tar-archief
type-7z = 7z-archief
type-rar = RAR-archief
type-cpio = cpio-archief
type-ar = ar-archief
type-deb = Debian-pakket
type-rpm = RPM-pakket
type-cab = Cabinet-bestand
type-lzh = LHA-archief
type-iso = ISO-image
type-squashfs = squashfs-image
type-dmg = Apple-schijfkopie
type-arj = ARJ-archief
type-ace = ACE-archief
type-zoo = ZOO-archief
type-arc = ARC-archief
type-pkg = macOS-pakket
type-xar = XAR-archief
type-wim = WIM-image
type-chm = CHM-helpbestand
type-msi = Windows Installer-pakket
type-nsis = NSIS-installatieprogramma
type-vhdx = VHDX-schijfkopie
type-vhd = VHD-schijfkopie
type-vmdk = VMDK-schijfkopie
type-qcow2 = QCOW2-schijfkopie
type-vdi = VDI-schijfkopie
type-fat = FAT-image
type-ntfs = NTFS-image
type-ext = ext2/3/4-image
type-hfs = HFS+-image
type-apfs = APFS-image
type-cramfs = CramFS-image
type-gpt = GPT-schijfkopie
type-mbr = MBR-schijfkopie
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Gecomprimeerd bestand
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Met { $codec } gecomprimeerd bestand
# The first part of a split archive (.001).
type-split = Gesplitst archief, eerste deel
