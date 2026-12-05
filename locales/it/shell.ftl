# BeeZip in Explorer, in Italian (it).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Apri con BeeZip
menu-open-folder = { $count ->
    [one] Apri come cartella
   *[other] Apri come cartelle
}
menu-extract-here = Estrai qui
menu-extract-folder = Estrai in "{ $name }\"
menu-extract-each = Estrai ognuno nella sua cartella
menu-extract-to = Estrai in…
menu-test = { $count ->
    [one] Verifica archivio
   *[other] Verifica archivi
}
menu-close = Chiudi
# { $name } is the new archive's file name: "photos.zip".
menu-add = Aggiungi a "{ $name }"
menu-compress-to = Comprimi in…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Apri l'archivio in BeeZip per vederne il contenuto.
preview-online-only = Questo file è disponibile solo online. Aprilo per scaricarlo.
preview-turned-off = Le anteprime sono disattivate nelle impostazioni di BeeZip.
preview-names-encrypted = I nomi sono crittografati. Apri l'archivio in BeeZip e immetti la password per vederne il contenuto.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = L'apertura ha richiesto più tempo di quello concesso a un'anteprima. Apri l'archivio in BeeZip per vederne il contenuto.
preview-reading = Lettura…
preview-empty = L'archivio è vuoto.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip non riesce a leggere questo file: { $message }
preview-internal = si è verificato un errore durante la lettura.
preview-stopped = { $seconds ->
    [one] Interrotto dopo { $seconds } secondo di lettura. Apri l'archivio in BeeZip per vedere tutto.
   *[other] Interrotto dopo { $seconds } secondi di lettura. Apri l'archivio in BeeZip per vedere tutto.
}

# The summary's labels, left of their values.
preview-label-contents = Contenuto
preview-label-size = Dimensione
preview-label-packed = Compresso
preview-label-method = Metodo
preview-label-encrypted = Crittografato
preview-label-versions = Versioni
preview-label-signed = Firmato
preview-label-comment = Commento

# The list's columns.
preview-column-name = Nome
preview-column-size = Dimensione

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Sì · controlla la firma in BeeZip
preview-encrypted-all = Sì
preview-encrypted-some = Alcuni file

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } file
   *[other] { $count } file
}
preview-folders = { $count ->
    [one] { $count } cartella
   *[other] { $count } cartelle
}
preview-links = { $count ->
    [one] { $count } collegamento
   *[other] { $count } collegamenti
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } in { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } finora

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } in { $count } parti
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solido
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · ultima { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KiB
size-mib = { $n } MiB
size-gib = { $n } GiB
size-tib = { $n } TiB
size-pib = { $n } PiB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Archivio BeeZip
type-zip = Archivio ZIP
type-tar = Archivio tar
type-7z = Archivio 7z
type-rar = Archivio RAR
type-cpio = Archivio cpio
type-ar = Archivio ar
type-deb = Pacchetto Debian
type-rpm = Pacchetto RPM
type-cab = File Cabinet
type-lzh = Archivio LHA
type-iso = Immagine ISO
type-squashfs = Immagine squashfs
type-dmg = Immagine disco Apple
type-arj = Archivio ARJ
type-ace = Archivio ACE
type-zoo = Archivio ZOO
type-arc = Archivio ARC
type-pkg = Pacchetto macOS
type-xar = Archivio XAR
type-wim = Immagine WIM
type-chm = File della Guida CHM
type-msi = Pacchetto Windows Installer
type-nsis = Programma di installazione NSIS
type-vhdx = Immagine disco VHDX
type-vhd = Immagine disco VHD
type-vmdk = Immagine disco VMDK
type-qcow2 = Immagine disco QCOW2
type-vdi = Immagine disco VDI
type-fat = Immagine FAT
type-ntfs = Immagine NTFS
type-ext = Immagine ext2/3/4
type-hfs = Immagine HFS+
type-apfs = Immagine APFS
type-cramfs = Immagine CramFS
type-gpt = Immagine disco GPT
type-mbr = Immagine disco MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = File compresso
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = File compresso { $codec }
# The first part of a split archive (.001).
type-split = Archivio suddiviso, prima parte
