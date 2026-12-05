# BeeZip in Explorer, in Latvian (lv).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Atvērt ar BeeZip
menu-open-folder = { $count ->
    [1] Atvērt kā mapi
    [zero] Atvērt kā mapes
    [one] Atvērt kā mapes
   *[other] Atvērt kā mapes
}
menu-extract-here = Izvilkt šeit
menu-extract-folder = Izvilkt uz “{ $name }\”
menu-extract-each = Izvilkt katru savā mapē
menu-extract-to = Izvilkt uz…
menu-test = { $count ->
    [1] Pārbaudīt arhīvu
    [zero] Pārbaudīt arhīvus
    [one] Pārbaudīt arhīvus
   *[other] Pārbaudīt arhīvus
}
menu-close = Aizvērt
# { $name } is the new archive's file name: "photos.zip".
menu-add = Pievienot arhīvam “{ $name }”
menu-compress-to = Saspiest uz…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Atveriet to programmā BeeZip, lai redzētu saturu.
preview-online-only = Šis fails ir pieejams tikai tiešsaistē. Atveriet to, lai to lejupielādētu.
preview-turned-off = Priekšskatījumi ir izslēgti BeeZip iestatījumos.
preview-names-encrypted = Nosaukumi ir šifrēti. Atveriet arhīvu programmā BeeZip un ievadiet paroli, lai redzētu saturu.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Atvēršana aizņēma vairāk laika, nekā drīkst aizņemt priekšskatījums. Atveriet to programmā BeeZip, lai redzētu saturu.
preview-reading = Notiek lasīšana…
preview-empty = Arhīvs ir tukšs.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip nevar to nolasīt: { $message }
preview-internal = lasot radās kļūda.
preview-stopped = { $seconds ->
    [zero] Lasīšana apturēta pēc { $seconds } sekundēm. Atveriet to programmā BeeZip, lai redzētu visu.
    [one] Lasīšana apturēta pēc { $seconds } sekundes. Atveriet to programmā BeeZip, lai redzētu visu.
   *[other] Lasīšana apturēta pēc { $seconds } sekundēm. Atveriet to programmā BeeZip, lai redzētu visu.
}

# The summary's labels, left of their values.
preview-label-contents = Saturs
preview-label-size = Lielums
preview-label-packed = Saspiests
preview-label-method = Metode
preview-label-encrypted = Šifrēts
preview-label-versions = Versijas
preview-label-signed = Parakstīts
preview-label-comment = Komentārs

# The list's columns.
preview-column-name = Nosaukums
preview-column-size = Lielums

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Jā · pārbaudiet to programmā BeeZip
preview-encrypted-all = Jā
preview-encrypted-some = Daži faili

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [zero] { $count } faili
    [one] { $count } fails
   *[other] { $count } faili
}
preview-folders = { $count ->
    [zero] { $count } mapēs
    [one] { $count } mapē
   *[other] { $count } mapēs
}
preview-links = { $count ->
    [zero] { $count } saites
    [one] { $count } saite
   *[other] { $count } saites
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (līdz šim)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [zero] { $size }, sadalīts { $count } daļās
    [one] { $size }, sadalīts { $count } daļā
   *[other] { $size }, sadalīts { $count } daļās
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, vienlaidu
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · jaunākā: { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip arhīvs
type-zip = ZIP arhīvs
type-tar = tar arhīvs
type-7z = 7z arhīvs
type-rar = RAR arhīvs
type-cpio = cpio arhīvs
type-ar = ar arhīvs
type-deb = Debian pakotne
type-rpm = RPM pakotne
type-cab = Cabinet fails
type-lzh = LHA arhīvs
type-iso = ISO attēls
type-squashfs = squashfs attēls
type-dmg = Apple diska attēls
type-arj = ARJ arhīvs
type-ace = ACE arhīvs
type-zoo = ZOO arhīvs
type-arc = ARC arhīvs
type-pkg = macOS pakotne
type-xar = XAR arhīvs
type-wim = WIM attēls
type-chm = CHM palīdzības fails
type-msi = Windows Installer pakotne
type-nsis = NSIS instalēšanas programma
type-vhdx = VHDX diska attēls
type-vhd = VHD diska attēls
type-vmdk = VMDK diska attēls
type-qcow2 = QCOW2 diska attēls
type-vdi = VDI diska attēls
type-fat = FAT attēls
type-ntfs = NTFS attēls
type-ext = ext2/3/4 attēls
type-hfs = HFS+ attēls
type-apfs = APFS attēls
type-cramfs = CramFS attēls
type-gpt = GPT diska attēls
type-mbr = MBR diska attēls
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Saspiests fails
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Ar { $codec } saspiests fails
# The first part of a split archive (.001).
type-split = Sadalīts arhīvs, pirmā daļa
