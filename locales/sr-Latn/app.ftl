# BeeZip's app, in Latin-script Serbian (sr-Latn).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (sr-Latn): the words this translation uses throughout.
# archive → arhiva (a name after a verb or preposition gets the word first: „arhiva { $name }“)
# entry → stavka (arhive)
# item (a file or folder, as Explorer counts them) → stavka; a menu's item → stavka menija
# file → datoteka
# folder → fascikla
# extract → izdvoj, izdvajanje (Windows: „Izdvoj sve“)
# compress → komprimuj, komprimovanje, komprimovan (Microsoft: komprimovati); compression → kompresija; pack → spakuj; packed (size) → spakovano
# add → dodaj
# open → otvori
# test → testiraj, testiranje
# convert → konvertuj, konvertovanje
# repair → popravi, popravka (the command „Popravi“)
# mend → popraviti (what recovery data does to damage); rebuild → obnoviti
# recovery data → podaci za oporavak (plural: „podaci … popravljaju“)
# recovery key → ključ za oporavak (as BitLocker names it)
# password → lozinka
# key → ključ
# public key / private key → javni ključ / privatni ključ
# signing key → ključ za potpisivanje
# contact → kontakt
# certificate → certifikat; issued by → izdavalac
# fingerprint (of a key) → otisak; fingerprint (Windows Hello) → otisak prsta
# signature / sign → potpis / potpiši, potpisivanje; signer → potpisnik
# encrypt / encrypted → šifruj / šifrovan; encrypt to someone → šifruj za nekoga
# unlock → otključaj
# way in → način otvaranja (plural: načini otvaranja)
# post-quantum / classic → postkvantni / klasični
# overwrite, replace → zameni (Windows: „Zameni datoteku na odredištu“)
# skip → preskoči; leave out → izostavi
# keep both → zadrži obe (as Windows' copy dialog)
# job → zadatak (job window → prozor zadatka)
# version → verzija
# compact → sažmi, sažimanje
# cut short (an edit) → prekinut
# cut back (to a version) → vratiti na verziju
# in place → na istom mestu
# damaged / damage → oštećen / oštećenje
# settings → postavke (the page: Postavke, as Windows names it)
# preview → pregled
# preview pane → okno za pregled
# right-click menu → priručni meni
# Explorer → Istraživač datoteka
# open as a folder → otvori kao fasciklu
# put in archive → stavi u arhivu
# mark of the web → oznaka preuzimanja sa interneta (Mark of the Web)
# link → veza (symbolic link → simbolička veza; hard link → čvrsta veza)
# solid → neprekidna (neprekidna arhiva)
# volume (of a split archive) → volumen; split archive → podeljena arhiva
# compression level → nivo kompresije
# codec → kodek
# benchmark → merenje performansi
# tab → kartica
# command / command line → komanda / komandna linija
# log → evidencija
# clipboard → međuspremnik (as Windows names it)
# update (a new version) → ispravka (as Windows Update); to update → ažuriraj
# This PC → Ovaj računar (as a way in: „Ovaj računar“)
# security key → bezbednosni ključ
# Projected File System → funkcija Windows Projected File System (as Windows Features lists it)
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# Ctrl, Del → Ctrl, Del
# Address: "vi" (lowercase), with buttons and menu items in the imperative, as Windows writes
# them („Otvori“, „Izdvoj sve“). Quotation marks: „…“.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip to nije mogao da pronađe.
error-UnsupportedFormat = BeeZip ne može da otvori ovaj tip datoteke.
error-UnsupportedOperation = BeeZip ne može to da uradi sa ovom arhivom.
error-PasswordRequired = Potrebna je lozinka.
error-WrongPassword = Lozinka nije ispravna.
error-Corrupt = Arhiva je oštećena.
error-OutsideSandbox = To je izvan fascikli u koje BeeZip ovde sme da piše.
error-KeyRequired = Šifrovano je, a ništa ovde ne može to da otvori.
error-SignatureRequired = Nedostaje potpis potpisnika koji je obavezan.
error-Conflict = Na tom mestu već nešto postoji.
error-LimitExceeded = Prekoračeno je jedno od ograničenja aplikacije BeeZip.
error-Cancelled = Otkazano.
error-BackendUnavailable = Nešto što je aplikaciji BeeZip potrebno za ovo nije dostupno.
error-Io = Čitanje ili pisanje datoteke nije uspelo.
error-Unsafe = Neke stavke su izostavljene: njihovo izdvajanje nije bilo bezbedno.
error-InvalidArgs = Od aplikacije BeeZip je zatraženo nešto što ona ne može da uradi.
error-Internal = Došlo je do greške u aplikaciji BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } oštećena stavka ({ $what })
    [few] { $count } oštećene stavke ({ $what })
   *[other] { $count } oštećenih stavki ({ $what })
}
error-already-exists = `{ $path }` već postoji
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } nebezbedna stavka je preskočena
    [few] { $count } nebezbedne stavke su preskočene
   *[other] { $count } nebezbednih stavki je preskočeno
}; { $files ->
    [one] { $files } datoteka je izdvojena u { $dest }
    [few] { $files } datoteke su izdvojene u { $dest }
   *[other] { $files } datoteka je izdvojeno u { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Stavka `{ $entry }` nije izdvojena: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arhiva ima podatke za oporavak, koji možda mogu da je poprave: { $command }
error-recovery-mends = { $error }. Oštećena je na { $places ->
    [one] { $places } mestu
    [few] { $places } mesta
   *[other] { $places } mesta
} ({ $size }), a podaci za oporavak mogu da je poprave: { $command }
error-recovery-mends-itself = { $error }. Sami podaci za oporavak su oštećeni na { $places ->
    [one] { $places } mestu
    [few] { $places } mesta
   *[other] { $places } mesta
}, a podaci za oporavak mogu to da poprave: { $command }
error-recovery-too-much = { $error }. Oštećena je na { $places ->
    [one] { $places } mestu
    [few] { $places } mesta
   *[other] { $places } mesta
} ({ $size }), a to je više nego što podaci za oporavak popravljaju (do { $most } mesta ili { $run } uzastopno), pa ne mogu da je poprave
error-recovery-too-much-itself = { $error }. Sami podaci za oporavak su oštećeni na { $places ->
    [one] { $places } mestu
    [few] { $places } mesta
   *[other] { $places } mesta
}, a to je više nego što podaci za oporavak popravljaju (do { $most } mesta ili { $run } uzastopno), pa ne mogu to da poprave
error-recovery-no-damage = { $error }. Njeni podaci za oporavak ne nalaze oštećenja u onome što pokrivaju, pa ovo ne mogu da poprave

## The welcome screen, shown with no archive open.

welcome-drop-here = Prevucite datoteke ovde
welcome-drop-to-open = Otpustite da biste otvorili
welcome-intro = Prevucite arhivu da biste je pregledali ili datoteke i fascikle da biste ih spakovali u novu. BeeZip čita zip, 7z, RAR, tar i komprimovane datoteke, uključujući i podeljene arhive.
welcome-open = Otvori arhivu…
welcome-open-as-folder = Otvori kao fasciklu…
welcome-open-as-folder-title = Prikaži arhivu kao fasciklu koju može da koristi bilo koji program
welcome-new = Nova arhiva…
welcome-settings = Postavke
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K prikazuje sve komande.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Otvarati arhive pomoću aplikacije BeeZip?
default-app-choose = Izaberi BeeZip…
default-app-not-now = Ne sada
default-app-close = Zatvori
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows vam omogućava da izaberete BeeZip za svaki tip koji koristite, na stranici aplikacije BeeZip u Postavkama.
default-app-windows-settings = Windows vam omogućava da izaberete BeeZip za svaki tip koji koristite, u odeljku Postavke → Aplikacije → Podrazumevane aplikacije.
default-app-other = BeeZip postaje aplikacija za zip, 7z, tar i ostale arhive koje čita.
default-app-macos = BeeZip postaje aplikacija za zip, 7z, tar i ostale arhive koje čita. macOS će možda zatražiti da to potvrdite.
default-app-choosing = Biranje aplikacije BeeZip
default-app-another = Druga aplikacija

opening-title = Otvaranje arhiva
opening-description = { $platform ->
    [windows] Aplikacija kojom Istraživač datoteka otvara svaki tip arhive.
    [macos] Aplikacija kojom Finder otvara svaki tip arhive.
   *[other] Aplikacija kojom vaš menadžer datoteka otvara svaki tip arhive.
}
opening-now = Sada
opening-checking = Proveravanje…
opening-check-failed = Provera nije uspela: { $error }
opening-unknown = Sistem ne navodi koja aplikacija otvara svaki tip.
opening-windows-asks = Windows pita
opening-no-app = Nema aplikacije
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip iz prodavnice Microsoft Store
opening-copy-in = BeeZip u fascikli { $folder }
opening-another-copy = Druga kopija aplikacije BeeZip
opening-no-types = Još nema tipova
opening-not-installed = Ova kopija aplikacije BeeZip nije instalirana, pa ne menja tipove datoteka.
opening-default-apps = Podrazumevane aplikacije
opening-default-apps-title = Stranica aplikacije BeeZip u Postavkama sistema Windows, gde je birate za svaki tip
opening-with-beezip = Otvaraj arhive pomoću aplikacije BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Postavke
settings-description = Promene se čuvaju čim ih napravite.
settings-created-later = (pravi se kada promenite neku postavku)
settings-open-config = Otvori config.toml
settings-opening-config = Otvaranje datoteke config.toml
settings-show-in-folder = Prikaži u fascikli
settings-showing-config = Prikazivanje datoteke config.toml
settings-done = Gotovo
settings-load-failed = Čitanje postavki nije uspelo: { $error }
settings-config-broken = Datoteka config.toml ne može da se koristi, pa BeeZip koristi podrazumevane vrednosti dok se ne popravi. Promena neke postavke ovde popravlja datoteku ako je ona i dalje ispravan TOML.
settings-paths-none = Nema

settings-appearance = Izgled
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] Sistemska prati svetli ili tamni režim sistema macOS.
    [linux] Sistemska prati svetli ili tamni režim sistema.
   *[windows] Sistemska prati svetli ili tamni režim sistema Windows.
}
theme-system = Sistemska
theme-light = Svetla
theme-dark = Tamna

settings-language = Jezik
settings-language-system = { $platform ->
    [macos] Kao u sistemu macOS ({ $name })
    [linux] Kao u sistemu ({ $name })
   *[windows] Kao u sistemu Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Aplikacija, njeni prozori zadataka, meni Istraživača datoteka i okno za pregled. Komandna linija ostaje na engleskom.
   *[other] Aplikacija. Komandna linija ostaje na engleskom.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Preveo Claude (veštačka inteligencija).
settings-language-correct = Predložite ispravku
settings-language-pseudo = Pseudojezik, za testiranje

settings-extracting = Izdvajanje
settings-extract-overwrite = Datoteka već postoji
overwrite-ask = Pitaj
overwrite-always = Zameni je
overwrite-newer = Zameni je ako je kopija u arhivi novija
overwrite-rename = Zadrži obe, uz preimenovanje nove
overwrite-never = Zadrži postojeću datoteku
settings-links = Veze
settings-links-hint = Kada je isključeno, simboličke i čvrste veze iz arhive se preskaču.
settings-links-check = Pravi veze koje arhiva sadrži
settings-motw = Oznaka preuzimanja
settings-motw-hint = { $platform ->
    [macos] macOS proverava aplikaciju označenu kao preuzetu sa interneta pre nego što se prvi put otvori.
   *[other] Windows upozorava pre otvaranja datoteka označenih kao preuzete sa interneta.
}
settings-motw-all = { $platform ->
    [macos] Zadrži je na izdvojenim datotekama, kao što to radi Archive Utility
   *[other] Zadrži je na izdvojenim datotekama, kao što to radi Istraživač datoteka
}
settings-motw-none = Izostavi je
settings-names = Kodiranje imena
settings-names-hint = Za imena koja arhiva čuva kao bajtove: zip bez oznake UTF-8 i tar. Svaka kartica može da izabere svoje.
settings-threads = Niti
settings-extract-threads-hint = Za zip i xz. 0 znači jedna nit po jezgru; 1 koristi jednu.

settings-editing = Uređivanje
settings-editing-description = Dodavanje datoteka u arhivu, iz dijaloga za dodavanje ili komandom beezip add.
settings-edit-overwrite = Stavka već postoji

settings-creating = Pravljenje
settings-create-threads-hint = 0 znači jedna nit po jezgru.
settings-recovery = Podaci za oporavak
settings-recovery-hint = Za nove .bhive arhive, iz opcije Nova arhiva i komandne linije: omogućavaju komandi Popravi da obnovi oštećene delove bajt po bajt.
settings-codec = Kodek za pojedinačne datoteke
settings-codec-hint = Šta beezip compress koristi kada kodek nije naveden.

settings-levels = Nivoi kompresije
settings-levels-description = { $platform ->
    [windows] Nivo na kojem BeeZip komprimuje kada ga vi ne izaberete, na primer iz menija Istraživača datoteka ili komandne linije. Nova arhiva i Dodaj datoteke takođe počinju od njega. Niži je brži; viši pravi manje datoteke. Dok ne pomerite klizač, svaki format zadržava sopstveni podrazumevani nivo.
   *[other] Nivo na kojem BeeZip komprimuje kada ga vi ne izaberete, na primer iz komandne linije. Nova arhiva i Dodaj datoteke takođe počinju od njega. Niži je brži; viši pravi manje datoteke. Dok ne pomerite klizač, svaki format zadržava sopstveni podrazumevani nivo.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Za { $what }.
settings-levels-and = { $first } i { $second }
settings-levels-files = datoteke { $list }
settings-levels-streams = tokove { $name }
settings-levels-archives = arhive { $list }
settings-levels-default-of = Podrazumevani nivo za { $name } je { $level }.
level-default = { $level } (podrazumevano)
level-reset = Vrati podrazumevani nivo za { $name }
level-reset-all-title = Vrati podrazumevane vrednosti
level-reset-title = Vrati podrazumevanu vrednost, { $level }

settings-limits = Ograničenja
settings-limits-description = Ono što zaustavlja zip bombe i arhive koje nekontrolisano rastu. Prazno polje vraća ograničenje na podrazumevanu vrednost.
settings-expansion = Širenje
settings-expansion-hint = Najveće dozvoljeno širenje arhive: raspakovana veličina u odnosu na spakovanu.
settings-entries = Stavke
settings-entries-hint = Najveći broj stavki koje arhiva sme da sadrži.
settings-memory = Memorija dekodera
settings-memory-hint = U MB, za svaki dekoder.
settings-total = Ukupna veličina
settings-total-hint = Najviše što jedan zadatak sme da raspakuje, u bajtovima.
settings-unlimited = Neograničeno

settings-job-windows = Prozori zadataka
settings-job-windows-description = Meni Istraživača datoteka otvara po jedan za svaki klik: Izdvoj ovde, Testiraj arhivu, Dodaj u…
settings-when-done = Kada se završi
settings-close-when-done = Zatvori prozor posle uspeha u kojem ništa nije preskočeno ni preimenovano

settings-store = Microsoft Store
settings-store-description = Microsoft Store ažurira ovu kopiju aplikacije BeeZip.
settings-store-local-cache = Ove postavke su u sopstvenoj fascikli paketa iz prodavnice, koju Windows uklanja kada se BeeZip deinstalira.
settings-updates = Ispravke
settings-updates-description = BeeZip proverava najnovije izdanje na GitHub-u. Ispravka se preuzima i instalira tek kada kliknete na nju.
settings-look-for-updates = Traži ispravke
settings-updates-check = Kada se BeeZip pokrene, najviše jednom dnevno

settings-mcp = MCP server
settings-mcp-description = Za beezip mcp, koji koriste AI asistenti. Njegove opcije --root i --read-only imaju prednost nad ovim.
settings-mcp-roots = Sme da piše u
settings-mcp-roots-hint = Jedna fascikla po redu. Bez njih asistenti mogu da čitaju arhive, ali ne mogu ništa da zapišu.
settings-read-only = Samo za čitanje
settings-read-only-check = Nudi samo komande koje ne zapisuju

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Meni Istraživača datoteka
explorer-description = Stavke aplikacije BeeZip u priručnom meniju Istraživača datoteka i njeno okno za pregled, za vaš Windows nalog.
explorer-menu = Meni
explorer-checking = Proveravanje…
explorer-only-windows = Meni Istraživača datoteka postoji samo u sistemu Windows.
explorer-check-failed = Provera menija nije uspela: { $error }
explorer-installed-top = Instalirano: stavke na najvišem nivou
explorer-installed-submenu = Instalirano: podmeni „BeeZip“
explorer-installed-modern-dev = Instalirano: meni sistema Windows 11, kao razvojni paket
explorer-installed-modern = Instalirano: meni sistema Windows 11
explorer-from-store = Obezbeđuje ga paket iz prodavnice Microsoft Store
explorer-not-installed = Nije instalirano
explorer-other-store = Instaliran je i BeeZip iz prodavnice Microsoft Store, pa Istraživač datoteka prikazuje dva BeeZip menija. Deinstalirajte jedan od njih.
explorer-other-installer = BeeZip iz instalacionog programa ili prenosiva kopija takođe ima meni, pa Istraživač datoteka prikazuje dva BeeZip menija. Deinstalirajte jedan od njih ili uklonite njegov meni u njegovim Postavkama.
explorer-install-question = Dodati BeeZip u priručni meni Istraživača datoteka?
explorer-install = Instaliraj
explorer-repair-question = Ponovo registrovati meni aplikacije BeeZip u Istraživaču datoteka? Ovo popravlja meni koji je prestao da radi.
explorer-repair = Popravi
explorer-remove-question = Ukloniti BeeZip iz priručnog menija Istraživača datoteka? Ove postavke ostaju, za slučaj da ga ponovo instalirate.
explorer-remove = Ukloni
explorer-cancel = Otkaži
explorer-layout = Raspored
explorer-layout-modern-hint = Sopstveni meni sistema Windows 11 uvek prikazuje podmeni.
explorer-layout-hint = Kada je isključeno, svaka stavka je na vrhu menija.
explorer-layout-check = Prikaži stavke u podmeniju „BeeZip“
explorer-items = Stavke
explorer-items-hint = Stavke za arhive se prikazuju samo za arhive.
explorer-preview = Okno za pregled
explorer-preview-store-hint = Okno za pregled Istraživača datoteka (Alt+P) prikazuje šta se nalazi u arhivi koju izaberete. Paket iz prodavnice Microsoft Store uvek ima svoj pregled, pa kada je ovo isključeno, okno umesto toga kaže da su pregledi isključeni.
explorer-preview-hint = Okno za pregled Istraživača datoteka (Alt+P) prikazuje šta se nalazi u arhivi koju izaberete, čak i kada taj tip otvara druga aplikacija.
explorer-preview-check = Prikaži sadržaj arhive u oknu za pregled
explorer-preview-skipped = { $count ->
    [1] Tip koji zadržava pregled druge aplikacije: { $types }.
    [one] Tipovi koji zadržavaju pregled druge aplikacije: { $types }.
    [few] Tipovi koji zadržavaju pregled druge aplikacije: { $types }.
   *[other] Tipovi koji zadržavaju pregled druge aplikacije: { $types }.
}
menu-item-open = Otvori pomoću aplikacije BeeZip
menu-item-open-folder = Otvori kao fasciklu
menu-item-extract-here = Izdvoj ovde
menu-item-extract-folder = Izdvoj u „a\“
menu-item-extract-to = Izdvoj u…
menu-item-test = Testiraj arhivu
menu-item-close-folder = Zatvori (na otvorenoj fascikli)
menu-item-add-zip = Dodaj u „a.zip“
menu-item-add-bhive = Dodaj u „a.bhive“
menu-item-add-7z = Dodaj u „a.7z“
menu-item-add-tar-zst = Dodaj u „a.tar.zst“
menu-item-compress-to = Komprimuj u…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Otvaranje ove arhive pomoću njene lozinke zahteva { $need } GB memorije, više od polovine od { $total } GB koliko ima ovaj računar. Ostali programi mogu da se uspore dok se to ne završi.
memory-question-ask = Iskoristiti toliko memorije?
memory-use = Iskoristi
memory-dont = Ne otvaraj je
update-store = Microsoft Store ažurira ovu kopiju aplikacije BeeZip.
update-not-built = Ova verzija aplikacije BeeZip ne traži ispravke.
update-off = Traženje ispravki je isključeno u Postavkama.
update-portable = Prenosiva kopija aplikacije BeeZip ne instalira ispravke: preuzmite novu verziju pomoću trake sa obaveštenjem.
update-none = Nema ispravke za instaliranje: prvo potražite ispravke.
# { $error } is the updater's own message, in English.
update-download-failed = Ispravka na verziju { $version } nije mogla da se preuzme: { $error }
update-install-failed = Ispravka na verziju { $version } nije mogla da se instalira: { $error }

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
palette-theme = Tema: { $theme }
# Beside the theme in use now.
palette-current = trenutna

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatski: UTF-8, inače kodna stranica sistema Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, SAD (437)
encoding-cp850 = DOS, Zapadna Evropa (850)
encoding-cp852 = DOS, Centralna Evropa (852)
encoding-cp866 = DOS, ćirilica (866)
encoding-cp932 = Japanski, Shift-JIS (932)
encoding-euc-jp = Japanski, EUC-JP
encoding-cp936 = Kineski (pojednostavljeni), GBK (936)
encoding-gb18030 = Kineski (pojednostavljeni), GB18030
encoding-cp950 = Kineski (tradicionalni), Big5 (950)
encoding-cp949 = Korejski (949)
encoding-cp874 = Tajlandski (874)
encoding-cp1250 = Windows, Centralna Evropa (1250)
encoding-cp1251 = Windows, ćirilica (1251)
encoding-cp1252 = Windows, Zapadna Evropa (1252)
encoding-cp1253 = Windows, grčki (1253)
encoding-cp1254 = Windows, turski (1254)
encoding-cp1255 = Windows, hebrejski (1255)
encoding-cp1256 = Windows, arapski (1256)
encoding-cp1257 = Windows, baltički (1257)
encoding-cp1258 = Windows, vijetnamski (1258)
encoding-koi8-r = Ćirilica, KOI8-R
encoding-koi8-u = Ćirilica, KOI8-U
encoding-iso-8859-1 = Latinica 1 (ISO 8859-1)
encoding-iso-8859-2 = Latinica 2 (ISO 8859-2)
encoding-iso-8859-5 = Ćirilica (ISO 8859-5)
encoding-iso-8859-7 = Grčki (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Nije moguće pročitati „{ $name }“: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [1] U toku je { $count } zadatak. Otkazati ga i izaći?
    [one] U toku je { $count } zadatak. Otkazati ih i izaći?
    [few] U toku su { $count } zadatka. Otkazati ih i izaći?
   *[other] U toku je { $count } zadataka. Otkazati ih i izaći?
}
close-guard-close-question = { $count ->
    [1] U toku je { $count } zadatak. Otkazati ga i zatvoriti?
    [one] U toku je { $count } zadatak. Otkazati ih i zatvoriti?
    [few] U toku su { $count } zadatka. Otkazati ih i zatvoriti?
   *[other] U toku je { $count } zadataka. Otkazati ih i zatvoriti?
}
close-guard-quit = Otkaži i izađi
close-guard-close = Otkaži i zatvori
close-guard-keep-working = Nastavi rad

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Čitanje datoteke { $name }
job-adding = Dodavanje ključa { $name }
job-deleting = Brisanje ključa { $name }
job-exporting = Izvoženje ključa { $name }
job-making = Pravljenje ključa { $name }

## Buttons many dialogs share.

dialog-done = Gotovo
dialog-cancel = Otkaži
dialog-close = Zatvori
dialog-browse = Pregledaj…
dialog-dismiss = Odbaci

## A tab's name encoding.

encoding-as-settings = Kao u postavkama
encoding-hint = Za imena koja arhiva čuva kao bajtove: zip bez oznake UTF-8 i tar. Izaberite drugo ako imena izgledaju pogrešno.
encoding-title = Kodiranje imena za arhivu { $name }
encoding-read-as = Čitaj imena kao

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Isključeno
recovery-amount-suggested = { $amount } (predloženo)
# { $run } is a size: "31.2 MiB".
recovery-mends = popravljaju do { $places ->
    [one] { $places } oštećenog mesta
    [few] { $places } oštećena mesta
   *[other] { $places } oštećenih mesta
} ili { $run } uzastopno
recovery-mends-each-part = popravljaju do { $places ->
    [one] { $places } oštećenog mesta
    [few] { $places } oštećena mesta
   *[other] { $places } oštećenih mesta
} ili { $run } uzastopno, u svakom od { $parts ->
    [one] { $parts } dela
    [few] { $parts } dela
   *[other] { $parts } delova
}
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Poslednja izmena nije pokrivena: { $size } zapisala je verzija aplikacije BeeZip bez podataka za oporavak.
recovery-no-damage = Nema oštećenja u onome što pokrivaju podaci za oporavak.
recovery-damaged-own = { $count ->
    [one] Oštećenje samih podataka za oporavak na { $count } mestu
    [few] Oštećenja samih podataka za oporavak na { $count } mesta
   *[other] Oštećenja samih podataka za oporavak na { $count } mesta
}
recovery-damaged = { $count ->
    [one] Oštećenje na { $count } mestu
    [few] Oštećenja na { $count } mesta
   *[other] Oštećenja na { $count } mesta
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; podaci za oporavak mogu to da poprave.
recovery-damage-too-much = { $where }: više nego što podaci za oporavak popravljaju (do { $places } mesta ili { $run } uzastopno).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok
    [few] { $count } bloka
   *[other] { $count } blokova
} samih podataka za oporavak
repair-places = { $count ->
    [one] { $count } oštećeno mesto
    [few] { $count } oštećena mesta
   *[other] { $count } oštećenih mesta
} ({ $size })
repair-places-and-own = { $places } i { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Arhiva { $name } je popravljena na istom mestu (obnovljeno: { $rebuilt })
repair-mended-into = Arhiva { $name } je popravljena u datoteku { $out } (obnovljeno: { $rebuilt })
repair-couldnt-mend = Arhiva { $name } nije mogla da se popravi
repair-unmendable-parts = { $count ->
    [one] { $count } deo sa više oštećenja nego što popravljaju njegovi podaci za oporavak ostavljen je nepromenjen
    [few] { $count } dela sa više oštećenja nego što popravljaju njihovi podaci za oporavak ostavljena su nepromenjena
   *[other] { $count } delova sa više oštećenja nego što popravljaju njihovi podaci za oporavak ostavljeno je nepromenjeno
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Arhiva { $name } je vraćena na verziju { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = arhiva { $name } je vraćena na verziju { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Arhiva { $name } nije zahtevala popravku: njeni podaci za oporavak ne nalaze oštećenja
repair-not-needed = Arhiva { $name } nije zahtevala popravku

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Lozinka
slot-recovery-key = Ključ za oporavak
slot-public-key = Javni ključ
slot-post-quantum-key = Postkvantni javni ključ
slot-rsa-certificate = RSA certifikat
slot-ec-p256 = EC certifikat ili Ovaj računar (P-256)
slot-ec-p384 = EC certifikat (P-384)
slot-security-key = Bezbednosni ključ ili Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Ovaj računar
way-security-key = Bezbednosni ključ
way-ec-p256 = EC certifikat (P-256)

recipient-empty = Nalepite javni ključ ili otkucajte ime kontakta.
recipient-private-key = To je privatni ključ: svako ko ga ima može da otvori ono što on otvara. Umesto toga nalepite javni ključ (age1…).
recipient-signing-key = To je ključ za potpisivanje (bzsig1…): on proverava potpise, a arhive ne mogu da se šifruju za njega.
recipient-unknown = Nije javni ključ (age1… ili age1pq1…) niti ime kontakta.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (vaš)

protection-only-here-this-pc = Način „Ovaj računar“ je otvara samo na ovom računaru. Dodajte i lozinku, ključ za oporavak, bezbednosni ključ ili nečiji ključ, da bi mogla da se otvori i drugde.
protection-only-here-hello = Windows Hello je otvara samo na ovom računaru. Dodajte i lozinku, ključ za oporavak, bezbednosni ključ ili nečiji ključ, da bi mogla da se otvori i drugde.
protection-only-here-both = „Ovaj računar“ i Windows Hello je otvaraju samo na ovom računaru. Dodajte i lozinku, ključ za oporavak, bezbednosni ključ ili nečiji ključ, da bi mogla da se otvori i drugde.
protection-others-could-forge = Svako ko može ovo da otvori mogao bi i da napravi arhivu koju otvara vaša lozinka.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Otporno na kvantne računare: svaki način otvaranja je postkvantni.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [1] Nije otporno na kvantne računare: { $names } koristi klasične ključeve.
    [one] Nije otporno na kvantne računare: { $names } koriste klasične ključeve.
    [few] Nije otporno na kvantne računare: { $names } koriste klasične ključeve.
   *[other] Nije otporno na kvantne računare: { $names } koriste klasične ključeve.
}

recovery-key-length = Ključ za oporavak ima 48 cifara; ovaj ima { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Grupa { $group } ({ $digits }) sadrži grešku u kucanju.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Oko { $bits ->
    [one] { $bits } bita
    [few] { $bits } bita
   *[other] { $bits } bitova
}: veoma slaba, može se pogoditi za tren.
strength-weak = Oko { $bits ->
    [one] { $bits } bita
    [few] { $bits } bita
   *[other] { $bits } bitova
}: slaba. Četiri nasumične reči ili više su bezbednije.
strength-good = Oko { $bits ->
    [one] { $bits } bita
    [few] { $bits } bita
   *[other] { $bits } bitova
}: dobra.
strength-strong = Oko { $bits ->
    [one] { $bits } bita
    [few] { $bits } bita
   *[other] { $bits } bitova
}: jaka.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Proveravanje funkcije Windows Projected File System
folders-turning-on-projfs = Uključivanje funkcije Windows Projected File System
folders-extracting-into = Izdvajanje arhive { $name } u fasciklu
folders-opening-as = Otvaranje arhive { $name } kao fascikle
folders-opening = Otvaranje arhive { $name }
folders-closing = Zatvaranje arhive { $name }
folders-pick-title = Otvori kao fasciklu
folders-left-out-links = { $count ->
    [one] { $count } veza
    [few] { $count } veze
   *[other] { $count } veza
}
folders-left-out-names = { $count ->
    [one] { $count } ime koje Windows ne može da sadrži
    [few] { $count } imena koja Windows ne može da sadrži
   *[other] { $count } imena koja Windows ne može da sadrži
}
folders-left-out-unsafe = { $count ->
    [one] { $count } nebezbedna putanja
    [few] { $count } nebezbedne putanje
   *[other] { $count } nebezbednih putanja
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Nije prikazano: { $list }
    [few] Nije prikazano: { $list }
   *[other] Nije prikazano: { $list }
}
folders-open-already = Već je bila otvorena, u { $path }
folders-opened-copy = Kopija, izdvojena u { $path }; „Zatvori“ je uklanja
folders-opened-in = U { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Arhiva { $name } je otvorena kao kopija
folders-open-as-folder = Arhiva { $name } je otvorena kao fascikla
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [1] { $whose ->
        [added] datoteka koju ste dodali
        [changed] datoteka koju ste promenili
       *[both] datoteka koju ste dodali ili promenili
    }
    [one] { $whose ->
        [added] { $count } datoteka koju ste dodali
        [changed] { $count } datoteka koju ste promenili
       *[both] { $count } datoteka koju ste dodali ili promenili
    }
    [few] { $whose ->
        [added] { $count } datoteke koje ste dodali
        [changed] { $count } datoteke koje ste promenili
       *[both] { $count } datoteke koje ste dodali ili promenili
    }
   *[other] { $whose ->
        [added] { $count } datoteka koje ste dodali
        [changed] { $count } datoteka koje ste promenili
       *[both] { $count } datoteka koje ste dodali ili promenili
    }
}
# { $subject } is the phrase above.
folders-added-put = Stavljeno u arhivu { $archive }: { $subject }
folders-added-moved = Premešteno u { $folder }: { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Premešteno u { $folder } umesto u arhivu { $archive } ({ $why }): { $subject }
folders-added-deleted = Izbrisano: { $subject }
folders-closed = Zatvorena je arhiva { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Zatvorena je arhiva { $name }. { $line }
folders-closed-unchanged = Zatvorena je arhiva { $name }, ali se arhiva nije promenila
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Ova fascikla sadrži { $count } datoteku koju ste dodali. Zatvaranje uklanja fasciklu.
        [changed] Ova fascikla sadrži { $count } datoteku koju ste promenili. Zatvaranje uklanja fasciklu.
       *[both] Ova fascikla sadrži { $count } datoteku koju ste dodali ili promenili. Zatvaranje uklanja fasciklu.
    }
    [few] { $whose ->
        [added] Ova fascikla sadrži { $count } datoteke koje ste dodali. Zatvaranje uklanja fasciklu.
        [changed] Ova fascikla sadrži { $count } datoteke koje ste promenili. Zatvaranje uklanja fasciklu.
       *[both] Ova fascikla sadrži { $count } datoteke koje ste dodali ili promenili. Zatvaranje uklanja fasciklu.
    }
   *[other] { $whose ->
        [added] Ova fascikla sadrži { $count } datoteka koje ste dodali. Zatvaranje uklanja fasciklu.
        [changed] Ova fascikla sadrži { $count } datoteka koje ste promenili. Zatvaranje uklanja fasciklu.
       *[both] Ova fascikla sadrži { $count } datoteka koje ste dodali ili promenili. Zatvaranje uklanja fasciklu.
    }
}
folders-item-changed = { $name } (promenjeno)
folders-item-gone = { $name } (uklonjeno)
folders-close-title = Zatvori fasciklu
folders-none-open = Nijedna arhiva nije otvorena kao fascikla.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Fascikla { $name } je ostala otvorena kada su se BeeZip ili Windows poslednji put zaustavili, a sada je zatvorena. Datoteke koje ste dodali ili promenili nalaze se ovde: { $where }.
folders-cleaned-several = { $count ->
    [one] { $count } fascikla je ostala otvorena kada su se BeeZip ili Windows poslednji put zaustavili, a sada je zatvorena. Datoteke koje ste dodali ili promenili nalaze se ovde: { $where }.
    [few] { $count } fascikle su ostale otvorene kada su se BeeZip ili Windows poslednji put zaustavili, a sada su zatvorene. Datoteke koje ste dodali ili promenili nalaze se ovde: { $where }.
   *[other] { $count } fascikli je ostalo otvoreno kada su se BeeZip ili Windows poslednji put zaustavili, a sada su zatvorene. Datoteke koje ste dodali ili promenili nalaze se ovde: { $where }.
}
folders-cleaned-one = Jedna fascikla je ostala otvorena kada su se BeeZip ili Windows poslednji put zaustavili, a sada je zatvorena. Datoteke koje ste dodali ili promenili nalaze se ovde: { $where }.
folders-kept-title = Zadržane su datoteke koje ste dodali ili promenili

job-extracting = Izdvajanje arhive { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Izdvajanje stavke { $what } iz arhive { $name }
job-extracting-items-from = { $count ->
    [one] Izdvajanje { $count } stavke iz arhive { $name }
    [few] Izdvajanje { $count } stavke iz arhive { $name }
   *[other] Izdvajanje { $count } stavki iz arhive { $name }
}
job-measuring = Merenje arhive { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Prevlačenje iz arhive
drag-changed-since-signed = Arhiva je promenjena nakon potpisivanja, pa se njene datoteke ne prevlače napolje: izdvojite ih odavde ako ih i dalje želite.
drag-too-big = To je { $size }, više od { $cap } koliko prevlačenje podnosi: Istraživač datoteka bi prestao da reaguje dok se sve ne izdvoji. Umesto toga izdvojite odavde.

## Unlocking an encrypted archive.

unlock-kept = BeeZip drži ovu arhivu otključanom dok ne zatvorite njenu karticu i nikada ne čuva ono što otkucate.

job-opening = Otvaranje arhive { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Ažuriranje datoteke { $what } u arhivi { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip ključ za potpisivanje (ML-DSA-65 i Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algoritam koji BeeZip ne poznaje
# Whom a signature is from, inside the lines below.
signer-you = { $name } (vi)
signer-expired = { $name }, čiji je certifikat istekao
signer-revoked = { $name }, čiji je certifikat opozvan
signer-unknown = nepoznati potpisnik
signer-own-key = { $name } (vaš ključ za potpisivanje)
signer-certificate = { $subject } (certifikat)
signatures-changed = Promenjeno nakon potpisivanja
signatures-unchecked = { $count ->
    [1] Potpisano, ali potpis nije mogao da se proveri
    [one] Potpisano, ali potpisi nisu mogli da se provere
    [few] Potpisano, ali potpisi nisu mogli da se provere
   *[other] Potpisano, ali potpisi nisu mogli da se provere
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Potpisano: { $signers }
signatures-signed-by-unchecked = Potpisano: { $signers }; još { $count ->
    [one] { $count } potpis nije mogao da se proveri
    [few] { $count } potpisa nisu mogla da se provere
   *[other] { $count } potpisa nije moglo da se proveri
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] Uklanja se i njen potpis. BeeZip zatim nudi da je ponovo potpiše vašim ključem { $keys }.
    [one] Uklanjaju se i njeni potpisi ({ $count }). BeeZip zatim nudi da je ponovo potpiše vašim ključem { $keys }.
    [few] Uklanjaju se i njeni potpisi ({ $count }). BeeZip zatim nudi da je ponovo potpiše vašim ključem { $keys }.
   *[other] Uklanjaju se i njeni potpisi ({ $count }). BeeZip zatim nudi da je ponovo potpiše vašim ključem { $keys }.
}
signatures-dropped = { $count ->
    [1] Uklanja se i njen potpis: samo njen potpisnik može ponovo da je potpiše.
    [one] Uklanjaju se i njeni potpisi ({ $count }): samo njeni potpisnici mogu ponovo da je potpišu.
    [few] Uklanjaju se i njeni potpisi ({ $count }): samo njeni potpisnici mogu ponovo da je potpišu.
   *[other] Uklanjaju se i njeni potpisi ({ $count }): samo njeni potpisnici mogu ponovo da je potpišu.
}

keys-reading = Čitanje vaših ključeva
certificates-reading = Čitanje vaših certifikata
certificate-expired-warning = njegov certifikat je istekao, što ga ne sprečava da otvori arhivu
certificate-untrusted-warning = sistem nema poverenja u njegov certifikat, što ga ne sprečava da otvori arhivu

## Changing an archive.

edit-earlier-version = Ranija verzija je samo za čitanje.
edit-reading = Čitanje arhive…
delete-question-one = Izbrisati „{ $name }“ iz arhive { $archive }?
delete-question = { $count ->
    [one] Izbrisati { $count } stavku iz arhive { $archive }?
    [few] Izbrisati { $count } stavke iz arhive { $archive }?
   *[other] Izbrisati { $count } stavki iz arhive { $archive }?
}
rename-empty = Ime ne može biti prazno.
rename-separator = Ime ne sme da sadrži / ili \.
rename-dots = Ime ne može biti { $name }.

## The Open dialog's file types.

filter-archives = Arhive
filter-all-files = Sve datoteke

## The main window.

app-not-archive = Datoteka { $name } nije arhiva
app-not-archive-pack = BeeZip može da je spakuje u novu: prevucite je na prozor.
app-open-title = Otvori arhivu
app-opening = Otvaranje
app-update-title = Ažuriraj iz fascikle
app-recovery-data-title = Dodaj podatke za oporavak
app-recovery-data-not-now = U arhivu { $name } trenutno ne mogu da se dodaju podaci za oporavak.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Samo .bhive ima podatke za oporavak; arhiva { $name } je u formatu { $format }.
app-still-reading = Arhiva { $name } se još čita.
app-protection-title = Ko može da otvori arhivu
app-protection-earlier = { $name } je ranija verzija: promenite ko može da otvori arhivu na njenoj sopstvenoj kartici.
app-protection-not-encrypted = { $name } nije šifrovana .bhive arhiva: nema načina otvaranja koji bi se menjali.
app-sign-title = Potpiši
app-sign-not-now = Arhiva { $name } trenutno ne može da se potpiše.
app-sign-only-bhive = Samo .bhive može da se potpiše; arhiva { $name } je u formatu { $format }.
app-drop-cant-edit = Arhiva { $name } ne može da se uređuje: otpustite da biste spakovali datoteke u novu arhivu
app-drop-add = Otpustite da biste dodali u arhivu { $name }
app-drop-open = Otpustite arhivu da biste je otvorili ili datoteke da biste ih spakovali

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Otvori arhivu…
palette-open-as-folder = Otvori arhivu kao fasciklu…
palette-new = Nova arhiva…
palette-extract = Izdvoj arhivu { $name }…
palette-test = Testiraj arhivu { $name }
palette-open-folder = Otvori arhivu { $name } kao fasciklu
palette-add-files = Dodaj datoteke u arhivu { $name }…
palette-add-folder = Dodaj fasciklu u arhivu { $name }…
palette-update = Ažuriraj arhivu { $name } iz fascikle…
palette-rename = Preimenuj u arhivi { $name }
palette-delete = Izbriši izabrano iz arhive { $name }
palette-convert = Konvertuj arhivu { $name }…
palette-info = Informacije o arhivi { $name }
palette-encoding = Kodiranje imena za arhivu { $name }…
palette-protection = Ko može da otvori arhivu { $name }…
palette-sign = Potpiši arhivu { $name }…
palette-recovery-data = Dodaj podatke za oporavak u arhivu { $name }…
palette-repair = Popravi arhivu { $name }…
palette-close = Zatvori arhivu { $name }
palette-bench = Izmeri performanse kodeka…
palette-settings = Postavke…
palette-about = O aplikaciji BeeZip

job-testing = Testiranje arhive { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Dodaj datoteke u arhivu { $name }
browser-pick-folder-title = Dodaj fasciklu u arhivu { $name }
browser-test-damaged = Arhiva { $name } je oštećena
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Svaka stavka se i dalje čita.
browser-test-ok = Arhiva { $name } je u redu
browser-test-checked = { $count ->
    [one] Provereno: { $count } stavka, { $size }.
    [few] Provereno: { $count } stavke, { $size }.
   *[other] Provereno: { $count } stavki, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Putanja
browser-up = Jedna fascikla nagore
browser-up-title = Jedna fascikla nagore (Backspace)
browser-listing-cancelled = Učitavanje sadržaja je otkazano.
browser-couldnt-open = Otvaranje arhive { $name } nije uspelo
browser-list-again = Ponovo učitaj sadržaj
browser-open-left = Otvori ono što je ostalo
browser-open-left-hint = Kraj ove arhive nedostaje. BeeZip i dalje može da prikaže i izdvoji datoteke iz onoga što postoji.
browser-opening = Otvaranje arhive { $name }…
browser-extract-title = Izdvoj (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Izdvoj { $count } stavku
    [few] Izdvoj { $count } stavke
   *[other] Izdvoj { $count } stavki
}
browser-extract-all = Izdvoj sve
browser-test-title = Testiraj integritet arhive
browser-test = Testiraj
browser-open-folder = Otvori kao fasciklu
browser-open-folder-title = Otvori kao fasciklu: Istraživač datoteka prikazuje datoteke arhive i svaki program može da ih otvori
browser-info = Informacije o arhivi
browser-add-files = Dodaj datoteke…
browser-add-folder = Dodaj fasciklu…
browser-update = Ažuriraj iz fascikle…
browser-rename = Preimenuj
browser-rename-title = Preimenuj (F2)
browser-delete = Izbriši
browser-delete-title = Izbriši (Del)
browser-convert = Konvertuj…
browser-convert-title = Konvertuj u drugi format…
browser-sign = Potpiši…
browser-sign-title = Potpiši ili ukloni potpise…
browser-resize-tree = Promeni veličinu stabla fascikli
browser-resize-preview = Promeni veličinu pregleda
browser-items = { $count ->
    [one] { $count } stavka
    [few] { $count } stavke
   *[other] { $count } stavki
}
browser-selected = Izabrano: { $count }
browser-version-of = Verzija { $version } od { $versions }, samo za čitanje
browser-version = Verzija { $version }, samo za čitanje
browser-cut-short = Poslednja izmena je prekinuta
browser-missing-volumes = Nisu svi volumeni tu
browser-short-volumes = Nisu svi volumeni celi
browser-incomplete = Nepotpuno: prikazano je ono što je ostalo
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Ne može da se uređuje: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } spakovano u { $packed }{ $encrypted ->
    [yes] , šifrovana
   *[no] { "" }
}{ $solid ->
    [yes] , neprekidna
   *[no] { "" }
}

job-listing = Učitavanje sadržaja arhive { $name }
job-compacting = Sažimanje arhive { $name }
job-repairing = Popravljanje arhive { $name }
job-reading-versions = Čitanje verzija arhive { $name }

## An archive's info.

info-reading = Čitanje…
info-format = Format
info-version = Verzija
# After the version: "3 of 5, read-only".
info-read-only = , samo za čitanje
info-levels = Nivoi
info-entries = Stavke
info-entries-value = { $entries }: { $files ->
    [one] { $files } datoteka
    [few] { $files } datoteke
   *[other] { $files } datoteka
}, { $dirs ->
    [one] { $dirs } fascikla
    [few] { $dirs } fascikle
   *[other] { $dirs } fascikli
}, { $links ->
    [one] { $links } veza
    [few] { $links } veze
   *[other] { $links } veza
}
info-size = Veličina
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, spakovano u { $packed } ({ $ratio })
info-methods = Metodi
info-encryption = Šifrovanje
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nema
info-encryption-some = Neke stavke{ $names ->
    [yes] , uključujući imena
   *[no] { "" }
}
info-encryption-all = Sve stavke{ $names ->
    [yes] , uključujući imena
   *[no] { "" }
}
info-solid = Neprekidna
info-solid-blocks = { $solid ->
    [yes] Da
   *[no] Ne
} ({ $count ->
    [one] { $count } blok
    [few] { $count } bloka
   *[other] { $count } blokova
})
info-yes = Da
info-no = Ne
info-sfx = Samoraspakujuća
info-volumes = Volumeni
info-missing-volumes = Volumeni koji nedostaju
info-missing-volumes-hint = Datoteke čiji je bar jedan bajt u njima ne mogu da se izdvoje. Ostale mogu.
info-short-volumes = Skraćeni volumeni
info-short-volumes-hint = Datoteke čiji je bar jedan bajt iza kraja ovih volumena ne mogu da se izdvoje. Ostale mogu.
info-locked = Zaključana
info-locked-value = Da, zaštićena od izmena
info-recovery-record = Zapis za oporavak
info-comment = Komentar
info-note = Napomena

## A .bhive's versions, in its info.

versions-of = { $version } od { $versions }
versions-repair-question = Popraviti arhivu { $name }?
versions-repair-body = Njena izmena je prekinuta. BeeZip je vraća na verziju { $version }, poslednju potpunu, kakva je bila pre te izmene. Ono što je izmena zapisala biće izgubljeno.
versions-repair-body-size = Njena izmena je prekinuta. BeeZip je vraća na verziju { $version }, poslednju potpunu, kakva je bila pre te izmene. Ono što je izmena zapisala ({ $size }) biće izgubljeno.
versions-repair = Popravi
versions-repair-button = Popravi…
versions-cut-short = Izmena arhive { $name } je prekinuta.
versions-cut-short-shown = BeeZip prikazuje verziju { $version }, poslednju potpunu. Podaci koje je izmena ostavila posle nje ({ $size }) mogu da se odseku.
versions-cut-short-shown-earlier = BeeZip prikazuje verziju { $version }, poslednju potpunu. Podaci koje je izmena ostavila posle nje ({ $size }) mogu da se odseku. Otvorite sopstvenu karticu arhive da biste je popravili.
versions-title = Verzije
versions-description = Svaka izmena se dodaje na datoteku i čuva prethodnu verziju, koja može da se otvori samo za čitanje dok se arhiva ne sažme.
versions-written = Zapisano
versions-signed = Potpisano
versions-open = Otvori
versions-current = (trenutna)
versions-not-recorded = Nije zabeleženo
versions-shown-here = Prikazano ovde
versions-open-current = Otvori trenutnu verziju
versions-open-version = Otvori verziju { $version }
versions-open-version-title = Otvori verziju { $version }, samo za čitanje, na kartici
versions-earlier-use = Ranije verzije zauzimaju
versions-compact = Sažmi…
compact-title = Sažeti arhivu { $name }?
compact-description = BeeZip je ponovo zapisuje bez onoga što koriste samo njene ranije verzije. Verzije koje ne zadrži posle toga ne mogu da se otvore.
compact-description-size = BeeZip je ponovo zapisuje bez onoga što koriste samo njene ranije verzije ({ $size } ako ne zadrži nijednu). Verzije koje ne zadrži posle toga ne mogu da se otvore.
compact = Sažmi
compact-keep = Ranije verzije koje treba zadržati
compact-keep-none = Ostaje samo trenutna verzija.
compact-keep-some = { $count ->
    [1] Ostaje trenutna verzija, zajedno sa prethodnom.
    [one] Ostaje trenutna verzija, zajedno sa { $count } prethodnom.
    [few] Ostaje trenutna verzija, zajedno sa { $count } prethodne.
   *[other] Ostaje trenutna verzija, zajedno sa { $count } prethodnih.
}
compact-recovery-own = Zadrži postojeće: { $amount }
compact-recovery-none = Nema, kao sada
compact-recovery-off = Isključeno: izostavi ih
compact-recovery-off-hint = Sažeta arhiva ih nema.
compact-recovery-own-hint = Jedan blok za celu sažetu arhivu, u istoj količini.

## The tab strip.

tabs-label = Otvorene arhive
tabs-open = Otvori
tabs-open-title = Otvori arhivu (Ctrl+O)
tabs-new = Nova arhiva
tabs-new-title = Nova arhiva (Ctrl+N)
tabs-commands = Komande
tabs-commands-title = Sve komande (Ctrl+K)

## The entry list's columns.

column-name = Ime
column-size = Veličina
column-packed = Spakovano
column-modified = Izmenjeno
column-method = Metod
column-crc = CRC
column-encrypted = Šifrovano
column-name-sort = Sortiraj po imenu
column-size-sort = Sortiraj po veličini
column-packed-sort = Sortiraj po spakovanoj veličini
column-modified-sort = Sortiraj po datumu izmene
column-method-sort = Sortiraj po metodu
column-crc-sort = Sortiraj po CRC-u
column-encrypted-sort = Sortiraj po šifrovanju
# { $share } is a percentage: "36%".
entries-packed-share = { $share } originalne veličine
entries-loading = Učitavanje

## The folder tree.

tree-label = Fascikle
tree-open = Razvij { $name }
tree-close = Skupi { $name }
tree-failed = Nije moguće prikazati sadržaj ove fascikle.

job-planning = Planiranje izdvajanja arhive { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Kao u postavkama: { $value }

## The extract dialog.

extract-title = Izdvoj arhivu { $name }
extract = Izdvoj
extract-to-title = Izdvoj u
extract-show-plan = Prikaži plan
extract-changed-since-signed = Arhiva { $name } je promenjena nakon potpisivanja: ono što izdvojite možda nije ono što je potpisnik napravio.
extract-anyway = Ipak je izdvoj
extract-destination = Odredište
extract-smart = U fasciklu nazvanu po arhivi, ako sadrži više od jedne stavke
extract-all-entries = Sve stavke
extract-selected-none = Izabrane stavke (nijedna nije izabrana)
extract-selected = Izabrane stavke ({ $count })
extract-existing = Postojeće datoteke
extract-overwrite-ask = Pitaj svaki put
extract-overwrite-always = Zameni
extract-overwrite-newer = Zameni ako je kopija u arhivi novija
extract-overwrite-rename = Zadrži obe (preimenuj novu)
extract-overwrite-never = Preskoči
extract-password-hint = Samo za šifrovane stavke.
extract-strip = Ukloni fascikle
extract-strip-hint = Ukloni ovoliko početnih fascikli iz svake putanje.
extract-links = Pravi simboličke veze koje ostaju unutar odredišta
extract-plan-empty = Ništa ne bi bilo izdvojeno.
extract-plan = { $count ->
    [one] Bila bi zapisana { $count } stavka:
    [few] Bile bi zapisane { $count } stavke:
   *[other] Bilo bi zapisano { $count } stavki:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (preskočeno: { $why })

job-converting = Konvertovanje arhive { $name } u { $output }
job-creating = Pravljenje arhive { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Nijedan
level-name-fast = Brzi
level-name-balanced = Uravnoteženi
level-name-high = Visoki
level-name-max = Maksimalni
level-note-none = Bez kompresije
level-note-fast = zstd 3: najbrže
level-note-balanced = zstd 6: brzo i kompaktno
level-note-high = LZMA2: manja datoteka, mnogo sporije
level-note-max = LZMA2: najmanja datoteka, najsporije
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } je najbrže, { $max } daje najmanju datoteku
# { $value } is a level, or a level's name.
create-default = Podrazumevano: { $value }.
create-default-configured = Podrazumevano: { $value }, iz postavki.
create-recovery-hint = Omogućavaju komandi Popravi da obnovi oštećene delove arhive bajt po bajt.
create-recovery-hint-off = Omogućavaju komandi Popravi da obnovi oštećene delove arhive bajt po bajt. Podrazumevano isključeno.
create-recovery-hint-configured = Omogućavaju komandi Popravi da obnovi oštećene delove arhive bajt po bajt. Podrazumevano { $amount }, iz postavki.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (verzija { $version })
convert-keep-ways = Zadrži ko može da je otvori
convert-keep-ways-count = { $count ->
    [one] Zadrži ko može da je otvori: { $count } način otvaranja
    [few] Zadrži ko može da je otvori: { $count } načina otvaranja
   *[other] Zadrži ko može da je otvori: { $count } načina otvaranja
}
create-no-inputs = Dodajte datoteke ili fascikle za pakovanje.
create-no-output = Izaberite gde da se sačuva.
convert-drops-encryption-password = Arhiva { $name } je šifrovana: dodelite novoj arhivi lozinku ili zapišite njene stavke bez nje.
convert-drops-encryption-way = Arhiva { $name } je šifrovana: dodelite novoj arhivi način otvaranja ili zapišite njene stavke bez njega.
convert-drops-encryption-format = Arhiva { $name } je šifrovana, a format { $format } ne podržava šifrovanje: zapišite njene stavke bez lozinke ili izaberite drugi format.
create-weaker-zip = Šifrovanje u zip formatu ostavlja imena, veličine i datume čitljivim, a njegove lozinke se brzo pogađaju. .bhive skriva sve i usporava svaki pokušaj pogađanja.
create-weaker-7z = Šifrovanje u 7z formatu ne primećuje izmenjene bajtove, a njegove lozinke se brže pogađaju. .bhive skriva sve i usporava svaki pokušaj pogađanja.
create-use-bhive = Koristi .bhive
inputs-add-files-title = Dodaj datoteke
inputs-add-folders-title = Dodaj fascikle
inputs-label = Datoteke i fascikle
inputs-list = Ulazne stavke
inputs-empty = Dodajte datoteke ili fascikle ili ih prevucite ovde.
inputs-remove = Ukloni { $name }
convert-title = Konvertuj arhivu { $name }
convert = Konvertuj
create = Napravi
create-instead = Umesto toga, datoteke idu u novu arhivu.
convert-source = Izvor
create-save-as = Sačuvaj kao
create-level = Nivo
create-solid = Komprimuj datoteke zajedno: manja arhiva, ali sporije čitanje pojedinačne datoteke
create-threads-hint = Prazno koristi postavku iz konfiguracije; 0 znači jedna nit po jezgru.
create-password-hint = Ostavite prazno ako ne želite šifrovanje.
create-zipcrypto = ZipCrypto (slabo, za stare alate)
create-encrypt-names = Šifruj i imena datoteka
convert-who-can-open = Ko može da je otvori
convert-keeps-ways-hint = Nova arhiva se otvara isto kao { $name }. Opcija „Ko može da otvori arhivu“ to kasnije menja.
convert-new-ways = Novi načini otvaranja, izabrani ispod
convert-decrypt = Zapiši šifrovane stavke arhive { $name } bez lozinke
convert-or-password = Ili dodelite novoj arhivi lozinku iznad.
convert-or-way = Ili dodelite novoj arhivi način otvaranja iznad.
convert-cant-encrypt = Format { $format } ne podržava šifrovanje.
create-volumes = Podeli na volumene
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Veličina kao što je 100m, 4g ili 700MB. Prazno za jednu datoteku.
create-volumes-none = Nema
create-exclude = Izostavi
create-exclude-hint = Jedan obrazac po redu, na primer *.tmp ili node_modules.

job-adding-to = Dodavanje u arhivu { $name }
job-checking = Proveravanje arhive { $name }
job-updating = Ažuriranje arhive { $name }

## Adding files to an archive.

edit-overwrite-ask = Pitaj svaki put
edit-overwrite-always = Zameni stavku u arhivi
edit-overwrite-newer = Zameni je ako je datoteka novija
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Zadrži obe, uz dodavanje nove kao „ime (1)“
edit-overwrite-never = Preskoči datoteku
add-no-inputs = Dodajte datoteke ili fascikle koje treba staviti u nju.
add-password-names = Otkucajte lozinku arhive: njena imena su šifrovana.
add-password-new = Otkucajte lozinku za nove datoteke ili ih nemojte šifrovati.
add-names-encrypted-hint = Imena u arhivi su šifrovana, pa nove datoteke dobijaju njenu lozinku.
add-unencrypted-hint = Nove datoteke se dodaju nešifrovane, pored šifrovanih.
add-encrypt = Šifruj nove datoteke
add-title = Dodaj u arhivu { $name }
add = Dodaj
add-into = U fasciklu
add-into-hint = Fascikla unutar arhive; prazno za vrh. Biće napravljena ako ne postoji.
add-into-top = Vrh arhive
add-already-there = Već postoji
add-already-there-hint = Kada arhiva ima stavku sa putanjom datoteke.
add-method-hint = Za nove datoteke.
add-level-whole = Cela arhiva se ponovo komprimuje na ovom nivou.
add-level-own = Sopstveni nivo arhive, { $level }.
add-protection = Zaštita
add-protection-hint = Nove datoteke se šifruju kao i ostale i otvaraju ih isti načini otvaranja. Da biste promenili ko može da je otvori, koristite opciju „Ko može da otvori arhivu“.
add-drops-signatures = { $count ->
    [1] Dodavanje menja njen sadržaj, pa se njen potpis uklanja. Ponovo je potpišite ovde.
    [one] Dodavanje menja njen sadržaj, pa se uklanjaju njeni potpisi ({ $count }). Ponovo je potpišite ovde.
    [few] Dodavanje menja njen sadržaj, pa se uklanjaju njeni potpisi ({ $count }). Ponovo je potpišite ovde.
   *[other] Dodavanje menja njen sadržaj, pa se uklanjaju njeni potpisi ({ $count }). Ponovo je potpišite ovde.
}
add-sign-hint = Potpišite arhivu kada datoteke budu dodate.

## Updating an archive from a folder.

update-title = Ažuriraj arhivu { $name } iz fascikle
update-no-folder = Izaberite fasciklu iz koje se ažurira.
update-nothing = Nema šta da se ažurira: arhiva odgovara fascikli.
update-new = Novo
update-changed = Promenjeno
update-unchanged = Nepromenjeno
update-gone = Uklonjeno
update-description = Nove datoteke se dodaju, a promenjene se zamenjuju. Ostatak arhive se ne dira.
update = Ažuriraj
update-folder = Fascikla
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Njene datoteke su u arhivi pod { $path }/, kako ih čuva opcija Dodaj fasciklu.
update-folder-placeholder = Fascikla na disku
update-into-hint = Fascikla unutar arhive u koju je dodata; prazno za vrh.
update-changes = Promene
update-remove = Ukloni datoteke kojih više nema
update-content = Uporedi sadržaj (sporije)
update-content-hint = Datoteka čiji se bajtovi razlikuju smatra se promenjenom.
update-time-hint = Datoteka čija se veličina ili vreme izmene razlikuju smatra se promenjenom.
update-protection-hint = Nove datoteke se šifruju kao i ostale i otvaraju ih isti načini otvaranja.
update-drops-signatures = { $count ->
    [1] Ažuriranje menja njen sadržaj, pa se njen potpis uklanja. Ponovo je potpišite ovde.
    [one] Ažuriranje menja njen sadržaj, pa se uklanjaju njeni potpisi ({ $count }). Ponovo je potpišite ovde.
    [few] Ažuriranje menja njen sadržaj, pa se uklanjaju njeni potpisi ({ $count }). Ponovo je potpišite ovde.
   *[other] Ažuriranje menja njen sadržaj, pa se uklanjaju njeni potpisi ({ $count }). Ponovo je potpišite ovde.
}
update-sign-hint = Potpišite arhivu kada se ažurira.
update-plan = Šta bi se promenilo
update-checking = Proveravanje arhive { $name }…
update-more = { $count ->
    [one] još { $count } promena
    [few] još { $count } promene
   *[other] još { $count } promena
}

job-deleting-from = Brisanje iz arhive { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Preimenovanje stavke { $what } u arhivi { $name }

sign-again-deleting = Brisanjem su uklonjeni njeni potpisi. Ponovo je potpisati?
sign-again-renaming = Preimenovanjem su uklonjeni njeni potpisi. Ponovo je potpisati?
delete-cant-undo = Ovo ne može da se opozove.
rename-question = Preimenovati „{ $from }“ u „{ $to }“?
rename-new-name = Novo ime za „{ $name }“

## A file opened from an archive and changed in its app.

changed-title = Datoteka { $name } je promenjena
changed-question = Ažurirati je u arhivi { $name }?

## A program opened from an archive.

run-title = Pokrenuti { $name } iz arhive { $archive }?
run-description = Programi iz arhiva mogu da naškode računaru. Windows ga prvo proverava, kao i preuzetu datoteku.
run = Pokreni

folders-list = Otvorene fascikle
folders-heading = Otvorene kao fascikle
folders-copy-of = Kopija arhive { $archive }
folders-open-name = Otvori { $name }
folders-open-in-explorer = Otvori { $path } u Istraživaču datoteka
folders-open = Otvori
folders-close-name = Zatvori { $name }
folders-close-hint = Zatvori: fascikla nestaje
folders-closing-busy = Zatvaranje…
folders-offer-title = Otvori arhivu { $name } kao fasciklu
folders-offer-description = Windows može da prikaže arhive kao fascikle pomoću opcionalne funkcije Windows Projected File System. Uključiti je? (Windows traži dozvolu.)
folders-extract-instead = Izdvoj umesto toga
folders-turn-on = Uključi
folders-offer-note = „Izdvoj umesto toga“ stavlja kopiju arhive u fasciklu: ona zauzima prostor na disku, a „Zatvori“ je uklanja.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows prvo mora ponovo da se pokrene
folders-no-projfs-restart = Funkcija Windows Projected File System je uključena i prikazivaće arhive kao fascikle kada se Windows ponovo pokrene. BeeZip umesto toga može da izdvoji kopiju arhive { $name } u fasciklu.
folders-no-projfs-declined-title = Funkcija Windows Projected File System nije uključena
folders-no-projfs-declined = Windows nije dobio dozvolu da je uključi. BeeZip umesto toga može da izdvoji kopiju arhive { $name } u fasciklu.
folders-no-projfs-unsupported-title = Ovaj Windows ne može da prikaže arhive kao fascikle
folders-no-projfs-unsupported = Funkcija Windows Projected File System ovde nije dostupna. BeeZip umesto toga može da izdvoji kopiju arhive { $name } u fasciklu.
folders-no-projfs-failed-title = Korišćenje funkcije Windows Projected File System nije uspelo
folders-no-projfs-failed = BeeZip umesto toga može da izdvoji kopiju arhive { $name } u fasciklu.
folders-copy-note = Kopija zauzima prostor na disku, a „Zatvori“ je uklanja.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arhivu
folders-move-title = Premesti datoteke iz fascikle { $name } u
folders-close-question = Zatvoriti „{ $name }“?
folders-keep = Zadrži
folders-put = Stavi u arhivu
folders-move = Premesti…
folders-your-files = Vaše datoteke
folders-more = i još { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [1] „Zadrži“ je stavlja u „{ $folder }“, pored fascikle. „Premesti…“ je stavlja u fasciklu koju izaberete.
    [one] „Zadrži“ ih stavlja u „{ $folder }“, pored fascikle. „Premesti…“ ih stavlja u fasciklu koju izaberete.
    [few] „Zadrži“ ih stavlja u „{ $folder }“, pored fascikle. „Premesti…“ ih stavlja u fasciklu koju izaberete.
   *[other] „Zadrži“ ih stavlja u „{ $folder }“, pored fascikle. „Premesti…“ ih stavlja u fasciklu koju izaberete.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [1] „Stavi u arhivu“ je stavlja u { $archive } i iz nje uklanja ono što je nestalo iz fascikle.
        [one] „Stavi u arhivu“ ih stavlja u { $archive } i iz nje uklanja ono što je nestalo iz fascikle.
        [few] „Stavi u arhivu“ ih stavlja u { $archive } i iz nje uklanja ono što je nestalo iz fascikle.
       *[other] „Stavi u arhivu“ ih stavlja u { $archive } i iz nje uklanja ono što je nestalo iz fascikle.
    }
   *[no] { $count ->
        [1] „Stavi u arhivu“ je stavlja u { $archive }.
        [one] „Stavi u arhivu“ ih stavlja u { $archive }.
        [few] „Stavi u arhivu“ ih stavlja u { $archive }.
       *[other] „Stavi u arhivu“ ih stavlja u { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Ostavite prazno ako ne želite lozinku.
password-hide = Sakrij lozinku
password-show = Prikaži lozinku
password-suggest = Predloži lozinku
password-suggest-hint = Šest nasumičnih reči: oko 77 bitova
password-cost = Težina pogađanja
password-cost-standard = Standardna: oko 0,3 s za otvaranje, zahteva 1 GB memorije
password-cost-strong = Jaka: oko 1 s za otvaranje, zahteva 2 GB memorije
filter-certificates = Certifikati
filter-certificates-with-keys = Certifikati sa ključevima
recipients-pick-title = Šifruj za certifikate
recipients-label = Osobe i ključevi
recipients-hint = Šifrujte za nečiji javni ključ ili certifikat: ta osoba je otvara svojim privatnim ključem.
recipients-chips = Šifrovano za
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… ili age1pq1… ili ime kontakta
recipients-input = Javni ključ ili kontakt
recipients-add-contact = Dodaj kontakt
recipients-add-contact-option = Dodaj kontakt…
recipients-add-certificate = Dodaj certifikat
recipients-add-certificate-option = Dodaj certifikat…
certificate-file = Datoteka certifikata…
protection-recovery-key = Napravi ključ za oporavak: 48 cifara koje je otvaraju kada sve ostalo zakaže, prikazanih samo jednom
protection-this-pc = Dozvoli ovom računaru da je otvori, pomoću ključa u njegovom TPM-u koji ga nikada ne napušta
protection-pin = PIN za „Ovaj računar“
protection-pin-placeholder = PIN (opcionalno)
protection-pin-hint = TPM štiti PIN od pogađanja. Bez njega, svako ko je prijavljen na ovaj računar kao vi može da je otvori.
protection-security-key = Dozvoli bezbednosnom ključu da je otvori: Windows traži dodir
protection-windows-hello = Dozvoli funkciji Windows Hello da je otvori: vaše lice, otisak prsta ili PIN, samo na ovom računaru
sign-with-pick-title = Potpiši datotekom certifikata
sign-with = Potpiši pomoću
sign-with-hint = Potpis pokazuje ko ju je napravio i da se u njoj ništa nije promenilo od tada.
sign-with-chips = Potpisano pomoću
sign-with-none = Nema ključeva za potpisivanje: napravite ključ u Postavkama
sign-with-dont = Ne potpisuj
sign-with-add = Dodaj potpisnika…

job-reading-who-can-open = Čitanje načina otvaranja arhive { $name }
job-removing-way = Uklanjanje načina otvaranja arhive { $name }
job-adding-ways = Dodavanje načina otvaranja arhive { $name }
job-new-key = Pravljenje novog ključa za arhivu { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Napravi novi ključ
new-key-description = Svaka datoteka se ponovo zapečaćuje novim ključem i svaki način otvaranja se ponovo gradi, pa niko ko je zadržao stari ključ ne može da otvori kasnije verzije.
new-key-recipients = Ponovo izgraditi načine otvaranja za ove osobe? Arhiva navodi ko su one, ali svako ko je imao njen ključ mogao je to da promeni: proverite svaki ključ ili certifikat.
new-key-recipients-list = Primaoci
new-key-recipient-own = { $way }, vaš ključ { $name }
new-key-recipient-contact = { $way }, vaš kontakt { $name }
new-key-certificate = Ovde je poznat samo subjekat certifikata, kako ga arhiva navodi: proverite sa njegovim vlasnikom pre nego što ga ponovo izgradite.
new-key-password-hint = { $count ->
    [1] Ponovo otkucajte njenu lozinku ili novu: stara ne može da se pročita. Ostavite prazno da biste uklonili lozinku.
    [one] Ponovo otkucajte njenu lozinku ili novu: stara ne može da se pročita. Arhiva ima { $count } lozinku; novi ključ ima jednu. Ostavite prazno da biste uklonili lozinku.
    [few] Ponovo otkucajte njenu lozinku ili novu: stara ne može da se pročita. Arhiva ima { $count } lozinke; novi ključ ima jednu. Ostavite prazno da biste uklonili lozinku.
   *[other] Ponovo otkucajte njenu lozinku ili novu: stara ne može da se pročita. Arhiva ima { $count } lozinki; novi ključ ima jednu. Ostavite prazno da biste uklonili lozinku.
}
new-key-recovery-key = Ključ za oporavak se zamenjuje novim, prikazanim samo jednom: stari prestaje da radi.
new-key-security-key = Svaki bezbednosni ključ zahteva dodir.
new-key-windows-hello = Windows Hello traži vaše lice, otisak prsta ili PIN.
new-key-this-pc = „Ovaj računar“ može da zatraži PIN.
new-key-keep-portable = Zadržite bar jedan način otvaranja koji radi na drugom računaru.
who-remove-question = Ukloniti način otvaranja „{ $way }“ iz arhive { $name }?
who-remove-body = Više neće otvarati arhivu. Neko ko ju je ranije otvorio mogao je da zadrži njen ključ: novi ključ ga isključuje iz kasnijih verzija.
remove = Ukloni
who-title = Ko može da otvori arhivu { $name }
who-new-key-hint = Zapečati sve novim ključem
who-new-key = Novi ključ…
who-add-to-archive = Dodaj u arhivu
who-add-way = Dodaj način otvaranja…
who-reading = Čitanje…
who-ways = Načini otvaranja
who-your-key = (vaš ključ { $name })
who-contact = (kontakt { $name })
who-this-pc-only = Samo na ovom računaru.
who-post-quantum = Postkvantni.
who-classic = Klasični: kvantni računar bi mogao da ga otvori.
who-last-stays = Poslednji način otvaranja koji radi na drugom računaru ostaje
who-resists-quantum = Otporno na kvantne računare: svaki način otvaranja je postkvantni.
who-doesnt-resist-quantum = Nije otporno na kvantne računare: neki načini otvaranja koriste klasične ključeve.
who-removing-note = Uklanjanje načina otvaranja ne oduzima pristup: neko ko je ranije otvorio arhivu mogao je da zadrži njen ključ. Novi ključ ga isključuje iz kasnijih verzija.
who-add-password = Dodaj lozinku
who-add-password-hint = Ostavite prazno da ne biste dodali lozinku.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Koristi bezbednosni ključ ili Windows Hello
unlock-use-this-pc = Koristi „Ovaj računar“ ili svoj certifikat
unlock-use-certificate = Koristi svoj certifikat
unlock-use-key = Koristi svoj ključ
unlock-use-password = Koristi lozinku
unlock-use-recovery-key = Koristi ključ za oporavak
unlock-note-security-key = Windows traži dodir, PIN ili vaše lice.
unlock-note-pin = Windows može da zatraži PIN.
unlock-with-this-pc = Otključaj pomoću opcije „Ovaj računar“
unlock-pin-warning = Windows blokira TPM na nekoliko sati posle nekoliko pogrešnih PIN-ova. Ako niste sigurni, otvorite je na drugi način.
unlock = Otključaj
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arhiva je šifrovana.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Otvaranje nije uspelo: { $reason }
unlock-failed = Otvaranje nije uspelo. Pokušajte ponovo ili drugim načinom otvaranja.
unlock-recovery-key-hint = 48 cifara, u 8 grupa po 6.
unlock-here = Na ovom računaru
unlock-elsewhere = Drugi načini otvaranja
unlock-not-here = { $way }: nije na ovom računaru
unlock-this-job = BeeZip koristi ono što otkucate samo za ovaj zadatak i nikada to ne čuva.

job-signing = Potpisivanje arhive { $name }
job-removing-signatures = Uklanjanje potpisa iz arhive { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip ključ za oporavak arhive { $name }
recovery-key-sheet-opens = Otvara arhivu { $path } kada svi drugi načini otvaranja zakažu.
recovery-key-sheet-keep-away = Svako ko ga ima može da otvori arhivu: čuvajte ga na bezbednom mestu, daleko od arhive.
recovery-key-sheet-keep = Svako ko ga ima može da otvori arhivu: čuvajte ga na bezbednom mestu.
recovery-key-copied = Kopirano. Nalepite ga na bezbedno mesto pre nego što kopirate bilo šta drugo.
recovery-key-no-clipboard = Nije moguće pristupiti međuspremniku. Izaberite ključ i kopirajte ga.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } ključ za oporavak.txt
recovery-key-saved = Sačuvano u { $path }. Čuvajte datoteku negde drugde, ne pored arhive.
recovery-key-saving = Čuvanje ključa za oporavak
recovery-key-printed = Poslato na štampač. Čuvajte stranicu na bezbednom mestu.
recovery-key-title = Vaš ključ za oporavak
recovery-key-description = Otvara arhivu { $name } kada svi drugi načini otvaranja zakažu. BeeZip ga prikazuje samo ovaj put i ne čuva ga.
recovery-key-copy = Kopiraj
recovery-key-save = Sačuvaj…
recovery-key-print = Odštampaj…
recovery-key-keep-hint = Svako ko ga ima može da otvori arhivu. Čuvajte ga dalje od arhive: na papiru ili u menadžeru lozinki.
recovery-key-noted = Ključ je zapisan

## Signing a .bhive.

sign-title = Potpiši arhivu { $name }
sign-description = Potpis pokazuje ko je napravio njen sadržaj i da se ništa nije promenilo od tada. Promena toga ko može da je otvori zadržava potpise; promena njenih datoteka ih uklanja.
sign = Potpiši
sign-its-signatures = Njeni potpisi
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Ukloni potpis: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Vaši ključevi koji su je već potpisali: { $names }.

job-adding-contact = Dodavanje kontakta { $name }

## A .bhive's signatures.

signature-status-valid = Važeći
signature-status-changed = Ne podudara se: arhiva je promenjena nakon potpisivanja
signature-status-unknown-algorithm = Nije moguće proveriti: algoritam koji BeeZip ne poznaje
signature-status-not-checked = Nije moguće proveriti
contact-added = { $name } je sada kontakt
contact-added-body = Potpisi ovog kontakta od sada prikazuju njegovo ime.
contact-adding = Dodavanje kontakta
contact-name = Ime kontakta
contact-name-placeholder = Ime osobe
contact-add = Dodaj u kontakte
signature-check-certificate = Sistem nema poverenja u ovaj certifikat. Proverite njegov otisak, { $fingerprint }, sa potpisnikom, telefonom ili lično, pre nego što ga dodate.
signature-check-fingerprint = Proverite otisak sa potpisnikom, telefonom ili lično, pre nego što ga dodate.
signatures-title = Potpisi na arhivi { $name }
signature-signed-by = Potpisnik
signature-certificate-for = Certifikat za
signature-as-certificate-says = { $subject }, kako navodi certifikat
signature-status = Status
signature-known = Poznat
signature-not-known = Ne: nije vaš ključ, ključ kontakta ni certifikat u koji sistem ima poverenja
signature-fingerprint = Otisak
signature-certificate-fingerprint = Otisak certifikata
signature-issued-by = Izdavalac
signature-algorithm = Algoritam
signature-algorithm-post-quantum = { $name }, postkvantni
signature-signed-at = Vreme potpisivanja
signature-claimed = { $time }, kako tvrdi potpisnik: nije dokazano
signature-note = Napomena
# { $note } comes from the engine, in English.
signature-cant-add = Ne može da se doda u vaše kontakte: { $note }.
signature-untrusted = Sistem nema poverenja u ovaj certifikat. Proverite otisak sa potpisnikom pre nego što poverujete onome što je potpisao.
signature = Potpis
signature-line-certificate-for = certifikat za { $subject }
signature-details = Detalji…

job-adding-recovery-data = Dodavanje podataka za oporavak u arhivu { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Arhiva { $name } izgleda oštećeno. Njeni podaci za oporavak možda mogu da je poprave.
damage-looks-because = Arhiva { $name } izgleda oštećeno: { $message }. Njeni podaci za oporavak možda mogu da je poprave.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Ono što ne mogu da poprave je izgubljeno: { $message }.
damage-reads-in-full = Svaka stavka se i dalje čita u celosti.
damage-uncovered = Arhiva { $name } je oštećena na mestu koje njeni podaci za oporavak ne pokrivaju.
damage-uncovered-because = Arhiva { $name } je oštećena na mestu koje njeni podaci za oporavak ne pokrivaju: { $message }.
damage = Oštećenje
repair-button = Popravi…
damage-has-recovery-data = Ima podatke za oporavak, koji možda mogu da je poprave.
recovery-remove-question = Ukloniti podatke za oporavak iz arhive { $name }?
recovery-remove-body = BeeZip ponovo zapisuje arhivu bez njih, kao pri sažimanju. Komanda Popravi posle toga ne može da popravi njena oštećenja.
recovery-none = Nema
recovery-add-button = Dodaj podatke za oporavak…
recovery-remove-hint = Ponovo zapiši arhivu bez njenih podataka za oporavak
recovery-remove-button = Ukloni…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Podaci za oporavak { $mends }; { $before } → { $after }.
recovery-added = Podaci za oporavak su dodati u arhivu { $name }
recovery-add-title = Dodaj podatke za oporavak u arhivu { $name }
recovery-add-description = Podaci za oporavak omogućavaju komandi Popravi da obnovi oštećene delove arhive bajt po bajt. Dodaju se na kraj datoteke, pa im nije potrebna lozinka, zadržavaju potpise i ne dodaju verziju.
recovery-adding = Dodavanje…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Sada ima podatke za oporavak: { $line }. Ono što dodate pokriva celu arhivu; ono što već ima ostaje dok se arhiva ne sažme.
recovery-amount = Količina
recovery-amount-hint = Udeo u veličini arhive. Veća količina popravlja više oštećenja i za isto toliko povećava datoteku.

## Repairing a damaged .bhive.

repair-no-file = Izaberite datoteku u koju se zapisuje.
repair-same-file = Izaberite drugu datoteku ili je popravite na istom mestu.
repair-lost = { $count ->
    [one] { $count } deo je imao više oštećenja nego što podaci za oporavak popravljaju i ostavljen je kakav je bio: datoteke čiji su bajtovi tamo ne mogu da se pročitaju.
    [few] { $count } dela su imala više oštećenja nego što podaci za oporavak popravljaju i ostavljena su kakva su bila: datoteke čiji su bajtovi tamo ne mogu da se pročitaju.
   *[other] { $count } delova je imalo više oštećenja nego što podaci za oporavak popravljaju i ostavljeno je kakvo je bilo: datoteke čiji su bajtovi tamo ne mogu da se pročitaju.
}
repair-cut-short = Njena izmena je bila prekinuta: popravljena arhiva je vraćena na verziju { $version }, poslednju potpunu ({ $before } → { $after }).
repair-nothing-mended = Ništa u arhivi { $name } nije moglo da se popravi.
repair-nothing-needed = Ništa u arhivi { $name } nije trebalo popravljati.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Obnovljeno bajt po bajt: { $rebuilt }.
repair-mended-where-it-is = Arhiva { $name } je popravljena tamo gde se nalazi.
repair-title = Popravi arhivu { $name }
repair-showing = Prikazivanje popravljene arhive
repair-open-it = Otvori je
repair-mended-archive-label = Popravljena arhiva:
repair-description = BeeZip proverava arhivu pomoću njenih podataka za oporavak i obnavlja ono što je oštećeno, bajt po bajt.
repair-repairing = Popravljanje…
repair = Popravi
repair-mended-archive = Popravljena arhiva
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Pored nje, kao { $name }
repair-to-file = U drugu datoteku
repair-the-mended-archive = Popravljena arhiva
repair-in-place = Preko arhive { $name }, na istom mestu
repair-failing-disk = Na disku koji otkazuje, nova datoteka na drugom mestu je bezbednija.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Otkazano. Datoteke koje je zadatak počeo da zapisuje su uklonjene.
job-cancelled = Otkazano.
# A line in a job's copied log.
job-log-warning = Upozorenje: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Bila bi promenjena { $count } stavka u arhivi { $name }
    [few] Bile bi promenjene { $count } stavke u arhivi { $name }
   *[other] Bilo bi promenjeno { $count } stavki u arhivi { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] dodata { $count } datoteka
    [few] dodate { $count } datoteke
   *[other] dodato { $count } datoteka
}
edit-replaced = { $count ->
    [one] zamenjena { $count } stavka
    [few] zamenjene { $count } stavke
   *[other] zamenjeno { $count } stavki
}
edit-removed = { $count ->
    [one] uklonjena { $count } stavka
    [few] uklonjene { $count } stavke
   *[other] uklonjeno { $count } stavki
}
edit-renamed = { $count ->
    [one] preimenovana { $count } stavka
    [few] preimenovane { $count } stavke
   *[other] preimenovano { $count } stavki
}
# The last part was added files.
edit-done-to = { $parts } u arhivu { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } u arhivi { $name }
# The last part was removed entries.
edit-done-from = { $parts } iz arhive { $name }
edit-nothing = Ništa nije promenjeno u arhivi { $name }
edit-unchanged = { $count ->
    [one] { $count } datoteka nepromenjena
    [few] { $count } datoteke nepromenjene
   *[other] { $count } datoteka nepromenjeno
}
edit-in-place = sačuvano na istom mestu
edit-copied = { $count ->
    [one] { $count } stavka kopirana bez izmena
    [few] { $count } stavke kopirane bez izmena
   *[other] { $count } stavki kopirano bez izmena
}
edit-recompressed = { $count ->
    [one] { $count } stavka ponovo komprimovana
    [few] { $count } stavke ponovo komprimovane
   *[other] { $count } stavki ponovo komprimovano
}
edit-skipped = { $count ->
    [one] { $count } datoteka preskočena
    [few] { $count } datoteke preskočene
   *[other] { $count } datoteka preskočeno
}
edit-unencrypted = { $count ->
    [one] { $count } nova datoteka nije šifrovana
    [few] { $count } nove datoteke nisu šifrovane
   *[other] { $count } novih datoteka nije šifrovano
}
summary-volumes = { $count ->
    [one] { $count } volumen
    [few] { $count } volumena
   *[other] { $count } volumena
}
summary-extract-would = { $count ->
    [one] Bila bi izdvojena { $count } stavka u { $dest }
    [few] Bile bi izdvojene { $count } stavke u { $dest }
   *[other] Bilo bi izdvojeno { $count } stavki u { $dest }
}
summary-skipped = preskočeno: { $count }
summary-renamed = preimenovano: { $count }
summary-extracted = { $count ->
    [one] Izdvojena { $count } datoteka, { $size }, u { $dest }
    [few] Izdvojene { $count } datoteke, { $size }, u { $dest }
   *[other] Izdvojeno { $count } datoteka, { $size }, u { $dest }
}
summary-create-would = { $count ->
    [one] Bila bi dodata { $count } stavka
    [few] Bile bi dodate { $count } stavke
   *[other] Bilo bi dodato { $count } stavki
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Zapisano { $what }: { $count } datoteka, { $before } spakovano u { $after } ({ $ratio })
    [few] Zapisano { $what }: { $count } datoteke, { $before } spakovano u { $after } ({ $ratio })
   *[other] Zapisano { $what }: { $count } datoteka, { $before } spakovano u { $after } ({ $ratio })
}
summary-tested = { $count ->
    [1] { $count } stavka je u redu (pročitano: { $size })
    [one] Sve stavke su u redu: { $count } (pročitano: { $size })
    [few] Sve stavke su u redu: { $count } (pročitano: { $size })
   *[other] Sve stavke su u redu: { $count } (pročitano: { $size })
}
summary-versions = { $count ->
    [one] { $count } verzija
    [few] { $count } verzije
   *[other] { $count } verzija
}
summary-versions-cut-short = { $count ->
    [one] { $count } verzija; poslednja izmena je prekinuta
    [few] { $count } verzije; poslednja izmena je prekinuta
   *[other] { $count } verzija; poslednja izmena je prekinuta
}
summary-compacted = { $count ->
    [one] Arhiva { $name } je sažeta, zadržana je { $count } verzija
    [few] Arhiva { $name } je sažeta, zadržane su { $count } verzije
   *[other] Arhiva { $name } je sažeta, zadržano je { $count } verzija
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Podaci za oporavak su dodati u arhivu { $name }: { $mends }
summary-convert-would = { $count ->
    [one] Bila bi zapisana { $count } stavka
    [few] Bile bi zapisane { $count } stavke
   *[other] Bilo bi zapisano { $count } stavki
}
summary-converted = { $count ->
    [one] Zapisano { $what }: { $count } datoteka, { $before } u { $after }
    [few] Zapisano { $what }: { $count } datoteke, { $before } u { $after }
   *[other] Zapisano { $what }: { $count } datoteka, { $before } u { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; izostavljena je { $count } stavka koju ne može da sadrži
    [few] { $text }; izostavljene su { $count } stavke koje ne može da sadrži
   *[other] { $text }; izostavljeno je { $count } stavki koje ne može da sadrži
}
summary-opened = Otvoreno: { $path }
summary-wrote = Zapisano: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [1] { $count } način otvaranja, postkvantni
        [one] { $count } način otvaranja, svi postkvantni
        [few] { $count } načina otvaranja, svi postkvantni
       *[other] { $count } načina otvaranja, svi postkvantni
    }
    [some] { $count ->
        [1] { $count } način otvaranja, klasični
        [one] { $count } način otvaranja, neki od njih klasični
        [few] { $count } načina otvaranja, neki od njih klasični
       *[other] { $count } načina otvaranja, neki od njih klasični
    }
   *[none] { $count ->
        [one] { $count } način otvaranja
        [few] { $count } načina otvaranja
       *[other] { $count } načina otvaranja
    }
}
summary-signatures = { $count ->
    [0] Sada nema potpisa
    [one] Sada ima { $count } potpis
    [few] Sada ima { $count } potpisa
   *[other] Sada ima { $count } potpisa
}
summary-folders = { $count ->
    [one] { $count } otvorena fascikla
    [few] { $count } otvorene fascikle
   *[other] { $count } otvorenih fascikli
}
summary-projfs-on = Windows Projected File System: uključeno
summary-projfs-off = Windows Projected File System: isključeno
summary-projfs-restart_needed = Windows Projected File System: uključuje se kada se Windows ponovo pokrene
summary-projfs-unsupported = Windows Projected File System: ovde nije dostupno
summary-enabled-on = Funkcija Windows Projected File System je uključena
summary-enabled-restart_needed = Funkcija Windows Projected File System je uključena: radiće kada se Windows ponovo pokrene
summary-enabled-declined = Funkcija Windows Projected File System nije uključena: Windows nije dobio dozvolu
summary-key-made = Napravljeno: { $name } ({ $fingerprint })
summary-key-added = Dodato: { $name } ({ $fingerprint })
summary-key-deleted = Izbrisano: { $name }
summary-key-exported = Ključ je izvezen
summary-keys = { $count ->
    [one] { $count } ključ
    [few] { $count } ključa
   *[other] { $count } ključeva
}
summary-certificates = { $count ->
    [one] { $count } certifikat
    [few] { $count } certifikata
   *[other] { $count } certifikata
}
job-no-clipboard = Nije moguće pristupiti međuspremniku
job-no-clipboard-body = Umesto toga izaberite tekst zadatka i kopirajte ga.
job-copy-hint = Kopiraj naslov, rezultat i evidenciju zadatka
job-copied = Kopirano
job-progress-bytes = { $done } od { $total }
job-progress-entries = { $count ->
    [one] { $done } od { $count } stavke
    [few] { $done } od { $count } stavke
   *[other] { $done } od { $count } stavki
}
job-progress-entries-done = { $count ->
    [one] { $count } stavka
    [few] { $count } stavke
   *[other] { $count } stavki
}
job-not-done = Nije završeno
job-hide-log = Sakrij evidenciju
job-log = Evidencija ({ $count })
job-show-report = Prikaži izveštaj
job-log-label = { $title }: evidencija
job-log-more = { $count ->
    [one] Još { $count } red: „Kopiraj“ kopira celu evidenciju.
    [few] Još { $count } reda: „Kopiraj“ kopira celu evidenciju.
   *[other] Još { $count } redova: „Kopiraj“ kopira celu evidenciju.
}
jobs-none = Nema zadataka
jobs-finished = { $count ->
    [one] { $count } završen zadatak
    [few] { $count } završena zadatka
   *[other] { $count } završenih zadataka
}
jobs-running = { $count ->
    [one] { $count } zadatak u toku
    [few] { $count } zadatka u toku
   *[other] { $count } zadataka u toku
}
jobs = Zadaci
jobs-resize = Promeni veličinu okna sa zadacima
jobs-clear = Obriši završene
jobs-hide = Sakrij
jobs-show = Prikaži
jobs-list = Lista zadataka

## The report of an extraction that met unsafe entries.

report-title = Stavke koje nisu izdvojene onako kako su sačuvane
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Preskočeno ({ $count })
report-renamed = Preimenovano ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = zapisano kao
report-empty = Izveštaj je prazan.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Ništa nije zapisano. Ono što ne mogu da poprave je izgubljeno; izdvajanje i dalje vadi svaku datoteku do koje oštećenje ne dopire.
job-window-not-extracted = Nije izdvojeno: arhiva je promenjena nakon potpisivanja.
job-window-changed-title = Arhiva { $name } je promenjena nakon potpisivanja
job-window-dont-extract = Ne izdvajaj
job-window-extract-anyway = Ipak je izdvoj
job-window-changed-warning = Ono što izdvojite možda nije ono što je potpisnik napravio.
job-window-already-there = „{ $name }“ već postoji
job-window-skip = Preskoči
job-window-keep-both = Zadrži obe
job-window-replace = Zameni
job-window-add-to-it = Dodaj u nju
job-window-add-to-it-hint = „Dodaj u nju“ dodaje datoteke u nju i pita za one koje već sadrži.
job-window-keep-both-hint = „Zadrži obe“ zapisuje { $name } pored nje.
# How long a job has left: "2 min left".
job-time-left = Preostalo: { $time }
job-window-open-folder = Otvori fasciklu
job-window-skipped = Preskočeno: arhiva je ostala kakva je bila.
job-window-done = Gotovo
job-window-cancelled = Otkazano
job-window-failed = { $title } nije uspelo
job-window-some-failed = Gotovo, neuspešno: { $failed } od { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } od { $count }
job-window-results = Rezultati

## Password and overwrite prompts.

password-needed = Potrebna je lozinka
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: stavka „{ $name }“ je šifrovana.
password-this-job = BeeZip je koristi samo za ovaj zadatak i nikada je ne čuva.
overwrite-Replace = Zameni
overwrite-ReplaceAll = Zameni sve
overwrite-Skip = Preskoči
overwrite-SkipAll = Preskoči sve
overwrite-Rename = Zadrži obe
overwrite-already-in = „{ $name }“ već postoji u arhivi { $archive }
overwrite-exists = Datoteka sa ovim imenom postoji
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Zameni“ stavlja novu datoteku na njeno mesto; „Zadrži obe“ je dodaje pod novim imenom, na primer „ime (1).txt“.
overwrite-extracting-hint = „Zadrži obe“ je izdvaja pod novim imenom, na primer „ime (1).txt“.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = sve
bench-cell-all-threads = { $cell }, sve niti
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } nit
    [few] { $cell }, { $count } niti
   *[other] { $cell }, { $count } niti
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Prikazana brzina
bench-compression-speed = Brzina kompresije
bench-decompression-speed = Brzina dekompresije
bench-codecs = Kodeci
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 nit · ■ više niti · ◆ sve niti
bench-empty = Svaka ćelija se prikazuje ovde kada se završi.
bench-axis-compression = Brzina kompresije, MB/s (logaritamska skala)
bench-axis-decompression = Brzina dekompresije, MB/s (logaritamska skala)
bench-axis-size = Veličina posle kompresije (manja je više)
bench-tip-size = { $percent } veličine ({ $size })
bench-tip-compressing = Komprimovanje: { $speed }, { $memory } memorije
bench-tip-decompressing = Dekomprimovanje: { $speed }, { $memory } memorije
bench-results = Rezultati merenja performansi
bench-codec = Kodek
bench-compressing = Komprimovanje
bench-decompressing = Dekomprimovanje
bench-memory-compressing = Memorija pri komprimovanju
bench-memory-decompressing = Memorija pri dekomprimovanju
bench-time = Vreme
# { $error } comes from the engine, in English.
bench-cell-failed = Nije uspelo: { $error }
bench-grid-default = Uobičajeni kodeci i nivoi (oko 10 sekundi)
bench-grid-full = Svaki kodek na svakom nivou (nekoliko minuta)
bench-grid-threads = zstd i xz na 1, 4 i svim nitima (64 MB, oko jedan minut)
bench = Merenje performansi
bench-pick-title = Merenje performansi na datoteci
bench-description = Svaki kodek komprimuje i dekomprimuje uzorak u memoriji. Ništa se ne zapisuje.
bench-sample = Uzorak
bench-sample-own = Uzorak aplikacije BeeZip: 8 MB teksta, JSON-a, koda, binarnih tabela i nasumičnih bajtova
bench-sample-file = Datoteka, pročitana kao 16 isečaka raspoređenih kroz nju
bench-file = Datoteka
bench-cells-label = Ćelije
bench-cancelled = { $cells ->
    [one] Otkazano posle { $cells } ćelije, { $secs } s.
    [few] Otkazano posle { $cells } ćelije, { $secs } s.
   *[other] Otkazano posle { $cells } ćelija, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } ćelija za { $secs } s; logičkih procesora: { $cpus }.
    [few] { $cells } ćelije za { $secs } s; logičkih procesora: { $cpus }.
   *[other] { $cells } ćelija za { $secs } s; logičkih procesora: { $cpus }.
}
bench-failed = Neuspešno: { $count }.
bench-cell-of = Ćelija { $cell } od { $count }: { $current }
bench-preparing = Pripremanje uzorka…

## About BeeZip, and the update banner.

about-notices-failed = Obaveštenja nisu mogla da se učitaju. THIRD_PARTY_NOTICES.md se nalazi pored datoteke BeeZip.exe.
about-loading = Učitavanje…
about-checking = Proveravanje…
about-up-to-date = BeeZip { $version } je najnovija verzija.
about-available-download = Dostupan je BeeZip { $version }: traka ispod kartica ga preuzima.
about-available-install = Dostupan je BeeZip { $version }: traka ispod kartica ga instalira.
about-store = Microsoft Store ažurira ovu kopiju aplikacije BeeZip.
about-check = Potraži ispravke
about-update-check = Provera ispravki
about-title = O aplikaciji BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile } verzija.
about-version-commit = BeeZip { $version }, { $platform }, { $profile } verzija, komit { $commit }.
about-license = Licencirano pod licencom MIT ili Apache-2.0, po vašem izboru.
about-formats = Formati
about-read = Čitanje
about-encrypt = Šifrovanje
about-codecs = Kodeci: { $codecs }. Svaki format može da se podeli na volumene („a.zip.001“…), a podeljena arhiva se otvara iz bilo kog svog dela.
about-notices = Obaveštenja nezavisnih proizvođača
update-downloading-share = Preuzimanje… { $share }
update-downloading = Preuzimanje…
update-waiting = { $count ->
    [1] Čeka se da se zadatak završi…
    [one] Čeka se da se završi { $count } zadatak…
    [few] Čeka se da se završe { $count } zadatka…
   *[other] Čeka se da se završi { $count } zadataka…
}
update-installing = Instaliranje; BeeZip se ponovo pokreće…
update-available = Dostupan je BeeZip { $version }.
update-whats-new = Šta je novo
update-download = Preuzmi
update-when-jobs-finish = Ažuriraj kada se zadaci završe
update-and-restart = Ažuriraj i ponovo pokreni

## Copy as CLI.

cli-no-clipboard = Nije moguće pristupiti međuspremniku. Izaberite red iznad i kopirajte ga.
cli-copy-hint = Kopiraj komandu beezip koja radi isto
cli-copy = Kopiraj kao CLI
cli-password-left-out = Lozinka je izostavljena; komanda je traži.

## The preview pane.

preview-too-big = Ova slika je veća od 16 MB, prevelika za pregled. Izdvojite je da biste je otvorili.
preview-cancelled = Pregled je otkazan.
preview-first-64k = Prikazuje se prvih 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Neki bajtovi nisu bili UTF-8 i prikazuju se kao �.
preview-load-more = Učitaj još
preview-sha256-no-clipboard = Umesto toga izaberite SHA-256 i kopirajte ga.
preview-copy-sha256 = Kopiraj SHA-256
preview-copy-sha256-hint = Kopiraj SHA-256 datoteke
preview-select = Izaberite datoteku da biste je pregledali.
preview-solid = Ova arhiva je neprekidna: pregled datoteke dekodira sve što je sačuvano pre nje u njenom bloku, što može da potraje.
preview-files = Pregled datoteka

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Komande
palette-placeholder = Otkucajte komandu ili radnju…
palette-no-match = Nijedna komanda se ne podudara.
# The list of what matches what was typed, for screen readers.
palette-matches = Predlozi
form-no-arguments = Ova komanda nema argumente.
form-choose = Izaberi…
form-default = Podrazumevano
form-one-per-line = Jedan po redu

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dvaput kliknite za podrazumevanu širinu)
splitter-hint-height = { $label } (dvaput kliknite za podrazumevanu visinu)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Otvara arhive, postkvantni (age1pq1…)
key-kind-classic = Otvara arhive, klasični (age1…), za starije age alate
key-kind-signing = Potpisuje arhive (bzsig1…)
key-kind-short-post-quantum = Otvara arhive, postkvantni
key-kind-short-classic = Otvara arhive, klasični
key-kind-short-signing = Potpisuje arhive
key-kind-short-certificate = Certifikat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, izdavalac: { $issuer }
contact-certificate-self = { $who }, samopotpisan
contact-certificate-until = { $text }, važi do { $day }
contact-certificate-expired = { $text }, istekao { $day }
keys-sealed-windows = Windows čuva privatne ključeve zapečaćene za vaš nalog i oni nikada ne napuštaju ovaj računar osim ako ne napravite njihovu rezervnu kopiju.
keys-sealed-macos = Privatni ključevi se čuvaju u vašem Keychain-u za prijavljivanje i nikada ne napuštaju ovaj Mac osim ako ne napravite njihovu rezervnu kopiju.
keys-sealed-other = Privatni ključevi se čuvaju u datotekama koje samo vi možete da čitate, kao što age i ssh čuvaju svoje.
keys-no-clipboard-body = Kliknite na prozor i pokušajte ponovo.
keys-backup-title = Rezervna kopija ključa { $name }
keys-backup-description = Svako ko ovo ima može da otvori ono što ključ otvara ili da potpisuje u vaše ime. Čuvajte ga van mreže, na bezbednom mestu.
keys-private-copied = Privatni ključ je kopiran
keys-certificate-copied = Kopiran je certifikat: { $name }
keys-public-copied = Kopiran je javni ključ: { $name }
keys-show-private-question = Prikazati privatni ključ „{ $name }“?
keys-show-private-body = { $signing ->
    [yes] Svako ko ga ima može da otvori ono što on otvara ili da potpisuje u vaše ime.
   *[no] Svako ko ga ima može da otvori ono što on otvara.
}
keys-show-it = Prikaži ga
keys-delete-own-signing = Više nećete moći da potpisujete ovim ključem.
keys-delete-own = Arhive koje otvara samo ovaj ključ više neće moći da se otvore.
keys-delete-contact = Više se neće nuditi pri pravljenju arhiva.
keys-delete-question = Izbrisati „{ $name }“?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, dodat { $date }
# { $reason } comes from the system, in English.
keys-refused = Prepoznaje potpise ovog kontakta; arhive ne mogu da se šifruju za njega: { $reason }
keys-copy-certificate = Kopiraj certifikat „{ $name }“
keys-copy-public = Kopiraj javni ključ „{ $name }“
keys-copy-certificate-hint = Kopiraj certifikat (PEM)
keys-copy-public-hint = Kopiraj javni ključ, za deljenje
keys-backup-hint = Prikaži privatni ključ, za rezervnu kopiju
keys-backup = Rezervna kopija…
keys-delete-name = Izbriši „{ $name }“
keys-ready = Ključ { $name } je spreman
keys-ready-signing = Izaberite ga u odeljku „Potpiši pomoću“.
keys-ready-share = Podelite njegov javni ključ da bi drugi mogli da šifruju za vas.
keys-make = Napravi ključ
keys-name-placeholder = Ime, na primer Posao
keys-what-for = Čemu služi
keys-make-button = Napravi
keys-add = Dodaj ključ ili certifikat
filter-keys-certificates = Ključevi i certifikati
keys-one-of-yours = { $name } je jedan od vaših ključeva
keys-add-hint = Javni ključ (age1…, age1pq1…, bzsig1…) ili nečiji certifikat (.cer, .crt, .der, .pem) postaje kontakt; privatni ključ postaje vaš.
keys-whose = Čiji je
keys-paste-instead = Umesto toga nalepi
keys-key = Ključ
keys-paste-placeholder = Ovde nalepite ključ ili certifikat
keys-from-file = Iz datoteke…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Može za šifrovanje i potpisivanje
certificate-can-encrypt = Može za šifrovanje
certificate-can-sign = Može za potpisivanje
certificate-cant = Ne može da se koristi
certificate-key-software = njegov privatni ključ je ovde
certificate-key-smart-card = njegov privatni ključ je na pametnoj kartici
certificate-key-tpm = njegov privatni ključ je u TPM-u
certificate-key-file = njegov privatni ključ je u datoteci
certificate-no-key = ovde nema privatnog ključa
certificate-untrusted = sistem nema poverenja u njega
certificate-expired = istekao
certificates-list-failed = Nije moguće prikazati certifikate: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Nijedan certifikat u skladištima Lično ili Druge osobe ne može da šifruje ili potpisuje.
certificates-none-macos = Nijedan certifikat u vašem Keychain-u ne može da šifruje ili potpisuje.
certificates-none-other = Na Linuxu certifikati potiču iz datoteka: izaberite jedan u odeljku „Osobe i ključevi“.
certificates-title = Certifikati
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Izdavalac: { $issuer }, { $algorithm }, važi do { $date }
certificate-line-store = Izdavalac: { $issuer }, { $algorithm }, važi do { $date }, u skladištu { $store }
certificate-store-other-people = Druge osobe
certificate-store-personal = Lično
certificate-cant-encrypt = Ne može da šifruje: { $reason }
keys-yours = Vaši ključevi
# { $sealed } says where the private keys are kept.
keys-yours-description = Ključevi za koje arhive mogu da se šifruju i ključevi koji ih potpisuju. { $sealed }
keys-list-failed = Nije moguće prikazati vaše ključeve: { $error }
keys-none = Još nema ključeva.
keys-contacts = Kontakti
keys-contacts-description = Javni ključevi i certifikati drugih osoba, po imenu, za šifrovanje za njih i prepoznavanje njihovih potpisa.
keys-no-contacts = Još nema kontakata.
certificates-description = Certifikati koje sistem ima, a koji mogu da šifruju ili potpisuju arhive.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = putanja izlazi napolje pomoću ..
skip-reason-outside-dest = vodi van odredišta
skip-reason-links-disabled = veze su isključene
skip-reason-link-outside = veza vodi van odredišta
skip-reason-link-target-missing = cilj veze ne postoji
skip-reason-invalid-path = neispravna putanja
skip-reason-unsupported = nije podržano
skip-reason-unreadable = ne može da se pročita
skip-reason-exists = već postoji
skip-reason-not-newer = nije novija od postojeće
skip-reason-blocked = blokirano
skip-reason-link-failed = pravljenje veze nije uspelo
