# BeeZip's app, in Greek (el).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (el): the words this translation uses throughout.
# archive → αρχειοθήκη (plural αρχειοθήκες); "αρχείο" is a file
# entry → καταχώρηση
# item (a file or folder, as Explorer counts them) → στοιχείο
# file → αρχείο
# folder → φάκελος
# extract → εξαγωγή / εξάγω (as Explorer's "Εξαγωγή όλων")
# compress → συμπίεση / συμπιέζω
# add → προσθήκη / προσθέτω
# open → άνοιγμα / ανοίγω
# test → έλεγχος / ελέγχω
# convert → μετατροπή / μετατρέπω
# repair → επιδιόρθωση / επιδιορθώνω
# mend → διορθώνω (damage: "διορθώνουν τη ζημιά"); a mended archive is "επιδιορθωμένη"
# rebuild (damaged parts) → ανακατασκευάζω
# recovery data → δεδομένα αποκατάστασης (plural: "τα δεδομένα … διορθώνουν")
# recovery key → κλειδί αποκατάστασης (as BitLocker's)
# recovery record (RAR) → εγγραφή αποκατάστασης
# password → κωδικός πρόσβασης
# key → κλειδί
# public key → δημόσιο κλειδί
# private key → ιδιωτικό κλειδί
# signing key → κλειδί υπογραφής
# contact → επαφή
# certificate → πιστοποιητικό
# certificate's subject → υποκείμενο
# fingerprint (of a key or certificate) → αποτύπωμα
# signature / sign → υπογραφή / υπογράφω
# signer → υπογράφων (as Windows' Digital Signatures tab names it)
# encrypt / encrypted → κρυπτογραφώ / κρυπτογραφημένος
# unlock → ξεκλείδωμα / ξεκλειδώνω
# way in → τρόπος πρόσβασης (plural: τρόποι πρόσβασης)
# post-quantum / classic → μετακβαντικός / κλασικός
# overwrite, replace → αντικατάσταση / αντικαθιστώ
# skip → παράλειψη / παραλείπω
# job → εργασία (job window → παράθυρο εργασίας)
# version → έκδοση
# compact → συμπύκνωση / συμπυκνώνω
# cut short (an edit) → διακόπηκε
# cut back (to a version) → επαναφορά / επαναφέρω
# in place → στο ίδιο αρχείο
# damaged / damage → κατεστραμμένος / ζημιά
# place (where damage is) → σημείο
# settings → ρυθμίσεις
# preview → προεπισκόπηση
# preview pane → παράθυρο προεπισκόπησης
# right-click menu → μενού περιβάλλοντος
# Explorer → Εξερεύνηση αρχείων
# open as a folder → άνοιγμα ως φάκελος
# put in archive → τοποθέτηση στην αρχειοθήκη (the button: «Στην αρχειοθήκη»)
# mark of the web → σήμανση λήψης (Mark of the Web)
# link (symbolic, hard) → σύνδεση
# volume (of a split archive) → τόμος
# split (archive) → διαιρεμένη αρχειοθήκη
# compression level → επίπεδο συμπίεσης
# solid → συμπαγής
# tab → καρτέλα
# thread → νήμα
# benchmark → μέτρηση επιδόσεων
# This PC → Αυτός ο υπολογιστής
# security key → κλειδί ασφαλείας
# Projected File System → Windows Projected File System (as Windows Features lists it)
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# s, min, h → δευτ., λεπ., ώρ.
# Ctrl, Del, Backspace → Ctrl, Del, Backspace (as Greek keyboards label them)
# BeeZip, Windows, a file's or archive's name → το BeeZip, τα Windows, το <name> (neuter)
# Address: the polite plural ("εσείς": "Επιλέξτε"). Quotation marks: «…».
# Question mark: ";". Between clauses, where English has a semicolon: the ano teleia "·".

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = Το BeeZip δεν μπόρεσε να το βρει.
error-UnsupportedFormat = Το BeeZip δεν μπορεί να ανοίξει αυτόν τον τύπο αρχείου.
error-UnsupportedOperation = Το BeeZip δεν μπορεί να το κάνει αυτό με αυτήν την αρχειοθήκη.
error-PasswordRequired = Απαιτείται κωδικός πρόσβασης.
error-WrongPassword = Ο κωδικός πρόσβασης είναι εσφαλμένος.
error-Corrupt = Η αρχειοθήκη είναι κατεστραμμένη.
error-OutsideSandbox = Αυτό βρίσκεται εκτός των φακέλων στους οποίους επιτρέπεται στο BeeZip να γράφει εδώ.
error-KeyRequired = Είναι κρυπτογραφημένο και τίποτα εδώ δεν μπορεί να το ανοίξει.
error-SignatureRequired = Δεν φέρει την υπογραφή του υπογράφοντος που απαιτείται.
error-Conflict = Υπάρχει ήδη κάτι εκεί.
error-LimitExceeded = Υπερβαίνει ένα από τα όρια του BeeZip.
error-Cancelled = Ακυρώθηκε.
error-BackendUnavailable = Κάτι που χρειάζεται το BeeZip για αυτό δεν είναι διαθέσιμο.
error-Io = Η ανάγνωση ή η εγγραφή ενός αρχείου απέτυχε.
error-Unsafe = Ορισμένες καταχωρήσεις παραλείφθηκαν: η εξαγωγή τους δεν ήταν ασφαλής.
error-InvalidArgs = Ζητήθηκε από το BeeZip κάτι που δεν μπορεί να κάνει.
error-Internal = Κάτι πήγε στραβά στο BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } κατεστραμμένη καταχώρηση ({ $what })
   *[other] { $count } κατεστραμμένες καταχωρήσεις ({ $what })
}
error-already-exists = Το `{ $path }` υπάρχει ήδη
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] Παραλείφθηκε { $count } μη ασφαλής καταχώρηση
   *[other] Παραλείφθηκαν { $count } μη ασφαλείς καταχωρήσεις
}· { $files ->
    [one] εξήχθη { $files } αρχείο στο { $dest }
   *[other] εξήχθησαν { $files } αρχεία στο { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Η καταχώρηση `{ $entry }` δεν εξήχθη: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Η αρχειοθήκη έχει δεδομένα αποκατάστασης, τα οποία μπορεί να τη διορθώσουν: { $command }
error-recovery-mends = { $error }. Υπάρχει ζημιά σε { $places ->
    [one] { $places } σημείο
   *[other] { $places } σημεία
} ({ $size }) και τα δεδομένα αποκατάστασης μπορούν να τη διορθώσουν: { $command }
error-recovery-mends-itself = { $error }. Υπάρχει ζημιά σε { $places ->
    [one] { $places } σημείο
   *[other] { $places } σημεία
} των ίδιων των δεδομένων αποκατάστασης και τα δεδομένα αποκατάστασης μπορούν να τη διορθώσουν: { $command }
error-recovery-too-much = { $error }. Υπάρχει ζημιά σε { $places ->
    [one] { $places } σημείο
   *[other] { $places } σημεία
} ({ $size }), περισσότερη από όση διορθώνουν τα δεδομένα αποκατάστασης (έως { $most } σημεία ή { $run } συνεχόμενα), οπότε δεν μπορούν να τη διορθώσουν
error-recovery-too-much-itself = { $error }. Υπάρχει ζημιά σε { $places ->
    [one] { $places } σημείο
   *[other] { $places } σημεία
} των ίδιων των δεδομένων αποκατάστασης, περισσότερη από όση διορθώνουν (έως { $most } σημεία ή { $run } συνεχόμενα), οπότε δεν μπορούν να τη διορθώσουν
error-recovery-no-damage = { $error }. Τα δεδομένα αποκατάστασης δεν βρίσκουν ζημιά σε όσα καλύπτουν, οπότε δεν μπορούν να το διορθώσουν αυτό

## The welcome screen, shown with no archive open.

welcome-drop-here = Αποθέστε αρχεία εδώ
welcome-drop-to-open = Αποθέστε για άνοιγμα
welcome-intro = Αποθέστε μια αρχειοθήκη για να δείτε τι περιέχει ή αρχεία και φακέλους για να τα συμπιέσετε σε μια νέα. Το BeeZip διαβάζει zip, 7z, RAR, tar και συμπιεσμένα αρχεία, καθώς και διαιρεμένες αρχειοθήκες.
welcome-open = Άνοιγμα αρχειοθήκης…
welcome-open-as-folder = Άνοιγμα ως φάκελος…
welcome-open-as-folder-title = Εμφάνιση μιας αρχειοθήκης ως φακέλου που μπορεί να χρησιμοποιήσει οποιοδήποτε πρόγραμμα
welcome-new = Νέα αρχειοθήκη…
welcome-settings = Ρυθμίσεις
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Με Ctrl+K εμφανίζονται όλες οι εντολές.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Άνοιγμα αρχειοθηκών με το BeeZip;
default-app-choose = Επιλογή του BeeZip…
default-app-not-now = Όχι τώρα
default-app-close = Κλείσιμο
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Στα Windows επιλέγετε το BeeZip για κάθε τύπο που χρησιμοποιείτε, στη σελίδα του BeeZip στις Ρυθμίσεις.
default-app-windows-settings = Στα Windows επιλέγετε το BeeZip για κάθε τύπο που χρησιμοποιείτε, στις Ρυθμίσεις → Εφαρμογές → Προεπιλεγμένες εφαρμογές.
default-app-other = Το BeeZip γίνεται η εφαρμογή για zip, 7z, tar και τις άλλες αρχειοθήκες που διαβάζει.
default-app-macos = Το BeeZip γίνεται η εφαρμογή για zip, 7z, tar και τις άλλες αρχειοθήκες που διαβάζει. Το macOS μπορεί να σας ζητήσει επιβεβαίωση.
default-app-choosing = Επιλογή του BeeZip
default-app-another = Άλλη εφαρμογή

opening-title = Άνοιγμα αρχειοθηκών
opening-description = { $platform ->
    [windows] Η εφαρμογή με την οποία η Εξερεύνηση αρχείων ανοίγει κάθε τύπο αρχειοθήκης.
    [macos] Η εφαρμογή με την οποία το Finder ανοίγει κάθε τύπο αρχειοθήκης.
   *[other] Η εφαρμογή με την οποία το πρόγραμμα διαχείρισης αρχείων σας ανοίγει κάθε τύπο αρχειοθήκης.
}
opening-now = Τώρα
opening-checking = Έλεγχος…
opening-check-failed = Δεν ήταν δυνατός ο έλεγχος: { $error }
opening-unknown = Το σύστημα δεν αναφέρει ποια εφαρμογή ανοίγει κάθε τύπο.
opening-windows-asks = Τα Windows ρωτούν
opening-no-app = Καμία εφαρμογή
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip από το Microsoft Store
opening-copy-in = BeeZip στο { $folder }
opening-another-copy = Άλλο αντίγραφο του BeeZip
opening-no-types = Κανένας τύπος ακόμη
opening-not-installed = Αυτό το αντίγραφο του BeeZip δεν είναι εγκατεστημένο, οπότε δεν αλλάζει τους τύπους αρχείων.
opening-default-apps = Προεπιλεγμένες εφαρμογές
opening-default-apps-title = Η σελίδα του BeeZip στις Ρυθμίσεις των Windows, όπου το επιλέγετε για κάθε τύπο
opening-with-beezip = Άνοιγμα αρχειοθηκών με το BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Ρυθμίσεις
settings-description = Οι αλλαγές αποθηκεύονται καθώς τις κάνετε.
settings-created-later = (δημιουργείται όταν αλλάξετε μια ρύθμιση)
settings-open-config = Άνοιγμα του config.toml
settings-opening-config = Άνοιγμα του config.toml
settings-show-in-folder = Εμφάνιση στον φάκελο
settings-showing-config = Εμφάνιση του config.toml
settings-done = Τέλος
settings-load-failed = Δεν ήταν δυνατή η ανάγνωση των ρυθμίσεων: { $error }
settings-config-broken = Το config.toml δεν μπορεί να χρησιμοποιηθεί, οπότε το BeeZip χρησιμοποιεί τις προεπιλογές μέχρι να διορθωθεί. Αν αλλάξετε μια ρύθμιση εδώ, το αρχείο διορθώνεται, εφόσον είναι ακόμη έγκυρο TOML.
settings-paths-none = Κανένας

settings-appearance = Εμφάνιση
settings-theme = Θέμα
settings-theme-hint = { $platform ->
    [macos] Η επιλογή «Σύστημα» ακολουθεί την ανοιχτόχρωμη ή σκουρόχρωμη λειτουργία του macOS.
    [linux] Η επιλογή «Σύστημα» ακολουθεί την ανοιχτόχρωμη ή σκουρόχρωμη λειτουργία του συστήματος.
   *[windows] Η επιλογή «Σύστημα» ακολουθεί την ανοιχτόχρωμη ή σκουρόχρωμη λειτουργία των Windows.
}
theme-system = Σύστημα
theme-light = Ανοιχτόχρωμο
theme-dark = Σκουρόχρωμο

settings-language = Γλώσσα
settings-language-system = { $platform ->
    [macos] Όπως στο macOS ({ $name })
    [linux] Όπως στο σύστημα ({ $name })
   *[windows] Όπως στα Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Η εφαρμογή, τα παράθυρα εργασιών της, το μενού της Εξερεύνησης αρχείων και το παράθυρο προεπισκόπησης. Η γραμμή εντολών παραμένει στα Αγγλικά.
   *[other] Η εφαρμογή. Η γραμμή εντολών παραμένει στα Αγγλικά.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Μετάφραση από το Claude (AI).
settings-language-correct = Πρόταση διόρθωσης
settings-language-pseudo = Ψευδογλώσσα, για δοκιμές

settings-extracting = Εξαγωγή
settings-extract-overwrite = Υπάρχει ήδη ένα αρχείο
overwrite-ask = Ερώτηση
overwrite-always = Αντικατάστασή του
overwrite-newer = Αντικατάστασή του, αν το αντίγραφο της αρχειοθήκης είναι νεότερο
overwrite-rename = Διατήρηση και των δύο, με μετονομασία του νέου
overwrite-never = Διατήρηση του υπάρχοντος αρχείου
settings-links = Συνδέσεις
settings-links-hint = Όταν είναι απενεργοποιημένο, οι συμβολικές και οι σκληρές συνδέσεις μιας αρχειοθήκης παραλείπονται.
settings-links-check = Δημιουργία των συνδέσεων που περιέχει μια αρχειοθήκη
settings-motw = Σήμανση λήψης
settings-motw-hint = { $platform ->
    [macos] Το macOS ελέγχει μια εφαρμογή που φέρει σήμανση ότι λήφθηκε από το Internet πριν ανοίξει για πρώτη φορά.
   *[other] Τα Windows εμφανίζουν προειδοποίηση πριν ανοίξουν αρχεία που φέρουν σήμανση ότι λήφθηκαν από το Internet.
}
settings-motw-all = { $platform ->
    [macos] Διατήρησή της στα αρχεία που εξάγονται, όπως κάνει το Βοήθημα αρχειοθέτησης
   *[other] Διατήρησή της στα αρχεία που εξάγονται, όπως κάνει η Εξερεύνηση αρχείων
}
settings-motw-none = Χωρίς σήμανση
settings-names = Κωδικοποίηση ονομάτων
settings-names-hint = Για ονόματα που μια αρχειοθήκη αποθηκεύει ως byte: αρχειοθήκες zip χωρίς τη σημαία UTF-8 και αρχειοθήκες tar. Κάθε καρτέλα μπορεί να επιλέξει τη δική της.
settings-threads = Νήματα
settings-extract-threads-hint = Για zip και xz. Το 0 σημαίνει ένα ανά πυρήνα· το 1 χρησιμοποιεί ένα.

settings-editing = Επεξεργασία
settings-editing-description = Προσθήκη αρχείων σε μια αρχειοθήκη, από το παράθυρο προσθήκης ή με το beezip add.
settings-edit-overwrite = Υπάρχει ήδη μια καταχώρηση

settings-creating = Δημιουργία
settings-create-threads-hint = Το 0 σημαίνει ένα ανά πυρήνα.
settings-recovery = Δεδομένα αποκατάστασης
settings-recovery-hint = Για νέες αρχειοθήκες .bhive, από τη «Νέα αρχειοθήκη» και τη γραμμή εντολών: επιτρέπουν στην Επιδιόρθωση να ανακατασκευάσει τα κατεστραμμένα τμήματα byte προς byte.
settings-codec = Codec για μεμονωμένα αρχεία
settings-codec-hint = Τι χρησιμοποιεί το beezip compress όταν δεν ορίζεται codec.

settings-levels = Επίπεδα συμπίεσης
settings-levels-description = { $platform ->
    [windows] Το επίπεδο στο οποίο συμπιέζει το BeeZip όταν δεν επιλέγετε κάποιο, όπως από το μενού της Εξερεύνησης αρχείων ή τη γραμμή εντολών. Η «Νέα αρχειοθήκη» και η «Προσθήκη αρχείων» ξεκινούν επίσης από αυτό. Χαμηλότερο σημαίνει ταχύτερο· υψηλότερο σημαίνει μικρότερα αρχεία. Μέχρι να μετακινήσετε ένα ρυθμιστικό, κάθε μορφή διατηρεί τη δική της προεπιλογή.
   *[other] Το επίπεδο στο οποίο συμπιέζει το BeeZip όταν δεν επιλέγετε κάποιο, όπως από τη γραμμή εντολών. Η «Νέα αρχειοθήκη» και η «Προσθήκη αρχείων» ξεκινούν επίσης από αυτό. Χαμηλότερο σημαίνει ταχύτερο· υψηλότερο σημαίνει μικρότερα αρχεία. Μέχρι να μετακινήσετε ένα ρυθμιστικό, κάθε μορφή διατηρεί τη δική της προεπιλογή.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Για { $what }.
settings-levels-and = { $first }, καθώς και { $second }
settings-levels-files = αρχεία { $list }
settings-levels-streams = ροές { $name }
settings-levels-archives = αρχειοθήκες { $list }
settings-levels-default-of = Η προεπιλογή του { $name } είναι { $level }.
level-default = { $level } (προεπιλογή)
level-reset = Επαναφορά του { $name } στην προεπιλογή του
level-reset-all-title = Επαναφορά στις προεπιλογές
level-reset-title = Επαναφορά στην προεπιλογή, { $level }

settings-limits = Όρια
settings-limits-description = Ό,τι σταματά τις βόμβες zip και τις αρχειοθήκες που ξεφεύγουν από κάθε μέτρο. Ένα κενό πεδίο επαναφέρει το όριο στην προεπιλογή του.
settings-expansion = Επέκταση
settings-expansion-hint = Το μέγιστο που μπορεί να μεγαλώσει μια αρχειοθήκη: αποσυμπιεσμένο μέγεθος προς συμπιεσμένο μέγεθος.
settings-entries = Καταχωρήσεις
settings-entries-hint = Ο μέγιστος αριθμός καταχωρήσεων που μπορεί να περιέχει μια αρχειοθήκη.
settings-memory = Μνήμη αποκωδικοποιητή
settings-memory-hint = Σε MB, για κάθε αποκωδικοποιητή.
settings-total = Συνολικό μέγεθος
settings-total-hint = Το μέγιστο που μπορεί να αποσυμπιέσει μία εργασία, σε byte.
settings-unlimited = Χωρίς όριο

settings-job-windows = Παράθυρα εργασιών
settings-job-windows-description = Το μενού της Εξερεύνησης αρχείων ανοίγει ένα για κάθε κλικ: Εξαγωγή εδώ, Έλεγχος αρχειοθήκης, Προσθήκη σε…
settings-when-done = Όταν ολοκληρωθεί
settings-close-when-done = Κλείσιμο του παραθύρου μετά από επιτυχία χωρίς παραλείψεις ή μετονομασίες

settings-store = Microsoft Store
settings-store-description = Το Microsoft Store διατηρεί ενημερωμένο αυτό το αντίγραφο του BeeZip.
settings-store-local-cache = Αυτές οι ρυθμίσεις βρίσκονται στον φάκελο του πακέτου του Store, τον οποίο τα Windows διαγράφουν όταν καταργείται η εγκατάσταση του BeeZip.
settings-updates = Ενημερώσεις
settings-updates-description = Το BeeZip ζητά από το GitHub την πιο πρόσφατη έκδοσή του. Η λήψη και η εγκατάσταση μιας ενημέρωσης γίνονται μόνο όταν κάνετε κλικ σε αυτήν.
settings-look-for-updates = Αναζήτηση ενημερώσεων
settings-updates-check = Όταν ξεκινά το BeeZip, το πολύ μία φορά την ημέρα

settings-mcp = Διακομιστής MCP
settings-mcp-description = Για το beezip mcp, που χρησιμοποιούν οι βοηθοί AI. Οι επιλογές του --root και --read-only υπερισχύουν αυτών εδώ.
settings-mcp-roots = Επιτρέπεται εγγραφή σε
settings-mcp-roots-hint = Ένας φάκελος ανά γραμμή. Χωρίς κανέναν, οι βοηθοί μπορούν να διαβάζουν αρχειοθήκες, αλλά δεν γράφουν τίποτα.
settings-read-only = Μόνο για ανάγνωση
settings-read-only-check = Διάθεση μόνο των εντολών που δεν γράφουν

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Μενού της Εξερεύνησης αρχείων
explorer-description = Τα στοιχεία του BeeZip στο μενού περιβάλλοντος της Εξερεύνησης αρχείων και το παράθυρο προεπισκόπησής του, για τον λογαριασμό σας στα Windows.
explorer-menu = Μενού
explorer-checking = Έλεγχος…
explorer-only-windows = Το μενού της Εξερεύνησης αρχείων υπάρχει μόνο στα Windows.
explorer-check-failed = Δεν ήταν δυνατός ο έλεγχος του μενού: { $error }
explorer-installed-top = Εγκατεστημένο: στοιχεία στο κύριο επίπεδο
explorer-installed-submenu = Εγκατεστημένο: υπομενού «BeeZip»
explorer-installed-modern-dev = Εγκατεστημένο: μενού των Windows 11, ως πακέτο ανάπτυξης
explorer-installed-modern = Εγκατεστημένο: μενού των Windows 11
explorer-from-store = Παρέχεται από το πακέτο του Microsoft Store
explorer-not-installed = Δεν είναι εγκατεστημένο
explorer-other-store = Είναι εγκατεστημένο και το BeeZip από το Microsoft Store, οπότε η Εξερεύνηση αρχείων εμφανίζει δύο μενού BeeZip. Καταργήστε την εγκατάσταση του ενός από τα δύο.
explorer-other-installer = Το BeeZip από το πρόγραμμα εγκατάστασης ή ένα φορητό αντίγραφο έχει επίσης μενού, οπότε η Εξερεύνηση αρχείων εμφανίζει δύο μενού BeeZip. Καταργήστε την εγκατάσταση του ενός από τα δύο ή καταργήστε το μενού του από τις Ρυθμίσεις του.
explorer-install-question = Να προστεθεί το BeeZip στο μενού περιβάλλοντος της Εξερεύνησης αρχείων;
explorer-install = Εγκατάσταση
explorer-repair-question = Να καταχωρηθεί ξανά το μενού του BeeZip στην Εξερεύνηση αρχείων; Έτσι διορθώνεται ένα μενού που σταμάτησε να λειτουργεί.
explorer-repair = Επιδιόρθωση
explorer-remove-question = Να καταργηθεί το BeeZip από το μενού περιβάλλοντος της Εξερεύνησης αρχείων; Αυτές οι ρυθμίσεις διατηρούνται, για όταν το εγκαταστήσετε ξανά.
explorer-remove = Κατάργηση
explorer-cancel = Άκυρο
explorer-layout = Διάταξη
explorer-layout-modern-hint = Το μενού των ίδιων των Windows 11 εμφανίζει πάντα υπομενού.
explorer-layout-hint = Όταν είναι απενεργοποιημένο, κάθε στοιχείο βρίσκεται στο κύριο επίπεδο του μενού.
explorer-layout-check = Εμφάνιση των στοιχείων σε υπομενού «BeeZip»
explorer-items = Στοιχεία
explorer-items-hint = Τα στοιχεία για αρχειοθήκες εμφανίζονται μόνο σε αρχειοθήκες.
explorer-preview = Παράθυρο προεπισκόπησης
explorer-preview-store-hint = Το παράθυρο προεπισκόπησης της Εξερεύνησης αρχείων (Alt+P) εμφανίζει τα περιεχόμενα μιας αρχειοθήκης που επιλέγετε. Το πακέτο του Microsoft Store έχει πάντα την προεπισκόπησή του, οπότε, όταν αυτό είναι απενεργοποιημένο, το παράθυρο αναφέρει ότι οι προεπισκοπήσεις είναι απενεργοποιημένες.
explorer-preview-hint = Το παράθυρο προεπισκόπησης της Εξερεύνησης αρχείων (Alt+P) εμφανίζει τα περιεχόμενα μιας αρχειοθήκης που επιλέγετε, ακόμη και όταν αυτόν τον τύπο τον ανοίγει άλλη εφαρμογή.
explorer-preview-check = Εμφάνιση των περιεχομένων αρχειοθηκών στο παράθυρο προεπισκόπησης
explorer-preview-skipped = { $count ->
    [one] Ο τύπος { $types } διατηρεί την προεπισκόπησή του από άλλη εφαρμογή.
   *[other] Οι τύποι { $types } διατηρούν την προεπισκόπησή τους από άλλη εφαρμογή.
}
menu-item-open = Άνοιγμα με BeeZip
menu-item-open-folder = Άνοιγμα ως φάκελος
menu-item-extract-here = Εξαγωγή εδώ
menu-item-extract-folder = Εξαγωγή στο «a\»
menu-item-extract-to = Εξαγωγή σε…
menu-item-test = Έλεγχος αρχειοθήκης
menu-item-close-folder = Κλείσιμο (σε ανοιχτό φάκελο)
menu-item-add-zip = Προσθήκη στο «a.zip»
menu-item-add-bhive = Προσθήκη στο «a.bhive»
menu-item-add-7z = Προσθήκη στο «a.7z»
menu-item-add-tar-zst = Προσθήκη στο «a.tar.zst»
menu-item-compress-to = Συμπίεση σε…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Το άνοιγμα αυτής της αρχειοθήκης με τον κωδικό πρόσβασής της χρειάζεται { $need } GB μνήμης, περισσότερα από τα μισά από τα { $total } GB αυτού του υπολογιστή. Άλλα προγράμματα μπορεί να επιβραδυνθούν μέχρι να ολοκληρωθεί.
memory-question-ask = Να χρησιμοποιηθεί τόση μνήμη;
memory-use = Χρήση
memory-dont = Να μην ανοίξει
update-store = Το Microsoft Store διατηρεί ενημερωμένο αυτό το αντίγραφο του BeeZip.
update-not-built = Αυτή η δομή του BeeZip δεν αναζητά ενημερώσεις.
update-off = Η αναζήτηση ενημερώσεων είναι απενεργοποιημένη στις Ρυθμίσεις.
update-portable = Ένα φορητό αντίγραφο του BeeZip δεν εγκαθιστά ενημερώσεις: κάντε λήψη της νέας έκδοσης από τη λωρίδα ειδοποίησης.
update-none = Δεν υπάρχει ενημέρωση για εγκατάσταση: κάντε πρώτα έλεγχο για ενημερώσεις.
# { $error } is the updater's own message, in English.
update-download-failed = Δεν ήταν δυνατή η λήψη της ενημέρωσης στην έκδοση { $version }: { $error }
update-install-failed = Δεν ήταν δυνατή η εγκατάσταση της ενημέρωσης στην έκδοση { $version }: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } δευτ.
duration-minutes = { $m } λεπ.
duration-hours = { $h } ώρ. { $m } λεπ.

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Θέμα: { $theme }
# Beside the theme in use now.
palette-current = τρέχον

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Αυτόματα: UTF-8, αλλιώς η κωδικοσελίδα των Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, ΗΠΑ (437)
encoding-cp850 = DOS, Δυτική Ευρώπη (850)
encoding-cp852 = DOS, Κεντρική Ευρώπη (852)
encoding-cp866 = DOS, Κυριλλικά (866)
encoding-cp932 = Ιαπωνικά, Shift-JIS (932)
encoding-euc-jp = Ιαπωνικά, EUC-JP
encoding-cp936 = Απλοποιημένα Κινεζικά, GBK (936)
encoding-gb18030 = Απλοποιημένα Κινεζικά, GB18030
encoding-cp950 = Παραδοσιακά Κινεζικά, Big5 (950)
encoding-cp949 = Κορεατικά (949)
encoding-cp874 = Ταϊλανδικά (874)
encoding-cp1250 = Windows, Κεντρική Ευρώπη (1250)
encoding-cp1251 = Windows, Κυριλλικά (1251)
encoding-cp1252 = Windows, Δυτική Ευρώπη (1252)
encoding-cp1253 = Windows, Ελληνικά (1253)
encoding-cp1254 = Windows, Τουρκικά (1254)
encoding-cp1255 = Windows, Εβραϊκά (1255)
encoding-cp1256 = Windows, Αραβικά (1256)
encoding-cp1257 = Windows, Βαλτικές γλώσσες (1257)
encoding-cp1258 = Windows, Βιετναμικά (1258)
encoding-koi8-r = Κυριλλικά, KOI8-R
encoding-koi8-u = Κυριλλικά, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Κυριλλικά (ISO 8859-5)
encoding-iso-8859-7 = Ελληνικά (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Δεν είναι δυνατή η ανάγνωση του { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Εκτελείται { $count } εργασία. Να ακυρωθεί και να γίνει έξοδος;
   *[other] Εκτελούνται { $count } εργασίες. Να ακυρωθούν και να γίνει έξοδος;
}
close-guard-close-question = { $count ->
    [one] Εκτελείται { $count } εργασία. Να ακυρωθεί και να κλείσει το παράθυρο;
   *[other] Εκτελούνται { $count } εργασίες. Να ακυρωθούν και να κλείσει το παράθυρο;
}
close-guard-quit = Ακύρωση και έξοδος
close-guard-close = Ακύρωση και κλείσιμο
close-guard-keep-working = Συνέχιση εργασίας

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Ανάγνωση του { $name }
job-adding = Προσθήκη του { $name }
job-deleting = Διαγραφή του { $name }
job-exporting = Εξαγωγή του { $name }
job-making = Δημιουργία του { $name }

## Buttons many dialogs share.

dialog-done = Τέλος
dialog-cancel = Άκυρο
dialog-close = Κλείσιμο
dialog-browse = Αναζήτηση…
dialog-dismiss = Απόρριψη

## A tab's name encoding.

encoding-as-settings = Όπως στις ρυθμίσεις
encoding-hint = Για ονόματα που μια αρχειοθήκη αποθηκεύει ως byte: αρχειοθήκες zip χωρίς τη σημαία UTF-8 και αρχειοθήκες tar. Επιλέξτε άλλη, αν τα ονόματα δεν εμφανίζονται σωστά.
encoding-title = Κωδικοποίηση ονομάτων για το { $name }
encoding-read-as = Ανάγνωση των ονομάτων ως

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Όχι
recovery-amount-suggested = { $amount } (προτείνεται)
# { $run } is a size: "31.2 MiB".
recovery-mends = διορθώνουν έως { $places ->
    [one] { $places } κατεστραμμένο σημείο
   *[other] { $places } κατεστραμμένα σημεία
} ή { $run } συνεχόμενα
recovery-mends-each-part = διορθώνουν έως { $places ->
    [one] { $places } κατεστραμμένο σημείο
   *[other] { $places } κατεστραμμένα σημεία
} ή { $run } συνεχόμενα, σε καθένα από τα { $parts } τμήματα
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Η τελευταία επεξεργασία δεν καλύπτεται: { $size } γράφτηκαν από μια έκδοση του BeeZip χωρίς δεδομένα αποκατάστασης.
recovery-no-damage = Καμία ζημιά σε όσα καλύπτουν τα δεδομένα αποκατάστασης.
recovery-damaged-own = Ζημιά σε { $count ->
    [one] { $count } σημείο
   *[other] { $count } σημεία
} των ίδιων των δεδομένων αποκατάστασης
recovery-damaged = Ζημιά σε { $count ->
    [one] { $count } σημείο
   *[other] { $count } σημεία
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }· τα δεδομένα αποκατάστασης μπορούν να τη διορθώσουν.
recovery-damage-too-much = { $where }: περισσότερη από όση διορθώνουν τα δεδομένα αποκατάστασης (έως { $places ->
    [one] { $places } σημείο
   *[other] { $places } σημεία
} ή { $run } συνεχόμενα).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } μπλοκ
   *[other] { $count } μπλοκ
} των ίδιων των δεδομένων αποκατάστασης
repair-places = { $count ->
    [one] { $count } κατεστραμμένο σημείο
   *[other] { $count } κατεστραμμένα σημεία
} ({ $size })
repair-places-and-own = { $places } και { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Διορθώθηκε το { $name } στο ίδιο αρχείο (ανακατασκευή: { $rebuilt })
repair-mended-into = Διορθώθηκε το { $name } με εγγραφή στο { $out } (ανακατασκευή: { $rebuilt })
repair-couldnt-mend = Δεν ήταν δυνατή η διόρθωση του { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } τμήμα με περισσότερη ζημιά από όση διορθώνουν τα δεδομένα αποκατάστασής του έμεινε ως είχε
   *[other] { $count } τμήματα με περισσότερη ζημιά από όση διορθώνουν τα δεδομένα αποκατάστασής τους έμειναν ως είχαν
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Επαναφορά του { $name } στην έκδοση { $version }· { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = επαναφορά του { $name } στην έκδοση { $version }· { $before } → { $after }
repair-join = { $first }· { $second }
repair-not-needed-checked = Το { $name } δεν χρειάστηκε επιδιόρθωση: τα δεδομένα αποκατάστασής του δεν βρίσκουν ζημιά
repair-not-needed = Το { $name } δεν χρειάστηκε επιδιόρθωση

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Κωδικός πρόσβασης
slot-recovery-key = Κλειδί αποκατάστασης
slot-public-key = Δημόσιο κλειδί
slot-post-quantum-key = Μετακβαντικό δημόσιο κλειδί
slot-rsa-certificate = Πιστοποιητικό RSA
slot-ec-p256 = Πιστοποιητικό EC ή Αυτός ο υπολογιστής (P-256)
slot-ec-p384 = Πιστοποιητικό EC (P-384)
slot-security-key = Κλειδί ασφαλείας ή Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Αυτός ο υπολογιστής
way-security-key = Κλειδί ασφαλείας
way-ec-p256 = Πιστοποιητικό EC (P-256)

recipient-empty = Επικολλήστε ένα δημόσιο κλειδί ή πληκτρολογήστε το όνομα μιας επαφής.
recipient-private-key = Αυτό είναι ιδιωτικό κλειδί: όποιος το έχει μπορεί να ανοίξει ό,τι ανοίγει. Επικολλήστε αντί γι' αυτό το δημόσιο κλειδί (age1…).
recipient-signing-key = Αυτό είναι κλειδί υπογραφής (bzsig1…): ελέγχει υπογραφές και οι αρχειοθήκες δεν μπορούν να κρυπτογραφηθούν για αυτό.
recipient-unknown = Δεν είναι δημόσιο κλειδί (age1… ή age1pq1…) ούτε όνομα επαφής.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (δικό σας)

protection-only-here-this-pc = Ο τρόπος «Αυτός ο υπολογιστής» την ανοίγει μόνο σε αυτόν τον υπολογιστή. Προσθέστε επίσης κωδικό πρόσβασης, κλειδί αποκατάστασης, κλειδί ασφαλείας ή το κλειδί κάποιου άλλου, ώστε να μπορεί να ανοίξει και αλλού.
protection-only-here-hello = Το Windows Hello την ανοίγει μόνο σε αυτόν τον υπολογιστή. Προσθέστε επίσης κωδικό πρόσβασης, κλειδί αποκατάστασης, κλειδί ασφαλείας ή το κλειδί κάποιου άλλου, ώστε να μπορεί να ανοίξει και αλλού.
protection-only-here-both = Ο τρόπος «Αυτός ο υπολογιστής» και το Windows Hello την ανοίγουν μόνο σε αυτόν τον υπολογιστή. Προσθέστε επίσης κωδικό πρόσβασης, κλειδί αποκατάστασης, κλειδί ασφαλείας ή το κλειδί κάποιου άλλου, ώστε να μπορεί να ανοίξει και αλλού.
protection-others-could-forge = Όποιος μπορεί να την ανοίξει θα μπορούσε επίσης να δημιουργήσει μια αρχειοθήκη που ανοίγει με τον κωδικό πρόσβασής σας.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Ανθεκτική σε κβαντικούς υπολογιστές: κάθε τρόπος πρόσβασης είναι μετακβαντικός.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Δεν είναι ανθεκτική σε κβαντικούς υπολογιστές: ο τρόπος πρόσβασης { $names } χρησιμοποιεί κλασικά κλειδιά.
   *[other] Δεν είναι ανθεκτική σε κβαντικούς υπολογιστές: οι τρόποι πρόσβασης { $names } χρησιμοποιούν κλασικά κλειδιά.
}

recovery-key-length = Ένα κλειδί αποκατάστασης έχει 48 ψηφία· αυτό έχει { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Η ομάδα { $group } ({ $digits }) έχει ένα λάθος πληκτρολόγησης.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Περίπου { $bits } bit: πολύ αδύναμος, μαντεύεται σε λίγες στιγμές.
strength-weak = Περίπου { $bits } bit: αδύναμος. Τέσσερις ή περισσότερες τυχαίες λέξεις είναι ασφαλέστερες.
strength-good = Περίπου { $bits } bit: καλός.
strength-strong = Περίπου { $bits } bit: ισχυρός.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Έλεγχος του Windows Projected File System
folders-turning-on-projfs = Ενεργοποίηση του Windows Projected File System
folders-extracting-into = Εξαγωγή του { $name } σε φάκελο
folders-opening-as = Άνοιγμα του { $name } ως φάκελος
folders-opening = Άνοιγμα του { $name }
folders-closing = Κλείσιμο του { $name }
folders-pick-title = Άνοιγμα ως φάκελος
folders-left-out-links = { $count ->
    [one] { $count } σύνδεση
   *[other] { $count } συνδέσεις
}
folders-left-out-names = { $count ->
    [one] { $count } όνομα που δεν δέχονται τα Windows
   *[other] { $count } ονόματα που δεν δέχονται τα Windows
}
folders-left-out-unsafe = { $count ->
    [one] { $count } μη ασφαλής διαδρομή
   *[other] { $count } μη ασφαλείς διαδρομές
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Δεν εμφανίζεται: { $list }
   *[other] Δεν εμφανίζονται: { $list }
}
folders-open-already = Ήταν ήδη ανοιχτό, στο { $path }
folders-opened-copy = Ένα αντίγραφο, που εξήχθη στο { $path }· το «Κλείσιμο» το διαγράφει
folders-opened-in = Στο { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Το { $name } είναι ανοιχτό ως αντίγραφο
folders-open-as-folder = Το { $name } είναι ανοιχτό ως φάκελος
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] το αρχείο που προσθέσατε
        [changed] το αρχείο που αλλάξατε
       *[both] το αρχείο που προσθέσατε ή αλλάξατε
    }
   *[other] { $whose ->
        [added] τα { $count } αρχεία που προσθέσατε
        [changed] τα { $count } αρχεία που αλλάξατε
       *[both] τα { $count } αρχεία που προσθέσατε ή αλλάξατε
    }
}
# { $subject } is the phrase above.
folders-added-put = Το BeeZip τοποθέτησε { $subject } στο { $archive }
folders-added-moved = Το BeeZip μετακίνησε { $subject } στο { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Το BeeZip μετακίνησε { $subject } στο { $folder } αντί για το { $archive }: { $why }
folders-added-deleted = Το BeeZip διέγραψε { $subject }
folders-closed = Το { $name } έκλεισε
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Το { $name } έκλεισε. { $line }
folders-closed-unchanged = Το { $name } έκλεισε, αλλά η αρχειοθήκη δεν άλλαξε
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Αυτός ο φάκελος περιέχει { $count } αρχείο που προσθέσατε. Το κλείσιμο διαγράφει τον φάκελο.
        [changed] Αυτός ο φάκελος περιέχει { $count } αρχείο που αλλάξατε. Το κλείσιμο διαγράφει τον φάκελο.
       *[both] Αυτός ο φάκελος περιέχει { $count } αρχείο που προσθέσατε ή αλλάξατε. Το κλείσιμο διαγράφει τον φάκελο.
    }
   *[other] { $whose ->
        [added] Αυτός ο φάκελος περιέχει { $count } αρχεία που προσθέσατε. Το κλείσιμο διαγράφει τον φάκελο.
        [changed] Αυτός ο φάκελος περιέχει { $count } αρχεία που αλλάξατε. Το κλείσιμο διαγράφει τον φάκελο.
       *[both] Αυτός ο φάκελος περιέχει { $count } αρχεία που προσθέσατε ή αλλάξατε. Το κλείσιμο διαγράφει τον φάκελο.
    }
}
folders-item-changed = { $name } (άλλαξε)
folders-item-gone = { $name } (δεν υπάρχει πια)
folders-close-title = Κλείσιμο φακέλου
folders-none-open = Καμία αρχειοθήκη δεν είναι ανοιχτή ως φάκελος.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Το { $name } είχε μείνει ανοιχτό όταν το BeeZip ή τα Windows σταμάτησαν την τελευταία φορά και τώρα έκλεισε. Τα αρχεία που προσθέσατε ή αλλάξατε βρίσκονται σε: { $where }.
folders-cleaned-several = { $count } φάκελοι είχαν μείνει ανοιχτοί όταν το BeeZip ή τα Windows σταμάτησαν την τελευταία φορά και τώρα έκλεισαν. Τα αρχεία που προσθέσατε ή αλλάξατε βρίσκονται σε: { $where }.
folders-cleaned-one = Ένας φάκελος είχε μείνει ανοιχτός όταν το BeeZip ή τα Windows σταμάτησαν την τελευταία φορά και τώρα έκλεισε. Τα αρχεία που προσθέσατε ή αλλάξατε βρίσκονται σε: { $where }.
folders-kept-title = Τα αρχεία που προσθέσατε ή αλλάξατε διατηρήθηκαν

job-extracting = Εξαγωγή του { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Εξαγωγή του { $what } από το { $name }
job-extracting-items-from = { $count ->
    [one] Εξαγωγή { $count } στοιχείου από το { $name }
   *[other] Εξαγωγή { $count } στοιχείων από το { $name }
}
job-measuring = Μέτρηση του { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Μεταφορά έξω από την αρχειοθήκη
drag-changed-since-signed = Άλλαξε μετά την υπογραφή της, οπότε τα αρχεία της δεν μεταφέρονται έξω: αν τα θέλετε ακόμη, κάντε εξαγωγή τους από εδώ.
drag-too-big = Αυτό είναι { $size }, περισσότερο από τα { $cap } που δέχεται μια μεταφορά: η Εξερεύνηση αρχείων θα σταματούσε να αποκρίνεται μέχρι να εξαχθούν όλα. Κάντε καλύτερα εξαγωγή από εδώ.

## Unlocking an encrypted archive.

unlock-kept = Το BeeZip διατηρεί αυτήν την αρχειοθήκη ξεκλείδωτη μέχρι να κλείσετε την καρτέλα της και δεν αποθηκεύει ποτέ ό,τι πληκτρολογείτε.

job-opening = Άνοιγμα του { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Ενημέρωση του { $what } στο { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Κλειδί υπογραφής BeeZip (ML-DSA-65 και Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = ένας αλγόριθμος που δεν γνωρίζει το BeeZip
# Whom a signature is from, inside the lines below.
signer-you = { $name } (εσείς)
signer-expired = { $name }, του οποίου το πιστοποιητικό έχει λήξει
signer-revoked = { $name }, του οποίου το πιστοποιητικό ανακλήθηκε
signer-unknown = άγνωστος υπογράφων
signer-own-key = { $name } (το κλειδί υπογραφής σας)
signer-certificate = { $subject } (πιστοποιητικό)
signatures-changed = Άλλαξε μετά την υπογραφή
signatures-unchecked = { $count ->
    [one] Υπογεγραμμένη, αλλά δεν ήταν δυνατός ο έλεγχος της υπογραφής
   *[other] Υπογεγραμμένη, αλλά δεν ήταν δυνατός ο έλεγχος των υπογραφών
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Υπογράφηκε από: { $signers }
signatures-signed-by-unchecked = Υπογράφηκε από: { $signers }· για { $count } ακόμη δεν ήταν δυνατός ο έλεγχος
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Αφαιρείται επίσης η υπογραφή της. Στη συνέχεια, το BeeZip προτείνει να την υπογράψετε ξανά με το κλειδί σας { $keys }.
   *[other] Αφαιρούνται επίσης οι { $count } υπογραφές της. Στη συνέχεια, το BeeZip προτείνει να την υπογράψετε ξανά με το κλειδί σας { $keys }.
}
signatures-dropped = { $count ->
    [one] Αφαιρείται επίσης η υπογραφή της: μόνο ο υπογράφων της μπορεί να την υπογράψει ξανά.
   *[other] Αφαιρούνται επίσης οι { $count } υπογραφές της: μόνο οι υπογράφοντές της μπορούν να την υπογράψουν ξανά.
}

keys-reading = Ανάγνωση των κλειδιών σας
certificates-reading = Ανάγνωση των πιστοποιητικών σας
certificate-expired-warning = το πιστοποιητικό του έχει λήξει, κάτι που δεν το εμποδίζει να ανοίξει την αρχειοθήκη
certificate-untrusted-warning = το σύστημα δεν εμπιστεύεται το πιστοποιητικό του, κάτι που δεν το εμποδίζει να ανοίξει την αρχειοθήκη

## Changing an archive.

edit-earlier-version = Μια παλαιότερη έκδοση είναι μόνο για ανάγνωση.
edit-reading = Ανάγνωση της αρχειοθήκης…
delete-question-one = Διαγραφή του { $name } από το { $archive };
delete-question = { $count ->
    [one] Διαγραφή { $count } στοιχείου από το { $archive };
   *[other] Διαγραφή { $count } στοιχείων από το { $archive };
}
rename-empty = Ένα όνομα δεν μπορεί να είναι κενό.
rename-separator = Ένα όνομα δεν μπορεί να περιέχει / ή \.
rename-dots = Ένα όνομα δεν μπορεί να είναι «{ $name }».

## The Open dialog's file types.

filter-archives = Αρχειοθήκες
filter-all-files = Όλα τα αρχεία

## The main window.

app-not-archive = Το { $name } δεν είναι αρχειοθήκη
app-not-archive-pack = Το BeeZip μπορεί να το συμπιέσει σε μια νέα: αποθέστε το στο παράθυρο.
app-open-title = Άνοιγμα αρχειοθήκης
app-opening = Άνοιγμα
app-update-title = Ενημέρωση από φάκελο
app-recovery-data-title = Προσθήκη δεδομένων αποκατάστασης
app-recovery-data-not-now = Δεν είναι δυνατή η προσθήκη δεδομένων αποκατάστασης στο { $name } αυτήν τη στιγμή.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Μόνο μια αρχειοθήκη .bhive έχει δεδομένα αποκατάστασης· το { $name } είναι { $format }.
app-still-reading = Η ανάγνωση του { $name } συνεχίζεται.
app-protection-title = Ποιος μπορεί να την ανοίξει
app-protection-earlier = Το { $name } είναι παλαιότερη έκδοση: αλλάξτε ποιος μπορεί να ανοίξει την αρχειοθήκη από τη δική της καρτέλα.
app-protection-not-encrypted = Το { $name } δεν είναι κρυπτογραφημένη αρχειοθήκη .bhive: δεν έχει τρόπους πρόσβασης για αλλαγή.
app-sign-title = Υπογραφή
app-sign-not-now = Δεν είναι δυνατή η υπογραφή του { $name } αυτήν τη στιγμή.
app-sign-only-bhive = Μόνο μια αρχειοθήκη .bhive μπορεί να υπογραφεί· το { $name } είναι { $format }.
app-drop-cant-edit = Δεν είναι δυνατή η επεξεργασία του { $name }: αποθέστε για να συμπιέσετε τα αρχεία σε νέα αρχειοθήκη
app-drop-add = Αποθέστε για προσθήκη στο { $name }
app-drop-open = Αποθέστε μια αρχειοθήκη για να την ανοίξετε ή αρχεία για να τα συμπιέσετε

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Άνοιγμα αρχειοθήκης…
palette-open-as-folder = Άνοιγμα αρχειοθήκης ως φάκελος…
palette-new = Νέα αρχειοθήκη…
palette-extract = Εξαγωγή του { $name }…
palette-test = Έλεγχος του { $name }
palette-open-folder = Άνοιγμα του { $name } ως φάκελος
palette-add-files = Προσθήκη αρχείων στο { $name }…
palette-add-folder = Προσθήκη φακέλου στο { $name }…
palette-update = Ενημέρωση του { $name } από φάκελο…
palette-rename = Μετονομασία στο { $name }
palette-delete = Διαγραφή των επιλεγμένων από το { $name }
palette-convert = Μετατροπή του { $name }…
palette-info = Πληροφορίες για το { $name }
palette-encoding = Κωδικοποίηση ονομάτων για το { $name }…
palette-protection = Ποιος μπορεί να ανοίξει το { $name }…
palette-sign = Υπογραφή του { $name }…
palette-recovery-data = Προσθήκη δεδομένων αποκατάστασης στο { $name }…
palette-repair = Επιδιόρθωση του { $name }…
palette-close = Κλείσιμο του { $name }
palette-bench = Μέτρηση επιδόσεων των codec…
palette-settings = Ρυθμίσεις…
palette-about = Πληροφορίες για το BeeZip

job-testing = Έλεγχος του { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Προσθήκη αρχείων στο { $name }
browser-pick-folder-title = Προσθήκη φακέλου στο { $name }
browser-test-damaged = Η αρχειοθήκη { $name } είναι κατεστραμμένη
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Όλες οι καταχωρήσεις διαβάζονται ακόμη.
browser-test-ok = Η αρχειοθήκη { $name } είναι εντάξει
browser-test-checked = { $count ->
    [one] Ελέγχθηκε { $count } καταχώρηση, { $size }.
   *[other] Ελέγχθηκαν { $count } καταχωρήσεις, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Διαδρομή
browser-up = Ένα επίπεδο επάνω
browser-up-title = Ένα επίπεδο επάνω (Backspace)
browser-listing-cancelled = Η εμφάνιση της λίστας ακυρώθηκε.
browser-couldnt-open = Δεν ήταν δυνατό το άνοιγμα του { $name }
browser-list-again = Εμφάνιση λίστας ξανά
browser-open-left = Άνοιγμα ό,τι απέμεινε
browser-open-left-hint = Το τέλος αυτής της αρχειοθήκης λείπει. Το BeeZip μπορεί ακόμη να εμφανίσει και να εξαγάγει τα αρχεία που υπάρχουν.
browser-opening = Άνοιγμα του { $name }…
browser-extract-title = Εξαγωγή (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Εξαγωγή { $count } στοιχείου
   *[other] Εξαγωγή { $count } στοιχείων
}
browser-extract-all = Εξαγωγή όλων
browser-test-title = Έλεγχος της ακεραιότητας της αρχειοθήκης
browser-test = Έλεγχος
browser-open-folder = Άνοιγμα ως φάκελος
browser-open-folder-title = Άνοιγμα ως φάκελος: η Εξερεύνηση αρχείων εμφανίζει τα αρχεία της αρχειοθήκης και οποιοδήποτε πρόγραμμα μπορεί να τα ανοίξει
browser-info = Πληροφορίες αρχειοθήκης
browser-add-files = Προσθήκη αρχείων…
browser-add-folder = Προσθήκη φακέλου…
browser-update = Ενημέρωση από φάκελο…
browser-rename = Μετονομασία
browser-rename-title = Μετονομασία (F2)
browser-delete = Διαγραφή
browser-delete-title = Διαγραφή (Del)
browser-convert = Μετατροπή…
browser-convert-title = Μετατροπή σε άλλη μορφή…
browser-sign = Υπογραφή…
browser-sign-title = Υπογραφή ή αφαίρεση υπογραφών…
browser-resize-tree = Αλλαγή μεγέθους του δέντρου φακέλων
browser-resize-preview = Αλλαγή μεγέθους της προεπισκόπησης
browser-items = { $count ->
    [one] { $count } στοιχείο
   *[other] { $count } στοιχεία
}
browser-selected = Επιλεγμένα: { $count }
browser-version-of = Έκδοση { $version } από { $versions }, μόνο για ανάγνωση
browser-version = Έκδοση { $version }, μόνο για ανάγνωση
browser-cut-short = Η τελευταία επεξεργασία διακόπηκε
browser-missing-volumes = Δεν υπάρχουν όλοι οι τόμοι
browser-short-volumes = Δεν είναι όλοι οι τόμοι πλήρεις
browser-incomplete = Ελλιπής: εμφανίζεται ό,τι απέμεινε
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Δεν είναι δυνατή η επεξεργασία: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } σε { $packed }{ $encrypted ->
    [yes] , κρυπτογραφημένη
   *[no] { "" }
}{ $solid ->
    [yes] , συμπαγής
   *[no] { "" }
}

job-listing = Εμφάνιση περιεχομένων του { $name }
job-compacting = Συμπύκνωση του { $name }
job-repairing = Επιδιόρθωση του { $name }
job-reading-versions = Ανάγνωση των εκδόσεων του { $name }

## An archive's info.

info-reading = Ανάγνωση…
info-format = Μορφή
info-version = Έκδοση
# After the version: "3 of 5, read-only".
info-read-only = , μόνο για ανάγνωση
info-levels = Επίπεδα
info-entries = Καταχωρήσεις
info-entries-value = { $entries }: { $files ->
    [one] { $files } αρχείο
   *[other] { $files } αρχεία
}, { $dirs ->
    [one] { $dirs } φάκελος
   *[other] { $dirs } φάκελοι
}, { $links ->
    [one] { $links } σύνδεση
   *[other] { $links } συνδέσεις
}
info-size = Μέγεθος
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } σε { $packed } ({ $ratio })
info-methods = Μέθοδοι
info-encryption = Κρυπτογράφηση
# { $names } is yes when the names are encrypted too.
info-encryption-none = Καμία
info-encryption-some = Ορισμένες καταχωρήσεις{ $names ->
    [yes] , μαζί με τα ονόματα
   *[no] { "" }
}
info-encryption-all = Όλες οι καταχωρήσεις{ $names ->
    [yes] , μαζί με τα ονόματα
   *[no] { "" }
}
info-solid = Συμπαγής
info-solid-blocks = { $solid ->
    [yes] Ναι
   *[no] Όχι
} ({ $count ->
    [one] { $count } μπλοκ
   *[other] { $count } μπλοκ
})
info-yes = Ναι
info-no = Όχι
info-sfx = Αυτοεξαγόμενη
info-volumes = Τόμοι
info-missing-volumes = Τόμοι που λείπουν
info-missing-volumes-hint = Τα αρχεία που έχουν έστω και λίγα byte σε αυτούς δεν μπορούν να εξαχθούν. Τα υπόλοιπα μπορούν.
info-short-volumes = Τόμοι που κόπηκαν
info-short-volumes-hint = Τα αρχεία που έχουν έστω και λίγα byte μετά το τέλος αυτών των τόμων δεν μπορούν να εξαχθούν. Τα υπόλοιπα μπορούν.
info-locked = Κλειδωμένη
info-locked-value = Ναι, έναντι αλλαγών
info-recovery-record = Εγγραφή αποκατάστασης
info-comment = Σχόλιο
info-note = Σημείωση

## A .bhive's versions, in its info.

versions-of = { $version } από { $versions }
versions-repair-question = Επιδιόρθωση του { $name };
versions-repair-body = Μια επεξεργασία της διακόπηκε. Το BeeZip την επαναφέρει στην έκδοση { $version }, την τελευταία πλήρη, όπως ήταν πριν από εκείνη την επεξεργασία. Ό,τι έγραψε η επεξεργασία χάνεται.
versions-repair-body-size = Μια επεξεργασία της διακόπηκε. Το BeeZip την επαναφέρει στην έκδοση { $version }, την τελευταία πλήρη, όπως ήταν πριν από εκείνη την επεξεργασία. Ό,τι έγραψε η επεξεργασία ({ $size }) χάνεται.
versions-repair = Επιδιόρθωση
versions-repair-button = Επιδιόρθωση…
versions-cut-short = Μια επεξεργασία του { $name } διακόπηκε.
versions-cut-short-shown = Το BeeZip εμφανίζει την έκδοση { $version }, την τελευταία πλήρη. Τα { $size } που άφησε η επεξεργασία μετά από αυτήν μπορούν να αποκοπούν.
versions-cut-short-shown-earlier = Το BeeZip εμφανίζει την έκδοση { $version }, την τελευταία πλήρη. Τα { $size } που άφησε η επεξεργασία μετά από αυτήν μπορούν να αποκοπούν. Για να την επιδιορθώσετε, ανοίξτε την καρτέλα της ίδιας της αρχειοθήκης.
versions-title = Εκδόσεις
versions-description = Κάθε επεξεργασία προσθέτει δεδομένα στο αρχείο και διατηρεί την προηγούμενη έκδοση, η οποία μπορεί να ανοίξει μόνο για ανάγνωση μέχρι να συμπυκνωθεί η αρχειοθήκη.
versions-written = Γράφτηκε
versions-signed = Υπογραφή
versions-open = Άνοιγμα
versions-current = (τρέχουσα)
versions-not-recorded = Δεν καταγράφηκε
versions-shown-here = Εμφανίζεται εδώ
versions-open-current = Άνοιγμα της τρέχουσας έκδοσης
versions-open-version = Άνοιγμα της έκδοσης { $version }
versions-open-version-title = Άνοιγμα της έκδοσης { $version }, μόνο για ανάγνωση, σε καρτέλα
versions-earlier-use = Χώρος παλαιότερων εκδόσεων
versions-compact = Συμπύκνωση…
compact-title = Συμπύκνωση του { $name };
compact-description = Το BeeZip την ξαναγράφει χωρίς ό,τι χρησιμοποιούν μόνο οι παλαιότερες εκδόσεις της. Οι εκδόσεις που δεν διατηρεί δεν μπορούν να ανοίξουν στη συνέχεια.
compact-description-size = Το BeeZip την ξαναγράφει χωρίς ό,τι χρησιμοποιούν μόνο οι παλαιότερες εκδόσεις της ({ $size }, αν δεν διατηρήσει καμία). Οι εκδόσεις που δεν διατηρεί δεν μπορούν να ανοίξουν στη συνέχεια.
compact = Συμπύκνωση
compact-keep = Παλαιότερες εκδόσεις προς διατήρηση
compact-keep-none = Παραμένει μόνο η τρέχουσα έκδοση.
compact-keep-some = { $count ->
    [one] Παραμένει η τρέχουσα έκδοση, μαζί με την προηγούμενη.
   *[other] Παραμένει η τρέχουσα έκδοση, μαζί με τις { $count } προηγούμενες.
}
compact-recovery-own = Διατήρηση των δικών της: { $amount }
compact-recovery-none = Χωρίς, όπως τώρα
compact-recovery-off = Όχι: παράλειψή τους
compact-recovery-off-hint = Η συμπυκνωμένη αρχειοθήκη δεν έχει δεδομένα αποκατάστασης.
compact-recovery-own-hint = Ένα μπλοκ για ολόκληρη τη συμπυκνωμένη αρχειοθήκη, στο ποσοστό τους.

## The tab strip.

tabs-label = Ανοιχτές αρχειοθήκες
tabs-open = Άνοιγμα
tabs-open-title = Άνοιγμα αρχειοθήκης (Ctrl+O)
tabs-new = Νέα αρχειοθήκη
tabs-new-title = Νέα αρχειοθήκη (Ctrl+N)
tabs-commands = Εντολές
tabs-commands-title = Όλες οι εντολές (Ctrl+K)

## The entry list's columns.

column-name = Όνομα
column-size = Μέγεθος
column-packed = Συμπιεσμένο
column-modified = Τροποποίηση
column-method = Μέθοδος
column-crc = CRC
column-encrypted = Κρυπτογράφηση
column-name-sort = Ταξινόμηση κατά όνομα
column-size-sort = Ταξινόμηση κατά μέγεθος
column-packed-sort = Ταξινόμηση κατά συμπιεσμένο μέγεθος
column-modified-sort = Ταξινόμηση κατά ημερομηνία τροποποίησης
column-method-sort = Ταξινόμηση κατά μέθοδο
column-crc-sort = Ταξινόμηση κατά CRC
column-encrypted-sort = Ταξινόμηση κατά κρυπτογράφηση
# { $share } is a percentage: "36%".
entries-packed-share = { $share } του μεγέθους του
entries-loading = Φόρτωση

## The folder tree.

tree-label = Φάκελοι
tree-open = Ανάπτυξη του { $name }
tree-close = Σύμπτυξη του { $name }
tree-failed = Δεν ήταν δυνατή η εμφάνιση των περιεχομένων αυτού του φακέλου.

job-planning = Προετοιμασία για το { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Όπως στις ρυθμίσεις: { $value }

## The extract dialog.

extract-title = Εξαγωγή του { $name }
extract = Εξαγωγή
extract-to-title = Εξαγωγή σε
extract-show-plan = Εμφάνιση σχεδίου
extract-changed-since-signed = Το { $name } άλλαξε μετά την υπογραφή του: ό,τι εξαγάγετε μπορεί να μην είναι αυτό που δημιούργησε ο υπογράφων.
extract-anyway = Εξαγωγή παρ' όλα αυτά
extract-destination = Προορισμός
extract-smart = Σε φάκελο με το όνομα της αρχειοθήκης, αν περιέχει περισσότερα από ένα στοιχεία
extract-all-entries = Όλες οι καταχωρήσεις
extract-selected-none = Επιλεγμένες καταχωρήσεις (καμία επιλεγμένη)
extract-selected = Επιλεγμένες καταχωρήσεις ({ $count })
extract-existing = Υπάρχοντα αρχεία
extract-overwrite-ask = Ερώτηση κάθε φορά
extract-overwrite-always = Αντικατάσταση
extract-overwrite-newer = Αντικατάσταση, αν το αντίγραφο της αρχειοθήκης είναι νεότερο
extract-overwrite-rename = Διατήρηση και των δύο (μετονομασία του νέου)
extract-overwrite-never = Παράλειψη
extract-password-hint = Μόνο για κρυπτογραφημένες καταχωρήσεις.
extract-strip = Αφαίρεση φακέλων
extract-strip-hint = Αφαιρεί τόσους αρχικούς φακέλους από κάθε διαδρομή.
extract-links = Δημιουργία συμβολικών συνδέσεων που παραμένουν μέσα στον προορισμό
extract-plan-empty = Δεν θα εξαγόταν τίποτα.
extract-plan = { $count ->
    [one] Θα γραφόταν { $count } καταχώρηση:
   *[other] Θα γράφονταν { $count } καταχωρήσεις:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (παραλείπεται: { $why })

job-converting = Μετατροπή του { $name } σε { $output }
job-creating = Δημιουργία του { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Καμία
level-name-fast = Γρήγορη
level-name-balanced = Ισορροπημένη
level-name-high = Υψηλή
level-name-max = Μέγιστη
level-note-none = Χωρίς συμπίεση
level-note-fast = zstd 3: η ταχύτερη
level-note-balanced = zstd 6: γρήγορη, με μικρά αρχεία
level-note-high = LZMA2: μικρότερα αρχεία, πολύ πιο αργή
level-note-max = LZMA2: τα μικρότερα αρχεία, η πιο αργή
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min }: ταχύτερο, { $max }: μικρότερο
# { $value } is a level, or a level's name.
create-default = Προεπιλογή: { $value }.
create-default-configured = Προεπιλογή: { $value }, από τις ρυθμίσεις.
create-recovery-hint = Επιτρέπουν στην Επιδιόρθωση να ανακατασκευάσει τα κατεστραμμένα τμήματα της αρχειοθήκης byte προς byte.
create-recovery-hint-off = Επιτρέπουν στην Επιδιόρθωση να ανακατασκευάσει τα κατεστραμμένα τμήματα της αρχειοθήκης byte προς byte. Προεπιλογή: όχι.
create-recovery-hint-configured = Επιτρέπουν στην Επιδιόρθωση να ανακατασκευάσει τα κατεστραμμένα τμήματα της αρχειοθήκης byte προς byte. Προεπιλογή: { $amount }, από τις ρυθμίσεις.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (έκδοση { $version })
convert-keep-ways = Διατήρηση των τρόπων πρόσβασης
convert-keep-ways-count = { $count ->
    [one] Διατήρηση του { $count } τρόπου πρόσβασής της
   *[other] Διατήρηση των { $count } τρόπων πρόσβασής της
}
create-no-inputs = Προσθέστε αρχεία ή φακέλους για συμπίεση.
create-no-output = Επιλέξτε πού θα αποθηκευτεί.
convert-drops-encryption-password = Το { $name } είναι κρυπτογραφημένο: ορίστε κωδικό πρόσβασης για τη νέα αρχειοθήκη ή γράψτε τις καταχωρήσεις του χωρίς κωδικό.
convert-drops-encryption-way = Το { $name } είναι κρυπτογραφημένο: ορίστε έναν τρόπο πρόσβασης για τη νέα αρχειοθήκη ή γράψτε τις καταχωρήσεις του χωρίς κρυπτογράφηση.
convert-drops-encryption-format = Το { $name } είναι κρυπτογραφημένο και η μορφή { $format } δεν υποστηρίζει κρυπτογράφηση: γράψτε τις καταχωρήσεις του χωρίς κωδικό πρόσβασης ή επιλέξτε άλλη μορφή.
create-weaker-zip = Η κρυπτογράφηση του zip αφήνει αναγνώσιμα τα ονόματα, τα μεγέθη και τις ημερομηνίες και οι κωδικοί πρόσβασής του μαντεύονται γρήγορα. Μια αρχειοθήκη .bhive κρύβει τα πάντα και κάνει αργή κάθε προσπάθεια μαντέματος.
create-weaker-7z = Η κρυπτογράφηση του 7z δεν εντοπίζει αλλαγμένα byte και οι κωδικοί πρόσβασής του μαντεύονται πιο γρήγορα. Μια αρχειοθήκη .bhive κρύβει τα πάντα και κάνει αργή κάθε προσπάθεια μαντέματος.
create-use-bhive = Χρήση .bhive
inputs-add-files-title = Προσθήκη αρχείων
inputs-add-folders-title = Προσθήκη φακέλων
inputs-label = Αρχεία και φάκελοι
inputs-list = Στοιχεία εισόδου
inputs-empty = Προσθέστε αρχεία ή φακέλους ή αποθέστε τα εδώ.
inputs-remove = Κατάργηση του { $name }
convert-title = Μετατροπή του { $name }
convert = Μετατροπή
create = Δημιουργία
create-instead = Αντί γι' αυτό, τα αρχεία τοποθετούνται σε μια νέα αρχειοθήκη.
convert-source = Προέλευση
create-save-as = Αποθήκευση ως
create-level = Επίπεδο
create-solid = Συμπίεση των αρχείων μαζί: μικρότερο μέγεθος, αλλά πιο αργή ανάγνωση ενός μεμονωμένου αρχείου
create-threads-hint = Αν μείνει κενό, χρησιμοποιείται η ρύθμιση του config· το 0 σημαίνει ένα ανά πυρήνα.
create-password-hint = Αφήστε το κενό για να μη γίνει κρυπτογράφηση.
create-zipcrypto = ZipCrypto (αδύναμη, για παλιά εργαλεία)
create-encrypt-names = Κρυπτογράφηση και των ονομάτων αρχείων
convert-who-can-open = Ποιος μπορεί να την ανοίξει
convert-keeps-ways-hint = Η νέα αρχειοθήκη ανοίγει όπως και το { $name }. Μπορείτε να το αλλάξετε αργότερα από το «Ποιος μπορεί να την ανοίξει».
convert-new-ways = Νέοι τρόποι πρόσβασης, που επιλέγονται παρακάτω
convert-decrypt = Εγγραφή των κρυπτογραφημένων καταχωρήσεων του { $name } χωρίς κωδικό πρόσβασης
convert-or-password = Ή ορίστε κωδικό πρόσβασης για τη νέα αρχειοθήκη παραπάνω.
convert-or-way = Ή ορίστε έναν τρόπο πρόσβασης για τη νέα αρχειοθήκη παραπάνω.
convert-cant-encrypt = Η μορφή { $format } δεν υποστηρίζει κρυπτογράφηση.
create-volumes = Διαίρεση σε τόμους
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Ένα μέγεθος όπως 100m, 4g ή 700MB. Κενό για ένα αρχείο.
create-volumes-none = Καμία
create-exclude = Εξαίρεση
create-exclude-hint = Ένα μοτίβο ανά γραμμή, όπως *.tmp ή node_modules.

job-adding-to = Προσθήκη στο { $name }
job-checking = Έλεγχος του { $name }
job-updating = Ενημέρωση του { $name }

## Adding files to an archive.

edit-overwrite-ask = Ερώτηση κάθε φορά
edit-overwrite-always = Αντικατάσταση της καταχώρησης της αρχειοθήκης
edit-overwrite-newer = Αντικατάστασή της, αν το αρχείο είναι νεότερο
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Διατήρηση και των δύο, με προσθήκη του νέου ως «όνομα (1)»
edit-overwrite-never = Παράλειψη του αρχείου
add-no-inputs = Προσθέστε αρχεία ή φακέλους που θα τοποθετηθούν σε αυτήν.
add-password-names = Πληκτρολογήστε τον κωδικό πρόσβασης της αρχειοθήκης: τα ονόματά της είναι κρυπτογραφημένα.
add-password-new = Πληκτρολογήστε έναν κωδικό πρόσβασης για τα νέα αρχεία ή μην τα κρυπτογραφήσετε.
add-names-encrypted-hint = Τα ονόματα της αρχειοθήκης είναι κρυπτογραφημένα, οπότε τα νέα αρχεία παίρνουν τον κωδικό πρόσβασής της.
add-unencrypted-hint = Τα νέα αρχεία προστίθενται μη κρυπτογραφημένα, δίπλα σε κρυπτογραφημένα.
add-encrypt = Κρυπτογράφηση των νέων αρχείων
add-title = Προσθήκη στο { $name }
add = Προσθήκη
add-into = Στον φάκελο
add-into-hint = Ένας φάκελος μέσα στην αρχειοθήκη· κενό για το ανώτερο επίπεδο. Δημιουργείται, αν δεν υπάρχει.
add-into-top = Το ανώτερο επίπεδο της αρχειοθήκης
add-already-there = Υπάρχει ήδη
add-already-there-hint = Όταν η αρχειοθήκη έχει μια καταχώρηση με τη διαδρομή ενός αρχείου.
add-method-hint = Για τα νέα αρχεία.
add-level-whole = Ολόκληρη η αρχειοθήκη συμπιέζεται ξανά σε αυτό το επίπεδο.
add-level-own = Το επίπεδο της ίδιας της αρχειοθήκης, { $level }.
add-protection = Προστασία
add-protection-hint = Τα νέα αρχεία κρυπτογραφούνται όπως τα υπόλοιπα και τα ανοίγουν οι ίδιοι τρόποι πρόσβασης. Για να αλλάξετε ποιος μπορεί να την ανοίξει, χρησιμοποιήστε το «Ποιος μπορεί να την ανοίξει».
add-drops-signatures = { $count ->
    [one] Η προσθήκη αλλάζει το περιεχόμενό της, οπότε η υπογραφή της αφαιρείται. Υπογράψτε την ξανά εδώ.
   *[other] Η προσθήκη αλλάζει το περιεχόμενό της, οπότε οι { $count } υπογραφές της αφαιρούνται. Υπογράψτε την ξανά εδώ.
}
add-sign-hint = Υπογραφή της αρχειοθήκης μόλις προστεθούν τα αρχεία.

## Updating an archive from a folder.

update-title = Ενημέρωση του { $name } από φάκελο
update-no-folder = Επιλέξτε τον φάκελο από τον οποίο θα ενημερωθεί.
update-nothing = Δεν υπάρχει τίποτα για ενημέρωση: η αρχειοθήκη συμφωνεί με τον φάκελο.
update-new = Νέο
update-changed = Αλλαγμένο
update-unchanged = Αμετάβλητο
update-gone = Δεν υπάρχει πια
update-description = Τα νέα αρχεία προστίθενται και τα αλλαγμένα αντικαθίστανται. Το υπόλοιπο της αρχειοθήκης δεν αγγίζεται.
update = Ενημέρωση
update-folder = Φάκελος
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Τα αρχεία του βρίσκονται στην αρχειοθήκη κάτω από το { $path }/, όπως τα αποθηκεύει η «Προσθήκη φακέλου».
update-folder-placeholder = Ο φάκελος στον δίσκο
update-into-hint = Ο φάκελος μέσα στην αρχειοθήκη στον οποίο προστέθηκε· κενό για το ανώτερο επίπεδο.
update-changes = Αλλαγές
update-remove = Αφαίρεση των αρχείων που δεν υπάρχουν πια
update-content = Σύγκριση περιεχομένων (πιο αργή)
update-content-hint = Ένα αρχείο του οποίου τα byte διαφέρουν θεωρείται αλλαγμένο.
update-time-hint = Ένα αρχείο του οποίου το μέγεθος ή η ώρα τροποποίησης διαφέρει θεωρείται αλλαγμένο.
update-protection-hint = Τα νέα αρχεία κρυπτογραφούνται όπως τα υπόλοιπα και τα ανοίγουν οι ίδιοι τρόποι πρόσβασης.
update-drops-signatures = { $count ->
    [one] Η ενημέρωση αλλάζει το περιεχόμενό της, οπότε η υπογραφή της αφαιρείται. Υπογράψτε την ξανά εδώ.
   *[other] Η ενημέρωση αλλάζει το περιεχόμενό της, οπότε οι { $count } υπογραφές της αφαιρούνται. Υπογράψτε την ξανά εδώ.
}
update-sign-hint = Υπογραφή της αρχειοθήκης μόλις ενημερωθεί.
update-plan = Τι θα άλλαζε
update-checking = Έλεγχος του { $name }…
update-more = { $count ->
    [one] { $count } ακόμη αλλαγή
   *[other] { $count } ακόμη αλλαγές
}

job-deleting-from = Διαγραφή από το { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Μετονομασία του { $what } στο { $name }

sign-again-deleting = Η διαγραφή αφαίρεσε τις υπογραφές της. Να υπογραφεί ξανά;
sign-again-renaming = Η μετονομασία αφαίρεσε τις υπογραφές της. Να υπογραφεί ξανά;
delete-cant-undo = Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.
rename-question = Μετονομασία του { $from } σε { $to };
rename-new-name = Νέο όνομα για το { $name }

## A file opened from an archive and changed in its app.

changed-title = Το { $name } άλλαξε
changed-question = Να ενημερωθεί στο { $name };

## A program opened from an archive.

run-title = Εκτέλεση του { $name } από το { $archive };
run-description = Τα προγράμματα από αρχειοθήκες μπορεί να βλάψουν τον υπολογιστή σας. Τα Windows το ελέγχουν πρώτα, όπως κάνουν με ένα αρχείο που λήφθηκε από το Internet.
run = Εκτέλεση

folders-list = Ανοιχτοί φάκελοι
folders-heading = Ανοιχτές ως φάκελοι
folders-copy-of = Αντίγραφο του { $archive }
folders-open-name = Άνοιγμα του { $name }
folders-open-in-explorer = Άνοιγμα του { $path } στην Εξερεύνηση αρχείων
folders-open = Άνοιγμα
folders-close-name = Κλείσιμο του { $name }
folders-close-hint = Κλείσιμο: ο φάκελος διαγράφεται
folders-closing-busy = Κλείσιμο…
folders-offer-title = Άνοιγμα του { $name } ως φάκελος
folders-offer-description = Τα Windows μπορούν να εμφανίζουν αρχειοθήκες ως φακέλους με το Windows Projected File System, μια προαιρετική δυνατότητα. Να ενεργοποιηθεί; (Τα Windows ζητούν άδεια.)
folders-extract-instead = Εξαγωγή αντί γι' αυτό
folders-turn-on = Ενεργοποίηση
folders-offer-note = Η «Εξαγωγή αντί γι' αυτό» τοποθετεί ένα αντίγραφο της αρχειοθήκης στον φάκελο: καταλαμβάνει χώρο στον δίσκο και το «Κλείσιμο» το διαγράφει.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Τα Windows πρέπει πρώτα να κάνουν επανεκκίνηση
folders-no-projfs-restart = Το Windows Projected File System είναι ενεργοποιημένο και θα εμφανίζει αρχειοθήκες ως φακέλους μετά την επανεκκίνηση των Windows. Εναλλακτικά, το BeeZip μπορεί να εξαγάγει ένα αντίγραφο του { $name } στον φάκελο.
folders-no-projfs-declined-title = Το Windows Projected File System δεν ενεργοποιήθηκε
folders-no-projfs-declined = Τα Windows δεν έλαβαν άδεια για να το ενεργοποιήσουν. Εναλλακτικά, το BeeZip μπορεί να εξαγάγει ένα αντίγραφο του { $name } στον φάκελο.
folders-no-projfs-unsupported-title = Αυτή η έκδοση των Windows δεν μπορεί να εμφανίζει αρχειοθήκες ως φακέλους
folders-no-projfs-unsupported = Το Windows Projected File System δεν είναι διαθέσιμο εδώ. Εναλλακτικά, το BeeZip μπορεί να εξαγάγει ένα αντίγραφο του { $name } στον φάκελο.
folders-no-projfs-failed-title = Δεν ήταν δυνατή η χρήση του Windows Projected File System
folders-no-projfs-failed = Εναλλακτικά, το BeeZip μπορεί να εξαγάγει ένα αντίγραφο του { $name } στον φάκελο.
folders-copy-note = Το αντίγραφο καταλαμβάνει χώρο στον δίσκο και το «Κλείσιμο» το διαγράφει.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = του φακέλου
folders-move-title = Μετακίνηση των αρχείων του { $name } σε
folders-close-question = Κλείσιμο του { $name };
folders-keep = Διατήρηση
folders-put = Στην αρχειοθήκη
folders-move = Μετακίνηση…
folders-your-files = Τα αρχεία σας
folders-more = και { $count } ακόμη
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Η «Διατήρηση» το τοποθετεί στο «{ $folder }», δίπλα στον φάκελο. Η «Μετακίνηση…» το τοποθετεί σε φάκελο της επιλογής σας.
   *[other] Η «Διατήρηση» τα τοποθετεί στο «{ $folder }», δίπλα στον φάκελο. Η «Μετακίνηση…» τα τοποθετεί σε φάκελο της επιλογής σας.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Η επιλογή «Στην αρχειοθήκη» το τοποθετεί στην αρχειοθήκη { $archive } και αφαιρεί από αυτήν ό,τι λείπει από τον φάκελο.
       *[other] Η επιλογή «Στην αρχειοθήκη» τα τοποθετεί στην αρχειοθήκη { $archive } και αφαιρεί από αυτήν ό,τι λείπει από τον φάκελο.
    }
   *[no] { $count ->
        [one] Η επιλογή «Στην αρχειοθήκη» το τοποθετεί στην αρχειοθήκη { $archive }.
       *[other] Η επιλογή «Στην αρχειοθήκη» τα τοποθετεί στην αρχειοθήκη { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Αφήστε το κενό για να μην οριστεί κωδικός πρόσβασης.
password-hide = Απόκρυψη κωδικού πρόσβασης
password-show = Εμφάνιση κωδικού πρόσβασης
password-suggest = Πρόταση κωδικού
password-suggest-hint = Έξι τυχαίες λέξεις: περίπου 77 bit
password-cost = Κόστος μαντέματος
password-cost-standard = Τυπικό: περίπου 0,3 δευτ. για άνοιγμα, χρειάζεται 1 GB μνήμης
password-cost-strong = Ισχυρό: περίπου 1 δευτ. για άνοιγμα, χρειάζεται 2 GB μνήμης
filter-certificates = Πιστοποιητικά
filter-certificates-with-keys = Πιστοποιητικά με κλειδιά
recipients-pick-title = Κρυπτογράφηση για πιστοποιητικά
recipients-label = Άτομα και κλειδιά
recipients-hint = Κρυπτογράφηση για το δημόσιο κλειδί ή το πιστοποιητικό κάποιου: την ανοίγει με το ιδιωτικό του κλειδί.
recipients-chips = Κρυπτογραφημένη για
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… ή age1pq1… ή όνομα επαφής
recipients-input = Δημόσιο κλειδί ή επαφή
recipients-add-contact = Προσθήκη επαφής
recipients-add-contact-option = Προσθήκη επαφής…
recipients-add-certificate = Προσθήκη πιστοποιητικού
recipients-add-certificate-option = Προσθήκη πιστοποιητικού…
certificate-file = Αρχείο πιστοποιητικού…
protection-recovery-key = Δημιουργία κλειδιού αποκατάστασης: 48 ψηφία που την ανοίγουν όταν όλα τα άλλα αποτύχουν· εμφανίζεται μία φορά
protection-this-pc = Να την ανοίγει αυτός ο υπολογιστής, με ένα κλειδί στο TPM του που δεν φεύγει ποτέ από εκεί
protection-pin = PIN για «Αυτός ο υπολογιστής»
protection-pin-placeholder = Ένα PIN (προαιρετικό)
protection-pin-hint = Το TPM προστατεύει ένα PIN από μαντέματα. Χωρίς PIN, οποιοσδήποτε έχει συνδεθεί σε αυτόν τον υπολογιστή με τον λογαριασμό σας μπορεί να την ανοίξει.
protection-security-key = Να την ανοίγει ένα κλειδί ασφαλείας: τα Windows ζητούν ένα άγγιγμα
protection-windows-hello = Να την ανοίγει το Windows Hello: με το πρόσωπό σας, ένα δακτυλικό αποτύπωμα ή το PIN του, μόνο σε αυτόν τον υπολογιστή
sign-with-pick-title = Υπογραφή με αρχείο πιστοποιητικού
sign-with = Υπογραφή με
sign-with-hint = Μια υπογραφή δείχνει ποιος τη δημιούργησε και ότι τίποτα σε αυτήν δεν έχει αλλάξει από τότε.
sign-with-chips = Υπογραφή με
sign-with-none = Δεν υπάρχουν κλειδιά υπογραφής: δημιουργήστε ένα στις Ρυθμίσεις
sign-with-dont = Χωρίς υπογραφή
sign-with-add = Προσθήκη υπογράφοντος…

job-reading-who-can-open = Ανάγνωση των τρόπων πρόσβασης του { $name }
job-removing-way = Αφαίρεση τρόπου πρόσβασης από το { $name }
job-adding-ways = Προσθήκη τρόπων πρόσβασης στο { $name }
job-new-key = Δημιουργία νέου κλειδιού για το { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Δημιουργία νέου κλειδιού
new-key-description = Κάθε αρχείο σφραγίζεται ξανά με νέο κλειδί και κάθε τρόπος πρόσβασης δημιουργείται από την αρχή, ώστε όποιος κράτησε το παλιό κλειδί να μην μπορεί να ανοίξει τις επόμενες εκδόσεις.
new-key-recipients = Να δημιουργηθούν ξανά οι τρόποι πρόσβασης αυτών των ατόμων; Η αρχειοθήκη αναφέρει ποιοι είναι, αλλά όποιος είχε το κλειδί της μπορεί να το έχει αλλάξει: ελέγξτε κάθε κλειδί ή πιστοποιητικό.
new-key-recipients-list = Παραλήπτες
new-key-recipient-own = { $way }, το κλειδί σας { $name }
new-key-recipient-contact = { $way }, η επαφή σας { $name }
new-key-certificate = Εδώ είναι γνωστό μόνο το υποκείμενο του πιστοποιητικού, όπως το αναφέρει η αρχειοθήκη: επιβεβαιώστε το με τον κάτοχό του πριν δημιουργήσετε ξανά αυτόν τον τρόπο πρόσβασης.
new-key-password-hint = { $count ->
    [one] Πληκτρολογήστε ξανά τον κωδικό πρόσβασής της ή έναν νέο: ο παλιός δεν μπορεί να ανακτηθεί. Αφήστε το κενό για να καταργηθεί ο κωδικός πρόσβασης.
   *[other] Πληκτρολογήστε ξανά τον κωδικό πρόσβασής της ή έναν νέο: ο παλιός δεν μπορεί να ανακτηθεί. Έχει { $count } κωδικούς πρόσβασης· το νέο κλειδί έχει έναν. Αφήστε το κενό για να καταργηθεί ο κωδικός πρόσβασης.
}
new-key-recovery-key = Το κλειδί αποκατάστασης αντικαθίσταται από ένα νέο, που εμφανίζεται μία φορά: το παλιό παύει να λειτουργεί.
new-key-security-key = Κάθε κλειδί ασφαλείας χρειάζεται ένα άγγιγμα.
new-key-windows-hello = Το Windows Hello ζητά το πρόσωπό σας, ένα δακτυλικό αποτύπωμα ή το PIN του.
new-key-this-pc = Ο τρόπος «Αυτός ο υπολογιστής» μπορεί να ζητήσει το PIN του.
new-key-keep-portable = Διατηρήστε τουλάχιστον έναν τρόπο πρόσβασης που λειτουργεί σε άλλον υπολογιστή.
who-remove-question = Να αφαιρεθεί ο τρόπος πρόσβασης «{ $way }» από το { $name };
who-remove-body = Δεν θα ανοίγει πια την αρχειοθήκη. Κάποιος που την άνοιξε πριν μπορεί να έχει κρατήσει το κλειδί της: ένα νέο κλειδί τον αποκλείει από τις επόμενες εκδόσεις.
remove = Αφαίρεση
who-title = Ποιος μπορεί να ανοίξει το { $name }
who-new-key-hint = Σφράγιση όλων με νέο κλειδί
who-new-key = Νέο κλειδί…
who-add-to-archive = Προσθήκη στην αρχειοθήκη
who-add-way = Προσθήκη τρόπου πρόσβασης…
who-reading = Ανάγνωση…
who-ways = Τρόποι πρόσβασης
who-your-key = (το κλειδί σας { $name })
who-contact = (επαφή { $name })
who-this-pc-only = Μόνο σε αυτόν τον υπολογιστή.
who-post-quantum = Μετακβαντικός.
who-classic = Κλασικός: ένας κβαντικός υπολογιστής θα μπορούσε να την ανοίξει.
who-last-stays = Παραμένει ο τελευταίος τρόπος πρόσβασης που λειτουργεί σε άλλον υπολογιστή
who-resists-quantum = Ανθεκτική σε κβαντικούς υπολογιστές: κάθε τρόπος πρόσβασης είναι μετακβαντικός.
who-doesnt-resist-quantum = Δεν είναι ανθεκτική σε κβαντικούς υπολογιστές: ορισμένοι τρόποι πρόσβασης χρησιμοποιούν κλασικά κλειδιά.
who-removing-note = Η αφαίρεση ενός τρόπου πρόσβασης δεν τον ανακαλεί: κάποιος που άνοιξε την αρχειοθήκη πριν μπορεί να έχει κρατήσει το κλειδί της. Ένα νέο κλειδί τον αποκλείει από τις επόμενες εκδόσεις.
who-add-password = Προσθήκη κωδικού πρόσβασης
who-add-password-hint = Αφήστε το κενό για να μην προστεθεί κωδικός πρόσβασης.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Χρήση κλειδιού ασφαλείας ή Windows Hello
unlock-use-this-pc = Χρήση «Αυτός ο υπολογιστής» ή πιστοποιητικού
unlock-use-certificate = Χρήση του πιστοποιητικού σας
unlock-use-key = Χρήση του κλειδιού σας
unlock-use-password = Χρήση του κωδικού πρόσβασης
unlock-use-recovery-key = Χρήση του κλειδιού αποκατάστασης
unlock-note-security-key = Τα Windows ζητούν ένα άγγιγμα, ένα PIN ή το πρόσωπό σας.
unlock-note-pin = Τα Windows μπορεί να ζητήσουν ένα PIN.
unlock-with-this-pc = Ξεκλείδωμα με «Αυτός ο υπολογιστής»
unlock-pin-warning = Τα Windows αποκλείουν το TPM για μερικές ώρες μετά από αρκετά εσφαλμένα PIN. Αν δεν είστε βέβαιοι, ανοίξτε τη με άλλον τρόπο.
unlock = Ξεκλείδωμα
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: η αρχειοθήκη είναι κρυπτογραφημένη.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Δεν άνοιξε με αυτόν τον τρόπο: { $reason }
unlock-failed = Δεν άνοιξε με αυτόν τον τρόπο. Δοκιμάστε ξανά ή χρησιμοποιήστε άλλον τρόπο πρόσβασης.
unlock-recovery-key-hint = 48 ψηφία, σε 8 ομάδες των 6.
unlock-here = Σε αυτόν τον υπολογιστή
unlock-elsewhere = Άλλοι τρόποι πρόσβασης
unlock-not-here = { $way }: όχι σε αυτόν τον υπολογιστή
unlock-this-job = Το BeeZip χρησιμοποιεί ό,τι πληκτρολογείτε μόνο για αυτήν την εργασία και δεν το αποθηκεύει ποτέ.

job-signing = Υπογραφή του { $name }
job-removing-signatures = Αφαίρεση υπογραφών από το { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Κλειδί αποκατάστασης BeeZip για το { $name }
recovery-key-sheet-opens = Ανοίγει το { $path } όταν αποτύχουν όλοι οι άλλοι τρόποι πρόσβασης.
recovery-key-sheet-keep-away = Όποιος το έχει μπορεί να ανοίξει την αρχειοθήκη: φυλάξτε το σε ασφαλές μέρος, μακριά από την αρχειοθήκη.
recovery-key-sheet-keep = Όποιος το έχει μπορεί να ανοίξει την αρχειοθήκη: φυλάξτε το σε ασφαλές μέρος.
recovery-key-copied = Αντιγράφηκε. Επικολλήστε το σε ασφαλές μέρος προτού αντιγράψετε οτιδήποτε άλλο.
recovery-key-no-clipboard = Δεν ήταν δυνατή η πρόσβαση στο Πρόχειρο. Επιλέξτε το κλειδί και αντιγράψτε το.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } - κλειδί αποκατάστασης.txt
recovery-key-saved = Αποθηκεύτηκε στο { $path }. Φυλάξτε το αρχείο κάπου αλλού, όχι δίπλα στην αρχειοθήκη.
recovery-key-saving = Αποθήκευση του κλειδιού αποκατάστασης
recovery-key-printed = Στάλθηκε στον εκτυπωτή. Φυλάξτε τη σελίδα σε ασφαλές μέρος.
recovery-key-title = Το κλειδί αποκατάστασής σας
recovery-key-description = Ανοίγει το { $name } όταν αποτύχουν όλοι οι άλλοι τρόποι πρόσβασης. Το BeeZip το εμφανίζει αυτήν τη μία φορά και δεν το διατηρεί.
recovery-key-copy = Αντιγραφή
recovery-key-save = Αποθήκευση…
recovery-key-print = Εκτύπωση…
recovery-key-keep-hint = Όποιος το έχει μπορεί να ανοίξει την αρχειοθήκη. Φυλάξτε το μακριά από την αρχειοθήκη: σε χαρτί ή σε ένα πρόγραμμα διαχείρισης κωδικών πρόσβασης.
recovery-key-noted = Το έχω σημειώσει

## Signing a .bhive.

sign-title = Υπογραφή του { $name }
sign-description = Μια υπογραφή δείχνει ποιος δημιούργησε το περιεχόμενό της και ότι τίποτα δεν έχει αλλάξει από τότε. Η αλλαγή του ποιος μπορεί να την ανοίξει διατηρεί τις υπογραφές· η αλλαγή των αρχείων της τις αφαιρεί.
sign = Υπογραφή
sign-its-signatures = Οι υπογραφές της
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Αφαίρεση υπογραφής: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Τα κλειδιά σας που την έχουν ήδη υπογράψει: { $names }.

job-adding-contact = Προσθήκη του { $name } στις επαφές σας

## A .bhive's signatures.

signature-status-valid = Έγκυρη
signature-status-changed = Δεν συμφωνεί: η αρχειοθήκη άλλαξε μετά την υπογραφή
signature-status-unknown-algorithm = Δεν ήταν δυνατός ο έλεγχος: αλγόριθμος που δεν γνωρίζει το BeeZip
signature-status-not-checked = Δεν ήταν δυνατός ο έλεγχος
contact-added = Νέα επαφή: { $name }
contact-added-body = Από εδώ και πέρα, οι υπογραφές αυτής της επαφής εμφανίζουν το όνομά της.
contact-adding = Προσθήκη της επαφής
contact-name = Όνομα επαφής
contact-name-placeholder = Το όνομα της επαφής
contact-add = Προσθήκη στις επαφές
signature-check-certificate = Το σύστημα δεν εμπιστεύεται αυτό το πιστοποιητικό. Ελέγξτε το αποτύπωμά του, { $fingerprint }, με τον υπογράφοντα, τηλεφωνικά ή αυτοπροσώπως, πριν τον προσθέσετε.
signature-check-fingerprint = Ελέγξτε το αποτύπωμα με τον υπογράφοντα, τηλεφωνικά ή αυτοπροσώπως, πριν τον προσθέσετε.
signatures-title = Υπογραφές στο { $name }
signature-signed-by = Υπογράφων
signature-certificate-for = Πιστοποιητικό για
signature-as-certificate-says = { $subject }, όπως αναφέρει το πιστοποιητικό
signature-status = Κατάσταση
signature-known = Γνωστός
signature-not-known = Όχι: δεν είναι δικό σας κλειδί, κλειδί επαφής ή πιστοποιητικό που εμπιστεύεται το σύστημα
signature-fingerprint = Αποτύπωμα
signature-certificate-fingerprint = Αποτύπωμα πιστοποιητικού
signature-issued-by = Εκδότης
signature-algorithm = Αλγόριθμος
signature-algorithm-post-quantum = { $name }, μετακβαντικός
signature-signed-at = Ώρα υπογραφής
signature-claimed = { $time }, όπως δηλώνει ο υπογράφων: δεν αποδεικνύεται
signature-note = Σημείωση
# { $note } comes from the engine, in English.
signature-cant-add = Δεν μπορεί να προστεθεί στις επαφές σας: { $note }.
signature-untrusted = Το σύστημα δεν εμπιστεύεται αυτό το πιστοποιητικό. Ελέγξτε το αποτύπωμα με τον υπογράφοντα πριν εμπιστευτείτε ό,τι υπέγραψε.
signature = Υπογραφή
signature-line-certificate-for = πιστοποιητικό για { $subject }
signature-details = Λεπτομέρειες…

job-adding-recovery-data = Προσθήκη δεδομένων αποκατάστασης στο { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Η αρχειοθήκη { $name } φαίνεται κατεστραμμένη. Τα δεδομένα αποκατάστασής της μπορεί να τη διορθώσουν.
damage-looks-because = Η αρχειοθήκη { $name } φαίνεται κατεστραμμένη: { $message }. Τα δεδομένα αποκατάστασής της μπορεί να τη διορθώσουν.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Ό,τι δεν μπορούν να διορθώσουν χάνεται: { $message }.
damage-reads-in-full = Όλες οι καταχωρήσεις διαβάζονται ακόμη πλήρως.
damage-uncovered = Η αρχειοθήκη { $name } έχει ζημιά σε σημεία που δεν καλύπτουν τα δεδομένα αποκατάστασής της.
damage-uncovered-because = Η αρχειοθήκη { $name } έχει ζημιά σε σημεία που δεν καλύπτουν τα δεδομένα αποκατάστασής της: { $message }.
damage = Ζημιά
repair-button = Επιδιόρθωση…
damage-has-recovery-data = Έχει δεδομένα αποκατάστασης, που μπορεί να τη διορθώσουν.
recovery-remove-question = Να αφαιρεθούν τα δεδομένα αποκατάστασης από το { $name };
recovery-remove-body = Το BeeZip ξαναγράφει την αρχειοθήκη χωρίς αυτά, όπως κάνει η συμπύκνωση. Στη συνέχεια, η Επιδιόρθωση δεν μπορεί να διορθώσει ζημιά σε αυτήν.
recovery-none = Δεν υπάρχουν
recovery-add-button = Προσθήκη δεδομένων αποκατάστασης…
recovery-remove-hint = Επανεγγραφή της αρχειοθήκης χωρίς τα δεδομένα αποκατάστασής της
recovery-remove-button = Αφαίρεση…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Τα δεδομένα αποκατάστασης { $mends }· { $before } → { $after }.
recovery-added = Προστέθηκαν δεδομένα αποκατάστασης στο { $name }
recovery-add-title = Προσθήκη δεδομένων αποκατάστασης στο { $name }
recovery-add-description = Τα δεδομένα αποκατάστασης επιτρέπουν στην Επιδιόρθωση να ανακατασκευάσει τα κατεστραμμένα τμήματα της αρχειοθήκης byte προς byte. Προστίθενται στο τέλος του αρχείου, οπότε δεν χρειάζονται κωδικό πρόσβασης, διατηρούν τις υπογραφές και δεν προσθέτουν έκδοση.
recovery-adding = Προσθήκη…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Έχει ήδη δεδομένα αποκατάστασης: { $line }. Όσα προσθέσετε καλύπτουν ολόκληρη την αρχειοθήκη· όσα έχει παραμένουν μέχρι να συμπυκνωθεί η αρχειοθήκη.
recovery-amount = Ποσότητα
recovery-amount-hint = Ποσοστό του μεγέθους της αρχειοθήκης. Περισσότερα δεδομένα διορθώνουν περισσότερη ζημιά και μεγαλώνουν το αρχείο αντίστοιχα.

## Repairing a damaged .bhive.

repair-no-file = Επιλέξτε το αρχείο προς εγγραφή.
repair-same-file = Επιλέξτε άλλο αρχείο ή διορθώστε τη στο ίδιο αρχείο.
repair-lost = { $count ->
    [one] { $count } τμήμα είχε περισσότερη ζημιά από όση διορθώνουν τα δεδομένα αποκατάστασης και έμεινε ως είχε: τα αρχεία με byte σε αυτό δεν μπορούν να διαβαστούν.
   *[other] { $count } τμήματα είχαν περισσότερη ζημιά από όση διορθώνουν τα δεδομένα αποκατάστασης και έμειναν ως είχαν: τα αρχεία με byte σε αυτά δεν μπορούν να διαβαστούν.
}
repair-cut-short = Μια επεξεργασία της είχε διακοπεί: η επιδιορθωμένη αρχειοθήκη επαναφέρεται στην έκδοση { $version }, την τελευταία πλήρη ({ $before } → { $after }).
repair-nothing-mended = Τίποτα στο { $name } δεν ήταν δυνατό να διορθωθεί.
repair-nothing-needed = Τίποτα στο { $name } δεν χρειαζόταν διόρθωση.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Ανακατασκευή byte προς byte: { $rebuilt }.
repair-mended-where-it-is = Η αρχειοθήκη { $name } διορθώθηκε εκεί που βρίσκεται.
repair-title = Επιδιόρθωση του { $name }
repair-showing = Εμφάνιση της επιδιορθωμένης αρχειοθήκης
repair-open-it = Άνοιγμα
repair-mended-archive-label = Η επιδιορθωμένη αρχειοθήκη:
repair-description = Το BeeZip ελέγχει την αρχειοθήκη με βάση τα δεδομένα αποκατάστασής της και ανακατασκευάζει ό,τι είναι κατεστραμμένο, byte προς byte.
repair-repairing = Επιδιόρθωση…
repair = Επιδιόρθωση
repair-mended-archive = Επιδιορθωμένη αρχειοθήκη
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Δίπλα της, ως { $name }
repair-to-file = Σε άλλο αρχείο
repair-the-mended-archive = Η επιδιορθωμένη αρχειοθήκη
repair-in-place = Στο ίδιο το { $name }, πάνω από το υπάρχον
repair-failing-disk = Σε δίσκο που αστοχεί, ένα νέο αρχείο σε άλλο σημείο είναι ασφαλέστερο.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Ακυρώθηκε. Τα αρχεία που είχε αρχίσει να γράφει διαγράφηκαν.
job-cancelled = Ακυρώθηκε.
# A line in a job's copied log.
job-log-warning = Προειδοποίηση: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }· { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Θα άλλαζε { $count } καταχώρηση στο { $name }
   *[other] Θα άλλαζαν { $count } καταχωρήσεις στο { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"· "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] προστέθηκε { $count } αρχείο
   *[other] προστέθηκαν { $count } αρχεία
}
edit-replaced = { $count ->
    [one] αντικαταστάθηκε { $count } καταχώρηση
   *[other] αντικαταστάθηκαν { $count } καταχωρήσεις
}
edit-removed = { $count ->
    [one] αφαιρέθηκε { $count } καταχώρηση
   *[other] αφαιρέθηκαν { $count } καταχωρήσεις
}
edit-renamed = { $count ->
    [one] μετονομάστηκε { $count } καταχώρηση
   *[other] μετονομάστηκαν { $count } καταχωρήσεις
}
# The last part was added files.
edit-done-to = { $parts } στο { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } στο { $name }
# The last part was removed entries.
edit-done-from = { $parts } από το { $name }
edit-nothing = Τίποτα δεν άλλαξε στο { $name }
edit-unchanged = { $count ->
    [one] { $count } αρχείο χωρίς αλλαγές
   *[other] { $count } αρχεία χωρίς αλλαγές
}
edit-in-place = αποθηκεύτηκε στο ίδιο αρχείο
edit-copied = { $count ->
    [one] { $count } καταχώρηση αντιγράφηκε ως είχε
   *[other] { $count } καταχωρήσεις αντιγράφηκαν ως είχαν
}
edit-recompressed = { $count ->
    [one] { $count } καταχώρηση συμπιέστηκε ξανά
   *[other] { $count } καταχωρήσεις συμπιέστηκαν ξανά
}
edit-skipped = { $count ->
    [one] { $count } αρχείο παραλείφθηκε
   *[other] { $count } αρχεία παραλείφθηκαν
}
edit-unencrypted = { $count ->
    [one] { $count } νέο αρχείο δεν κρυπτογραφήθηκε
   *[other] { $count } νέα αρχεία δεν κρυπτογραφήθηκαν
}
summary-volumes = { $count ->
    [one] { $count } τόμος
   *[other] { $count } τόμοι
}
summary-extract-would = { $count ->
    [one] Θα εξαγόταν { $count } καταχώρηση στο { $dest }
   *[other] Θα εξάγονταν { $count } καταχωρήσεις στο { $dest }
}
summary-skipped = { $count ->
    [one] { $count } παραλείφθηκε
   *[other] { $count } παραλείφθηκαν
}
summary-renamed = { $count ->
    [one] { $count } μετονομάστηκε
   *[other] { $count } μετονομάστηκαν
}
summary-extracted = { $count ->
    [one] Εξήχθη { $count } αρχείο, { $size }, στο { $dest }
   *[other] Εξήχθησαν { $count } αρχεία, { $size }, στο { $dest }
}
summary-create-would = { $count ->
    [one] Θα προστιθόταν { $count } καταχώρηση
   *[other] Θα προστίθενταν { $count } καταχωρήσεις
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] { $what }: { $count } αρχείο, συμπίεση από { $before } σε { $after } ({ $ratio })
   *[other] { $what }: { $count } αρχεία, συμπίεση από { $before } σε { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] Η { $count } καταχώρηση είναι εντάξει (ανάγνωση: { $size })
   *[other] Και οι { $count } καταχωρήσεις είναι εντάξει (ανάγνωση: { $size })
}
summary-versions = { $count ->
    [one] { $count } έκδοση
   *[other] { $count } εκδόσεις
}
summary-versions-cut-short = { $count ->
    [one] { $count } έκδοση· η τελευταία επεξεργασία διακόπηκε
   *[other] { $count } εκδόσεις· η τελευταία επεξεργασία διακόπηκε
}
summary-compacted = { $count ->
    [one] Το { $name } συμπυκνώθηκε, με διατήρηση { $count } έκδοσης
   *[other] Το { $name } συμπυκνώθηκε, με διατήρηση { $count } εκδόσεων
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Προστέθηκαν δεδομένα αποκατάστασης στο { $name }: { $mends }
summary-convert-would = { $count ->
    [one] Θα γραφόταν { $count } καταχώρηση
   *[other] Θα γράφονταν { $count } καταχωρήσεις
}
summary-converted = { $count ->
    [one] { $what }: { $count } αρχείο, από { $before } σε { $after }
   *[other] { $what }: { $count } αρχεία, από { $before } σε { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }· παραλείφθηκε { $count } καταχώρηση που δεν υποστηρίζει η νέα μορφή
   *[other] { $text }· παραλείφθηκαν { $count } καταχωρήσεις που δεν υποστηρίζει η νέα μορφή
}
summary-opened = Ανοίχτηκε το { $path }
summary-wrote = Γράφτηκε το { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } τρόπος πρόσβασης, μετακβαντικός
       *[other] { $count } τρόποι πρόσβασης, όλοι μετακβαντικοί
    }
    [some] { $count ->
        [one] { $count } τρόπος πρόσβασης, κλασικός
       *[other] { $count } τρόποι πρόσβασης, ορισμένοι κλασικοί
    }
   *[none] { $count ->
        [one] { $count } τρόπος πρόσβασης
       *[other] { $count } τρόποι πρόσβασης
    }
}
summary-signatures = { $count ->
    [0] Καμία υπογραφή τώρα
    [one] { $count } υπογραφή τώρα
   *[other] { $count } υπογραφές τώρα
}
summary-folders = { $count ->
    [one] { $count } ανοιχτός φάκελος
   *[other] { $count } ανοιχτοί φάκελοι
}
summary-projfs-on = Windows Projected File System: ενεργοποιημένο
summary-projfs-off = Windows Projected File System: απενεργοποιημένο
summary-projfs-restart_needed = Windows Projected File System: ενεργοποιείται μετά την επανεκκίνηση των Windows
summary-projfs-unsupported = Windows Projected File System: δεν είναι διαθέσιμο εδώ
summary-enabled-on = Το Windows Projected File System ενεργοποιήθηκε
summary-enabled-restart_needed = Το Windows Projected File System ενεργοποιήθηκε: λειτουργεί μετά την επανεκκίνηση των Windows
summary-enabled-declined = Το Windows Projected File System δεν ενεργοποιήθηκε: τα Windows δεν έλαβαν άδεια
summary-key-made = Δημιουργήθηκε το κλειδί { $name } ({ $fingerprint })
summary-key-added = Προστέθηκε: { $name } ({ $fingerprint })
summary-key-deleted = Διαγράφηκε: { $name }
summary-key-exported = Έγινε εξαγωγή του κλειδιού
summary-keys = { $count ->
    [one] { $count } κλειδί
   *[other] { $count } κλειδιά
}
summary-certificates = { $count ->
    [one] { $count } πιστοποιητικό
   *[other] { $count } πιστοποιητικά
}
job-no-clipboard = Δεν ήταν δυνατή η πρόσβαση στο Πρόχειρο
job-no-clipboard-body = Επιλέξτε το κείμενο της εργασίας και αντιγράψτε το.
job-copy-hint = Αντιγραφή του τίτλου, του αποτελέσματος και της καταγραφής της εργασίας
job-copied = Αντιγράφηκε
job-progress-bytes = { $done } από { $total }
job-progress-entries = { $count ->
    [one] { $done } από { $count } καταχώρηση
   *[other] { $done } από { $count } καταχωρήσεις
}
job-progress-entries-done = { $count ->
    [one] { $count } καταχώρηση
   *[other] { $count } καταχωρήσεις
}
job-not-done = Δεν ολοκληρώθηκε
job-hide-log = Απόκρυψη καταγραφής
job-log = Καταγραφή ({ $count })
job-show-report = Εμφάνιση αναφοράς
job-log-label = { $title }: καταγραφή
job-log-more = { $count ->
    [one] { $count } ακόμη γραμμή: η Αντιγραφή περιλαμβάνει όλη την καταγραφή.
   *[other] { $count } ακόμη γραμμές: η Αντιγραφή περιλαμβάνει όλη την καταγραφή.
}
jobs-none = Καμία εργασία
jobs-finished = { $count ->
    [one] { $count } ολοκληρωμένη εργασία
   *[other] { $count } ολοκληρωμένες εργασίες
}
jobs-running = { $count ->
    [one] { $count } εργασία σε εξέλιξη
   *[other] { $count } εργασίες σε εξέλιξη
}
jobs = Εργασίες
jobs-resize = Αλλαγή μεγέθους των εργασιών
jobs-clear = Απαλοιφή ολοκληρωμένων
jobs-hide = Απόκρυψη
jobs-show = Εμφάνιση
jobs-list = Λίστα εργασιών

## The report of an extraction that met unsafe entries.

report-title = Καταχωρήσεις που δεν εξήχθησαν όπως ήταν αποθηκευμένες
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Παραλείφθηκαν ({ $count })
report-renamed = Μετονομάστηκαν ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = έγινε
report-empty = Η αναφορά είναι κενή.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Δεν γράφτηκε τίποτα. Ό,τι δεν μπορεί να διορθωθεί χάνεται· η εξαγωγή εξακολουθεί να εξάγει κάθε αρχείο που δεν αγγίζει η ζημιά.
job-window-not-extracted = Δεν εξήχθη: άλλαξε μετά την υπογραφή.
job-window-changed-title = Το { $name } άλλαξε μετά την υπογραφή του
job-window-dont-extract = Να μη γίνει εξαγωγή
job-window-extract-anyway = Εξαγωγή παρ' όλα αυτά
job-window-changed-warning = Ό,τι εξαγάγετε μπορεί να μην είναι αυτό που δημιούργησε ο υπογράφων.
job-window-already-there = Το { $name } υπάρχει ήδη
job-window-skip = Παράλειψη
job-window-keep-both = Διατήρηση και των δύο
job-window-replace = Αντικατάσταση
job-window-add-to-it = Προσθήκη σε αυτό
job-window-add-to-it-hint = Η «Προσθήκη σε αυτό» προσθέτει τα αρχεία σε αυτό και ρωτά για όσα έχει ήδη.
job-window-keep-both-hint = Η «Διατήρηση και των δύο» γράφει το { $name } δίπλα του.
# How long a job has left: "2 min left".
job-time-left = Χρόνος που απομένει: { $time }
job-window-open-folder = Άνοιγμα φακέλου
job-window-skipped = Παραλείφθηκε: η αρχειοθήκη έμεινε ως είχε.
job-window-done = Ολοκληρώθηκε
job-window-cancelled = Ακυρώθηκε
job-window-failed = { $title }: απέτυχε
job-window-some-failed = Ολοκληρώθηκε, αλλά { $failed ->
    [one] απέτυχε { $failed }
   *[other] απέτυχαν { $failed }
} από { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } από { $count }
job-window-results = Αποτελέσματα

## Password and overwrite prompts.

password-needed = Απαιτείται κωδικός πρόσβασης
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: το «{ $name }» είναι κρυπτογραφημένο.
password-this-job = Το BeeZip τον χρησιμοποιεί μόνο για αυτήν την εργασία και δεν τον αποθηκεύει ποτέ.
overwrite-Replace = Αντικατάσταση
overwrite-ReplaceAll = Αντικατάσταση όλων
overwrite-Skip = Παράλειψη
overwrite-SkipAll = Παράλειψη όλων
overwrite-Rename = Διατήρηση και των δύο
overwrite-already-in = Το { $name } υπάρχει ήδη στο { $archive }
overwrite-exists = Υπάρχει ήδη ένα αρχείο με αυτό το όνομα
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = Η «Αντικατάσταση» τοποθετεί το νέο αρχείο στη θέση του· η «Διατήρηση και των δύο» το προσθέτει με νέο όνομα, όπως «όνομα (1).txt».
overwrite-extracting-hint = Η «Διατήρηση και των δύο» το εξάγει με νέο όνομα, όπως «όνομα (1).txt».

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = όλα
bench-cell-all-threads = { $cell }, όλα τα νήματα
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } νήμα
   *[other] { $cell }, { $count } νήματα
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } δευτ.
bench-speed-across = Εμφανιζόμενη ταχύτητα
bench-compression-speed = Ταχύτητα συμπίεσης
bench-decompression-speed = Ταχύτητα αποσυμπίεσης
bench-codecs = Codec
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 νήμα · ■ ορισμένα νήματα · ◆ όλα τα νήματα
bench-empty = Κάθε κελί εμφανίζεται εδώ μόλις ολοκληρωθεί.
bench-axis-compression = Ταχύτητα συμπίεσης, MB/s (λογαριθμική κλίμακα)
bench-axis-decompression = Ταχύτητα αποσυμπίεσης, MB/s (λογαριθμική κλίμακα)
bench-axis-size = Μέγεθος μετά τη συμπίεση (το μικρότερο είναι ψηλότερα)
bench-tip-size = { $percent } του μεγέθους ({ $size })
bench-tip-compressing = Συμπίεση: { $speed }, { $memory } μνήμης
bench-tip-decompressing = Αποσυμπίεση: { $speed }, { $memory } μνήμης
bench-results = Αποτελέσματα μέτρησης επιδόσεων
bench-codec = Codec
bench-compressing = Συμπίεση
bench-decompressing = Αποσυμπίεση
bench-memory-compressing = Μνήμη συμπίεσης
bench-memory-decompressing = Μνήμη αποσυμπίεσης
bench-time = Χρόνος
# { $error } comes from the engine, in English.
bench-cell-failed = Απέτυχε: { $error }
bench-grid-default = Τα συνήθη codec και επίπεδα (περίπου 10 δευτερόλεπτα)
bench-grid-full = Κάθε codec σε κάθε επίπεδο (λίγα λεπτά)
bench-grid-threads = zstd και xz σε 1, 4 και όλα τα νήματα (64 MB, περίπου ένα λεπτό)
bench = Μέτρηση επιδόσεων
bench-pick-title = Μέτρηση επιδόσεων σε ένα αρχείο
bench-description = Κάθε codec συμπιέζει και αποσυμπιέζει ένα δείγμα στη μνήμη. Δεν γράφεται τίποτα.
bench-sample = Δείγμα
bench-sample-own = Του BeeZip: 8 MB κειμένου, JSON, κώδικα, δυαδικών πινάκων και τυχαίων byte
bench-sample-file = Ένα αρχείο, που διαβάζεται σε 16 τμήματα σε όλο του το μήκος
bench-file = Αρχείο
bench-cells-label = Κελιά
bench-cancelled = { $cells ->
    [one] Ακυρώθηκε μετά από { $cells } κελί, { $secs } δευτ.
   *[other] Ακυρώθηκε μετά από { $cells } κελιά, { $secs } δευτ.
}
bench-done = { $cells ->
    [one] { $cells } κελί σε { $secs } δευτ., σε { $cpus } λογικούς επεξεργαστές.
   *[other] { $cells } κελιά σε { $secs } δευτ., σε { $cpus } λογικούς επεξεργαστές.
}
bench-failed = { $count ->
    [one] Απέτυχε { $count }.
   *[other] Απέτυχαν { $count }.
}
bench-cell-of = Κελί { $cell } από { $count }: { $current }
bench-preparing = Προετοιμασία του δείγματος…

## About BeeZip, and the update banner.

about-notices-failed = Δεν ήταν δυνατή η φόρτωση των σημειώσεων. Το THIRD_PARTY_NOTICES.md βρίσκεται δίπλα στο BeeZip.exe.
about-loading = Φόρτωση…
about-checking = Έλεγχος…
about-up-to-date = Το BeeZip { $version } είναι η πιο πρόσφατη έκδοση.
about-available-download = Το BeeZip { $version } είναι διαθέσιμο: κάντε λήψη του από τη λωρίδα κάτω από τις καρτέλες.
about-available-install = Το BeeZip { $version } είναι διαθέσιμο: εγκαταστήστε το από τη λωρίδα κάτω από τις καρτέλες.
about-store = Το Microsoft Store διατηρεί ενημερωμένο αυτό το αντίγραφο του BeeZip.
about-check = Έλεγχος για ενημερώσεις
about-update-check = Έλεγχος ενημερώσεων
about-title = Πληροφορίες για το BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, δομή { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, δομή { $profile }, commit { $commit }.
about-license = Με άδεια χρήσης MIT ή Apache-2.0, κατ' επιλογή σας.
about-formats = Μορφές
about-read = Ανάγνωση
about-encrypt = Κρυπτογράφηση
about-codecs = Codec: { $codecs }. Κάθε μορφή μπορεί να διαιρεθεί σε τόμους («a.zip.001»…) και μια διαιρεμένη αρχειοθήκη ανοίγει από οποιοδήποτε τμήμα της.
about-notices = Σημειώσεις τρίτων
update-downloading-share = Λήψη… { $share }
update-downloading = Λήψη…
update-waiting = { $count ->
    [one] Αναμονή για την ολοκλήρωση μιας εργασίας…
   *[other] Αναμονή για την ολοκλήρωση { $count } εργασιών…
}
update-installing = Εγκατάσταση· το BeeZip κάνει επανεκκίνηση…
update-available = Το BeeZip { $version } είναι διαθέσιμο.
update-whats-new = Τι νέο υπάρχει
update-download = Λήψη
update-when-jobs-finish = Ενημέρωση όταν ολοκληρωθούν οι εργασίες
update-and-restart = Ενημέρωση και επανεκκίνηση

## Copy as CLI.

cli-no-clipboard = Δεν ήταν δυνατή η πρόσβαση στο Πρόχειρο. Επιλέξτε την παραπάνω γραμμή και αντιγράψτε την.
cli-copy-hint = Αντιγραφή της εντολής beezip που κάνει το ίδιο
cli-copy = Αντιγραφή ως CLI
cli-password-left-out = Ο κωδικός πρόσβασης παραλείπεται· η εντολή τον ζητά.

## The preview pane.

preview-too-big = Αυτή η εικόνα υπερβαίνει τα 16 MB και είναι πολύ μεγάλη για προεπισκόπηση. Κάντε εξαγωγή της για να την ανοίξετε.
preview-cancelled = Η προεπισκόπηση ακυρώθηκε.
preview-first-64k = Εμφανίζονται τα πρώτα 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Ορισμένα byte δεν ήταν UTF-8 και εμφανίζονται ως �.
preview-load-more = Φόρτωση περισσότερων
preview-sha256-no-clipboard = Επιλέξτε το SHA-256 και αντιγράψτε το.
preview-copy-sha256 = Αντιγραφή του SHA-256
preview-copy-sha256-hint = Αντιγραφή του SHA-256 του αρχείου
preview-select = Επιλέξτε ένα αρχείο για προεπισκόπηση.
preview-solid = Αυτή η αρχειοθήκη είναι συμπαγής: η προεπισκόπηση ενός αρχείου αποκωδικοποιεί όλα όσα είναι αποθηκευμένα πριν από αυτό στο μπλοκ του, κάτι που μπορεί να διαρκέσει λίγο.
preview-files = Προεπισκόπηση αρχείων

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Εντολές
palette-placeholder = Πληκτρολογήστε μια εντολή ή ενέργεια…
palette-no-match = Καμία εντολή δεν ταιριάζει.
# The list of what matches what was typed, for screen readers.
palette-matches = Προτάσεις
form-no-arguments = Αυτή η εντολή δεν δέχεται ορίσματα.
form-choose = Επιλογή…
form-default = Προεπιλογή
form-one-per-line = Ένα ανά γραμμή

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (διπλό κλικ για το προεπιλεγμένο πλάτος)
splitter-hint-height = { $label } (διπλό κλικ για το προεπιλεγμένο ύψος)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Ανοίγει αρχειοθήκες, μετακβαντικό (age1pq1…)
key-kind-classic = Ανοίγει αρχειοθήκες, κλασικό (age1…), για παλαιότερα εργαλεία age
key-kind-signing = Υπογράφει αρχειοθήκες (bzsig1…)
key-kind-short-post-quantum = Ανοίγει αρχειοθήκες, μετακβαντικό
key-kind-short-classic = Ανοίγει αρχειοθήκες, κλασικό
key-kind-short-signing = Υπογράφει αρχειοθήκες
key-kind-short-certificate = Πιστοποιητικό
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, εκδόθηκε από { $issuer }
contact-certificate-self = { $who }, αυτοϋπογεγραμμένο
contact-certificate-until = { $text }, έως { $day }
contact-certificate-expired = { $text }, έληξε στις { $day }
keys-sealed-windows = Τα ιδιωτικά κλειδιά φυλάσσονται σφραγισμένα από τα Windows για τον λογαριασμό σας και δεν φεύγουν ποτέ από αυτόν τον υπολογιστή, εκτός αν δημιουργήσετε αντίγραφο ασφαλείας τους.
keys-sealed-macos = Τα ιδιωτικά κλειδιά φυλάσσονται στην κλειδοθήκη σύνδεσης και δεν φεύγουν ποτέ από αυτό το Mac, εκτός αν δημιουργήσετε αντίγραφο ασφαλείας τους.
keys-sealed-other = Τα ιδιωτικά κλειδιά φυλάσσονται σε αρχεία που μπορείτε να διαβάσετε μόνο εσείς, όπως φυλάσσουν τα δικά τους τα age και ssh.
keys-no-clipboard-body = Κάντε κλικ στο παράθυρο και δοκιμάστε ξανά.
keys-backup-title = Αντίγραφο ασφαλείας του { $name }
keys-backup-description = Όποιος το έχει μπορεί να ανοίξει ό,τι ανοίγει το κλειδί ή να υπογράψει ως εσείς. Φυλάξτε το εκτός σύνδεσης, σε ασφαλές μέρος.
keys-private-copied = Το ιδιωτικό κλειδί αντιγράφηκε
keys-certificate-copied = Το πιστοποιητικό του { $name } αντιγράφηκε
keys-public-copied = Το δημόσιο κλειδί του { $name } αντιγράφηκε
keys-show-private-question = Εμφάνιση του ιδιωτικού κλειδιού του { $name };
keys-show-private-body = { $signing ->
    [yes] Όποιος το έχει μπορεί να ανοίξει ό,τι ανοίγει ή να υπογράψει ως εσείς.
   *[no] Όποιος το έχει μπορεί να ανοίξει ό,τι ανοίγει.
}
keys-show-it = Εμφάνιση
keys-delete-own-signing = Δεν θα μπορείτε να υπογράψετε ξανά με αυτό το κλειδί.
keys-delete-own = Οι αρχειοθήκες που ανοίγει μόνο αυτό το κλειδί δεν θα μπορούν πλέον να ανοίξουν.
keys-delete-contact = Οι αρχειοθήκες που δημιουργείτε δεν θα το προτείνουν.
keys-delete-question = Διαγραφή του { $name };
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, προστέθηκε στις { $date }
# { $reason } comes from the system, in English.
keys-refused = Οι υπογραφές του αναγνωρίζονται, αλλά οι αρχειοθήκες δεν μπορούν να κρυπτογραφηθούν για αυτό: { $reason }
keys-copy-certificate = Αντιγραφή του πιστοποιητικού του { $name }
keys-copy-public = Αντιγραφή του δημόσιου κλειδιού του { $name }
keys-copy-certificate-hint = Αντιγραφή του πιστοποιητικού (PEM)
keys-copy-public-hint = Αντιγραφή του δημόσιου κλειδιού, για κοινή χρήση
keys-backup-hint = Εμφάνιση του ιδιωτικού κλειδιού, για αντίγραφο ασφαλείας
keys-backup = Αντίγραφο ασφαλείας…
keys-delete-name = Διαγραφή του { $name }
keys-ready = Το { $name } είναι έτοιμο
keys-ready-signing = Επιλέξτε το στο «Υπογραφή με».
keys-ready-share = Μοιραστείτε το δημόσιο κλειδί του, ώστε άλλοι να μπορούν να κρυπτογραφούν για εσάς.
keys-make = Δημιουργία κλειδιού
keys-name-placeholder = Ένα όνομα, όπως Εργασία
keys-what-for = Χρήση
keys-make-button = Δημιουργία
keys-add = Προσθήκη κλειδιού ή πιστοποιητικού
filter-keys-certificates = Κλειδιά και πιστοποιητικά
keys-one-of-yours = Το { $name } είναι ένα από τα κλειδιά σας
keys-add-hint = Ένα δημόσιο κλειδί (age1…, age1pq1…, bzsig1…) ή το πιστοποιητικό κάποιου (.cer, .crt, .der, .pem) γίνεται επαφή· ένα ιδιωτικό κλειδί γίνεται δικό σας.
keys-whose = Σε ποιον ανήκει
keys-paste-instead = Επικόλληση αντί γι' αυτό
keys-key = Κλειδί
keys-paste-placeholder = Επικολλήστε εδώ το κλειδί ή το πιστοποιητικό
keys-from-file = Από αρχείο…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Για κρυπτογράφηση και υπογραφή
certificate-can-encrypt = Για κρυπτογράφηση
certificate-can-sign = Για υπογραφή
certificate-cant = Δεν μπορεί να χρησιμοποιηθεί
certificate-key-software = το ιδιωτικό του κλειδί βρίσκεται εδώ
certificate-key-smart-card = το ιδιωτικό του κλειδί βρίσκεται σε έξυπνη κάρτα
certificate-key-tpm = το ιδιωτικό του κλειδί βρίσκεται στο TPM
certificate-key-file = το ιδιωτικό του κλειδί βρίσκεται σε αρχείο
certificate-no-key = δεν υπάρχει ιδιωτικό κλειδί εδώ
certificate-untrusted = δεν είναι αξιόπιστο για το σύστημα
certificate-expired = έχει λήξει
certificates-list-failed = Δεν ήταν δυνατή η εμφάνιση των πιστοποιητικών: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Κανένα πιστοποιητικό στα «Προσωπικά» ή στα «Άλλα άτομα» δεν μπορεί να κρυπτογραφεί ή να υπογράφει.
certificates-none-macos = Κανένα πιστοποιητικό στην κλειδοθήκη σας δεν μπορεί να κρυπτογραφεί ή να υπογράφει.
certificates-none-other = Στο Linux, τα πιστοποιητικά προέρχονται από αρχεία: επιλέξτε ένα στο «Άτομα και κλειδιά».
certificates-title = Πιστοποιητικά
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Εκδότης: { $issuer }, { $algorithm }, έως { $date }
certificate-line-store = Εκδότης: { $issuer }, { $algorithm }, έως { $date }, χώρος αποθήκευσης: { $store }
certificate-store-other-people = Άλλα άτομα
certificate-store-personal = Προσωπικά
certificate-cant-encrypt = Δεν μπορεί να κρυπτογραφήσει: { $reason }
keys-yours = Τα κλειδιά σας
# { $sealed } says where the private keys are kept.
keys-yours-description = Κλειδιά για τα οποία μπορούν να κρυπτογραφηθούν αρχειοθήκες και κλειδιά που τις υπογράφουν. { $sealed }
keys-list-failed = Δεν ήταν δυνατή η εμφάνιση των κλειδιών σας: { $error }
keys-none = Κανένα κλειδί ακόμη.
keys-contacts = Επαφές
keys-contacts-description = Τα δημόσια κλειδιά και τα πιστοποιητικά άλλων ατόμων, κατά όνομα, για να κρυπτογραφείτε για αυτούς και να αναγνωρίζετε τις υπογραφές τους.
keys-no-contacts = Καμία επαφή ακόμη.
certificates-description = Τα πιστοποιητικά του συστήματος που μπορούν να κρυπτογραφούν ή να υπογράφουν αρχειοθήκες.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = διαδρομή που βγαίνει έξω με ..
skip-reason-outside-dest = εκτός προορισμού
skip-reason-links-disabled = οι συνδέσεις είναι απενεργοποιημένες
skip-reason-link-outside = σύνδεση που οδηγεί εκτός προορισμού
skip-reason-link-target-missing = λείπει ο στόχος της σύνδεσης
skip-reason-invalid-path = μη έγκυρη διαδρομή
skip-reason-unsupported = δεν υποστηρίζεται
skip-reason-unreadable = δεν είναι δυνατή η ανάγνωση
skip-reason-exists = υπάρχει ήδη
skip-reason-not-newer = δεν είναι νεότερο
skip-reason-blocked = αποκλείστηκε
skip-reason-link-failed = η δημιουργία της σύνδεσης απέτυχε
