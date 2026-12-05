# BeeZip in Explorer, in German (de).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Mit BeeZip öffnen
menu-open-folder = { $count ->
    [one] Als Ordner öffnen
   *[other] Als Ordner öffnen
}
menu-extract-here = Hier extrahieren
menu-extract-folder = Nach „{ $name }\“ extrahieren
menu-extract-each = Jeweils in eigenen Ordner extrahieren
menu-extract-to = Extrahieren nach…
menu-test = { $count ->
    [one] Archiv testen
   *[other] Archive testen
}
menu-close = Schließen
# { $name } is the new archive's file name: "photos.zip".
menu-add = Zu „{ $name }“ hinzufügen
menu-compress-to = Komprimieren in…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Öffnen Sie das Archiv in BeeZip, um den Inhalt anzuzeigen.
preview-online-only = Diese Datei ist nur online verfügbar. Öffnen Sie sie, um sie herunterzuladen.
preview-turned-off = Vorschauen sind in den BeeZip-Einstellungen deaktiviert.
preview-names-encrypted = Die Namen sind verschlüsselt. Öffnen Sie das Archiv in BeeZip und geben Sie das Kennwort ein, um den Inhalt anzuzeigen.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Das Öffnen hat länger gedauert, als eine Vorschau dauern darf. Öffnen Sie das Archiv in BeeZip, um den Inhalt anzuzeigen.
preview-reading = Wird gelesen…
preview-empty = Das Archiv ist leer.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip kann diese Datei nicht lesen: { $message }
preview-internal = Beim Lesen ist ein Fehler aufgetreten.
preview-stopped = { $seconds ->
    [one] Das Lesen wurde nach { $seconds } Sekunde abgebrochen. Öffnen Sie das Archiv in BeeZip, um alles anzuzeigen.
   *[other] Das Lesen wurde nach { $seconds } Sekunden abgebrochen. Öffnen Sie das Archiv in BeeZip, um alles anzuzeigen.
}

# The summary's labels, left of their values.
preview-label-contents = Inhalt
preview-label-size = Größe
preview-label-packed = Gepackt
preview-label-method = Methode
preview-label-encrypted = Verschlüsselt
preview-label-versions = Versionen
preview-label-signed = Signiert
preview-label-comment = Kommentar

# The list's columns.
preview-column-name = Name
preview-column-size = Größe

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Ja · in BeeZip prüfen
preview-encrypted-all = Ja
preview-encrypted-some = Einige Dateien

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } Datei
   *[other] { $count } Dateien
}
preview-folders = { $count ->
    [one] { $count } Ordner
   *[other] { $count } Ordner
}
preview-links = { $count ->
    [one] { $count } Link
   *[other] { $count } Links
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (bisher)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } in { $count } Teilen
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solid
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · zuletzt { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip-Archiv
type-zip = ZIP-Archiv
type-tar = tar-Archiv
type-7z = 7z-Archiv
type-rar = RAR-Archiv
type-cpio = cpio-Archiv
type-ar = ar-Archiv
type-deb = Debian-Paket
type-rpm = RPM-Paket
type-cab = Cabinet-Datei
type-lzh = LHA-Archiv
type-iso = ISO-Abbild
type-squashfs = squashfs-Abbild
type-dmg = Apple-Datenträgerabbild
type-arj = ARJ-Archiv
type-ace = ACE-Archiv
type-zoo = ZOO-Archiv
type-arc = ARC-Archiv
type-pkg = macOS-Paket
type-xar = XAR-Archiv
type-wim = WIM-Abbild
type-chm = CHM-Hilfedatei
type-msi = Windows Installer-Paket
type-nsis = NSIS-Installationsprogramm
type-vhdx = VHDX-Datenträgerabbild
type-vhd = VHD-Datenträgerabbild
type-vmdk = VMDK-Datenträgerabbild
type-qcow2 = QCOW2-Datenträgerabbild
type-vdi = VDI-Datenträgerabbild
type-fat = FAT-Abbild
type-ntfs = NTFS-Abbild
type-ext = ext2/3/4-Abbild
type-hfs = HFS+-Abbild
type-apfs = APFS-Abbild
type-cramfs = CramFS-Abbild
type-gpt = GPT-Datenträgerabbild
type-mbr = MBR-Datenträgerabbild
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Komprimierte Datei
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec }-komprimierte Datei
# The first part of a split archive (.001).
type-split = Mehrteiliges Archiv, erster Teil
