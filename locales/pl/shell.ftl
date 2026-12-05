# BeeZip in Explorer, in Polish (pl).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Otwórz za pomocą BeeZip
menu-open-folder = { $count ->
    [one] Otwórz jako folder
    [few] Otwórz jako foldery
    [many] Otwórz jako foldery
   *[other] Otwórz jako foldery
}
menu-extract-here = Wyodrębnij tutaj
menu-extract-folder = Wyodrębnij do „{ $name }\”
menu-extract-each = Wyodrębnij każde do osobnego folderu
menu-extract-to = Wyodrębnij do…
menu-test = { $count ->
    [one] Testuj archiwum
    [few] Testuj archiwa
    [many] Testuj archiwa
   *[other] Testuj archiwa
}
menu-close = Zamknij
# { $name } is the new archive's file name: "photos.zip".
menu-add = Dodaj do „{ $name }”
menu-compress-to = Kompresuj do…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Otwórz archiwum w BeeZip, aby zobaczyć jego zawartość.
preview-online-only = Ten plik jest dostępny tylko online. Otwórz go, aby go pobrać.
preview-turned-off = Podglądy są wyłączone w ustawieniach BeeZip.
preview-names-encrypted = Nazwy są zaszyfrowane. Otwórz archiwum w BeeZip i wprowadź hasło, aby zobaczyć jego zawartość.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Otwieranie trwało dłużej, niż może trwać podgląd. Otwórz archiwum w BeeZip, aby zobaczyć jego zawartość.
preview-reading = Odczytywanie…
preview-empty = Archiwum jest puste.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip nie może tego odczytać: { $message }
preview-internal = coś poszło nie tak podczas odczytu.
preview-stopped = { $seconds ->
    [one] Zatrzymano po { $seconds } sekundzie odczytu. Otwórz archiwum w BeeZip, aby zobaczyć wszystko.
    [few] Zatrzymano po { $seconds } sekundach odczytu. Otwórz archiwum w BeeZip, aby zobaczyć wszystko.
    [many] Zatrzymano po { $seconds } sekundach odczytu. Otwórz archiwum w BeeZip, aby zobaczyć wszystko.
   *[other] Zatrzymano po { $seconds } sekundy odczytu. Otwórz archiwum w BeeZip, aby zobaczyć wszystko.
}

# The summary's labels, left of their values.
preview-label-contents = Zawartość
preview-label-size = Rozmiar
preview-label-packed = Po spakowaniu
preview-label-method = Metoda
preview-label-encrypted = Zaszyfrowane
preview-label-versions = Wersje
preview-label-signed = Podpisane
preview-label-comment = Komentarz

# The list's columns.
preview-column-name = Nazwa
preview-column-size = Rozmiar

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Tak · sprawdź w BeeZip
preview-encrypted-all = Tak
preview-encrypted-some = Niektóre pliki

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } plik
    [few] { $count } pliki
    [many] { $count } plików
   *[other] { $count } pliku
}
preview-folders = { $count ->
    [one] { $count } folder
    [few] { $count } foldery
    [many] { $count } folderów
   *[other] { $count } folderu
}
preview-links = { $count ->
    [one] { $count } łącze
    [few] { $count } łącza
    [many] { $count } łączy
   *[other] { $count } łącza
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (na razie)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [one] { $size } w { $count } części
    [few] { $size } w { $count } częściach
    [many] { $size } w { $count } częściach
   *[other] { $size } w { $count } części
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, ciągłe
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · najnowsza { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Archiwum BeeZip
type-zip = Archiwum ZIP
type-tar = Archiwum tar
type-7z = Archiwum 7z
type-rar = Archiwum RAR
type-cpio = Archiwum cpio
type-ar = Archiwum ar
type-deb = Pakiet Debian
type-rpm = Pakiet RPM
type-cab = Plik Cabinet
type-lzh = Archiwum LHA
type-iso = Obraz ISO
type-squashfs = Obraz squashfs
type-dmg = Obraz dysku Apple
type-arj = Archiwum ARJ
type-ace = Archiwum ACE
type-zoo = Archiwum ZOO
type-arc = Archiwum ARC
type-pkg = Pakiet macOS
type-xar = Archiwum XAR
type-wim = Obraz WIM
type-chm = Plik pomocy CHM
type-msi = Pakiet Instalatora Windows
type-nsis = Instalator NSIS
type-vhdx = Obraz dysku VHDX
type-vhd = Obraz dysku VHD
type-vmdk = Obraz dysku VMDK
type-qcow2 = Obraz dysku QCOW2
type-vdi = Obraz dysku VDI
type-fat = Obraz FAT
type-ntfs = Obraz NTFS
type-ext = Obraz ext2/3/4
type-hfs = Obraz HFS+
type-apfs = Obraz APFS
type-cramfs = Obraz CramFS
type-gpt = Obraz dysku GPT
type-mbr = Obraz dysku MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Plik skompresowany
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Plik skompresowany { $codec }
# The first part of a split archive (.001).
type-split = Archiwum wieloczęściowe, pierwsza część
