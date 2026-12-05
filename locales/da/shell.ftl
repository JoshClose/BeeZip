# BeeZip in Explorer, in Danish (da).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Åbn med BeeZip
menu-open-folder = { $count ->
    [one] Åbn som mappe
   *[other] Åbn som mapper
}
menu-extract-here = Udpak her
menu-extract-folder = Udpak til ”{ $name }\”
menu-extract-each = Udpak hver til sin egen mappe
menu-extract-to = Udpak til…
menu-test = { $count ->
    [one] Test arkiv
   *[other] Test arkiver
}
menu-close = Luk
# { $name } is the new archive's file name: "photos.zip".
menu-add = Føj til ”{ $name }”
menu-compress-to = Komprimer til…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Åbn arkivet i BeeZip for at se, hvad det indeholder.
preview-online-only = Denne fil er kun tilgængelig online. Åbn den for at downloade den.
preview-turned-off = Eksempler er slået fra i BeeZips indstillinger.
preview-names-encrypted = Navnene er krypteret. Åbn arkivet i BeeZip, og skriv adgangskoden for at se, hvad det indeholder.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Det tog længere tid at åbne arkivet, end et eksempel må tage. Åbn det i BeeZip for at se, hvad det indeholder.
preview-reading = Læser…
preview-empty = Arkivet er tomt.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip kan ikke læse dette: { $message }
preview-internal = noget gik galt under læsningen.
preview-stopped = { $seconds ->
    [one] Læsningen stoppede efter { $seconds } sekund. Åbn arkivet i BeeZip for at se det hele.
   *[other] Læsningen stoppede efter { $seconds } sekunder. Åbn arkivet i BeeZip for at se det hele.
}

# The summary's labels, left of their values.
preview-label-contents = Indhold
preview-label-size = Størrelse
preview-label-packed = Pakket
preview-label-method = Metode
preview-label-encrypted = Krypteret
preview-label-versions = Versioner
preview-label-signed = Signeret
preview-label-comment = Kommentar

# The list's columns.
preview-column-name = Navn
preview-column-size = Størrelse

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Ja · kontrollér det i BeeZip
preview-encrypted-all = Ja
preview-encrypted-some = Nogle filer

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } fil
   *[other] { $count } filer
}
preview-folders = { $count ->
    [one] { $count } mappe
   *[other] { $count } mapper
}
preview-links = { $count ->
    [one] { $count } link
   *[other] { $count } links
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } i { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } indtil videre

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } i { $count } dele
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solid
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · seneste { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip-arkiv
type-zip = ZIP-arkiv
type-tar = tar-arkiv
type-7z = 7z-arkiv
type-rar = RAR-arkiv
type-cpio = cpio-arkiv
type-ar = ar-arkiv
type-deb = Debian-pakke
type-rpm = RPM-pakke
type-cab = Cabinet-fil
type-lzh = LHA-arkiv
type-iso = ISO-billede
type-squashfs = squashfs-billede
type-dmg = Apple-diskbillede
type-arj = ARJ-arkiv
type-ace = ACE-arkiv
type-zoo = ZOO-arkiv
type-arc = ARC-arkiv
type-pkg = macOS-pakke
type-xar = XAR-arkiv
type-wim = WIM-billede
type-chm = CHM-hjælpefil
type-msi = Windows Installer-pakke
type-nsis = NSIS-installationsprogram
type-vhdx = VHDX-diskbillede
type-vhd = VHD-diskbillede
type-vmdk = VMDK-diskbillede
type-qcow2 = QCOW2-diskbillede
type-vdi = VDI-diskbillede
type-fat = FAT-billede
type-ntfs = NTFS-billede
type-ext = ext2/3/4-billede
type-hfs = HFS+-billede
type-apfs = APFS-billede
type-cramfs = CramFS-billede
type-gpt = GPT-diskbillede
type-mbr = MBR-diskbillede
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Komprimeret fil
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec }-komprimeret fil
# The first part of a split archive (.001).
type-split = Opdelt arkiv, første del
