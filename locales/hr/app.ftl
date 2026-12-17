# BeeZip's app, in Croatian (hr).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (hr): the words this translation uses throughout.
# archive → arhiva
# entry → stavka (u arhivi)
# item → stavka (as Windows counts them); a menu's item → stavka izbornika
# file → datoteka
# folder → mapa
# extract → izdvoji, izdvajanje (Windows: „Izdvoji sve…“)
# compress → komprimiraj, komprimiranje (Windows: „komprimirana (zipana) mapa“); pack → spakiraj
# add → dodaj
# open → otvori
# test → testiraj, testiranje
# convert → pretvori, pretvorba
# repair → popravi, popravak (the command, „Popravi“)
# mend → popraviti (what recovery data does); rebuild → obnoviti
# recovery data → podaci za oporavak
# recovery key → ključ za oporavak
# password → lozinka
# key → ključ
# public key → javni ključ; private key → privatni ključ
# contact → kontakt
# certificate → certifikat
# signature / sign → potpis / potpiši, potpisivanje; signer → potpisnik
# encrypt / encrypted → šifriraj / šifriran; encrypt to someone → šifriraj za nekoga
# unlock → otključaj
# way in → način otvaranja
# overwrite → zamijeni (Windows: „Zamijeni“)
# skip → preskoči; leave out (a pattern) → izostavi
# job → zadatak
# version → verzija
# damaged → oštećen
# settings → postavke (the page: Postavke)
# preview → pretpregled
# preview pane → okno za pretpregled
# right-click menu → kontekstni izbornik
# Explorer → Eksplorer za datoteke
# open as a folder → otvori kao mapu
# open with BeeZip → otvori pomoću aplikacije BeeZip (Windows: „Otvori pomoću“)
# mark of the web → oznaka weba (Windows: „oznaka weba (MotW)“)
# size units → B, KB, MB, GB, TB, PB (as Explorer shows them)
# link → veza (symbolic link → simbolička veza; hard link → čvrsta veza)
# solid → kontinuirana (arhiva)
# volume → volumen
# codec → kodek
# compact → sažmi, sažimanje
# edit (a change made to an archive) → izmjena; editing → uređivanje
# job window → prozor zadatka; jobs panel → popis zadataka
# benchmark → mjerenje brzine
# tab → kartica
# command line → naredbeni redak; command → naredba
# path → put
# thread → nit
# clipboard → međuspremnik
# This PC → Ovaj PC (as Windows names it)
# security key → sigurnosni ključ
# fingerprint → otisak (of a key or certificate); otisak prsta (a finger)
# post-quantum → postkvantni
# Projected File System → Projected File System sustava Windows (Windows keeps the name)
# The user is addressed formally in the plural (vi, lowercase), as Croatian Windows 11 does
# ("odaberite"); buttons and commands use the short imperative ("Otvori", "Odustani"), as
# Windows' do. BeeZip isn't declined: where a case is needed it becomes "aplikacija BeeZip",
# and Windows "sustav Windows". A { $name } that would need a case or a gender gets a noun
# before it (arhiva { $name }), or a colon.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip to nije mogao pronaći.
error-UnsupportedFormat = BeeZip ne može otvoriti ovu vrstu datoteke.
error-UnsupportedOperation = BeeZip to ne može učiniti s ovom arhivom.
error-PasswordRequired = Potrebna je lozinka.
error-WrongPassword = Lozinka nije točna.
error-Corrupt = Arhiva je oštećena.
error-OutsideSandbox = To je izvan mapa u koje BeeZip ovdje smije pisati.
error-KeyRequired = Šifrirano je, a ništa ovdje to ne može otvoriti.
error-SignatureRequired = Nema potpis obveznog potpisnika.
error-Conflict = Ondje već nešto postoji.
error-LimitExceeded = Premašuje jedno od ograničenja aplikacije BeeZip.
error-Cancelled = Otkazano.
error-BackendUnavailable = Nešto što je aplikaciji BeeZip za to potrebno nije dostupno.
error-Io = Čitanje ili pisanje datoteke nije uspjelo.
error-Unsafe = Neke su stavke izostavljene: njihovo izdvajanje nije bilo sigurno.
error-InvalidArgs = Od aplikacije BeeZip zatraženo je nešto što ne može učiniti.
error-Internal = Došlo je do pogreške u aplikaciji BeeZip.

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
    [one] { $count } nesigurna stavka je preskočena
    [few] { $count } nesigurne stavke su preskočene
   *[other] { $count } nesigurnih stavki je preskočeno
}; { $files ->
    [one] { $files } datoteka izdvojena je u { $dest }
    [few] { $files } datoteke izdvojene su u { $dest }
   *[other] { $files } datoteka izdvojeno je u { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Stavka `{ $entry }` nije izdvojena: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arhiva ima podatke za oporavak, koji je možda mogu popraviti: { $command }
error-recovery-mends = { $error }. Oštećena je na { $places ->
    [one] { $places } mjestu
    [few] { $places } mjesta
   *[other] { $places } mjesta
} ({ $size }), a podaci za oporavak mogu je popraviti: { $command }
error-recovery-mends-itself = { $error }. Oštećena je na { $places ->
    [one] { $places } mjestu
    [few] { $places } mjesta
   *[other] { $places } mjesta
} u samim podacima za oporavak, a podaci za oporavak mogu je popraviti: { $command }
error-recovery-too-much = { $error }. Oštećena je na { $places ->
    [one] { $places } mjestu
    [few] { $places } mjesta
   *[other] { $places } mjesta
} ({ $size }), a to je više nego što podaci za oporavak popravljaju (do { $most } mjesta ili { $run } uzastopno), pa je ne mogu popraviti
error-recovery-too-much-itself = { $error }. Oštećena je na { $places ->
    [one] { $places } mjestu
    [few] { $places } mjesta
   *[other] { $places } mjesta
} u samim podacima za oporavak, a to je više nego što podaci za oporavak popravljaju (do { $most } mjesta ili { $run } uzastopno), pa je ne mogu popraviti
error-recovery-no-damage = { $error }. Podaci za oporavak ne pronalaze oštećenja u onome što pokrivaju, pa ovo ne mogu popraviti

## The welcome screen, shown with no archive open.

welcome-drop-here = Ispustite datoteke ovdje
welcome-drop-to-open = Ispustite za otvaranje
welcome-intro = Ispustite arhivu da biste je pregledali ili datoteke i mape da biste ih spakirali u novu. BeeZip čita zip, 7z, RAR, tar i komprimirane datoteke, uključujući podijeljene arhive.
welcome-open = Otvori arhivu…
welcome-open-as-folder = Otvori kao mapu…
welcome-open-as-folder-title = Prikaži arhivu kao mapu koju može koristiti bilo koji program
welcome-new = Nova arhiva…
welcome-settings = Postavke
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K prikazuje sve naredbe.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Želite li otvarati arhive aplikacijom BeeZip?
default-app-choose = Odaberi BeeZip…
default-app-not-now = Ne sada
default-app-close = Zatvori
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = U sustavu Windows BeeZip možete odabrati za svaku vrstu koju koristite, na stranici aplikacije BeeZip u Postavkama.
default-app-windows-settings = U sustavu Windows BeeZip možete odabrati za svaku vrstu koju koristite, u odjeljku Postavke → Aplikacije → Zadane aplikacije.
default-app-other = BeeZip postaje aplikacija za zip, 7z, tar i ostale arhive koje čita.
default-app-macos = BeeZip postaje aplikacija za zip, 7z, tar i ostale arhive koje čita. macOS će možda zatražiti da to potvrdite.
default-app-choosing = Odabir aplikacije BeeZip
default-app-another = Druga aplikacija

opening-title = Otvaranje arhiva
opening-description = { $platform ->
    [windows] Aplikacija kojom Eksplorer za datoteke otvara pojedinu vrstu arhive.
    [macos] Aplikacija kojom Finder otvara pojedinu vrstu arhive.
   *[other] Aplikacija kojom upravitelj datoteka otvara pojedinu vrstu arhive.
}
opening-now = Sada
opening-checking = Provjera…
opening-check-failed = Provjera nije uspjela: { $error }
opening-unknown = Sustav ne navodi koja aplikacija otvara pojedinu vrstu.
opening-windows-asks = Windows pita
opening-no-app = Nema aplikacije
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip iz trgovine Microsoft Store
opening-copy-in = BeeZip u mapi { $folder }
opening-another-copy = Druga kopija aplikacije BeeZip
opening-no-types = Još nema vrsta
opening-not-installed = Ova kopija aplikacije BeeZip nije instalirana pa ne mijenja vrste datoteka.
opening-default-apps = Zadane aplikacije
opening-default-apps-title = Stranica aplikacije BeeZip u Postavkama sustava Windows, na kojoj je odabirete za svaku vrstu
opening-with-beezip = Otvaraj arhive aplikacijom BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Postavke
settings-description = Promjene se spremaju čim ih napravite.
settings-created-later = (stvara se kada promijenite neku postavku)
settings-open-config = Otvori config.toml
settings-opening-config = Otvaranje datoteke config.toml
settings-show-in-folder = Prikaži u mapi
settings-showing-config = Prikazivanje datoteke config.toml
settings-done = Gotovo
settings-load-failed = Čitanje postavki nije uspjelo: { $error }
settings-config-broken = Datoteku config.toml nije moguće koristiti pa BeeZip koristi zadane postavke dok se ne popravi. Promjena postavke ovdje popravlja datoteku ako je još valjan TOML.
settings-paths-none = Nijedna

settings-appearance = Izgled
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] „Sustav“ prati svijetli ili tamni način rada sustava macOS.
    [linux] „Sustav“ prati svijetli ili tamni način rada sustava.
   *[windows] „Sustav“ prati svijetli ili tamni način rada sustava Windows.
}
theme-system = Sustav
theme-light = Svijetla
theme-dark = Tamna

settings-language = Jezik
settings-language-system = { $platform ->
    [macos] Kao u sustavu macOS ({ $name })
    [linux] Kao u sustavu ({ $name })
   *[windows] Kao u sustavu Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Aplikacija, njezini prozori zadataka, izbornik Eksplorera za datoteke i okno za pretpregled. Naredbeni redak ostaje na engleskom.
   *[other] Aplikacija. Naredbeni redak ostaje na engleskom.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Preveo Claude (AI).
settings-language-correct = Predloži ispravak
settings-language-pseudo = Pseudojezik, za testiranje

settings-extracting = Izdvajanje
settings-extract-overwrite = Datoteka već postoji
overwrite-ask = Pitaj
overwrite-always = Zamijeni je
overwrite-newer = Zamijeni je ako je kopija u arhivi novija
overwrite-rename = Zadrži obje i preimenuj novu
overwrite-never = Zadrži postojeću datoteku
settings-links = Veze
settings-links-hint = Kada je isključeno, simboličke i čvrste veze iz arhive preskaču se.
settings-links-check = Stvaraj veze koje arhiva sadrži
settings-motw = Oznaka weba
settings-motw-hint = { $platform ->
    [macos] macOS provjerava aplikaciju označenu kao preuzetu s interneta prije nego što se prvi put otvori.
   *[other] Windows upozorava prije otvaranja datoteka označenih kao preuzete s interneta.
}
settings-motw-all = { $platform ->
    [macos] Zadrži je na izdvojenim datotekama, kao Uslužni program za arhiviranje
   *[other] Zadrži je na izdvojenim datotekama, kao Eksplorer za datoteke
}
settings-motw-none = Ne zadržavaj je
settings-names = Kodiranje naziva
settings-names-hint = Za nazive koje arhiva sprema kao bajtove: zip arhive bez oznake UTF-8 i tar arhive. Svaka kartica može odabrati svoje.
settings-threads = Niti
settings-extract-threads-hint = Za zip i xz. 0 znači jednu po jezgri; 1 koristi jednu.

settings-editing = Uređivanje
settings-editing-description = Dodavanje datoteka u arhivu, iz dijaloškog okvira za dodavanje ili naredbom beezip add.
settings-edit-overwrite = Stavka već postoji

settings-creating = Izrada
settings-create-threads-hint = 0 znači jednu po jezgri.
settings-recovery = Podaci za oporavak
settings-recovery-hint = Za nove .bhive arhive, iz dijaloga Nova arhiva i naredbenog retka: omogućuju da Popravak obnovi oštećene dijelove bajt po bajt.
settings-codec = Kodek za pojedinačne datoteke
settings-codec-hint = Što beezip compress koristi kada kodek nije naveden.

settings-levels = Razine komprimiranja
settings-levels-description = { $platform ->
    [windows] Razina na kojoj BeeZip komprimira kada je ne odaberete, primjerice iz izbornika Eksplorera za datoteke ili naredbenog retka. Nova arhiva i Dodaj datoteke također počinju s njom. Niža je brža; viša daje manje datoteke. Dok ne pomaknete klizač, svaki format zadržava vlastitu zadanu razinu.
   *[other] Razina na kojoj BeeZip komprimira kada je ne odaberete, primjerice iz naredbenog retka. Nova arhiva i Dodaj datoteke također počinju s njom. Niža je brža; viša daje manje datoteke. Dok ne pomaknete klizač, svaki format zadržava vlastitu zadanu razinu.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Za { $what }.
settings-levels-and = { $first } te { $second }
settings-levels-files = datoteke { $list }
settings-levels-streams = tokove { $name }
settings-levels-archives = arhive { $list }
settings-levels-default-of = Zadana razina za { $name } je { $level }.
level-default = { $level } (zadano)
level-reset = Vrati { $name } na zadanu razinu
level-reset-all-title = Vrati na zadane vrijednosti
level-reset-title = Vrati na zadanu vrijednost, { $level }

settings-limits = Ograničenja
settings-limits-description = Ono što zaustavlja zip bombe i arhive koje se nekontrolirano šire. Prazno polje vraća ograničenje na zadanu vrijednost.
settings-expansion = Širenje
settings-expansion-hint = Koliko arhiva najviše smije narasti: raspakirana veličina podijeljena komprimiranom.
settings-entries = Stavke
settings-entries-hint = Najveći broj stavki koje arhiva smije sadržavati.
settings-memory = Memorija dekodera
settings-memory-hint = U MB, za svaki dekoder.
settings-total = Ukupna veličina
settings-total-hint = Najviše što jedan zadatak smije raspakirati, u bajtovima.
settings-unlimited = Neograničeno

settings-job-windows = Prozori zadataka
settings-job-windows-description = Izbornik Eksplorera za datoteke otvara po jedan za svaki klik: Izdvoji ovdje, Testiraj arhivu, Dodaj u…
settings-when-done = Kada završi
settings-close-when-done = Zatvori prozor nakon uspjeha u kojem ništa nije preskočeno ni preimenovano

settings-store = Microsoft Store
settings-store-description = Microsoft Store ažurira ovu kopiju aplikacije BeeZip.
settings-store-local-cache = Ove su postavke u vlastitoj mapi paketa iz trgovine Microsoft Store, koju Windows uklanja kada se BeeZip deinstalira.
settings-updates = Ažuriranja
settings-updates-description = BeeZip na servisu GitHub traži svoje najnovije izdanje. Ažuriranje se preuzima i instalira samo kada ga kliknete.
settings-look-for-updates = Traži ažuriranja
settings-updates-check = Pri pokretanju aplikacije BeeZip, najviše jednom dnevno

settings-mcp = MCP poslužitelj
settings-mcp-description = Za beezip mcp, koji koriste AI pomoćnici. Njegove zastavice --root i --read-only imaju prednost pred ovim postavkama.
settings-mcp-roots = Smije pisati u
settings-mcp-roots-hint = Jedna mapa po retku. Ako nema nijedne, pomoćnici mogu čitati arhive, ali ne mogu ništa pisati.
settings-read-only = Samo za čitanje
settings-read-only-check = Nudi samo naredbe koje ne pišu

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Izbornik Eksplorera za datoteke
explorer-description = Stavke aplikacije BeeZip u kontekstnom izborniku Eksplorera za datoteke i njezin pretpregled, za vaš račun u sustavu Windows.
explorer-menu = Izbornik
explorer-checking = Provjera…
explorer-only-windows = Izbornik Eksplorera za datoteke postoji samo u sustavu Windows.
explorer-check-failed = Provjera izbornika nije uspjela: { $error }
explorer-installed-top = Instalirano: stavke na najvišoj razini
explorer-installed-submenu = Instalirano: podizbornik „BeeZip“
explorer-installed-modern-dev = Instalirano: izbornik sustava Windows 11, kao razvojni paket
explorer-installed-modern = Instalirano: izbornik sustava Windows 11
explorer-from-store = Dolazi s paketom iz trgovine Microsoft Store
explorer-not-installed = Nije instalirano
explorer-other-store = Instaliran je i BeeZip iz trgovine Microsoft Store pa Eksplorer za datoteke prikazuje dva izbornika aplikacije BeeZip. Deinstalirajte jedan od njih.
explorer-other-installer = BeeZip iz instalacijskog programa ili prijenosna kopija također ima izbornik pa Eksplorer za datoteke prikazuje dva izbornika aplikacije BeeZip. Deinstalirajte jedan od njih ili uklonite njegov izbornik u njegovim Postavkama.
explorer-install-question = Želite li dodati BeeZip u kontekstni izbornik Eksplorera za datoteke?
explorer-install = Instaliraj
explorer-repair-question = Želite li ponovno registrirati izbornik aplikacije BeeZip u Eksploreru za datoteke? Time se popravlja izbornik koji je prestao raditi.
explorer-repair = Popravi
explorer-remove-question = Želite li ukloniti BeeZip iz kontekstnog izbornika Eksplorera za datoteke? Ove postavke ostaju za slučaj da ga ponovno instalirate.
explorer-remove = Ukloni
explorer-cancel = Odustani
explorer-layout = Raspored
explorer-layout-modern-hint = Vlastiti izbornik sustava Windows 11 uvijek prikazuje podizbornik.
explorer-layout-hint = Kada je isključeno, svaka je stavka na vrhu izbornika.
explorer-layout-check = Prikaži stavke u podizborniku „BeeZip“
explorer-items = Stavke
explorer-items-hint = Stavke za arhive prikazuju se samo za arhive.
explorer-preview = Okno za pretpregled
explorer-preview-store-hint = Okno za pretpregled Eksplorera za datoteke (Alt+P) prikazuje sadržaj arhive koju odaberete. Paket iz trgovine Microsoft Store uvijek ima svoj pretpregled pa, kada je ovo isključeno, okno umjesto toga javlja da su pretpregledi isključeni.
explorer-preview-hint = Okno za pretpregled Eksplorera za datoteke (Alt+P) prikazuje sadržaj arhive koju odaberete, čak i ako tu vrstu otvara druga aplikacija.
explorer-preview-check = Prikaži sadržaj arhive u oknu za pretpregled
explorer-preview-skipped = { $count ->
    [1] { $types } zadržava pretpregled iz druge aplikacije.
    [one] { $types } zadržavaju pretpregled iz drugih aplikacija.
    [few] { $types } zadržavaju pretpregled iz drugih aplikacija.
   *[other] { $types } zadržavaju pretpregled iz drugih aplikacija.
}
menu-item-open = Otvori pomoću aplikacije BeeZip
menu-item-open-folder = Otvori kao mapu
menu-item-extract-here = Izdvoji ovdje
menu-item-extract-folder = Izdvoji u „a\“
menu-item-extract-to = Izdvoji u…
menu-item-test = Testiraj arhivu
menu-item-close-folder = Zatvori (na otvorenoj mapi)
menu-item-add-zip = Dodaj u „a.zip“
menu-item-add-bhive = Dodaj u „a.bhive“
menu-item-add-7z = Dodaj u „a.7z“
menu-item-add-tar-zst = Dodaj u „a.tar.zst“
menu-item-compress-to = Komprimiraj u…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Otvaranje ove arhive njezinom lozinkom zahtijeva { $need } GB memorije, više od polovice od { $total } GB koliko ima ovo računalo. Drugi programi mogu se usporiti dok se to ne završi.
memory-question-ask = Želite li upotrijebiti toliko memorije?
memory-use = Upotrijebi
memory-dont = Ne otvaraj
update-store = Microsoft Store ažurira ovu kopiju aplikacije BeeZip.
update-not-built = Ova međuverzija aplikacije BeeZip ne traži ažuriranja.
update-off = Traženje ažuriranja isključeno je u Postavkama.
update-portable = Prijenosna kopija aplikacije BeeZip ne instalira ažuriranja: preuzmite novu verziju putem trake s obavijesti.
update-none = Nema ažuriranja za instalaciju: najprije provjerite ima li ažuriranja.
# { $error } is the updater's own message, in English.
update-download-failed = Ažuriranje na verziju { $version } nije moguće preuzeti: { $error }
update-install-failed = Ažuriranje na verziju { $version } nije moguće instalirati: { $error }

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

encoding-auto = Automatski: UTF-8, inače kodna stranica sustava Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, SAD (437)
encoding-cp850 = DOS, zapadna Europa (850)
encoding-cp852 = DOS, srednja Europa (852)
encoding-cp866 = DOS, ćirilica (866)
encoding-cp932 = Japanski, Shift-JIS (932)
encoding-euc-jp = Japanski, EUC-JP
encoding-cp936 = Kineski (pojednostavljeni), GBK (936)
encoding-gb18030 = Kineski (pojednostavljeni), GB18030
encoding-cp950 = Kineski (tradicionalni), Big5 (950)
encoding-cp949 = Korejski (949)
encoding-cp874 = Tajlandski (874)
encoding-cp1250 = Windows, srednja Europa (1250)
encoding-cp1251 = Windows, ćirilica (1251)
encoding-cp1252 = Windows, zapadna Europa (1252)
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
drop-cant-read = Nije moguće pročitati { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [1] U tijeku je { $count } zadatak. Želite li ga otkazati i izaći?
    [one] U tijeku je { $count } zadatak. Želite li ih otkazati i izaći?
    [few] U tijeku su { $count } zadatka. Želite li ih otkazati i izaći?
   *[other] U tijeku je { $count } zadataka. Želite li ih otkazati i izaći?
}
close-guard-close-question = { $count ->
    [1] U tijeku je { $count } zadatak. Želite li ga otkazati i zatvoriti prozor?
    [one] U tijeku je { $count } zadatak. Želite li ih otkazati i zatvoriti prozor?
    [few] U tijeku su { $count } zadatka. Želite li ih otkazati i zatvoriti prozor?
   *[other] U tijeku je { $count } zadataka. Želite li ih otkazati i zatvoriti prozor?
}
close-guard-quit = Otkaži i izađi
close-guard-close = Otkaži i zatvori
close-guard-keep-working = Nastavi s radom

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Čitanje: { $name }
job-adding = Dodavanje: { $name }
job-deleting = Brisanje: { $name }
job-exporting = Izvoz: { $name }
job-making = Izrada: { $name }

## Buttons many dialogs share.

dialog-done = Gotovo
dialog-cancel = Odustani
dialog-close = Zatvori
dialog-browse = Pregledaj…
dialog-dismiss = Odbaci

## A tab's name encoding.

encoding-as-settings = Kao u postavkama
encoding-hint = Za nazive koje arhiva sprema kao bajtove: zip arhive bez oznake UTF-8 i tar arhive. Odaberite drugo ako nazivi izgledaju pogrešno.
encoding-title = Kodiranje naziva za arhivu { $name }
encoding-read-as = Čitaj nazive kao

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Isključeno
recovery-amount-suggested = { $amount } (predloženo)
# { $run } is a size: "31.2 MiB".
recovery-mends = popravak do { $places ->
    [one] { $places } oštećenog mjesta
    [few] { $places } oštećena mjesta
   *[other] { $places } oštećenih mjesta
} ili { $run } uzastopno
recovery-mends-each-part = popravak do { $places ->
    [one] { $places } oštećenog mjesta
    [few] { $places } oštećena mjesta
   *[other] { $places } oštećenih mjesta
} ili { $run } uzastopno u svakom od { $parts ->
    [one] { $parts } dijela
    [few] { $parts } dijela
   *[other] { $parts } dijelova
}
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Posljednja izmjena nije pokrivena: { $size } zapisala je verzija aplikacije BeeZip bez podataka za oporavak.
recovery-no-damage = Nema oštećenja u onome što pokrivaju podaci za oporavak.
recovery-damaged-own = Oštećenje na { $count ->
    [one] { $count } mjestu
    [few] { $count } mjesta
   *[other] { $count } mjesta
} u samim podacima za oporavak
recovery-damaged = Oštećenje na { $count ->
    [one] { $count } mjestu
    [few] { $count } mjesta
   *[other] { $count } mjesta
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; podaci za oporavak mogu ga popraviti.
recovery-damage-too-much = { $where }: više nego što podaci za oporavak popravljaju (do { $places ->
    [one] { $places } mjesta
    [few] { $places } mjesta
   *[other] { $places } mjesta
} ili { $run } uzastopno).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok samih podataka za oporavak
    [few] { $count } bloka samih podataka za oporavak
   *[other] { $count } blokova samih podataka za oporavak
}
repair-places = { $count ->
    [one] { $count } oštećeno mjesto ({ $size })
    [few] { $count } oštećena mjesta ({ $size })
   *[other] { $count } oštećenih mjesta ({ $size })
}
repair-places-and-own = { $places } i { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Arhiva { $name } popravljena je na mjestu; obnovljeno: { $rebuilt }
repair-mended-into = Arhiva { $name } popravljena je u { $out }; obnovljeno: { $rebuilt }
repair-couldnt-mend = Arhivu { $name } nije moguće popraviti
repair-unmendable-parts = { $count ->
    [one] { $count } dio ostavljen je nepromijenjen jer ima više oštećenja nego što ih njegovi podaci za oporavak popravljaju
    [few] { $count } dijela ostavljena su nepromijenjena jer imaju više oštećenja nego što ih njihovi podaci za oporavak popravljaju
   *[other] { $count } dijelova ostavljeno je nepromijenjeno jer imaju više oštećenja nego što ih njihovi podaci za oporavak popravljaju
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Arhiva { $name } skraćena je na verziju { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = arhiva { $name } skraćena je na verziju { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Arhivu { $name } nije trebalo popravljati: podaci za oporavak ne pronalaze oštećenja
repair-not-needed = Arhivu { $name } nije trebalo popravljati

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Lozinka
slot-recovery-key = Ključ za oporavak
slot-public-key = Javni ključ
slot-post-quantum-key = Postkvantni javni ključ
slot-rsa-certificate = RSA certifikat
slot-ec-p256 = EC certifikat ili Ovaj PC (P-256)
slot-ec-p384 = EC certifikat (P-384)
slot-security-key = Sigurnosni ključ ili Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Ovaj PC
way-security-key = Sigurnosni ključ
way-ec-p256 = EC certifikat (P-256)

recipient-empty = Zalijepite javni ključ ili upišite ime kontakta.
recipient-private-key = To je privatni ključ: svatko tko ga ima može otvoriti ono što on otvara. Umjesto njega zalijepite javni ključ (age1…).
recipient-signing-key = To je ključ za potpisivanje (bzsig1…): njime se provjeravaju potpisi, a arhive se ne mogu šifrirati za njega.
recipient-unknown = Nije javni ključ (age1… ili age1pq1…) ni ime kontakta.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (vaš)

protection-only-here-this-pc = Ovaj PC otvara je samo na ovom računalu. Dodajte i lozinku, ključ za oporavak, sigurnosni ključ ili nečiji ključ kako bi se mogla otvoriti i drugdje.
protection-only-here-hello = Windows Hello otvara je samo na ovom računalu. Dodajte i lozinku, ključ za oporavak, sigurnosni ključ ili nečiji ključ kako bi se mogla otvoriti i drugdje.
protection-only-here-both = Ovaj PC i Windows Hello otvaraju je samo na ovom računalu. Dodajte i lozinku, ključ za oporavak, sigurnosni ključ ili nečiji ključ kako bi se mogla otvoriti i drugdje.
protection-others-could-forge = Svatko tko ovo može otvoriti mogao bi izraditi i arhivu koju otvara vaša lozinka.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Otporno na kvantna računala: svaki je način otvaranja postkvantni.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [1] Nije otporno na kvantna računala: { $names } koristi klasične ključeve.
    [one] Nije otporno na kvantna računala: { $names } koriste klasične ključeve.
    [few] Nije otporno na kvantna računala: { $names } koriste klasične ključeve.
   *[other] Nije otporno na kvantna računala: { $names } koriste klasične ključeve.
}

recovery-key-length = Ključ za oporavak ima 48 znamenki; ovaj ima { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = U skupini { $group } ({ $digits }) postoji pogreška pri upisu.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Oko { $bits ->
    [one] { $bits } bita
    [few] { $bits } bita
   *[other] { $bits } bitova
}: vrlo slaba, može se pogoditi u trenu.
strength-weak = Oko { $bits ->
    [one] { $bits } bita
    [few] { $bits } bita
   *[other] { $bits } bitova
}: slaba. Četiri ili više nasumičnih riječi sigurnije su.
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

folders-checking-projfs = Provjera značajke Projected File System sustava Windows
folders-turning-on-projfs = Uključivanje značajke Projected File System sustava Windows
folders-extracting-into = Izdvajanje arhive { $name } u mapu
folders-opening-as = Otvaranje arhive { $name } kao mape
folders-opening = Otvaranje: { $name }
folders-closing = Zatvaranje: { $name }
folders-pick-title = Otvori kao mapu
folders-left-out-links = { $count ->
    [one] { $count } veza
    [few] { $count } veze
   *[other] { $count } veza
}
folders-left-out-names = { $count ->
    [one] { $count } naziv koji Windows ne dopušta
    [few] { $count } naziva koja Windows ne dopušta
   *[other] { $count } naziva koje Windows ne dopušta
}
folders-left-out-unsafe = { $count ->
    [one] { $count } nesiguran put
    [few] { $count } nesigurna puta
   *[other] { $count } nesigurnih putova
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Nije prikazano: { $list }
    [few] Nije prikazano: { $list }
   *[other] Nije prikazano: { $list }
}
folders-open-already = Već je bila otvorena, u mapi { $path }
folders-opened-copy = Kopija izdvojena u mapu { $path }; naredba Zatvori je uklanja
folders-opened-in = U mapi { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Arhiva { $name } otvorena je kao kopija
folders-open-as-folder = Arhiva { $name } otvorena je kao mapa
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [1] { $whose ->
        [added] datoteka koju ste dodali
        [changed] datoteka koju ste promijenili
       *[both] datoteka koju ste dodali ili promijenili
    }
    [one] { $whose ->
        [added] { $count } datoteka koju ste dodali
        [changed] { $count } datoteka koju ste promijenili
       *[both] { $count } datoteka koju ste dodali ili promijenili
    }
    [few] { $whose ->
        [added] { $count } datoteke koje ste dodali
        [changed] { $count } datoteke koje ste promijenili
       *[both] { $count } datoteke koje ste dodali ili promijenili
    }
   *[other] { $whose ->
        [added] { $count } datoteka koje ste dodali
        [changed] { $count } datoteka koje ste promijenili
       *[both] { $count } datoteka koje ste dodali ili promijenili
    }
}
# { $subject } is the phrase above.
folders-added-put = Stavljeno u { $archive }: { $subject }
folders-added-moved = Premješteno u mapu { $folder }: { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Premješteno u mapu { $folder } umjesto u { $archive } ({ $why }): { $subject }
folders-added-deleted = Izbrisano: { $subject }
folders-closed = Zatvoreno: { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Zatvoreno: { $name }. { $line }
folders-closed-unchanged = Zatvoreno: { $name }, ali arhiva se nije promijenila
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Ova mapa sadrži { $count } datoteku koju ste dodali. Zatvaranjem se mapa uklanja.
        [changed] Ova mapa sadrži { $count } datoteku koju ste promijenili. Zatvaranjem se mapa uklanja.
       *[both] Ova mapa sadrži { $count } datoteku koju ste dodali ili promijenili. Zatvaranjem se mapa uklanja.
    }
    [few] { $whose ->
        [added] Ova mapa sadrži { $count } datoteke koje ste dodali. Zatvaranjem se mapa uklanja.
        [changed] Ova mapa sadrži { $count } datoteke koje ste promijenili. Zatvaranjem se mapa uklanja.
       *[both] Ova mapa sadrži { $count } datoteke koje ste dodali ili promijenili. Zatvaranjem se mapa uklanja.
    }
   *[other] { $whose ->
        [added] Ova mapa sadrži { $count } datoteka koje ste dodali. Zatvaranjem se mapa uklanja.
        [changed] Ova mapa sadrži { $count } datoteka koje ste promijenili. Zatvaranjem se mapa uklanja.
       *[both] Ova mapa sadrži { $count } datoteka koje ste dodali ili promijenili. Zatvaranjem se mapa uklanja.
    }
}
folders-item-changed = { $name } (promijenjeno)
folders-item-gone = { $name } (uklonjeno)
folders-close-title = Zatvori mapu
folders-none-open = Nijedna arhiva nije otvorena kao mapa.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Arhiva { $name } ostala je otvorena kao mapa kada su se BeeZip ili Windows posljednji put zaustavili, a sada je zatvorena. Datoteke koje ste dodali ili promijenili nalaze se u { $where }.
folders-cleaned-several = { $count ->
    [one] { $count } mapa ostala je otvorena kada su se BeeZip ili Windows posljednji put zaustavili, a sada je zatvorena. Datoteke koje ste dodali ili promijenili nalaze se u { $where }.
    [few] { $count } mape ostale su otvorene kada su se BeeZip ili Windows posljednji put zaustavili, a sada su zatvorene. Datoteke koje ste dodali ili promijenili nalaze se u { $where }.
   *[other] Ostalo je otvoreno { $count } mapa kada su se BeeZip ili Windows posljednji put zaustavili, a sada su zatvorene. Datoteke koje ste dodali ili promijenili nalaze se u { $where }.
}
folders-cleaned-one = Jedna je mapa ostala otvorena kada su se BeeZip ili Windows posljednji put zaustavili, a sada je zatvorena. Datoteke koje ste dodali ili promijenili nalaze se u { $where }.
folders-kept-title = Zadržane su datoteke koje ste dodali ili promijenili

job-extracting = Izdvajanje arhive { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Izdvajanje: { $what } iz arhive { $name }
job-extracting-items-from = { $count ->
    [one] Izdvajanje { $count } stavke iz arhive { $name }
    [few] Izdvajanje { $count } stavke iz arhive { $name }
   *[other] Izdvajanje { $count } stavki iz arhive { $name }
}
job-measuring = Mjerenje arhive { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Povlačenje iz arhive
drag-changed-since-signed = Promijenjena je nakon potpisivanja pa se njezine datoteke ne mogu povući van: ako ih i dalje želite, izdvojite ih odavde.
drag-too-big = To je { $size }, više od { $cap } koliko povlačenje može prenijeti: Eksplorer za datoteke prestao bi reagirati dok se sve ne izdvoji. Umjesto toga izdvojite odavde.

## Unlocking an encrypted archive.

unlock-kept = BeeZip drži ovu arhivu otključanom dok ne zatvorite njezinu karticu i nikada ne sprema ono što upišete.

job-opening = Otvaranje: { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Ažuriranje: { $what } u arhivi { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Ključ za potpisivanje aplikacije BeeZip (ML-DSA-65 i Ed25519)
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
signatures-changed = Promijenjeno nakon potpisivanja
signatures-unchecked = { $count ->
    [1] Potpisano, ali potpis nije moguće provjeriti
    [one] Potpisano, ali potpise nije moguće provjeriti
    [few] Potpisano, ali potpise nije moguće provjeriti
   *[other] Potpisano, ali potpise nije moguće provjeriti
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Potpisano: { $signers }
signatures-signed-by-unchecked = { $count ->
    [one] Potpisano: { $signers }; još { $count } potpis nije moguće provjeriti
    [few] Potpisano: { $signers }; još { $count } potpisa nije moguće provjeriti
   *[other] Potpisano: { $signers }; još { $count } potpisa nije moguće provjeriti
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] Uklanja se i njezin potpis. BeeZip zatim nudi ponovno potpisivanje vašim ključem { $keys }.
    [one] Uklanja se i njezin { $count } potpis. BeeZip zatim nudi ponovno potpisivanje vašim ključem { $keys }.
    [few] Uklanjaju se i njezina { $count } potpisa. BeeZip zatim nudi ponovno potpisivanje vašim ključem { $keys }.
   *[other] Uklanja se i njezinih { $count } potpisa. BeeZip zatim nudi ponovno potpisivanje vašim ključem { $keys }.
}
signatures-dropped = { $count ->
    [1] Uklanja se i njezin potpis: ponovno je može potpisati samo njezin potpisnik.
    [one] Uklanja se i njezin { $count } potpis: ponovno je mogu potpisati samo njezini potpisnici.
    [few] Uklanjaju se i njezina { $count } potpisa: ponovno je mogu potpisati samo njezini potpisnici.
   *[other] Uklanja se i njezinih { $count } potpisa: ponovno je mogu potpisati samo njezini potpisnici.
}

keys-reading = Čitanje vaših ključeva
certificates-reading = Čitanje vaših certifikata
certificate-expired-warning = njegov je certifikat istekao, što ne sprječava otvaranje arhive
certificate-untrusted-warning = sustav ne vjeruje njegovu certifikatu, što ne sprječava otvaranje arhive

## Changing an archive.

edit-earlier-version = Ranija verzija samo je za čitanje.
edit-reading = Čitanje arhive…
delete-question-one = Želite li izbrisati { $name } iz arhive { $archive }?
delete-question = { $count ->
    [one] Želite li izbrisati { $count } stavku iz arhive { $archive }?
    [few] Želite li izbrisati { $count } stavke iz arhive { $archive }?
   *[other] Želite li izbrisati { $count } stavki iz arhive { $archive }?
}
rename-empty = Naziv ne može biti prazan.
rename-separator = Naziv ne može sadržavati / ili \.
rename-dots = Naziv ne može biti { $name }.

## The Open dialog's file types.

filter-archives = Arhive
filter-all-files = Sve datoteke

## The main window.

app-not-archive = { $name } nije arhiva
app-not-archive-pack = BeeZip je može spakirati u novu: ispustite je na prozor.
app-open-title = Otvori arhivu
app-opening = Otvaranje
app-update-title = Ažuriraj iz mape
app-recovery-data-title = Dodaj podatke za oporavak
app-recovery-data-not-now = Arhivi { $name } sada nije moguće dodati podatke za oporavak.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Podatke za oporavak ima samo .bhive; arhiva { $name } je { $format }.
app-still-reading = Arhiva { $name } još se čita.
app-protection-title = Tko je može otvoriti
app-protection-earlier = { $name } je ranija verzija: promijenite tko može otvoriti arhivu na njezinoj vlastitoj kartici.
app-protection-not-encrypted = Arhiva { $name } nije šifrirana .bhive arhiva: nema načina otvaranja koji bi se mogli promijeniti.
app-sign-title = Potpiši
app-sign-not-now = Arhivu { $name } sada nije moguće potpisati.
app-sign-only-bhive = Potpisati se može samo .bhive; arhiva { $name } je { $format }.
app-drop-cant-edit = Arhivu { $name } nije moguće uređivati: ispustite da biste spakirali datoteke u novu arhivu
app-drop-add = Ispustite za dodavanje u arhivu { $name }
app-drop-open = Ispustite arhivu da biste je otvorili ili datoteke da biste ih spakirali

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
palette-open-as-folder = Otvori arhivu kao mapu…
palette-new = Nova arhiva…
palette-extract = Izdvoji arhivu { $name }…
palette-test = Testiraj arhivu { $name }
palette-open-folder = Otvori arhivu { $name } kao mapu
palette-add-files = Dodaj datoteke u arhivu { $name }…
palette-add-folder = Dodaj mapu u arhivu { $name }…
palette-update = Ažuriraj arhivu { $name } iz mape…
palette-rename = Preimenuj u arhivi { $name }
palette-delete = Izbriši odabrano iz arhive { $name }
palette-convert = Pretvori arhivu { $name }…
palette-info = Informacije o arhivi { $name }
palette-encoding = Kodiranje naziva za arhivu { $name }…
palette-protection = Tko može otvoriti arhivu { $name }…
palette-sign = Potpiši arhivu { $name }…
palette-recovery-data = Dodaj podatke za oporavak u arhivu { $name }…
palette-repair = Popravi arhivu { $name }…
palette-close = Zatvori arhivu { $name }
palette-bench = Izmjeri brzinu kodeka…
palette-settings = Postavke…
palette-about = O aplikaciji BeeZip

job-testing = Testiranje arhive { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Dodaj datoteke u arhivu { $name }
browser-pick-folder-title = Dodaj mapu u arhivu { $name }
browser-test-damaged = Arhiva { $name } je oštećena
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Svaka se stavka i dalje može pročitati.
browser-test-ok = Arhiva { $name } je ispravna
browser-test-checked = { $count ->
    [one] Provjerena je { $count } stavka, { $size }.
    [few] Provjerene su { $count } stavke, { $size }.
   *[other] Provjereno je { $count } stavki, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Put
browser-up = Jednu razinu gore
browser-up-title = Jednu razinu gore (Backspace)
browser-listing-cancelled = Popisivanje je otkazano.
browser-couldnt-open = Nije moguće otvoriti { $name }
browser-list-again = Ponovno popiši
browser-open-left = Otvori ono što je ostalo
browser-open-left-hint = Kraj ove arhive nedostaje. BeeZip i dalje može ispisati i izdvojiti datoteke iz onoga što postoji.
browser-opening = Otvaranje: { $name }…
browser-extract-title = Izdvoji (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Izdvoji { $count } stavku
    [few] Izdvoji { $count } stavke
   *[other] Izdvoji { $count } stavki
}
browser-extract-all = Izdvoji sve
browser-test-title = Testiraj cjelovitost arhive
browser-test = Testiraj
browser-open-folder = Otvori kao mapu
browser-open-folder-title = Otvori kao mapu: Eksplorer za datoteke prikazuje datoteke arhive, a otvoriti ih može bilo koji program
browser-info = Informacije o arhivi
browser-add-files = Dodaj datoteke…
browser-add-folder = Dodaj mapu…
browser-update = Ažuriraj iz mape…
browser-rename = Preimenuj
browser-rename-title = Preimenuj (F2)
browser-delete = Izbriši
browser-delete-title = Izbriši (Del)
browser-convert = Pretvori…
browser-convert-title = Pretvori u drugi format…
browser-sign = Potpiši…
browser-sign-title = Potpiši ili ukloni potpise…
browser-resize-tree = Promijeni veličinu stabla mapa
browser-resize-preview = Promijeni veličinu pretpregleda
browser-items = { $count ->
    [one] { $count } stavka
    [few] { $count } stavke
   *[other] { $count } stavki
}
browser-selected = Odabrano: { $count }
browser-version-of = Verzija { $version } od { $versions }, samo za čitanje
browser-version = Verzija { $version }, samo za čitanje
browser-cut-short = Posljednja izmjena je prekinuta
browser-missing-volumes = Nisu svi volumeni tu
browser-short-volumes = Nisu svi volumeni cijeli
browser-incomplete = Nepotpuno: prikazano je ono što je ostalo
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nije moguće uređivati: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } u { $packed }{ $encrypted ->
    [yes] , šifrirano
   *[no] { "" }
}{ $solid ->
    [yes] , kontinuirano
   *[no] { "" }
}

job-listing = Popisivanje arhive { $name }
job-compacting = Sažimanje arhive { $name }
job-repairing = Popravak arhive { $name }
job-reading-versions = Čitanje verzija arhive { $name }

## An archive's info.

info-reading = Čitanje…
info-format = Format
info-version = Verzija
# After the version: "3 of 5, read-only".
info-read-only = , samo za čitanje
info-levels = Razine
info-entries = Stavke
info-entries-value = { $entries }: { $files ->
    [one] { $files } datoteka
    [few] { $files } datoteke
   *[other] { $files } datoteka
}, { $dirs ->
    [one] { $dirs } mapa
    [few] { $dirs } mape
   *[other] { $dirs } mapa
}, { $links ->
    [one] { $links } veza
    [few] { $links } veze
   *[other] { $links } veza
}
info-size = Veličina
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } u { $packed } ({ $ratio })
info-methods = Metode
info-encryption = Šifriranje
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nema
info-encryption-some = Neke stavke{ $names ->
    [yes] , uključujući nazive
   *[no] { "" }
}
info-encryption-all = Sve stavke{ $names ->
    [yes] , uključujući nazive
   *[no] { "" }
}
info-solid = Kontinuirana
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
info-sfx = Samoraspakiravajuća
info-volumes = Volumeni
info-missing-volumes = Volumeni koji nedostaju
info-missing-volumes-hint = Datoteke čiji je ijedan bajt u njima ne mogu se izdvojiti. Ostale mogu.
info-short-volumes = Skraćeni volumeni
info-short-volumes-hint = Datoteke čiji je ijedan bajt iza kraja ovih volumena ne mogu se izdvojiti. Ostale mogu.
info-locked = Zaključana
info-locked-value = Da, zaštićena od promjena
info-recovery-record = Zapis za oporavak
info-comment = Komentar
info-note = Napomena

## A .bhive's versions, in its info.

versions-of = { $version } od { $versions }
versions-repair-question = Želite li popraviti arhivu { $name }?
versions-repair-body = Njezina je izmjena prekinuta. BeeZip je skraćuje na verziju { $version }, posljednju potpunu, kakva je bila prije te izmjene. Ono što je izmjena zapisala gubi se.
versions-repair-body-size = Njezina je izmjena prekinuta. BeeZip je skraćuje na verziju { $version }, posljednju potpunu, kakva je bila prije te izmjene. Ono što je izmjena zapisala ({ $size }) gubi se.
versions-repair = Popravi
versions-repair-button = Popravi…
versions-cut-short = Izmjena arhive { $name } je prekinuta.
versions-cut-short-shown = BeeZip prikazuje verziju { $version }, posljednju potpunu. Ono što je izmjena ostavila iza nje ({ $size }) može se odrezati.
versions-cut-short-shown-earlier = BeeZip prikazuje verziju { $version }, posljednju potpunu. Ono što je izmjena ostavila iza nje ({ $size }) može se odrezati. Da biste je popravili, otvorite vlastitu karticu arhive.
versions-title = Verzije
versions-description = Svaka se izmjena dodaje datoteci i čuva prethodnu verziju, koja se može otvoriti samo za čitanje dok se arhiva ne sažme.
versions-written = Zapisano
versions-signed = Potpisano
versions-open = Otvori
versions-current = (trenutna)
versions-not-recorded = Nije zabilježeno
versions-shown-here = Prikazana ovdje
versions-open-current = Otvori trenutnu verziju
versions-open-version = Otvori verziju { $version }
versions-open-version-title = Otvori verziju { $version }, samo za čitanje, na kartici
versions-earlier-use = Ranije verzije zauzimaju
versions-compact = Sažmi…
compact-title = Želite li sažeti arhivu { $name }?
compact-description = BeeZip je ponovno zapisuje bez onoga što koriste samo njezine ranije verzije. Verzije koje ne zadrži poslije se ne mogu otvoriti.
compact-description-size = BeeZip je ponovno zapisuje bez onoga što koriste samo njezine ranije verzije ({ $size } ako ne zadrži nijednu). Verzije koje ne zadrži poslije se ne mogu otvoriti.
compact = Sažmi
compact-keep = Ranije verzije koje treba zadržati
compact-keep-none = Ostaje samo trenutna verzija.
compact-keep-some = { $count ->
    [1] Ostaje trenutna verzija, zajedno s onom prije nje.
    [one] Ostaje trenutna verzija, zajedno s { $count } prethodnom.
    [few] Ostaje trenutna verzija, zajedno s { $count } prethodne.
   *[other] Ostaje trenutna verzija, zajedno s { $count } prethodnih.
}
compact-recovery-own = Zadrži postojeće: { $amount }
compact-recovery-none = Bez njih, kao i sada
compact-recovery-off = Isključeno: izostavi ih
compact-recovery-off-hint = Sažeta arhiva neće ih imati.
compact-recovery-own-hint = Jedan blok za cijelu sažetu arhivu, u istoj količini.

## The tab strip.

tabs-label = Otvorene arhive
tabs-open = Otvori
tabs-open-title = Otvori arhivu (Ctrl+O)
tabs-new = Nova arhiva
tabs-new-title = Nova arhiva (Ctrl+N)
tabs-commands = Naredbe
tabs-commands-title = Sve naredbe (Ctrl+K)

## The entry list's columns.

column-name = Naziv
column-size = Veličina
column-packed = Komprimirano
column-modified = Izmijenjeno
column-method = Metoda
column-crc = CRC
column-encrypted = Šifrirano
column-name-sort = Sortiraj po nazivu
column-size-sort = Sortiraj po veličini
column-packed-sort = Sortiraj po komprimiranoj veličini
column-modified-sort = Sortiraj po datumu izmjene
column-method-sort = Sortiraj po metodi
column-crc-sort = Sortiraj po CRC-u
column-encrypted-sort = Sortiraj po šifriranju
# { $share } is a percentage: "36%".
entries-packed-share = { $share } izvorne veličine
entries-loading = Učitavanje

## The folder tree.

tree-label = Mape
tree-open = Proširi mapu { $name }
tree-close = Sažmi mapu { $name }
tree-failed = Nije moguće popisati ovu mapu.

job-planning = Planiranje izdvajanja arhive { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Kao u postavkama: { $value }

## The extract dialog.

extract-title = Izdvoji arhivu { $name }
extract = Izdvoji
extract-to-title = Izdvoji u
extract-show-plan = Prikaži plan
extract-changed-since-signed = Arhiva { $name } promijenjena je nakon potpisivanja: ono što izdvojite možda nije ono što je potpisnik napravio.
extract-anyway = Ipak izdvoji
extract-destination = Odredište
extract-smart = U mapu nazvanu prema arhivi, ako sadrži više od jedne stavke
extract-all-entries = Sve stavke
extract-selected-none = Odabrane stavke (ništa nije odabrano)
extract-selected = Odabrane stavke ({ $count })
extract-existing = Postojeće datoteke
extract-overwrite-ask = Pitaj svaki put
extract-overwrite-always = Zamijeni
extract-overwrite-newer = Zamijeni ako je kopija u arhivi novija
extract-overwrite-rename = Zadrži obje (preimenuj novu)
extract-overwrite-never = Preskoči
extract-password-hint = Samo za šifrirane stavke.
extract-strip = Ukloni mape s početka
extract-strip-hint = Ukloni ovoliko početnih mapa iz svakog puta.
extract-links = Stvori simboličke veze koje ostaju unutar odredišta
extract-plan-empty = Ništa ne bi bilo izdvojeno.
extract-plan = { $count ->
    [one] Bila bi zapisana { $count } stavka:
    [few] Bile bi zapisane { $count } stavke:
   *[other] Bilo bi zapisano { $count } stavki:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (preskočeno: { $why })

job-converting = Pretvorba arhive { $name } u { $output }
job-creating = Izrada arhive { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Isključeno
level-name-fast = Brzo
level-name-balanced = Uravnoteženo
level-name-high = Visoko
level-name-max = Najviše
level-note-none = Bez komprimiranja
level-note-fast = zstd 3: najbrže
level-note-balanced = zstd 6: brzo i malo
level-note-high = LZMA2: manje, znatno sporije
level-note-max = LZMA2: najmanje, najsporije
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } je najbrže, { $max } najmanje
# { $value } is a level, or a level's name.
create-default = Zadano: { $value }.
create-default-configured = Zadano: { $value }, iz postavki.
create-recovery-hint = Omogućuju da Popravak obnovi oštećene dijelove arhive bajt po bajt.
create-recovery-hint-off = Omogućuju da Popravak obnovi oštećene dijelove arhive bajt po bajt. Zadano isključeno.
create-recovery-hint-configured = Omogućuju da Popravak obnovi oštećene dijelove arhive bajt po bajt. Zadano: { $amount }, iz postavki.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (verzija { $version })
convert-keep-ways = Zadrži tko je može otvoriti
convert-keep-ways-count = { $count ->
    [one] Zadrži tko je može otvoriti: { $count } način otvaranja
    [few] Zadrži tko je može otvoriti: { $count } načina otvaranja
   *[other] Zadrži tko je može otvoriti: { $count } načina otvaranja
}
create-no-inputs = Dodajte datoteke ili mape za pakiranje.
create-no-output = Odaberite gdje je spremiti.
convert-drops-encryption-password = Arhiva { $name } je šifrirana: dodijelite novoj arhivi lozinku ili zapišite njezine stavke bez lozinke.
convert-drops-encryption-way = Arhiva { $name } je šifrirana: dodijelite novoj arhivi način otvaranja ili zapišite njezine stavke bez šifriranja.
convert-drops-encryption-format = Arhiva { $name } je šifrirana, a { $format } ne može biti: zapišite njezine stavke bez lozinke ili odaberite drugi format.
create-weaker-zip = Šifriranje zip arhive ostavlja nazive, veličine i datume čitljivima, a njezine se lozinke brzo pogađaju. .bhive skriva sve i usporava svaki pokušaj pogađanja.
create-weaker-7z = Šifriranje 7z arhive ne primjećuje promijenjene bajtove, a njezine se lozinke brže pogađaju. .bhive skriva sve i usporava svaki pokušaj pogađanja.
create-use-bhive = Koristi .bhive
inputs-add-files-title = Dodaj datoteke
inputs-add-folders-title = Dodaj mape
inputs-label = Datoteke i mape
inputs-list = Ulazne stavke
inputs-empty = Dodajte datoteke ili mape ili ih ispustite ovdje.
inputs-remove = Ukloni { $name }
convert-title = Pretvori arhivu { $name }
convert = Pretvori
create = Stvori
create-instead = Datoteke umjesto toga idu u novu arhivu.
convert-source = Izvor
create-save-as = Spremi kao
create-level = Razina
create-solid = Komprimiraj datoteke zajedno: manje, ali sporije čitanje pojedine datoteke
create-threads-hint = Prazno koristi postavku iz konfiguracije; 0 znači jednu po jezgri.
create-password-hint = Ostavite prazno za arhivu bez šifriranja.
create-zipcrypto = ZipCrypto (slabo, za stare alate)
create-encrypt-names = Šifriraj i nazive datoteka
convert-who-can-open = Tko je može otvoriti
convert-keeps-ways-hint = Nova se arhiva otvara kao i arhiva { $name }. To se poslije mijenja u dijalogu „Tko je može otvoriti“.
convert-new-ways = Novi načini otvaranja, odabrani u nastavku
convert-decrypt = Zapiši šifrirane stavke arhive { $name } bez lozinke
convert-or-password = Ili novoj arhivi dodijelite lozinku iznad.
convert-or-way = Ili novoj arhivi dodijelite način otvaranja iznad.
convert-cant-encrypt = { $format } se ne može šifrirati.
create-volumes = Podijeli na volumene
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Veličina kao što je 100m, 4g ili 700MB. Prazno za jednu datoteku.
create-volumes-none = Bez dijeljenja
create-exclude = Izostavi
create-exclude-hint = Jedan uzorak po retku, primjerice *.tmp ili node_modules.

job-adding-to = Dodavanje u arhivu { $name }
job-checking = Provjera arhive { $name }
job-updating = Ažuriranje: { $name }

## Adding files to an archive.

edit-overwrite-ask = Pitaj svaki put
edit-overwrite-always = Zamijeni stavku u arhivi
edit-overwrite-newer = Zamijeni je ako je datoteka novija
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Zadrži obje i dodaj novu kao „naziv (1)“
edit-overwrite-never = Preskoči datoteku
add-no-inputs = Dodajte datoteke ili mape koje želite staviti u nju.
add-password-names = Upišite lozinku arhive: njezini su nazivi šifrirani.
add-password-new = Upišite lozinku za nove datoteke ili ih nemojte šifrirati.
add-names-encrypted-hint = Nazivi u arhivi šifrirani su pa nove datoteke dobivaju njezinu lozinku.
add-unencrypted-hint = Nove datoteke dodaju se nešifrirane, uz šifrirane.
add-encrypt = Šifriraj nove datoteke
add-title = Dodaj u arhivu { $name }
add = Dodaj
add-into = U mapu
add-into-hint = Mapa unutar arhive; prazno za vrh. Stvara se ako ne postoji.
add-into-top = Vrh arhive
add-already-there = Već postoji
add-already-there-hint = Kada arhiva ima stavku s putem datoteke.
add-method-hint = Za nove datoteke.
add-level-whole = Cijela se arhiva ponovno komprimira na ovoj razini.
add-level-own = Vlastita razina arhive, { $level }.
add-protection = Zaštita
add-protection-hint = Nove datoteke šifriraju se kao i ostale i otvaraju ih isti načini otvaranja. Da biste promijenili tko je može otvoriti, koristite „Tko je može otvoriti“.
add-drops-signatures = { $count ->
    [1] Dodavanje mijenja njezin sadržaj pa se njezin potpis uklanja. Ovdje je ponovno potpišite.
    [one] Dodavanje mijenja njezin sadržaj pa se njezin { $count } potpis uklanja. Ovdje je ponovno potpišite.
    [few] Dodavanje mijenja njezin sadržaj pa se njezina { $count } potpisa uklanjaju. Ovdje je ponovno potpišite.
   *[other] Dodavanje mijenja njezin sadržaj pa se njezinih { $count } potpisa uklanja. Ovdje je ponovno potpišite.
}
add-sign-hint = Potpišite arhivu nakon što se datoteke dodaju.

## Updating an archive from a folder.

update-title = Ažuriraj arhivu { $name } iz mape
update-no-folder = Odaberite mapu iz koje će se ažurirati.
update-nothing = Nema ništa za ažuriranje: arhiva odgovara mapi.
update-new = Novo
update-changed = Promijenjeno
update-unchanged = Nepromijenjeno
update-gone = Uklonjeno
update-description = Nove datoteke dodaju se, a promijenjene zamjenjuju. Ostatak arhive ostaje netaknut.
update = Ažuriraj
update-folder = Mapa
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Njezine datoteke nalaze se u arhivi pod { $path }/, kao što ih sprema naredba Dodaj mapu.
update-folder-placeholder = Mapa na disku
update-into-hint = Mapa unutar arhive u koju je dodana; prazno za vrh.
update-changes = Promjene
update-remove = Ukloni datoteke kojih više nema
update-content = Usporedi sadržaj (sporije)
update-content-hint = Datoteka čiji se bajtovi razlikuju smatra se promijenjenom.
update-time-hint = Datoteka čija se veličina ili vrijeme izmjene razlikuje smatra se promijenjenom.
update-protection-hint = Nove datoteke šifriraju se kao i ostale i otvaraju ih isti načini otvaranja.
update-drops-signatures = { $count ->
    [1] Ažuriranje mijenja njezin sadržaj pa se njezin potpis uklanja. Ovdje je ponovno potpišite.
    [one] Ažuriranje mijenja njezin sadržaj pa se njezin { $count } potpis uklanja. Ovdje je ponovno potpišite.
    [few] Ažuriranje mijenja njezin sadržaj pa se njezina { $count } potpisa uklanjaju. Ovdje je ponovno potpišite.
   *[other] Ažuriranje mijenja njezin sadržaj pa se njezinih { $count } potpisa uklanja. Ovdje je ponovno potpišite.
}
update-sign-hint = Potpišite arhivu nakon ažuriranja.
update-plan = Što bi se promijenilo
update-checking = Provjera arhive { $name }…
update-more = { $count ->
    [one] još { $count } promjena
    [few] još { $count } promjene
   *[other] još { $count } promjena
}

job-deleting-from = Brisanje iz arhive { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Preimenovanje: { $what } u arhivi { $name }

sign-again-deleting = Brisanjem su uklonjeni njezini potpisi. Želite li je ponovno potpisati?
sign-again-renaming = Preimenovanjem su uklonjeni njezini potpisi. Želite li je ponovno potpisati?
delete-cant-undo = Ovo nije moguće poništiti.
rename-question = Želite li preimenovati { $from } u { $to }?
rename-new-name = Novi naziv za { $name }

## A file opened from an archive and changed in its app.

changed-title = Datoteka { $name } je promijenjena
changed-question = Želite li je ažurirati u arhivi { $name }?

## A program opened from an archive.

run-title = Želite li pokrenuti { $name } iz arhive { $archive }?
run-description = Programi iz arhiva mogu naštetiti računalu. Windows ga najprije provjerava, kao i preuzetu datoteku.
run = Pokreni

folders-list = Otvorene mape
folders-heading = Otvoreno kao mape
folders-copy-of = Kopija arhive { $archive }
folders-open-name = Otvori { $name }
folders-open-in-explorer = Otvori { $path } u Eksploreru za datoteke
folders-open = Otvori
folders-close-name = Zatvori { $name }
folders-close-hint = Zatvori: mapa se uklanja
folders-closing-busy = Zatvaranje…
folders-offer-title = Otvori arhivu { $name } kao mapu
folders-offer-description = Windows može prikazivati arhive kao mape pomoću svoje dodatne značajke Projected File System. Želite li je uključiti? (Windows traži dozvolu.)
folders-extract-instead = Umjesto toga izdvoji
folders-turn-on = Uključi
folders-offer-note = „Umjesto toga izdvoji“ stavlja kopiju arhive u mapu: ona zauzima prostor na disku, a Zatvori je uklanja.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows se najprije mora ponovno pokrenuti
folders-no-projfs-restart = Njegova značajka Projected File System je uključena i prikazivat će arhive kao mape nakon ponovnog pokretanja sustava Windows. BeeZip umjesto toga može izdvojiti kopiju arhive { $name } u mapu.
folders-no-projfs-declined-title = Značajka Projected File System nije uključena
folders-no-projfs-declined = Windows nije dobio dozvolu da je uključi. BeeZip umjesto toga može izdvojiti kopiju arhive { $name } u mapu.
folders-no-projfs-unsupported-title = Ova verzija sustava Windows ne može prikazivati arhive kao mape
folders-no-projfs-unsupported = Njegova značajka Projected File System ovdje nije dostupna. BeeZip umjesto toga može izdvojiti kopiju arhive { $name } u mapu.
folders-no-projfs-failed-title = Nije moguće koristiti značajku Projected File System
folders-no-projfs-failed = BeeZip umjesto toga može izdvojiti kopiju arhive { $name } u mapu.
folders-copy-note = Kopija zauzima prostor na disku, a Zatvori je uklanja.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arhivu
folders-move-title = Premjesti datoteke iz mape { $name } u
folders-close-question = Želite li zatvoriti { $name }?
folders-keep = Zadrži
folders-put = Stavi u arhivu
folders-move = Premjesti…
folders-your-files = Vaše datoteke
folders-more = i još { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [1] „Zadrži“ je stavlja u „{ $folder }“, pokraj mape. „Premjesti…“ je stavlja u mapu koju odaberete.
    [one] „Zadrži“ ih stavlja u „{ $folder }“, pokraj mape. „Premjesti…“ ih stavlja u mapu koju odaberete.
    [few] „Zadrži“ ih stavlja u „{ $folder }“, pokraj mape. „Premjesti…“ ih stavlja u mapu koju odaberete.
   *[other] „Zadrži“ ih stavlja u „{ $folder }“, pokraj mape. „Premjesti…“ ih stavlja u mapu koju odaberete.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [1] „Stavi u arhivu“ stavlja je u { $archive } i iz nje uklanja ono čega u mapi više nema.
        [one] „Stavi u arhivu“ stavlja ih u { $archive } i iz nje uklanja ono čega u mapi više nema.
        [few] „Stavi u arhivu“ stavlja ih u { $archive } i iz nje uklanja ono čega u mapi više nema.
       *[other] „Stavi u arhivu“ stavlja ih u { $archive } i iz nje uklanja ono čega u mapi više nema.
    }
   *[no] { $count ->
        [1] „Stavi u arhivu“ stavlja je u { $archive }.
        [one] „Stavi u arhivu“ stavlja ih u { $archive }.
        [few] „Stavi u arhivu“ stavlja ih u { $archive }.
       *[other] „Stavi u arhivu“ stavlja ih u { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Ostavite prazno ako ne želite lozinku.
password-hide = Sakrij lozinku
password-show = Prikaži lozinku
password-suggest = Predloži lozinku
password-suggest-hint = Šest nasumičnih riječi: oko 77 bitova
password-cost = Trošak pogađanja
password-cost-standard = Standardno: otvaranje traje oko 0,3 s, potreban je 1 GB memorije
password-cost-strong = Jako: otvaranje traje oko 1 s, potrebna su 2 GB memorije
filter-certificates = Certifikati
filter-certificates-with-keys = Certifikati s ključevima
recipients-pick-title = Šifriraj za certifikate
recipients-label = Osobe i ključevi
recipients-hint = Šifrirajte za nečiji javni ključ ili certifikat: ta je osoba otvara svojim privatnim ključem.
recipients-chips = Šifrirano za
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… ili age1pq1… ili ime kontakta
recipients-input = Javni ključ ili kontakt
recipients-add-contact = Dodaj kontakt
recipients-add-contact-option = Dodaj kontakt…
recipients-add-certificate = Dodaj certifikat
recipients-add-certificate-option = Dodaj certifikat…
certificate-file = Datoteka certifikata…
protection-recovery-key = Izradi ključ za oporavak: 48 znamenki koje je otvaraju kada sve ostalo zakaže, prikazuje se samo jednom
protection-this-pc = Omogući da je otvara ovo računalo, ključem u njegovu TPM-u koji ga nikad ne napušta
protection-pin = PIN za Ovaj PC
protection-pin-placeholder = PIN (neobavezno)
protection-pin-hint = TPM štiti PIN od pogađanja. Bez njega je može otvoriti svatko tko je na ovo računalo prijavljen kao vi.
protection-security-key = Omogući da je otvara sigurnosni ključ: Windows traži dodir
protection-windows-hello = Omogući da je otvara Windows Hello: vaše lice, otisak prsta ili PIN, samo na ovom računalu
sign-with-pick-title = Potpiši datotekom certifikata
sign-with = Potpiši pomoću
sign-with-hint = Potpis pokazuje tko ju je napravio i da se u njoj od tada ništa nije promijenilo.
sign-with-chips = Potpisano pomoću
sign-with-none = Nema ključeva za potpisivanje: izradite ključ u Postavkama
sign-with-dont = Ne potpisuj
sign-with-add = Dodaj potpisnika…

job-reading-who-can-open = Čitanje tko može otvoriti arhivu { $name }
job-removing-way = Uklanjanje načina otvaranja iz arhive { $name }
job-adding-ways = Dodavanje načina otvaranja u arhivu { $name }
job-new-key = Izrada novog ključa za arhivu { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Izradi novi ključ
new-key-description = Svaka se datoteka ponovno zapečaćuje novim ključem i svaki se način otvaranja izrađuje ponovno, pa onaj tko je zadržao stari ključ ne može otvoriti kasnije verzije.
new-key-recipients = Želite li ponovno izraditi načine otvaranja ovih osoba? Arhiva navodi tko su, ali svatko tko je imao njezin ključ mogao je to promijeniti: provjerite svaki ključ ili certifikat.
new-key-recipients-list = Primatelji
new-key-recipient-own = { $way }, vaš ključ { $name }
new-key-recipient-contact = { $way }, vaš kontakt { $name }
new-key-certificate = Ovdje je poznat samo subjekt certifikata, kako ga navodi arhiva: prije ponovne izrade provjerite s njegovim vlasnikom.
new-key-password-hint = { $count ->
    [1] Ponovno upišite njezinu lozinku ili novu: staru nije moguće pročitati. Ostavite prazno da biste uklonili lozinku.
    [one] Ponovno upišite njezinu lozinku ili novu: staru nije moguće pročitati. Ima { $count } lozinku; novi ključ ima jednu. Ostavite prazno da biste uklonili lozinku.
    [few] Ponovno upišite njezinu lozinku ili novu: staru nije moguće pročitati. Ima { $count } lozinke; novi ključ ima jednu. Ostavite prazno da biste uklonili lozinku.
   *[other] Ponovno upišite njezinu lozinku ili novu: staru nije moguće pročitati. Ima { $count } lozinki; novi ključ ima jednu. Ostavite prazno da biste uklonili lozinku.
}
new-key-recovery-key = Ključ za oporavak zamjenjuje se novim, koji se prikazuje samo jednom: stari prestaje raditi.
new-key-security-key = Svaki sigurnosni ključ traži dodir.
new-key-windows-hello = Windows Hello traži vaše lice, otisak prsta ili PIN.
new-key-this-pc = Ovaj PC možda će tražiti svoj PIN.
new-key-keep-portable = Zadržite barem jedan način otvaranja koji radi na drugom računalu.
who-remove-question = Želite li iz arhive { $name } ukloniti način otvaranja „{ $way }“?
who-remove-body = Više neće otvarati arhivu. Netko tko ju je prije otvorio mogao je zadržati njezin ključ: novi ključ isključuje ga iz kasnijih verzija.
remove = Ukloni
who-title = Tko može otvoriti arhivu { $name }
who-new-key-hint = Zapečati sve novim ključem
who-new-key = Novi ključ…
who-add-to-archive = Dodaj u arhivu
who-add-way = Dodaj način otvaranja…
who-reading = Čitanje…
who-ways = Načini otvaranja
who-your-key = (vaš ključ { $name })
who-contact = (kontakt { $name })
who-this-pc-only = Samo na ovom računalu.
who-post-quantum = Postkvantni.
who-classic = Klasični: kvantno računalo moglo bi je otvoriti.
who-last-stays = Posljednji način otvaranja koji radi na drugom računalu ostaje
who-resists-quantum = Otporno na kvantna računala: svaki je način otvaranja postkvantni.
who-doesnt-resist-quantum = Nije otporno na kvantna računala: neki načini otvaranja koriste klasične ključeve.
who-removing-note = Uklanjanje načina otvaranja ne oduzima pristup: netko tko je prije otvorio arhivu mogao je zadržati njezin ključ. Novi ključ isključuje ga iz kasnijih verzija.
who-add-password = Dodaj lozinku
who-add-password-hint = Ostavite prazno ako ne želite dodati lozinku.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Upotrijebi sigurnosni ključ ili Windows Hello
unlock-use-this-pc = Upotrijebi Ovaj PC ili svoj certifikat
unlock-use-certificate = Upotrijebi svoj certifikat
unlock-use-key = Upotrijebi svoj ključ
unlock-use-password = Upotrijebi lozinku
unlock-use-recovery-key = Upotrijebi ključ za oporavak
unlock-note-security-key = Windows traži dodir, PIN ili vaše lice.
unlock-note-pin = Windows bi mogao zatražiti PIN.
unlock-with-this-pc = Otključaj (Ovaj PC)
unlock-pin-warning = Windows blokira TPM na nekoliko sati nakon nekoliko pogrešnih PIN-ova. Ako niste sigurni, otvorite je na drugi način.
unlock = Otključaj
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title } – arhiva je šifrirana.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Arhiva se time nije otvorila: { $reason }
unlock-failed = Arhiva se time nije otvorila. Pokušajte ponovno ili upotrijebite drugi način otvaranja.
unlock-recovery-key-hint = 48 znamenki, u 8 skupina po 6.
unlock-here = Na ovom računalu
unlock-elsewhere = Drugi načini otvaranja
unlock-not-here = { $way }: nije na ovom računalu
unlock-this-job = BeeZip ono što upišete koristi samo za ovaj zadatak i nikad to ne sprema.

job-signing = Potpisivanje arhive { $name }
job-removing-signatures = Uklanjanje potpisa iz arhive { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Ključ za oporavak aplikacije BeeZip za arhivu { $name }
recovery-key-sheet-opens = Otvara { $path } kada svi drugi načini otvaranja zakažu.
recovery-key-sheet-keep-away = Svatko tko ga ima može otvoriti arhivu: čuvajte ga na sigurnom mjestu, odvojeno od arhive.
recovery-key-sheet-keep = Svatko tko ga ima može otvoriti arhivu: čuvajte ga na sigurnom mjestu.
recovery-key-copied = Kopirano. Zalijepite ga na sigurno mjesto prije nego što kopirate nešto drugo.
recovery-key-no-clipboard = Nije moguće pristupiti međuspremniku. Odaberite ključ i kopirajte ga.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } ključ za oporavak.txt
recovery-key-saved = Spremljeno u { $path }. Datoteku čuvajte negdje drugdje, a ne pokraj arhive.
recovery-key-saving = Spremanje ključa za oporavak
recovery-key-printed = Poslano na pisač. Stranicu čuvajte na sigurnom mjestu.
recovery-key-title = Vaš ključ za oporavak
recovery-key-description = Otvara arhivu { $name } kada svi drugi načini otvaranja zakažu. BeeZip ga prikazuje samo ovaj put i ne čuva ga.
recovery-key-copy = Kopiraj
recovery-key-save = Spremi…
recovery-key-print = Ispiši…
recovery-key-keep-hint = Svatko tko ga ima može otvoriti arhivu. Čuvajte ga odvojeno od arhive: na papiru ili u upravitelju lozinki.
recovery-key-noted = Ključ je zapisan

## Signing a .bhive.

sign-title = Potpiši arhivu { $name }
sign-description = Potpis pokazuje tko je napravio njezin sadržaj i da se od tada ništa nije promijenilo. Promjena onoga tko je može otvoriti zadržava potpise; promjena njezinih datoteka uklanja ih.
sign = Potpiši
sign-its-signatures = Njezini potpisi
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Ukloni potpis: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Vaši ključevi koji su je već potpisali: { $names }.

job-adding-contact = Dodavanje u kontakte: { $name }

## A .bhive's signatures.

signature-status-valid = Valjan
signature-status-changed = Ne odgovara: arhiva je promijenjena nakon potpisivanja
signature-status-unknown-algorithm = Nije moguće provjeriti: algoritam koji BeeZip ne poznaje
signature-status-not-checked = Nije moguće provjeriti
contact-added = { $name } sada je kontakt
contact-added-body = Potpisi te osobe od sada prikazuju njezino ime.
contact-adding = Dodavanje kontakta
contact-name = Ime kontakta
contact-name-placeholder = Ime osobe
contact-add = Dodaj u kontakte
signature-check-certificate = Sustav ne vjeruje ovom certifikatu. Prije nego što dodate potpisnika, provjerite s njim otisak certifikata, { $fingerprint }, telefonom ili osobno.
signature-check-fingerprint = Prije nego što dodate potpisnika, provjerite s njim otisak, telefonom ili osobno.
signatures-title = Potpisi na arhivi { $name }
signature-signed-by = Potpisnik
signature-certificate-for = Certifikat za
signature-as-certificate-says = { $subject }, kako navodi certifikat
signature-status = Stanje
signature-known = Poznat
signature-not-known = Ne: nije vaš ključ, ključ kontakta ni certifikat kojem sustav vjeruje
signature-fingerprint = Otisak
signature-certificate-fingerprint = Otisak certifikata
signature-issued-by = Izdavač
signature-algorithm = Algoritam
signature-algorithm-post-quantum = { $name }, postkvantni
signature-signed-at = Vrijeme potpisivanja
signature-claimed = { $time }, kako tvrdi potpisnik: nije dokazano
signature-note = Napomena
# { $note } comes from the engine, in English.
signature-cant-add = Ne može se dodati u vaše kontakte: { $note }.
signature-untrusted = Sustav ne vjeruje ovom certifikatu. Provjerite otisak s potpisnikom prije nego što povjerujete onome što je potpisao.
signature = Potpis
signature-line-certificate-for = certifikat za { $subject }
signature-details = Pojedinosti…

job-adding-recovery-data = Dodavanje podataka za oporavak u arhivu { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Arhiva { $name } čini se oštećenom. Njezini podaci za oporavak možda je mogu popraviti.
damage-looks-because = Arhiva { $name } čini se oštećenom: { $message }. Njezini podaci za oporavak možda je mogu popraviti.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Ono što ne mogu popraviti izgubljeno je: { $message }.
damage-reads-in-full = Svaka se stavka i dalje može pročitati u cijelosti.
damage-uncovered = Arhiva { $name } oštećena je ondje gdje je njezini podaci za oporavak ne pokrivaju.
damage-uncovered-because = Arhiva { $name } oštećena je ondje gdje je njezini podaci za oporavak ne pokrivaju: { $message }.
damage = Oštećenje
repair-button = Popravi…
damage-has-recovery-data = Ima podatke za oporavak, koji je možda mogu popraviti.
recovery-remove-question = Želite li ukloniti podatke za oporavak iz arhive { $name }?
recovery-remove-body = BeeZip ponovno zapisuje arhivu bez njih, kao pri sažimanju. Popravak poslije ne može popraviti njezina oštećenja.
recovery-none = Nema
recovery-add-button = Dodaj podatke za oporavak…
recovery-remove-hint = Ponovno zapiši arhivu bez podataka za oporavak
recovery-remove-button = Ukloni…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Omogućuju { $mends }; { $before } → { $after }.
recovery-added = Podaci za oporavak dodani su u arhivu { $name }
recovery-add-title = Dodaj podatke za oporavak u arhivu { $name }
recovery-add-description = Podaci za oporavak omogućuju da Popravak obnovi oštećene dijelove arhive bajt po bajt. Dodaju se na kraj datoteke pa ne trebaju lozinku, zadržavaju potpise i ne dodaju verziju.
recovery-adding = Dodavanje…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Sada ima podatke za oporavak: { $line }. Ono što dodate pokriva cijelu arhivu; postojeći podaci ostaju dok se arhiva ne sažme.
recovery-amount = Količina
recovery-amount-hint = Udio u veličini arhive. Veća količina popravlja više oštećenja i za toliko povećava datoteku.

## Repairing a damaged .bhive.

repair-no-file = Odaberite datoteku u koju će se pisati.
repair-same-file = Odaberite drugu datoteku ili je popravite na mjestu.
repair-lost = { $count ->
    [one] { $count } dio imao je više oštećenja nego što podaci za oporavak popravljaju pa je ostavljen nepromijenjen: datoteke s bajtovima u njemu nije moguće pročitati.
    [few] { $count } dijela imala su više oštećenja nego što podaci za oporavak popravljaju pa su ostavljena nepromijenjena: datoteke s bajtovima u njima nije moguće pročitati.
   *[other] { $count } dijelova imalo je više oštećenja nego što podaci za oporavak popravljaju pa su ostavljeni nepromijenjeni: datoteke s bajtovima u njima nije moguće pročitati.
}
repair-cut-short = Njezina je izmjena bila prekinuta: popravljena arhiva skraćena je na verziju { $version }, posljednju potpunu ({ $before } → { $after }).
repair-nothing-mended = U arhivi { $name } ništa nije bilo moguće popraviti.
repair-nothing-needed = U arhivi { $name } ništa nije trebalo popravljati.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Obnovljeno bajt po bajt: { $rebuilt }.
repair-mended-where-it-is = Arhiva { $name } popravljena je na mjestu.
repair-title = Popravi arhivu { $name }
repair-showing = Prikaz popravljene arhive
repair-open-it = Otvori je
repair-mended-archive-label = Popravljena arhiva:
repair-description = BeeZip provjerava arhivu u odnosu na njezine podatke za oporavak i bajt po bajt obnavlja ono što je oštećeno.
repair-repairing = Popravljanje…
repair = Popravi
repair-mended-archive = Popravljena arhiva
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Pokraj nje, kao { $name }
repair-to-file = U drugu datoteku
repair-the-mended-archive = Popravljena arhiva
repair-in-place = Preko arhive { $name }, na mjestu
repair-failing-disk = Na disku koji otkazuje sigurnija je nova datoteka na drugom mjestu.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Otkazano. Datoteke koje je počeo zapisivati uklonjene su.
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
    [one] Promijenila bi se { $count } stavka u arhivi { $name }
    [few] Promijenile bi se { $count } stavke u arhivi { $name }
   *[other] Promijenilo bi se { $count } stavki u arhivi { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] dodana { $count } datoteka
    [few] dodane { $count } datoteke
   *[other] dodano { $count } datoteka
}
edit-replaced = { $count ->
    [one] zamijenjena { $count } stavka
    [few] zamijenjene { $count } stavke
   *[other] zamijenjeno { $count } stavki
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
edit-done-to = Arhiva { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = Arhiva { $name }: { $parts }
# The last part was removed entries.
edit-done-from = Arhiva { $name }: { $parts }
edit-nothing = U arhivi { $name } ništa se nije promijenilo
edit-unchanged = { $count ->
    [one] { $count } datoteka nepromijenjena
    [few] { $count } datoteke nepromijenjene
   *[other] { $count } datoteka nepromijenjeno
}
edit-in-place = spremljeno na mjestu
edit-copied = { $count ->
    [one] { $count } stavka kopirana nepromijenjena
    [few] { $count } stavke kopirane nepromijenjene
   *[other] { $count } stavki kopirano nepromijenjeno
}
edit-recompressed = { $count ->
    [one] { $count } stavka ponovno komprimirana
    [few] { $count } stavke ponovno komprimirane
   *[other] { $count } stavki ponovno komprimirano
}
edit-skipped = { $count ->
    [one] { $count } datoteka preskočena
    [few] { $count } datoteke preskočene
   *[other] { $count } datoteka preskočeno
}
edit-unencrypted = { $count ->
    [one] { $count } nova datoteka nije šifrirana
    [few] { $count } nove datoteke nisu šifrirane
   *[other] { $count } novih datoteka nije šifrirano
}
summary-volumes = { $count ->
    [one] { $count } volumen
    [few] { $count } volumena
   *[other] { $count } volumena
}
summary-extract-would = { $count ->
    [one] Izdvojila bi se { $count } stavka u { $dest }
    [few] Izdvojile bi se { $count } stavke u { $dest }
   *[other] Izdvojilo bi se { $count } stavki u { $dest }
}
summary-skipped = preskočeno: { $count }
summary-renamed = preimenovano: { $count }
summary-extracted = { $count ->
    [one] Izdvojena { $count } datoteka, { $size }, u { $dest }
    [few] Izdvojene { $count } datoteke, { $size }, u { $dest }
   *[other] Izdvojeno { $count } datoteka, { $size }, u { $dest }
}
summary-create-would = { $count ->
    [one] Dodala bi se { $count } stavka
    [few] Dodale bi se { $count } stavke
   *[other] Dodalo bi se { $count } stavki
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Zapisano { $what }: { $count } datoteka, { $before } komprimirano na { $after } ({ $ratio })
    [few] Zapisano { $what }: { $count } datoteke, { $before } komprimirano na { $after } ({ $ratio })
   *[other] Zapisano { $what }: { $count } datoteka, { $before } komprimirano na { $after } ({ $ratio })
}
summary-tested = { $count ->
    [1] Stavka je ispravna (pročitano { $size })
    [one] { $count } stavka je ispravna (pročitano { $size })
    [few] Sve { $count } stavke su ispravne (pročitano { $size })
   *[other] Svih { $count } stavki je ispravno (pročitano { $size })
}
summary-versions = { $count ->
    [one] { $count } verzija
    [few] { $count } verzije
   *[other] { $count } verzija
}
summary-versions-cut-short = { $count ->
    [one] { $count } verzija; posljednja izmjena je prekinuta
    [few] { $count } verzije; posljednja izmjena je prekinuta
   *[other] { $count } verzija; posljednja izmjena je prekinuta
}
summary-compacted = { $count ->
    [one] Arhiva { $name } je sažeta, zadržana je { $count } verzija
    [few] Arhiva { $name } je sažeta, zadržane su { $count } verzije
   *[other] Arhiva { $name } je sažeta, zadržano je { $count } verzija
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Podaci za oporavak dodani su u arhivu { $name }: omogućuju { $mends }
summary-convert-would = { $count ->
    [one] Zapisala bi se { $count } stavka
    [few] Zapisale bi se { $count } stavke
   *[other] Zapisalo bi se { $count } stavki
}
summary-converted = { $count ->
    [one] Zapisano { $what }: { $count } datoteka, s { $before } na { $after }
    [few] Zapisano { $what }: { $count } datoteke, s { $before } na { $after }
   *[other] Zapisano { $what }: { $count } datoteka, s { $before } na { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; izostavljena je { $count } stavka koju ne može sadržavati
    [few] { $text }; izostavljene su { $count } stavke koje ne može sadržavati
   *[other] { $text }; izostavljeno je { $count } stavki koje ne može sadržavati
}
summary-opened = Otvoreno: { $path }
summary-wrote = Zapisano: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } način otvaranja, svaki postkvantni
        [few] { $count } načina otvaranja, svi postkvantni
       *[other] { $count } načina otvaranja, svi postkvantni
    }
    [some] { $count ->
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
    [one] { $count } otvorena mapa
    [few] { $count } otvorene mape
   *[other] { $count } otvorenih mapa
}
summary-projfs-on = Projected File System sustava Windows: uključen
summary-projfs-off = Projected File System sustava Windows: isključen
summary-projfs-restart_needed = Projected File System sustava Windows: bit će uključen nakon ponovnog pokretanja sustava Windows
summary-projfs-unsupported = Projected File System sustava Windows: ovdje nije dostupan
summary-enabled-on = Uključen je Projected File System sustava Windows
summary-enabled-restart_needed = Uključen je Projected File System sustava Windows: radit će nakon ponovnog pokretanja sustava Windows
summary-enabled-declined = Projected File System sustava Windows nije uključen: Windows nije dobio dozvolu
summary-key-made = Izrađeno: { $name } ({ $fingerprint })
summary-key-added = Dodano: { $name } ({ $fingerprint })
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
job-no-clipboard-body = Umjesto toga odaberite tekst zadatka i kopirajte ga.
job-copy-hint = Kopiraj naslov, rezultat i zapisnik zadatka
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
job-not-done = Nije dovršeno
job-hide-log = Sakrij zapisnik
job-log = Zapisnik ({ $count })
job-show-report = Prikaži izvješće
job-log-label = { $title } – zapisnik
job-log-more = { $count ->
    [one] Još { $count } redak: kopiranjem se uzima cijeli zapisnik.
    [few] Još { $count } retka: kopiranjem se uzima cijeli zapisnik.
   *[other] Još { $count } redaka: kopiranjem se uzima cijeli zapisnik.
}
jobs-none = Nema zadataka
jobs-finished = { $count ->
    [one] { $count } dovršen zadatak
    [few] { $count } dovršena zadatka
   *[other] { $count } dovršenih zadataka
}
jobs-running = { $count ->
    [one] { $count } zadatak u tijeku
    [few] { $count } zadatka u tijeku
   *[other] { $count } zadataka u tijeku
}
jobs = Zadaci
jobs-resize = Promijeni veličinu popisa zadataka
jobs-clear = Očisti dovršene
jobs-hide = Sakrij
jobs-show = Prikaži
jobs-list = Popis zadataka

## The report of an extraction that met unsafe entries.

report-title = Stavke koje nisu izdvojene onako kako su spremljene
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title } – { $error }
report-skipped = Preskočeno ({ $count })
report-renamed = Preimenovano ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = preimenovano u
report-empty = Izvješće je prazno.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Ništa nije zapisano. Ono što se ne može popraviti izgubljeno je; izdvajanjem se i dalje dobiva svaka datoteka do koje oštećenje ne seže.
job-window-not-extracted = Nije izdvojeno: arhiva je promijenjena nakon potpisivanja.
job-window-changed-title = Arhiva { $name } promijenjena je nakon potpisivanja
job-window-dont-extract = Ne izdvajaj
job-window-extract-anyway = Ipak izdvoji
job-window-changed-warning = Ono što izdvojite možda nije ono što je potpisnik napravio.
job-window-already-there = { $name } već postoji
job-window-skip = Preskoči
job-window-keep-both = Zadrži obje
job-window-replace = Zamijeni
job-window-add-to-it = Dodaj u nju
job-window-add-to-it-hint = „Dodaj u nju“ dodaje datoteke u postojeću arhivu i pita za one koje već sadrži.
job-window-keep-both-hint = „Zadrži obje“ zapisuje { $name } pokraj nje.
# How long a job has left: "2 min left".
job-time-left = Preostalo: { $time }
job-window-open-folder = Otvori mapu
job-window-skipped = Preskočeno: arhiva je ostala nepromijenjena.
job-window-done = Gotovo
job-window-cancelled = Otkazano
job-window-failed = { $title } – nije uspjelo
job-window-some-failed = Gotovo, neuspjelo: { $failed } od { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } od { $count }
job-window-results = Rezultati

## Password and overwrite prompts.

password-needed = Potrebna je lozinka
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title } – stavka „{ $name }“ je šifrirana.
password-this-job = BeeZip je koristi samo za ovaj zadatak i nikad je ne sprema.
overwrite-Replace = Zamijeni
overwrite-ReplaceAll = Zamijeni sve
overwrite-Skip = Preskoči
overwrite-SkipAll = Preskoči sve
overwrite-Rename = Zadrži obje
overwrite-already-in = { $name } već postoji u arhivi { $archive }
overwrite-exists = Datoteka s ovim nazivom već postoji
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Zamijeni“ stavlja novu datoteku na njezino mjesto; „Zadrži obje“ dodaje je pod novim nazivom, primjerice „naziv (1).txt“.
overwrite-extracting-hint = „Zadrži obje“ izdvaja je pod novim nazivom, primjerice „naziv (1).txt“.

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
bench-compression-speed = Brzina komprimiranja
bench-decompression-speed = Brzina dekomprimiranja
bench-codecs = Kodeci
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 nit · ■ nekoliko niti · ◆ sve niti
bench-empty = Svaka se ćelija prikazuje ovdje čim završi.
bench-axis-compression = Brzina komprimiranja, MB/s (logaritamska ljestvica)
bench-axis-decompression = Brzina dekomprimiranja, MB/s (logaritamska ljestvica)
bench-axis-size = Veličina nakon komprimiranja (manja je bliže vrhu)
bench-tip-size = { $percent } veličine ({ $size })
bench-tip-compressing = Komprimiranje: { $speed }, { $memory } memorije
bench-tip-decompressing = Dekomprimiranje: { $speed }, { $memory } memorije
bench-results = Rezultati mjerenja brzine
bench-codec = Kodek
bench-compressing = Komprimiranje
bench-decompressing = Dekomprimiranje
bench-memory-compressing = Memorija pri komprimiranju
bench-memory-decompressing = Memorija pri dekomprimiranju
bench-time = Vrijeme
# { $error } comes from the engine, in English.
bench-cell-failed = Nije uspjelo: { $error }
bench-grid-default = Uobičajeni kodeci i razine (oko 10 sekundi)
bench-grid-full = Svaki kodek na svakoj razini (nekoliko minuta)
bench-grid-threads = zstd i xz na 1, 4 i svim nitima (64 MB, oko jedne minute)
bench = Mjerenje brzine
bench-pick-title = Mjerenje brzine na datoteci
bench-description = Svaki kodek komprimira i dekomprimira uzorak u memoriji. Ništa se ne zapisuje.
bench-sample = Uzorak
bench-sample-own = Vlastiti uzorak aplikacije BeeZip: 8 MB teksta, JSON-a, koda, binarnih tablica i nasumičnih bajtova
bench-sample-file = Datoteka, pročitana kao 16 isječaka raspoređenih po njoj
bench-file = Datoteka
bench-cells-label = Ćelije
bench-cancelled = { $cells ->
    [one] Otkazano nakon { $cells } ćelije, { $secs } s.
    [few] Otkazano nakon { $cells } ćelije, { $secs } s.
   *[other] Otkazano nakon { $cells } ćelija, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } ćelija za { $secs } s, logičkih procesora: { $cpus }.
    [few] { $cells } ćelije za { $secs } s, logičkih procesora: { $cpus }.
   *[other] { $cells } ćelija za { $secs } s, logičkih procesora: { $cpus }.
}
bench-failed = Neuspjelo: { $count }.
bench-cell-of = Ćelija { $cell } od { $count }: { $current }
bench-preparing = Priprema uzorka…

## About BeeZip, and the update banner.

about-notices-failed = Obavijesti nije moguće učitati. THIRD_PARTY_NOTICES.md nalazi se pokraj datoteke BeeZip.exe.
about-loading = Učitavanje…
about-checking = Provjera…
about-up-to-date = BeeZip { $version } najnovija je verzija.
about-available-download = Dostupan je BeeZip { $version }: preuzima ga traka ispod kartica.
about-available-install = Dostupan je BeeZip { $version }: instalira ga traka ispod kartica.
about-store = Microsoft Store ažurira ovu kopiju aplikacije BeeZip.
about-check = Provjeri ima li ažuriranja
about-update-check = Provjera ažuriranja
about-title = O aplikaciji BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, međuverzija { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, međuverzija { $profile }, commit { $commit }.
about-license = Licencirano pod licencom MIT ili Apache-2.0, po vašem izboru.
about-formats = Formati
about-read = Čitanje
about-encrypt = Šifriranje
about-codecs = Kodeci: { $codecs }. Svaki se format može podijeliti na volumene („a.zip.001“…), a podijeljena arhiva otvara se iz bilo kojeg svojeg dijela.
about-notices = Obavijesti trećih strana
update-downloading-share = Preuzimanje… { $share }
update-downloading = Preuzimanje…
update-waiting = { $count ->
    [1] Čeka se da zadatak završi…
    [one] Čeka se da { $count } zadatak završi…
    [few] Čeka se da { $count } zadatka završe…
   *[other] Čeka se da { $count } zadataka završi…
}
update-installing = Instaliranje; BeeZip se ponovno pokreće…
update-available = Dostupan je BeeZip { $version }.
update-whats-new = Novosti
update-download = Preuzmi
update-when-jobs-finish = Ažuriraj kada zadaci završe
update-and-restart = Ažuriraj i ponovno pokreni

## Copy as CLI.

cli-no-clipboard = Nije moguće pristupiti međuspremniku. Odaberite redak iznad i kopirajte ga.
cli-copy-hint = Kopiraj naredbu beezip koja čini isto
cli-copy = Kopiraj kao naredbu
cli-password-left-out = Lozinka je izostavljena; naredba će je zatražiti.

## The preview pane.

preview-too-big = Ova je slika veća od 16 MB, prevelika za pretpregled. Izdvojite je da biste je otvorili.
preview-cancelled = Pretpregled je otkazan.
preview-first-64k = Prikazuje se prvih 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Neki bajtovi nisu UTF-8 i prikazuju se kao �.
preview-load-more = Učitaj više
preview-sha256-no-clipboard = Umjesto toga odaberite SHA-256 i kopirajte ga.
preview-copy-sha256 = Kopiraj SHA-256
preview-copy-sha256-hint = Kopiraj SHA-256 datoteke
preview-select = Odaberite datoteku da biste je pretpregledali.
preview-solid = Ova je arhiva kontinuirana: pretpregled datoteke dekodira sve što je u njezinu bloku spremljeno prije nje, što može potrajati.
preview-files = Pretpregled datoteka

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Naredbe
palette-placeholder = Upišite naredbu ili radnju…
palette-no-match = Nijedna naredba ne odgovara.
# The list of what matches what was typed, for screen readers.
palette-matches = Prijedlozi
form-no-arguments = Ova naredba nema argumenata.
form-choose = Odaberi…
form-default = Zadano
form-one-per-line = Jedan po retku

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dvaput kliknite za zadanu širinu)
splitter-hint-height = { $label } (dvaput kliknite za zadanu visinu)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Otvara arhive, postkvantni (age1pq1…)
key-kind-classic = Otvara arhive, klasični (age1…), za starije alate age
key-kind-signing = Potpisuje arhive (bzsig1…)
key-kind-short-post-quantum = Otvara arhive, postkvantni
key-kind-short-classic = Otvara arhive, klasični
key-kind-short-signing = Potpisuje arhive
key-kind-short-certificate = Certifikat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, izdavač: { $issuer }
contact-certificate-self = { $who }, samopotpisan
contact-certificate-until = { $text }, vrijedi do { $day }
contact-certificate-expired = { $text }, istekao { $day }
keys-sealed-windows = Windows privatne ključeve čuva zapečaćene za vaš račun i oni nikada ne napuštaju ovo računalo, osim ako ih sigurnosno ne kopirate.
keys-sealed-macos = Privatni ključevi čuvaju se u vašem privjesku ključeva za prijavu i nikada ne napuštaju ovaj Mac, osim ako ih sigurnosno ne kopirate.
keys-sealed-other = Privatni ključevi čuvaju se u datotekama koje možete čitati samo vi, kao što age i ssh čuvaju svoje.
keys-no-clipboard-body = Kliknite prozor i pokušajte ponovno.
keys-backup-title = Sigurnosna kopija ključa { $name }
keys-backup-description = Svatko tko ovo ima može otvoriti ono što ključ otvara ili potpisivati u vaše ime. Čuvajte ga izvan mreže, na sigurnom mjestu.
keys-private-copied = Privatni ključ je kopiran
keys-certificate-copied = Kopiran je certifikat za { $name }
keys-public-copied = Kopiran je javni ključ { $name }
keys-show-private-question = Želite li prikazati privatni ključ { $name }?
keys-show-private-body = { $signing ->
    [yes] Svatko tko ga ima može otvoriti ono što on otvara ili potpisivati u vaše ime.
   *[no] Svatko tko ga ima može otvoriti ono što on otvara.
}
keys-show-it = Prikaži ga
keys-delete-own-signing = Ovim ključem više nećete moći potpisivati.
keys-delete-own = Arhive koje otvara samo ovaj ključ više se neće moći otvoriti.
keys-delete-contact = Arhive koje izradite neće ga nuditi.
keys-delete-question = Želite li izbrisati { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, dodan { $date }
# { $reason } comes from the system, in English.
keys-refused = Prepoznaje potpise te osobe; arhive se ne mogu šifrirati za njega: { $reason }
keys-copy-certificate = Kopiraj certifikat za { $name }
keys-copy-public = Kopiraj javni ključ { $name }
keys-copy-certificate-hint = Kopiraj certifikat (PEM)
keys-copy-public-hint = Kopiraj javni ključ za dijeljenje
keys-backup-hint = Prikaži privatni ključ radi sigurnosne kopije
keys-backup = Sigurnosna kopija…
keys-delete-name = Izbriši { $name }
keys-ready = Ključ { $name } je spreman
keys-ready-signing = Odaberite ga pod „Potpiši pomoću“.
keys-ready-share = Podijelite njegov javni ključ kako bi drugi mogli šifrirati za vas.
keys-make = Izradi ključ
keys-name-placeholder = Naziv, primjerice Posao
keys-what-for = Čemu služi
keys-make-button = Izradi
keys-add = Dodaj ključ ili certifikat
filter-keys-certificates = Ključevi i certifikati
keys-one-of-yours = { $name } jedan je od vaših ključeva
keys-add-hint = Javni ključ (age1…, age1pq1…, bzsig1…) ili nečiji certifikat (.cer, .crt, .der, .pem) postaje kontakt; privatni ključ postaje vaš.
keys-whose = Čiji je
keys-paste-instead = Umjesto toga zalijepi
keys-key = Ključ
keys-paste-placeholder = Ovdje zalijepite ključ ili certifikat
keys-from-file = Iz datoteke…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Može šifrirati i potpisivati
certificate-can-encrypt = Može šifrirati
certificate-can-sign = Može potpisivati
certificate-cant = Ne može se koristiti
certificate-key-software = njegov je privatni ključ ovdje
certificate-key-smart-card = njegov je privatni ključ na pametnoj kartici
certificate-key-tpm = njegov je privatni ključ u TPM-u
certificate-key-file = njegov je privatni ključ u datoteci
certificate-no-key = ovdje nema privatnog ključa
certificate-untrusted = sustav mu ne vjeruje
certificate-expired = istekao
certificates-list-failed = Nije moguće popisati certifikate: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Nijedan certifikat u spremištima Osobno i Drugi korisnici ne može šifrirati ni potpisivati.
certificates-none-macos = Nijedan certifikat u vašem privjesku ključeva ne može šifrirati ni potpisivati.
certificates-none-other = Na Linuxu certifikati dolaze iz datoteka: odaberite jedan pod „Osobe i ključevi“.
certificates-title = Certifikati
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Izdavač: { $issuer }, { $algorithm }, vrijedi do { $date }
certificate-line-store = Izdavač: { $issuer }, { $algorithm }, vrijedi do { $date }, u spremištu { $store }
certificate-store-other-people = Drugi korisnici
certificate-store-personal = Osobno
certificate-cant-encrypt = Ne može šifrirati: { $reason }
keys-yours = Vaši ključevi
# { $sealed } says where the private keys are kept.
keys-yours-description = Ključevi za koje se arhive mogu šifrirati i ključevi koji ih potpisuju. { $sealed }
keys-list-failed = Nije moguće popisati vaše ključeve: { $error }
keys-none = Još nema ključeva.
keys-contacts = Kontakti
keys-contacts-description = Javni ključevi i certifikati drugih osoba, po imenu, za šifriranje za njih i prepoznavanje njihovih potpisa.
keys-no-contacts = Još nema kontakata.
certificates-description = Certifikati u sustavu koji mogu šifrirati ili potpisivati arhive.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = put izlazi van pomoću ..
skip-reason-outside-dest = vodi izvan odredišta
skip-reason-links-disabled = veze su isključene
skip-reason-link-outside = veza vodi izvan odredišta
skip-reason-link-target-missing = cilj veze ne postoji
skip-reason-invalid-path = nevaljan put
skip-reason-unsupported = nije podržano
skip-reason-unreadable = nečitljivo
skip-reason-exists = već postoji
skip-reason-not-newer = postojeća nije starija
skip-reason-blocked = blokirano
skip-reason-link-failed = stvaranje veze nije uspjelo
