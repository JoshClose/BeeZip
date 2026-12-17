# BeeZip's app, in Slovenian (sl).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (sl): the words this translation uses throughout.
# archive → arhiv
# entry → vnos
# item (a file or folder, as Explorer counts them) → element; a menu's item → element (menija)
# file → datoteka
# folder → mapa
# extract → ekstrahiraj, ekstrahiranje (Windows: »Ekstrahiraj vse ...«); decompress (a codec) →
# razširjanje; self-extracting → samorazširljiv. Windows' »Razširi« / »Strni« mean expand / collapse.
# compress → stisni, stiskanje (Windows: »Stisnjena (zip) mapa«); pack → zapakiraj
# add → dodaj
# open → odpri
# test → preizkusi, preizkušanje
# convert → pretvori, pretvarjanje
# repair → popravi, popravljanje (the command, in a sentence: ukaz »Popravi«)
# mend → popraviti (what recovery data does to damage); rebuild → obnoviti
# recovery data → obnovitveni podatki
# recovery key → obnovitveni ključ (as BitLocker)
# password → geslo
# key → ključ
# public key → javni ključ; private key → zasebni ključ; signing key → ključ za podpisovanje
# contact → stik
# certificate → potrdilo (as Windows); issued by → izdal; certificate's subject → komu je potrdilo izdano
# fingerprint → prstni odtis
# signature / sign → podpis / podpiši, podpisovanje; signer → podpisnik
# encrypt / encrypted → šifriraj / šifriran; encrypt to someone → šifriraj za nekoga
# unlock → odkleni
# way in → način odpiranja (plural: načini odpiranja)
# post-quantum / classic → postkvantni / klasični
# overwrite → prepiši; replace → zamenjaj (Windows: »Zamenjaj datoteke v cilju«)
# skip → preskoči; leave out → izpusti
# job → opravilo (job window → okno opravila)
# version → različica
# compact → strni, strnjevanje (as Access and Outlook)
# cut short (an edit) → prekinjeno
# cut back (to a version) → vrniti (na različico)
# in place → na mestu
# damaged / damage → poškodovan / poškodba
# settings → nastavitve (the page: Nastavitve)
# preview → predogled
# preview pane → podokno za predogled
# right-click menu → priročni meni
# Explorer → Raziskovalec (Explorer's menu → meni Raziskovalca)
# open as a folder → odpri kot mapo
# open with BeeZip → odpri z BeeZip (Windows: »Odpri z«)
# put in archive → vstavi v arhiv
# mark of the web → oznaka prenosa iz spleta (Mark of the Web); the setting → Oznaka prenosa
# link → povezava (symbolic link → simbolna povezava; hard link → trda povezava)
# solid → neprekinjen
# volume (of a split archive) → zvezek; split archive → razdeljen arhiv; part → del
# format → oblika
# compression level → raven stiskanja, raven
# codec → kodek
# thread → nit
# benchmark → preizkus zmogljivosti
# tab → zavihek
# command line → ukazna vrstica
# This PC → Ta računalnik
# security key → varnostni ključ
# Projected File System → funkcija Windows Projected File System (as Windows Features lists it)
# AI → UI (umetna inteligenca)
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# Ctrl, Del, Backspace → Ctrl, Del, Backspace (as Slovenian keyboards label them)
# Address: "vi" (vikanje) in sentences, as Microsoft's Slovenian style guide does; buttons,
# commands and menu items in the singular imperative (Odpri, Shrani), as Windows writes them.
# expand / collapse (a folder in the tree) → pokaži / skrij vsebino mape; build → graditev
# Quotation marks: »…«, also around a button's or command's name inside a sentence (»Zapri«).
# An ellipsis after a word takes a space (Odpri …), as Windows writes it; not after age1…
# A { $name } that would need a case gets a noun before it (arhiv { $name }) or a colon
# (Izbrano: { $count }).

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip tega ni mogel najti.
error-UnsupportedFormat = BeeZip ne more odpreti te vrste datoteke.
error-UnsupportedOperation = BeeZip tega ne more narediti s tem arhivom.
error-PasswordRequired = Potrebno je geslo.
error-WrongPassword = Geslo je napačno.
error-Corrupt = Arhiv je poškodovan.
error-OutsideSandbox = To je zunaj map, v katere sme BeeZip tukaj pisati.
error-KeyRequired = To je šifrirano, tukaj pa ni ničesar, kar bi to odprlo.
error-SignatureRequired = Tega ni podpisal zahtevani podpisnik.
error-Conflict = Tam nekaj že obstaja.
error-LimitExceeded = To presega eno od omejitev aplikacije BeeZip.
error-Cancelled = Preklicano.
error-BackendUnavailable = Nekaj, kar BeeZip potrebuje za to, ni na voljo.
error-Io = Branje ali pisanje datoteke ni uspelo.
error-Unsafe = Nekateri vnosi so bili izpuščeni: njihovo ekstrahiranje ni bilo varno.
error-InvalidArgs = Od aplikacije BeeZip je bilo zahtevano nekaj, česar ne more narediti.
error-Internal = V aplikaciji BeeZip je prišlo do napake.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } poškodovan vnos ({ $what })
    [two] { $count } poškodovana vnosa ({ $what })
    [few] { $count } poškodovani vnosi ({ $what })
   *[other] { $count } poškodovanih vnosov ({ $what })
}
error-already-exists = `{ $path }` že obstaja
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } nevaren vnos je bil preskočen
    [two] { $count } nevarna vnosa sta bila preskočena
    [few] { $count } nevarni vnosi so bili preskočeni
   *[other] { $count } nevarnih vnosov je bilo preskočenih
}; { $files ->
    [one] ekstrahirana { $files } datoteka v { $dest }
    [two] ekstrahirani { $files } datoteki v { $dest }
    [few] ekstrahirane { $files } datoteke v { $dest }
   *[other] ekstrahiranih { $files } datotek v { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Vnos `{ $entry }` ni bil ekstrahiran: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arhiv ima obnovitvene podatke, ki ga morda lahko popravijo: { $command }
error-recovery-mends = { $error }. Poškodovan je na { $places ->
    [one] { $places } mestu
    [two] { $places } mestih
    [few] { $places } mestih
   *[other] { $places } mestih
} ({ $size }), obnovitveni podatki pa ga lahko popravijo: { $command }
error-recovery-mends-itself = { $error }. Poškodovan je na { $places ->
    [one] { $places } mestu
    [two] { $places } mestih
    [few] { $places } mestih
   *[other] { $places } mestih
} v samih obnovitvenih podatkih, ti pa ga lahko popravijo: { $command }
error-recovery-too-much = { $error }. Poškodovan je na { $places ->
    [one] { $places } mestu
    [two] { $places } mestih
    [few] { $places } mestih
   *[other] { $places } mestih
} ({ $size }), kar je več, kot popravijo obnovitveni podatki (do { $most ->
    [one] { $most } mesta
   *[other] { $most } mest
} ali { $run } zapored), zato ga ne morejo popraviti
error-recovery-too-much-itself = { $error }. Poškodovan je na { $places ->
    [one] { $places } mestu
    [two] { $places } mestih
    [few] { $places } mestih
   *[other] { $places } mestih
} v samih obnovitvenih podatkih, kar je več, kot popravijo obnovitveni podatki (do { $most ->
    [one] { $most } mesta
   *[other] { $most } mest
} ali { $run } zapored), zato ga ne morejo popraviti
error-recovery-no-damage = { $error }. Obnovitveni podatki v tem, kar pokrivajo, ne najdejo poškodb, zato tega ne morejo popraviti

## The welcome screen, shown with no archive open.

welcome-drop-here = Spustite datoteke sem
welcome-drop-to-open = Spustite, da odprete
welcome-intro = Spustite arhiv, da ga prebrskate, ali datoteke in mape, da jih zapakirate v nov arhiv. BeeZip bere zip, 7z, RAR, tar in stisnjene datoteke, tudi razdeljene arhive.
welcome-open = Odpri arhiv …
welcome-open-as-folder = Odpri kot mapo …
welcome-open-as-folder-title = Prikaži arhiv kot mapo, ki jo lahko uporablja vsak program
welcome-new = Nov arhiv …
welcome-settings = Nastavitve
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K prikaže vse ukaze.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Ali želite arhive odpirati z aplikacijo BeeZip?
default-app-choose = Izberi BeeZip …
default-app-not-now = Ne zdaj
default-app-close = Zapri
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows vam omogoča, da BeeZip izberete za vsako vrsto, ki jo uporabljate, na strani aplikacije BeeZip v Nastavitvah.
default-app-windows-settings = Windows vam omogoča, da BeeZip izberete za vsako vrsto, ki jo uporabljate, v razdelku Nastavitve → Aplikacije → Privzete aplikacije.
default-app-other = BeeZip postane aplikacija za zip, 7z, tar in druge arhive, ki jih bere.
default-app-macos = BeeZip postane aplikacija za zip, 7z, tar in druge arhive, ki jih bere. macOS vas bo morda prosil za potrditev.
default-app-choosing = Izbiranje aplikacije BeeZip
default-app-another = Druga aplikacija

opening-title = Odpiranje arhivov
opening-description = { $platform ->
    [windows] Aplikacija, s katero Raziskovalec odpre posamezno vrsto arhiva.
    [macos] Aplikacija, s katero Finder odpre posamezno vrsto arhiva.
   *[other] Aplikacija, s katero vaš upravitelj datotek odpre posamezno vrsto arhiva.
}
opening-now = Zdaj
opening-checking = Preverjanje …
opening-check-failed = Preverjanje ni uspelo: { $error }
opening-unknown = Sistem ne pove, katera aplikacija odpre posamezno vrsto.
opening-windows-asks = Windows vpraša
opening-no-app = Ni aplikacije
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip iz trgovine Microsoft Store
opening-copy-in = BeeZip v mapi { $folder }
opening-another-copy = Druga kopija aplikacije BeeZip
opening-no-types = Še ni vrst
opening-not-installed = Ta kopija aplikacije BeeZip ni nameščena, zato vrst datotek ne spreminja.
opening-default-apps = Privzete aplikacije
opening-default-apps-title = Stran aplikacije BeeZip v nastavitvah sistema Windows, kjer jo izberete za posamezno vrsto
opening-with-beezip = Odpiraj arhive z aplikacijo BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Nastavitve
settings-description = Spremembe se shranijo sproti.
settings-created-later = (ustvarjena, ko spremenite nastavitev)
settings-open-config = Odpri config.toml
settings-opening-config = Odpiranje datoteke config.toml
settings-show-in-folder = Pokaži v mapi
settings-showing-config = Prikazovanje datoteke config.toml
settings-done = Končano
settings-load-failed = Nastavitev ni bilo mogoče prebrati: { $error }
settings-config-broken = Datoteke config.toml ni mogoče uporabiti, zato BeeZip uporablja privzete vrednosti, dokler ni popravljena. Če tukaj spremenite nastavitev, se datoteka popravi, če je še veljaven TOML.
settings-paths-none = Brez

settings-appearance = Videz
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] »Sistemska« sledi svetlemu ali temnemu načinu sistema macOS.
    [linux] »Sistemska« sledi svetlemu ali temnemu načinu sistema.
   *[windows] »Sistemska« sledi svetlemu ali temnemu načinu sistema Windows.
}
theme-system = Sistemska
theme-light = Svetla
theme-dark = Temna

settings-language = Jezik
settings-language-system = { $platform ->
    [macos] Enako kot macOS ({ $name })
    [linux] Enako kot sistem ({ $name })
   *[windows] Enako kot Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Aplikacija, njena okna opravil, meni Raziskovalca in podokno za predogled. Ukazna vrstica ostane v angleščini.
   *[other] Aplikacija. Ukazna vrstica ostane v angleščini.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Prevedel Claude (UI).
settings-language-correct = Predlagaj popravek
settings-language-pseudo = Psevdojezik, za preizkušanje

settings-extracting = Ekstrahiranje
settings-extract-overwrite = Datoteka že obstaja
overwrite-ask = Vprašaj
overwrite-always = Zamenjaj jo
overwrite-newer = Zamenjaj jo, če je kopija v arhivu novejša
overwrite-rename = Ohrani obe in preimenuj novo
overwrite-never = Ohrani obstoječo datoteko
settings-links = Povezave
settings-links-hint = Če je izklopljeno, se simbolne in trde povezave v arhivu preskočijo.
settings-links-check = Ustvari povezave, ki jih vsebuje arhiv
settings-motw = Oznaka prenosa
settings-motw-hint = { $platform ->
    [macos] macOS preveri aplikacijo, označeno kot prenesena iz interneta, preden se prvič odpre.
   *[other] Windows opozori, preden odpre datoteke, označene kot prenesene iz interneta.
}
settings-motw-all = { $platform ->
    [macos] Ohrani jo na ekstrahiranih datotekah, kot to naredi Archive Utility
   *[other] Ohrani jo na ekstrahiranih datotekah, kot to naredi Raziskovalec
}
settings-motw-none = Ne ohrani je
settings-names = Kodiranje imen
settings-names-hint = Za imena, ki jih arhiv shrani kot bajte: datoteke zip brez zastavice UTF-8 in arhivi tar. Vsak zavihek lahko izbere svoje.
settings-threads = Niti
settings-extract-threads-hint = Za zip in xz. 0 pomeni eno na jedro; 1 uporabi eno.

settings-editing = Urejanje
settings-editing-description = Dodajanje datotek v arhiv iz pogovornega okna za dodajanje ali z ukazom beezip add.
settings-edit-overwrite = Vnos že obstaja

settings-creating = Ustvarjanje
settings-create-threads-hint = 0 pomeni eno na jedro.
settings-recovery = Obnovitveni podatki
settings-recovery-hint = Za nove arhive .bhive iz pogovornega okna »Nov arhiv« in ukazne vrstice: omogočajo, da ukaz »Popravi« obnovi poškodovane dele bajt za bajtom.
settings-codec = Kodek za posamezne datoteke
settings-codec-hint = Kaj uporabi beezip compress, ko kodek ni podan.

settings-levels = Ravni stiskanja
settings-levels-description = { $platform ->
    [windows] Raven, na kateri BeeZip stiska, ko je ne izberete, na primer iz menija Raziskovalca ali ukazne vrstice. Na njej začneta tudi »Nov arhiv« in »Dodaj datoteke«. Nižja je hitrejša; višja ustvari manjše datoteke. Dokler ne premaknete drsnika, vsaka oblika ohrani svojo privzeto raven.
   *[other] Raven, na kateri BeeZip stiska, ko je ne izberete, na primer iz ukazne vrstice. Na njej začneta tudi »Nov arhiv« in »Dodaj datoteke«. Nižja je hitrejša; višja ustvari manjše datoteke. Dokler ne premaknete drsnika, vsaka oblika ohrani svojo privzeto raven.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Za { $what }.
settings-levels-and = { $first } ter { $second }
settings-levels-files = datoteke { $list }
settings-levels-streams = tokove { $name }
settings-levels-archives = arhive { $list }
settings-levels-default-of = Privzeta raven za { $name } je { $level }.
level-default = { $level } (privzeto)
level-reset = Ponastavi { $name } na privzeto raven
level-reset-all-title = Nazaj na privzete vrednosti
level-reset-title = Nazaj na privzeto, { $level }

settings-limits = Omejitve
settings-limits-description = Ustavijo zip bombe in arhive, ki se nesorazmerno povečajo. Prazno polje vrne omejitev na privzeto vrednost.
settings-expansion = Povečanje
settings-expansion-hint = Največ, kolikor se arhiv sme povečati: razpakirana velikost glede na stisnjeno.
settings-entries = Vnosi
settings-entries-hint = Največje število vnosov v arhivu.
settings-memory = Pomnilnik dekodirnika
settings-memory-hint = V MB, za vsak dekodirnik.
settings-total = Skupna velikost
settings-total-hint = Največ, kolikor sme razpakirati eno opravilo, v bajtih.
settings-unlimited = Neomejeno

settings-job-windows = Okna opravil
settings-job-windows-description = Meni Raziskovalca odpre po eno okno za vsak klik: Ekstrahiraj sem, Preizkusi arhiv, Dodaj v …
settings-when-done = Ko je končano
settings-close-when-done = Zapri okno po uspehu, pri katerem ni bilo nič preskočeno ali preimenovano

settings-store = Microsoft Store
settings-store-description = Trgovina Microsoft Store posodablja to kopijo aplikacije BeeZip.
settings-store-local-cache = Te nastavitve so v lastni mapi paketa iz trgovine Store, ki jo Windows odstrani, ko je BeeZip odstranjen.
settings-updates = Posodobitve
settings-updates-description = BeeZip v storitvi GitHub poišče svojo najnovejšo izdajo. Posodobitev se prenese in namesti šele, ko jo kliknete.
settings-look-for-updates = Iskanje posodobitev
settings-updates-check = Ko se BeeZip zažene, največ enkrat na dan

settings-mcp = Strežnik MCP
settings-mcp-description = Za beezip mcp, ki ga uporabljajo pomočniki UI. Njegovi zastavici --root in --read-only imata prednost pred temi nastavitvami.
settings-mcp-roots = Sme pisati v
settings-mcp-roots-hint = Ena mapa na vrstico. Če ni nobene, lahko pomočniki berejo arhive, ne morejo pa pisati ničesar.
settings-read-only = Samo za branje
settings-read-only-check = Ponudi samo ukaze, ki ne pišejo

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Meni Raziskovalca
explorer-description = Elementi aplikacije BeeZip v priročnem meniju Raziskovalca in njeno podokno za predogled za vaš račun Windows.
explorer-menu = Meni
explorer-checking = Preverjanje …
explorer-only-windows = Meni Raziskovalca je na voljo samo v sistemu Windows.
explorer-check-failed = Menija ni bilo mogoče preveriti: { $error }
explorer-installed-top = Nameščeno: elementi na najvišji ravni
explorer-installed-submenu = Nameščeno: podmeni »BeeZip«
explorer-installed-modern-dev = Nameščeno: meni sistema Windows 11, kot razvojni paket
explorer-installed-modern = Nameščeno: meni sistema Windows 11
explorer-from-store = Zagotavlja ga paket iz trgovine Microsoft Store
explorer-not-installed = Ni nameščeno
explorer-other-store = Nameščen je tudi BeeZip iz trgovine Microsoft Store, zato Raziskovalec prikazuje dva menija BeeZip. Odstranite enega od njiju.
explorer-other-installer = Meni ima tudi BeeZip iz namestitvenega programa ali prenosna kopija, zato Raziskovalec prikazuje dva menija BeeZip. Odstranite eno od kopij ali v njenih nastavitvah odstranite njen meni.
explorer-install-question = Ali želite BeeZip dodati v priročni meni Raziskovalca?
explorer-install = Namesti
explorer-repair-question = Ali želite meni Raziskovalca za BeeZip znova registrirati? S tem popravite meni, ki je prenehal delovati.
explorer-repair = Popravi
explorer-remove-question = Ali želite BeeZip odstraniti iz priročnega menija Raziskovalca? Te nastavitve ostanejo, za primer, ko ga znova namestite.
explorer-remove = Odstrani
explorer-cancel = Prekliči
explorer-layout = Postavitev
explorer-layout-modern-hint = Lastni meni sistema Windows 11 vedno prikaže podmeni.
explorer-layout-hint = Če je izklopljeno, je vsak element na vrhu menija.
explorer-layout-check = Prikaži elemente v podmeniju »BeeZip«
explorer-items = Elementi
explorer-items-hint = Elementi za arhive se prikažejo samo pri arhivih.
explorer-preview = Podokno za predogled
explorer-preview-store-hint = Podokno za predogled v Raziskovalcu (Alt+P) prikaže vsebino izbranega arhiva. Paket iz trgovine Microsoft Store ima predogled vedno, zato podokno, ko je to izklopljeno, namesto tega sporoči, da so predogledi izklopljeni.
explorer-preview-hint = Podokno za predogled v Raziskovalcu (Alt+P) prikaže vsebino izbranega arhiva, tudi kadar to vrsto odpira druga aplikacija.
explorer-preview-check = Prikaži vsebino arhiva v podoknu za predogled
explorer-preview-skipped = { $count ->
    [1] { $types } ohrani predogled iz druge aplikacije.
    [2] { $types } ohranita predogled iz druge aplikacije.
    [one] { $types } ohranijo predogled iz druge aplikacije.
    [two] { $types } ohranijo predogled iz druge aplikacije.
    [few] { $types } ohranijo predogled iz druge aplikacije.
   *[other] { $types } ohranijo predogled iz druge aplikacije.
}
menu-item-open = Odpri z BeeZip
menu-item-open-folder = Odpri kot mapo
menu-item-extract-here = Ekstrahiraj sem
menu-item-extract-folder = Ekstrahiraj v »a\«
menu-item-extract-to = Ekstrahiraj v …
menu-item-test = Preizkusi arhiv
menu-item-close-folder = Zapri (v odprti mapi)
menu-item-add-zip = Dodaj v »a.zip«
menu-item-add-bhive = Dodaj v »a.bhive«
menu-item-add-7z = Dodaj v »a.7z«
menu-item-add-tar-zst = Dodaj v »a.tar.zst«
menu-item-compress-to = Stisni v …

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Odpiranje tega arhiva z njegovim geslom potrebuje { $need } GB pomnilnika, kar je več kot polovica od { $total } GB v tem računalniku. Drugi programi se lahko upočasnijo, dokler odpiranje ne bo končano.
memory-question-ask = Ali želite porabiti toliko pomnilnika?
memory-use = Porabi ga
memory-dont = Ne odpri ga
update-store = Trgovina Microsoft Store posodablja to kopijo aplikacije BeeZip.
update-not-built = Ta izdaja aplikacije BeeZip ne išče posodobitev.
update-off = Iskanje posodobitev je izklopljeno v nastavitvah.
update-portable = Prenosna kopija aplikacije BeeZip ne namešča posodobitev: novo različico prenesite s pasice.
update-none = Ni posodobitve za namestitev: najprej preverite, ali so na voljo posodobitve.
# { $error } is the updater's own message, in English.
update-download-failed = Posodobitve na različico { $version } ni bilo mogoče prenesti: { $error }
update-install-failed = Posodobitve na različico { $version } ni bilo mogoče namestiti: { $error }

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

encoding-auto = Samodejno: UTF-8, sicer kodna stran sistema Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, ZDA (437)
encoding-cp850 = DOS, zahodna Evropa (850)
encoding-cp852 = DOS, srednja Evropa (852)
encoding-cp866 = DOS, cirilica (866)
encoding-cp932 = Japonščina, Shift-JIS (932)
encoding-euc-jp = Japonščina, EUC-JP
encoding-cp936 = Poenostavljena kitajščina, GBK (936)
encoding-gb18030 = Poenostavljena kitajščina, GB18030
encoding-cp950 = Tradicionalna kitajščina, Big5 (950)
encoding-cp949 = Korejščina (949)
encoding-cp874 = Tajščina (874)
encoding-cp1250 = Windows, srednja Evropa (1250)
encoding-cp1251 = Windows, cirilica (1251)
encoding-cp1252 = Windows, zahodna Evropa (1252)
encoding-cp1253 = Windows, grščina (1253)
encoding-cp1254 = Windows, turščina (1254)
encoding-cp1255 = Windows, hebrejščina (1255)
encoding-cp1256 = Windows, arabščina (1256)
encoding-cp1257 = Windows, baltski jeziki (1257)
encoding-cp1258 = Windows, vietnamščina (1258)
encoding-koi8-r = Cirilica, KOI8-R
encoding-koi8-u = Cirilica, KOI8-U
encoding-iso-8859-1 = Latinica 1 (ISO 8859-1)
encoding-iso-8859-2 = Latinica 2 (ISO 8859-2)
encoding-iso-8859-5 = Cirilica (ISO 8859-5)
encoding-iso-8859-7 = Grščina (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Elementa { $name } ni mogoče prebrati: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Izvaja se { $count } opravilo. Ali ga želite preklicati in končati?
    [two] Izvajata se { $count } opravili. Ali ju želite preklicati in končati?
    [few] Izvajajo se { $count } opravila. Ali jih želite preklicati in končati?
   *[other] Izvaja se { $count } opravil. Ali jih želite preklicati in končati?
}
close-guard-close-question = { $count ->
    [one] Izvaja se { $count } opravilo. Ali ga želite preklicati in zapreti okno?
    [two] Izvajata se { $count } opravili. Ali ju želite preklicati in zapreti okno?
    [few] Izvajajo se { $count } opravila. Ali jih želite preklicati in zapreti okno?
   *[other] Izvaja se { $count } opravil. Ali jih želite preklicati in zapreti okno?
}
close-guard-quit = Prekliči in končaj
close-guard-close = Prekliči in zapri
close-guard-keep-working = Nadaljuj z delom

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Branje { $name }
job-adding = Dodajanje { $name }
job-deleting = Brisanje { $name }
job-exporting = Izvažanje { $name }
job-making = Ustvarjanje ključa { $name }

## Buttons many dialogs share.

dialog-done = Končano
dialog-cancel = Prekliči
dialog-close = Zapri
dialog-browse = Prebrskaj …
dialog-dismiss = Opusti

## A tab's name encoding.

encoding-as-settings = Kot v nastavitvah
encoding-hint = Za imena, ki jih arhiv shrani kot bajte: datoteke zip brez zastavice UTF-8 in arhivi tar. Če so imena videti napačna, izberite drugo kodiranje.
encoding-title = Kodiranje imen za arhiv { $name }
encoding-read-as = Beri imena kot

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Izklopljeno
recovery-amount-suggested = { $amount } (predlagano)
# { $run } is a size: "31.2 MiB".
recovery-mends = popravilo do { $places ->
    [one] { $places } poškodovanega mesta
    [two] { $places } poškodovanih mest
    [few] { $places } poškodovanih mest
   *[other] { $places } poškodovanih mest
} ali { $run } zapored
recovery-mends-each-part = popravilo do { $places ->
    [one] { $places } poškodovanega mesta
    [two] { $places } poškodovanih mest
    [few] { $places } poškodovanih mest
   *[other] { $places } poškodovanih mest
} ali { $run } zapored v vsakem od njegovih { $parts ->
    [one] { $parts } dela
   *[other] { $parts } delov
}
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Zadnje urejanje ni pokrito: { $size } je zapisala različica aplikacije BeeZip brez obnovitvenih podatkov.
recovery-no-damage = V tem, kar pokrivajo obnovitveni podatki, ni poškodb.
recovery-damaged-own = Poškodbe na { $count ->
    [one] { $count } mestu
    [two] { $count } mestih
    [few] { $count } mestih
   *[other] { $count } mestih
} v samih obnovitvenih podatkih
recovery-damaged = Poškodbe na { $count ->
    [one] { $count } mestu
    [two] { $count } mestih
    [few] { $count } mestih
   *[other] { $count } mestih
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; obnovitveni podatki jih lahko popravijo.
recovery-damage-too-much = { $where }: več, kot jih popravijo obnovitveni podatki (do { $places ->
    [one] { $places } mesta
    [two] { $places } mest
    [few] { $places } mest
   *[other] { $places } mest
} ali { $run } zapored).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok samih obnovitvenih podatkov
    [two] { $count } bloka samih obnovitvenih podatkov
    [few] { $count } bloki samih obnovitvenih podatkov
   *[other] { $count } blokov samih obnovitvenih podatkov
}
repair-places = { $count ->
    [one] { $count } poškodovano mesto ({ $size })
    [two] { $count } poškodovani mesti ({ $size })
    [few] { $count } poškodovana mesta ({ $size })
   *[other] { $count } poškodovanih mest ({ $size })
}
repair-places-and-own = { $places } in { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Arhiv { $name } je popravljen na mestu; obnovljeno: { $rebuilt }
repair-mended-into = Arhiv { $name } je popravljen v datoteko { $out }; obnovljeno: { $rebuilt }
repair-couldnt-mend = Arhiva { $name } ni bilo mogoče popraviti
repair-unmendable-parts = { $count ->
    [one] { $count } del z več poškodbami, kot jih popravijo obnovitveni podatki, je ostal nespremenjen
    [two] { $count } dela z več poškodbami, kot jih popravijo obnovitveni podatki, sta ostala nespremenjena
    [few] { $count } deli z več poškodbami, kot jih popravijo obnovitveni podatki, so ostali nespremenjeni
   *[other] { $count } delov z več poškodbami, kot jih popravijo obnovitveni podatki, je ostalo nespremenjenih
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Arhiv { $name } je vrnjen na različico { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = arhiv { $name } je vrnjen na različico { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Arhiva { $name } ni bilo treba popraviti: obnovitveni podatki ne najdejo poškodb
repair-not-needed = Arhiva { $name } ni bilo treba popraviti

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Geslo
slot-recovery-key = Obnovitveni ključ
slot-public-key = Javni ključ
slot-post-quantum-key = Postkvantni javni ključ
slot-rsa-certificate = Potrdilo RSA
slot-ec-p256 = Potrdilo EC ali Ta računalnik (P-256)
slot-ec-p384 = Potrdilo EC (P-384)
slot-security-key = Varnostni ključ ali Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Ta računalnik
way-security-key = Varnostni ključ
way-ec-p256 = Potrdilo EC (P-256)

recipient-empty = Prilepite javni ključ ali vnesite ime stika.
recipient-private-key = To je zasebni ključ: kdor ga ima, lahko odpre vse, kar ta ključ odpre. Namesto tega prilepite javni ključ (age1…).
recipient-signing-key = To je ključ za podpisovanje (bzsig1…): preverja podpise, arhivov pa ni mogoče šifrirati zanj.
recipient-unknown = To ni javni ključ (age1… ali age1pq1…) niti ime stika.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (vaš)

protection-only-here-this-pc = »Ta računalnik« ga odpre samo v tem računalniku. Dodajte še geslo, obnovitveni ključ, varnostni ključ ali ključ druge osebe, da ga bo mogoče odpreti tudi drugje.
protection-only-here-hello = Windows Hello ga odpre samo v tem računalniku. Dodajte še geslo, obnovitveni ključ, varnostni ključ ali ključ druge osebe, da ga bo mogoče odpreti tudi drugje.
protection-only-here-both = »Ta računalnik« in Windows Hello ga odpreta samo v tem računalniku. Dodajte še geslo, obnovitveni ključ, varnostni ključ ali ključ druge osebe, da ga bo mogoče odpreti tudi drugje.
protection-others-could-forge = Kdor lahko odpre ta arhiv, bi lahko izdelal tudi arhiv, ki ga odpre vaše geslo.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Odporno proti kvantnim računalnikom: vsi načini odpiranja so postkvantni.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [1] Ni odporno proti kvantnim računalnikom: { $names } uporablja klasične ključe.
    [2] Ni odporno proti kvantnim računalnikom: { $names } uporabljata klasične ključe.
    [one] Ni odporno proti kvantnim računalnikom: { $names } uporabljajo klasične ključe.
    [two] Ni odporno proti kvantnim računalnikom: { $names } uporabljajo klasične ključe.
    [few] Ni odporno proti kvantnim računalnikom: { $names } uporabljajo klasične ključe.
   *[other] Ni odporno proti kvantnim računalnikom: { $names } uporabljajo klasične ključe.
}

recovery-key-length = Obnovitveni ključ ima 48 števk; ta jih ima { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Skupina { $group } ({ $digits }) vsebuje tipkarsko napako.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Približno { $bits ->
    [one] { $bits } bit
    [two] { $bits } bita
    [few] { $bits } biti
   *[other] { $bits } bitov
}: zelo šibko, ugane se v trenutku.
strength-weak = Približno { $bits ->
    [one] { $bits } bit
    [two] { $bits } bita
    [few] { $bits } biti
   *[other] { $bits } bitov
}: šibko. Štiri naključne besede ali več so varnejše.
strength-good = Približno { $bits ->
    [one] { $bits } bit
    [two] { $bits } bita
    [few] { $bits } biti
   *[other] { $bits } bitov
}: dobro.
strength-strong = Približno { $bits ->
    [one] { $bits } bit
    [two] { $bits } bita
    [few] { $bits } biti
   *[other] { $bits } bitov
}: močno.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Preverjanje funkcije Windows Projected File System
folders-turning-on-projfs = Vklapljanje funkcije Windows Projected File System
folders-extracting-into = Ekstrahiranje arhiva { $name } v mapo
folders-opening-as = Odpiranje arhiva { $name } kot mape
folders-opening = Odpiranje { $name }
folders-closing = Zapiranje { $name }
folders-pick-title = Odpri kot mapo
folders-left-out-links = { $count ->
    [one] { $count } povezava
    [two] { $count } povezavi
    [few] { $count } povezave
   *[other] { $count } povezav
}
folders-left-out-names = { $count ->
    [one] { $count } ime, ki ga Windows ne more hraniti
    [two] { $count } imeni, ki ju Windows ne more hraniti
    [few] { $count } imena, ki jih Windows ne more hraniti
   *[other] { $count } imen, ki jih Windows ne more hraniti
}
folders-left-out-unsafe = { $count ->
    [one] { $count } nevarna pot
    [two] { $count } nevarni poti
    [few] { $count } nevarne poti
   *[other] { $count } nevarnih poti
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Ni prikazano: { $list }
    [two] Ni prikazano: { $list }
    [few] Ni prikazano: { $list }
   *[other] Ni prikazano: { $list }
}
folders-open-already = Bil je že odprt v { $path }
folders-opened-copy = Kopija, ekstrahirana v { $path }; »Zapri« jo odstrani
folders-opened-in = V { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Arhiv { $name } je odprt kot kopija
folders-open-as-folder = Arhiv { $name } je odprt kot mapa
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [1] { $whose ->
        [added] datoteka, ki ste jo dodali
        [changed] datoteka, ki ste jo spremenili
       *[both] datoteka, ki ste jo dodali ali spremenili
    }
    [one] { $whose ->
        [added] { $count } datoteka, ki ste jo dodali
        [changed] { $count } datoteka, ki ste jo spremenili
       *[both] { $count } datoteka, ki ste jo dodali ali spremenili
    }
    [two] { $whose ->
        [added] { $count } datoteki, ki ste ju dodali
        [changed] { $count } datoteki, ki ste ju spremenili
       *[both] { $count } datoteki, ki ste ju dodali ali spremenili
    }
    [few] { $whose ->
        [added] { $count } datoteke, ki ste jih dodali
        [changed] { $count } datoteke, ki ste jih spremenili
       *[both] { $count } datoteke, ki ste jih dodali ali spremenili
    }
   *[other] { $whose ->
        [added] { $count } datotek, ki ste jih dodali
        [changed] { $count } datotek, ki ste jih spremenili
       *[both] { $count } datotek, ki ste jih dodali ali spremenili
    }
}
# { $subject } is the phrase above.
folders-added-put = Vstavljeno v { $archive }: { $subject }
folders-added-moved = Premaknjeno v { $folder }: { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Premaknjeno v { $folder } namesto v { $archive }: { $subject }. Razlog: { $why }
folders-added-deleted = Izbrisano: { $subject }
folders-closed = Zaprto: { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Zaprto: { $name }. { $line }
folders-closed-unchanged = Zaprto: { $name }, vendar se arhiv ni spremenil
folders-added-question = { $count ->
    [one] { $whose ->
        [added] V tej mapi je { $count } datoteka, ki ste jo dodali. Zapiranje odstrani mapo.
        [changed] V tej mapi je { $count } datoteka, ki ste jo spremenili. Zapiranje odstrani mapo.
       *[both] V tej mapi je { $count } datoteka, ki ste jo dodali ali spremenili. Zapiranje odstrani mapo.
    }
    [two] { $whose ->
        [added] V tej mapi sta { $count } datoteki, ki ste ju dodali. Zapiranje odstrani mapo.
        [changed] V tej mapi sta { $count } datoteki, ki ste ju spremenili. Zapiranje odstrani mapo.
       *[both] V tej mapi sta { $count } datoteki, ki ste ju dodali ali spremenili. Zapiranje odstrani mapo.
    }
    [few] { $whose ->
        [added] V tej mapi so { $count } datoteke, ki ste jih dodali. Zapiranje odstrani mapo.
        [changed] V tej mapi so { $count } datoteke, ki ste jih spremenili. Zapiranje odstrani mapo.
       *[both] V tej mapi so { $count } datoteke, ki ste jih dodali ali spremenili. Zapiranje odstrani mapo.
    }
   *[other] { $whose ->
        [added] V tej mapi je { $count } datotek, ki ste jih dodali. Zapiranje odstrani mapo.
        [changed] V tej mapi je { $count } datotek, ki ste jih spremenili. Zapiranje odstrani mapo.
       *[both] V tej mapi je { $count } datotek, ki ste jih dodali ali spremenili. Zapiranje odstrani mapo.
    }
}
folders-item-changed = { $name } (spremenjeno)
folders-item-gone = { $name } (izbrisano)
folders-close-title = Zapri mapo
folders-none-open = Noben arhiv ni odprt kot mapa.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Mapa { $name } je ostala odprta, ko se je BeeZip ali Windows nazadnje ustavil, zdaj pa je zaprta. Datoteke, ki ste jih dodali ali spremenili, so v { $where }.
folders-cleaned-several = { $count ->
    [one] { $count } mapa je ostala odprta, ko se je BeeZip ali Windows nazadnje ustavil, zdaj pa je zaprta. Datoteke, ki ste jih dodali ali spremenili, so v { $where }.
    [two] { $count } mapi sta ostali odprti, ko se je BeeZip ali Windows nazadnje ustavil, zdaj pa sta zaprti. Datoteke, ki ste jih dodali ali spremenili, so v { $where }.
    [few] { $count } mape so ostale odprte, ko se je BeeZip ali Windows nazadnje ustavil, zdaj pa so zaprte. Datoteke, ki ste jih dodali ali spremenili, so v { $where }.
   *[other] { $count } map je ostalo odprtih, ko se je BeeZip ali Windows nazadnje ustavil, zdaj pa so zaprte. Datoteke, ki ste jih dodali ali spremenili, so v { $where }.
}
folders-cleaned-one = Mapa je ostala odprta, ko se je BeeZip ali Windows nazadnje ustavil, zdaj pa je zaprta. Datoteke, ki ste jih dodali ali spremenili, so v { $where }.
folders-kept-title = Datoteke, ki ste jih dodali ali spremenili, so ohranjene

job-extracting = Ekstrahiranje arhiva { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Ekstrahiranje { $what } iz arhiva { $name }
job-extracting-items-from = { $count ->
    [one] Ekstrahiranje { $count } elementa iz arhiva { $name }
    [two] Ekstrahiranje { $count } elementov iz arhiva { $name }
    [few] Ekstrahiranje { $count } elementov iz arhiva { $name }
   *[other] Ekstrahiranje { $count } elementov iz arhiva { $name }
}
job-measuring = Merjenje arhiva { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Vlečenje iz arhiva
drag-changed-since-signed = Arhiv se je po podpisu spremenil, zato njegovih datotek ni mogoče povleči ven: če jih še vedno želite, jih ekstrahirajte tukaj.
drag-too-big = To je { $size }, kar je več kot { $cap }, kolikor sprejme vlečenje: Raziskovalec bi se nehal odzivati, dokler ne bi bilo vse ekstrahirano. Namesto tega ekstrahirajte tukaj.

## Unlocking an encrypted archive.

unlock-kept = BeeZip ohrani ta arhiv odklenjen, dokler ne zaprete njegovega zavihka, in nikoli ne shrani tega, kar vnesete.

job-opening = Odpiranje { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Posodabljanje { $what } v arhivu { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Ključ za podpisovanje BeeZip (ML-DSA-65 in Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algoritem, ki ga BeeZip ne pozna
# Whom a signature is from, inside the lines below.
signer-you = { $name } (vi)
signer-expired = { $name }, čigar potrdilo je poteklo
signer-revoked = { $name }, čigar potrdilo je bilo preklicano
signer-unknown = neznan podpisnik
signer-own-key = { $name } (vaš ključ za podpisovanje)
signer-certificate = { $subject } (potrdilo)
signatures-changed = Spremenjeno po podpisu
signatures-unchecked = { $count ->
    [1] Podpisano, vendar podpisa ni bilo mogoče preveriti
    [one] Podpisano, vendar podpisov ni bilo mogoče preveriti
    [two] Podpisano, vendar podpisov ni bilo mogoče preveriti
    [few] Podpisano, vendar podpisov ni bilo mogoče preveriti
   *[other] Podpisano, vendar podpisov ni bilo mogoče preveriti
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Podpisano: { $signers }
signatures-signed-by-unchecked = { $count ->
    [one] Podpisano: { $signers }; še { $count } podpisa ni bilo mogoče preveriti
    [two] Podpisano: { $signers }; še { $count } podpisov ni bilo mogoče preveriti
    [few] Podpisano: { $signers }; še { $count } podpisov ni bilo mogoče preveriti
   *[other] Podpisano: { $signers }; še { $count } podpisov ni bilo mogoče preveriti
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] Odstranjen bo tudi njegov podpis. BeeZip nato ponudi, da ga znova podpiše z vašim ključem { $keys }.
    [one] Odstranjen bo tudi njegov { $count } podpis. BeeZip nato ponudi, da ga znova podpiše z vašim ključem { $keys }.
    [two] Odstranjena bosta tudi njegova { $count } podpisa. BeeZip nato ponudi, da ga znova podpiše z vašim ključem { $keys }.
    [few] Odstranjeni bodo tudi njegovi { $count } podpisi. BeeZip nato ponudi, da ga znova podpiše z vašim ključem { $keys }.
   *[other] Odstranjenih bo tudi njegovih { $count } podpisov. BeeZip nato ponudi, da ga znova podpiše z vašim ključem { $keys }.
}
signatures-dropped = { $count ->
    [1] Odstranjen bo tudi njegov podpis: znova ga lahko podpiše samo njegov podpisnik.
    [one] Odstranjen bo tudi njegov { $count } podpis: znova ga lahko podpišejo samo njegovi podpisniki.
    [two] Odstranjena bosta tudi njegova { $count } podpisa: znova ga lahko podpišejo samo njegovi podpisniki.
    [few] Odstranjeni bodo tudi njegovi { $count } podpisi: znova ga lahko podpišejo samo njegovi podpisniki.
   *[other] Odstranjenih bo tudi njegovih { $count } podpisov: znova ga lahko podpišejo samo njegovi podpisniki.
}

keys-reading = Branje vaših ključev
certificates-reading = Branje vaših potrdil
certificate-expired-warning = njegovo potrdilo je poteklo, kar pa ne preprečuje odpiranja arhiva
certificate-untrusted-warning = sistem ne zaupa njegovemu potrdilu, kar pa ne preprečuje odpiranja arhiva

## Changing an archive.

edit-earlier-version = Starejša različica je samo za branje.
edit-reading = Branje arhiva …
delete-question-one = Ali želite izbrisati { $name } iz arhiva { $archive }?
delete-question = { $count ->
    [one] Ali želite izbrisati { $count } element iz arhiva { $archive }?
    [two] Ali želite izbrisati { $count } elementa iz arhiva { $archive }?
    [few] Ali želite izbrisati { $count } elemente iz arhiva { $archive }?
   *[other] Ali želite izbrisati { $count } elementov iz arhiva { $archive }?
}
rename-empty = Ime ne sme biti prazno.
rename-separator = Ime ne sme vsebovati znakov / ali \.
rename-dots = Ime ne sme biti { $name }.

## The Open dialog's file types.

filter-archives = Arhivi
filter-all-files = Vse datoteke

## The main window.

app-not-archive = Element { $name } ni arhiv
app-not-archive-pack = BeeZip ga lahko zapakira v nov arhiv: spustite ga na okno.
app-open-title = Odpri arhiv
app-opening = Odpiranje
app-update-title = Posodobi iz mape
app-recovery-data-title = Dodaj obnovitvene podatke
app-recovery-data-not-now = V arhiv { $name } zdaj ni mogoče dodati obnovitvenih podatkov.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Obnovitvene podatke ima lahko samo .bhive; arhiv { $name } je v obliki { $format }.
app-still-reading = Arhiv { $name } se še bere.
app-protection-title = Kdo lahko odpre to
app-protection-earlier = { $name } je starejša različica: kdo lahko odpre arhiv, spremenite na njegovem lastnem zavihku.
app-protection-not-encrypted = { $name } ni šifriran arhiv .bhive: nima načinov odpiranja, ki bi jih lahko spremenili.
app-sign-title = Podpiši
app-sign-not-now = Arhiva { $name } zdaj ni mogoče podpisati.
app-sign-only-bhive = Podpisati je mogoče samo .bhive; arhiv { $name } je v obliki { $format }.
app-drop-cant-edit = Arhiva { $name } ni mogoče urejati: spustite, da datoteke zapakirate v nov arhiv
app-drop-add = Spustite, da dodate v arhiv { $name }
app-drop-open = Spustite arhiv, da ga odprete, ali datoteke, da jih zapakirate

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Odpri arhiv …
palette-open-as-folder = Odpri arhiv kot mapo …
palette-new = Nov arhiv …
palette-extract = Ekstrahiraj { $name } …
palette-test = Preizkusi { $name }
palette-open-folder = Odpri { $name } kot mapo
palette-add-files = Dodaj datoteke v { $name } …
palette-add-folder = Dodaj mapo v { $name } …
palette-update = Posodobi { $name } iz mape …
palette-rename = Preimenuj v arhivu { $name }
palette-delete = Izbriši izbrano iz arhiva { $name }
palette-convert = Pretvori { $name } …
palette-info = Podatki o arhivu { $name }
palette-encoding = Kodiranje imen za arhiv { $name } …
palette-protection = Kdo lahko odpre { $name } …
palette-sign = Podpiši { $name } …
palette-recovery-data = Dodaj obnovitvene podatke v { $name } …
palette-repair = Popravi { $name } …
palette-close = Zapri { $name }
palette-bench = Preizkusi zmogljivost kodekov …
palette-settings = Nastavitve …
palette-about = O aplikaciji BeeZip

job-testing = Preizkušanje arhiva { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Dodaj datoteke v { $name }
browser-pick-folder-title = Dodaj mapo v { $name }
browser-test-damaged = Arhiv { $name } je poškodovan
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Vsi vnosi so še berljivi.
browser-test-ok = Arhiv { $name } je v redu
browser-test-checked = { $count ->
    [one] Preverjeno: { $count } vnos, { $size }.
    [two] Preverjeno: { $count } vnosa, { $size }.
    [few] Preverjeno: { $count } vnosi, { $size }.
   *[other] Preverjeno: { $count } vnosov, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Pot
browser-up = Navzgor za eno mapo
browser-up-title = Navzgor za eno mapo (Backspace)
browser-listing-cancelled = Izpisovanje je bilo preklicano.
browser-couldnt-open = Arhiva { $name } ni bilo mogoče odpreti
browser-list-again = Znova izpiši
browser-open-left = Odpri, kar je ostalo
browser-open-left-hint = Konec tega arhiva manjka. BeeZip lahko vseeno izpiše in ekstrahira datoteke iz tega, kar je na voljo.
browser-opening = Odpiranje { $name } …
browser-extract-title = Ekstrahiraj (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Ekstrahiraj { $count } element
    [two] Ekstrahiraj { $count } elementa
    [few] Ekstrahiraj { $count } elemente
   *[other] Ekstrahiraj { $count } elementov
}
browser-extract-all = Ekstrahiraj vse
browser-test-title = Preizkusi celovitost arhiva
browser-test = Preizkusi
browser-open-folder = Odpri kot mapo
browser-open-folder-title = Odpri kot mapo: Raziskovalec prikaže datoteke arhiva, odpre pa jih lahko vsak program
browser-info = Podatki o arhivu
browser-add-files = Dodaj datoteke …
browser-add-folder = Dodaj mapo …
browser-update = Posodobi iz mape …
browser-rename = Preimenuj
browser-rename-title = Preimenuj (F2)
browser-delete = Izbriši
browser-delete-title = Izbriši (Del)
browser-convert = Pretvori …
browser-convert-title = Pretvori v drugo obliko …
browser-sign = Podpiši …
browser-sign-title = Podpiši ali odstrani podpise …
browser-resize-tree = Spremeni velikost drevesa map
browser-resize-preview = Spremeni velikost predogleda
browser-items = { $count ->
    [one] { $count } element
    [two] { $count } elementa
    [few] { $count } elementi
   *[other] { $count } elementov
}
browser-selected = Izbrano: { $count }
browser-version-of = Različica { $version } od { $versions }, samo za branje
browser-version = Različica { $version }, samo za branje
browser-cut-short = Zadnje urejanje je bilo prekinjeno
browser-missing-volumes = Niso vsi zvezki tukaj
browser-short-volumes = Niso vsi zvezki celi
browser-incomplete = Nepopoln: prikazano je, kar je ostalo
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Ni mogoče urejati: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, stisnjeno na { $packed }{ $encrypted ->
    [yes] , šifrirano
   *[no] { "" }
}{ $solid ->
    [yes] , neprekinjeno
   *[no] { "" }
}

job-listing = Izpisovanje vsebine arhiva { $name }
job-compacting = Strnjevanje arhiva { $name }
job-repairing = Popravljanje arhiva { $name }
job-reading-versions = Branje različic arhiva { $name }

## An archive's info.

info-reading = Branje …
info-format = Oblika
info-version = Različica
# After the version: "3 of 5, read-only".
info-read-only = , samo za branje
info-levels = Ravni
info-entries = Vnosi
info-entries-value = { $entries }: { $files ->
    [one] { $files } datoteka
    [two] { $files } datoteki
    [few] { $files } datoteke
   *[other] { $files } datotek
}, { $dirs ->
    [one] { $dirs } mapa
    [two] { $dirs } mapi
    [few] { $dirs } mape
   *[other] { $dirs } map
}, { $links ->
    [one] { $links } povezava
    [two] { $links } povezavi
    [few] { $links } povezave
   *[other] { $links } povezav
}
info-size = Velikost
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, stisnjeno na { $packed } ({ $ratio })
info-methods = Metode
info-encryption = Šifriranje
# { $names } is yes when the names are encrypted too.
info-encryption-none = Brez
info-encryption-some = Nekateri vnosi{ $names ->
    [yes] , tudi imena
   *[no] { "" }
}
info-encryption-all = Vsi vnosi{ $names ->
    [yes] , tudi imena
   *[no] { "" }
}
info-solid = Neprekinjeno
info-solid-blocks = { $solid ->
    [yes] Da
   *[no] Ne
} ({ $count ->
    [one] { $count } blok
    [two] { $count } bloka
    [few] { $count } bloki
   *[other] { $count } blokov
})
info-yes = Da
info-no = Ne
info-sfx = Samorazširljiv
info-volumes = Zvezki
info-missing-volumes = Manjkajoči zvezki
info-missing-volumes-hint = Datotek, katerih bajti so vsaj deloma v njih, ni mogoče ekstrahirati. Ostale je mogoče.
info-short-volumes = Prirezani zvezki
info-short-volumes-hint = Datotek, katerih bajti so vsaj deloma za koncem teh zvezkov, ni mogoče ekstrahirati. Ostale je mogoče.
info-locked = Zaklenjeno
info-locked-value = Da, pred spremembami
info-recovery-record = Zapis za obnovitev
info-comment = Komentar
info-note = Opomba

## A .bhive's versions, in its info.

versions-of = { $version } od { $versions }
versions-repair-question = Ali želite popraviti arhiv { $name }?
versions-repair-body = Urejanje arhiva je bilo prekinjeno. BeeZip ga vrne na različico { $version }, zadnjo dokončano, kakršen je bil pred tem urejanjem. Kar je urejanje zapisalo, se izgubi.
versions-repair-body-size = Urejanje arhiva je bilo prekinjeno. BeeZip ga vrne na različico { $version }, zadnjo dokončano, kakršen je bil pred tem urejanjem. Kar je urejanje zapisalo ({ $size }), se izgubi.
versions-repair = Popravi
versions-repair-button = Popravi …
versions-cut-short = Urejanje arhiva { $name } je bilo prekinjeno.
versions-cut-short-shown = BeeZip prikazuje različico { $version }, zadnjo dokončano. Podatke ({ $size }), ki jih je urejanje pustilo za njo, je mogoče odrezati.
versions-cut-short-shown-earlier = BeeZip prikazuje različico { $version }, zadnjo dokončano. Podatke ({ $size }), ki jih je urejanje pustilo za njo, je mogoče odrezati. Če ga želite popraviti, odprite lastni zavihek arhiva.
versions-title = Različice
versions-description = Vsako urejanje doda podatke v datoteko in ohrani prejšnjo različico, ki jo je mogoče odpreti samo za branje, dokler arhiva ne strnete.
versions-written = Zapisano
versions-signed = Podpisano
versions-open = Odpri
versions-current = (trenutna)
versions-not-recorded = Ni zabeleženo
versions-shown-here = Prikazano tukaj
versions-open-current = Odpri trenutno različico
versions-open-version = Odpri različico { $version }
versions-open-version-title = Odpri različico { $version } samo za branje v zavihku
versions-earlier-use = Starejše različice porabijo
versions-compact = Strni …
compact-title = Ali želite strniti arhiv { $name }?
compact-description = BeeZip ga znova zapiše brez tega, kar uporabljajo samo njegove starejše različice. Različic, ki jih ne ohrani, pozneje ni mogoče odpreti.
compact-description-size = BeeZip ga znova zapiše brez tega, kar uporabljajo samo njegove starejše različice ({ $size }, če ne ohrani nobene). Različic, ki jih ne ohrani, pozneje ni mogoče odpreti.
compact = Strni
compact-keep = Starejše različice, ki naj ostanejo
compact-keep-none = Ostane samo trenutna različica.
compact-keep-some = { $count ->
    [1] Ostane trenutna različica in tista pred njo.
    [one] Ostane trenutna različica in { $count } različica pred njo.
    [two] Ostane trenutna različica in { $count } različici pred njo.
    [few] Ostane trenutna različica in { $count } različice pred njo.
   *[other] Ostane trenutna različica in { $count } različic pred njo.
}
compact-recovery-own = Ohrani obstoječe: { $amount }
compact-recovery-none = Brez, kot zdaj
compact-recovery-off = Izklopljeno: izpusti jih
compact-recovery-off-hint = Strnjeni arhiv jih nima.
compact-recovery-own-hint = En blok za celoten strnjeni arhiv, v obstoječi količini.

## The tab strip.

tabs-label = Odprti arhivi
tabs-open = Odpri
tabs-open-title = Odpri arhiv (Ctrl+O)
tabs-new = Nov arhiv
tabs-new-title = Nov arhiv (Ctrl+N)
tabs-commands = Ukazi
tabs-commands-title = Vsi ukazi (Ctrl+K)

## The entry list's columns.

column-name = Ime
column-size = Velikost
column-packed = Stisnjeno
column-modified = Spremenjeno
column-method = Metoda
column-crc = CRC
column-encrypted = Šifrirano
column-name-sort = Razvrsti po imenu
column-size-sort = Razvrsti po velikosti
column-packed-sort = Razvrsti po stisnjeni velikosti
column-modified-sort = Razvrsti po datumu spremembe
column-method-sort = Razvrsti po metodi
column-crc-sort = Razvrsti po CRC
column-encrypted-sort = Razvrsti po šifriranju
# { $share } is a percentage: "36%".
entries-packed-share = { $share } njegove velikosti
entries-loading = Nalaganje

## The folder tree.

tree-label = Mape
tree-open = Pokaži vsebino mape { $name }
tree-close = Skrij vsebino mape { $name }
tree-failed = Vsebine te mape ni bilo mogoče izpisati.

job-planning = Načrtovanje ekstrahiranja arhiva { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Kot v nastavitvah: { $value }

## The extract dialog.

extract-title = Ekstrahiraj { $name }
extract = Ekstrahiraj
extract-to-title = Ekstrahiraj v
extract-show-plan = Pokaži načrt
extract-changed-since-signed = Arhiv { $name } se je po podpisu spremenil: to, kar ekstrahirate, morda ni tisto, kar je ustvaril podpisnik.
extract-anyway = Vseeno ekstrahiraj
extract-destination = Cilj
extract-smart = V mapo z imenom arhiva, če vsebuje več kot en element
extract-all-entries = Vsi vnosi
extract-selected-none = Izbrani vnosi (ni izbranih)
extract-selected = Izbrani vnosi ({ $count })
extract-existing = Obstoječe datoteke
extract-overwrite-ask = Vprašaj vsakič
extract-overwrite-always = Zamenjaj
extract-overwrite-newer = Zamenjaj, če je kopija v arhivu novejša
extract-overwrite-rename = Ohrani obe (preimenuj novo)
extract-overwrite-never = Preskoči
extract-password-hint = Samo za šifrirane vnose.
extract-strip = Odstrani mape
extract-strip-hint = Iz vsake poti odstrani toliko začetnih map.
extract-links = Ustvari simbolne povezave, ki ostanejo znotraj cilja
extract-plan-empty = Nič ne bi bilo ekstrahirano.
extract-plan = { $count ->
    [one] Zapisan bi bil { $count } vnos:
    [two] Zapisana bi bila { $count } vnosa:
    [few] Zapisani bi bili { $count } vnosi:
   *[other] Zapisanih bi bilo { $count } vnosov:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (preskočeno: { $why })

job-converting = Pretvarjanje arhiva { $name } v { $output }
job-creating = Ustvarjanje arhiva { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Brez
level-name-fast = Hitro
level-name-balanced = Uravnoteženo
level-name-high = Visoko
level-name-max = Največ
level-note-none = Brez stiskanja
level-note-fast = zstd 3: najhitrejše
level-note-balanced = zstd 6: hitro in majhno
level-note-high = LZMA2: manjše, precej počasnejše
level-note-max = LZMA2: najmanjše, najpočasnejše
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } je najhitrejša, { $max } stisne najbolj
# { $value } is a level, or a level's name.
create-default = Privzeto: { $value }.
create-default-configured = Privzeto: { $value }, iz nastavitev.
create-recovery-hint = Omogoča, da ukaz »Popravi« obnovi poškodovane dele arhiva bajt za bajtom.
create-recovery-hint-off = Omogoča, da ukaz »Popravi« obnovi poškodovane dele arhiva bajt za bajtom. Privzeto izklopljeno.
create-recovery-hint-configured = Omogoča, da ukaz »Popravi« obnovi poškodovane dele arhiva bajt za bajtom. Privzeto: { $amount }, iz nastavitev.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (različica { $version })
convert-keep-ways = Ohrani, kdo ga lahko odpre
convert-keep-ways-count = { $count ->
    [one] Ohrani, kdo ga lahko odpre: { $count } način odpiranja
    [two] Ohrani, kdo ga lahko odpre: { $count } načina odpiranja
    [few] Ohrani, kdo ga lahko odpre: { $count } načini odpiranja
   *[other] Ohrani, kdo ga lahko odpre: { $count } načinov odpiranja
}
create-no-inputs = Dodajte datoteke ali mape, ki jih želite zapakirati.
create-no-output = Izberite, kam ga želite shraniti.
convert-drops-encryption-password = Arhiv { $name } je šifriran: novemu arhivu določite geslo ali pa njegove vnose zapišite brez gesla.
convert-drops-encryption-way = Arhiv { $name } je šifriran: novemu arhivu dodajte način odpiranja ali pa njegove vnose zapišite brez njega.
convert-drops-encryption-format = Arhiv { $name } je šifriran, oblike { $format } pa ni mogoče šifrirati: njegove vnose zapišite brez gesla ali izberite drugo obliko.
create-weaker-zip = Šifriranje zip pusti imena, velikosti in datume berljive, njegova gesla pa je mogoče hitro ugibati. Arhiv .bhive skrije vse in vsako ugibanje upočasni.
create-weaker-7z = Šifriranje 7z ne zazna spremenjenih bajtov, njegova gesla pa je mogoče hitreje ugibati. Arhiv .bhive skrije vse in vsako ugibanje upočasni.
create-use-bhive = Uporabi .bhive
inputs-add-files-title = Dodaj datoteke
inputs-add-folders-title = Dodaj mape
inputs-label = Datoteke in mape
inputs-list = Vhodi
inputs-empty = Dodajte datoteke ali mape ali jih spustite sem.
inputs-remove = Odstrani { $name }
convert-title = Pretvori { $name }
convert = Pretvori
create = Ustvari
create-instead = Datoteke gredo namesto tega v nov arhiv.
convert-source = Vir
create-save-as = Shrani kot
create-level = Raven
create-solid = Stisni datoteke skupaj: manjše, vendar je branje posamezne datoteke počasnejše
create-threads-hint = Prazno uporabi nastavitev iz konfiguracije; 0 pomeni eno na jedro.
create-password-hint = Pustite prazno, če ne želite šifriranja.
create-zipcrypto = ZipCrypto (šibko, za stara orodja)
create-encrypt-names = Šifriraj tudi imena datotek
convert-who-can-open = Kdo ga lahko odpre
convert-keeps-ways-hint = Novi arhiv se odpre tako kot arhiv { $name }. To lahko pozneje spremenite v pogovornem oknu »Kdo lahko odpre to«.
convert-new-ways = Novi načini odpiranja, izbrani spodaj
convert-decrypt = Šifrirane vnose arhiva { $name } zapiši brez gesla
convert-or-password = Ali pa zgoraj novemu arhivu določite geslo.
convert-or-way = Ali pa zgoraj novemu arhivu dodajte način odpiranja.
convert-cant-encrypt = Oblike { $format } ni mogoče šifrirati.
create-volumes = Razdeli na zvezke
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Velikost, na primer 100m, 4g ali 700MB. Prazno za eno datoteko.
create-volumes-none = Brez
create-exclude = Izpusti
create-exclude-hint = En vzorec na vrstico, na primer *.tmp ali node_modules.

job-adding-to = Dodajanje v arhiv { $name }
job-checking = Preverjanje arhiva { $name }
job-updating = Posodabljanje { $name }

## Adding files to an archive.

edit-overwrite-ask = Vprašaj vsakič
edit-overwrite-always = Zamenjaj vnos v arhivu
edit-overwrite-newer = Zamenjaj ga, če je datoteka novejša
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Ohrani oba in dodaj novega kot »ime (1)«
edit-overwrite-never = Preskoči datoteko
add-no-inputs = Dodajte datoteke ali mape, ki jih želite vstaviti vanj.
add-password-names = Vnesite geslo arhiva: njegova imena so šifrirana.
add-password-new = Vnesite geslo za nove datoteke ali pa jih ne šifrirajte.
add-names-encrypted-hint = Imena v arhivu so šifrirana, zato nove datoteke prevzamejo njegovo geslo.
add-unencrypted-hint = Nove datoteke se dodajo nešifrirane, poleg šifriranih.
add-encrypt = Šifriraj nove datoteke
add-title = Dodaj v { $name }
add = Dodaj
add-into = V mapo
add-into-hint = Mapa v arhivu; prazno za vrh. Če je ni, se ustvari.
add-into-top = Vrh arhiva
add-already-there = Že obstaja
add-already-there-hint = Ko ima arhiv vnos s potjo datoteke.
add-method-hint = Za nove datoteke.
add-level-whole = Celoten arhiv se znova stisne na tej ravni.
add-level-own = Lastna raven arhiva, { $level }.
add-protection = Zaščita
add-protection-hint = Nove datoteke so šifrirane kot ostale in odprejo jih isti načini odpiranja. Če želite spremeniti, kdo ga lahko odpre, uporabite »Kdo lahko odpre to«.
add-drops-signatures = { $count ->
    [1] Dodajanje spremeni njegovo vsebino, zato bo njegov podpis odstranjen. Tukaj ga znova podpišite.
    [one] Dodajanje spremeni njegovo vsebino, zato bo njegov { $count } podpis odstranjen. Tukaj ga znova podpišite.
    [two] Dodajanje spremeni njegovo vsebino, zato bosta njegova { $count } podpisa odstranjena. Tukaj ga znova podpišite.
    [few] Dodajanje spremeni njegovo vsebino, zato bodo njegovi { $count } podpisi odstranjeni. Tukaj ga znova podpišite.
   *[other] Dodajanje spremeni njegovo vsebino, zato bo njegovih { $count } podpisov odstranjenih. Tukaj ga znova podpišite.
}
add-sign-hint = Podpiši arhiv, ko so datoteke dodane.

## Updating an archive from a folder.

update-title = Posodobi { $name } iz mape
update-no-folder = Izberite mapo, iz katere ga želite posodobiti.
update-nothing = Ni česa posodobiti: arhiv se ujema z mapo.
update-new = Novo
update-changed = Spremenjeno
update-unchanged = Nespremenjeno
update-gone = Ni več
update-description = Nove datoteke se dodajo, spremenjene pa zamenjajo. Preostanka arhiva se ne dotakne.
update = Posodobi
update-folder = Mapa
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Datoteke mape so v arhivu pod { $path }/, kot jih shrani »Dodaj mapo«.
update-folder-placeholder = Mapa na disku
update-into-hint = Mapa v arhivu, v katero je bila dodana; prazno za vrh.
update-changes = Spremembe
update-remove = Odstrani datoteke, ki jih ni več
update-content = Primerjaj vsebino (počasneje)
update-content-hint = Datoteka, katere bajti se razlikujejo, je spremenjena.
update-time-hint = Datoteka, katere velikost ali čas spremembe se razlikuje, je spremenjena.
update-protection-hint = Nove datoteke so šifrirane kot ostale in odprejo jih isti načini odpiranja.
update-drops-signatures = { $count ->
    [1] Posodabljanje spremeni njegovo vsebino, zato bo njegov podpis odstranjen. Tukaj ga znova podpišite.
    [one] Posodabljanje spremeni njegovo vsebino, zato bo njegov { $count } podpis odstranjen. Tukaj ga znova podpišite.
    [two] Posodabljanje spremeni njegovo vsebino, zato bosta njegova { $count } podpisa odstranjena. Tukaj ga znova podpišite.
    [few] Posodabljanje spremeni njegovo vsebino, zato bodo njegovi { $count } podpisi odstranjeni. Tukaj ga znova podpišite.
   *[other] Posodabljanje spremeni njegovo vsebino, zato bo njegovih { $count } podpisov odstranjenih. Tukaj ga znova podpišite.
}
update-sign-hint = Podpiši arhiv, ko je posodobljen.
update-plan = Kaj bi se spremenilo
update-checking = Preverjanje arhiva { $name } …
update-more = { $count ->
    [one] Še { $count } sprememba
    [two] Še { $count } spremembi
    [few] Še { $count } spremembe
   *[other] Še { $count } sprememb
}

job-deleting-from = Brisanje iz arhiva { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Preimenovanje { $what } v arhivu { $name }

sign-again-deleting = Brisanje je odstranilo njegove podpise. Ali ga želite znova podpisati?
sign-again-renaming = Preimenovanje je odstranilo njegove podpise. Ali ga želite znova podpisati?
delete-cant-undo = Tega ni mogoče razveljaviti.
rename-question = Ali želite { $from } preimenovati v { $to }?
rename-new-name = Novo ime za { $name }

## A file opened from an archive and changed in its app.

changed-title = Datoteka { $name } je bila spremenjena
changed-question = Ali jo želite posodobiti v arhivu { $name }?

## A program opened from an archive.

run-title = Ali želite zagnati { $name } iz arhiva { $archive }?
run-description = Programi iz arhivov lahko škodijo računalniku. Windows ga najprej preveri, tako kot prenos.
run = Zaženi

folders-list = Odprte mape
folders-heading = Odprto kot mape
folders-copy-of = Kopija arhiva { $archive }
folders-open-name = Odpri { $name }
folders-open-in-explorer = Odpri { $path } v Raziskovalcu
folders-open = Odpri
folders-close-name = Zapri { $name }
folders-close-hint = Zapri: mapa izgine
folders-closing-busy = Zapiranje …
folders-offer-title = Odpri { $name } kot mapo
folders-offer-description = Windows lahko prikaže arhive kot mape s funkcijo Projected File System, ki je izbirna funkcija. Ali jo želite vklopiti? (Windows bo zahteval dovoljenje.)
folders-extract-instead = Raje ekstrahiraj
folders-turn-on = Vklopi
folders-offer-note = »Raje ekstrahiraj« postavi kopijo arhiva v mapo: zasede prostor na disku, »Zapri« pa jo odstrani.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows se mora najprej znova zagnati
folders-no-projfs-restart = Funkcija Projected File System je vklopljena in bo arhive prikazovala kot mape, ko se Windows znova zažene. BeeZip lahko namesto tega ekstrahira kopijo arhiva { $name } v mapo.
folders-no-projfs-declined-title = Funkcija Projected File System ni bila vklopljena
folders-no-projfs-declined = Windows ni dobil dovoljenja, da jo vklopi. BeeZip lahko namesto tega ekstrahira kopijo arhiva { $name } v mapo.
folders-no-projfs-unsupported-title = Ta različica sistema Windows ne more prikazati arhivov kot map
folders-no-projfs-unsupported = Funkcija Projected File System tukaj ni na voljo. BeeZip lahko namesto tega ekstrahira kopijo arhiva { $name } v mapo.
folders-no-projfs-failed-title = Funkcije Projected File System ni bilo mogoče uporabiti
folders-no-projfs-failed = BeeZip lahko namesto tega ekstrahira kopijo arhiva { $name } v mapo.
folders-copy-note = Kopija zasede prostor na disku, »Zapri« pa jo odstrani.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arhiv
folders-move-title = Premakni datoteke iz mape { $name } v
folders-close-question = Ali želite zapreti { $name }?
folders-keep = Ohrani
folders-put = Vstavi v arhiv
folders-move = Premakni …
folders-your-files = Vaše datoteke
folders-more = in še { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [1] »Ohrani« jo postavi v »{ $folder }«, poleg mape. »Premakni …« jo postavi v mapo, ki jo izberete.
    [2] »Ohrani« ju postavi v »{ $folder }«, poleg mape. »Premakni …« ju postavi v mapo, ki jo izberete.
    [one] »Ohrani« jih postavi v »{ $folder }«, poleg mape. »Premakni …« jih postavi v mapo, ki jo izberete.
    [two] »Ohrani« jih postavi v »{ $folder }«, poleg mape. »Premakni …« jih postavi v mapo, ki jo izberete.
    [few] »Ohrani« jih postavi v »{ $folder }«, poleg mape. »Premakni …« jih postavi v mapo, ki jo izberete.
   *[other] »Ohrani« jih postavi v »{ $folder }«, poleg mape. »Premakni …« jih postavi v mapo, ki jo izberete.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [1] »Vstavi v arhiv« jo vstavi v { $archive } in iz njega odstrani, kar je bilo izbrisano iz mape.
        [2] »Vstavi v arhiv« ju vstavi v { $archive } in iz njega odstrani, kar je bilo izbrisano iz mape.
        [one] »Vstavi v arhiv« jih vstavi v { $archive } in iz njega odstrani, kar je bilo izbrisano iz mape.
        [two] »Vstavi v arhiv« jih vstavi v { $archive } in iz njega odstrani, kar je bilo izbrisano iz mape.
        [few] »Vstavi v arhiv« jih vstavi v { $archive } in iz njega odstrani, kar je bilo izbrisano iz mape.
       *[other] »Vstavi v arhiv« jih vstavi v { $archive } in iz njega odstrani, kar je bilo izbrisano iz mape.
    }
   *[no] { $count ->
        [1] »Vstavi v arhiv« jo vstavi v { $archive }.
        [2] »Vstavi v arhiv« ju vstavi v { $archive }.
        [one] »Vstavi v arhiv« jih vstavi v { $archive }.
        [two] »Vstavi v arhiv« jih vstavi v { $archive }.
        [few] »Vstavi v arhiv« jih vstavi v { $archive }.
       *[other] »Vstavi v arhiv« jih vstavi v { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Pustite prazno, če ne želite gesla.
password-hide = Skrij geslo
password-show = Pokaži geslo
password-suggest = Predlagaj geslo
password-suggest-hint = Šest naključnih besed: približno 77 bitov
password-cost = Zahtevnost ugibanja
password-cost-standard = Standardno: odpiranje traja približno 0,3 s in potrebuje 1 GB pomnilnika
password-cost-strong = Močno: odpiranje traja približno 1 s in potrebuje 2 GB pomnilnika
filter-certificates = Potrdila
filter-certificates-with-keys = Potrdila s ključi
recipients-pick-title = Šifriraj za potrdila
recipients-label = Osebe in ključi
recipients-hint = Šifrirajte za javni ključ ali potrdilo neke osebe: odpre ga s svojim zasebnim ključem.
recipients-chips = Šifrirano za
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… ali age1pq1… ali ime stika
recipients-input = Javni ključ ali stik
recipients-add-contact = Dodaj stik
recipients-add-contact-option = Dodaj stik …
recipients-add-certificate = Dodaj potrdilo
recipients-add-certificate-option = Dodaj potrdilo …
certificate-file = Datoteka potrdila …
protection-recovery-key = Ustvari obnovitveni ključ: 48 števk, ki ga odprejo, ko vse drugo odpove, prikazanih samo enkrat
protection-this-pc = Dovoli, da ga odpre ta računalnik, s ključem v čipu TPM, ki ga nikoli ne zapusti
protection-pin = PIN za Ta računalnik
protection-pin-placeholder = PIN (izbirno)
protection-pin-hint = TPM ščiti PIN pred ugibanjem. Brez njega ga lahko odpre vsak, ki je v ta računalnik prijavljen kot vi.
protection-security-key = Dovoli, da ga odpre varnostni ključ: Windows bo zahteval dotik
protection-windows-hello = Dovoli, da ga odpre Windows Hello: vaš obraz, prstni odtis ali PIN, samo v tem računalniku
sign-with-pick-title = Podpiši z datoteko potrdila
sign-with = Podpiši z
sign-with-hint = Podpis pokaže, kdo ga je ustvaril in da se v njem od takrat ni nič spremenilo.
sign-with-chips = Podpisano z
sign-with-none = Ni ključev za podpisovanje: ustvarite ga v Nastavitvah
sign-with-dont = Ne podpiši
sign-with-add = Dodaj podpisnika …

job-reading-who-can-open = Branje načinov odpiranja arhiva { $name }
job-removing-way = Odstranjevanje načina odpiranja arhiva { $name }
job-adding-ways = Dodajanje načinov odpiranja arhiva { $name }
job-new-key = Ustvarjanje novega ključa za arhiv { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Ustvari nov ključ
new-key-description = Vsaka datoteka je znova zapečatena z novim ključem in vsak način odpiranja je znova zgrajen, zato kdor je obdržal stari ključ, ne more odpreti poznejših različic.
new-key-recipients = Ali želite znova zgraditi načine odpiranja teh oseb? Arhiv pove, kdo so, vendar bi to lahko spremenil kdor koli, ki je imel njegov ključ: preverite vsak ključ ali potrdilo.
new-key-recipients-list = Prejemniki
new-key-recipient-own = { $way }, vaš ključ { $name }
new-key-recipient-contact = { $way }, vaš stik { $name }
new-key-certificate = Tukaj je znano samo, komu je potrdilo izdano, kot navaja arhiv: preden ga znova zgradite, to preverite pri njegovem lastniku.
new-key-password-hint = { $count ->
    [1] Znova vnesite geslo ali novo geslo: starega ni mogoče prebrati nazaj. Pustite prazno, če želite geslo odstraniti.
    [one] Znova vnesite geslo ali novo geslo: starih ni mogoče prebrati nazaj. Arhiv ima { $count } geslo; novi ključ ima eno. Pustite prazno, če želite geslo odstraniti.
    [two] Znova vnesite geslo ali novo geslo: starih ni mogoče prebrati nazaj. Arhiv ima { $count } gesli; novi ključ ima eno. Pustite prazno, če želite geslo odstraniti.
    [few] Znova vnesite geslo ali novo geslo: starih ni mogoče prebrati nazaj. Arhiv ima { $count } gesla; novi ključ ima eno. Pustite prazno, če želite geslo odstraniti.
   *[other] Znova vnesite geslo ali novo geslo: starih ni mogoče prebrati nazaj. Arhiv ima { $count } gesel; novi ključ ima eno. Pustite prazno, če želite geslo odstraniti.
}
new-key-recovery-key = Obnovitveni ključ bo zamenjan z novim, prikazanim samo enkrat: stari bo prenehal delovati.
new-key-security-key = Vsak varnostni ključ zahteva dotik.
new-key-windows-hello = Windows Hello bo zahteval vaš obraz, prstni odtis ali PIN.
new-key-this-pc = Ta računalnik bo morda zahteval PIN.
new-key-keep-portable = Ohranite vsaj en način odpiranja, ki deluje v drugem računalniku.
who-remove-question = Ali želite iz arhiva { $name } odstraniti { $way }?
who-remove-body = Ta način arhiva ne bo več odprl. Kdor ga je odprl že prej, bi lahko obdržal njegov ključ: nov ključ ga izključi iz poznejših različic.
remove = Odstrani
who-title = Kdo lahko odpre { $name }
who-new-key-hint = Zapečati vse z novim ključem
who-new-key = Nov ključ …
who-add-to-archive = Dodaj v arhiv
who-add-way = Dodaj način odpiranja …
who-reading = Branje …
who-ways = Načini odpiranja
who-your-key = (vaš ključ { $name })
who-contact = (stik { $name })
who-this-pc-only = Samo v tem računalniku.
who-post-quantum = Postkvantno.
who-classic = Klasično: kvantni računalnik bi ga lahko odprl.
who-last-stays = Zadnji način odpiranja, ki deluje v drugem računalniku, ostane
who-resists-quantum = Odporno proti kvantnim računalnikom: vsi načini odpiranja so postkvantni.
who-doesnt-resist-quantum = Ni odporno proti kvantnim računalnikom: nekateri načini odpiranja uporabljajo klasične ključe.
who-removing-note = Odstranitev načina odpiranja ne pomeni, da je dostop preklican: kdor je arhiv odprl že prej, bi lahko obdržal njegov ključ. Nov ključ ga izključi iz poznejših različic.
who-add-password = Dodaj geslo
who-add-password-hint = Pustite prazno, če ne želite dodati gesla.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Uporabi varnostni ključ ali Windows Hello
unlock-use-this-pc = Uporabi Ta računalnik ali svoje potrdilo
unlock-use-certificate = Uporabi svoje potrdilo
unlock-use-key = Uporabi svoj ključ
unlock-use-password = Uporabi geslo
unlock-use-recovery-key = Uporabi obnovitveni ključ
unlock-note-security-key = Windows bo zahteval dotik, PIN ali vaš obraz.
unlock-note-pin = Windows bo morda zahteval PIN.
unlock-with-this-pc = Odkleni s tem računalnikom
unlock-pin-warning = Windows po več napačnih vnosih kode PIN za nekaj ur blokira TPM. Če niste prepričani, ga odprite na drug način.
unlock = Odkleni
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arhiv je šifriran.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = To ga ni odprlo: { $reason }
unlock-failed = To ga ni odprlo. Poskusite znova ali na drug način.
unlock-recovery-key-hint = 48 števk v 8 skupinah po 6.
unlock-here = V tem računalniku
unlock-elsewhere = Drugi načini odpiranja
unlock-not-here = { $way }: ni v tem računalniku
unlock-this-job = BeeZip to, kar vnesete, uporabi samo za to opravilo in tega nikoli ne shrani.

job-signing = Podpisovanje arhiva { $name }
job-removing-signatures = Odstranjevanje podpisov iz arhiva { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Obnovitveni ključ BeeZip za { $name }
recovery-key-sheet-opens = Odpre { $path }, ko vsi drugi načini odpiranja odpovejo.
recovery-key-sheet-keep-away = Kdor ga ima, lahko odpre arhiv: hranite ga na varnem, stran od arhiva.
recovery-key-sheet-keep = Kdor ga ima, lahko odpre arhiv: hranite ga na varnem.
recovery-key-copied = Kopirano. Prilepite ga na varno mesto, preden kopirate kar koli drugega.
recovery-key-no-clipboard = Do odložišča ni bilo mogoče dostopati. Izberite ključ in ga kopirajte.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } obnovitveni ključ.txt
recovery-key-saved = Shranjeno v { $path }. Datoteko hranite drugje, ne poleg arhiva.
recovery-key-saving = Shranjevanje obnovitvenega ključa
recovery-key-printed = Poslano v tiskalnik. Stran hranite na varnem.
recovery-key-title = Vaš obnovitveni ključ
recovery-key-description = Odpre { $name }, ko vsi drugi načini odpiranja odpovejo. BeeZip ga prikaže samo tokrat in ga ne hrani.
recovery-key-copy = Kopiraj
recovery-key-save = Shrani …
recovery-key-print = Natisni …
recovery-key-keep-hint = Kdor ga ima, lahko odpre arhiv. Hranite ga stran od arhiva: na papirju ali v upravitelju gesel.
recovery-key-noted = Ključ imam zapisan

## Signing a .bhive.

sign-title = Podpiši { $name }
sign-description = Podpis pokaže, kdo je ustvaril vsebino arhiva in da se od takrat ni nič spremenilo. Sprememba tega, kdo ga lahko odpre, podpise ohrani; sprememba njegovih datotek jih odstrani.
sign = Podpiši
sign-its-signatures = Njegovi podpisi
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Odstrani podpis podpisnika { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Vaši ključi, ki so ga že podpisali: { $names }.

job-adding-contact = Dodajanje { $name } med vaše stike

## A .bhive's signatures.

signature-status-valid = Veljaven
signature-status-changed = Se ne ujema: arhiv se je po podpisu spremenil
signature-status-unknown-algorithm = Ni ga bilo mogoče preveriti: algoritem, ki ga BeeZip ne pozna
signature-status-not-checked = Ni ga bilo mogoče preveriti
contact-added = { $name } je zdaj med stiki
contact-added-body = Podpisi tega stika odslej prikazujejo njegovo ime.
contact-adding = Dodajanje stika
contact-name = Ime stika
contact-name-placeholder = Ime osebe
contact-add = Dodaj med stike
signature-check-certificate = Sistem temu potrdilu ne zaupa. Preden podpisnika dodate, preverite prstni odtis potrdila, { $fingerprint }, pri podpisniku po telefonu ali osebno.
signature-check-fingerprint = Preden podpisnika dodate, preverite prstni odtis pri podpisniku po telefonu ali osebno.
signatures-title = Podpisi arhiva { $name }
signature-signed-by = Podpisnik
signature-certificate-for = Potrdilo za
signature-as-certificate-says = { $subject }, kot navaja potrdilo
signature-status = Stanje
signature-known = Znan
signature-not-known = Ne: ni vaš ključ, ključ stika ali potrdilo, ki mu sistem zaupa
signature-fingerprint = Prstni odtis
signature-certificate-fingerprint = Prstni odtis potrdila
signature-issued-by = Izdal
signature-algorithm = Algoritem
signature-algorithm-post-quantum = { $name }, postkvantni
signature-signed-at = Čas podpisa
signature-claimed = { $time }, kot trdi podpisnik: ni dokazano
signature-note = Opomba
# { $note } comes from the engine, in English.
signature-cant-add = Ni ga mogoče dodati med vaše stike: { $note }.
signature-untrusted = Sistem temu potrdilu ne zaupa. Preden zaupate temu, kar je podpisnik podpisal, pri njem preverite prstni odtis.
signature = Podpis
signature-line-certificate-for = potrdilo za { $subject }
signature-details = Podrobnosti …

job-adding-recovery-data = Dodajanje obnovitvenih podatkov v arhiv { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Arhiv { $name } je videti poškodovan. Obnovitveni podatki ga morda lahko popravijo.
damage-looks-because = Arhiv { $name } je videti poškodovan: { $message }. Obnovitveni podatki ga morda lahko popravijo.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Kar ni mogoče popraviti, je izgubljeno: { $message }.
damage-reads-in-full = Vsi vnosi so še v celoti berljivi.
damage-uncovered = Arhiv { $name } je poškodovan tam, kjer ga obnovitveni podatki ne pokrivajo.
damage-uncovered-because = Arhiv { $name } je poškodovan tam, kjer ga obnovitveni podatki ne pokrivajo: { $message }.
damage = Poškodbe
repair-button = Popravi …
damage-has-recovery-data = Ima obnovitvene podatke, ki ga morda lahko popravijo.
recovery-remove-question = Ali želite odstraniti obnovitvene podatke iz arhiva { $name }?
recovery-remove-body = BeeZip znova zapiše arhiv brez njih, tako kot pri strnjevanju. Ukaz »Popravi« potem ne more več popraviti poškodb arhiva.
recovery-none = Brez
recovery-add-button = Dodaj obnovitvene podatke …
recovery-remove-hint = Znova zapiši arhiv brez obnovitvenih podatkov
recovery-remove-button = Odstrani …
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Omogočajo { $mends }; { $before } → { $after }.
recovery-added = Obnovitveni podatki dodani v arhiv { $name }
recovery-add-title = Dodaj obnovitvene podatke v { $name }
recovery-add-description = Obnovitveni podatki omogočajo, da ukaz »Popravi« obnovi poškodovane dele arhiva bajt za bajtom. Dodajo se na konec datoteke, zato ne potrebujejo gesla, ohranijo podpise in ne dodajo različice.
recovery-adding = Dodajanje …
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Zdaj ima obnovitvene podatke: { $line }. To, kar dodate, pokriva celoten arhiv; obstoječi podatki ostanejo, dokler arhiva ne strnete.
recovery-amount = Količina
recovery-amount-hint = Delež velikosti arhiva. Več jih popravi več poškodb in datoteki doda prav toliko.

## Repairing a damaged .bhive.

repair-no-file = Izberite datoteko, v katero želite pisati.
repair-same-file = Izberite drugo datoteko ali ga popravite na mestu.
repair-lost = { $count ->
    [one] { $count } del je imel več poškodb, kot jih popravijo obnovitveni podatki, in je ostal nespremenjen: datotek z bajti v njem ni mogoče prebrati.
    [two] { $count } dela sta imela več poškodb, kot jih popravijo obnovitveni podatki, in sta ostala nespremenjena: datotek z bajti v njiju ni mogoče prebrati.
    [few] { $count } deli so imeli več poškodb, kot jih popravijo obnovitveni podatki, in so ostali nespremenjeni: datotek z bajti v njih ni mogoče prebrati.
   *[other] { $count } delov je imelo več poškodb, kot jih popravijo obnovitveni podatki, in je ostalo nespremenjenih: datotek z bajti v njih ni mogoče prebrati.
}
repair-cut-short = Urejanje arhiva je bilo prekinjeno: popravljeni arhiv je vrnjen na različico { $version }, zadnjo dokončano ({ $before } → { $after }).
repair-nothing-mended = V arhivu { $name } ni bilo mogoče popraviti ničesar.
repair-nothing-needed = V arhivu { $name } ni bilo treba popraviti ničesar.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Obnovljeno bajt za bajtom: { $rebuilt }.
repair-mended-where-it-is = Arhiv { $name } je popravljen tam, kjer je.
repair-title = Popravi { $name }
repair-showing = Prikaz popravljenega arhiva
repair-open-it = Odpri ga
repair-mended-archive-label = Popravljeni arhiv:
repair-description = BeeZip preveri arhiv glede na njegove obnovitvene podatke in obnovi, kar je poškodovano, bajt za bajtom.
repair-repairing = Popravljanje …
repair = Popravi
repair-mended-archive = Popravljeni arhiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Poleg njega, kot { $name }
repair-to-file = V drugo datoteko
repair-the-mended-archive = Popravljeni arhiv
repair-in-place = Namesto arhiva { $name }, na mestu
repair-failing-disk = Na disku, ki odpoveduje, je varnejša nova datoteka drugje.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Preklicano. Datoteke, ki jih je opravilo začelo pisati, so bile odstranjene.
job-cancelled = Preklicano.
# A line in a job's copied log.
job-log-warning = Opozorilo: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] V arhivu { $name } bi bil spremenjen { $count } vnos
    [two] V arhivu { $name } bi bila spremenjena { $count } vnosa
    [few] V arhivu { $name } bi bili spremenjeni { $count } vnosi
   *[other] V arhivu { $name } bi bilo spremenjenih { $count } vnosov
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
    [two] dodani { $count } datoteki
    [few] dodane { $count } datoteke
   *[other] dodanih { $count } datotek
}
edit-replaced = { $count ->
    [one] zamenjan { $count } vnos
    [two] zamenjana { $count } vnosa
    [few] zamenjani { $count } vnosi
   *[other] zamenjanih { $count } vnosov
}
edit-removed = { $count ->
    [one] odstranjen { $count } vnos
    [two] odstranjena { $count } vnosa
    [few] odstranjeni { $count } vnosi
   *[other] odstranjenih { $count } vnosov
}
edit-renamed = { $count ->
    [one] preimenovan { $count } vnos
    [two] preimenovana { $count } vnosa
    [few] preimenovani { $count } vnosi
   *[other] preimenovanih { $count } vnosov
}
# The last part was added files.
edit-done-to = Arhiv { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = Arhiv { $name }: { $parts }
# The last part was removed entries.
edit-done-from = Arhiv { $name }: { $parts }
edit-nothing = V arhivu { $name } se ni nič spremenilo
edit-unchanged = { $count ->
    [one] nespremenjena { $count } datoteka
    [two] nespremenjeni { $count } datoteki
    [few] nespremenjene { $count } datoteke
   *[other] nespremenjenih { $count } datotek
}
edit-in-place = shranjeno na mestu
edit-copied = { $count ->
    [one] kopiran { $count } vnos brez sprememb
    [two] kopirana { $count } vnosa brez sprememb
    [few] kopirani { $count } vnosi brez sprememb
   *[other] kopiranih { $count } vnosov brez sprememb
}
edit-recompressed = { $count ->
    [one] znova stisnjen { $count } vnos
    [two] znova stisnjena { $count } vnosa
    [few] znova stisnjeni { $count } vnosi
   *[other] znova stisnjenih { $count } vnosov
}
edit-skipped = { $count ->
    [one] preskočena { $count } datoteka
    [two] preskočeni { $count } datoteki
    [few] preskočene { $count } datoteke
   *[other] preskočenih { $count } datotek
}
edit-unencrypted = { $count ->
    [one] nešifrirana { $count } nova datoteka
    [two] nešifrirani { $count } novi datoteki
    [few] nešifrirane { $count } nove datoteke
   *[other] nešifriranih { $count } novih datotek
}
summary-volumes = { $count ->
    [one] { $count } zvezek
    [two] { $count } zvezka
    [few] { $count } zvezki
   *[other] { $count } zvezkov
}
summary-extract-would = { $count ->
    [one] Ekstrahiran bi bil { $count } vnos v { $dest }
    [two] Ekstrahirana bi bila { $count } vnosa v { $dest }
    [few] Ekstrahirani bi bili { $count } vnosi v { $dest }
   *[other] Ekstrahiranih bi bilo { $count } vnosov v { $dest }
}
summary-skipped = preskočeno: { $count }
summary-renamed = preimenovano: { $count }
summary-extracted = { $count ->
    [one] Ekstrahirana { $count } datoteka, { $size }, v { $dest }
    [two] Ekstrahirani { $count } datoteki, { $size }, v { $dest }
    [few] Ekstrahirane { $count } datoteke, { $size }, v { $dest }
   *[other] Ekstrahiranih { $count } datotek, { $size }, v { $dest }
}
summary-create-would = { $count ->
    [one] Dodan bi bil { $count } vnos
    [two] Dodana bi bila { $count } vnosa
    [few] Dodani bi bili { $count } vnosi
   *[other] Dodanih bi bilo { $count } vnosov
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Zapisano: { $what }; { $count } datoteka, { $before } stisnjeno na { $after } ({ $ratio })
    [two] Zapisano: { $what }; { $count } datoteki, { $before } stisnjeno na { $after } ({ $ratio })
    [few] Zapisano: { $what }; { $count } datoteke, { $before } stisnjeno na { $after } ({ $ratio })
   *[other] Zapisano: { $what }; { $count } datotek, { $before } stisnjeno na { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } vnos je v redu (prebrano: { $size })
    [two] { $count } vnosa sta v redu (prebrano: { $size })
    [few] Vsi { $count } vnosi so v redu (prebrano: { $size })
   *[other] Vseh { $count } vnosov je v redu (prebrano: { $size })
}
summary-versions = { $count ->
    [one] { $count } različica
    [two] { $count } različici
    [few] { $count } različice
   *[other] { $count } različic
}
summary-versions-cut-short = { $count ->
    [one] { $count } različica; zadnje urejanje je bilo prekinjeno
    [two] { $count } različici; zadnje urejanje je bilo prekinjeno
    [few] { $count } različice; zadnje urejanje je bilo prekinjeno
   *[other] { $count } različic; zadnje urejanje je bilo prekinjeno
}
summary-compacted = { $count ->
    [one] Arhiv { $name } je strnjen, ohranjena je { $count } različica
    [two] Arhiv { $name } je strnjen, ohranjeni sta { $count } različici
    [few] Arhiv { $name } je strnjen, ohranjene so { $count } različice
   *[other] Arhiv { $name } je strnjen, ohranjenih je { $count } različic
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Obnovitveni podatki dodani v arhiv { $name }: omogočajo { $mends }
summary-convert-would = { $count ->
    [one] Zapisan bi bil { $count } vnos
    [two] Zapisana bi bila { $count } vnosa
    [few] Zapisani bi bili { $count } vnosi
   *[other] Zapisanih bi bilo { $count } vnosov
}
summary-converted = { $count ->
    [one] Zapisano: { $what }; { $count } datoteka, iz { $before } na { $after }
    [two] Zapisano: { $what }; { $count } datoteki, iz { $before } na { $after }
    [few] Zapisano: { $what }; { $count } datoteke, iz { $before } na { $after }
   *[other] Zapisano: { $what }; { $count } datotek, iz { $before } na { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; izpuščen { $count } vnos, ki ga oblika ne podpira
    [two] { $text }; izpuščena { $count } vnosa, ki ju oblika ne podpira
    [few] { $text }; izpuščeni { $count } vnosi, ki jih oblika ne podpira
   *[other] { $text }; izpuščenih { $count } vnosov, ki jih oblika ne podpira
}
summary-opened = Odprto: { $path }
summary-wrote = Zapisano: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [1] { $count } način odpiranja, postkvanten
        [one] { $count } način odpiranja, vsi postkvantni
        [2] { $count } načina odpiranja, oba postkvantna
        [two] { $count } načina odpiranja, vsi postkvantni
        [few] { $count } načini odpiranja, vsi postkvantni
       *[other] { $count } načinov odpiranja, vsi postkvantni
    }
    [some] { $count ->
        [1] { $count } način odpiranja, klasičen
        [one] { $count } način odpiranja, vsaj eden klasičen
        [two] { $count } načina odpiranja, vsaj eden klasičen
        [few] { $count } načini odpiranja, vsaj eden klasičen
       *[other] { $count } načinov odpiranja, vsaj eden klasičen
    }
   *[none] { $count ->
        [one] { $count } način odpiranja
        [two] { $count } načina odpiranja
        [few] { $count } načini odpiranja
       *[other] { $count } načinov odpiranja
    }
}
summary-signatures = { $count ->
    [0] Zdaj nima podpisov
    [one] Zdaj ima { $count } podpis
    [two] Zdaj ima { $count } podpisa
    [few] Zdaj ima { $count } podpise
   *[other] Zdaj ima { $count } podpisov
}
summary-folders = { $count ->
    [one] { $count } odprta mapa
    [two] { $count } odprti mapi
    [few] { $count } odprte mape
   *[other] { $count } odprtih map
}
summary-projfs-on = Windows Projected File System: vklopljeno
summary-projfs-off = Windows Projected File System: izklopljeno
summary-projfs-restart_needed = Windows Projected File System: vklopljeno po vnovičnem zagonu sistema Windows
summary-projfs-unsupported = Windows Projected File System: tukaj ni na voljo
summary-enabled-on = Funkcija Windows Projected File System je vklopljena
summary-enabled-restart_needed = Funkcija Windows Projected File System je vklopljena: delovala bo po vnovičnem zagonu sistema Windows
summary-enabled-declined = Funkcija Windows Projected File System ni bila vklopljena: Windows ni dobil dovoljenja
summary-key-made = Ustvarjeno: { $name } ({ $fingerprint })
summary-key-added = Dodano: { $name } ({ $fingerprint })
summary-key-deleted = Izbrisano: { $name }
summary-key-exported = Ključ je izvožen
summary-keys = { $count ->
    [one] { $count } ključ
    [two] { $count } ključa
    [few] { $count } ključi
   *[other] { $count } ključev
}
summary-certificates = { $count ->
    [one] { $count } potrdilo
    [two] { $count } potrdili
    [few] { $count } potrdila
   *[other] { $count } potrdil
}
job-no-clipboard = Do odložišča ni bilo mogoče dostopati
job-no-clipboard-body = Izberite besedilo opravila in ga kopirajte.
job-copy-hint = Kopiraj naslov, rezultat in dnevnik opravila
job-copied = Kopirano
job-progress-bytes = { $done } od { $total }
job-progress-entries = { $count ->
    [one] { $done } od { $count } vnosa
    [two] { $done } od { $count } vnosov
    [few] { $done } od { $count } vnosov
   *[other] { $done } od { $count } vnosov
}
job-progress-entries-done = { $count ->
    [one] { $count } vnos
    [two] { $count } vnosa
    [few] { $count } vnosi
   *[other] { $count } vnosov
}
job-not-done = Ni končano
job-hide-log = Skrij dnevnik
job-log = Dnevnik ({ $count })
job-show-report = Pokaži poročilo
job-log-label = { $title }: dnevnik
job-log-more = { $count ->
    [one] Še { $count } vrstica: »Kopiraj« kopira celoten dnevnik.
    [two] Še { $count } vrstici: »Kopiraj« kopira celoten dnevnik.
    [few] Še { $count } vrstice: »Kopiraj« kopira celoten dnevnik.
   *[other] Še { $count } vrstic: »Kopiraj« kopira celoten dnevnik.
}
jobs-none = Ni opravil
jobs-finished = { $count ->
    [one] { $count } končano opravilo
    [two] { $count } končani opravili
    [few] { $count } končana opravila
   *[other] { $count } končanih opravil
}
jobs-running = { $count ->
    [one] { $count } opravilo v teku
    [two] { $count } opravili v teku
    [few] { $count } opravila v teku
   *[other] { $count } opravil v teku
}
jobs = Opravila
jobs-resize = Spremeni velikost seznama opravil
jobs-clear = Počisti končana
jobs-hide = Skrij
jobs-show = Pokaži
jobs-list = Seznam opravil

## The report of an extraction that met unsafe entries.

report-title = Vnosi, ki niso bili ekstrahirani tako, kot so shranjeni
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Preskočeno ({ $count })
report-renamed = Preimenovano ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = je zapisan kot
report-empty = Poročilo je prazno.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Nič ni bilo zapisano. Kar ni mogoče popraviti, je izgubljeno; ekstrahiranje še vedno izvleče vse datoteke, ki jih poškodbe ne dosežejo.
job-window-not-extracted = Ni ekstrahirano: arhiv se je po podpisu spremenil.
job-window-changed-title = Arhiv { $name } se je po podpisu spremenil
job-window-dont-extract = Ne ekstrahiraj
job-window-extract-anyway = Vseeno ekstrahiraj
job-window-changed-warning = To, kar ekstrahirate, morda ni tisto, kar je ustvaril podpisnik.
job-window-already-there = { $name } že obstaja
job-window-skip = Preskoči
job-window-keep-both = Ohrani oba
job-window-replace = Zamenjaj
job-window-add-to-it = Dodaj vanj
job-window-add-to-it-hint = »Dodaj vanj« doda datoteke vanj in vpraša za vse, ki jih že vsebuje.
job-window-keep-both-hint = »Ohrani oba« zapiše { $name } poleg njega.
# How long a job has left: "2 min left".
job-time-left = Še { $time }
job-window-open-folder = Odpri mapo
job-window-skipped = Preskočeno: arhiv je ostal nespremenjen.
job-window-done = Končano
job-window-cancelled = Preklicano
job-window-failed = { $title } ni uspelo
job-window-some-failed = Končano, neuspešnih: { $failed } od { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } od { $count }
job-window-results = Rezultati

## Password and overwrite prompts.

password-needed = Potrebno je geslo
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: vnos »{ $name }« je šifriran.
password-this-job = BeeZip ga uporabi samo za to opravilo in ga nikoli ne shrani.
overwrite-Replace = Zamenjaj
overwrite-ReplaceAll = Zamenjaj vse
overwrite-Skip = Preskoči
overwrite-SkipAll = Preskoči vse
overwrite-Rename = Ohrani obe
overwrite-already-in = { $name } je že v arhivu { $archive }
overwrite-exists = Datoteka s tem imenom že obstaja
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = »Zamenjaj« postavi novo datoteko na njeno mesto; »Ohrani obe« jo doda pod novim imenom, na primer »ime (1).txt«.
overwrite-extracting-hint = »Ohrani obe« jo ekstrahira pod novim imenom, na primer »ime (1).txt«.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = vse
bench-cell-all-threads = { $cell }, vse niti
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } nit
    [two] { $cell }, { $count } niti
    [few] { $cell }, { $count } niti
   *[other] { $cell }, { $count } niti
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Prikazana hitrost
bench-compression-speed = Hitrost stiskanja
bench-decompression-speed = Hitrost razširjanja
bench-codecs = Kodeki
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 nit · ■ nekaj niti · ◆ vse niti
bench-empty = Vsaka celica se prikaže tukaj, ko je končana.
bench-axis-compression = Hitrost stiskanja, MB/s (logaritemska lestvica)
bench-axis-decompression = Hitrost razširjanja, MB/s (logaritemska lestvica)
bench-axis-size = Velikost po stiskanju (manjša je višje)
bench-tip-size = { $percent } velikosti ({ $size })
bench-tip-compressing = Stiskanje: { $speed }, { $memory } pomnilnika
bench-tip-decompressing = Razširjanje: { $speed }, { $memory } pomnilnika
bench-results = Rezultati preizkusa zmogljivosti
bench-codec = Kodek
bench-compressing = Stiskanje
bench-decompressing = Razširjanje
bench-memory-compressing = Pomnilnik pri stiskanju
bench-memory-decompressing = Pomnilnik pri razširjanju
bench-time = Čas
# { $error } comes from the engine, in English.
bench-cell-failed = Ni uspelo: { $error }
bench-grid-default = Pogosti kodeki in ravni (približno 10 sekund)
bench-grid-full = Vsak kodek na vsaki ravni (nekaj minut)
bench-grid-threads = zstd in xz na 1, 4 in vseh nitih (64 MB, približno minuta)
bench = Preizkus zmogljivosti
bench-pick-title = Preizkus zmogljivosti na datoteki
bench-description = Vsak kodek stisne in razširi vzorec v pomnilniku. Nič se ne zapiše.
bench-sample = Vzorec
bench-sample-own = Vzorec BeeZip: 8 MB besedila, JSON, kode, binarnih tabel in naključnih bajtov
bench-sample-file = Datoteka, prebrana v 16 rezinah po vsej dolžini
bench-file = Datoteka
bench-cells-label = Celice
bench-cancelled = { $cells ->
    [one] Preklicano po { $cells } celici, { $secs } s.
    [two] Preklicano po { $cells } celicah, { $secs } s.
    [few] Preklicano po { $cells } celicah, { $secs } s.
   *[other] Preklicano po { $cells } celicah, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } celica v { $secs } s, na { $cpus } logičnih procesorjih.
    [two] { $cells } celici v { $secs } s, na { $cpus } logičnih procesorjih.
    [few] { $cells } celice v { $secs } s, na { $cpus } logičnih procesorjih.
   *[other] { $cells } celic v { $secs } s, na { $cpus } logičnih procesorjih.
}
bench-failed = Neuspešnih: { $count }.
bench-cell-of = Celica { $cell } od { $count }: { $current }
bench-preparing = Pripravljanje vzorca …

## About BeeZip, and the update banner.

about-notices-failed = Obvestil ni bilo mogoče naložiti. Datoteka THIRD_PARTY_NOTICES.md je poleg datoteke BeeZip.exe.
about-loading = Nalaganje …
about-checking = Preverjanje …
about-up-to-date = BeeZip { $version } je najnovejša različica.
about-available-download = Na voljo je BeeZip { $version }: prenesete ga s pasico pod zavihki.
about-available-install = Na voljo je BeeZip { $version }: namestite ga s pasico pod zavihki.
about-store = Trgovina Microsoft Store posodablja to kopijo aplikacije BeeZip.
about-check = Preveri, ali so na voljo posodobitve
about-update-check = Preverjanje posodobitev
about-title = O aplikaciji BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, graditev { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, graditev { $profile }, potrditev { $commit }.
about-license = Licencirano z licenco MIT ali Apache-2.0, po vaši izbiri.
about-formats = Oblike
about-read = Branje
about-encrypt = Šifriranje
about-codecs = Kodeki: { $codecs }. Vsako obliko je mogoče razdeliti na zvezke (»a.zip.001« …), razdeljen arhiv pa se odpre iz katerega koli dela.
about-notices = Obvestila tretjih oseb
update-downloading-share = Prenašanje … { $share }
update-downloading = Prenašanje …
update-waiting = { $count ->
    [1] Čakanje, da se opravilo konča …
    [one] Čakanje, da se konča { $count } opravilo …
    [two] Čakanje, da se končata { $count } opravili …
    [few] Čakanje, da se končajo { $count } opravila …
   *[other] Čakanje, da se konča { $count } opravil …
}
update-installing = Nameščanje; BeeZip se bo znova zagnal …
update-available = Na voljo je BeeZip { $version }.
update-whats-new = Novosti
update-download = Prenesi
update-when-jobs-finish = Posodobi, ko se opravila končajo
update-and-restart = Posodobi in znova zaženi

## Copy as CLI.

cli-no-clipboard = Do odložišča ni bilo mogoče dostopati. Izberite zgornjo vrstico in jo kopirajte.
cli-copy-hint = Kopiraj ukaz beezip, ki naredi isto
cli-copy = Kopiraj kot CLI
cli-password-left-out = Geslo je izpuščeno; ukaz ga bo zahteval.

## The preview pane.

preview-too-big = Ta slika je večja od 16 MB, zato je prevelika za predogled. Ekstrahirajte jo, da jo odprete.
preview-cancelled = Predogled je bil preklican.
preview-first-64k = Prikazanih je prvih 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Nekateri bajti niso bili UTF-8 in so prikazani kot �.
preview-load-more = Naloži več
preview-sha256-no-clipboard = Izberite SHA-256 in ga kopirajte.
preview-copy-sha256 = Kopiraj SHA-256
preview-copy-sha256-hint = Kopiraj SHA-256 datoteke
preview-select = Izberite datoteko za predogled.
preview-solid = Ta arhiv je neprekinjen: predogled datoteke razširi vse, kar je v njenem bloku shranjeno pred njo, kar lahko traja nekaj časa.
preview-files = Predogled datotek

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Ukazi
palette-placeholder = Vnesite ukaz ali dejanje …
palette-no-match = Noben ukaz se ne ujema.
# The list of what matches what was typed, for screen readers.
palette-matches = Predlogi
form-no-arguments = Ta ukaz nima argumentov.
form-choose = Izberi …
form-default = Privzeto
form-one-per-line = Ena vrednost na vrstico

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dvokliknite za privzeto širino)
splitter-hint-height = { $label } (dvokliknite za privzeto višino)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Odpira arhive, postkvantni (age1pq1…)
key-kind-classic = Odpira arhive, klasični (age1…), za starejša orodja age
key-kind-signing = Podpisuje arhive (bzsig1…)
key-kind-short-post-quantum = Odpira arhive, postkvantni
key-kind-short-classic = Odpira arhive, klasični
key-kind-short-signing = Podpisuje arhive
key-kind-short-certificate = Potrdilo
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, izdal { $issuer }
contact-certificate-self = { $who }, samopodpisano
contact-certificate-until = { $text }, velja do { $day }
contact-certificate-expired = { $text }, poteklo { $day }
keys-sealed-windows = Zasebni ključi so za vaš račun zapečateni s sistemom Windows in nikoli ne zapustijo tega računalnika, razen če jih varnostno kopirate.
keys-sealed-macos = Zasebni ključi so v vaši prijavni verigi ključev (Keychain) in nikoli ne zapustijo tega računalnika Mac, razen če jih varnostno kopirate.
keys-sealed-other = Zasebni ključi so v datotekah, ki jih lahko berete samo vi, tako kot svoje ključe hranita age in ssh.
keys-no-clipboard-body = Kliknite okno in poskusite znova.
keys-backup-title = Varnostna kopija ključa { $name }
keys-backup-description = Kdor ima to, lahko odpre vse, kar odpre ta ključ, ali se podpisuje kot vi. Hranite ga brez povezave, na varnem mestu.
keys-private-copied = Zasebni ključ je kopiran
keys-certificate-copied = Kopirano potrdilo: { $name }
keys-public-copied = Kopiran javni ključ: { $name }
keys-show-private-question = Ali želite prikazati zasebni ključ { $name }?
keys-show-private-body = { $signing ->
    [yes] Kdor ga ima, lahko odpre vse, kar odpre ta ključ, ali se podpisuje kot vi.
   *[no] Kdor ga ima, lahko odpre vse, kar odpre ta ključ.
}
keys-show-it = Pokaži ga
keys-delete-own-signing = S tem ključem se ne boste mogli več podpisovati.
keys-delete-own = Arhivov, ki jih odpre samo ta ključ, ne bo več mogoče odpreti.
keys-delete-contact = Arhivi, ki jih ustvarite, ga ne bodo več ponujali.
keys-delete-question = Ali želite izbrisati { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, dodano { $date }
# { $reason } comes from the system, in English.
keys-refused = Prepozna podpise tega stika; arhivov ni mogoče šifrirati zanj: { $reason }
keys-copy-certificate = Kopiraj potrdilo: { $name }
keys-copy-public = Kopiraj javni ključ: { $name }
keys-copy-certificate-hint = Kopiraj potrdilo (PEM)
keys-copy-public-hint = Kopiraj javni ključ za deljenje
keys-backup-hint = Prikaži zasebni ključ za varnostno kopijo
keys-backup = Varnostno kopiraj …
keys-delete-name = Izbriši { $name }
keys-ready = Ključ { $name } je pripravljen
keys-ready-signing = Izberite ga pod »Podpiši z«.
keys-ready-share = Delite njegov javni ključ, da lahko drugi šifrirajo za vas.
keys-make = Ustvari ključ
keys-name-placeholder = Ime, na primer Služba
keys-what-for = Namen
keys-make-button = Ustvari
keys-add = Dodaj ključ ali potrdilo
filter-keys-certificates = Ključi in potrdila
keys-one-of-yours = { $name } je eden od vaših ključev
keys-add-hint = Javni ključ (age1…, age1pq1…, bzsig1…) ali potrdilo druge osebe (.cer, .crt, .der, .pem) postane stik; zasebni ključ postane vaš.
keys-whose = Čigav je
keys-paste-instead = Raje prilepi
keys-key = Ključ
keys-paste-placeholder = Sem prilepite ključ ali potrdilo
keys-from-file = Iz datoteke …
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Za šifriranje in podpisovanje
certificate-can-encrypt = Za šifriranje
certificate-can-sign = Za podpisovanje
certificate-cant = Ni ga mogoče uporabiti
certificate-key-software = njegov zasebni ključ je tukaj
certificate-key-smart-card = njegov zasebni ključ je na pametni kartici
certificate-key-tpm = njegov zasebni ključ je v čipu TPM
certificate-key-file = njegov zasebni ključ je v datoteki
certificate-no-key = tukaj ni zasebnega ključa
certificate-untrusted = sistem mu ne zaupa
certificate-expired = poteklo
certificates-list-failed = Potrdil ni bilo mogoče izpisati: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Nobeno potrdilo v shrambah Osebno ali Drugi ljudje ne more šifrirati ali podpisovati.
certificates-none-macos = Nobeno potrdilo v vaši verigi ključev (Keychain) ne more šifrirati ali podpisovati.
certificates-none-other = V sistemu Linux so potrdila v datotekah: izberite ga pod »Osebe in ključi«.
certificates-title = Potrdila
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Izdal { $issuer }, { $algorithm }, velja do { $date }
certificate-line-store = Izdal { $issuer }, { $algorithm }, velja do { $date }, v shrambi { $store }
certificate-store-other-people = Drugi ljudje
certificate-store-personal = Osebno
certificate-cant-encrypt = Ne more šifrirati: { $reason }
keys-yours = Vaši ključi
# { $sealed } says where the private keys are kept.
keys-yours-description = Ključi, za katere je mogoče šifrirati arhive, in ključi, ki jih podpisujejo. { $sealed }
keys-list-failed = Vaših ključev ni bilo mogoče izpisati: { $error }
keys-none = Še ni ključev.
keys-contacts = Stiki
keys-contacts-description = Javni ključi in potrdila drugih oseb, po imenu, za šifriranje zanje in prepoznavanje njihovih podpisov.
keys-no-contacts = Še ni stikov.
certificates-description = Potrdila v sistemu, ki lahko šifrirajo arhive ali jih podpisujejo.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = pot vodi navzgor z »..«
skip-reason-outside-dest = pot vodi zunaj cilja
skip-reason-links-disabled = povezave so izklopljene
skip-reason-link-outside = povezava kaže zunaj cilja
skip-reason-link-target-missing = cilj povezave manjka
skip-reason-invalid-path = neveljavna pot
skip-reason-unsupported = ni podprto
skip-reason-unreadable = ni berljivo
skip-reason-exists = že obstaja
skip-reason-not-newer = kopija v arhivu ni novejša
skip-reason-blocked = blokirano
skip-reason-link-failed = povezave ni bilo mogoče ustvariti
