# BeeZip in Explorer, in Norwegian Bokmål (nb).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Åpne med BeeZip
menu-open-folder = { $count ->
    [one] Åpne som mappe
   *[other] Åpne som mapper
}
menu-extract-here = Pakk ut her
menu-extract-folder = Pakk ut til «{ $name }\»
menu-extract-each = Pakk ut hver til egen mappe
menu-extract-to = Pakk ut til…
menu-test = { $count ->
    [one] Test arkivet
   *[other] Test arkivene
}
menu-close = Lukk
# { $name } is the new archive's file name: "photos.zip".
menu-add = Legg til i «{ $name }»
menu-compress-to = Komprimer til…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Åpne arkivet i BeeZip for å se hva det inneholder.
preview-online-only = Denne filen er bare tilgjengelig på nettet. Åpne den for å laste den ned.
preview-turned-off = Forhåndsvisninger er slått av i innstillingene for BeeZip.
preview-names-encrypted = Navnene er kryptert. Åpne arkivet i BeeZip og skriv inn passordet for å se hva det inneholder.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Det tok lengre tid å åpne arkivet enn en forhåndsvisning kan ta. Åpne det i BeeZip for å se hva det inneholder.
preview-reading = Leser…
preview-empty = Arkivet er tomt.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip kan ikke lese dette: { $message }
preview-internal = noe gikk galt under lesingen.
preview-stopped = { $seconds ->
    [one] Stoppet etter { $seconds } sekund med lesing. Åpne arkivet i BeeZip for å se alt.
   *[other] Stoppet etter { $seconds } sekunder med lesing. Åpne arkivet i BeeZip for å se alt.
}

# The summary's labels, left of their values.
preview-label-contents = Innhold
preview-label-size = Størrelse
preview-label-packed = Pakket
preview-label-method = Metode
preview-label-encrypted = Kryptert
preview-label-versions = Versjoner
preview-label-signed = Signert
preview-label-comment = Kommentar

# The list's columns.
preview-column-name = Navn
preview-column-size = Størrelse

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Ja · kontroller det i BeeZip
preview-encrypted-all = Ja
preview-encrypted-some = Noen filer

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
    [one] { $count } kobling
   *[other] { $count } koblinger
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } i { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } så langt

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } i { $count } deler
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solid
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · nyeste { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } kB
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
type-iso = ISO-bilde
type-squashfs = squashfs-bilde
type-dmg = Apple-diskbilde
type-arj = ARJ-arkiv
type-ace = ACE-arkiv
type-zoo = ZOO-arkiv
type-arc = ARC-arkiv
type-pkg = macOS-pakke
type-xar = XAR-arkiv
type-wim = WIM-bilde
type-chm = CHM-hjelpefil
type-msi = Windows Installer-pakke
type-nsis = NSIS-installasjonsprogram
type-vhdx = VHDX-diskbilde
type-vhd = VHD-diskbilde
type-vmdk = VMDK-diskbilde
type-qcow2 = QCOW2-diskbilde
type-vdi = VDI-diskbilde
type-fat = FAT-bilde
type-ntfs = NTFS-bilde
type-ext = ext2/3/4-bilde
type-hfs = HFS+-bilde
type-apfs = APFS-bilde
type-cramfs = CramFS-bilde
type-gpt = GPT-diskbilde
type-mbr = MBR-diskbilde
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Komprimert fil
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec }-komprimert fil
# The first part of a split archive (.001).
type-split = Oppdelt arkiv, første del
