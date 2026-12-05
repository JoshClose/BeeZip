# BeeZip in Explorer, in Greek (el).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Άνοιγμα με BeeZip
menu-open-folder = { $count ->
    [one] Άνοιγμα ως φάκελος
   *[other] Άνοιγμα ως φάκελοι
}
menu-extract-here = Εξαγωγή εδώ
menu-extract-folder = Εξαγωγή στο «{ $name }\»
menu-extract-each = Εξαγωγή καθενός σε δικό του φάκελο
menu-extract-to = Εξαγωγή σε…
menu-test = { $count ->
    [one] Έλεγχος αρχειοθήκης
   *[other] Έλεγχος αρχειοθηκών
}
menu-close = Κλείσιμο
# { $name } is the new archive's file name: "photos.zip".
menu-add = Προσθήκη στο «{ $name }»
menu-compress-to = Συμπίεση σε…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Ανοίξτε την αρχειοθήκη στο BeeZip για να δείτε τι περιέχει.
preview-online-only = Αυτό το αρχείο είναι διαθέσιμο μόνο online. Ανοίξτε το για να γίνει λήψη του.
preview-turned-off = Οι προεπισκοπήσεις είναι απενεργοποιημένες στις ρυθμίσεις του BeeZip.
preview-names-encrypted = Τα ονόματα είναι κρυπτογραφημένα. Ανοίξτε την αρχειοθήκη στο BeeZip και πληκτρολογήστε τον κωδικό πρόσβασης για να δείτε τι περιέχει.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Το άνοιγμα διήρκεσε περισσότερο από όσο επιτρέπεται για μια προεπισκόπηση. Ανοίξτε την αρχειοθήκη στο BeeZip για να δείτε τι περιέχει.
preview-reading = Ανάγνωση…
preview-empty = Δεν περιέχει τίποτα.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = Το BeeZip δεν μπορεί να το διαβάσει: { $message }
preview-internal = κάτι πήγε στραβά κατά την ανάγνωση.
preview-stopped = { $seconds ->
    [one] Η ανάγνωση σταμάτησε μετά από { $seconds } δευτερόλεπτο. Ανοίξτε την αρχειοθήκη στο BeeZip για να δείτε όλο το περιεχόμενο.
   *[other] Η ανάγνωση σταμάτησε μετά από { $seconds } δευτερόλεπτα. Ανοίξτε την αρχειοθήκη στο BeeZip για να δείτε όλο το περιεχόμενο.
}

# The summary's labels, left of their values.
preview-label-contents = Περιεχόμενα
preview-label-size = Μέγεθος
preview-label-packed = Συμπιεσμένο
preview-label-method = Μέθοδος
preview-label-encrypted = Κρυπτογράφηση
preview-label-versions = Εκδόσεις
preview-label-signed = Υπογραφή
preview-label-comment = Σχόλιο

# The list's columns.
preview-column-name = Όνομα
preview-column-size = Μέγεθος

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Ναι · ελέγξτε τη στο BeeZip
preview-encrypted-all = Ναι
preview-encrypted-some = Ορισμένα αρχεία

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } αρχείο
   *[other] { $count } αρχεία
}
preview-folders = { $count ->
    [one] { $count } φάκελος
   *[other] { $count } φάκελοι
}
preview-links = { $count ->
    [one] { $count } σύνδεση
   *[other] { $count } συνδέσεις
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } έως τώρα

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } σε { $count } τμήματα
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, συμπαγής
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · τελευταία { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Αρχειοθήκη BeeZip
type-zip = Αρχειοθήκη ZIP
type-tar = Αρχειοθήκη tar
type-7z = Αρχειοθήκη 7z
type-rar = Αρχειοθήκη RAR
type-cpio = Αρχειοθήκη cpio
type-ar = Αρχειοθήκη ar
type-deb = Πακέτο Debian
type-rpm = Πακέτο RPM
type-cab = Αρχείο Cabinet
type-lzh = Αρχειοθήκη LHA
type-iso = Εικόνα ISO
type-squashfs = Εικόνα squashfs
type-dmg = Εικόνα δίσκου Apple
type-arj = Αρχειοθήκη ARJ
type-ace = Αρχειοθήκη ACE
type-zoo = Αρχειοθήκη ZOO
type-arc = Αρχειοθήκη ARC
type-pkg = Πακέτο macOS
type-xar = Αρχειοθήκη XAR
type-wim = Εικόνα WIM
type-chm = Αρχείο βοήθειας CHM
type-msi = Πακέτο Windows Installer
type-nsis = Πρόγραμμα εγκατάστασης NSIS
type-vhdx = Εικόνα δίσκου VHDX
type-vhd = Εικόνα δίσκου VHD
type-vmdk = Εικόνα δίσκου VMDK
type-qcow2 = Εικόνα δίσκου QCOW2
type-vdi = Εικόνα δίσκου VDI
type-fat = Εικόνα FAT
type-ntfs = Εικόνα NTFS
type-ext = Εικόνα ext2/3/4
type-hfs = Εικόνα HFS+
type-apfs = Εικόνα APFS
type-cramfs = Εικόνα CramFS
type-gpt = Εικόνα δίσκου GPT
type-mbr = Εικόνα δίσκου MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Συμπιεσμένο αρχείο
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Συμπιεσμένο αρχείο { $codec }
# The first part of a split archive (.001).
type-split = Διαιρεμένη αρχειοθήκη, πρώτο τμήμα
