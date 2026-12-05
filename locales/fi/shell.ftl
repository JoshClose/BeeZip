# BeeZip in Explorer, in Finnish (fi).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Avaa BeeZipissä
menu-open-folder = { $count ->
    [one] Avaa kansiona
   *[other] Avaa kansioina
}
menu-extract-here = Pura tähän
menu-extract-folder = Pura kansioon ”{ $name }\”
menu-extract-each = Pura kukin omaan kansioonsa
menu-extract-to = Pura kansioon…
menu-test = { $count ->
    [one] Testaa arkisto
   *[other] Testaa arkistot
}
menu-close = Sulje
# { $name } is the new archive's file name: "photos.zip".
menu-add = Lisää arkistoon ”{ $name }”
menu-compress-to = Pakkaa arkistoon…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Avaa se BeeZipissä, niin näet, mitä siinä on.
preview-online-only = Tämä tiedosto on käytettävissä vain verkossa. Lataa se avaamalla se.
preview-turned-off = Esikatselut on poistettu käytöstä BeeZipin asetuksissa.
preview-names-encrypted = Nimet on salattu. Avaa se BeeZipissä ja anna salasana, niin näet, mitä siinä on.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Avaaminen kesti kauemmin kuin esikatselu saa kestää. Avaa se BeeZipissä, niin näet, mitä siinä on.
preview-reading = Luetaan…
preview-empty = Siinä ei ole mitään.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip ei voi lukea tätä: { $message }
preview-internal = lukemisen aikana tapahtui virhe.
preview-stopped = { $seconds ->
    [one] Lukeminen pysäytettiin { $seconds } sekunnin jälkeen. Avaa se BeeZipissä, niin näet kaiken.
   *[other] Lukeminen pysäytettiin { $seconds } sekunnin jälkeen. Avaa se BeeZipissä, niin näet kaiken.
}

# The summary's labels, left of their values.
preview-label-contents = Sisältö
preview-label-size = Koko
preview-label-packed = Pakattu
preview-label-method = Menetelmä
preview-label-encrypted = Salattu
preview-label-versions = Versiot
preview-label-signed = Allekirjoitettu
preview-label-comment = Kommentti

# The list's columns.
preview-column-name = Nimi
preview-column-size = Koko

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Kyllä · tarkista BeeZipissä
preview-encrypted-all = Kyllä
preview-encrypted-some = Osa tiedostoista

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } tiedosto
   *[other] { $count } tiedostoa
}
preview-folders = { $count ->
    [one] { $count } kansio
   *[other] { $count } kansiota
}
preview-links = { $count ->
    [one] { $count } linkki
   *[other] { $count } linkkiä
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } tähän mennessä

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }, jaettu { $count } osaan
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, kiinteä
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · uusin { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } t
size-kib = { $n } kt
size-mib = { $n } Mt
size-gib = { $n } Gt
size-tib = { $n } Tt
size-pib = { $n } Pt

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip-arkisto
type-zip = ZIP-arkisto
type-tar = tar-arkisto
type-7z = 7z-arkisto
type-rar = RAR-arkisto
type-cpio = cpio-arkisto
type-ar = ar-arkisto
type-deb = Debian-paketti
type-rpm = RPM-paketti
type-cab = Cabinet-tiedosto
type-lzh = LHA-arkisto
type-iso = ISO-levykuva
type-squashfs = squashfs-levykuva
type-dmg = Apple-levykuva
type-arj = ARJ-arkisto
type-ace = ACE-arkisto
type-zoo = ZOO-arkisto
type-arc = ARC-arkisto
type-pkg = macOS-paketti
type-xar = XAR-arkisto
type-wim = WIM-levykuva
type-chm = CHM-ohjetiedosto
type-msi = Windows Installer -paketti
type-nsis = NSIS-asennusohjelma
type-vhdx = VHDX-levykuva
type-vhd = VHD-levykuva
type-vmdk = VMDK-levykuva
type-qcow2 = QCOW2-levykuva
type-vdi = VDI-levykuva
type-fat = FAT-levykuva
type-ntfs = NTFS-levykuva
type-ext = ext2/3/4-levykuva
type-hfs = HFS+-levykuva
type-apfs = APFS-levykuva
type-cramfs = CramFS-levykuva
type-gpt = GPT-levykuva
type-mbr = MBR-levykuva
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Pakattu tiedosto
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec }-pakattu tiedosto
# The first part of a split archive (.001).
type-split = Osiin jaettu arkisto, ensimmäinen osa
