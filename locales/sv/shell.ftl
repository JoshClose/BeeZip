# BeeZip in Explorer, in Swedish (sv).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Öppna med BeeZip
menu-open-folder = { $count ->
    [one] Öppna som mapp
   *[other] Öppna som mappar
}
menu-extract-here = Extrahera här
menu-extract-folder = Extrahera till ”{ $name }\”
menu-extract-each = Extrahera var och en till egen mapp
menu-extract-to = Extrahera till…
menu-test = { $count ->
    [one] Testa arkivet
   *[other] Testa arkiven
}
menu-close = Stäng
# { $name } is the new archive's file name: "photos.zip".
menu-add = Lägg till i ”{ $name }”
menu-compress-to = Komprimera till…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Öppna det i BeeZip för att se vad det innehåller.
preview-online-only = Den här filen är bara tillgänglig online. Öppna den för att ladda ned den.
preview-turned-off = Förhandsgranskning är inaktiverad i BeeZips inställningar.
preview-names-encrypted = Namnen är krypterade. Öppna det i BeeZip och ange lösenordet för att se vad det innehåller.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Det tog längre tid att öppna det än en förhandsgranskning får ta. Öppna det i BeeZip för att se vad det innehåller.
preview-reading = Läser…
preview-empty = Det innehåller ingenting.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip kan inte läsa det här: { $message }
preview-internal = något gick fel när det lästes.
preview-stopped = { $seconds ->
    [one] Avbröts efter { $seconds } sekunds läsning. Öppna det i BeeZip för att se allt.
   *[other] Avbröts efter { $seconds } sekunders läsning. Öppna det i BeeZip för att se allt.
}

# The summary's labels, left of their values.
preview-label-contents = Innehåll
preview-label-size = Storlek
preview-label-packed = Packad
preview-label-method = Metod
preview-label-encrypted = Krypterad
preview-label-versions = Versioner
preview-label-signed = Signerad
preview-label-comment = Kommentar

# The list's columns.
preview-column-name = Namn
preview-column-size = Storlek

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Ja · kontrollera i BeeZip
preview-encrypted-all = Ja
preview-encrypted-some = Vissa filer

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } fil
   *[other] { $count } filer
}
preview-folders = { $count ->
    [one] { $count } mapp
   *[other] { $count } mappar
}
preview-links = { $count ->
    [one] { $count } länk
   *[other] { $count } länkar
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } i { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } hittills

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } i { $count } delar
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solid
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · senaste { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } byte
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
type-deb = Debian-paket
type-rpm = RPM-paket
type-cab = Cabinet-fil
type-lzh = LHA-arkiv
type-iso = ISO-avbildning
type-squashfs = squashfs-avbildning
type-dmg = Apple-diskavbildning
type-arj = ARJ-arkiv
type-ace = ACE-arkiv
type-zoo = ZOO-arkiv
type-arc = ARC-arkiv
type-pkg = macOS-paket
type-xar = XAR-arkiv
type-wim = WIM-avbildning
type-chm = CHM-hjälpfil
type-msi = Windows Installer-paket
type-nsis = NSIS-installationsprogram
type-vhdx = VHDX-diskavbildning
type-vhd = VHD-diskavbildning
type-vmdk = VMDK-diskavbildning
type-qcow2 = QCOW2-diskavbildning
type-vdi = VDI-diskavbildning
type-fat = FAT-avbildning
type-ntfs = NTFS-avbildning
type-ext = ext2/3/4-avbildning
type-hfs = HFS+-avbildning
type-apfs = APFS-avbildning
type-cramfs = CramFS-avbildning
type-gpt = GPT-diskavbildning
type-mbr = MBR-diskavbildning
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Komprimerad fil
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec }-komprimerad fil
# The first part of a split archive (.001).
type-split = Uppdelat arkiv, första delen
