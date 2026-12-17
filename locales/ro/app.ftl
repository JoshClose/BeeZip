# BeeZip's app, in Romanian (ro).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (ro): the words this translation uses throughout.
# archive → arhivă (arhive)
# entry → intrare (intrări)
# item (a file or folder, as Explorer counts them) → element (elemente)
# file → fișier
# folder → folder (foldere)
# extract → extragere / a extrage (as Explorer's "Extragere totală…")
# compress → comprimare / a comprima (as Windows' "Folder comprimat (arhivat)")
# add → adăugare / a adăuga
# open → deschidere / a deschide (Windows: "Deschidere cu")
# test → testare / a testa
# convert → conversie / a converti
# repair → reparare / a repara (the command, "Reparare")
# mend → a remedia (what recovery data does to damage); a mended archive is "reparată"
# rebuild (damaged parts) → a reconstrui
# recovery data → date de recuperare
# recovery key → cheie de recuperare
# password → parolă
# key → cheie (chei)
# public key → cheie publică; private key → cheie privată; signing key → cheie de semnare
# contact → persoană de contact (persoane de contact)
# certificate → certificat (certificate)
# certificate's subject → subiect
# fingerprint → amprentă
# signature / sign → semnătură / a semna, semnare; signer → semnatar
# encrypt / encrypted → a cripta / criptat; encrypt to someone → a cripta pentru cineva
# unlock → a debloca, deblocare
# way in → cale de acces (căi de acces)
# post-quantum / classic → post-cuantic / clasic
# overwrite → a suprascrie; replace → a înlocui
# skip → a omite, omitere
# leave out (a pattern) → a exclude
# job → operațiune (job window → fereastra operațiunii)
# version → versiune
# compact → a compacta, compactare
# cut short (an edit) → întreruptă
# cut back (to a version) → a readuce (la versiunea)
# in place → pe loc
# damaged / damage → deteriorat / deteriorare
# settings → setări (the page: Setări)
# preview → previzualizare
# preview pane → panou de examinare
# right-click menu → meniul contextual
# Explorer → Explorer de fișiere
# open as a folder → deschidere ca folder
# put in archive → includere în arhivă
# mark of the web → marcaj de descărcare (Mark of the Web)
# link → legătură (symbolic link → legătură simbolică; hard link → legătură fixă)
# solid → solidă (arhivă solidă)
# volume (of a split archive) → volum (volume); split (archive) → divizată
# compression level → nivel de comprimare
# codec → codec (codecuri)
# thread → fir de execuție (fire de execuție)
# benchmark → test de performanță
# tab → filă (file)
# drop (drag and drop) → a fixa; drag → a glisa
# read-only → doar în citire (as Windows' attribute)
# run (a program) → a executa, executare (as Windows' "Executare ca administrator")
# command line → linie de comandă
# This PC → Acest PC
# security key → cheie de securitate
# Projected File System → Projected File System din Windows (the feature's name, as Windows lists it)
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# AI → IA
# Buttons and menu items take Windows' noun forms ("Extragere", "Anulare", "Închidere"); the
# overwrite prompts' buttons take the imperative, as Windows' own file-conflict dialog does,
# and so does a "Don't …" button ("Nu deschideți"), as Windows' "Nu salvați" does.
# Address: the polite plural (dumneavoastră, written "dvs."), as Windows does. Quotation
# marks: „…”. A { $name } that would need a case gets a noun before it (arhiva { $name }).
# Numbers from 20 up take "de" before the noun (20 de fișiere): the plural category other.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip nu a putut găsi elementul.
error-UnsupportedFormat = BeeZip nu poate deschide acest tip de fișier.
error-UnsupportedOperation = BeeZip nu poate face acest lucru cu această arhivă.
error-PasswordRequired = Este necesară o parolă.
error-WrongPassword = Parola este greșită.
error-Corrupt = Arhiva este deteriorată.
error-OutsideSandbox = Locația se află în afara folderelor în care BeeZip are voie să scrie aici.
error-KeyRequired = Arhiva este criptată și nu există aici nimic care să o deschidă.
error-SignatureRequired = Arhiva nu este semnată de semnatarul cerut.
error-Conflict = Există deja ceva acolo.
error-LimitExceeded = Depășește una dintre limitele BeeZip.
error-Cancelled = Anulat.
error-BackendUnavailable = Ceva de care BeeZip are nevoie pentru aceasta nu este disponibil.
error-Io = Citirea sau scrierea unui fișier nu a reușit.
error-Unsafe = Unele intrări au fost omise: extragerea lor nu era sigură.
error-InvalidArgs = BeeZip a primit o cerere pe care nu o poate îndeplini.
error-Internal = A apărut o eroare în BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } intrare deteriorată ({ $what })
    [few] { $count } intrări deteriorate ({ $what })
   *[other] { $count } de intrări deteriorate ({ $what })
}
error-already-exists = `{ $path }` există deja
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } intrare nesigură a fost omisă
    [few] { $count } intrări nesigure au fost omise
   *[other] { $count } de intrări nesigure au fost omise
}; { $files ->
    [one] { $files } fișier extras în { $dest }
    [few] { $files } fișiere extrase în { $dest }
   *[other] { $files } de fișiere extrase în { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Intrarea `{ $entry }` nu a fost extrasă: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arhiva are date de recuperare, care pot remedia deteriorarea: { $command }
error-recovery-mends = { $error }. Arhiva este deteriorată în { $places ->
    [one] { $places } loc
    [few] { $places } locuri
   *[other] { $places } de locuri
} ({ $size }), iar datele de recuperare pot remedia deteriorarea: { $command }
error-recovery-mends-itself = { $error }. Datele de recuperare înseși sunt deteriorate în { $places ->
    [one] { $places } loc
    [few] { $places } locuri
   *[other] { $places } de locuri
}, iar ele pot remedia deteriorarea: { $command }
error-recovery-too-much = { $error }. Arhiva este deteriorată în { $places ->
    [one] { $places } loc
    [few] { $places } locuri
   *[other] { $places } de locuri
} ({ $size }), adică mai mult decât remediază datele de recuperare (cel mult { $most ->
    [one] { $most } loc
    [few] { $most } locuri
   *[other] { $most } de locuri
} sau o porțiune continuă de { $run }), deci deteriorarea nu poate fi remediată
error-recovery-too-much-itself = { $error }. Datele de recuperare înseși sunt deteriorate în { $places ->
    [one] { $places } loc
    [few] { $places } locuri
   *[other] { $places } de locuri
}, adică mai mult decât remediază datele de recuperare (cel mult { $most ->
    [one] { $most } loc
    [few] { $most } locuri
   *[other] { $most } de locuri
} sau o porțiune continuă de { $run }), deci deteriorarea nu poate fi remediată
error-recovery-no-damage = { $error }. Datele de recuperare nu găsesc nicio deteriorare în ceea ce acoperă, deci nu pot remedia această problemă

## The welcome screen, shown with no archive open.

welcome-drop-here = Fixați fișierele aici
welcome-drop-to-open = Fixați pentru a deschide
welcome-intro = Fixați o arhivă pentru a o răsfoi sau fișiere și foldere pentru a le pune într-o arhivă nouă. BeeZip citește zip, 7z, RAR, tar și fișiere comprimate, inclusiv arhive divizate.
welcome-open = Deschidere arhivă…
welcome-open-as-folder = Deschidere ca folder…
welcome-open-as-folder-title = Afișare arhivă ca folder pe care îl poate utiliza orice program
welcome-new = Arhivă nouă…
welcome-settings = Setări
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K afișează toate comenzile.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Deschideți arhivele cu BeeZip?
default-app-choose = Alegere BeeZip…
default-app-not-now = Nu acum
default-app-close = Închidere
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows vă permite să alegeți BeeZip pentru fiecare tip pe care îl utilizați, în pagina BeeZip din Setări.
default-app-windows-settings = Windows vă permite să alegeți BeeZip pentru fiecare tip pe care îl utilizați, în Setări → Aplicații → Aplicații implicite.
default-app-other = BeeZip devine aplicația pentru zip, 7z, tar și celelalte arhive pe care le citește.
default-app-macos = BeeZip devine aplicația pentru zip, 7z, tar și celelalte arhive pe care le citește. macOS vă poate cere să confirmați.
default-app-choosing = Se alege BeeZip
default-app-another = Altă aplicație

opening-title = Deschiderea arhivelor
opening-description = { $platform ->
    [windows] Aplicația cu care Explorer de fișiere deschide fiecare tip de arhivă.
    [macos] Aplicația cu care Finder deschide fiecare tip de arhivă.
   *[other] Aplicația cu care managerul de fișiere deschide fiecare tip de arhivă.
}
opening-now = În prezent
opening-checking = Se verifică…
opening-check-failed = Nu s-a putut verifica: { $error }
opening-unknown = Sistemul nu indică ce aplicație deschide fiecare tip.
opening-windows-asks = Windows întreabă
opening-no-app = Nicio aplicație
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip din Microsoft Store
opening-copy-in = BeeZip din { $folder }
opening-another-copy = Altă copie a BeeZip
opening-no-types = Niciun tip încă
opening-not-installed = Această copie a BeeZip nu este instalată, deci nu modifică tipurile de fișiere.
opening-default-apps = Aplicații implicite
opening-default-apps-title = Pagina BeeZip din Setările Windows, unde îl alegeți pentru fiecare tip
opening-with-beezip = Deschidere arhive cu BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Setări
settings-description = Modificările se salvează pe măsură ce le faceți.
settings-created-later = (se creează când modificați o setare)
settings-open-config = Deschidere config.toml
settings-opening-config = Se deschide config.toml
settings-show-in-folder = Afișare în folder
settings-showing-config = Se afișează config.toml
settings-done = Gata
settings-load-failed = Nu s-au putut citi setările: { $error }
settings-config-broken = config.toml nu poate fi utilizat, deci BeeZip folosește valorile implicite până când este reparat. Modificarea unei setări aici repară fișierul dacă acesta este încă un TOML valid.
settings-paths-none = Niciunul

settings-appearance = Aspect
settings-theme = Temă
settings-theme-hint = { $platform ->
    [macos] „Sistem” urmează modul luminos sau întunecat din macOS.
    [linux] „Sistem” urmează modul luminos sau întunecat al sistemului.
   *[windows] „Sistem” urmează modul luminos sau întunecat din Windows.
}
theme-system = Sistem
theme-light = Luminoasă
theme-dark = Întunecată

settings-language = Limbă
settings-language-system = { $platform ->
    [macos] La fel ca macOS ({ $name })
    [linux] La fel ca sistemul ({ $name })
   *[windows] La fel ca Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Aplicația, ferestrele operațiunilor, meniul din Explorer de fișiere și panoul de examinare. Linia de comandă rămâne în engleză.
   *[other] Aplicația. Linia de comandă rămâne în engleză.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Tradus de Claude (IA).
settings-language-correct = Sugerați o corectură
settings-language-pseudo = Pseudolimbă, pentru testare

settings-extracting = Extragere
settings-extract-overwrite = Un fișier există deja
overwrite-ask = Se întreabă
overwrite-always = Se înlocuiește
overwrite-newer = Se înlocuiește dacă copia din arhivă este mai nouă
overwrite-rename = Se păstrează ambele, iar cel nou se redenumește
overwrite-never = Se păstrează fișierul existent
settings-links = Legături
settings-links-hint = Dacă este dezactivată, legăturile simbolice și fixe dintr-o arhivă sunt omise.
settings-links-check = Se creează legăturile pe care le conține o arhivă
settings-motw = Marcaj de descărcare
settings-motw-hint = { $platform ->
    [macos] macOS verifică o aplicație marcată ca descărcată de pe internet înainte de prima deschidere.
   *[other] Windows avertizează înainte de a deschide fișiere marcate ca descărcate de pe internet.
}
settings-motw-all = { $platform ->
    [macos] Se păstrează pe fișierele extrase, ca în Archive Utility
   *[other] Se păstrează pe fișierele extrase, ca în Explorer de fișiere
}
settings-motw-none = Nu se păstrează
settings-names = Codificarea numelor
settings-names-hint = Pentru numele pe care o arhivă le stochează ca octeți: arhive zip fără indicatorul UTF-8 și arhive tar. Fiecare filă își poate alege propria codificare.
settings-threads = Fire de execuție
settings-extract-threads-hint = Pentru zip și xz. 0 înseamnă unul pe nucleu; 1 folosește unul singur.

settings-editing = Editare
settings-editing-description = Adăugarea de fișiere la o arhivă, din dialogul de adăugare sau cu beezip add.
settings-edit-overwrite = O intrare există deja

settings-creating = Creare
settings-create-threads-hint = 0 înseamnă unul pe nucleu.
settings-recovery = Date de recuperare
settings-recovery-hint = Pentru arhivele .bhive noi, din Arhivă nouă și din linia de comandă: permit comenzii Reparare să reconstruiască octet cu octet părțile deteriorate.
settings-codec = Codec pentru fișiere individuale
settings-codec-hint = Ce folosește beezip compress când nu se specifică un codec.

settings-levels = Niveluri de comprimare
settings-levels-description = { $platform ->
    [windows] Nivelul la care comprimă BeeZip când nu alegeți unul, de exemplu din meniul din Explorer de fișiere sau din linia de comandă. „Arhivă nouă” și „Adăugare fișiere” pornesc tot de la acesta. Mai mic înseamnă mai rapid; mai mare produce fișiere mai mici. Până când mutați un glisor, fiecare format își păstrează propriul nivel implicit.
   *[other] Nivelul la care comprimă BeeZip când nu alegeți unul, de exemplu din linia de comandă. „Arhivă nouă” și „Adăugare fișiere” pornesc tot de la acesta. Mai mic înseamnă mai rapid; mai mare produce fișiere mai mici. Până când mutați un glisor, fiecare format își păstrează propriul nivel implicit.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Pentru { $what }.
settings-levels-and = { $first }, precum și { $second }
settings-levels-files = fișierele { $list }
settings-levels-streams = fluxurile { $name }
settings-levels-archives = arhivele { $list }
settings-levels-default-of = Nivelul implicit pentru { $name } este { $level }.
level-default = { $level } (implicit)
level-reset = Readucere { $name } la valoarea implicită
level-reset-all-title = Revenire la valorile implicite
level-reset-title = Revenire la valoarea implicită, { $level }

settings-limits = Limite
settings-limits-description = Ce oprește bombele zip și arhivele scăpate de sub control. Un câmp gol readuce limita la valoarea implicită.
settings-expansion = Expandare
settings-expansion-hint = Cât poate crește cel mult o arhivă: dimensiunea dezarhivată raportată la dimensiunea comprimată.
settings-entries = Intrări
settings-entries-hint = Numărul maxim de intrări dintr-o arhivă.
settings-memory = Memorie pentru decodor
settings-memory-hint = În MB, pentru fiecare decodor.
settings-total = Dimensiune totală
settings-total-hint = Cât poate dezarhiva cel mult o operațiune, în octeți.
settings-unlimited = Nelimitat

settings-job-windows = Ferestrele operațiunilor
settings-job-windows-description = Meniul din Explorer de fișiere deschide câte una la fiecare clic: Extragere aici, Testare arhivă, Adăugare la…
settings-when-done = La final
settings-close-when-done = Se închide fereastra după o reușită în care nu s-a omis și nu s-a redenumit nimic

settings-store = Microsoft Store
settings-store-description = Microsoft Store menține actualizată această copie a BeeZip.
settings-store-local-cache = Aceste setări se află în folderul propriu al pachetului din Store, pe care Windows îl elimină când BeeZip este dezinstalat.
settings-updates = Actualizări
settings-updates-description = BeeZip cere de la GitHub cea mai nouă versiune. O actualizare se descarcă și se instalează doar când faceți clic pe ea.
settings-look-for-updates = Căutare actualizări
settings-updates-check = La pornirea BeeZip, cel mult o dată pe zi

settings-mcp = Server MCP
settings-mcp-description = Pentru beezip mcp, pe care îl utilizează asistenții IA. Opțiunile sale --root și --read-only au prioritate față de acestea.
settings-mcp-roots = Poate scrie în
settings-mcp-roots-hint = Câte un folder pe linie. Fără niciunul, asistenții pot citi arhive, dar nu pot scrie nimic.
settings-read-only = Doar în citire
settings-read-only-check = Se oferă doar comenzile care nu scriu

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Meniul din Explorer de fișiere
explorer-description = Elementele BeeZip din meniul contextual din Explorer de fișiere și panoul său de examinare, pentru contul dvs. Windows.
explorer-menu = Meniu
explorer-checking = Se verifică…
explorer-only-windows = Meniul din Explorer de fișiere există doar în Windows.
explorer-check-failed = Nu s-a putut verifica meniul: { $error }
explorer-installed-top = Instalat: elemente la nivelul principal
explorer-installed-submenu = Instalat: un submeniu „BeeZip”
explorer-installed-modern-dev = Instalat: meniul din Windows 11, ca pachet de dezvoltare
explorer-installed-modern = Instalat: meniul din Windows 11
explorer-from-store = Oferit de pachetul din Microsoft Store
explorer-not-installed = Neinstalat
explorer-other-store = BeeZip din Microsoft Store este și el instalat, deci Explorer de fișiere afișează două meniuri BeeZip. Dezinstalați unul dintre ele.
explorer-other-installer = BeeZip din programul de instalare sau o copie portabilă are și el un meniu, deci Explorer de fișiere afișează două meniuri BeeZip. Dezinstalați unul dintre ele sau eliminați-i meniul din Setările sale.
explorer-install-question = Adăugați BeeZip în meniul contextual din Explorer de fișiere?
explorer-install = Instalare
explorer-repair-question = Înregistrați din nou meniul BeeZip din Explorer de fișiere? Astfel se repară un meniu care nu mai funcționează.
explorer-repair = Reparare
explorer-remove-question = Eliminați BeeZip din meniul contextual din Explorer de fișiere? Aceste setări rămân, pentru când îl instalați din nou.
explorer-remove = Eliminare
explorer-cancel = Anulare
explorer-layout = Aspect
explorer-layout-modern-hint = Meniul propriu al Windows 11 afișează întotdeauna un submeniu.
explorer-layout-hint = Dacă este dezactivată, fiecare element se află la nivelul principal al meniului.
explorer-layout-check = Afișare elemente într-un submeniu „BeeZip”
explorer-items = Elemente
explorer-items-hint = Elementele pentru arhive apar doar pentru arhive.
explorer-preview = Panou de examinare
explorer-preview-store-hint = Panoul de examinare din Explorer de fișiere (Alt+P) listează conținutul arhivei pe care o selectați. Pachetul din Microsoft Store are întotdeauna previzualizarea sa, deci, dacă această opțiune este dezactivată, panoul afișează în schimb că previzualizările sunt dezactivate.
explorer-preview-hint = Panoul de examinare din Explorer de fișiere (Alt+P) listează conținutul arhivei pe care o selectați, chiar și acolo unde o altă aplicație deschide acel tip.
explorer-preview-check = Afișare conținut arhivă în panoul de examinare
explorer-preview-skipped = { $count ->
    [one] { $types } își păstrează previzualizarea de la altă aplicație.
    [few] { $types } își păstrează previzualizările de la altă aplicație.
   *[other] { $types } își păstrează previzualizările de la altă aplicație.
}
menu-item-open = Deschidere cu BeeZip
menu-item-open-folder = Deschidere ca folder
menu-item-extract-here = Extragere aici
menu-item-extract-folder = Extragere în „a\”
menu-item-extract-to = Extragere în…
menu-item-test = Testare arhivă
menu-item-close-folder = Închidere (pe un folder deschis)
menu-item-add-zip = Adăugare la „a.zip”
menu-item-add-bhive = Adăugare la „a.bhive”
menu-item-add-7z = Adăugare la „a.7z”
menu-item-add-tar-zst = Adăugare la „a.tar.zst”
menu-item-compress-to = Comprimare în…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Deschiderea acestei arhive cu parola sa necesită { $need } GB de memorie, mai mult de jumătate din cei { $total } GB ai acestui computer. Alte programe pot funcționa mai lent până la final.
memory-question-ask = Utilizați atât de multă memorie?
memory-use = Utilizare
memory-dont = Nu deschideți
update-store = Microsoft Store menține actualizată această copie a BeeZip.
update-not-built = Această compilare a BeeZip nu caută actualizări.
update-off = Căutarea actualizărilor este dezactivată în Setări.
update-portable = O copie portabilă a BeeZip nu instalează actualizări: descărcați noua versiune din banner.
update-none = Nu există nicio actualizare de instalat: căutați mai întâi actualizări.
# { $error } is the updater's own message, in English.
update-download-failed = Actualizarea la { $version } nu a putut fi descărcată: { $error }
update-install-failed = Actualizarea la { $version } nu a putut fi instalată: { $error }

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
duration-seconds = { $s } s
duration-minutes = { $m } min
duration-hours = { $h } h { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Temă: { $theme }
# Beside the theme in use now.
palette-current = curentă

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automat: UTF-8, altfel pagina de cod Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, SUA (437)
encoding-cp850 = DOS, Europa de Vest (850)
encoding-cp852 = DOS, Europa Centrală (852)
encoding-cp866 = DOS, chirilic (866)
encoding-cp932 = Japoneză, Shift-JIS (932)
encoding-euc-jp = Japoneză, EUC-JP
encoding-cp936 = Chineză simplificată, GBK (936)
encoding-gb18030 = Chineză simplificată, GB18030
encoding-cp950 = Chineză tradițională, Big5 (950)
encoding-cp949 = Coreeană (949)
encoding-cp874 = Thailandeză (874)
encoding-cp1250 = Windows, Europa Centrală (1250)
encoding-cp1251 = Windows, chirilic (1251)
encoding-cp1252 = Windows, Europa de Vest (1252)
encoding-cp1253 = Windows, greacă (1253)
encoding-cp1254 = Windows, turcă (1254)
encoding-cp1255 = Windows, ebraică (1255)
encoding-cp1256 = Windows, arabă (1256)
encoding-cp1257 = Windows, baltică (1257)
encoding-cp1258 = Windows, vietnameză (1258)
encoding-koi8-r = Chirilic, KOI8-R
encoding-koi8-u = Chirilic, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Chirilic (ISO 8859-5)
encoding-iso-8859-7 = Greacă (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Nu se poate citi { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } operațiune este în desfășurare. O anulați și ieșiți?
    [few] { $count } operațiuni sunt în desfășurare. Le anulați și ieșiți?
   *[other] { $count } de operațiuni sunt în desfășurare. Le anulați și ieșiți?
}
close-guard-close-question = { $count ->
    [one] { $count } operațiune este în desfășurare. O anulați și închideți?
    [few] { $count } operațiuni sunt în desfășurare. Le anulați și închideți?
   *[other] { $count } de operațiuni sunt în desfășurare. Le anulați și închideți?
}
close-guard-quit = Anulare și ieșire
close-guard-close = Anulare și închidere
close-guard-keep-working = Continuare

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Se citește { $name }
job-adding = Se adaugă { $name }
job-deleting = Se șterge { $name }
job-exporting = Se exportă { $name }
job-making = Se creează { $name }

## Buttons many dialogs share.

dialog-done = Gata
dialog-cancel = Anulare
dialog-close = Închidere
dialog-browse = Răsfoire…
dialog-dismiss = Ignorare

## A tab's name encoding.

encoding-as-settings = Ca în setări
encoding-hint = Pentru numele pe care o arhivă le stochează ca octeți: arhive zip fără indicatorul UTF-8 și arhive tar. Alegeți alta dacă numele arată greșit.
encoding-title = Codificarea numelor pentru { $name }
encoding-read-as = Citire nume ca

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Dezactivat
recovery-amount-suggested = { $amount } (sugerat)
# { $run } is a size: "31.2 MiB".
recovery-mends = remediază până la { $places ->
    [one] { $places } loc deteriorat
    [few] { $places } locuri deteriorate
   *[other] { $places } de locuri deteriorate
} sau o porțiune continuă de { $run }
recovery-mends-each-part = remediază până la { $places ->
    [one] { $places } loc deteriorat
    [few] { $places } locuri deteriorate
   *[other] { $places } de locuri deteriorate
} sau o porțiune continuă de { $run } în fiecare dintre { $parts ->
    [one] { $parts } parte
    [few] cele { $parts } părți
   *[other] cele { $parts } de părți
} ale sale
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Ultima editare nu este acoperită: o versiune a BeeZip fără date de recuperare a scris { $size }.
recovery-no-damage = Nicio deteriorare în ceea ce acoperă datele de recuperare.
recovery-damaged-own = { $count ->
    [one] Deteriorare în { $count } loc din datele de recuperare înseși
    [few] Deteriorări în { $count } locuri din datele de recuperare înseși
   *[other] Deteriorări în { $count } de locuri din datele de recuperare înseși
}
recovery-damaged = { $count ->
    [one] Deteriorare în { $count } loc ({ $size })
    [few] Deteriorări în { $count } locuri ({ $size })
   *[other] Deteriorări în { $count } de locuri ({ $size })
}
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; datele de recuperare pot remedia acest lucru.
recovery-damage-too-much = { $where }: mai mult decât remediază datele de recuperare (cel mult { $places ->
    [one] { $places } loc
    [few] { $places } locuri
   *[other] { $places } de locuri
} sau o porțiune continuă de { $run }).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } bloc din datele de recuperare înseși
    [few] { $count } blocuri din datele de recuperare înseși
   *[other] { $count } de blocuri din datele de recuperare înseși
}
repair-places = { $count ->
    [one] { $count } loc deteriorat ({ $size })
    [few] { $count } locuri deteriorate ({ $size })
   *[other] { $count } de locuri deteriorate ({ $size })
}
repair-places-and-own = { $places } și { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = S-a reparat pe loc { $name } (reconstruire: { $rebuilt })
repair-mended-into = S-a reparat { $name } în { $out } (reconstruire: { $rebuilt })
repair-couldnt-mend = Nu s-a putut repara { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } parte cu mai multe deteriorări decât remediază datele sale de recuperare a fost lăsată așa cum era
    [few] { $count } părți cu mai multe deteriorări decât remediază datele lor de recuperare au fost lăsate așa cum erau
   *[other] { $count } de părți cu mai multe deteriorări decât remediază datele lor de recuperare au fost lăsate așa cum erau
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = S-a readus { $name } la versiunea { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = s-a readus { $name } la versiunea { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } nu a necesitat reparare: datele de recuperare nu găsesc nicio deteriorare
repair-not-needed = { $name } nu a necesitat reparare

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Parolă
slot-recovery-key = Cheie de recuperare
slot-public-key = Cheie publică
slot-post-quantum-key = Cheie publică post-cuantică
slot-rsa-certificate = Certificat RSA
slot-ec-p256 = Certificat EC sau Acest PC (P-256)
slot-ec-p384 = Certificat EC (P-384)
slot-security-key = Cheie de securitate sau Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Acest PC
way-security-key = Cheie de securitate
way-ec-p256 = Certificat EC (P-256)

recipient-empty = Lipiți o cheie publică sau tastați numele unei persoane de contact.
recipient-private-key = Aceasta este o cheie privată: oricine o are poate deschide ce deschide ea. Lipiți în schimb cheia publică (age1…).
recipient-signing-key = Aceasta este o cheie de semnare (bzsig1…): verifică semnături, iar arhivele nu pot fi criptate pentru ea.
recipient-unknown = Nu este o cheie publică (age1… sau age1pq1…) și nici numele unei persoane de contact.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (a dvs.)

protection-only-here-this-pc = Acest PC o deschide doar pe acest computer. Adăugați și o parolă, o cheie de recuperare, o cheie de securitate sau cheia cuiva, ca să poată fi deschisă și în altă parte.
protection-only-here-hello = Windows Hello o deschide doar pe acest computer. Adăugați și o parolă, o cheie de recuperare, o cheie de securitate sau cheia cuiva, ca să poată fi deschisă și în altă parte.
protection-only-here-both = Acest PC și Windows Hello o deschid doar pe acest computer. Adăugați și o parolă, o cheie de recuperare, o cheie de securitate sau cheia cuiva, ca să poată fi deschisă și în altă parte.
protection-others-could-forge = Oricine o poate deschide ar putea crea și o arhivă pe care o deschide parola dvs.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Rezistă la computerele cuantice: fiecare cale de acces este post-cuantică.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Nu rezistă la computerele cuantice: { $names } folosește chei clasice.
    [few] Nu rezistă la computerele cuantice: { $names } folosesc chei clasice.
   *[other] Nu rezistă la computerele cuantice: { $names } folosesc chei clasice.
}

recovery-key-length = O cheie de recuperare are 48 de cifre; aceasta are { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Grupul { $group } ({ $digits }) conține o greșeală de tastare.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = { $bits ->
    [one] Aproximativ { $bits } bit: foarte slabă, se ghicește imediat.
    [few] Aproximativ { $bits } biți: foarte slabă, se ghicește imediat.
   *[other] Aproximativ { $bits } de biți: foarte slabă, se ghicește imediat.
}
strength-weak = { $bits ->
    [one] Aproximativ { $bits } bit: slabă. Patru cuvinte aleatorii sau mai multe sunt mai sigure.
    [few] Aproximativ { $bits } biți: slabă. Patru cuvinte aleatorii sau mai multe sunt mai sigure.
   *[other] Aproximativ { $bits } de biți: slabă. Patru cuvinte aleatorii sau mai multe sunt mai sigure.
}
strength-good = { $bits ->
    [one] Aproximativ { $bits } bit: bună.
    [few] Aproximativ { $bits } biți: bună.
   *[other] Aproximativ { $bits } de biți: bună.
}
strength-strong = { $bits ->
    [one] Aproximativ { $bits } bit: puternică.
    [few] Aproximativ { $bits } biți: puternică.
   *[other] Aproximativ { $bits } de biți: puternică.
}

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Se verifică Projected File System din Windows
folders-turning-on-projfs = Se activează Projected File System din Windows
folders-extracting-into = Se extrage { $name } într-un folder
folders-opening-as = Se deschide { $name } ca folder
folders-opening = Se deschide { $name }
folders-closing = Se închide { $name }
folders-pick-title = Deschidere ca folder
folders-left-out-links = { $count ->
    [one] { $count } legătură
    [few] { $count } legături
   *[other] { $count } de legături
}
folders-left-out-names = { $count ->
    [one] { $count } nume pe care Windows nu îl poate păstra
    [few] { $count } nume pe care Windows nu le poate păstra
   *[other] { $count } de nume pe care Windows nu le poate păstra
}
folders-left-out-unsafe = { $count ->
    [one] { $count } cale nesigură
    [few] { $count } căi nesigure
   *[other] { $count } de căi nesigure
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Nu se afișează: { $list }
    [few] Nu se afișează: { $list }
   *[other] Nu se afișează: { $list }
}
folders-open-already = Era deja deschisă, în { $path }
folders-opened-copy = O copie, extrasă în { $path }; „Închidere” o elimină
folders-opened-in = În { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Arhiva { $name } este deschisă ca o copie
folders-open-as-folder = Arhiva { $name } este deschisă ca folder
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] fișierul adăugat de dvs.
        [changed] fișierul modificat de dvs.
       *[both] fișierul adăugat sau modificat de dvs.
    }
    [few] { $whose ->
        [added] cele { $count } fișiere adăugate de dvs.
        [changed] cele { $count } fișiere modificate de dvs.
       *[both] cele { $count } fișiere adăugate sau modificate de dvs.
    }
   *[other] { $whose ->
        [added] cele { $count } de fișiere adăugate de dvs.
        [changed] cele { $count } de fișiere modificate de dvs.
       *[both] cele { $count } de fișiere adăugate sau modificate de dvs.
    }
}
# { $subject } is the phrase above.
folders-added-put = BeeZip a inclus { $subject } în { $archive }
folders-added-moved = BeeZip a mutat { $subject } în { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = BeeZip a mutat { $subject } în { $folder }, nu în { $archive }: { $why }
folders-added-deleted = BeeZip a șters { $subject }
folders-closed = S-a închis { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = S-a închis { $name }. { $line }
folders-closed-unchanged = S-a închis { $name }, dar arhiva nu s-a modificat
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Acest folder conține { $count } fișier adăugat de dvs. Închiderea elimină folderul.
        [changed] Acest folder conține { $count } fișier modificat de dvs. Închiderea elimină folderul.
       *[both] Acest folder conține { $count } fișier adăugat sau modificat de dvs. Închiderea elimină folderul.
    }
    [few] { $whose ->
        [added] Acest folder conține { $count } fișiere adăugate de dvs. Închiderea elimină folderul.
        [changed] Acest folder conține { $count } fișiere modificate de dvs. Închiderea elimină folderul.
       *[both] Acest folder conține { $count } fișiere adăugate sau modificate de dvs. Închiderea elimină folderul.
    }
   *[other] { $whose ->
        [added] Acest folder conține { $count } de fișiere adăugate de dvs. Închiderea elimină folderul.
        [changed] Acest folder conține { $count } de fișiere modificate de dvs. Închiderea elimină folderul.
       *[both] Acest folder conține { $count } de fișiere adăugate sau modificate de dvs. Închiderea elimină folderul.
    }
}
folders-item-changed = { $name } (modificat)
folders-item-gone = { $name } (șters)
folders-close-title = Închidere folder
folders-none-open = Nicio arhivă nu este deschisă ca folder.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Folderul { $name } a rămas deschis când BeeZip sau Windows s-a oprit ultima dată și acum este închis. Fișierele adăugate sau modificate de dvs. se află în { $where }.
folders-cleaned-several = { $count ->
    [one] { $count } folder a rămas deschis când BeeZip sau Windows s-a oprit ultima dată și acum este închis. Fișierele adăugate sau modificate de dvs. se află în { $where }.
    [few] { $count } foldere au rămas deschise când BeeZip sau Windows s-a oprit ultima dată și acum sunt închise. Fișierele adăugate sau modificate de dvs. se află în { $where }.
   *[other] { $count } de foldere au rămas deschise când BeeZip sau Windows s-a oprit ultima dată și acum sunt închise. Fișierele adăugate sau modificate de dvs. se află în { $where }.
}
folders-cleaned-one = Un folder a rămas deschis când BeeZip sau Windows s-a oprit ultima dată și acum este închis. Fișierele adăugate sau modificate de dvs. se află în { $where }.
folders-kept-title = S-au păstrat fișierele adăugate sau modificate de dvs.

job-extracting = Se extrage { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Se extrage { $what } din { $name }
job-extracting-items-from = { $count ->
    [one] Se extrage { $count } element din { $name }
    [few] Se extrag { $count } elemente din { $name }
   *[other] Se extrag { $count } de elemente din { $name }
}
job-measuring = Se măsoară { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Glisare în afara arhivei
drag-changed-since-signed = Arhiva s-a modificat după ce a fost semnată, deci fișierele ei nu sunt glisate în afară: extrageți-le de aici dacă le doriți totuși.
drag-too-big = Selecția are { $size }, mai mult decât limita de { $cap } a unei glisări: Explorer de fișiere ar înceta să răspundă până la extragerea completă. Extrageți-o de aici.

## Unlocking an encrypted archive.

unlock-kept = BeeZip menține această arhivă deblocată până când îi închideți fila și nu salvează niciodată ce tastați.

job-opening = Se deschide { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Se actualizează { $what } în { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Cheie de semnare BeeZip (ML-DSA-65 și Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = un algoritm pe care BeeZip nu îl cunoaște
# Whom a signature is from, inside the lines below.
signer-you = { $name } (dvs.)
signer-expired = { $name }, cu certificat expirat
signer-revoked = { $name }, cu certificat revocat
signer-unknown = un semnatar necunoscut
signer-own-key = { $name } (cheia dvs. de semnare)
signer-certificate = { $subject } (certificat)
signatures-changed = Modificată după semnare
signatures-unchecked = { $count ->
    [one] Semnată, dar semnătura nu a putut fi verificată
    [few] Semnată, dar semnăturile nu au putut fi verificate
   *[other] Semnată, dar semnăturile nu au putut fi verificate
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Semnată de { $signers }
signatures-signed-by-unchecked = { $count ->
    [one] Semnată de { $signers }; încă { $count } semnătură nu a putut fi verificată
    [few] Semnată de { $signers }; încă { $count } semnături nu au putut fi verificate
   *[other] Semnată de { $signers }; încă { $count } de semnături nu au putut fi verificate
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Semnătura sa este și ea eliminată. BeeZip se oferă apoi să o semneze din nou cu cheia dvs. { $keys }.
    [few] Cele { $count } semnături ale sale sunt și ele eliminate. BeeZip se oferă apoi să o semneze din nou cu cheia dvs. { $keys }.
   *[other] Cele { $count } de semnături ale sale sunt și ele eliminate. BeeZip se oferă apoi să o semneze din nou cu cheia dvs. { $keys }.
}
signatures-dropped = { $count ->
    [one] Semnătura sa este și ea eliminată: doar semnatarul o poate semna din nou.
    [few] Cele { $count } semnături ale sale sunt și ele eliminate: doar semnatarii o pot semna din nou.
   *[other] Cele { $count } de semnături ale sale sunt și ele eliminate: doar semnatarii o pot semna din nou.
}

keys-reading = Se citesc cheile dvs.
certificates-reading = Se citesc certificatele dvs.
certificate-expired-warning = certificatul său a expirat, ceea ce nu îl împiedică să deschidă arhiva
certificate-untrusted-warning = sistemul nu are încredere în certificatul său, ceea ce nu îl împiedică să deschidă arhiva

## Changing an archive.

edit-earlier-version = O versiune anterioară este doar în citire.
edit-reading = Se citește arhiva…
delete-question-one = Ștergeți { $name } din { $archive }?
delete-question = { $count ->
    [one] Ștergeți { $count } element din { $archive }?
    [few] Ștergeți { $count } elemente din { $archive }?
   *[other] Ștergeți { $count } de elemente din { $archive }?
}
rename-empty = Un nume nu poate fi gol.
rename-separator = Un nume nu poate conține / sau \.
rename-dots = Un nume nu poate fi { $name }.

## The Open dialog's file types.

filter-archives = Arhive
filter-all-files = Toate fișierele

## The main window.

app-not-archive = { $name } nu este o arhivă
app-not-archive-pack = BeeZip îl poate pune într-o arhivă nouă: fixați-l pe fereastră.
app-open-title = Deschidere arhivă
app-opening = Se deschide
app-update-title = Actualizare dintr-un folder
app-recovery-data-title = Adăugare date de recuperare
app-recovery-data-not-now = Arhiva { $name } nu poate primi date de recuperare acum.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Doar o arhivă .bhive are date de recuperare; { $name } este o arhivă { $format }.
app-still-reading = Arhiva { $name } încă se citește.
app-protection-title = Cine o poate deschide
app-protection-earlier = { $name } este o versiune anterioară: modificați cine poate deschide arhiva din fila proprie a acesteia.
app-protection-not-encrypted = { $name } nu este o arhivă .bhive criptată: nu are căi de acces de modificat.
app-sign-title = Semnare
app-sign-not-now = Arhiva { $name } nu poate fi semnată acum.
app-sign-only-bhive = Doar o arhivă .bhive poate fi semnată; { $name } este o arhivă { $format }.
app-drop-cant-edit = Arhiva { $name } nu poate fi editată: fixați fișierele pentru a le pune într-o arhivă nouă
app-drop-add = Fixați pentru a adăuga la { $name }
app-drop-open = Fixați o arhivă pentru a o deschide sau fișiere pentru a le pune într-o arhivă

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Deschidere arhivă…
palette-open-as-folder = Deschidere arhivă ca folder…
palette-new = Arhivă nouă…
palette-extract = Extragere { $name }…
palette-test = Testare { $name }
palette-open-folder = Deschidere { $name } ca folder
palette-add-files = Adăugare fișiere la { $name }…
palette-add-folder = Adăugare folder la { $name }…
palette-update = Actualizare { $name } dintr-un folder…
palette-rename = Redenumire în { $name }
palette-delete = Ștergere elemente selectate din { $name }
palette-convert = Conversie { $name }…
palette-info = Informații despre { $name }
palette-encoding = Codificarea numelor pentru { $name }…
palette-protection = Cine poate deschide { $name }…
palette-sign = Semnare { $name }…
palette-recovery-data = Adăugare date de recuperare la { $name }…
palette-repair = Reparare { $name }…
palette-close = Închidere { $name }
palette-bench = Test de performanță pentru codecuri…
palette-settings = Setări…
palette-about = Despre BeeZip

job-testing = Se testează { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Adăugare fișiere la { $name }
browser-pick-folder-title = Adăugare folder la { $name }
browser-test-damaged = Arhiva { $name } este deteriorată
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Toate intrările se pot citi în continuare.
browser-test-ok = Arhiva { $name } este în regulă
browser-test-checked = { $count ->
    [one] Verificat: { $count } intrare, { $size }.
    [few] Verificat: { $count } intrări, { $size }.
   *[other] Verificat: { $count } de intrări, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Cale
browser-up = Un nivel mai sus
browser-up-title = Un nivel mai sus (Backspace)
browser-listing-cancelled = Listarea a fost anulată.
browser-couldnt-open = Nu s-a putut deschide { $name }
browser-list-again = Listare din nou
browser-open-left = Deschide ce a rămas
browser-open-left-hint = Lipsește finalul acestei arhive. BeeZip poate totuși lista și extrage fișierele din ce există.
browser-opening = Se deschide { $name }…
browser-extract-title = Extragere (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extragere { $count } element
    [few] Extragere { $count } elemente
   *[other] Extragere { $count } de elemente
}
browser-extract-all = Extragere totală
browser-test-title = Testarea integrității arhivei
browser-test = Testare
browser-open-folder = Deschidere ca folder
browser-open-folder-title = Deschidere ca folder: Explorer de fișiere afișează fișierele arhivei și orice program le poate deschide
browser-info = Informații arhivă
browser-add-files = Adăugare fișiere…
browser-add-folder = Adăugare folder…
browser-update = Actualizare din folder…
browser-rename = Redenumire
browser-rename-title = Redenumire (F2)
browser-delete = Ștergere
browser-delete-title = Ștergere (Del)
browser-convert = Conversie…
browser-convert-title = Conversie în alt format…
browser-sign = Semnare…
browser-sign-title = Semnare sau eliminare semnături…
browser-resize-tree = Redimensionare arbore de foldere
browser-resize-preview = Redimensionare previzualizare
browser-items = { $count ->
    [one] { $count } element
    [few] { $count } elemente
   *[other] { $count } de elemente
}
browser-selected = { $count ->
    [one] { $count } element selectat
    [few] { $count } elemente selectate
   *[other] { $count } de elemente selectate
}
browser-version-of = Versiunea { $version } din { $versions }, doar în citire
browser-version = Versiunea { $version }, doar în citire
browser-cut-short = Ultima editare a fost întreruptă
browser-missing-volumes = Nu sunt prezente toate volumele
browser-short-volumes = Nu toate volumele sunt întregi
browser-incomplete = Incomplet: se afișează ce a rămas
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nu poate fi editată: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } în { $packed }{ $encrypted ->
    [yes] , criptată
   *[no] { "" }
}{ $solid ->
    [yes] , solidă
   *[no] { "" }
}

job-listing = Se listează { $name }
job-compacting = Se compactează { $name }
job-repairing = Se repară { $name }
job-reading-versions = Se citesc versiunile arhivei { $name }

## An archive's info.

info-reading = Se citește…
info-format = Format
info-version = Versiune
# After the version: "3 of 5, read-only".
info-read-only = , doar în citire
info-levels = Niveluri
info-entries = Intrări
info-entries-value = { $entries }: { $files ->
    [one] { $files } fișier
    [few] { $files } fișiere
   *[other] { $files } de fișiere
}, { $dirs ->
    [one] { $dirs } folder
    [few] { $dirs } foldere
   *[other] { $dirs } de foldere
}, { $links ->
    [one] { $links } legătură
    [few] { $links } legături
   *[other] { $links } de legături
}
info-size = Dimensiune
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, comprimat la { $packed } ({ $ratio })
info-methods = Metode
info-encryption = Criptare
# { $names } is yes when the names are encrypted too.
info-encryption-none = Niciuna
info-encryption-some = Unele intrări{ $names ->
    [yes] , inclusiv numele
   *[no] { "" }
}
info-encryption-all = Toate intrările{ $names ->
    [yes] , inclusiv numele
   *[no] { "" }
}
info-solid = Solidă
info-solid-blocks = { $solid ->
    [yes] Da
   *[no] Nu
} ({ $count ->
    [one] { $count } bloc
    [few] { $count } blocuri
   *[other] { $count } de blocuri
})
info-yes = Da
info-no = Nu
info-sfx = Autoextractibilă
info-volumes = Volume
info-missing-volumes = Volume lipsă
info-missing-volumes-hint = Fișierele care au fie și doar câțiva octeți în ele nu pot fi extrase. Restul pot.
info-short-volumes = Volume trunchiate
info-short-volumes-hint = Fișierele care au fie și doar câțiva octeți după finalul acestor volume nu pot fi extrase. Restul pot.
info-locked = Blocată
info-locked-value = Da, împotriva modificărilor
info-recovery-record = Înregistrare de recuperare
info-comment = Comentariu
info-note = Notă

## A .bhive's versions, in its info.

versions-of = { $version } din { $versions }
versions-repair-question = Reparați { $name }?
versions-repair-body = O editare a arhivei a fost întreruptă. BeeZip o readuce la versiunea { $version }, ultima completă, așa cum era înainte de acea editare. Ce a scris editarea se pierde.
versions-repair-body-size = O editare a arhivei a fost întreruptă. BeeZip o readuce la versiunea { $version }, ultima completă, așa cum era înainte de acea editare. Ce a scris editarea ({ $size }) se pierde.
versions-repair = Reparare
versions-repair-button = Reparare…
versions-cut-short = O editare a arhivei { $name } a fost întreruptă.
versions-cut-short-shown = BeeZip afișează versiunea { $version }, ultima completă. Datele lăsate de editare după ea ({ $size }) pot fi eliminate.
versions-cut-short-shown-earlier = BeeZip afișează versiunea { $version }, ultima completă. Datele lăsate de editare după ea ({ $size }) pot fi eliminate. Deschideți fila proprie a arhivei pentru a o repara.
versions-title = Versiuni
versions-description = Fiecare editare se adaugă la fișier și păstrează versiunea dinainte, care poate fi deschisă doar în citire până la compactarea arhivei.
versions-written = Data scrierii
versions-signed = Semnată
versions-open = Deschidere
versions-current = (curentă)
versions-not-recorded = Neînregistrată
versions-shown-here = Afișată aici
versions-open-current = Deschidere versiune curentă
versions-open-version = Deschidere versiunea { $version }
versions-open-version-title = Deschidere versiunea { $version }, doar în citire, într-o filă
versions-earlier-use = Versiunile anterioare ocupă
versions-compact = Compactare…
compact-title = Compactați { $name }?
compact-description = BeeZip o rescrie fără ceea ce folosesc doar versiunile ei anterioare. Versiunile pe care nu le păstrează nu mai pot fi deschise după aceea.
compact-description-size = BeeZip o rescrie fără ceea ce folosesc doar versiunile ei anterioare ({ $size } dacă nu păstrează niciuna). Versiunile pe care nu le păstrează nu mai pot fi deschise după aceea.
compact = Compactare
compact-keep = Versiuni anterioare de păstrat
compact-keep-none = Rămâne doar versiunea curentă.
compact-keep-some = { $count ->
    [one] Rămâne versiunea curentă, împreună cu cea dinaintea ei.
    [few] Rămâne versiunea curentă, împreună cu cele { $count } versiuni dinaintea ei.
   *[other] Rămâne versiunea curentă, împreună cu cele { $count } de versiuni dinaintea ei.
}
compact-recovery-own = Se păstrează cele existente: { $amount }
compact-recovery-none = Fără, ca acum
compact-recovery-off = Dezactivat: se elimină
compact-recovery-off-hint = Arhiva compactată nu are date de recuperare.
compact-recovery-own-hint = Un singur bloc pentru întreaga arhivă compactată, la aceeași cantitate.

## The tab strip.

tabs-label = Arhive deschise
tabs-open = Deschidere
tabs-open-title = Deschidere arhivă (Ctrl+O)
tabs-new = Arhivă nouă
tabs-new-title = Arhivă nouă (Ctrl+N)
tabs-commands = Comenzi
tabs-commands-title = Toate comenzile (Ctrl+K)

## The entry list's columns.

column-name = Nume
column-size = Dimensiune
column-packed = Comprimat
column-modified = Data modificării
column-method = Metodă
column-crc = CRC
column-encrypted = Criptat
column-name-sort = Sortare după nume
column-size-sort = Sortare după dimensiune
column-packed-sort = Sortare după dimensiunea comprimată
column-modified-sort = Sortare după data modificării
column-method-sort = Sortare după metodă
column-crc-sort = Sortare după CRC
column-encrypted-sort = Sortare după criptare
# { $share } is a percentage: "36%".
entries-packed-share = { $share } din dimensiunea sa
entries-loading = Se încarcă

## The folder tree.

tree-label = Foldere
tree-open = Extindere { $name }
tree-close = Restrângere { $name }
tree-failed = Nu s-a putut lista acest folder.

job-planning = Se planifică { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Ca în setări: { $value }

## The extract dialog.

extract-title = Extragere { $name }
extract = Extragere
extract-to-title = Extragere în
extract-show-plan = Afișare plan
extract-changed-since-signed = Arhiva { $name } s-a modificat după ce a fost semnată: ceea ce extrageți poate să nu fie ce a creat semnatarul.
extract-anyway = Extragere totuși
extract-destination = Destinație
extract-smart = Într-un folder numit după arhivă, dacă aceasta conține mai multe elemente
extract-all-entries = Toate intrările
extract-selected-none = Intrările selectate (niciuna selectată)
extract-selected = Intrările selectate ({ $count })
extract-existing = Fișiere existente
extract-overwrite-ask = Se întreabă de fiecare dată
extract-overwrite-always = Se înlocuiește
extract-overwrite-newer = Se înlocuiește dacă copia din arhivă este mai nouă
extract-overwrite-rename = Se păstrează ambele (cel nou se redenumește)
extract-overwrite-never = Se omite
extract-password-hint = Doar pentru intrările criptate.
extract-strip = Eliminare foldere
extract-strip-hint = Se elimină acest număr de foldere de la începutul fiecărei căi.
extract-links = Se creează legăturile simbolice care rămân în destinație
extract-plan-empty = Nu s-ar extrage nimic.
extract-plan = { $count ->
    [one] S-ar scrie { $count } intrare:
    [few] S-ar scrie { $count } intrări:
   *[other] S-ar scrie { $count } de intrări:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (omisă: { $why })

job-converting = Se convertește { $name } în { $output }
job-creating = Se creează { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Fără
level-name-fast = Rapid
level-name-balanced = Echilibrat
level-name-high = Ridicat
level-name-max = Maxim
level-note-none = Fără comprimare
level-note-fast = zstd 3: cel mai rapid
level-note-balanced = zstd 6: rapid și compact
level-note-high = LZMA2: mai mic, mult mai lent
level-note-max = LZMA2: cel mai mic, cel mai lent
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } este cel mai rapid, { $max } cel mai mic
# { $value } is a level, or a level's name.
create-default = Implicit: { $value }.
create-default-configured = Implicit: { $value }, din setări.
create-recovery-hint = Permit comenzii Reparare să reconstruiască octet cu octet părțile deteriorate ale arhivei.
create-recovery-hint-off = Permit comenzii Reparare să reconstruiască octet cu octet părțile deteriorate ale arhivei. Implicit: dezactivat.
create-recovery-hint-configured = Permit comenzii Reparare să reconstruiască octet cu octet părțile deteriorate ale arhivei. Implicit: { $amount }, din setări.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versiunea { $version })
convert-keep-ways = Se păstrează cine o poate deschide
convert-keep-ways-count = { $count ->
    [one] Se păstrează cine o poate deschide: { $count } cale de acces
    [few] Se păstrează cine o poate deschide: cele { $count } căi de acces
   *[other] Se păstrează cine o poate deschide: cele { $count } de căi de acces
}
create-no-inputs = Adăugați fișiere sau foldere de pus în arhivă.
create-no-output = Alegeți unde să fie salvată.
convert-drops-encryption-password = Arhiva { $name } este criptată: dați arhivei noi o parolă sau scrieți-i intrările fără parolă.
convert-drops-encryption-way = Arhiva { $name } este criptată: dați arhivei noi o cale de acces sau scrieți-i intrările necriptate.
convert-drops-encryption-format = Arhiva { $name } este criptată, iar formatul { $format } nu poate fi criptat: scrieți-i intrările fără parolă sau alegeți alt format.
create-weaker-zip = Criptarea zip lasă vizibile numele, dimensiunile și datele, iar parolele pot fi încercate rapid. O arhivă .bhive ascunde totul și face fiecare încercare lentă.
create-weaker-7z = Criptarea 7z nu observă octeții modificați, iar parolele pot fi încercate mai rapid. O arhivă .bhive ascunde totul și face fiecare încercare lentă.
create-use-bhive = Utilizare .bhive
inputs-add-files-title = Adăugare fișiere
inputs-add-folders-title = Adăugare foldere
inputs-label = Fișiere și foldere
inputs-list = Elemente de arhivat
inputs-empty = Adăugați fișiere sau foldere ori fixați-le aici.
inputs-remove = Eliminare { $name }
convert-title = Conversie { $name }
convert = Conversie
create = Creare
create-instead = În schimb, fișierele sunt puse într-o arhivă nouă.
convert-source = Sursă
create-save-as = Salvare ca
create-level = Nivel
create-solid = Comprimare împreună a fișierelor: arhivă mai mică, dar citirea unui singur fișier este mai lentă
create-threads-hint = Câmpul gol folosește setarea din configurație; 0 înseamnă unul pe nucleu.
create-password-hint = Lăsați gol pentru a nu cripta.
create-zipcrypto = ZipCrypto (slab, pentru instrumente vechi)
create-encrypt-names = Se criptează și numele fișierelor
convert-who-can-open = Cine o poate deschide
convert-keeps-ways-hint = Arhiva nouă se deschide la fel ca { $name }. „Cine o poate deschide” modifică acest lucru ulterior.
convert-new-ways = Căi de acces noi, alese mai jos
convert-decrypt = Se scriu fără parolă intrările criptate din { $name }
convert-or-password = Sau dați arhivei noi o parolă mai sus.
convert-or-way = Sau dați arhivei noi o cale de acces mai sus.
convert-cant-encrypt = Formatul { $format } nu poate fi criptat.
create-volumes = Divizare în volume
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = O dimensiune precum 100m, 4g sau 700MB. Gol pentru un singur fișier.
create-volumes-none = Fără
create-exclude = Excludere
create-exclude-hint = Câte un model pe linie, de exemplu *.tmp sau node_modules.

job-adding-to = Se adaugă la { $name }
job-checking = Se verifică { $name }
job-updating = Se actualizează { $name }

## Adding files to an archive.

edit-overwrite-ask = Se întreabă de fiecare dată
edit-overwrite-always = Se înlocuiește intrarea din arhivă
edit-overwrite-newer = Se înlocuiește dacă fișierul este mai nou
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Se păstrează ambele, iar cel nou se adaugă ca „nume (1)”
edit-overwrite-never = Se omite fișierul
add-no-inputs = Adăugați fișiere sau foldere de pus în ea.
add-password-names = Tastați parola arhivei: numele ei sunt criptate.
add-password-new = Tastați o parolă pentru fișierele noi sau nu le criptați.
add-names-encrypted-hint = Numele din arhivă sunt criptate, deci fișierele noi primesc parola ei.
add-unencrypted-hint = Fișierele noi sunt adăugate necriptate, alături de cele criptate.
add-encrypt = Se criptează fișierele noi
add-title = Adăugare la { $name }
add = Adăugare
add-into = În folderul
add-into-hint = Un folder din arhivă; gol pentru nivelul principal. Se creează dacă nu există.
add-into-top = Nivelul principal al arhivei
add-already-there = Există deja
add-already-there-hint = Când arhiva are o intrare cu calea unui fișier.
add-method-hint = Pentru fișierele noi.
add-level-whole = Întreaga arhivă este comprimată din nou la acest nivel.
add-level-own = Nivelul propriu al arhivei, { $level }.
add-protection = Protecție
add-protection-hint = Fișierele noi sunt criptate ca restul și aceleași căi de acces le deschid. Pentru a modifica cine o poate deschide, utilizați „Cine o poate deschide”.
add-drops-signatures = { $count ->
    [one] Adăugarea modifică ce conține, deci semnătura sa este eliminată. Semnați-o din nou aici.
    [few] Adăugarea modifică ce conține, deci cele { $count } semnături ale sale sunt eliminate. Semnați-o din nou aici.
   *[other] Adăugarea modifică ce conține, deci cele { $count } de semnături ale sale sunt eliminate. Semnați-o din nou aici.
}
add-sign-hint = Semnați arhiva după ce fișierele sunt adăugate.

## Updating an archive from a folder.

update-title = Actualizare { $name } dintr-un folder
update-no-folder = Alegeți folderul din care se actualizează.
update-nothing = Nimic de actualizat: arhiva corespunde folderului.
update-new = Nou
update-changed = Modificat
update-unchanged = Nemodificat
update-gone = Lipsă
update-description = Fișierele noi sunt adăugate, iar cele modificate sunt înlocuite. Restul arhivei rămâne neatins.
update = Actualizare
update-folder = Folder
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Fișierele sale se află în arhivă sub { $path }/, așa cum le stochează „Adăugare folder”.
update-folder-placeholder = Folderul de pe disc
update-into-hint = Folderul din arhivă la care a fost adăugat; gol pentru nivelul principal.
update-changes = Modificări
update-remove = Se elimină fișierele care lipsesc
update-content = Se compară conținutul (mai lent)
update-content-hint = Un fișier este considerat modificat dacă octeții săi diferă.
update-time-hint = Un fișier este considerat modificat dacă dimensiunea sau ora modificării diferă.
update-protection-hint = Fișierele noi sunt criptate ca restul și aceleași căi de acces le deschid.
update-drops-signatures = { $count ->
    [one] Actualizarea modifică ce conține, deci semnătura sa este eliminată. Semnați-o din nou aici.
    [few] Actualizarea modifică ce conține, deci cele { $count } semnături ale sale sunt eliminate. Semnați-o din nou aici.
   *[other] Actualizarea modifică ce conține, deci cele { $count } de semnături ale sale sunt eliminate. Semnați-o din nou aici.
}
update-sign-hint = Semnați arhiva după actualizare.
update-plan = Ce s-ar modifica
update-checking = Se verifică { $name }…
update-more = { $count ->
    [one] Încă { $count } modificare
    [few] Încă { $count } modificări
   *[other] Încă { $count } de modificări
}

job-deleting-from = Se șterge din { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Se redenumește { $what } în { $name }

sign-again-deleting = Ștergerea i-a eliminat semnăturile. O semnați din nou?
sign-again-renaming = Redenumirea i-a eliminat semnăturile. O semnați din nou?
delete-cant-undo = Această acțiune nu poate fi anulată.
rename-question = Redenumiți { $from } în { $to }?
rename-new-name = Nume nou pentru { $name }

## A file opened from an archive and changed in its app.

changed-title = Fișierul { $name } a fost modificat
changed-question = Actualizați fișierul în { $name }?

## A program opened from an archive.

run-title = Executați { $name } din { $archive }?
run-description = Programele din arhive vă pot afecta computerul. Windows îl verifică mai întâi, ca pe o descărcare.
run = Executare

folders-list = Foldere deschise
folders-heading = Deschise ca foldere
folders-copy-of = O copie a arhivei { $archive }
folders-open-name = Deschidere { $name }
folders-open-in-explorer = Deschidere { $path } în Explorer de fișiere
folders-open = Deschidere
folders-close-name = Închidere { $name }
folders-close-hint = Închidere: folderul dispare
folders-closing-busy = Se închide…
folders-offer-title = Deschidere { $name } ca folder
folders-offer-description = Windows poate afișa arhivele ca foldere cu Projected File System, o caracteristică opțională. O activați? (Windows cere permisiunea.)
folders-extract-instead = Extragere în schimb
folders-turn-on = Activare
folders-offer-note = „Extragere în schimb” pune o copie a arhivei în folder: ocupă spațiu pe disc, iar „Închidere” o elimină.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows trebuie mai întâi repornit
folders-no-projfs-restart = Projected File System este activat și afișează arhivele ca foldere după ce Windows repornește. În schimb, BeeZip poate extrage o copie a arhivei { $name } în folder.
folders-no-projfs-declined-title = Projected File System nu a fost activat
folders-no-projfs-declined = Windows nu a primit permisiunea să îl activeze. În schimb, BeeZip poate extrage o copie a arhivei { $name } în folder.
folders-no-projfs-unsupported-title = Această versiune de Windows nu poate afișa arhivele ca foldere
folders-no-projfs-unsupported = Projected File System nu este disponibil aici. În schimb, BeeZip poate extrage o copie a arhivei { $name } în folder.
folders-no-projfs-failed-title = Nu s-a putut utiliza Projected File System
folders-no-projfs-failed = În schimb, BeeZip poate extrage o copie a arhivei { $name } în folder.
folders-copy-note = Copia ocupă spațiu pe disc, iar „Închidere” o elimină.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arhivă
folders-move-title = Mutați fișierele din { $name } în
folders-close-question = Închideți { $name }?
folders-keep = Păstrare
folders-put = Includere în arhivă
folders-move = Mutare…
folders-your-files = Fișierele dvs.
folders-more = și încă { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] „Păstrare” îl pune în „{ $folder }”, lângă folder. „Mutare…” îl pune într-un folder ales de dvs.
    [few] „Păstrare” le pune în „{ $folder }”, lângă folder. „Mutare…” le pune într-un folder ales de dvs.
   *[other] „Păstrare” le pune în „{ $folder }”, lângă folder. „Mutare…” le pune într-un folder ales de dvs.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] „Includere în arhivă” îl include în { $archive } și scoate din ea ce s-a șters din folder.
        [few] „Includere în arhivă” le include în { $archive } și scoate din ea ce s-a șters din folder.
       *[other] „Includere în arhivă” le include în { $archive } și scoate din ea ce s-a șters din folder.
    }
   *[no] { $count ->
        [one] „Includere în arhivă” îl include în { $archive }.
        [few] „Includere în arhivă” le include în { $archive }.
       *[other] „Includere în arhivă” le include în { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Lăsați gol pentru a nu seta o parolă.
password-hide = Ascundere parolă
password-show = Afișare parolă
password-suggest = Sugerare parolă
password-suggest-hint = Șase cuvinte aleatorii: aproximativ 77 de biți
password-cost = Costul ghicirii
password-cost-standard = Standard: aproximativ 0,3 s pentru deschidere, necesită 1 GB de memorie
password-cost-strong = Puternic: aproximativ 1 s pentru deschidere, necesită 2 GB de memorie
filter-certificates = Certificate
filter-certificates-with-keys = Certificate cu chei
recipients-pick-title = Criptare pentru certificate
recipients-label = Persoane și chei
recipients-hint = Criptați pentru cheia publică sau certificatul cuiva: persoana respectivă o deschide cu cheia sa privată.
recipients-chips = Criptată pentru
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… sau age1pq1… ori numele unei persoane de contact
recipients-input = Cheie publică sau persoană de contact
recipients-add-contact = Adăugare persoană de contact
recipients-add-contact-option = Adăugare persoană de contact…
recipients-add-certificate = Adăugare certificat
recipients-add-certificate-option = Adăugare certificat…
certificate-file = Fișier de certificat…
protection-recovery-key = Se creează o cheie de recuperare: 48 de cifre care o deschid când toate celelalte eșuează, afișate o singură dată
protection-this-pc = Acest PC o poate deschide, cu o cheie din TPM-ul său care nu îl părăsește niciodată
protection-pin = PIN pentru Acest PC
protection-pin-placeholder = Un PIN (opțional)
protection-pin-hint = TPM-ul protejează PIN-ul împotriva ghicirii. Fără PIN, oricine este conectat la acest PC cu contul dvs. o poate deschide.
protection-security-key = O cheie de securitate o poate deschide: Windows cere o atingere
protection-windows-hello = Windows Hello o poate deschide: fața, amprenta sau PIN-ul dvs., doar pe acest PC
sign-with-pick-title = Semnare cu un fișier de certificat
sign-with = Semnare cu
sign-with-hint = O semnătură arată cine a creat arhiva și că nimic din ea nu s-a schimbat de atunci.
sign-with-chips = Semnată cu
sign-with-none = Nicio cheie de semnare: creați una în Setări
sign-with-dont = Fără semnare
sign-with-add = Adăugare semnatar…

job-reading-who-can-open = Se citește cine poate deschide { $name }
job-removing-way = Se elimină o cale de acces la { $name }
job-adding-ways = Se adaugă căi de acces la { $name }
job-new-key = Se creează o cheie nouă pentru { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Creare cheie nouă
new-key-description = Fiecare fișier este sigilat din nou cu o cheie nouă și fiecare cale de acces este reconstruită, astfel încât cine a păstrat vechea cheie nu poate deschide versiunile ulterioare.
new-key-recipients = Reconstruiți căile de acces ale acestor persoane? Arhiva spune cine sunt, dar oricine i-a deținut cheia ar fi putut modifica acest lucru: verificați fiecare cheie sau certificat.
new-key-recipients-list = Destinatari
new-key-recipient-own = { $way }, cheia dvs. { $name }
new-key-recipient-contact = { $way }, persoana de contact { $name }
new-key-certificate = Aici se cunoaște doar subiectul certificatului, așa cum îl indică arhiva: verificați cu proprietarul său înainte de a-l reconstrui.
new-key-password-hint = { $count ->
    [one] Tastați din nou parola sau una nouă: cea veche nu poate fi recitită. Lăsați gol pentru a elimina parola.
    [few] Tastați din nou parola sau una nouă: cea veche nu poate fi recitită. Arhiva are { $count } parole; cheia nouă are una. Lăsați gol pentru a elimina parola.
   *[other] Tastați din nou parola sau una nouă: cea veche nu poate fi recitită. Arhiva are { $count } de parole; cheia nouă are una. Lăsați gol pentru a elimina parola.
}
new-key-recovery-key = Cheia de recuperare este înlocuită cu una nouă, afișată o singură dată: cea veche nu mai funcționează.
new-key-security-key = Fiecare cheie de securitate necesită o atingere.
new-key-windows-hello = Windows Hello vă cere fața, amprenta sau PIN-ul.
new-key-this-pc = Acest PC vă poate cere PIN-ul.
new-key-keep-portable = Păstrați cel puțin o cale de acces care funcționează pe alt computer.
who-remove-question = Eliminați { $way } din { $name }?
who-remove-body = Nu va mai deschide arhiva. Cineva care a deschis-o anterior i-ar fi putut păstra cheia: o cheie nouă îl împiedică să deschidă versiunile ulterioare.
remove = Eliminare
who-title = Cine poate deschide { $name }
who-new-key-hint = Sigilarea întregului conținut cu o cheie nouă
who-new-key = Cheie nouă…
who-add-to-archive = Adăugare la arhivă
who-add-way = Adăugare cale de acces…
who-reading = Se citește…
who-ways = Căi de acces
who-your-key = (cheia dvs. { $name })
who-contact = (persoana de contact { $name })
who-this-pc-only = Doar pe acest PC.
who-post-quantum = Post-cuantică.
who-classic = Clasică: un computer cuantic ar putea-o deschide.
who-last-stays = Ultima cale de acces care funcționează pe alt computer rămâne
who-resists-quantum = Rezistă la computerele cuantice: fiecare cale de acces este post-cuantică.
who-doesnt-resist-quantum = Nu rezistă la computerele cuantice: unele căi de acces folosesc chei clasice.
who-removing-note = Eliminarea unei căi de acces nu înseamnă retragerea ei: cineva care a deschis arhiva anterior i-ar fi putut păstra cheia. O cheie nouă îl împiedică să deschidă versiunile ulterioare.
who-add-password = Adăugare parolă
who-add-password-hint = Lăsați gol pentru a nu adăuga o parolă.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Utilizare cheie de securitate sau Windows Hello
unlock-use-this-pc = Utilizare Acest PC sau certificatul dvs.
unlock-use-certificate = Utilizare certificatul dvs.
unlock-use-key = Utilizare cheia dvs.
unlock-use-password = Utilizare parolă
unlock-use-recovery-key = Utilizare cheie de recuperare
unlock-note-security-key = Windows cere o atingere, un PIN sau fața dvs.
unlock-note-pin = Windows poate cere un PIN.
unlock-with-this-pc = Deblocare cu Acest PC
unlock-pin-warning = Windows blochează TPM-ul pentru câteva ore după mai multe PIN-uri greșite. Dacă nu sunteți sigur, deschideți arhiva în alt mod.
unlock = Deblocare
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arhiva este criptată.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Arhiva nu s-a deschis: { $reason }
unlock-failed = Arhiva nu s-a deschis. Încercați din nou sau altă cale de acces.
unlock-recovery-key-hint = 48 de cifre, în 8 grupuri de câte 6.
unlock-here = Pe acest computer
unlock-elsewhere = Alte căi de acces
unlock-not-here = { $way }: nu pe acest computer
unlock-this-job = BeeZip folosește ce tastați doar pentru această operațiune și nu salvează niciodată aceste date.

job-signing = Se semnează { $name }
job-removing-signatures = Se elimină semnăturile din { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Cheie de recuperare BeeZip pentru { $name }
recovery-key-sheet-opens = Deschide { $path } când toate celelalte căi de acces eșuează.
recovery-key-sheet-keep-away = Oricine o are poate deschide arhiva: păstrați-o într-un loc sigur, departe de arhivă.
recovery-key-sheet-keep = Oricine o are poate deschide arhiva: păstrați-o într-un loc sigur.
recovery-key-copied = S-a copiat. Lipiți-o într-un loc sigur înainte de a copia altceva.
recovery-key-no-clipboard = Nu s-a putut accesa clipboardul. Selectați cheia și copiați-o.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = Cheie de recuperare { $name }.txt
recovery-key-saved = S-a salvat în { $path }. Păstrați fișierul altundeva decât lângă arhivă.
recovery-key-saving = Se salvează cheia de recuperare
recovery-key-printed = S-a trimis la imprimantă. Păstrați pagina într-un loc sigur.
recovery-key-title = Cheia dvs. de recuperare
recovery-key-description = Deschide { $name } când toate celelalte căi de acces eșuează. BeeZip o afișează doar acum și nu o păstrează.
recovery-key-copy = Copiere
recovery-key-save = Salvare…
recovery-key-print = Imprimare…
recovery-key-keep-hint = Oricine o are poate deschide arhiva. Păstrați-o departe de arhivă: pe hârtie sau într-un manager de parole.
recovery-key-noted = Am notat-o

## Signing a .bhive.

sign-title = Semnare { $name }
sign-description = O semnătură arată cine a creat conținutul și că nimic nu s-a schimbat de atunci. Modificarea celor care o pot deschide păstrează semnăturile; modificarea fișierelor ei le elimină.
sign = Semnare
sign-its-signatures = Semnăturile sale
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Eliminare semnătură: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Cheile dvs. care au semnat-o deja: { $names }.

job-adding-contact = Se adaugă { $name } la persoanele dvs. de contact

## A .bhive's signatures.

signature-status-valid = Validă
signature-status-changed = Nu corespunde: arhiva s-a modificat după ce a fost semnată
signature-status-unknown-algorithm = Nu a putut fi verificată: un algoritm pe care BeeZip nu îl cunoaște
signature-status-not-checked = Nu a putut fi verificată
contact-added = { $name } este o persoană de contact
contact-added-body = De acum, semnăturile sale afișează numele acesteia.
contact-adding = Se adaugă persoana de contact
contact-name = Numele persoanei de contact
contact-name-placeholder = Numele său
contact-add = Adăugare la persoanele de contact
signature-check-certificate = Sistemul nu are încredere în acest certificat. Verificați amprenta sa, { $fingerprint }, cu semnatarul, la telefon sau în persoană, înainte de a-l adăuga.
signature-check-fingerprint = Verificați amprenta cu semnatarul, la telefon sau în persoană, înainte de a-l adăuga.
signatures-title = Semnăturile de pe { $name }
signature-signed-by = Semnată de
signature-certificate-for = Certificat pentru
signature-as-certificate-says = { $subject }, conform certificatului
signature-status = Stare
signature-known = Cunoscut
signature-not-known = Nu: nu este cheia dvs., cheia unei persoane de contact sau un certificat în care are încredere sistemul
signature-fingerprint = Amprentă
signature-certificate-fingerprint = Amprenta certificatului
signature-issued-by = Emis de
signature-algorithm = Algoritm
signature-algorithm-post-quantum = { $name }, post-cuantic
signature-signed-at = Data semnării
signature-claimed = { $time }, conform semnatarului: nedovedit
signature-note = Notă
# { $note } comes from the engine, in English.
signature-cant-add = Nu poate fi adăugat la persoanele de contact: { $note }.
signature-untrusted = Sistemul nu are încredere în acest certificat. Verificați amprenta cu semnatarul înainte de a avea încredere în ce a semnat.
signature = Semnătură
signature-line-certificate-for = certificat pentru { $subject }
signature-details = Detalii…

job-adding-recovery-data = Se adaugă date de recuperare la { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Arhiva { $name } pare deteriorată. Datele sale de recuperare pot remedia deteriorarea.
damage-looks-because = Arhiva { $name } pare deteriorată: { $message }. Datele sale de recuperare pot remedia deteriorarea.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Ce nu se poate remedia se pierde: { $message }.
damage-reads-in-full = Toate intrările se pot citi în continuare integral.
damage-uncovered = Arhiva { $name } este deteriorată într-o zonă pe care datele de recuperare nu o acoperă.
damage-uncovered-because = Arhiva { $name } este deteriorată într-o zonă pe care datele de recuperare nu o acoperă: { $message }.
damage = Deteriorare
repair-button = Reparare…
damage-has-recovery-data = Are date de recuperare, care pot remedia deteriorarea.
recovery-remove-question = Eliminați datele de recuperare din { $name }?
recovery-remove-body = BeeZip rescrie arhiva fără ele, ca la compactare. „Reparare” nu mai poate remedia ulterior deteriorările acesteia.
recovery-none = Fără
recovery-add-button = Adăugare date de recuperare…
recovery-remove-hint = Rescrierea arhivei fără datele de recuperare
recovery-remove-button = Eliminare…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Acestea { $mends }; { $before } → { $after }.
recovery-added = S-au adăugat date de recuperare la { $name }
recovery-add-title = Adăugare date de recuperare la { $name }
recovery-add-description = Datele de recuperare permit comenzii Reparare să reconstruiască octet cu octet părțile deteriorate ale arhivei. Sunt adăugate la sfârșitul fișierului, deci nu necesită parolă, păstrează semnăturile și nu adaugă nicio versiune.
recovery-adding = Se adaugă…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Are acum date de recuperare: { $line }. Ce adăugați acoperă întreaga arhivă; datele existente rămân până la compactarea arhivei.
recovery-amount = Cantitate
recovery-amount-hint = O proporție din dimensiunea arhivei. Mai multe date remediază mai multe deteriorări și adaugă tot atât la fișier.

## Repairing a damaged .bhive.

repair-no-file = Alegeți fișierul de scris.
repair-same-file = Alegeți alt fișier sau reparați-o pe loc.
repair-lost = { $count ->
    [one] { $count } parte avea mai multe deteriorări decât remediază datele de recuperare și a fost lăsată așa cum era: fișierele cu octeți acolo nu pot fi citite.
    [few] { $count } părți aveau mai multe deteriorări decât remediază datele de recuperare și au fost lăsate așa cum erau: fișierele cu octeți acolo nu pot fi citite.
   *[other] { $count } de părți aveau mai multe deteriorări decât remediază datele de recuperare și au fost lăsate așa cum erau: fișierele cu octeți acolo nu pot fi citite.
}
repair-cut-short = O editare a ei fusese întreruptă: arhiva reparată este readusă la versiunea { $version }, ultima completă ({ $before } → { $after }).
repair-nothing-mended = Nimic din { $name } nu a putut fi remediat.
repair-nothing-needed = Nimic din { $name } nu necesita remediere.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Reconstruire octet cu octet: { $rebuilt }.
repair-mended-where-it-is = Arhiva { $name } este reparată acolo unde se află.
repair-title = Reparare { $name }
repair-showing = Se afișează arhiva reparată
repair-open-it = Deschidere
repair-mended-archive-label = Arhiva reparată:
repair-description = BeeZip verifică arhiva cu datele sale de recuperare și reconstruiește octet cu octet ce este deteriorat.
repair-repairing = Se repară…
repair = Reparare
repair-mended-archive = Arhiva reparată
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Alături, ca { $name }
repair-to-file = În alt fișier
repair-the-mended-archive = Arhiva reparată
repair-in-place = Peste { $name }, pe loc
repair-failing-disk = Pe un disc defect, un fișier nou în altă parte este mai sigur.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Anulat. Fișierele pe care începuse să le scrie au fost eliminate.
job-cancelled = Anulat.
# A line in a job's copied log.
job-log-warning = Avertisment: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] S-ar modifica { $count } intrare în { $name }
    [few] S-ar modifica { $count } intrări în { $name }
   *[other] S-ar modifica { $count } de intrări în { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } fișier adăugat
    [few] { $count } fișiere adăugate
   *[other] { $count } de fișiere adăugate
}
edit-replaced = { $count ->
    [one] { $count } intrare înlocuită
    [few] { $count } intrări înlocuite
   *[other] { $count } de intrări înlocuite
}
edit-removed = { $count ->
    [one] { $count } intrare eliminată
    [few] { $count } intrări eliminate
   *[other] { $count } de intrări eliminate
}
edit-renamed = { $count ->
    [one] { $count } intrare redenumită
    [few] { $count } intrări redenumite
   *[other] { $count } de intrări redenumite
}
# The last part was added files.
edit-done-to = { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name }: { $parts }
# The last part was removed entries.
edit-done-from = { $name }: { $parts }
edit-nothing = Nimic nu s-a modificat în { $name }
edit-unchanged = { $count ->
    [one] { $count } fișier nemodificat
    [few] { $count } fișiere nemodificate
   *[other] { $count } de fișiere nemodificate
}
edit-in-place = salvată pe loc
edit-copied = { $count ->
    [one] { $count } intrare copiată ca atare
    [few] { $count } intrări copiate ca atare
   *[other] { $count } de intrări copiate ca atare
}
edit-recompressed = { $count ->
    [one] { $count } intrare recomprimată
    [few] { $count } intrări recomprimate
   *[other] { $count } de intrări recomprimate
}
edit-skipped = { $count ->
    [one] { $count } fișier omis
    [few] { $count } fișiere omise
   *[other] { $count } de fișiere omise
}
edit-unencrypted = { $count ->
    [one] { $count } fișier nou necriptat
    [few] { $count } fișiere noi necriptate
   *[other] { $count } de fișiere noi necriptate
}
summary-volumes = { $count ->
    [one] { $count } volum
    [few] { $count } volume
   *[other] { $count } de volume
}
summary-extract-would = { $count ->
    [one] S-ar extrage { $count } intrare în { $dest }
    [few] S-ar extrage { $count } intrări în { $dest }
   *[other] S-ar extrage { $count } de intrări în { $dest }
}
summary-skipped = omise: { $count }
summary-renamed = redenumite: { $count }
summary-extracted = { $count ->
    [one] S-a extras { $count } fișier, { $size }, în { $dest }
    [few] S-au extras { $count } fișiere, { $size }, în { $dest }
   *[other] S-au extras { $count } de fișiere, { $size }, în { $dest }
}
summary-create-would = { $count ->
    [one] S-ar adăuga { $count } intrare
    [few] S-ar adăuga { $count } intrări
   *[other] S-ar adăuga { $count } de intrări
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] S-a scris { $what }: { $count } fișier, { $before }, comprimat la { $after } ({ $ratio })
    [few] S-a scris { $what }: { $count } fișiere, { $before }, comprimate la { $after } ({ $ratio })
   *[other] S-a scris { $what }: { $count } de fișiere, { $before }, comprimate la { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] Singura intrare este în regulă (date citite: { $size })
    [few] Toate cele { $count } intrări sunt în regulă (date citite: { $size })
   *[other] Toate cele { $count } de intrări sunt în regulă (date citite: { $size })
}
summary-versions = { $count ->
    [one] { $count } versiune
    [few] { $count } versiuni
   *[other] { $count } de versiuni
}
summary-versions-cut-short = { $count ->
    [one] { $count } versiune; ultima editare a fost întreruptă
    [few] { $count } versiuni; ultima editare a fost întreruptă
   *[other] { $count } de versiuni; ultima editare a fost întreruptă
}
summary-compacted = { $count ->
    [one] S-a compactat { $name }, păstrând { $count } versiune
    [few] S-a compactat { $name }, păstrând { $count } versiuni
   *[other] S-a compactat { $name }, păstrând { $count } de versiuni
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = S-au adăugat date de recuperare la { $name }: acestea { $mends }
summary-convert-would = { $count ->
    [one] S-ar scrie { $count } intrare
    [few] S-ar scrie { $count } intrări
   *[other] S-ar scrie { $count } de intrări
}
summary-converted = { $count ->
    [one] S-a scris { $what }: { $count } fișier, de la { $before } la { $after }
    [few] S-a scris { $what }: { $count } fișiere, de la { $before } la { $after }
   *[other] S-a scris { $what }: { $count } de fișiere, de la { $before } la { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } intrare pe care nu o poate conține a fost omisă
    [few] { $text }; { $count } intrări pe care nu le poate conține au fost omise
   *[other] { $text }; { $count } de intrări pe care nu le poate conține au fost omise
}
summary-opened = S-a deschis { $path }
summary-wrote = S-a scris { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } cale de acces, post-cuantică
        [few] { $count } căi de acces, toate post-cuantice
       *[other] { $count } de căi de acces, toate post-cuantice
    }
    [some] { $count ->
        [one] { $count } cale de acces, clasică
        [few] { $count } căi de acces, unele dintre ele clasice
       *[other] { $count } de căi de acces, unele dintre ele clasice
    }
   *[none] { $count ->
        [one] { $count } cale de acces
        [few] { $count } căi de acces
       *[other] { $count } de căi de acces
    }
}
summary-signatures = { $count ->
    [0] Nicio semnătură acum
    [one] { $count } semnătură acum
    [few] { $count } semnături acum
   *[other] { $count } de semnături acum
}
summary-folders = { $count ->
    [one] { $count } folder deschis
    [few] { $count } foldere deschise
   *[other] { $count } de foldere deschise
}
summary-projfs-on = Projected File System din Windows: activat
summary-projfs-off = Projected File System din Windows: dezactivat
summary-projfs-restart_needed = Projected File System din Windows: activat după repornirea Windows
summary-projfs-unsupported = Projected File System din Windows: indisponibil aici
summary-enabled-on = S-a activat Projected File System din Windows
summary-enabled-restart_needed = S-a activat Projected File System din Windows: funcționează după repornirea Windows
summary-enabled-declined = Projected File System din Windows nu a fost activat: Windows nu a primit permisiunea
summary-key-made = S-a creat { $name } ({ $fingerprint })
summary-key-added = S-a adăugat { $name } ({ $fingerprint })
summary-key-deleted = S-a șters { $name }
summary-key-exported = S-a exportat cheia
summary-keys = { $count ->
    [one] { $count } cheie
    [few] { $count } chei
   *[other] { $count } de chei
}
summary-certificates = { $count ->
    [one] { $count } certificat
    [few] { $count } certificate
   *[other] { $count } de certificate
}
job-no-clipboard = Nu s-a putut accesa clipboardul
job-no-clipboard-body = Selectați textul operațiunii și copiați-l.
job-copy-hint = Copiere titlu, rezultat și jurnal ale operațiunii
job-copied = Copiat
job-progress-bytes = { $done } din { $total }
job-progress-entries = { $count ->
    [one] { $done } din { $count } intrare
    [few] { $done } din { $count } intrări
   *[other] { $done } din { $count } de intrări
}
job-progress-entries-done = { $count ->
    [one] { $count } intrare
    [few] { $count } intrări
   *[other] { $count } de intrări
}
job-not-done = Neterminat
job-hide-log = Ascundere jurnal
job-log = Jurnal ({ $count })
job-show-report = Afișare raport
job-log-label = { $title }: jurnal
job-log-more = { $count ->
    [one] Încă { $count } linie: „Copiere” preia tot jurnalul.
    [few] Încă { $count } linii: „Copiere” preia tot jurnalul.
   *[other] Încă { $count } de linii: „Copiere” preia tot jurnalul.
}
jobs-none = Nicio operațiune
jobs-finished = { $count ->
    [one] { $count } operațiune finalizată
    [few] { $count } operațiuni finalizate
   *[other] { $count } de operațiuni finalizate
}
jobs-running = { $count ->
    [one] { $count } operațiune în desfășurare
    [few] { $count } operațiuni în desfășurare
   *[other] { $count } de operațiuni în desfășurare
}
jobs = Operațiuni
jobs-resize = Redimensionare listă de operațiuni
jobs-clear = Golire operațiuni finalizate
jobs-hide = Ascundere
jobs-show = Afișare
jobs-list = Lista operațiunilor

## The report of an extraction that met unsafe entries.

report-title = Intrări care nu au fost extrase așa cum erau stocate
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Omise ({ $count })
report-renamed = Redenumite ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = a devenit
report-empty = Raportul este gol.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Nu s-a scris nimic. Ce nu se poate remedia se pierde; extragerea scoate în continuare toate fișierele la care deteriorarea nu ajunge.
job-window-not-extracted = Nu s-a extras: arhiva s-a modificat după ce a fost semnată.
job-window-changed-title = Arhiva { $name } s-a modificat după ce a fost semnată
job-window-dont-extract = Nu extrageți
job-window-extract-anyway = Extragere totuși
job-window-changed-warning = Ceea ce extrageți poate să nu fie ce a creat semnatarul.
job-window-already-there = { $name } există deja
job-window-skip = Omiteți
job-window-keep-both = Păstrați ambele
job-window-replace = Înlocuiți
job-window-add-to-it = Adăugați în ea
job-window-add-to-it-hint = „Adăugați în ea” adaugă fișierele în arhivă și întreabă pentru cele pe care le conține deja.
job-window-keep-both-hint = „Păstrați ambele” scrie { $name } alături.
# How long a job has left: "2 min left".
job-time-left = Timp rămas: { $time }
job-window-open-folder = Deschidere folder
job-window-skipped = Omis: arhiva a rămas așa cum era.
job-window-done = Finalizat
job-window-cancelled = Anulat
job-window-failed = { $title }: operațiunea nu a reușit
job-window-some-failed = { $failed ->
    [one] Finalizat, dar { $failed } din { $count } nu a reușit
    [few] Finalizat, dar { $failed } din { $count } nu au reușit
   *[other] Finalizat, dar { $failed } din { $count } nu au reușit
}
# Which step runs: "2 of 3".
job-window-position = { $position } din { $count }
job-window-results = Rezultate

## Password and overwrite prompts.

password-needed = Este necesară parola
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: intrarea „{ $name }” este criptată.
password-this-job = BeeZip o folosește doar pentru această operațiune și nu o salvează niciodată.
overwrite-Replace = Înlocuiți
overwrite-ReplaceAll = Înlocuiți tot
overwrite-Skip = Omiteți
overwrite-SkipAll = Omiteți tot
overwrite-Rename = Păstrați ambele
overwrite-already-in = { $name } există deja în { $archive }
overwrite-exists = Există deja un fișier cu acest nume
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Înlocuiți” pune fișierul nou în locul celui existent; „Păstrați ambele” îl adaugă cu un nume nou, de exemplu „nume (1).txt”.
overwrite-extracting-hint = „Păstrați ambele” îl extrage cu un nume nou, de exemplu „nume (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = toate
bench-cell-all-threads = { $cell }, toate firele de execuție
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } fir de execuție
    [few] { $cell }, { $count } fire de execuție
   *[other] { $cell }, { $count } de fire de execuție
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Viteza afișată
bench-compression-speed = Viteza de comprimare
bench-decompression-speed = Viteza de decomprimare
bench-codecs = Codecuri
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 fir · ■ mai multe fire · ◆ toate firele
bench-empty = Fiecare celulă apare aici pe măsură ce se termină.
bench-axis-compression = Viteza de comprimare, MB/s (scară logaritmică)
bench-axis-decompression = Viteza de decomprimare, MB/s (scară logaritmică)
bench-axis-size = Dimensiunea după comprimare (mai mică înseamnă mai sus)
bench-tip-size = { $percent } din dimensiune ({ $size })
bench-tip-compressing = Comprimare: { $speed }, { $memory } de memorie
bench-tip-decompressing = Decomprimare: { $speed }, { $memory } de memorie
bench-results = Rezultatele testului de performanță
bench-codec = Codec
bench-compressing = Comprimare
bench-decompressing = Decomprimare
bench-memory-compressing = Memorie la comprimare
bench-memory-decompressing = Memorie la decomprimare
bench-time = Timp
# { $error } comes from the engine, in English.
bench-cell-failed = Eșuat: { $error }
bench-grid-default = Codecurile și nivelurile uzuale (aproximativ 10 secunde)
bench-grid-full = Fiecare codec la fiecare nivel (câteva minute)
bench-grid-threads = zstd și xz pe 1, 4 și toate firele (64 MB, aproximativ un minut)
bench = Test de performanță
bench-pick-title = Test de performanță pe un fișier
bench-description = Fiecare codec comprimă și decomprimă un eșantion în memorie. Nu se scrie nimic.
bench-sample = Eșantion
bench-sample-own = Eșantionul BeeZip: 8 MB de text, JSON, cod, tabele binare și octeți aleatorii
bench-sample-file = Un fișier, citit ca 16 secțiuni distribuite de-a lungul lui
bench-file = Fișier
bench-cells-label = Celule
bench-cancelled = { $cells ->
    [one] Anulat după { $cells } celulă, { $secs } s.
    [few] Anulat după { $cells } celule, { $secs } s.
   *[other] Anulat după { $cells } de celule, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } celulă în { $secs } s; procesoare logice: { $cpus }.
    [few] { $cells } celule în { $secs } s; procesoare logice: { $cpus }.
   *[other] { $cells } de celule în { $secs } s; procesoare logice: { $cpus }.
}
bench-failed = { $count ->
    [one] { $count } celulă nu a reușit.
    [few] { $count } celule nu au reușit.
   *[other] { $count } de celule nu au reușit.
}
bench-cell-of = Celula { $cell } din { $count }: { $current }
bench-preparing = Se pregătește eșantionul…

## About BeeZip, and the update banner.

about-notices-failed = Notificările nu au putut fi încărcate. THIRD_PARTY_NOTICES.md se află lângă BeeZip.exe.
about-loading = Se încarcă…
about-checking = Se verifică…
about-up-to-date = BeeZip { $version } este cea mai nouă versiune.
about-available-download = BeeZip { $version } este disponibil: bannerul de sub file îl descarcă.
about-available-install = BeeZip { $version } este disponibil: bannerul de sub file îl instalează.
about-store = Microsoft Store menține actualizată această copie a BeeZip.
about-check = Căutare actualizări
about-update-check = Verificarea actualizărilor
about-title = Despre BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, compilare { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, compilare { $profile }, commit { $commit }.
about-license = Licențiat sub MIT sau Apache-2.0, la alegerea dvs.
about-formats = Formate
about-read = Citire
about-encrypt = Criptare
about-codecs = Codecuri: { $codecs }. Orice format poate fi divizat în volume („a.zip.001”…), iar o arhivă divizată se deschide din oricare dintre părțile ei.
about-notices = Notificări privind componentele terțe
update-downloading-share = Se descarcă… { $share }
update-downloading = Se descarcă…
update-waiting = { $count ->
    [one] Se așteaptă finalizarea unei operațiuni…
    [few] Se așteaptă finalizarea a { $count } operațiuni…
   *[other] Se așteaptă finalizarea a { $count } de operațiuni…
}
update-installing = Se instalează; BeeZip repornește…
update-available = BeeZip { $version } este disponibil.
update-whats-new = Noutăți
update-download = Descărcare
update-when-jobs-finish = Actualizare după finalizarea operațiunilor
update-and-restart = Actualizare și repornire

## Copy as CLI.

cli-no-clipboard = Nu s-a putut accesa clipboardul. Selectați linia de mai sus și copiați-o.
cli-copy-hint = Copiere comandă beezip care face același lucru
cli-copy = Copiere ca CLI
cli-password-left-out = Parola este omisă; comanda o va cere.

## The preview pane.

preview-too-big = Această imagine depășește 16 MB, deci este prea mare pentru previzualizare. Extrageți-o pentru a o deschide.
preview-cancelled = Previzualizarea a fost anulată.
preview-first-64k = Se afișează primii 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Unii octeți nu erau UTF-8 și apar ca �.
preview-load-more = Încărcare suplimentară
preview-sha256-no-clipboard = Selectați SHA-256 și copiați-l.
preview-copy-sha256 = Copiere SHA-256
preview-copy-sha256-hint = Copiere SHA-256 al fișierului
preview-select = Selectați un fișier pentru a-l previzualiza.
preview-solid = Această arhivă este solidă: previzualizarea unui fișier decodifică tot ce este stocat înaintea lui în blocul său, ceea ce poate dura.
preview-files = Previzualizare fișiere

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Comenzi
palette-placeholder = Tastați o comandă sau o acțiune…
palette-no-match = Nicio comandă nu corespunde.
# The list of what matches what was typed, for screen readers.
palette-matches = Sugestii
form-no-arguments = Această comandă nu are argumente.
form-choose = Alegere…
form-default = Implicit
form-one-per-line = Câte unul pe linie

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dublu clic pentru lățimea implicită)
splitter-hint-height = { $label } (dublu clic pentru înălțimea implicită)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Deschide arhive, post-cuantică (age1pq1…)
key-kind-classic = Deschide arhive, clasică (age1…), pentru instrumente age mai vechi
key-kind-signing = Semnează arhive (bzsig1…)
key-kind-short-post-quantum = Deschide arhive, post-cuantică
key-kind-short-classic = Deschide arhive, clasică
key-kind-short-signing = Semnează arhive
key-kind-short-certificate = Certificat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, emis de { $issuer }
contact-certificate-self = { $who }, autosemnat
contact-certificate-until = { $text }, valabil până la { $day }
contact-certificate-expired = { $text }, expirat la { $day }
keys-sealed-windows = Cheile private sunt păstrate sigilate de Windows pentru contul dvs. și nu părăsesc niciodată acest PC, decât dacă faceți o copie de rezervă.
keys-sealed-macos = Cheile private sunt păstrate în keychainul dvs. de conectare și nu părăsesc niciodată acest Mac, decât dacă faceți o copie de rezervă.
keys-sealed-other = Cheile private sunt păstrate în fișiere pe care doar dvs. le puteți citi, așa cum age și ssh le păstrează pe ale lor.
keys-no-clipboard-body = Faceți clic pe fereastră și încercați din nou.
keys-backup-title = Copie de rezervă pentru { $name }
keys-backup-description = Oricine o are poate deschide ce deschide cheia sau poate semna în numele dvs. Păstrați-o offline, într-un loc sigur.
keys-private-copied = Cheia privată a fost copiată
keys-certificate-copied = S-a copiat certificatul pentru { $name }
keys-public-copied = S-a copiat cheia publică pentru { $name }
keys-show-private-question = Afișați cheia privată pentru { $name }?
keys-show-private-body = { $signing ->
    [yes] Oricine o are poate deschide ce deschide ea sau poate semna în numele dvs.
   *[no] Oricine o are poate deschide ce deschide ea.
}
keys-show-it = Afișare
keys-delete-own-signing = Nu veți mai putea semna cu această cheie.
keys-delete-own = Arhivele pe care doar această cheie le deschide nu mai pot fi deschise.
keys-delete-contact = Arhivele pe care le creați nu o vor mai oferi.
keys-delete-question = Ștergeți { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, data adăugării: { $date }
# { $reason } comes from the system, in English.
keys-refused = Îi recunoaște semnăturile; arhivele nu pot fi criptate pentru el: { $reason }
keys-copy-certificate = Copiere certificat pentru { $name }
keys-copy-public = Copiere cheie publică pentru { $name }
keys-copy-certificate-hint = Copiere certificat (PEM)
keys-copy-public-hint = Copiere cheie publică, pentru a o partaja
keys-backup-hint = Afișare cheie privată, pentru o copie de rezervă
keys-backup = Copie de rezervă…
keys-delete-name = Ștergere { $name }
keys-ready = { $name } este gata
keys-ready-signing = Alegeți-o la „Semnare cu”.
keys-ready-share = Partajați cheia publică pentru ca alții să poată cripta pentru dvs.
keys-make = Creare cheie
keys-name-placeholder = Un nume, de exemplu Serviciu
keys-what-for = Pentru ce este
keys-make-button = Creare
keys-add = Adăugare cheie sau certificat
filter-keys-certificates = Chei și certificate
keys-one-of-yours = { $name } este una dintre cheile dvs.
keys-add-hint = O cheie publică (age1…, age1pq1…, bzsig1…) sau certificatul cuiva (.cer, .crt, .der, .pem) devine o persoană de contact; o cheie privată devine a dvs.
keys-whose = A cui este
keys-paste-instead = Lipire în schimb
keys-key = Cheie
keys-paste-placeholder = Lipiți aici cheia sau certificatul
keys-from-file = Dintr-un fișier…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Poate fi folosit pentru criptare și semnare
certificate-can-encrypt = Poate fi folosit pentru criptare
certificate-can-sign = Poate fi folosit pentru semnare
certificate-cant = Nu poate fi folosit
certificate-key-software = cheia sa privată se află aici
certificate-key-smart-card = cheia sa privată se află pe un card inteligent
certificate-key-tpm = cheia sa privată se află în TPM
certificate-key-file = cheia sa privată se află într-un fișier
certificate-no-key = nicio cheie privată aici
certificate-untrusted = sistemul nu are încredere în el
certificate-expired = expirat
certificates-list-failed = Nu s-au putut lista certificatele: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Niciun certificat din Personal sau Alte persoane nu poate cripta sau semna.
certificates-none-macos = Niciun certificat din keychainul dvs. nu poate cripta sau semna.
certificates-none-other = În Linux, certificatele provin din fișiere: alegeți unul la Persoane și chei.
certificates-title = Certificate
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Emis de { $issuer }, { $algorithm }, valabil până la { $date }
certificate-line-store = Emis de { $issuer }, { $algorithm }, valabil până la { $date }, în { $store }
certificate-store-other-people = Alte persoane
certificate-store-personal = Personal
certificate-cant-encrypt = Nu poate cripta: { $reason }
keys-yours = Cheile dvs.
# { $sealed } says where the private keys are kept.
keys-yours-description = Chei pentru care pot fi criptate arhive și chei care le semnează. { $sealed }
keys-list-failed = Nu s-au putut lista cheile dvs.: { $error }
keys-none = Nicio cheie încă.
keys-contacts = Persoane de contact
keys-contacts-description = Cheile publice și certificatele altor persoane, după nume, pentru a cripta pentru ele și a le recunoaște semnăturile.
keys-no-contacts = Nicio persoană de contact încă.
certificates-description = Certificatele din sistem care pot cripta sau semna arhive.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = cale care iese în afară cu ..
skip-reason-outside-dest = în afara destinației
skip-reason-links-disabled = legături dezactivate
skip-reason-link-outside = legătură în afara destinației
skip-reason-link-target-missing = ținta legăturii lipsește
skip-reason-invalid-path = cale nevalidă
skip-reason-unsupported = neacceptat
skip-reason-unreadable = ilizibil
skip-reason-exists = există deja
skip-reason-not-newer = nu este mai nou
skip-reason-blocked = blocat
skip-reason-link-failed = legătura nu a reușit
