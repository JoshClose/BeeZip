# BeeZip in Explorer, in French (fr).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Ouvrir avec BeeZip
menu-open-folder = { $count ->
    [one] Ouvrir comme dossier
   *[other] Ouvrir comme dossiers
}
menu-extract-here = Extraire ici
menu-extract-folder = Extraire vers « { $name }\ »
menu-extract-each = Extraire chaque archive dans son dossier
menu-extract-to = Extraire vers…
menu-test = { $count ->
    [one] Tester l'archive
   *[other] Tester les archives
}
menu-close = Fermer
# { $name } is the new archive's file name: "photos.zip".
menu-add = Ajouter à « { $name } »
menu-compress-to = Compresser vers…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Ouvrez l'archive dans BeeZip pour voir son contenu.
preview-online-only = Ce fichier est disponible uniquement en ligne. Ouvrez-le pour le télécharger.
preview-turned-off = Les aperçus sont désactivés dans les paramètres de BeeZip.
preview-names-encrypted = Les noms sont chiffrés. Ouvrez l'archive dans BeeZip et entrez le mot de passe pour voir son contenu.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = L'ouverture a pris plus de temps qu'un aperçu ne le permet. Ouvrez l'archive dans BeeZip pour voir son contenu.
preview-reading = Lecture…
preview-empty = L'archive est vide.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip ne peut pas lire ce fichier : { $message }
preview-internal = une erreur s'est produite pendant la lecture.
preview-stopped = { $seconds ->
    [one] Arrêté après { $seconds } seconde de lecture. Ouvrez l'archive dans BeeZip pour tout voir.
   *[other] Arrêté après { $seconds } secondes de lecture. Ouvrez l'archive dans BeeZip pour tout voir.
}

# The summary's labels, left of their values.
preview-label-contents = Contenu
preview-label-size = Taille
preview-label-packed = Compressé
preview-label-method = Méthode
preview-label-encrypted = Chiffré
preview-label-versions = Versions
preview-label-signed = Signé
preview-label-comment = Commentaire

# The list's columns.
preview-column-name = Nom
preview-column-size = Taille

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Oui · à vérifier dans BeeZip
preview-encrypted-all = Oui
preview-encrypted-some = Certains fichiers

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } fichier
   *[other] { $count } fichiers
}
preview-folders = { $count ->
    [one] { $count } dossier
   *[other] { $count } dossiers
}
preview-links = { $count ->
    [one] { $count } lien
   *[other] { $count } liens
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } dans { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } jusqu'ici

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } en { $count } parties
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, solide
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · dernière : { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } o
size-kib = { $n } Ko
size-mib = { $n } Mo
size-gib = { $n } Go
size-tib = { $n } To
size-pib = { $n } Po

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Archive BeeZip
type-zip = Archive ZIP
type-tar = Archive tar
type-7z = Archive 7z
type-rar = Archive RAR
type-cpio = Archive cpio
type-ar = Archive ar
type-deb = Paquet Debian
type-rpm = Paquet RPM
type-cab = Fichier Cabinet
type-lzh = Archive LHA
type-iso = Image ISO
type-squashfs = Image squashfs
type-dmg = Image disque Apple
type-arj = Archive ARJ
type-ace = Archive ACE
type-zoo = Archive ZOO
type-arc = Archive ARC
type-pkg = Paquet macOS
type-xar = Archive XAR
type-wim = Image WIM
type-chm = Fichier d'aide CHM
type-msi = Package Windows Installer
type-nsis = Programme d'installation NSIS
type-vhdx = Image disque VHDX
type-vhd = Image disque VHD
type-vmdk = Image disque VMDK
type-qcow2 = Image disque QCOW2
type-vdi = Image disque VDI
type-fat = Image FAT
type-ntfs = Image NTFS
type-ext = Image ext2/3/4
type-hfs = Image HFS+
type-apfs = Image APFS
type-cramfs = Image CramFS
type-gpt = Image disque GPT
type-mbr = Image disque MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Fichier compressé
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Fichier compressé { $codec }
# The first part of a split archive (.001).
type-split = Archive fractionnée, première partie
