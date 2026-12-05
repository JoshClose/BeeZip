# BeeZip in Explorer, in Lithuanian (lt).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Atidaryti naudojant BeeZip
menu-open-folder = { $count ->
    [1] Atidaryti kaip aplanką
    [one] Atidaryti kaip aplankus
    [few] Atidaryti kaip aplankus
    [many] Atidaryti kaip aplankus
   *[other] Atidaryti kaip aplankus
}
menu-extract-here = Išskleisti čia
menu-extract-folder = Išskleisti į „{ $name }\“
menu-extract-each = Išskleisti kiekvieną į atskirą aplanką
menu-extract-to = Išskleisti į…
menu-test = { $count ->
    [1] Tikrinti archyvą
    [one] Tikrinti archyvus
    [few] Tikrinti archyvus
    [many] Tikrinti archyvus
   *[other] Tikrinti archyvus
}
menu-close = Uždaryti
# { $name } is the new archive's file name: "photos.zip".
menu-add = Įtraukti į „{ $name }“
menu-compress-to = Suglaudinti į…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Norėdami pamatyti, kas jame yra, atidarykite jį naudodami BeeZip.
preview-online-only = Šis failas pasiekiamas tik prisijungus. Atidarykite jį, kad jis būtų atsisiųstas.
preview-turned-off = Peržiūros išjungtos BeeZip parametruose.
preview-names-encrypted = Pavadinimai šifruoti. Norėdami pamatyti, kas jame yra, atidarykite jį naudodami BeeZip ir įveskite slaptažodį.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Atidarymas užtruko ilgiau, nei gali trukti peržiūra. Norėdami pamatyti, kas jame yra, atidarykite jį naudodami BeeZip.
preview-reading = Skaitoma…
preview-empty = Jame nieko nėra.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip negali to perskaityti: { $message }
preview-internal = skaitant įvyko klaida.
preview-stopped = { $seconds ->
    [one] Skaitymas sustabdytas po { $seconds } sekundės. Norėdami pamatyti viską, atidarykite naudodami BeeZip.
    [few] Skaitymas sustabdytas po { $seconds } sekundžių. Norėdami pamatyti viską, atidarykite naudodami BeeZip.
    [many] Skaitymas sustabdytas po { $seconds } sekundės. Norėdami pamatyti viską, atidarykite naudodami BeeZip.
   *[other] Skaitymas sustabdytas po { $seconds } sekundžių. Norėdami pamatyti viską, atidarykite naudodami BeeZip.
}

# The summary's labels, left of their values.
preview-label-contents = Turinys
preview-label-size = Dydis
preview-label-packed = Suglaudinta
preview-label-method = Metodas
preview-label-encrypted = Šifruota
preview-label-versions = Versijos
preview-label-signed = Pasirašyta
preview-label-comment = Komentaras

# The list's columns.
preview-column-name = Pavadinimas
preview-column-size = Dydis

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Taip · patikrinkite naudodami BeeZip
preview-encrypted-all = Taip
preview-encrypted-some = Kai kurie failai

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } failas
    [few] { $count } failai
    [many] { $count } failo
   *[other] { $count } failų
}
preview-folders = { $count ->
    [one] { $count } aplankas
    [few] { $count } aplankai
    [many] { $count } aplanko
   *[other] { $count } aplankų
}
preview-links = { $count ->
    [one] { $count } saitas
    [few] { $count } saitai
    [many] { $count } saito
   *[other] { $count } saitų
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (kol kas)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [one] { $size } ({ $count } dalis)
    [few] { $size } ({ $count } dalys)
    [many] { $size } ({ $count } dalies)
   *[other] { $size } ({ $count } dalių)
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, ištisinis
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · naujausia { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip archyvas
type-zip = ZIP archyvas
type-tar = tar archyvas
type-7z = 7z archyvas
type-rar = RAR archyvas
type-cpio = cpio archyvas
type-ar = ar archyvas
type-deb = Debian paketas
type-rpm = RPM paketas
type-cab = Cabinet failas
type-lzh = LHA archyvas
type-iso = ISO atvaizdas
type-squashfs = squashfs atvaizdas
type-dmg = Apple disko atvaizdas
type-arj = ARJ archyvas
type-ace = ACE archyvas
type-zoo = ZOO archyvas
type-arc = ARC archyvas
type-pkg = macOS paketas
type-xar = XAR archyvas
type-wim = WIM atvaizdas
type-chm = CHM žinyno failas
type-msi = Windows Installer paketas
type-nsis = NSIS diegimo programa
type-vhdx = VHDX disko atvaizdas
type-vhd = VHD disko atvaizdas
type-vmdk = VMDK disko atvaizdas
type-qcow2 = QCOW2 disko atvaizdas
type-vdi = VDI disko atvaizdas
type-fat = FAT atvaizdas
type-ntfs = NTFS atvaizdas
type-ext = ext2/3/4 atvaizdas
type-hfs = HFS+ atvaizdas
type-apfs = APFS atvaizdas
type-cramfs = CramFS atvaizdas
type-gpt = GPT disko atvaizdas
type-mbr = MBR disko atvaizdas
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Suglaudintas failas
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec } suglaudintas failas
# The first part of a split archive (.001).
type-split = Skaidytas archyvas, pirmoji dalis
