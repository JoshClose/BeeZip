# BeeZip's app, in Hungarian (hu).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (hu): the words this translation uses throughout.
# archive → archívum
# entry → bejegyzés (a file, folder or link in an archive)
# item (a file or folder, as Explorer counts them) → elem
# file → fájl
# folder → mappa
# link → hivatkozás (symbolic link → szimbolikus hivatkozás; hard link → rögzített hivatkozás)
# extract → kibont (kibontás, as Explorer's "Összes kibontása")
# compress → tömörít (tömörítés); packed (size) → tömörítve
# decompress → kitömörít (kitömörítés)
# add → hozzáad (hozzáadás)
# open → megnyit (megnyitás)
# test → tesztel (tesztelés)
# check → ellenőriz (ellenőrzés)
# convert → konvertál (konvertálás)
# repair → javít (the command: Javítás)
# mend → kijavít ("legfeljebb 128 sérült hely javítható ki"); mended → kijavított
# rebuild (damaged parts) → helyreállít
# recovery data → helyreállítási adatok (plural)
# recovery key → helyreállítási kulcs (as BitLocker's)
# password → jelszó
# key → kulcs
# public key → nyilvános kulcs
# private key → titkos kulcs (as Windows' certificate dialogs say)
# signing key → aláírókulcs
# contact → kapcsolattartó (contacts → kapcsolattartók); "Névjegy" is About, as in Windows' apps
# certificate → tanúsítvány
# certificate's subject → tulajdonos (as Windows' certificate dialog names the field)
# fingerprint → ujjlenyomat
# issued by → kiállító
# signature / sign → aláírás / aláír
# signer → aláíró
# encrypt / encrypted → titkosít / titkosított
# unlock → felold (button: Feloldás)
# way in → feloldási mód (ways in → feloldási módok)
# post-quantum / classic → kvantumbiztos / klasszikus
# overwrite → felülír; replace → lecserél (button: Csere)
# skip → kihagy (button: Kihagyás)
# keep (a file, both files) → megtart ("Mindkettő megtartása")
# job → feladat (job window → feladatablak; jobs panel → Feladatok)
# version → verzió ("3. verzió", "a(z) 3. verzióra")
# compact → zsugorít (zsugorítás), apart from compress (tömörít)
# cut short (an edit) → megszakad
# cut back (to a version) → visszaállít ("a(z) 3. verzióra")
# in place → helyben
# damaged / damage → sérült / sérülés
# settings → beállítások (Windows' Settings app → Gépház)
# preview → előnézet
# preview pane → betekintő ablaktábla (as Explorer's View menu names it)
# right-click menu → helyi menü
# Explorer → Fájlkezelő
# open as a folder → megnyitás mappaként
# put in archive → archívumba helyezés
# mark of the web → letöltési jelölés (Mark of the Web)
# volume (of a split archive) → kötet; split archive → darabolt archívum
# compression level → tömörítési szint, szint
# solid → tömör
# thread → szál
# tab → lap
# benchmark → teljesítménymérés
# update (an archive, BeeZip) → frissít (frissítés)
# This PC → Ez a gép (a way in: az „Ez a gép” feloldási mód)
# security key → biztonsági kulcs
# PIN → PIN-kód
# Projected File System → Windows Projected File System (as Windows Features lists it)
# AI → MI
# sizes → bájt, KB, MB, GB, TB, PB, as Hungarian Explorer shows them; seconds → mp, minutes → perc, hours → ó
# Ctrl, Del, Backspace → Ctrl, Del, Backspace (as Hungarian keyboards label them)
# Address: formal, as Windows 11 in Hungarian ("Válassza ki", "Húzza ide", "az Ön fájljai");
# buttons and commands as verbal nouns ("Megnyitás", "Kibontás"). Quotation marks: „…”.
# A suffix never follows a `{ $name }` or a number: the value is named by its kind, which takes
# the suffix ("a(z) { $name } archívumba"), or follows a colon ("Hozzáadás ehhez: { $name }").
# Numbers take the singular: "3 fájl".

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = A BeeZip nem találja.
error-UnsupportedFormat = A BeeZip nem tudja megnyitni ezt a fájltípust.
error-UnsupportedOperation = A BeeZip ezt nem tudja elvégezni ezzel az archívummal.
error-PasswordRequired = Jelszó szükséges hozzá.
error-WrongPassword = A jelszó helytelen.
error-Corrupt = Az archívum sérült.
error-OutsideSandbox = Ez kívül esik azokon a mappákon, amelyekbe a BeeZip itt írhat.
error-KeyRequired = Titkosított, és itt semmi sem tudja megnyitni.
error-SignatureRequired = Nem az az aláíró írta alá, akinek kellene.
error-Conflict = Ott már van valami.
error-LimitExceeded = Túllépi a BeeZip egyik korlátját.
error-Cancelled = Megszakítva.
error-BackendUnavailable = Nem érhető el valami, amire a BeeZipnek ehhez szüksége van.
error-Io = Nem sikerült egy fájl olvasása vagy írása.
error-Unsafe = Néhány bejegyzés kimaradt: nem lett volna biztonságos kibontani őket.
error-InvalidArgs = A BeeZipet olyasmire kérték, amit nem tud elvégezni.
error-Internal = Hiba történt a BeeZipben.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } sérült bejegyzés ({ $what })
   *[other] { $count } sérült bejegyzés ({ $what })
}
error-already-exists = `{ $path }` már létezik
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } nem biztonságos bejegyzés kimaradt
   *[other] { $count } nem biztonságos bejegyzés kimaradt
}; { $files ->
    [one] { $files } fájl kibontva ide: { $dest }
   *[other] { $files } fájl kibontva ide: { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` kibontása kimaradt: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Az archívumban helyreállítási adatok vannak, amelyek kijavíthatják: { $command }
error-recovery-mends = { $error }. { $places ->
    [one] { $places } helyen sérült
   *[other] { $places } helyen sérült
} ({ $size }), és a helyreállítási adatok ki tudják javítani: { $command }
error-recovery-mends-itself = { $error }. Maguk a helyreállítási adatok sérültek, { $places ->
    [one] { $places } helyen
   *[other] { $places } helyen
}, és a helyreállítási adatok ki tudják javítani: { $command }
error-recovery-too-much = { $error }. { $places ->
    [one] { $places } helyen sérült
   *[other] { $places } helyen sérült
} ({ $size }), ez pedig több, mint amennyit a helyreállítási adatok kijavítanak (legfeljebb { $most } hely, vagy egybefüggően { $run }), ezért nem tudják kijavítani
error-recovery-too-much-itself = { $error }. Maguk a helyreállítási adatok sérültek, { $places ->
    [one] { $places } helyen
   *[other] { $places } helyen
}, ez pedig több, mint amennyit a helyreállítási adatok kijavítanak (legfeljebb { $most } hely, vagy egybefüggően { $run }), ezért nem tudják kijavítani
error-recovery-no-damage = { $error }. A helyreállítási adatok nem találnak sérülést abban, amit lefednek, ezért ezt nem tudják kijavítani

## The welcome screen, shown with no archive open.

welcome-drop-here = Húzza ide a fájlokat
welcome-drop-to-open = Engedje el a megnyitáshoz
welcome-intro = Húzzon ide egy archívumot, hogy böngésszen benne, vagy fájlokat és mappákat, hogy új archívumba csomagolja őket. A BeeZip olvassa a zip, 7z, RAR és tar archívumokat és a tömörített fájlokat, a darabolt archívumokat is.
welcome-open = Archívum megnyitása…
welcome-open-as-folder = Megnyitás mappaként…
welcome-open-as-folder-title = Archívum megjelenítése mappaként, amelyet bármely program használhat
welcome-new = Új archívum…
welcome-settings = Beállítások
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = A Ctrl+K minden parancsot felsorol.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = A BeeZip nyissa meg az archívumokat?
default-app-choose = A BeeZip kiválasztása…
default-app-not-now = Most nem
default-app-close = Bezárás
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = A Windowsban minden használt típushoz kiválaszthatja a BeeZipet, a Gépház BeeZip-oldalán.
default-app-windows-settings = A Windowsban minden használt típushoz kiválaszthatja a BeeZipet itt: Gépház → Alkalmazások → Alapértelmezett alkalmazások.
default-app-other = A BeeZip lesz a zip, a 7z, a tar és a többi általa olvasott archívum alkalmazása.
default-app-macos = A BeeZip lesz a zip, a 7z, a tar és a többi általa olvasott archívum alkalmazása. Lehet, hogy a macOS megerősítést kér.
default-app-choosing = A BeeZip kiválasztása
default-app-another = Egy másik alkalmazás

opening-title = Archívumok megnyitása
opening-description = { $platform ->
    [windows] Az alkalmazás, amellyel a Fájlkezelő az egyes archívumtípusokat megnyitja.
    [macos] Az alkalmazás, amellyel a Finder az egyes archívumtípusokat megnyitja.
   *[other] Az alkalmazás, amellyel a fájlkezelője az egyes archívumtípusokat megnyitja.
}
opening-now = Jelenleg
opening-checking = Ellenőrzés…
opening-check-failed = Nem sikerült ellenőrizni: { $error }
opening-unknown = A rendszer nem árulja el, melyik alkalmazás nyitja meg az egyes típusokat.
opening-windows-asks = A Windows rákérdez
opening-no-app = Nincs alkalmazás
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip a Microsoft Store-ból
opening-copy-in = BeeZip itt: { $folder }
opening-another-copy = A BeeZip egy másik példánya
opening-no-types = Még nincsenek típusok
opening-not-installed = A BeeZip ezen példánya nincs telepítve, ezért nem módosítja a fájltípusokat.
opening-default-apps = Alapértelmezett alkalmazások
opening-default-apps-title = A BeeZip oldala a Windows Gépházában, ahol az egyes típusokhoz kiválaszthatja
opening-with-beezip = Archívumok megnyitása a BeeZippel

## Settings. A `$platform` is windows, macos or linux.

settings-title = Beállítások
settings-description = A BeeZip a módosításokat azonnal menti.
settings-created-later = (akkor jön létre, amikor módosít egy beállítást)
settings-open-config = A config.toml megnyitása
settings-opening-config = A config.toml megnyitása
settings-show-in-folder = Megjelenítés a mappában
settings-showing-config = A config.toml megjelenítése
settings-done = Kész
settings-load-failed = Nem sikerült beolvasni a beállításokat: { $error }
settings-config-broken = A config.toml nem használható, ezért a BeeZip az alapértelmezéseket használja, amíg a fájlt ki nem javítják. Ha itt módosít egy beállítást, az kijavítja a fájlt, amennyiben az még érvényes TOML.
settings-paths-none = Nincs

settings-appearance = Megjelenés
settings-theme = Téma
settings-theme-hint = { $platform ->
    [macos] A „Rendszer” a macOS világos vagy sötét módját követi.
    [linux] A „Rendszer” a rendszer világos vagy sötét módját követi.
   *[windows] A „Rendszer” a Windows világos vagy sötét módját követi.
}
theme-system = Rendszer
theme-light = Világos
theme-dark = Sötét

settings-language = Nyelv
settings-language-system = { $platform ->
    [macos] Ugyanaz, mint a macOS-ben ({ $name })
    [linux] Ugyanaz, mint a rendszerben ({ $name })
   *[windows] Ugyanaz, mint a Windowsban ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Az alkalmazás, a feladatablakai, a Fájlkezelő menüje és a betekintő ablaktábla. A parancssor angol marad.
   *[other] Az alkalmazás. A parancssor angol marad.
}
# Shown under the Language setting in every language but English.
settings-language-ai = A fordítást Claude (MI) készítette.
settings-language-correct = Javítási javaslat küldése
settings-language-pseudo = Álnyelv, teszteléshez

settings-extracting = Kibontás
settings-extract-overwrite = Ha már van ott egy fájl
overwrite-ask = Rákérdezés
overwrite-always = Csere
overwrite-newer = Csere, ha az archívumban lévő példány újabb
overwrite-rename = Mindkettő megtartása, az új átnevezésével
overwrite-never = A meglévő fájl megtartása
settings-links = Hivatkozások
settings-links-hint = Ha ki van kapcsolva, az archívum szimbolikus és rögzített hivatkozásai kimaradnak.
settings-links-check = Az archívumban lévő hivatkozások létrehozása
settings-motw = Letöltési jelölés
settings-motw-hint = { $platform ->
    [macos] A macOS az internetről letöltöttként megjelölt alkalmazásokat az első megnyitásuk előtt ellenőrzi.
   *[other] A Windows figyelmeztet, mielőtt megnyitná az internetről letöltöttként megjelölt fájlokat.
}
settings-motw-all = { $platform ->
    [macos] A jelölés megtartása a kibontott fájlokon, ahogy az Archiváló segédprogram is teszi
   *[other] A jelölés megtartása a kibontott fájlokon, ahogy a Fájlkezelő is teszi
}
settings-motw-none = Ne kerüljön rájuk
settings-names = Névkódolás
settings-names-hint = Az archívumban bájtokként tárolt nevekhez: az UTF-8 jelző nélküli zip és a tar archívumokhoz. Minden lap választhat sajátot.
settings-threads = Szálak
settings-extract-threads-hint = A zip és az xz formátumhoz. 0: magonként egy szál; 1: egy szál.

settings-editing = Szerkesztés
settings-editing-description = Fájlok hozzáadása egy archívumhoz, a hozzáadási párbeszédpanelről vagy a beezip add paranccsal.
settings-edit-overwrite = Ha már van ott egy bejegyzés

settings-creating = Létrehozás
settings-create-threads-hint = 0: magonként egy szál.
settings-recovery = Helyreállítási adatok
settings-recovery-hint = Az új .bhive archívumokhoz, az Új archívum és a parancssor esetén: lehetővé teszi, hogy a Javítás bájtra pontosan helyreállítsa a sérült részeket.
settings-codec = Egyfájlos kodek
settings-codec-hint = Ezt használja a beezip compress, ha nincs megadva kodek.

settings-levels = Tömörítési szintek
settings-levels-description = { $platform ->
    [windows] Az a szint, amelyen a BeeZip tömörít, ha Ön nem választ, például a Fájlkezelő menüjéből vagy a parancssorból. Az Új archívum és a Fájlok hozzáadása is ezzel indul. Az alacsonyabb gyorsabb, a magasabb kisebb fájlokat készít. Amíg nem mozdít meg egy csúszkát, minden formátum a saját alapértelmezését használja.
   *[other] Az a szint, amelyen a BeeZip tömörít, ha Ön nem választ, például a parancssorból. Az Új archívum és a Fájlok hozzáadása is ezzel indul. Az alacsonyabb gyorsabb, a magasabb kisebb fájlokat készít. Amíg nem mozdít meg egy csúszkát, minden formátum a saját alapértelmezését használja.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Ezekre érvényes: { $what }.
settings-levels-and = { $first }, valamint { $second }
settings-levels-files = { $list } fájlok
settings-levels-streams = { $name } adatfolyamok
settings-levels-archives = { $list } archívumok
settings-levels-default-of = A(z) { $name } alapértelmezett szintje: { $level }.
level-default = { $level } (alapértelmezett)
level-reset = { $name } visszaállítása az alapértelmezettre
level-reset-all-title = Vissza az alapértelmezésekhez
level-reset-title = Vissza az alapértelmezetthez: { $level }

settings-limits = Korlátok
settings-limits-description = Ezek állítják meg a zip-bombákat és az elszabadult archívumokat. Üresen hagyva a korlát visszaáll az alapértelmezettre.
settings-expansion = Méretnövekedés
settings-expansion-hint = Legfeljebb mennyire nőhet egy archívum: a kibontott méret és a tömörített méret aránya.
settings-entries = Bejegyzések
settings-entries-hint = Legfeljebb ennyi bejegyzést tartalmazhat egy archívum.
settings-memory = Dekódermemória
settings-memory-hint = MB-ban, dekóderenként.
settings-total = Teljes méret
settings-total-hint = Legfeljebb ennyit bonthat ki egy feladat, bájtban.
settings-unlimited = Korlátlan

settings-job-windows = Feladatablakok
settings-job-windows-description = A Fájlkezelő menüje minden kattintásra megnyit egyet: Kibontás ide, Archívum tesztelése, Hozzáadás ehhez…
settings-when-done = Ha elkészült
settings-close-when-done = Az ablak bezárása sikeres befejezés után, ha semmi sem maradt ki, és semmit sem kellett átnevezni

settings-store = Microsoft Store
settings-store-description = A BeeZip ezen példányát a Microsoft Store tartja naprakészen.
settings-store-local-cache = Ezek a beállítások a Store-csomag saját mappájában vannak, amelyet a Windows a BeeZip eltávolításakor töröl.
settings-updates = Frissítések
settings-updates-description = A BeeZip a GitHubon keresi a legújabb kiadását. A frissítés csak akkor töltődik le és települ, ha Ön rákattint.
settings-look-for-updates = Frissítések keresése
settings-updates-check = A BeeZip indításakor, legfeljebb naponta egyszer

settings-mcp = MCP-kiszolgáló
settings-mcp-description = A beezip mcp parancshoz, amelyet MI-asszisztensek használnak. A --root és a --read-only kapcsolója felülírja ezeket.
settings-mcp-roots = Ezekbe írhat
settings-mcp-roots-hint = Soronként egy mappa. Ha nincs megadva, az asszisztensek olvashatják az archívumokat, de semmit sem írhatnak.
settings-read-only = Csak olvasás
settings-read-only-check = Csak az írást nem végző parancsok felkínálása

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Fájlkezelő-menü
explorer-description = A BeeZip elemei a Fájlkezelő helyi menüjében, valamint a BeeZip betekintő ablaktáblája, az Ön Windows-fiókjában.
explorer-menu = Menü
explorer-checking = Ellenőrzés…
explorer-only-windows = A Fájlkezelő menüje csak Windowson érhető el.
explorer-check-failed = Nem sikerült ellenőrizni a menüt: { $error }
explorer-installed-top = Telepítve: elemek a legfelső szinten
explorer-installed-submenu = Telepítve: „BeeZip” almenü
explorer-installed-modern-dev = Telepítve: a Windows 11 menüje, fejlesztői csomagként
explorer-installed-modern = Telepítve: a Windows 11 menüje
explorer-from-store = A Microsoft Store-csomag biztosítja
explorer-not-installed = Nincs telepítve
explorer-other-store = A Microsoft Store-ból származó BeeZip is telepítve van, ezért a Fájlkezelő két BeeZip-menüt jelenít meg. Távolítsa el az egyiket.
explorer-other-installer = A telepítőből vagy hordozható példányból származó BeeZipnek is van menüje, ezért a Fájlkezelő két BeeZip-menüt jelenít meg. Távolítsa el az egyiket, vagy távolítsa el a menüjét a beállításaiban.
explorer-install-question = Hozzáadja a BeeZipet a Fájlkezelő helyi menüjéhez?
explorer-install = Telepítés
explorer-repair-question = Újra regisztrálja a BeeZip Fájlkezelő-menüjét? Ez kijavítja a működését vesztett menüt.
explorer-repair = Javítás
explorer-remove-question = Eltávolítja a BeeZipet a Fájlkezelő helyi menüjéből? Ezek a beállítások megmaradnak arra az esetre, ha újra telepíti.
explorer-remove = Eltávolítás
explorer-cancel = Mégse
explorer-layout = Elrendezés
explorer-layout-modern-hint = A Windows 11 saját menüje mindig almenüt jelenít meg.
explorer-layout-hint = Ha ki van kapcsolva, minden elem a menü legfelső szintjén jelenik meg.
explorer-layout-check = Az elemek megjelenítése „BeeZip” almenüben
explorer-items = Elemek
explorer-items-hint = Az archívumelemek csak archívumoknál jelennek meg.
explorer-preview = Betekintő ablaktábla
explorer-preview-store-hint = A Fájlkezelő betekintő ablaktáblája (Alt+P) felsorolja a kijelölt archívum tartalmát. A Microsoft Store-csomagban mindig van előnézet, így ha ez ki van kapcsolva, az ablaktábla azt jelzi, hogy az előnézetek ki vannak kapcsolva.
explorer-preview-hint = A Fájlkezelő betekintő ablaktáblája (Alt+P) felsorolja a kijelölt archívum tartalmát, akkor is, ha az adott típust egy másik alkalmazás nyitja meg.
explorer-preview-check = Az archívumok tartalmának megjelenítése a betekintő ablaktáblában
explorer-preview-skipped = { $count ->
    [one] { $types }: az előnézetet továbbra is egy másik alkalmazás adja.
   *[other] { $types }: az előnézetet továbbra is egy másik alkalmazás adja.
}
menu-item-open = Megnyitás a BeeZippel
menu-item-open-folder = Megnyitás mappaként
menu-item-extract-here = Kibontás ide
menu-item-extract-folder = Kibontás ide: „a\”
menu-item-extract-to = Kibontás…
menu-item-test = Archívum tesztelése
menu-item-close-folder = Bezárás (megnyitott mappán)
menu-item-add-zip = Hozzáadás ehhez: „a.zip”
menu-item-add-bhive = Hozzáadás ehhez: „a.bhive”
menu-item-add-7z = Hozzáadás ehhez: „a.7z”
menu-item-add-tar-zst = Hozzáadás ehhez: „a.tar.zst”
menu-item-compress-to = Tömörítés…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Az archívum jelszavas megnyitásához { $need } GB memória kell, ami több, mint a számítógép összesen { $total } GB memóriájának a fele. Amíg be nem fejeződik, más programok lelassulhatnak.
memory-question-ask = Engedélyezi ennyi memória használatát?
memory-use = Engedélyezés
memory-dont = Megnyitás elvetése
update-store = A BeeZip ezen példányát a Microsoft Store tartja naprakészen.
update-not-built = A BeeZip ezen buildje nem keres frissítéseket.
update-off = A frissítések keresése ki van kapcsolva a beállításokban.
update-portable = A BeeZip hordozható példánya nem telepít frissítéseket: töltse le az új verziót a lapok alatti sávról.
update-none = Nincs telepíthető frissítés: előbb keressen frissítéseket.
# { $error } is the updater's own message, in English.
update-download-failed = Nem sikerült letölteni a frissítést ({ $version }): { $error }
update-install-failed = Nem sikerült telepíteni a frissítést ({ $version }): { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } bájt
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } mp
duration-minutes = { $m } perc
duration-hours = { $h } ó { $m } perc

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Téma: { $theme }
# Beside the theme in use now.
palette-current = jelenlegi

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatikus: UTF-8, egyébként a Windows kódlapja
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, nyugat-európai (850)
encoding-cp852 = DOS, közép-európai (852)
encoding-cp866 = DOS, cirill (866)
encoding-cp932 = Japán, Shift-JIS (932)
encoding-euc-jp = Japán, EUC-JP
encoding-cp936 = Egyszerűsített kínai, GBK (936)
encoding-gb18030 = Egyszerűsített kínai, GB18030
encoding-cp950 = Hagyományos kínai, Big5 (950)
encoding-cp949 = Koreai (949)
encoding-cp874 = Thai (874)
encoding-cp1250 = Windows, közép-európai (1250)
encoding-cp1251 = Windows, cirill (1251)
encoding-cp1252 = Windows, nyugat-európai (1252)
encoding-cp1253 = Windows, görög (1253)
encoding-cp1254 = Windows, török (1254)
encoding-cp1255 = Windows, héber (1255)
encoding-cp1256 = Windows, arab (1256)
encoding-cp1257 = Windows, balti (1257)
encoding-cp1258 = Windows, vietnami (1258)
encoding-koi8-r = Cirill, KOI8-R
encoding-koi8-u = Cirill, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cirill (ISO 8859-5)
encoding-iso-8859-7 = Görög (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } nem olvasható: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } feladat fut. Megszakítja, és kilép?
   *[other] { $count } feladat fut. Megszakítja őket, és kilép?
}
close-guard-close-question = { $count ->
    [one] { $count } feladat fut. Megszakítja, és bezárja az ablakot?
   *[other] { $count } feladat fut. Megszakítja őket, és bezárja az ablakot?
}
close-guard-quit = Megszakítás és kilépés
close-guard-close = Megszakítás és bezárás
close-guard-keep-working = Munka folytatása

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = { $name } beolvasása
job-adding = { $name } hozzáadása
job-deleting = { $name } törlése
job-exporting = { $name } exportálása
job-making = { $name } létrehozása

## Buttons many dialogs share.

dialog-done = Kész
dialog-cancel = Mégse
dialog-close = Bezárás
dialog-browse = Tallózás…
dialog-dismiss = Elvetés

## A tab's name encoding.

encoding-as-settings = A beállítások szerint
encoding-hint = Az archívumban bájtokként tárolt nevekhez: az UTF-8 jelző nélküli zip és a tar archívumokhoz. Válasszon másikat, ha a nevek hibásan jelennek meg.
encoding-title = { $name } névkódolása
encoding-read-as = A nevek olvasása ezzel a kódolással

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Ki
recovery-amount-suggested = { $amount } (javasolt)
# { $run } is a size: "31.2 MiB".
recovery-mends = legfeljebb { $places ->
    [one] { $places } sérült hely
   *[other] { $places } sérült hely
} javítható ki, vagy egybefüggően { $run }
recovery-mends-each-part = a(z) { $parts } rész mindegyikében legfeljebb { $places ->
    [one] { $places } sérült hely
   *[other] { $places } sérült hely
} javítható ki, vagy egybefüggően { $run }
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = A helyreállítási adatok nem terjednek ki az utolsó szerkesztésre: { $size } adatot egy helyreállítási adatokat nem ismerő BeeZip-verzió írt.
recovery-no-damage = Nincs sérülés abban, amit a helyreállítási adatok lefednek.
recovery-damaged-own = Sérülés { $count ->
    [one] { $count } helyen
   *[other] { $count } helyen
} magukban a helyreállítási adatokban
recovery-damaged = Sérülés { $count ->
    [one] { $count } helyen
   *[other] { $count } helyen
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; a helyreállítási adatok ki tudják javítani.
recovery-damage-too-much = { $where }: több, mint amennyit a helyreállítási adatok kijavítanak (legfeljebb { $places ->
    [one] { $places } hely
   *[other] { $places } hely
}, vagy egybefüggően { $run }).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blokk a saját helyreállítási adataiból
   *[other] { $count } blokk a saját helyreállítási adataiból
}
repair-places = { $count ->
    [one] { $count } sérült hely
   *[other] { $count } sérült hely
} ({ $size })
repair-places-and-own = { $places } és { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } kijavítva helyben; helyreállítva: { $rebuilt }
repair-mended-into = { $name } kijavítva ide: { $out }; helyreállítva: { $rebuilt }
repair-couldnt-mend = Nem sikerült kijavítani: { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } rész, amelyben több a sérülés, mint amennyit a helyreállítási adatai kijavítanak, változatlan maradt
   *[other] { $count } rész, amelyben több a sérülés, mint amennyit a helyreállítási adatai kijavítanak, változatlan maradt
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } visszaállítva a(z) { $version }. verzióra; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } visszaállítva a(z) { $version }. verzióra; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } nem igényelt javítást: a helyreállítási adatai nem találnak sérülést
repair-not-needed = { $name } nem igényelt javítást

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Jelszó
slot-recovery-key = Helyreállítási kulcs
slot-public-key = Nyilvános kulcs
slot-post-quantum-key = Kvantumbiztos nyilvános kulcs
slot-rsa-certificate = RSA-tanúsítvány
slot-ec-p256 = EC-tanúsítvány vagy Ez a gép (P-256)
slot-ec-p384 = EC-tanúsítvány (P-384)
slot-security-key = Biztonsági kulcs vagy Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Ez a gép
way-security-key = Biztonsági kulcs
way-ec-p256 = EC-tanúsítvány (P-256)

recipient-empty = Illesszen be egy nyilvános kulcsot, vagy írja be egy kapcsolattartó nevét.
recipient-private-key = Ez egy titkos kulcs: akinél megvan, megnyithat mindent, amit az megnyit. Illessze be helyette a nyilvános kulcsot (age1…).
recipient-signing-key = Ez egy aláírókulcs (bzsig1…): aláírásokat ellenőriz, és archívumot nem lehet számára titkosítani.
recipient-unknown = Nem nyilvános kulcs (age1… vagy age1pq1…), és nem is egy kapcsolattartó neve.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (az Öné)

protection-only-here-this-pc = Az „Ez a gép” feloldási mód csak ezen a számítógépen nyitja meg. Adjon hozzá jelszót, helyreállítási kulcsot, biztonsági kulcsot vagy valaki kulcsát is, hogy máshol is meg lehessen nyitni.
protection-only-here-hello = A Windows Hello csak ezen a számítógépen nyitja meg. Adjon hozzá jelszót, helyreállítási kulcsot, biztonsági kulcsot vagy valaki kulcsát is, hogy máshol is meg lehessen nyitni.
protection-only-here-both = Az „Ez a gép” és a Windows Hello csak ezen a számítógépen nyitja meg. Adjon hozzá jelszót, helyreállítási kulcsot, biztonsági kulcsot vagy valaki kulcsát is, hogy máshol is meg lehessen nyitni.
protection-others-could-forge = Aki ezt meg tudja nyitni, olyan archívumot is készíthetne, amelyet az Ön jelszava megnyit.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Ellenáll a kvantumszámítógépeknek: minden feloldási mód kvantumbiztos.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Nem áll ellen a kvantumszámítógépeknek: { $names } klasszikus kulcsot használ.
   *[other] Nem áll ellen a kvantumszámítógépeknek: { $names } klasszikus kulcsokat használnak.
}

recovery-key-length = A helyreállítási kulcs 48 számjegyből áll; ez { $count } számjegyből.
# { $digits } is the group as typed: "123456".
recovery-key-typo = A(z) { $group }. csoportban ({ $digits }) elírás van.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Körülbelül { $bits } bit: nagyon gyenge, pillanatok alatt kitalálható.
strength-weak = Körülbelül { $bits } bit: gyenge. Négy vagy több véletlenszerű szó biztonságosabb.
strength-good = Körülbelül { $bits } bit: jó.
strength-strong = Körülbelül { $bits } bit: erős.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = A Windows Projected File System szolgáltatás ellenőrzése
folders-turning-on-projfs = A Windows Projected File System szolgáltatás bekapcsolása
folders-extracting-into = { $name } kibontása mappába
folders-opening-as = { $name } megnyitása mappaként
folders-opening = { $name } megnyitása
folders-closing = { $name } bezárása
folders-pick-title = Megnyitás mappaként
folders-left-out-links = { $count ->
    [one] { $count } hivatkozás
   *[other] { $count } hivatkozás
}
folders-left-out-names = { $count ->
    [one] { $count } olyan név, amelyet a Windows nem tud kezelni
   *[other] { $count } olyan név, amelyet a Windows nem tud kezelni
}
folders-left-out-unsafe = { $count ->
    [one] { $count } nem biztonságos elérési út
   *[other] { $count } nem biztonságos elérési út
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Nem jelenik meg: { $list }
   *[other] Nem jelenik meg: { $list }
}
folders-open-already = Már meg volt nyitva itt: { $path }
folders-opened-copy = Egy másolat, kibontva ide: { $path }; a Bezárás eltávolítja
folders-opened-in = Itt: { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } másolatként van megnyitva
folders-open-as-folder = { $name } mappaként van megnyitva
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Az Ön által hozzáadott fájl
        [changed] Az Ön által módosított fájl
       *[both] Az Ön által hozzáadott vagy módosított fájl
    }
   *[other] { $whose ->
        [added] Az Ön által hozzáadott { $count } fájl
        [changed] Az Ön által módosított { $count } fájl
       *[both] Az Ön által hozzáadott vagy módosított { $count } fájl
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } bekerült ebbe az archívumba: { $archive }
folders-added-moved = { $subject } átkerült ebbe a mappába: { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } nem a(z) { $archive } archívumba került, hanem ebbe a mappába: { $folder }. Oka: { $why }
folders-added-deleted = { $subject } törlődött
folders-closed = { $name } bezárva
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } bezárva. { $line }
folders-closed-unchanged = { $name } bezárva, de az archívum nem változott
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Ebben a mappában { $count } Ön által hozzáadott fájl van. A bezárás eltávolítja a mappát.
        [changed] Ebben a mappában { $count } Ön által módosított fájl van. A bezárás eltávolítja a mappát.
       *[both] Ebben a mappában { $count } Ön által hozzáadott vagy módosított fájl van. A bezárás eltávolítja a mappát.
    }
   *[other] { $whose ->
        [added] Ebben a mappában { $count } Ön által hozzáadott fájl van. A bezárás eltávolítja a mappát.
        [changed] Ebben a mappában { $count } Ön által módosított fájl van. A bezárás eltávolítja a mappát.
       *[both] Ebben a mappában { $count } Ön által hozzáadott vagy módosított fájl van. A bezárás eltávolítja a mappát.
    }
}
folders-item-changed = { $name } (módosítva)
folders-item-gone = { $name } (eltűnt)
folders-close-title = Mappa bezárása
folders-none-open = Nincs mappaként megnyitott archívum.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } nyitva maradt, amikor a BeeZip vagy a Windows legutóbb leállt, most pedig be van zárva. Az Ön által hozzáadott vagy módosított fájlok itt vannak: { $where }.
folders-cleaned-several = { $count } mappa nyitva maradt, amikor a BeeZip vagy a Windows legutóbb leállt, most pedig mindegyik be van zárva. Az Ön által hozzáadott vagy módosított fájlok itt vannak: { $where }.
folders-cleaned-one = Egy mappa nyitva maradt, amikor a BeeZip vagy a Windows legutóbb leállt, most pedig be van zárva. Az Ön által hozzáadott vagy módosított fájlok itt vannak: { $where }.
folders-kept-title = Az Ön által hozzáadott vagy módosított fájlok megmaradtak

job-extracting = { $name } kibontása
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = { $what } kibontása a(z) { $name } archívumból
job-extracting-items-from = { $count ->
    [one] { $count } elem kibontása a(z) { $name } archívumból
   *[other] { $count } elem kibontása a(z) { $name } archívumból
}
job-measuring = { $name } felmérése

## Dragging files out of an archive into Explorer.

drag-failed = Kihúzás
drag-changed-since-signed = Az aláírása után megváltozott, ezért a fájljai nem húzhatók ki: ha mégis szüksége van rájuk, bontsa ki őket innen.
drag-too-big = Ez { $size }, ami több, mint az egy húzással átvihető { $cap }: a Fájlkezelő nem válaszolna, amíg minden ki nem bontódik. Bontsa ki inkább innen.

## Unlocking an encrypted archive.

unlock-kept = A BeeZip a lap bezárásáig feloldva tartja ezt az archívumot, és soha nem menti, amit beír.

job-opening = { $name } megnyitása
# { $what } is a file in the archive { $name }.
job-updating-in = { $what } frissítése a(z) { $name } archívumban

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip-aláírókulcs (ML-DSA-65 és Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = a BeeZip által nem ismert algoritmus
# Whom a signature is from, inside the lines below.
signer-you = { $name } (Ön)
signer-expired = { $name }, akinek a tanúsítványa lejárt
signer-revoked = { $name }, akinek a tanúsítványát visszavonták
signer-unknown = ismeretlen aláíró
signer-own-key = { $name } (az Ön aláírókulcsa)
signer-certificate = { $subject } (tanúsítvány)
signatures-changed = Az aláírás után megváltozott
signatures-unchecked = { $count ->
    [one] Aláírva, de az aláírást nem sikerült ellenőrizni
   *[other] Aláírva, de az aláírásokat nem sikerült ellenőrizni
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Aláírta: { $signers }
signatures-signed-by-unchecked = Aláírta: { $signers }; további { $count } aláírást nem sikerült ellenőrizni
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Az aláírása is törlődik. A BeeZip ezután felajánlja, hogy újra aláírja az Ön következő kulcsával: { $keys }.
   *[other] Mind a(z) { $count } aláírása is törlődik. A BeeZip ezután felajánlja, hogy újra aláírja az Ön következő kulcsával: { $keys }.
}
signatures-dropped = { $count ->
    [one] Az aláírása is törlődik: csak az aláírója írhatja alá újra.
   *[other] Mind a(z) { $count } aláírása is törlődik: csak az aláírói írhatják alá újra.
}

keys-reading = Az Ön kulcsainak beolvasása
certificates-reading = Az Ön tanúsítványainak beolvasása
certificate-expired-warning = a tanúsítványa lejárt, ami nem akadályozza meg az archívum megnyitását
certificate-untrusted-warning = a rendszer nem bízik meg a tanúsítványában, ami nem akadályozza meg az archívum megnyitását

## Changing an archive.

edit-earlier-version = A korábbi verziók csak olvashatók.
edit-reading = Az archívum beolvasása…
delete-question-one = Törli a(z) { $name } elemet a(z) { $archive } archívumból?
delete-question = { $count ->
    [one] Törli a kijelölt { $count } elemet a(z) { $archive } archívumból?
   *[other] Törli a kijelölt { $count } elemet a(z) { $archive } archívumból?
}
rename-empty = A név nem lehet üres.
rename-separator = A név nem tartalmazhat / vagy \ karaktert.
rename-dots = A név nem lehet { $name }.

## The Open dialog's file types.

filter-archives = Archívumok
filter-all-files = Minden fájl

## The main window.

app-not-archive = { $name } nem archívum
app-not-archive-pack = A BeeZip becsomagolhatja egy új archívumba: húzza az ablakra.
app-open-title = Archívum megnyitása
app-opening = Megnyitás
app-update-title = Frissítés mappából
app-recovery-data-title = Helyreállítási adatok hozzáadása
app-recovery-data-not-now = A(z) { $name } most nem kaphat helyreállítási adatokat.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Helyreállítási adatok csak .bhive archívumban lehetnek; a(z) { $name } formátuma: { $format }.
app-still-reading = A(z) { $name } beolvasása még folyamatban van.
app-protection-title = Ki nyithatja meg
app-protection-earlier = A(z) { $name } egy korábbi verzió: azt, hogy ki nyithatja meg az archívumot, az archívum saját lapján módosíthatja.
app-protection-not-encrypted = A(z) { $name } nem titkosított .bhive: nincsenek módosítható feloldási módjai.
app-sign-title = Aláírás
app-sign-not-now = A(z) { $name } most nem írható alá.
app-sign-only-bhive = Csak .bhive archívum írható alá; a(z) { $name } formátuma: { $format }.
app-drop-cant-edit = A(z) { $name } nem szerkeszthető: engedje el, hogy a fájlokat új archívumba csomagolja
app-drop-add = Engedje el a hozzáadáshoz: { $name }
app-drop-open = Engedjen el egy archívumot a megnyitáshoz, vagy fájlokat a becsomagolásukhoz

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Archívum megnyitása…
palette-open-as-folder = Archívum megnyitása mappaként…
palette-new = Új archívum…
palette-extract = { $name } kibontása…
palette-test = { $name } tesztelése
palette-open-folder = { $name } megnyitása mappaként
palette-add-files = Fájlok hozzáadása ehhez: { $name }…
palette-add-folder = Mappa hozzáadása ehhez: { $name }…
palette-update = { $name } frissítése mappából…
palette-rename = Átnevezés itt: { $name }
palette-delete = A kijelöltek törlése innen: { $name }
palette-convert = { $name } konvertálása…
palette-info = { $name } adatai
palette-encoding = { $name } névkódolása…
palette-protection = Ki nyithatja meg: { $name }…
palette-sign = { $name } aláírása…
palette-recovery-data = Helyreállítási adatok hozzáadása ehhez: { $name }…
palette-repair = { $name } javítása…
palette-close = { $name } bezárása
palette-bench = A kodekek teljesítménymérése…
palette-settings = Beállítások…
palette-about = A BeeZip névjegye

job-testing = { $name } tesztelése

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Fájlok hozzáadása ehhez: { $name }
browser-pick-folder-title = Mappa hozzáadása ehhez: { $name }
browser-test-damaged = { $name } sérült
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Minden bejegyzés továbbra is olvasható.
browser-test-ok = { $name } rendben van
browser-test-checked = { $count ->
    [one] { $count } bejegyzés, { $size } ellenőrizve.
   *[other] { $count } bejegyzés, { $size } ellenőrizve.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Elérési út
browser-up = Egy mappával feljebb
browser-up-title = Egy mappával feljebb (Backspace)
browser-listing-cancelled = A listázás megszakadt.
browser-couldnt-open = Nem sikerült megnyitni: { $name }
browser-list-again = Listázás újra
browser-open-left = A megmaradt rész megnyitása
browser-open-left-hint = Az archívum vége hiányzik. A BeeZip ennek ellenére ki tudja listázni és bontani a meglévő részben lévő fájlokat.
browser-opening = { $name } megnyitása…
browser-extract-title = Kibontás (Ctrl+E)
browser-extract-selected = { $count ->
    [one] { $count } elem kibontása
   *[other] { $count } elem kibontása
}
browser-extract-all = Összes kibontása
browser-test-title = Az archívum épségének tesztelése
browser-test = Tesztelés
browser-open-folder = Megnyitás mappaként
browser-open-folder-title = Megnyitás mappaként: a Fájlkezelő megjeleníti az archívum fájljait, és bármely program megnyithatja őket
browser-info = Archívum adatai
browser-add-files = Fájlok hozzáadása…
browser-add-folder = Mappa hozzáadása…
browser-update = Frissítés mappából…
browser-rename = Átnevezés
browser-rename-title = Átnevezés (F2)
browser-delete = Törlés
browser-delete-title = Törlés (Del)
browser-convert = Konvertálás…
browser-convert-title = Konvertálás más formátumba…
browser-sign = Aláírás…
browser-sign-title = Aláírás vagy aláírások eltávolítása…
browser-resize-tree = A mappafa átméretezése
browser-resize-preview = Az előnézet átméretezése
browser-items = { $count ->
    [one] { $count } elem
   *[other] { $count } elem
}
browser-selected = { $count } kijelölve
browser-version-of = Verzió: { $version } / { $versions }, csak olvasható
browser-version = Verzió: { $version }, csak olvasható
browser-cut-short = Az utolsó szerkesztés megszakadt
browser-missing-volumes = Nincs meg az összes kötet
browser-short-volumes = Nem minden kötet teljes
browser-incomplete = Hiányos: a megmaradt rész látható
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nem szerkeszthető: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, tömörítve { $packed }{ $encrypted ->
    [yes] , titkosított
   *[no] { "" }
}{ $solid ->
    [yes] , tömör
   *[no] { "" }
}

job-listing = { $name } listázása
job-compacting = { $name } zsugorítása
job-repairing = { $name } javítása
job-reading-versions = { $name } verzióinak beolvasása

## An archive's info.

info-reading = Beolvasás…
info-format = Formátum
info-version = Verzió
# After the version: "3 of 5, read-only".
info-read-only = , csak olvasható
info-levels = Szintek
info-entries = Bejegyzések
info-entries-value = { $entries }: { $files ->
    [one] { $files } fájl
   *[other] { $files } fájl
}, { $dirs ->
    [one] { $dirs } mappa
   *[other] { $dirs } mappa
}, { $links ->
    [one] { $links } hivatkozás
   *[other] { $links } hivatkozás
}
info-size = Méret
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, tömörítve { $packed } ({ $ratio })
info-methods = Módszerek
info-encryption = Titkosítás
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nincs
info-encryption-some = Néhány bejegyzés{ $names ->
    [yes] , a nevekkel együtt
   *[no] { "" }
}
info-encryption-all = Minden bejegyzés{ $names ->
    [yes] , a nevekkel együtt
   *[no] { "" }
}
info-solid = Tömör
info-solid-blocks = { $solid ->
    [yes] Igen
   *[no] Nem
} ({ $count ->
    [one] { $count } blokk
   *[other] { $count } blokk
})
info-yes = Igen
info-no = Nem
info-sfx = Önkicsomagoló
info-volumes = Kötetek
info-missing-volumes = Hiányzó kötetek
info-missing-volumes-hint = Azok a fájlok, amelyeknek akár egy bájtja is ezekben van, nem bonthatók ki. A többi igen.
info-short-volumes = Csonka kötetek
info-short-volumes-hint = Azok a fájlok, amelyeknek akár egy bájtja is ezen kötetek vége után van, nem bonthatók ki. A többi igen.
info-locked = Zárolt
info-locked-value = Igen, módosítások ellen
info-recovery-record = Helyreállítási rekord
info-comment = Megjegyzés
info-note = Tudnivaló

## A .bhive's versions, in its info.

versions-of = { $version } / { $versions }
versions-repair-question = Kijavítja a(z) { $name } archívumot?
versions-repair-body = Az egyik szerkesztése megszakadt. A BeeZip visszaállítja a(z) { $version }. verzióra, az utolsó teljesre, amilyen a szerkesztés előtt volt. Amit a szerkesztés kiírt, elvész.
versions-repair-body-size = Az egyik szerkesztése megszakadt. A BeeZip visszaállítja a(z) { $version }. verzióra, az utolsó teljesre, amilyen a szerkesztés előtt volt. Amit a szerkesztés kiírt ({ $size }), elvész.
versions-repair = Javítás
versions-repair-button = Javítás…
versions-cut-short = A(z) { $name } egyik szerkesztése megszakadt.
versions-cut-short-shown = A BeeZip a(z) { $version }. verziót jeleníti meg, az utolsó teljeset. A szerkesztés után maradt { $size } levágható.
versions-cut-short-shown-earlier = A BeeZip a(z) { $version }. verziót jeleníti meg, az utolsó teljeset. A szerkesztés után maradt { $size } levágható. A javításhoz nyissa meg az archívum saját lapját.
versions-title = Verziók
versions-description = Minden szerkesztés hozzáír a fájlhoz, és megtartja az előző verziót, amely csak olvasásra megnyitható, amíg az archívumot nem zsugorítják.
versions-written = Kiírva
versions-signed = Aláírva
versions-open = Megnyitás
versions-current = (jelenlegi)
versions-not-recorded = Nincs rögzítve
versions-shown-here = Itt látható
versions-open-current = A jelenlegi verzió megnyitása
versions-open-version = A(z) { $version }. verzió megnyitása
versions-open-version-title = A(z) { $version }. verzió megnyitása csak olvasásra, egy lapon
versions-earlier-use = A korábbi verziók által foglalt hely:
versions-compact = Zsugorítás…
compact-title = Zsugorítja a(z) { $name } archívumot?
compact-description = A BeeZip újraírja, kihagyva azt, amit csak a korábbi verziói használnak. A meg nem tartott verziók ezután nem nyithatók meg.
compact-description-size = A BeeZip újraírja, kihagyva azt, amit csak a korábbi verziói használnak ({ $size }, ha egyiket sem tartja meg). A meg nem tartott verziók ezután nem nyithatók meg.
compact = Zsugorítás
compact-keep = Megtartandó korábbi verziók
compact-keep-none = Csak a jelenlegi verzió marad meg.
compact-keep-some = { $count ->
    [one] A jelenlegi verzió megmarad, az előtte lévővel együtt.
   *[other] A jelenlegi verzió megmarad, az előtte lévő { $count } verzióval együtt.
}
compact-recovery-own = A sajátja megtartása: { $amount }
compact-recovery-none = Nincs, mint most
compact-recovery-off = Ki: kimarad
compact-recovery-off-hint = A zsugorított archívumban nem lesz.
compact-recovery-own-hint = Egy blokk az egész zsugorított archívumhoz, a saját mértékével.

## The tab strip.

tabs-label = Megnyitott archívumok
tabs-open = Megnyitás
tabs-open-title = Archívum megnyitása (Ctrl+O)
tabs-new = Új archívum
tabs-new-title = Új archívum (Ctrl+N)
tabs-commands = Parancsok
tabs-commands-title = Minden parancs (Ctrl+K)

## The entry list's columns.

column-name = Név
column-size = Méret
column-packed = Tömörítve
column-modified = Módosítva
column-method = Módszer
column-crc = CRC
column-encrypted = Titkosított
column-name-sort = Rendezés név szerint
column-size-sort = Rendezés méret szerint
column-packed-sort = Rendezés tömörített méret szerint
column-modified-sort = Rendezés módosítás szerint
column-method-sort = Rendezés módszer szerint
column-crc-sort = Rendezés CRC szerint
column-encrypted-sort = Rendezés titkosítás szerint
# { $share } is a percentage: "36%".
entries-packed-share = Az eredeti méretéhez képest: { $share }
entries-loading = Betöltés

## The folder tree.

tree-label = Mappák
tree-open = { $name } kinyitása
tree-close = { $name } összecsukása
tree-failed = Nem sikerült listázni ezt a mappát.

job-planning = { $name } tervezése
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = A beállítások szerint: { $value }

## The extract dialog.

extract-title = { $name } kibontása
extract = Kibontás
extract-to-title = A kibontás helye
extract-show-plan = Terv megjelenítése
extract-changed-since-signed = A(z) { $name } az aláírása után megváltozott: lehet, hogy amit kibont, nem az, amit az aláíró készített.
extract-anyway = Kibontás ennek ellenére
extract-destination = Cél
extract-smart = Az archívumról elnevezett mappába, ha egynél több elemet tartalmaz
extract-all-entries = Minden bejegyzés
extract-selected-none = Kijelölt bejegyzések (nincs kijelölve)
extract-selected = Kijelölt bejegyzések ({ $count })
extract-existing = Meglévő fájlok
extract-overwrite-ask = Rákérdezés minden alkalommal
extract-overwrite-always = Csere
extract-overwrite-newer = Csere, ha az archívumban lévő példány újabb
extract-overwrite-rename = Mindkettő megtartása (az új átnevezésével)
extract-overwrite-never = Kihagyás
extract-password-hint = Csak a titkosított bejegyzésekhez.
extract-strip = Mappák levágása
extract-strip-hint = Ennyi vezető mappa elhagyása minden elérési útból.
extract-links = A célon belül maradó szimbolikus hivatkozások létrehozása
extract-plan-empty = Semmi sem lenne kibontva.
extract-plan = { $count ->
    [one] { $count } bejegyzés lenne kiírva:
   *[other] { $count } bejegyzés lenne kiírva:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (kihagyva: { $why })

job-converting = { $name } konvertálása a(z) { $output } fájlba
job-creating = { $name } létrehozása

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Nincs
level-name-fast = Gyors
level-name-balanced = Kiegyensúlyozott
level-name-high = Magas
level-name-max = Maximális
level-note-none = Nincs tömörítés
level-note-fast = zstd 3: a leggyorsabb
level-note-balanced = zstd 6: gyors és kicsi
level-note-high = LZMA2: kisebb, sokkal lassabb
level-note-max = LZMA2: a legkisebb, a leglassabb
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min }: leggyorsabb, { $max }: legkisebb
# { $value } is a level, or a level's name.
create-default = Alapértelmezés: { $value }.
create-default-configured = Alapértelmezés: { $value }, a beállításokból.
create-recovery-hint = Lehetővé teszi, hogy a Javítás bájtra pontosan helyreállítsa az archívum sérült részeit.
create-recovery-hint-off = Lehetővé teszi, hogy a Javítás bájtra pontosan helyreállítsa az archívum sérült részeit. Alapértelmezés: ki.
create-recovery-hint-configured = Lehetővé teszi, hogy a Javítás bájtra pontosan helyreállítsa az archívum sérült részeit. Alapértelmezés: { $amount }, a beállításokból.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } ({ $version }. verzió)
convert-keep-ways = Ugyanazok nyithassák meg
convert-keep-ways-count = { $count ->
    [one] Ugyanazok nyithassák meg: { $count } feloldási mód
   *[other] Ugyanazok nyithassák meg: { $count } feloldási mód
}
create-no-inputs = Adja hozzá a becsomagolandó fájlokat vagy mappákat.
create-no-output = Válassza ki, hová mentse.
convert-drops-encryption-password = A(z) { $name } titkosított: adjon jelszót az új archívumnak, vagy írja ki a bejegyzéseit jelszó nélkül.
convert-drops-encryption-way = A(z) { $name } titkosított: adjon feloldási módot az új archívumnak, vagy írja ki a bejegyzéseit titkosítás nélkül.
convert-drops-encryption-format = A(z) { $name } titkosított, a(z) { $format } formátum viszont nem lehet az: írja ki a bejegyzéseit jelszó nélkül, vagy válasszon másik formátumot.
create-weaker-zip = A zip titkosítása olvashatóan hagyja a neveket, a méreteket és a dátumokat, a jelszavai pedig gyorsan próbálgathatók. A .bhive mindent elrejt, és minden próbálkozást lelassít.
create-weaker-7z = A 7z titkosítása nem veszi észre a megváltozott bájtokat, a jelszavai pedig gyorsabban próbálgathatók. A .bhive mindent elrejt, és minden próbálkozást lelassít.
create-use-bhive = A .bhive használata
inputs-add-files-title = Fájlok hozzáadása
inputs-add-folders-title = Mappák hozzáadása
inputs-label = Fájlok és mappák
inputs-list = Bemenetek
inputs-empty = Adjon hozzá fájlokat vagy mappákat, vagy húzza ide őket.
inputs-remove = { $name } eltávolítása
convert-title = { $name } konvertálása
convert = Konvertálás
create = Létrehozás
create-instead = A fájlok helyette egy új archívumba kerülnek.
convert-source = Forrás
create-save-as = Mentés másként
create-level = Szint
create-solid = A fájlok együttes tömörítése: kisebb, de egy fájl kiolvasása lassabb
create-threads-hint = Üresen a konfiguráció beállítását használja; 0: magonként egy szál.
create-password-hint = Titkosítás nélkül hagyja üresen.
create-zipcrypto = ZipCrypto (gyenge, régi eszközökhöz)
create-encrypt-names = A fájlnevek titkosítása is
convert-who-can-open = Ki nyithatja meg
convert-keeps-ways-hint = Az új archívumot ugyanazok a feloldási módok nyitják meg, mint a(z) { $name } archívumot. Ezt utólag a „Ki nyithatja meg” paranccsal módosíthatja.
convert-new-ways = Új feloldási módok, lent kiválasztva
convert-decrypt = A(z) { $name } titkosított bejegyzéseinek kiírása jelszó nélkül
convert-or-password = Vagy adjon jelszót az új archívumnak fent.
convert-or-way = Vagy adjon feloldási módot az új archívumnak fent.
convert-cant-encrypt = A(z) { $format } formátum nem titkosítható.
create-volumes = Kötetekre bontás
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Méret, például 100m, 4g vagy 700MB. Üresen egyetlen fájl.
create-volumes-none = Nincs
create-exclude = Kihagyás
create-exclude-hint = Soronként egy minta, például *.tmp vagy node_modules.

job-adding-to = Hozzáadás a(z) { $name } archívumhoz
job-checking = { $name } ellenőrzése
job-updating = { $name } frissítése

## Adding files to an archive.

edit-overwrite-ask = Rákérdezés minden alkalommal
edit-overwrite-always = Az archívumban lévő bejegyzés cseréje
edit-overwrite-newer = Csere, ha a fájl újabb
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Mindkettő megtartása, az új hozzáadása „név (1)” néven
edit-overwrite-never = A fájl kihagyása
add-no-inputs = Adja hozzá a beleteendő fájlokat vagy mappákat.
add-password-names = Írja be az archívum jelszavát: a nevei titkosítottak.
add-password-new = Írjon be jelszót az új fájlokhoz, vagy ne titkosítsa őket.
add-names-encrypted-hint = Az archívum nevei titkosítottak, ezért az új fájlok is az archívum jelszavát kapják.
add-unencrypted-hint = Az új fájlok titkosítatlanul kerülnek be, a titkosítottak mellé.
add-encrypt = Az új fájlok titkosítása
add-title = Hozzáadás a(z) { $name } archívumhoz
add = Hozzáadás
add-into = Ebbe a mappába
add-into-hint = Egy mappa az archívumon belül; üresen a legfelső szint. Ha nem létezik, létrejön.
add-into-top = Az archívum legfelső szintje
add-already-there = Ha már létezik
add-already-there-hint = Ha az archívumban már van bejegyzés a fájl elérési útjával.
add-method-hint = Az új fájlokhoz.
add-level-whole = Az egész archívum újra lesz tömörítve ezen a szinten.
add-level-own = Az archívum saját szintje: { $level }.
add-protection = Védelem
add-protection-hint = Az új fájlok a többihez hasonlóan titkosítva lesznek, és ugyanazok a feloldási módok nyitják meg őket. Azt, hogy ki nyithatja meg, a „Ki nyithatja meg” paranccsal módosíthatja.
add-drops-signatures = { $count ->
    [one] A hozzáadás megváltoztatja a tartalmát, ezért az aláírása törlődik. Írja alá újra itt.
   *[other] A hozzáadás megváltoztatja a tartalmát, ezért mind a(z) { $count } aláírása törlődik. Írja alá újra itt.
}
add-sign-hint = Az archívum aláírása, miután a fájlok bekerültek.

## Updating an archive from a folder.

update-title = { $name } frissítése mappából
update-no-folder = Válassza ki a mappát, amelyből frissíteni szeretné.
update-nothing = Nincs mit frissíteni: az archívum megegyezik a mappával.
update-new = Új
update-changed = Módosult
update-unchanged = Változatlan
update-gone = Eltűnt
update-description = Az új fájlok bekerülnek, a módosultak lecserélődnek. Az archívum többi része érintetlen marad.
update = Frissítés
update-folder = Mappa
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = A fájljai az archívumban a(z) { $path }/ alatt vannak, ahogy a Mappa hozzáadása tárolja őket.
update-folder-placeholder = A mappa a lemezen
update-into-hint = Az archívumon belüli mappa, amelybe hozzá lett adva; üresen a legfelső szint.
update-changes = Módosítások
update-remove = Az eltűnt fájlok eltávolítása
update-content = Tartalom összehasonlítása (lassabb)
update-content-hint = Az a fájl módosult, amelynek bájtjai eltérnek.
update-time-hint = Az a fájl módosult, amelynek mérete vagy módosítási ideje eltér.
update-protection-hint = Az új fájlok a többihez hasonlóan titkosítva lesznek, és ugyanazok a feloldási módok nyitják meg őket.
update-drops-signatures = { $count ->
    [one] A frissítés megváltoztatja a tartalmát, ezért az aláírása törlődik. Írja alá újra itt.
   *[other] A frissítés megváltoztatja a tartalmát, ezért mind a(z) { $count } aláírása törlődik. Írja alá újra itt.
}
update-sign-hint = Az archívum aláírása a frissítés után.
update-plan = Mi változna
update-checking = { $name } ellenőrzése…
update-more = { $count ->
    [one] Még { $count } módosítás
   *[other] Még { $count } módosítás
}

job-deleting-from = Törlés a(z) { $name } archívumból
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = { $what } átnevezése a(z) { $name } archívumban

sign-again-deleting = A törlés eltávolította az aláírásait. Aláírja újra?
sign-again-renaming = Az átnevezés eltávolította az aláírásait. Aláírja újra?
delete-cant-undo = Ez nem vonható vissza.
rename-question = Átnevezi a(z) { $from } elemet erre: { $to }?
rename-new-name = Új név ehhez: { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } módosult
changed-question = Frissíti a(z) { $name } archívumban?

## A program opened from an archive.

run-title = Futtatja a(z) { $name } programot a(z) { $archive } archívumból?
run-description = Az archívumokból származó programok kárt tehetnek a számítógépben. A Windows előbb ellenőrzi, ahogy egy letöltést is.
run = Futtatás

folders-list = Megnyitott mappák
folders-heading = Mappaként megnyitva
folders-copy-of = A(z) { $archive } másolata
folders-open-name = { $name } megnyitása
folders-open-in-explorer = { $path } megnyitása a Fájlkezelőben
folders-open = Megnyitás
folders-close-name = { $name } bezárása
folders-close-hint = Bezárás: a mappa eltűnik
folders-closing-busy = Bezárás…
folders-offer-title = { $name } megnyitása mappaként
folders-offer-description = A Windows a Windows Projected File System nevű választható szolgáltatással mappaként tudja megjeleníteni az archívumokat. Bekapcsolja? (A Windows engedélyt kér.)
folders-extract-instead = Inkább kibontás
folders-turn-on = Bekapcsolás
folders-offer-note = Az „Inkább kibontás” az archívum egy másolatát teszi a mappába: ez helyet foglal a lemezen, és a Bezárás eltávolítja.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Előbb újra kell indítani a Windowst
folders-no-projfs-restart = A Windows Projected File System szolgáltatás be van kapcsolva, és a Windows újraindítása után mappaként jeleníti meg az archívumokat. Addig a BeeZip kibonthatja a(z) { $name } egy másolatát a mappába.
folders-no-projfs-declined-title = A Windows Projected File System nincs bekapcsolva
folders-no-projfs-declined = A Windows nem kapott engedélyt a bekapcsolásához. Helyette a BeeZip kibonthatja a(z) { $name } egy másolatát a mappába.
folders-no-projfs-unsupported-title = Ez a Windows nem tudja mappaként megjeleníteni az archívumokat
folders-no-projfs-unsupported = A Windows Projected File System itt nem érhető el. Helyette a BeeZip kibonthatja a(z) { $name } egy másolatát a mappába.
folders-no-projfs-failed-title = Nem sikerült használni a Windows Projected File System szolgáltatást
folders-no-projfs-failed = Helyette a BeeZip kibonthatja a(z) { $name } egy másolatát a mappába.
folders-copy-note = A másolat helyet foglal a lemezen, és a Bezárás eltávolítja.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = az archívum
folders-move-title = A(z) { $name } fájljainak áthelyezése ide
folders-close-question = Bezárja ezt: { $name }?
folders-keep = Megtartás
folders-put = Archívumba helyezés
folders-move = Áthelyezés…
folders-your-files = Az Ön fájljai
folders-more = és még { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] A „Megtartás” a mappa melletti „{ $folder }” mappába teszi. Az „Áthelyezés…” egy Ön által választott mappába teszi.
   *[other] A „Megtartás” a mappa melletti „{ $folder }” mappába teszi őket. Az „Áthelyezés…” egy Ön által választott mappába teszi őket.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Az „Archívumba helyezés” után { $archive } tartalmazni fogja, és ami a mappából eltűnt, az kikerül belőle.
       *[other] Az „Archívumba helyezés” után { $archive } tartalmazni fogja őket, és ami a mappából eltűnt, az kikerül belőle.
    }
   *[no] { $count ->
        [one] Az „Archívumba helyezés” után { $archive } tartalmazni fogja.
       *[other] Az „Archívumba helyezés” után { $archive } tartalmazni fogja őket.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Jelszó nélkül hagyja üresen.
password-hide = Jelszó elrejtése
password-show = Jelszó megjelenítése
password-suggest = Javaslat
password-suggest-hint = Hat véletlenszerű szó: körülbelül 77 bit
password-cost = A próbálgatás költsége
password-cost-standard = Normál: kb. 0,3 mp a megnyitás, 1 GB memória kell hozzá
password-cost-strong = Erős: kb. 1 mp a megnyitás, 2 GB memória kell hozzá
filter-certificates = Tanúsítványok
filter-certificates-with-keys = Kulccsal rendelkező tanúsítványok
recipients-pick-title = Titkosítás tanúsítványok számára
recipients-label = Személyek és kulcsok
recipients-hint = Titkosítás valaki nyilvános kulcsával vagy tanúsítványával: ő a titkos kulcsával nyitja meg.
recipients-chips = Titkosítva a következők számára
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… vagy age1pq1…, vagy egy kapcsolattartó neve
recipients-input = Nyilvános kulcs vagy kapcsolattartó
recipients-add-contact = Kapcsolattartó hozzáadása
recipients-add-contact-option = Kapcsolattartó hozzáadása…
recipients-add-certificate = Tanúsítvány hozzáadása
recipients-add-certificate-option = Tanúsítvány hozzáadása…
certificate-file = Tanúsítványfájl…
protection-recovery-key = Helyreállítási kulcs készítése: 48 számjegy, amely akkor is megnyitja, ha minden más kudarcot vall; csak egyszer jelenik meg
protection-this-pc = Ez a gép is megnyithassa, a TPM-jében tárolt kulccsal, amely sosem hagyja el
protection-pin = PIN-kód (Ez a gép)
protection-pin-placeholder = PIN-kód (nem kötelező)
protection-pin-hint = A TPM védi a PIN-kódot a próbálgatás ellen. PIN-kód nélkül bárki megnyithatja, aki az Ön fiókjával be van jelentkezve erre a gépre.
protection-security-key = Biztonsági kulcs is megnyithassa: a Windows érintést kér
protection-windows-hello = A Windows Hello is megnyithassa: az arca, az ujjlenyomata vagy a PIN-kódja, csak ezen a gépen
sign-with-pick-title = Aláírás tanúsítványfájllal
sign-with = Aláírás ezzel
sign-with-hint = Az aláírás megmutatja, ki készítette, és hogy azóta semmi sem változott benne.
sign-with-chips = Aláírva ezzel
sign-with-none = Nincs aláírókulcs: készítsen egyet a beállításokban
sign-with-dont = Nincs aláírás
sign-with-add = Aláíró hozzáadása…

job-reading-who-can-open = { $name } feloldási módjainak beolvasása
job-removing-way = Feloldási mód eltávolítása a(z) { $name } archívumból
job-adding-ways = Feloldási módok hozzáadása a(z) { $name } archívumhoz
job-new-key = Új kulcs készítése a(z) { $name } archívumhoz

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Új kulcs készítése
new-key-description = Minden fájl új kulccsal lesz újra lezárva, és minden feloldási mód újraépül, így aki megtartotta a régi kulcsot, nem tudja megnyitni a későbbi verziókat.
new-key-recipients = Újraépíti ezeknek a személyeknek a feloldási módjait? Az archívum megmondja, kik ők, de ezt bárki módosíthatta, akinél a kulcsa volt: ellenőrizzen minden kulcsot és tanúsítványt.
new-key-recipients-list = Címzettek
new-key-recipient-own = { $way }, saját kulcs: { $name }
new-key-recipient-contact = { $way }, kapcsolattartó: { $name }
new-key-certificate = Itt csak a tanúsítvány tulajdonosa ismert, ahogy az archívum állítja: újraépítés előtt egyeztessen a tanúsítvány birtokosával.
new-key-password-hint = { $count ->
    [one] Írja be újra a jelszavát vagy egy újat: a régi nem olvasható vissza. Ha üresen hagyja, a jelszó törlődik.
   *[other] Írja be újra a jelszavát vagy egy újat: a régi nem olvasható vissza. { $count } jelszava van; az új kulcsnak egy lesz. Ha üresen hagyja, a jelszó törlődik.
}
new-key-recovery-key = A helyreállítási kulcsot egy új váltja fel, amely csak egyszer jelenik meg: a régi nem működik tovább.
new-key-security-key = Minden biztonsági kulcs érintést kér.
new-key-windows-hello = A Windows Hello az arcát, az ujjlenyomatát vagy a PIN-kódját kéri.
new-key-this-pc = Az „Ez a gép” kérheti a PIN-kódját.
new-key-keep-portable = Tartson meg legalább egy feloldási módot, amely másik gépen is működik.
who-remove-question = Eltávolítja a(z) { $name } archívumból ezt a feloldási módot: { $way }?
who-remove-body = Ezután már nem nyitja meg az archívumot. Aki korábban megnyitotta, megtarthatta a kulcsát: egy új kulcs kizárja őt a későbbi verziókból.
remove = Eltávolítás
who-title = Ki nyithatja meg: { $name }
who-new-key-hint = Minden lezárása egy új kulccsal
who-new-key = Új kulcs…
who-add-to-archive = Hozzáadás az archívumhoz
who-add-way = Feloldási mód hozzáadása…
who-reading = Beolvasás…
who-ways = Feloldási módok
who-your-key = (saját kulcs: { $name })
who-contact = (kapcsolattartó: { $name })
who-this-pc-only = Csak ezen a gépen.
who-post-quantum = Kvantumbiztos.
who-classic = Klasszikus: egy kvantumszámítógép megnyithatná.
who-last-stays = Az utolsó, másik gépen is működő feloldási mód megmarad
who-resists-quantum = Ellenáll a kvantumszámítógépeknek: minden feloldási mód kvantumbiztos.
who-doesnt-resist-quantum = Nem áll ellen a kvantumszámítógépeknek: néhány feloldási mód klasszikus kulcsokat használ.
who-removing-note = Egy feloldási mód eltávolítása nem vonja vissza a hozzáférést: aki korábban megnyitotta az archívumot, megtarthatta a kulcsát. Egy új kulcs kizárja a későbbi verziókból.
who-add-password = Jelszó hozzáadása
who-add-password-hint = Ha nem szeretne jelszót hozzáadni, hagyja üresen.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Biztonsági kulcs vagy Windows Hello használata
unlock-use-this-pc = Az „Ez a gép” vagy saját tanúsítvány használata
unlock-use-certificate = Saját tanúsítvány használata
unlock-use-key = Saját kulcs használata
unlock-use-password = A jelszó használata
unlock-use-recovery-key = A helyreállítási kulcs használata
unlock-note-security-key = A Windows érintést, PIN-kódot vagy az arcát kéri.
unlock-note-pin = A Windows PIN-kódot kérhet.
unlock-with-this-pc = Feloldás az „Ez a gép” segítségével
unlock-pin-warning = Több hibás PIN-kód után a Windows néhány órára letiltja a TPM-et. Ha nem biztos benne, nyissa meg más módon.
unlock = Feloldás
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: az archívum titkosított.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Ezzel nem nyílt meg: { $reason }
unlock-failed = Ezzel nem nyílt meg. Próbálja újra, vagy használjon másik feloldási módot.
unlock-recovery-key-hint = 48 számjegy, 8 darab 6 jegyű csoportban.
unlock-here = Ezen a gépen
unlock-elsewhere = Más feloldási módok
unlock-not-here = { $way }: nem ezen a gépen
unlock-this-job = A BeeZip csak ehhez a feladathoz használja, amit beír, és soha nem menti.

job-signing = { $name } aláírása
job-removing-signatures = Aláírások eltávolítása a(z) { $name } archívumból

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip-helyreállítási kulcs ehhez: { $name }
recovery-key-sheet-opens = Ezt nyitja meg, ha minden más feloldási mód kudarcot vall: { $path }
recovery-key-sheet-keep-away = Bárki, akinél megvan, megnyithatja az archívumot: tartsa biztonságos helyen, az archívumtól távol.
recovery-key-sheet-keep = Bárki, akinél megvan, megnyithatja az archívumot: tartsa biztonságos helyen.
recovery-key-copied = Vágólapra másolva. Illessze be egy biztonságos helyre, mielőtt bármi mást másolna.
recovery-key-no-clipboard = Nem sikerült elérni a vágólapot. Jelölje ki a kulcsot, és másolja ki.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } helyreállítási kulcs.txt
recovery-key-saved = Mentve ide: { $path }. A fájlt ne az archívum mellett tartsa.
recovery-key-saving = A helyreállítási kulcs mentése
recovery-key-printed = Elküldve a nyomtatóra. Tartsa a lapot biztonságos helyen.
recovery-key-title = Az Ön helyreállítási kulcsa
recovery-key-description = Ez nyitja meg a(z) { $name } archívumot, ha minden más feloldási mód kudarcot vall. A BeeZip csak most az egyszer jeleníti meg, és nem tárolja.
recovery-key-copy = Másolás
recovery-key-save = Mentés…
recovery-key-print = Nyomtatás…
recovery-key-keep-hint = Bárki, akinél megvan, megnyithatja az archívumot. Tartsa az archívumtól távol: papíron vagy egy jelszókezelőben.
recovery-key-noted = Felírtam

## Signing a .bhive.

sign-title = { $name } aláírása
sign-description = Az aláírás megmutatja, ki készítette a tartalmát, és hogy azóta semmi sem változott. Ha azt módosítja, ki nyithatja meg, az aláírások megmaradnak; ha a fájljait módosítja, törlődnek.
sign = Aláírás
sign-its-signatures = Az aláírásai
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = { $signer } aláírásának eltávolítása ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Az Ön kulcsai, amelyek már aláírták: { $names }.

job-adding-contact = { $name } hozzáadása a kapcsolattartókhoz

## A .bhive's signatures.

signature-status-valid = Érvényes
signature-status-changed = Nem egyezik: az archívum az aláírás után megváltozott
signature-status-unknown-algorithm = Nem ellenőrizhető: a BeeZip által nem ismert algoritmus
signature-status-not-checked = Nem ellenőrizhető
contact-added = { $name } mostantól kapcsolattartó
contact-added-body = Az aláírásai mostantól a nevét mutatják.
contact-adding = A kapcsolattartó hozzáadása
contact-name = A kapcsolattartó neve
contact-name-placeholder = A neve
contact-add = Hozzáadás a kapcsolattartókhoz
signature-check-certificate = A rendszer nem bízik meg ebben a tanúsítványban. Mielőtt hozzáadja, egyeztesse az ujjlenyomatát ({ $fingerprint }) az aláíróval, telefonon vagy személyesen.
signature-check-fingerprint = Mielőtt hozzáadja, egyeztesse az ujjlenyomatot az aláíróval, telefonon vagy személyesen.
signatures-title = A(z) { $name } aláírásai
signature-signed-by = Aláíró
signature-certificate-for = A tanúsítvány tulajdonosa
signature-as-certificate-says = { $subject }, a tanúsítvány szerint
signature-status = Állapot
signature-known = Ismert
signature-not-known = Nem: nem az Ön kulcsa, nem egy kapcsolattartóé, és nem is a rendszer által megbízhatónak tartott tanúsítvány
signature-fingerprint = Ujjlenyomat
signature-certificate-fingerprint = A tanúsítvány ujjlenyomata
signature-issued-by = Kiállító
signature-algorithm = Algoritmus
signature-algorithm-post-quantum = { $name }, kvantumbiztos
signature-signed-at = Aláírás ideje
signature-claimed = { $time }, az aláíró állítása szerint: nem bizonyított
signature-note = Megjegyzés
# { $note } comes from the engine, in English.
signature-cant-add = Nem adható hozzá a kapcsolattartókhoz: { $note }.
signature-untrusted = A rendszer nem bízik meg ebben a tanúsítványban. Egyeztesse az ujjlenyomatot az aláíróval, mielőtt megbízna abban, amit aláírt.
signature = Aláírás
signature-line-certificate-for = tanúsítvány, tulajdonos: { $subject }
signature-details = Részletek…

job-adding-recovery-data = Helyreállítási adatok hozzáadása a(z) { $name } archívumhoz

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = A(z) { $name } sérültnek tűnik. A helyreállítási adatai kijavíthatják.
damage-looks-because = A(z) { $name } sérültnek tűnik: { $message }. A helyreállítási adatai kijavíthatják.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Ami nem javítható ki, elveszett: { $message }.
damage-reads-in-full = Minden bejegyzés továbbra is teljes egészében olvasható.
damage-uncovered = A(z) { $name } ott sérült, ahol a helyreállítási adatai nem fedik le.
damage-uncovered-because = A(z) { $name } ott sérült, ahol a helyreállítási adatai nem fedik le: { $message }.
damage = Sérülés
repair-button = Javítás…
damage-has-recovery-data = Helyreállítási adatok vannak benne, amelyek kijavíthatják.
recovery-remove-question = Eltávolítja a helyreállítási adatokat a(z) { $name } archívumból?
recovery-remove-body = A BeeZip újraírja az archívumot nélkülük, ahogy a zsugorítás is. Ezután a Javítás nem tudja kijavítani az archívum sérüléseit.
recovery-none = Nincs
recovery-add-button = Helyreállítási adatok hozzáadása…
recovery-remove-hint = Az archívum újraírása a helyreállítási adatai nélkül
recovery-remove-button = Eltávolítás…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Ezzel { $mends }; { $before } → { $after }.
recovery-added = Helyreállítási adatok hozzáadva: { $name }
recovery-add-title = Helyreállítási adatok hozzáadása a(z) { $name } archívumhoz
recovery-add-description = A helyreállítási adatok lehetővé teszik, hogy a Javítás bájtra pontosan helyreállítsa az archívum sérült részeit. A fájl végére kerülnek, így nem kell hozzájuk jelszó, az aláírások megmaradnak, és nem keletkezik új verzió.
recovery-adding = Hozzáadás…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Már vannak helyreállítási adatai: { $line }. Amit most hozzáad, az egész archívumot lefedi; a meglévők megmaradnak, amíg az archívumot nem zsugorítják.
recovery-amount = Mérték
recovery-amount-hint = Az archívum méretének egy hányada. A nagyobb mérték több sérülést javít ki, és ugyanennyivel növeli a fájlt.

## Repairing a damaged .bhive.

repair-no-file = Válassza ki a kiírandó fájlt.
repair-same-file = Válasszon másik fájlt, vagy javítsa helyben.
repair-lost = { $count ->
    [one] { $count } részben több volt a sérülés, mint amennyit a helyreállítási adatok kijavítanak, ezért változatlan maradt: azok a fájlok, amelyeknek ott vannak bájtjai, nem olvashatók.
   *[other] { $count } részben több volt a sérülés, mint amennyit a helyreállítási adatok kijavítanak, ezért ezek változatlanok maradtak: azok a fájlok, amelyeknek ott vannak bájtjai, nem olvashatók.
}
repair-cut-short = Az egyik szerkesztése megszakadt: a kijavított archívum vissza lett állítva a(z) { $version }. verzióra, az utolsó teljesre ({ $before } → { $after }).
repair-nothing-mended = A(z) { $name } archívumban semmit sem sikerült kijavítani.
repair-nothing-needed = A(z) { $name } archívumban semmi sem igényelt javítást.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Helyreállítva bájtra pontosan: { $rebuilt }.
repair-mended-where-it-is = A(z) { $name } a helyén lett kijavítva.
repair-title = { $name } javítása
repair-showing = A kijavított archívum megjelenítése
repair-open-it = Megnyitás
repair-mended-archive-label = A kijavított archívum:
repair-description = A BeeZip összeveti az archívumot a helyreállítási adataival, és bájtra pontosan helyreállítja, ami sérült.
repair-repairing = Javítás…
repair = Javítás
repair-mended-archive = Kijavított archívum
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Mellette, ezen a néven: { $name }
repair-to-file = Másik fájlba
repair-the-mended-archive = A kijavított archívum
repair-in-place = Helyben, a(z) { $name } felülírásával
repair-failing-disk = Meghibásodó lemezen biztonságosabb egy új fájl máshol.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Megszakítva. A félig kiírt fájlok törlődtek.
job-cancelled = Megszakítva.
# A line in a job's copied log.
job-log-warning = Figyelmeztetés: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] { $count } bejegyzés változna a(z) { $name } archívumban
   *[other] { $count } bejegyzés változna a(z) { $name } archívumban
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } fájl hozzáadva
   *[other] { $count } fájl hozzáadva
}
edit-replaced = { $count ->
    [one] { $count } bejegyzés lecserélve
   *[other] { $count } bejegyzés lecserélve
}
edit-removed = { $count ->
    [one] { $count } bejegyzés eltávolítva
   *[other] { $count } bejegyzés eltávolítva
}
edit-renamed = { $count ->
    [one] { $count } bejegyzés átnevezve
   *[other] { $count } bejegyzés átnevezve
}
# The last part was added files.
edit-done-to = { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name }: { $parts }
# The last part was removed entries.
edit-done-from = { $name }: { $parts }
edit-nothing = A(z) { $name } archívumban semmi sem változott
edit-unchanged = { $count ->
    [one] { $count } fájl változatlan
   *[other] { $count } fájl változatlan
}
edit-in-place = helyben mentve
edit-copied = { $count ->
    [one] { $count } bejegyzés változatlanul átmásolva
   *[other] { $count } bejegyzés változatlanul átmásolva
}
edit-recompressed = { $count ->
    [one] { $count } bejegyzés újratömörítve
   *[other] { $count } bejegyzés újratömörítve
}
edit-skipped = { $count ->
    [one] { $count } fájl kihagyva
   *[other] { $count } fájl kihagyva
}
edit-unencrypted = { $count ->
    [one] { $count } új fájl nincs titkosítva
   *[other] { $count } új fájl nincs titkosítva
}
summary-volumes = { $count ->
    [one] { $count } kötet
   *[other] { $count } kötet
}
summary-extract-would = { $count ->
    [one] { $count } bejegyzés lenne kibontva ide: { $dest }
   *[other] { $count } bejegyzés lenne kibontva ide: { $dest }
}
summary-skipped = { $count } kihagyva
summary-renamed = { $count } átnevezve
summary-extracted = { $count ->
    [one] { $count } fájl ({ $size }) kibontva ide: { $dest }
   *[other] { $count } fájl ({ $size }) kibontva ide: { $dest }
}
summary-create-would = { $count ->
    [one] { $count } bejegyzés lenne hozzáadva
   *[other] { $count } bejegyzés lenne hozzáadva
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] { $what } kiírva: { $count } fájl, { $before } tömörítve { $after } méretűre ({ $ratio })
   *[other] { $what } kiírva: { $count } fájl, { $before } tömörítve { $after } méretűre ({ $ratio })
}
summary-tested = { $count ->
    [one] Az egyetlen bejegyzés rendben van ({ $size } beolvasva)
   *[other] Mind a(z) { $count } bejegyzés rendben van ({ $size } beolvasva)
}
summary-versions = { $count ->
    [one] { $count } verzió
   *[other] { $count } verzió
}
summary-versions-cut-short = { $count ->
    [one] { $count } verzió; az utolsó szerkesztés megszakadt
   *[other] { $count } verzió; az utolsó szerkesztés megszakadt
}
summary-compacted = { $count ->
    [one] { $name } zsugorítva, { $count } verzió megtartásával
   *[other] { $name } zsugorítva, { $count } verzió megtartásával
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Helyreállítási adatok hozzáadva ehhez: { $name }; ezzel { $mends }
summary-convert-would = { $count ->
    [one] { $count } bejegyzés lenne kiírva
   *[other] { $count } bejegyzés lenne kiírva
}
summary-converted = { $count ->
    [one] { $what } kiírva: { $count } fájl, { $before } → { $after }
   *[other] { $what } kiírva: { $count } fájl, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } bejegyzés kimaradt, mert az új formátum nem tudja tárolni
   *[other] { $text }; { $count } bejegyzés kimaradt, mert az új formátum nem tudja tárolni
}
summary-opened = Megnyitva: { $path }
summary-wrote = Kiírva: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } feloldási mód, mindegyik kvantumbiztos
       *[other] { $count } feloldási mód, mindegyik kvantumbiztos
    }
    [some] { $count ->
        [one] { $count } feloldási mód, közülük néhány klasszikus
       *[other] { $count } feloldási mód, közülük néhány klasszikus
    }
   *[none] { $count ->
        [one] { $count } feloldási mód
       *[other] { $count } feloldási mód
    }
}
summary-signatures = { $count ->
    [0] Most nincs aláírása
    [one] Most { $count } aláírása van
   *[other] Most { $count } aláírása van
}
summary-folders = { $count ->
    [one] { $count } mappa nyitva
   *[other] { $count } mappa nyitva
}
summary-projfs-on = Windows Projected File System: be
summary-projfs-off = Windows Projected File System: ki
summary-projfs-restart_needed = Windows Projected File System: a Windows újraindítása után be
summary-projfs-unsupported = Windows Projected File System: itt nem érhető el
summary-enabled-on = A Windows Projected File System bekapcsolva
summary-enabled-restart_needed = A Windows Projected File System bekapcsolva: a Windows újraindítása után működik
summary-enabled-declined = A Windows Projected File System nincs bekapcsolva: a Windows nem kapott engedélyt
summary-key-made = Létrehozva: { $name } ({ $fingerprint })
summary-key-added = Hozzáadva: { $name } ({ $fingerprint })
summary-key-deleted = Törölve: { $name }
summary-key-exported = A kulcs exportálva
summary-keys = { $count ->
    [one] { $count } kulcs
   *[other] { $count } kulcs
}
summary-certificates = { $count ->
    [one] { $count } tanúsítvány
   *[other] { $count } tanúsítvány
}
job-no-clipboard = Nem sikerült elérni a vágólapot
job-no-clipboard-body = Jelölje ki a feladat szövegét, és másolja ki inkább azt.
job-copy-hint = A feladat címének, eredményének és naplójának másolása
job-copied = Vágólapra másolva
job-progress-bytes = { $done } / { $total }
job-progress-entries = { $count ->
    [one] { $done } / { $count } bejegyzés
   *[other] { $done } / { $count } bejegyzés
}
job-progress-entries-done = { $count ->
    [one] { $count } bejegyzés
   *[other] { $count } bejegyzés
}
job-not-done = Nincs kész
job-hide-log = Napló elrejtése
job-log = Napló ({ $count })
job-show-report = Jelentés megjelenítése
job-log-label = { $title }: napló
job-log-more = { $count ->
    [one] Még { $count } sor: a Másolás a teljes naplót átmásolja.
   *[other] Még { $count } sor: a Másolás a teljes naplót átmásolja.
}
jobs-none = Nincsenek feladatok
jobs-finished = { $count ->
    [one] { $count } befejezett feladat
   *[other] { $count } befejezett feladat
}
jobs-running = { $count ->
    [one] { $count } futó feladat
   *[other] { $count } futó feladat
}
jobs = Feladatok
jobs-resize = A feladatok átméretezése
jobs-clear = Befejezettek törlése
jobs-hide = Elrejtés
jobs-show = Megjelenítés
jobs-list = Feladatlista

## The report of an extraction that met unsafe entries.

report-title = Nem a tárolt módon kibontott bejegyzések
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Kihagyva ({ $count })
report-renamed = Átnevezve ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = új neve:
report-empty = A jelentés üres.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Semmi sem lett kiírva. Ami nem javítható ki, elveszett; kibontással továbbra is kinyerhető minden fájl, amelyet a sérülés nem érint.
job-window-not-extracted = Nincs kibontva: az aláírása után megváltozott.
job-window-changed-title = A(z) { $name } az aláírása után megváltozott
job-window-dont-extract = Nincs kibontás
job-window-extract-anyway = Kibontás ennek ellenére
job-window-changed-warning = Lehet, hogy amit kibont, nem az, amit az aláíró készített.
job-window-already-there = A(z) { $name } már létezik
job-window-skip = Kihagyás
job-window-keep-both = Mindkettő megtartása
job-window-replace = Csere
job-window-add-to-it = Hozzáadás
job-window-add-to-it-hint = A „Hozzáadás” hozzáadja a fájlokat, és rákérdez azokra, amelyek már benne vannak.
job-window-keep-both-hint = A „Mindkettő megtartása” mellé írja ezt: { $name }.
# How long a job has left: "2 min left".
job-time-left = Hátralévő idő: { $time }
job-window-open-folder = Mappa megnyitása
job-window-skipped = Kihagyva: az archívum változatlan maradt.
job-window-done = Kész
job-window-cancelled = Megszakítva
job-window-failed = { $title } nem sikerült
job-window-some-failed = Kész, de { $count } közül { $failed } sikertelen
# Which step runs: "2 of 3".
job-window-position = { $position } / { $count }
job-window-results = Eredmények

## Password and overwrite prompts.

password-needed = Jelszó szükséges
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: „{ $name }” titkosított.
password-this-job = A BeeZip csak ehhez a feladathoz használja, és soha nem menti.
overwrite-Replace = Csere
overwrite-ReplaceAll = Az összes cseréje
overwrite-Skip = Kihagyás
overwrite-SkipAll = Az összes kihagyása
overwrite-Rename = Mindkettő megtartása
overwrite-already-in = A(z) { $name } már szerepel a(z) { $archive } archívumban
overwrite-exists = Már létezik ilyen nevű fájl
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = A „Csere” az új fájlt teszi a helyére; a „Mindkettő megtartása” új néven adja hozzá, például „név (1).txt” néven.
overwrite-extracting-hint = A „Mindkettő megtartása” új néven bontja ki, például „név (1).txt” néven.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = összes
bench-cell-all-threads = { $cell }, minden szál
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } szál
   *[other] { $cell }, { $count } szál
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } mp
bench-speed-across = Megjelenített sebesség
bench-compression-speed = Tömörítési sebesség
bench-decompression-speed = Kitömörítési sebesség
bench-codecs = Kodekek
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 szál · ■ néhány szál · ◆ minden szál
bench-empty = Minden cella itt jelenik meg, amint elkészül.
bench-axis-compression = Tömörítési sebesség, MB/s (logaritmikus skála)
bench-axis-decompression = Kitömörítési sebesség, MB/s (logaritmikus skála)
bench-axis-size = Méret tömörítés után (a kisebb van feljebb)
bench-tip-size = Méretarány: { $percent } ({ $size })
bench-tip-compressing = Tömörítés: { $speed }, { $memory } memória
bench-tip-decompressing = Kitömörítés: { $speed }, { $memory } memória
bench-results = A teljesítménymérés eredményei
bench-codec = Kodek
bench-compressing = Tömörítés
bench-decompressing = Kitömörítés
bench-memory-compressing = Memória tömörítéskor
bench-memory-decompressing = Memória kitömörítéskor
bench-time = Idő
# { $error } comes from the engine, in English.
bench-cell-failed = Sikertelen: { $error }
bench-grid-default = A gyakori kodekek és szintek (kb. 10 másodperc)
bench-grid-full = Minden kodek minden szinten (néhány perc)
bench-grid-threads = zstd és xz 1, 4 és minden szálon (64 MB, kb. egy perc)
bench = Teljesítménymérés
bench-pick-title = Teljesítménymérés fájllal
bench-description = Minden kodek tömörít és kitömörít egy mintát a memóriában. Semmi sem íródik a lemezre.
bench-sample = Minta
bench-sample-own = A BeeZip sajátja: 8 MB szöveg, JSON, kód, bináris táblák és véletlen bájtok
bench-sample-file = Egy fájl, 16 szeletben beolvasva
bench-file = Fájl
bench-cells-label = Cellák
bench-cancelled = { $cells ->
    [one] Megszakítva { $cells } cella után, { $secs } mp.
   *[other] Megszakítva { $cells } cella után, { $secs } mp.
}
bench-done = { $cells ->
    [one] { $cells } cella { $secs } mp alatt, { $cpus } logikai processzoron.
   *[other] { $cells } cella { $secs } mp alatt, { $cpus } logikai processzoron.
}
bench-failed = { $count } sikertelen.
bench-cell-of = { $cell }. cella ({ $count } közül): { $current }
bench-preparing = A minta előkészítése…

## About BeeZip, and the update banner.

about-notices-failed = A közlemények nem tölthetők be. A THIRD_PARTY_NOTICES.md a BeeZip.exe mellett található.
about-loading = Betöltés…
about-checking = Ellenőrzés…
about-up-to-date = A BeeZip { $version } a legújabb verzió.
about-available-download = Elérhető a BeeZip { $version }: a lapok alatti sávon letöltheti.
about-available-install = Elérhető a BeeZip { $version }: a lapok alatti sávon telepítheti.
about-store = A BeeZip ezen példányát a Microsoft Store tartja naprakészen.
about-check = Frissítések keresése
about-update-check = Frissítéskeresés
about-title = A BeeZip névjegye
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile } build.
about-version-commit = BeeZip { $version }, { $platform }, { $profile } build, commit: { $commit }.
about-license = Licenc: MIT vagy Apache-2.0, az Ön választása szerint.
about-formats = Formátumok
about-read = Olvasás
about-encrypt = Titkosítás
about-codecs = Kodekek: { $codecs }. Minden formátum kötetekre bontható („a.zip.001”…), és a darabolt archívum bármelyik részéből megnyitható.
about-notices = Harmadik felek közleményei
update-downloading-share = Letöltés… { $share }
update-downloading = Letöltés…
update-waiting = { $count ->
    [one] Várakozás egy feladat befejezésére…
   *[other] Várakozás { $count } feladat befejezésére…
}
update-installing = Telepítés; a BeeZip újraindul…
update-available = Elérhető a BeeZip { $version }.
update-whats-new = Újdonságok
update-download = Letöltés
update-when-jobs-finish = Frissítés a feladatok befejezése után
update-and-restart = Frissítés és újraindítás

## Copy as CLI.

cli-no-clipboard = Nem sikerült elérni a vágólapot. Jelölje ki a fenti sort, és másolja ki.
cli-copy-hint = Az ugyanezt végző beezip parancs másolása
cli-copy = Másolás parancsként
cli-password-left-out = A jelszó kimarad; a parancs rákérdez.

## The preview pane.

preview-too-big = Ez a kép nagyobb 16 MB-nál, túl nagy az előnézethez. A megnyitásához bontsa ki.
preview-cancelled = Az előnézet megszakadt.
preview-first-64k = Az első 64 KB látható.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Néhány bájt nem UTF-8 volt, ezek � jelként jelennek meg.
preview-load-more = Továbbiak betöltése
preview-sha256-no-clipboard = Jelölje ki az SHA-256 értéket, és másolja ki inkább azt.
preview-copy-sha256 = Az SHA-256 másolása
preview-copy-sha256-hint = A fájl SHA-256 értékének másolása
preview-select = Válasszon ki egy fájlt az előnézetéhez.
preview-solid = Ez az archívum tömör: egy fájl előnézetéhez mindent dekódolni kell, ami előtte van a blokkjában, és ez eltarthat egy ideig.
preview-files = Fájlok előnézete

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Parancsok
palette-placeholder = Írjon be egy parancsot vagy műveletet…
palette-no-match = Nincs egyező parancs.
# The list of what matches what was typed, for screen readers.
palette-matches = Javaslatok
form-no-arguments = Ennek a parancsnak nincsenek argumentumai.
form-choose = Kiválasztás…
form-default = Alapértelmezett
form-one-per-line = Soronként egy

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dupla kattintás: alapértelmezett szélesség)
splitter-hint-height = { $label } (dupla kattintás: alapértelmezett magasság)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Archívumokat nyit meg, kvantumbiztos (age1pq1…)
key-kind-classic = Archívumokat nyit meg, klasszikus (age1…), régebbi age-eszközökhöz
key-kind-signing = Archívumokat ír alá (bzsig1…)
key-kind-short-post-quantum = Archívumokat nyit meg, kvantumbiztos
key-kind-short-classic = Archívumokat nyit meg, klasszikus
key-kind-short-signing = Archívumokat ír alá
key-kind-short-certificate = Tanúsítvány
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, kiállító: { $issuer }
contact-certificate-self = { $who }, önaláírt
contact-certificate-until = { $text }, érvényes eddig: { $day }
contact-certificate-expired = { $text }, lejárt: { $day }
keys-sealed-windows = A titkos kulcsokat a Windows az Ön fiókjához kötve, lezárva tárolja; soha nem hagyják el ezt a gépet, hacsak nem készít róluk biztonsági másolatot.
keys-sealed-macos = A titkos kulcsok az Ön bejelentkezési kulcskarikájában vannak, és soha nem hagyják el ezt a Macet, hacsak nem készít róluk biztonsági másolatot.
keys-sealed-other = A titkos kulcsok olyan fájlokban vannak, amelyeket csak Ön olvashat, ahogy az age és az ssh is tárolja a sajátjait.
keys-no-clipboard-body = Kattintson az ablakba, és próbálja újra.
keys-backup-title = { $name } biztonsági mentése
keys-backup-description = Bárki, akinél ez megvan, megnyithatja, amit a kulcs megnyit, vagy aláírhat az Ön nevében. Tartsa offline, biztonságos helyen.
keys-private-copied = A titkos kulcs vágólapra másolva
keys-certificate-copied = { $name } tanúsítványa vágólapra másolva
keys-public-copied = { $name } nyilvános kulcsa vágólapra másolva
keys-show-private-question = Megjeleníti a(z) { $name } titkos kulcsát?
keys-show-private-body = { $signing ->
    [yes] Bárki, akinél megvan, megnyithatja, amit ez megnyit, vagy aláírhat az Ön nevében.
   *[no] Bárki, akinél megvan, megnyithatja, amit ez megnyit.
}
keys-show-it = Megjelenítés
keys-delete-own-signing = Ezzel a kulccsal többé nem írhat alá.
keys-delete-own = Azok az archívumok, amelyeket csak ez a kulcs nyit meg, többé nem nyithatók meg.
keys-delete-contact = Az Ön által készített archívumok nem fogják felkínálni.
keys-delete-question = Törli ezt: { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, hozzáadva: { $date }
# { $reason } comes from the system, in English.
keys-refused = Felismeri az aláírásait; archívumot nem lehet számára titkosítani: { $reason }
keys-copy-certificate = { $name } tanúsítványának másolása
keys-copy-public = { $name } nyilvános kulcsának másolása
keys-copy-certificate-hint = A tanúsítvány másolása (PEM)
keys-copy-public-hint = A nyilvános kulcs másolása, megosztáshoz
keys-backup-hint = A titkos kulcs megjelenítése biztonsági mentéshez
keys-backup = Biztonsági mentés…
keys-delete-name = { $name } törlése
keys-ready = { $name } elkészült
keys-ready-signing = Válassza ki az „Aláírás ezzel” résznél.
keys-ready-share = Ossza meg a nyilvános kulcsát, hogy mások titkosíthassanak az Ön számára.
keys-make = Kulcs készítése
keys-name-placeholder = Egy név, például Munka
keys-what-for = Mire való
keys-make-button = Készítés
keys-add = Kulcs vagy tanúsítvány hozzáadása
filter-keys-certificates = Kulcsok és tanúsítványok
keys-one-of-yours = { $name } az Ön egyik kulcsa
keys-add-hint = A nyilvános kulcsból (age1…, age1pq1…, bzsig1…) vagy valaki más tanúsítványából (.cer, .crt, .der, .pem) kapcsolattartó lesz; a titkos kulcs az Ön saját kulcsa lesz.
keys-whose = Kié
keys-paste-instead = Inkább beillesztés
keys-key = Kulcs
keys-paste-placeholder = Illessze be ide a kulcsot vagy a tanúsítványt
keys-from-file = Fájlból…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Titkosításra és aláírásra használható
certificate-can-encrypt = Titkosításra használható
certificate-can-sign = Aláírásra használható
certificate-cant = Nem használható
certificate-key-software = a titkos kulcsa itt van
certificate-key-smart-card = a titkos kulcsa intelligens kártyán van
certificate-key-tpm = a titkos kulcsa a TPM-ben van
certificate-key-file = a titkos kulcsa egy fájlban van
certificate-no-key = itt nincs titkos kulcs
certificate-untrusted = a rendszer nem bízik meg benne
certificate-expired = lejárt
certificates-list-failed = Nem sikerült listázni a tanúsítványokat: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = A Személyes és az Egyéb személyek tárolóban egyetlen tanúsítvány sem alkalmas titkosításra vagy aláírásra.
certificates-none-macos = A kulcskarikájában egyetlen tanúsítvány sem alkalmas titkosításra vagy aláírásra.
certificates-none-other = Linuxon a tanúsítványok fájlokból származnak: válasszon egyet a Személyek és kulcsok résznél.
certificates-title = Tanúsítványok
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Kiállító: { $issuer }, { $algorithm }, érvényes eddig: { $date }
certificate-line-store = Kiállító: { $issuer }, { $algorithm }, érvényes eddig: { $date }, tároló: { $store }
certificate-store-other-people = Egyéb személyek
certificate-store-personal = Személyes
certificate-cant-encrypt = Nem használható titkosításra: { $reason }
keys-yours = Saját kulcsok
# { $sealed } says where the private keys are kept.
keys-yours-description = Kulcsok, amelyek számára archívumok titkosíthatók, és kulcsok, amelyekkel aláírhatók. { $sealed }
keys-list-failed = Nem sikerült listázni a kulcsait: { $error }
keys-none = Még nincsenek kulcsok.
keys-contacts = Kapcsolattartók
keys-contacts-description = Más személyek nyilvános kulcsai és tanúsítványai, név szerint, hogy titkosíthasson számukra, és felismerje az aláírásaikat.
keys-no-contacts = Még nincsenek kapcsolattartók.
certificates-description = A rendszer tanúsítványai, amelyekkel archívumok titkosíthatók vagy aláírhatók.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = kilépne a célmappából (..)
skip-reason-outside-dest = a célmappán kívülre vezet
skip-reason-links-disabled = a hivatkozások ki vannak kapcsolva
skip-reason-link-outside = a hivatkozás a célmappán kívülre mutat
skip-reason-link-target-missing = a hivatkozás célja hiányzik
skip-reason-invalid-path = érvénytelen elérési út
skip-reason-unsupported = nem támogatott
skip-reason-unreadable = nem olvasható
skip-reason-exists = már létezik
skip-reason-not-newer = nem újabb
skip-reason-blocked = letiltva
skip-reason-link-failed = nem sikerült létrehozni a hivatkozást
