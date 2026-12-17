# BeeZip's app, in Estonian (et).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (et): the words this translation uses throughout.
# archive → arhiiv
# entry → kirje
# item (a file or folder, as Explorer counts them) → üksus
# file → fail
# folder → kaust
# extract → ekstraktima (as Explorer's "Ekstrakti kõik")
# compress → tihendama (as Windows' "Tihendatud (zip-)kaust"); decompress → lahti pakkima
# add → lisama
# open → avama
# test → testima
# convert → teisendama
# repair → parandama
# mend → parandama (damage: "kahjustusi parandama")
# rebuild (damaged parts) → taastama; rebuild (ways in, under a new key) → uuesti looma;
# byte for byte → baidihaaval
# recovery data → taasteandmed (plural noun: "taasteandmed parandavad")
# recovery key → taastevõti (as BitLocker's)
# password → parool
# key → võti
# public key → avalik võti
# private key → privaatvõti
# signing key → allkirjavõti
# contact → kontakt
# certificate → sertifikaat
# certificate's subject → subjekt; issuer → väljastaja
# fingerprint → sõrmejälg
# signature / sign → allkiri / allkirjastama
# signer → allkirjastaja
# encrypt / encrypted → krüptima / krüptitud
# unlock → lukust avama
# way in → avamisviis (plural: avamisviisid)
# post-quantum / classic → kvantkindel / klassikaline
# overwrite → üle kirjutama; replace → asendama
# skip → vahele jätma
# job → töö (job window → tööaken)
# version → versioon
# compact → kahandama (as Windows' "Kahanda köidet")
# cut short (an edit) → katkenud
# cut back (to a version) → kärpima
# in place → kohapeal
# damaged / damage → kahjustatud / kahjustus
# settings → sätted (Windows' Settings → Sätted)
# preview → eelvaade
# preview pane → eelvaatepaan
# right-click menu → kontekstimenüü
# Explorer → Failihaldur
# open as a folder → kaustana avama
# put in archive → arhiivi panema
# mark of the web → allalaadimismärge (Mark of the Web)
# update → värskendama (as Windows' "Otsi värskendusi")
# volume (of a split archive) → köide
# split (archive) → tükeldatud
# compression level → tihendustase, tase
# solid → pidev
# tab → vahekaart
# thread → lõim
# benchmark → jõudlustest
# This PC → See arvuti (quoted in sentences: „See arvuti“)
# security key → turvavõti
# PIN → PIN-kood
# Projected File System → Windows Projected File System (as Windows Features lists it)
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# Ctrl, Del, Backspace → Ctrl, Del, Backspace (as Estonian keyboards label them)
# A name BeeZip fills in follows its kind in the case the sentence needs: "arhiivi { $name }",
# "võtme { $name }", "kausta { $name }".
# Address: "teie" (polite plural) in sentences; buttons and commands in the singular
# imperative, as Windows' own are ("Ava", "Sule"). Quotation marks: „…“.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip ei leidnud seda.
error-UnsupportedFormat = BeeZip ei saa seda tüüpi faili avada.
error-UnsupportedOperation = BeeZip ei saa selle arhiiviga seda teha.
error-PasswordRequired = Selleks on vaja parooli.
error-WrongPassword = Parool on vale.
error-Corrupt = Arhiiv on kahjustatud.
error-OutsideSandbox = See on väljaspool kaustu, kuhu BeeZip siin kirjutada tohib.
error-KeyRequired = See on krüptitud ja siin pole midagi, mis selle avaks.
error-SignatureRequired = Sellel pole nõutava allkirjastaja allkirja.
error-Conflict = Seal on juba midagi.
error-LimitExceeded = See ületab mõnda BeeZipi piirangut.
error-Cancelled = Tühistatud.
error-BackendUnavailable = Midagi, mida BeeZip selleks vajab, pole saadaval.
error-Io = Faili lugemine või kirjutamine nurjus.
error-Unsafe = Mõni kirje jäeti välja: nende ekstraktimine polnud ohutu.
error-InvalidArgs = BeeZipilt paluti midagi, mida see teha ei saa.
error-Internal = BeeZipis läks midagi valesti.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } kahjustatud kirje ({ $what })
   *[other] { $count } kahjustatud kirjet ({ $what })
}
error-already-exists = `{ $path }` on juba olemas
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } ebaturvaline kirje jäeti vahele
   *[other] { $count } ebaturvalist kirjet jäeti vahele
}; { $files ->
    [one] { $files } fail ekstraktiti kausta { $dest }
   *[other] { $files } faili ekstraktiti kausta { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` jäi ekstraktimata: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arhiivil on taasteandmed, mis võivad selle parandada: { $command }
error-recovery-mends = { $error }. See on kahjustatud { $places ->
    [one] { $places } kohas
   *[other] { $places } kohas
} ({ $size }) ja taasteandmed saavad selle parandada: { $command }
error-recovery-mends-itself = { $error }. See on kahjustatud { $places ->
    [one] { $places } kohas
   *[other] { $places } kohas
} taasteandmetes endis ja taasteandmed saavad selle parandada: { $command }
error-recovery-too-much = { $error }. See on kahjustatud { $places ->
    [one] { $places } kohas
   *[other] { $places } kohas
} ({ $size }), mida on rohkem, kui taasteandmed parandavad (kuni { $most } kohta või { $run } järjest), seega ei saa need seda parandada
error-recovery-too-much-itself = { $error }. See on kahjustatud { $places ->
    [one] { $places } kohas
   *[other] { $places } kohas
} taasteandmetes endis, mida on rohkem, kui taasteandmed parandavad (kuni { $most } kohta või { $run } järjest), seega ei saa need seda parandada
error-recovery-no-damage = { $error }. Selle taasteandmed ei leia kaetud osas kahjustusi, seega ei saa need seda parandada

## The welcome screen, shown with no archive open.

welcome-drop-here = Lohistage failid siia
welcome-drop-to-open = Avamiseks laske lahti
welcome-intro = Lohistage siia arhiiv, et seda sirvida, või failid ja kaustad, et need uude arhiivi pakkida. BeeZip loeb zip-, 7z-, RAR-, tar- ja tihendatud faile, ka tükeldatud arhiive.
welcome-open = Ava arhiiv…
welcome-open-as-folder = Ava kaustana…
welcome-open-as-folder-title = Kuva arhiiv kaustana, mida saab kasutada iga programm
welcome-new = Uus arhiiv…
welcome-settings = Sätted
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K loetleb kõik käsud.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Kas avada arhiivid rakendusega BeeZip?
default-app-choose = Vali BeeZip…
default-app-not-now = Mitte praegu
default-app-close = Sule
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windowsis saate BeeZipi iga kasutatava tüübi jaoks valida sätetes BeeZipi lehel.
default-app-windows-settings = Windowsis saate BeeZipi iga kasutatava tüübi jaoks valida jaotises Sätted → Rakendused → Vaikerakendused.
default-app-other = BeeZipist saab zip-, 7z-, tar- ja muude selle loetavate arhiivide rakendus.
default-app-macos = BeeZipist saab zip-, 7z-, tar- ja muude selle loetavate arhiivide rakendus. macOS võib paluda teil seda kinnitada.
default-app-choosing = BeeZipi valimine
default-app-another = Muu rakendus

opening-title = Arhiivide avamine
opening-description = { $platform ->
    [windows] Rakendus, millega Failihaldur iga arhiivitüüpi avab.
    [macos] Rakendus, millega Finder iga arhiivitüüpi avab.
   *[other] Rakendus, millega teie failihaldur iga arhiivitüüpi avab.
}
opening-now = Praegu
opening-checking = Kontrollimine…
opening-check-failed = Ei saanud kontrollida: { $error }
opening-unknown = Süsteem ei ütle, milline rakendus iga tüüpi avab.
opening-windows-asks = Windows küsib
opening-no-app = Rakendus puudub
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip Microsoft Store'ist
opening-copy-in = BeeZip kaustas { $folder }
opening-another-copy = BeeZipi teine koopia
opening-no-types = Tüüpe veel pole
opening-not-installed = See BeeZipi koopia pole installitud, seega ei muuda see failitüüpe.
opening-default-apps = Vaikerakendused
opening-default-apps-title = BeeZipi leht Windowsi sätetes, kus saate selle iga tüübi jaoks valida
opening-with-beezip = Ava arhiivid rakendusega BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Sätted
settings-description = Muudatused salvestatakse kohe, kui need teete.
settings-created-later = (luuakse, kui muudate mõnda sätet)
settings-open-config = Ava config.toml
settings-opening-config = Faili config.toml avamine
settings-show-in-folder = Kuva kaustas
settings-showing-config = Faili config.toml kuvamine
settings-done = Valmis
settings-load-failed = Sätteid ei saanud lugeda: { $error }
settings-config-broken = Faili config.toml ei saa kasutada, seega kasutab BeeZip vaikesätteid, kuni see on parandatud. Sätte muutmine siin parandab faili, kui see on endiselt kehtiv TOML.
settings-paths-none = Puudub

settings-appearance = Ilme
settings-theme = Kujundus
settings-theme-hint = { $platform ->
    [macos] „Süsteem“ järgib macOS-i heledat või tumedat režiimi.
    [linux] „Süsteem“ järgib süsteemi heledat või tumedat režiimi.
   *[windows] „Süsteem“ järgib Windowsi heledat või tumedat režiimi.
}
theme-system = Süsteem
theme-light = Hele
theme-dark = Tume

settings-language = Keel
settings-language-system = { $platform ->
    [macos] Sama mis macOS-is ({ $name })
    [linux] Sama mis süsteemis ({ $name })
   *[windows] Sama mis Windowsis ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Rakendus, selle tööaknad, Failihalduri menüü ja eelvaatepaan. Käsurida jääb ingliskeelseks.
   *[other] Rakendus. Käsurida jääb ingliskeelseks.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Tõlkinud Claude (tehisintellekt).
settings-language-correct = Soovita parandust
settings-language-pseudo = Pseudokeel, testimiseks

settings-extracting = Ekstraktimine
settings-extract-overwrite = Kui fail on juba olemas
overwrite-ask = Küsi
overwrite-always = Asenda see
overwrite-newer = Asenda, kui arhiivis olev koopia on uuem
overwrite-rename = Säilita mõlemad, uus nimetatakse ümber
overwrite-never = Säilita olemasolev fail
settings-links = Lingid
settings-links-hint = Kui see on väljas, jäetakse arhiivi sümboolsed lingid ja kõvalingid vahele.
settings-links-check = Loo arhiivis olevad lingid
settings-motw = Allalaadimismärge
settings-motw-hint = { $platform ->
    [macos] macOS kontrollib internetist allalaadituks märgitud rakendust enne selle esmakordset avamist.
   *[other] Windows hoiatab enne internetist allalaadituks märgitud failide avamist.
}
settings-motw-all = { $platform ->
    [macos] Säilita see ekstraktitud failidel, nagu teeb Archive Utility
   *[other] Säilita see ekstraktitud failidel, nagu teeb Failihaldur
}
settings-motw-none = Ära säilita seda
settings-names = Nimede kodeering
settings-names-hint = Nimedele, mida arhiiv salvestab baitidena: UTF-8 liputa zip-failid ja tar-failid. Iga vahekaart saab valida oma kodeeringu.
settings-threads = Lõimed
settings-extract-threads-hint = Zip- ja xz-failidele. 0 tähendab üht lõime tuuma kohta; 1 kasutab üht lõime.

settings-editing = Redigeerimine
settings-editing-description = Failide lisamine arhiivi lisamisdialoogist või käsuga beezip add.
settings-edit-overwrite = Kui kirje on juba olemas

settings-creating = Loomine
settings-create-threads-hint = 0 tähendab üht lõime tuuma kohta.
settings-recovery = Taasteandmed
settings-recovery-hint = Uutele .bhive-arhiividele, mis luuakse käsuga Uus arhiiv või käsureal: võimaldab käsul Paranda kahjustatud osad baidihaaval taastada.
settings-codec = Üksikfaili koodek
settings-codec-hint = Mida kasutab beezip compress, kui koodekit pole antud.

settings-levels = Tihendustasemed
settings-levels-description = { $platform ->
    [windows] Tase, millega BeeZip tihendab, kui te seda ei vali, näiteks Failihalduri menüüst või käsurealt. Sellest alustavad ka Uus arhiiv ja Lisa failid. Madalam on kiirem, kõrgem annab väiksemad failid. Kuni te liugurit ei liiguta, kehtib iga vormingu enda vaiketase.
   *[other] Tase, millega BeeZip tihendab, kui te seda ei vali, näiteks käsurealt. Sellest alustavad ka Uus arhiiv ja Lisa failid. Madalam on kiirem, kõrgem annab väiksemad failid. Kuni te liugurit ei liiguta, kehtib iga vormingu enda vaiketase.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Kehtib { $what }.
settings-levels-and = { $first } ning { $second }
settings-levels-files = failidele { $list }
settings-levels-streams = { $name }-voogudele
settings-levels-archives = arhiividele { $list }
settings-levels-default-of = Vormingu { $name } vaiketase on { $level }.
level-default = { $level } (vaikimisi)
level-reset = Taasta vaiketase: { $name }
level-reset-all-title = Taasta vaikeväärtused
level-reset-title = Taasta vaikeväärtus { $level }

settings-limits = Piirangud
settings-limits-description = Piirangud, mis peatavad ZIP-pommid ja piiramatult paisuvad arhiivid. Tühi väli taastab piirangu vaikeväärtuse.
settings-expansion = Paisumine
settings-expansion-hint = Kui palju arhiiv tohib kõige rohkem kasvada: lahtipakitud suurus jagatud pakitud suurusega.
settings-entries = Kirjed
settings-entries-hint = Suurim kirjete arv, mida arhiiv tohib sisaldada.
settings-memory = Dekoodri mälu
settings-memory-hint = MB-des, iga dekoodri kohta.
settings-total = Kogumaht
settings-total-hint = Suurim maht baitides, mille üks töö tohib lahti pakkida.
settings-unlimited = Piiramatu

settings-job-windows = Tööaknad
settings-job-windows-description = Failihalduri menüü avab iga klõpsu jaoks ühe akna: Ekstrakti siia, Testi arhiivi, Lisa arhiivi…
settings-when-done = Kui töö on valmis
settings-close-when-done = Sule aken pärast õnnestumist, kui midagi ei jäetud vahele ega nimetatud ümber

settings-store = Microsoft Store
settings-store-description = Microsoft Store hoiab selle BeeZipi koopia ajakohasena.
settings-store-local-cache = Need sätted on Store'i paketi enda kaustas, mille Windows BeeZipi desinstallimisel eemaldab.
settings-updates = Värskendused
settings-updates-description = BeeZip küsib GitHubilt oma uusimat väljaannet. Värskendus laaditakse alla ja installitakse ainult siis, kui sellel klõpsate.
settings-look-for-updates = Otsi värskendusi
settings-updates-check = BeeZipi käivitumisel, kõige rohkem kord päevas

settings-mcp = MCP-server
settings-mcp-description = Käsule beezip mcp, mida kasutavad AI-assistendid. Selle lipud --root ja --read-only on nendest sätetest ülimuslikud.
settings-mcp-roots = Tohib kirjutada kaustadesse
settings-mcp-roots-hint = Üks kaust rea kohta. Kui ühtegi pole, saavad assistendid arhiive lugeda, kuid ei kirjuta midagi.
settings-read-only = Kirjutuskaitstud
settings-read-only-check = Paku ainult käske, mis ei kirjuta

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Failihalduri menüü
explorer-description = BeeZipi üksused Failihalduri kontekstimenüüs ja BeeZipi eelvaade eelvaatepaanil, teie Windowsi kontole.
explorer-menu = Menüü
explorer-checking = Kontrollimine…
explorer-only-windows = Failihalduri menüü on ainult Windowsis.
explorer-check-failed = Menüüd ei saanud kontrollida: { $error }
explorer-installed-top = Installitud: üksused menüü ülemisel tasemel
explorer-installed-submenu = Installitud: alammenüü „BeeZip“
explorer-installed-modern-dev = Installitud: Windows 11 menüü, arenduspaketina
explorer-installed-modern = Installitud: Windows 11 menüü
explorer-from-store = Pakub Microsoft Store'i pakett
explorer-not-installed = Pole installitud
explorer-other-store = Installitud on ka BeeZip Microsoft Store'ist, seega kuvab Failihaldur kaht BeeZipi menüüd. Desinstallige üks neist.
explorer-other-installer = Ka installiprogrammiga installitud BeeZipil või BeeZipi kaasaskantaval koopial on menüü, seega kuvab Failihaldur kaht BeeZipi menüüd. Desinstallige üks neist või eemaldage selle menüü selle enda sätetes.
explorer-install-question = Kas lisada BeeZip Failihalduri kontekstimenüüsse?
explorer-install = Installi
explorer-repair-question = Kas registreerida BeeZipi Failihalduri menüü uuesti? See parandab menüü, mis on lakanud töötamast.
explorer-repair = Paranda
explorer-remove-question = Kas eemaldada BeeZip Failihalduri kontekstimenüüst? Need sätted jäävad alles juhuks, kui selle uuesti installite.
explorer-remove = Eemalda
explorer-cancel = Loobu
explorer-layout = Paigutus
explorer-layout-modern-hint = Windows 11 enda menüü kuvab alati alammenüü.
explorer-layout-hint = Kui see on väljas, on iga üksus menüü ülemisel tasemel.
explorer-layout-check = Kuva üksused alammenüüs „BeeZip“
explorer-items = Üksused
explorer-items-hint = Arhiiviüksused kuvatakse ainult arhiivide puhul.
explorer-preview = Eelvaatepaan
explorer-preview-store-hint = Failihalduri eelvaatepaan (Alt+P) loetleb valitud arhiivi sisu. Microsoft Store'i paketil on eelvaade alati olemas, seega kui see on väljas, ütleb paan selle asemel, et eelvaated on välja lülitatud.
explorer-preview-hint = Failihalduri eelvaatepaan (Alt+P) loetleb valitud arhiivi sisu ka siis, kui seda tüüpi avab mõni muu rakendus.
explorer-preview-check = Kuva arhiivi sisu eelvaatepaanil
explorer-preview-skipped = { $count ->
    [one] Tüübi { $types } puhul jääb alles teise rakenduse eelvaade.
   *[other] Tüüpide { $types } puhul jääb alles teise rakenduse eelvaade.
}
menu-item-open = Ava rakendusega BeeZip
menu-item-open-folder = Ava kaustana
menu-item-extract-here = Ekstrakti siia
menu-item-extract-folder = Ekstrakti kausta „a\“
menu-item-extract-to = Ekstrakti asukohta…
menu-item-test = Testi arhiivi
menu-item-close-folder = Sule (avatud kaustal)
menu-item-add-zip = Lisa arhiivi „a.zip“
menu-item-add-bhive = Lisa arhiivi „a.bhive“
menu-item-add-7z = Lisa arhiivi „a.7z“
menu-item-add-tar-zst = Lisa arhiivi „a.tar.zst“
menu-item-compress-to = Tihenda arhiiviks…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Selle arhiivi avamiseks parooliga on vaja { $need } GB mälu, rohkem kui pool selle arvuti mälust ({ $total } GB). Teised programmid võivad aeglustuda, kuni see on tehtud.
memory-question-ask = Kas kasutada nii palju mälu?
memory-use = Kasuta
memory-dont = Ära ava
update-store = Microsoft Store hoiab selle BeeZipi koopia ajakohasena.
update-not-built = See BeeZipi järk ei otsi värskendusi.
update-off = Värskenduste otsimine on sätetes välja lülitatud.
update-portable = BeeZipi kaasaskantav koopia ei installi värskendusi: laadige uus versioon ribalt alla.
update-none = Installitavat värskendust pole: otsige esmalt värskendusi.
# { $error } is the updater's own message, in English.
update-download-failed = Värskendust versioonile { $version } ei saanud alla laadida: { $error }
update-install-failed = Värskendust versioonile { $version } ei saanud installida: { $error }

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
palette-theme = Kujundus: { $theme }
# Beside the theme in use now.
palette-current = praegune

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automaatne: UTF-8, muidu Windowsi koodileht
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, Lääne-Euroopa (850)
encoding-cp852 = DOS, Kesk-Euroopa (852)
encoding-cp866 = DOS, kirillitsa (866)
encoding-cp932 = Jaapani, Shift-JIS (932)
encoding-euc-jp = Jaapani, EUC-JP
encoding-cp936 = Hiina (lihtsustatud), GBK (936)
encoding-gb18030 = Hiina (lihtsustatud), GB18030
encoding-cp950 = Hiina (traditsiooniline), Big5 (950)
encoding-cp949 = Korea (949)
encoding-cp874 = Tai (874)
encoding-cp1250 = Windows, Kesk-Euroopa (1250)
encoding-cp1251 = Windows, kirillitsa (1251)
encoding-cp1252 = Windows, Lääne-Euroopa (1252)
encoding-cp1253 = Windows, kreeka (1253)
encoding-cp1254 = Windows, türgi (1254)
encoding-cp1255 = Windows, heebrea (1255)
encoding-cp1256 = Windows, araabia (1256)
encoding-cp1257 = Windows, balti (1257)
encoding-cp1258 = Windows, vietnami (1258)
encoding-koi8-r = Kirillitsa, KOI8-R
encoding-koi8-u = Kirillitsa, KOI8-U
encoding-iso-8859-1 = Ladina-1 (ISO 8859-1)
encoding-iso-8859-2 = Ladina-2 (ISO 8859-2)
encoding-iso-8859-5 = Kirillitsa (ISO 8859-5)
encoding-iso-8859-7 = Kreeka (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Üksust { $name } ei saa lugeda: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } töö on pooleli. Kas tühistada see ja väljuda?
   *[other] { $count } tööd on pooleli. Kas tühistada need ja väljuda?
}
close-guard-close-question = { $count ->
    [one] { $count } töö on pooleli. Kas tühistada see ja sulgeda?
   *[other] { $count } tööd on pooleli. Kas tühistada need ja sulgeda?
}
close-guard-quit = Tühista ja välju
close-guard-close = Tühista ja sule
close-guard-keep-working = Jätka tööd

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Faili { $name } lugemine
job-adding = Võtme { $name } lisamine
job-deleting = Võtme { $name } kustutamine
job-exporting = Võtme { $name } eksportimine
job-making = Võtme { $name } loomine

## Buttons many dialogs share.

dialog-done = Valmis
dialog-cancel = Loobu
dialog-close = Sule
dialog-browse = Sirvi…
dialog-dismiss = Peida

## A tab's name encoding.

encoding-as-settings = Nagu sätetes
encoding-hint = Nimedele, mida arhiiv salvestab baitidena: UTF-8 liputa zip-failid ja tar-failid. Kui nimed paistavad valed, valige muu kodeering.
encoding-title = Arhiivi { $name } nimede kodeering
encoding-read-as = Loe nimesid kodeeringuga

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Väljas
recovery-amount-suggested = { $amount } (soovitatav)
# { $run } is a size: "31.2 MiB".
recovery-mends = parandavad kuni { $places ->
    [one] { $places } kahjustatud koha
   *[other] { $places } kahjustatud kohta
} või { $run } järjest
recovery-mends-each-part = parandavad kuni { $places ->
    [one] { $places } kahjustatud koha
   *[other] { $places } kahjustatud kohta
} või { $run } järjest igas selle { $parts } osast
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Viimane muudatus pole kaetud: { $size } kirjutas taasteandmeteta BeeZipi versioon.
recovery-no-damage = Taasteandmetega kaetud osas kahjustusi pole.
recovery-damaged-own = Kahjustatud { $count ->
    [one] { $count } kohas
   *[other] { $count } kohas
} taasteandmetes endis
recovery-damaged = Kahjustatud { $count ->
    [one] { $count } kohas
   *[other] { $count } kohas
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; taasteandmed saavad selle parandada.
recovery-damage-too-much = { $where }: rohkem, kui taasteandmed parandavad (kuni { $places ->
    [one] { $places } koha
   *[other] { $places } kohta
} või { $run } järjest).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } plokk taasteandmetest endist
   *[other] { $count } plokki taasteandmetest endist
}
repair-places = { $count ->
    [one] { $count } kahjustatud koht
   *[other] { $count } kahjustatud kohta
} ({ $size })
repair-places-and-own = { $places } ja { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Arhiiv { $name } parandati kohapeal: taastati { $rebuilt }
repair-mended-into = Arhiiv { $name } parandati failiks { $out }: taastati { $rebuilt }
repair-couldnt-mend = Arhiivi { $name } ei saanud parandada
repair-unmendable-parts = { $count ->
    [one] { $count } osa, milles oli rohkem kahjustusi, kui selle taasteandmed parandavad, jäeti nii, nagu see oli
   *[other] { $count } osa, milles oli rohkem kahjustusi, kui nende taasteandmed parandavad, jäeti nii, nagu need olid
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Arhiiv { $name } kärbiti versioonini { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = arhiiv { $name } kärbiti versioonini { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Arhiiv { $name } ei vajanud parandamist: selle taasteandmed ei leia kahjustusi
repair-not-needed = Arhiiv { $name } ei vajanud parandamist

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Parool
slot-recovery-key = Taastevõti
slot-public-key = Avalik võti
slot-post-quantum-key = Kvantkindel avalik võti
slot-rsa-certificate = RSA-sertifikaat
slot-ec-p256 = EC-sertifikaat või See arvuti (P-256)
slot-ec-p384 = EC-sertifikaat (P-384)
slot-security-key = Turvavõti või Windows Hello
way-windows-hello = Windows Hello
way-this-pc = See arvuti
way-security-key = Turvavõti
way-ec-p256 = EC-sertifikaat (P-256)

recipient-empty = Kleepige avalik võti või tippige kontakti nimi.
recipient-private-key = See on privaatvõti: igaüks, kellel see on, saab avada kõik, mida see avab. Kleepige selle asemel avalik võti (age1…).
recipient-signing-key = See on allkirjavõti (bzsig1…): sellega kontrollitakse allkirju ja arhiive ei saa sellele krüptida.
recipient-unknown = See pole avalik võti (age1… või age1pq1…) ega kontakti nimi.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (teie)

protection-only-here-this-pc = „See arvuti“ avab selle ainult selles arvutis. Lisage ka parool, taastevõti, turvavõti või kellegi võti, et seda saaks avada ka mujal.
protection-only-here-hello = Windows Hello avab selle ainult selles arvutis. Lisage ka parool, taastevõti, turvavõti või kellegi võti, et seda saaks avada ka mujal.
protection-only-here-both = „See arvuti“ ja Windows Hello avavad selle ainult selles arvutis. Lisage ka parool, taastevõti, turvavõti või kellegi võti, et seda saaks avada ka mujal.
protection-others-could-forge = Igaüks, kes saab selle avada, võiks luua ka arhiivi, mille teie parool avab.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Peab kvantarvutitele vastu: kõik avamisviisid on kvantkindlad.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Ei pea kvantarvutitele vastu: { $names } kasutab klassikalisi võtmeid.
   *[other] Ei pea kvantarvutitele vastu: { $names } kasutavad klassikalisi võtmeid.
}

recovery-key-length = Taastevõtmes on 48 numbrit, selles on { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Rühmas { $group } ({ $digits }) on trükiviga.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Umbes { $bits } bitti: väga nõrk, äraarvatav hetkega.
strength-weak = Umbes { $bits } bitti: nõrk. Neli või enam juhuslikku sõna on turvalisemad.
strength-good = Umbes { $bits } bitti: hea.
strength-strong = Umbes { $bits } bitti: tugev.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Funktsiooni Windows Projected File System kontrollimine
folders-turning-on-projfs = Funktsiooni Windows Projected File System sisselülitamine
folders-extracting-into = Arhiivi { $name } ekstraktimine kausta
folders-opening-as = Arhiivi { $name } avamine kaustana
folders-opening = Kausta { $name } avamine
folders-closing = Kausta { $name } sulgemine
folders-pick-title = Ava kaustana
folders-left-out-links = { $count ->
    [one] { $count } link
   *[other] { $count } linki
}
folders-left-out-names = { $count ->
    [one] { $count } nimi, mida Windows ei luba
   *[other] { $count } nime, mida Windows ei luba
}
folders-left-out-unsafe = { $count ->
    [one] { $count } ebaturvaline tee
   *[other] { $count } ebaturvalist teed
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Pole kuvatud: { $list }
   *[other] Pole kuvatud: { $list }
}
folders-open-already = See oli juba avatud asukohas { $path }
folders-opened-copy = Koopia, ekstraktitud asukohta { $path }; käsk Sule eemaldab selle
folders-opened-in = Asukohas { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } on avatud koopiana
folders-open-as-folder = { $name } on avatud kaustana
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Teie lisatud fail
        [changed] Teie muudetud fail
       *[both] Teie lisatud või muudetud fail
    }
   *[other] { $whose ->
        [added] { $count } teie lisatud faili
        [changed] { $count } teie muudetud faili
       *[both] { $count } teie lisatud või muudetud faili
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } pandi arhiivi { $archive }
folders-added-moved = { $subject } teisaldati kausta { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } teisaldati arhiivi { $archive } asemel kausta { $folder }: { $why }
folders-added-deleted = { $subject } kustutati
folders-closed = Suleti { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Suleti { $name }. { $line }
folders-closed-unchanged = Suleti { $name }, kuid arhiiv ei muutunud
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Selles kaustas on { $count } teie lisatud fail. Sulgemine eemaldab kausta.
        [changed] Selles kaustas on { $count } teie muudetud fail. Sulgemine eemaldab kausta.
       *[both] Selles kaustas on { $count } teie lisatud või muudetud fail. Sulgemine eemaldab kausta.
    }
   *[other] { $whose ->
        [added] Selles kaustas on { $count } teie lisatud faili. Sulgemine eemaldab kausta.
        [changed] Selles kaustas on { $count } teie muudetud faili. Sulgemine eemaldab kausta.
       *[both] Selles kaustas on { $count } teie lisatud või muudetud faili. Sulgemine eemaldab kausta.
    }
}
folders-item-changed = { $name } (muudetud)
folders-item-gone = { $name } (kadunud)
folders-close-title = Kausta sulgemine
folders-none-open = Ükski arhiiv pole kaustana avatud.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Kaust { $name } jäi avatuks, kui BeeZip või Windows viimati seiskus, ja on nüüd suletud. Teie lisatud või muudetud failid on siin: { $where }.
folders-cleaned-several = { $count } kausta jäi avatuks, kui BeeZip või Windows viimati seiskus, ja on nüüd suletud. Teie lisatud või muudetud failid on siin: { $where }.
folders-cleaned-one = Üks kaust jäi avatuks, kui BeeZip või Windows viimati seiskus, ja on nüüd suletud. Teie lisatud või muudetud failid on siin: { $where }.
folders-kept-title = Teie lisatud või muudetud failid säilitati

job-extracting = Arhiivi { $name } ekstraktimine
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Üksuse { $what } ekstraktimine arhiivist { $name }
job-extracting-items-from = { $count ->
    [one] { $count } üksuse ekstraktimine arhiivist { $name }
   *[other] { $count } üksuse ekstraktimine arhiivist { $name }
}
job-measuring = Arhiivi { $name } mõõtmine

## Dragging files out of an archive into Explorer.

drag-failed = Väljalohistamine
drag-changed-since-signed = See muutus pärast allkirjastamist, seega selle faile välja ei lohistata: kui soovite neid siiski, ekstraktige need siit.
drag-too-big = See on { $size }, rohkem kui lohistamise piir { $cap }: Failihaldur lakkaks reageerimast, kuni kõik on ekstraktitud. Ekstraktige see hoopis siit.

## Unlocking an encrypted archive.

unlock-kept = BeeZip hoiab seda arhiivi lukust avatuna, kuni sulgete selle vahekaardi, ega salvesta kunagi seda, mida tipite.

job-opening = Faili { $name } avamine
# { $what } is a file in the archive { $name }.
job-updating-in = Faili { $what } värskendamine arhiivis { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZipi allkirjavõti (ML-DSA-65 ja Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algoritm, mida BeeZip ei tunne
# Whom a signature is from, inside the lines below.
signer-you = { $name } (teie)
signer-expired = { $name }, kelle sertifikaat on aegunud
signer-revoked = { $name }, kelle sertifikaat on tühistatud
signer-unknown = tundmatu allkirjastaja
signer-own-key = { $name } (teie allkirjavõti)
signer-certificate = { $subject } (sertifikaat)
signatures-changed = Muudetud pärast allkirjastamist
signatures-unchecked = { $count ->
    [one] Allkirjastatud, kuid allkirja ei saanud kontrollida
   *[other] Allkirjastatud, kuid allkirju ei saanud kontrollida
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Allkirjastanud { $signers }
signatures-signed-by-unchecked = Allkirjastanud { $signers }; veel { $count } allkirja ei saanud kontrollida
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Ka selle allkiri eemaldatakse. Seejärel pakub BeeZip selle uuesti allkirjastamist teie võtmega { $keys }.
   *[other] Ka selle { $count } allkirja eemaldatakse. Seejärel pakub BeeZip selle uuesti allkirjastamist teie võtmega { $keys }.
}
signatures-dropped = { $count ->
    [one] Ka selle allkiri eemaldatakse: ainult selle allkirjastaja saab selle uuesti allkirjastada.
   *[other] Ka selle { $count } allkirja eemaldatakse: ainult selle allkirjastajad saavad selle uuesti allkirjastada.
}

keys-reading = Teie võtmete lugemine
certificates-reading = Teie sertifikaatide lugemine
certificate-expired-warning = selle sertifikaat on aegunud, kuid see ei takista arhiivi avamast
certificate-untrusted-warning = süsteem ei usalda selle sertifikaati, kuid see ei takista arhiivi avamast

## Changing an archive.

edit-earlier-version = Varasem versioon on kirjutuskaitstud.
edit-reading = Arhiivi lugemine…
delete-question-one = Kas kustutada { $name } arhiivist { $archive }?
delete-question = { $count ->
    [one] Kas kustutada { $count } üksus arhiivist { $archive }?
   *[other] Kas kustutada { $count } üksust arhiivist { $archive }?
}
rename-empty = Nimi ei tohi olla tühi.
rename-separator = Nimi ei tohi sisaldada märke / ega \.
rename-dots = Nimi ei tohi olla { $name }.

## The Open dialog's file types.

filter-archives = Arhiivid
filter-all-files = Kõik failid

## The main window.

app-not-archive = { $name } pole arhiiv
app-not-archive-pack = BeeZip saab selle uude arhiivi pakkida: lohistage see aknale.
app-open-title = Arhiivi avamine
app-opening = Avamine
app-update-title = Värskenda kaustast
app-recovery-data-title = Taasteandmete lisamine
app-recovery-data-not-now = Arhiivile { $name } ei saa praegu taasteandmeid lisada.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Taasteandmed saavad olla ainult .bhive-arhiivil; { $name } on vormingus { $format }.
app-still-reading = Arhiivi { $name } loetakse veel.
app-protection-title = Kes saab selle avada
app-protection-earlier = { $name } on varasem versioon: arhiivi avamisviise saate muuta arhiivi enda vahekaardil.
app-protection-not-encrypted = { $name } pole krüptitud .bhive-arhiiv: sellel pole avamisviise, mida muuta.
app-sign-title = Allkirjastamine
app-sign-not-now = Arhiivi { $name } ei saa praegu allkirjastada.
app-sign-only-bhive = Allkirjastada saab ainult .bhive-arhiivi; { $name } on vormingus { $format }.
app-drop-cant-edit = Arhiivi { $name } ei saa redigeerida: laske lahti, et pakkida failid uude arhiivi
app-drop-add = Laske lahti, et lisada arhiivi { $name }
app-drop-open = Laske lahti arhiiv selle avamiseks või failid nende pakkimiseks

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Ava arhiiv…
palette-open-as-folder = Ava arhiiv kaustana…
palette-new = Uus arhiiv…
palette-extract = Ekstrakti arhiiv { $name }…
palette-test = Testi arhiivi { $name }
palette-open-folder = Ava arhiiv { $name } kaustana
palette-add-files = Lisa failid arhiivi { $name }…
palette-add-folder = Lisa kaust arhiivi { $name }…
palette-update = Värskenda arhiivi { $name } kaustast…
palette-rename = Nimeta ümber arhiivis { $name }
palette-delete = Kustuta valitud arhiivist { $name }
palette-convert = Teisenda arhiiv { $name }…
palette-info = Arhiivi { $name } teave
palette-encoding = Arhiivi { $name } nimede kodeering…
palette-protection = Kes saab avada arhiivi { $name }…
palette-sign = Allkirjasta arhiiv { $name }…
palette-recovery-data = Lisa arhiivile { $name } taasteandmed…
palette-repair = Paranda arhiiv { $name }…
palette-close = Sule arhiiv { $name }
palette-bench = Koodekite jõudlustest…
palette-settings = Sätted…
palette-about = Teave BeeZipi kohta

job-testing = Arhiivi { $name } testimine

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Failide lisamine arhiivi { $name }
browser-pick-folder-title = Kausta lisamine arhiivi { $name }
browser-test-damaged = Arhiiv { $name } on kahjustatud
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Kõik kirjed on endiselt loetavad.
browser-test-ok = Arhiiv { $name } on korras
browser-test-checked = { $count ->
    [one] { $count } kirje, { $size } kontrollitud.
   *[other] { $count } kirjet, { $size } kontrollitud.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Tee
browser-up = Üks kaust üles
browser-up-title = Üks kaust üles (Backspace)
browser-listing-cancelled = Loetlemine tühistati.
browser-couldnt-open = Arhiivi { $name } ei saanud avada
browser-list-again = Loetle uuesti
browser-open-left = Ava see, mis on alles
browser-open-left-hint = Selle arhiivi lõpp puudub. BeeZip saab siiski olemasolevas osas olevad failid loetleda ja ekstraktida.
browser-opening = Arhiivi { $name } avamine…
browser-extract-title = Ekstrakti (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Ekstrakti { $count } üksus
   *[other] Ekstrakti { $count } üksust
}
browser-extract-all = Ekstrakti kõik
browser-test-title = Testi arhiivi terviklust
browser-test = Testi
browser-open-folder = Ava kaustana
browser-open-folder-title = Ava kaustana: Failihaldur kuvab arhiivi failid ja iga programm saab neid avada
browser-info = Arhiivi teave
browser-add-files = Lisa failid…
browser-add-folder = Lisa kaust…
browser-update = Värskenda kaustast…
browser-rename = Nimeta ümber
browser-rename-title = Nimeta ümber (F2)
browser-delete = Kustuta
browser-delete-title = Kustuta (Del)
browser-convert = Teisenda…
browser-convert-title = Teisenda muusse vormingusse…
browser-sign = Allkirjasta…
browser-sign-title = Allkirjasta või eemalda allkirjad…
browser-resize-tree = Muuda kaustapuu suurust
browser-resize-preview = Muuda eelvaate suurust
browser-items = { $count ->
    [one] { $count } üksus
   *[other] { $count } üksust
}
browser-selected = Valitud: { $count }
browser-version-of = Versioon { $version } (kokku { $versions }), kirjutuskaitstud
browser-version = Versioon { $version }, kirjutuskaitstud
browser-cut-short = Viimane muudatus katkes
browser-missing-volumes = Kõik köited pole siin
browser-short-volumes = Kõik köited pole terved
browser-incomplete = Puudulik: näidatakse, mis on alles
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Ei saa redigeerida: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, pakituna { $packed }{ $encrypted ->
    [yes] , krüptitud
   *[no] { "" }
}{ $solid ->
    [yes] , pidev
   *[no] { "" }
}

job-listing = Arhiivi { $name } sisu loetlemine
job-compacting = Arhiivi { $name } kahandamine
job-repairing = Arhiivi { $name } parandamine
job-reading-versions = Arhiivi { $name } versioonide lugemine

## An archive's info.

info-reading = Lugemine…
info-format = Vorming
info-version = Versioon
# After the version: "3 of 5, read-only".
info-read-only = , kirjutuskaitstud
info-levels = Tasemed
info-entries = Kirjed
info-entries-value = { $entries }: { $files ->
    [one] { $files } fail
   *[other] { $files } faili
}, { $dirs ->
    [one] { $dirs } kaust
   *[other] { $dirs } kausta
}, { $links ->
    [one] { $links } link
   *[other] { $links } linki
}
info-size = Suurus
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, pakituna { $packed } ({ $ratio })
info-methods = Meetodid
info-encryption = Krüptimine
# { $names } is yes when the names are encrypted too.
info-encryption-none = Puudub
info-encryption-some = Mõned kirjed{ $names ->
    [yes] , sh nimed
   *[no] { "" }
}
info-encryption-all = Kõik kirjed{ $names ->
    [yes] , sh nimed
   *[no] { "" }
}
info-solid = Pidev
info-solid-blocks = { $solid ->
    [yes] Jah
   *[no] Ei
} ({ $count ->
    [one] { $count } plokk
   *[other] { $count } plokki
})
info-yes = Jah
info-no = Ei
info-sfx = Iselahtipakkiv
info-volumes = Köited
info-missing-volumes = Puuduvad köited
info-missing-volumes-hint = Faile, mille baite on neis kas või osaliselt, ei saa ekstraktida. Ülejäänuid saab.
info-short-volumes = Kärbitud köited
info-short-volumes-hint = Faile, mille baite on kas või osaliselt nende köidete lõpu järel, ei saa ekstraktida. Ülejäänuid saab.
info-locked = Lukustatud
info-locked-value = Jah, muudatuste eest
info-recovery-record = Taastekirje
info-comment = Kommentaar
info-note = Märkus

## A .bhive's versions, in its info.

versions-of = { $version } (kokku { $versions })
versions-repair-question = Kas parandada arhiiv { $name }?
versions-repair-body = Selle muutmine katkes. BeeZip kärbib selle versioonini { $version }, mis on viimane terviklik versioon, nii et see on selline, nagu oli enne seda muudatust. Muudatusega kirjutatu läheb kaotsi.
versions-repair-body-size = Selle muutmine katkes. BeeZip kärbib selle versioonini { $version }, mis on viimane terviklik versioon, nii et see on selline, nagu oli enne seda muudatust. Muudatusega kirjutatu ({ $size }) läheb kaotsi.
versions-repair = Paranda
versions-repair-button = Paranda…
versions-cut-short = Arhiivi { $name } muutmine katkes.
versions-cut-short-shown = BeeZip kuvab versiooni { $version }, mis on viimane terviklik versioon. Muudatusest järele jäänud { $size } saab ära lõigata.
versions-cut-short-shown-earlier = BeeZip kuvab versiooni { $version }, mis on viimane terviklik versioon. Muudatusest järele jäänud { $size } saab ära lõigata. Parandamiseks avage arhiivi enda vahekaart.
versions-title = Versioonid
versions-description = Iga muudatus lisatakse faili ja eelmine versioon jääb alles; seda saab avada kirjutuskaitstuna, kuni arhiivi kahandatakse.
versions-written = Kirjutatud
versions-signed = Allkirjastatud
versions-open = Ava
versions-current = (praegune)
versions-not-recorded = Pole kirjas
versions-shown-here = Kuvatud siin
versions-open-current = Ava praegune versioon
versions-open-version = Ava versioon { $version }
versions-open-version-title = Ava versioon { $version } kirjutuskaitstuna vahekaardil
versions-earlier-use = Varasemad versioonid kasutavad
versions-compact = Kahanda…
compact-title = Kas kahandada arhiiv { $name }?
compact-description = BeeZip kirjutab selle uuesti ilma selleta, mida kasutavad ainult varasemad versioonid. Versioone, mida alles ei jäeta, ei saa hiljem avada.
compact-description-size = BeeZip kirjutab selle uuesti ilma selleta, mida kasutavad ainult varasemad versioonid ({ $size }, kui ühtegi alles ei jäeta). Versioone, mida alles ei jäeta, ei saa hiljem avada.
compact = Kahanda
compact-keep = Alles jäetavad varasemad versioonid
compact-keep-none = Alles jääb ainult praegune versioon.
compact-keep-some = { $count ->
    [one] Alles jääb praegune versioon koos sellele eelnenud versiooniga.
   *[other] Alles jääb praegune versioon koos { $count } sellele eelnenud versiooniga.
}
compact-recovery-own = Säilita senised: { $amount }
compact-recovery-none = Puuduvad, nagu praegu
compact-recovery-off = Väljas: jäta välja
compact-recovery-off-hint = Kahandatud arhiivil neid pole.
compact-recovery-own-hint = Üks plokk kogu kahandatud arhiivi jaoks, selle mahuga.

## The tab strip.

tabs-label = Avatud arhiivid
tabs-open = Ava
tabs-open-title = Ava arhiiv (Ctrl+O)
tabs-new = Uus arhiiv
tabs-new-title = Uus arhiiv (Ctrl+N)
tabs-commands = Käsud
tabs-commands-title = Kõik käsud (Ctrl+K)

## The entry list's columns.

column-name = Nimi
column-size = Suurus
column-packed = Pakitud
column-modified = Muudetud
column-method = Meetod
column-crc = CRC
column-encrypted = Krüptitud
column-name-sort = Sordi nime järgi
column-size-sort = Sordi suuruse järgi
column-packed-sort = Sordi pakitud suuruse järgi
column-modified-sort = Sordi muutmisaja järgi
column-method-sort = Sordi meetodi järgi
column-crc-sort = Sordi CRC järgi
column-encrypted-sort = Sordi krüptimise järgi
# { $share } is a percentage: "36%".
entries-packed-share = { $share } selle suurusest
entries-loading = Laadimine

## The folder tree.

tree-label = Kaustad
tree-open = Laienda kaust { $name }
tree-close = Ahenda kaust { $name }
tree-failed = Seda kausta ei saanud loetleda.

job-planning = Arhiivi { $name } ekstraktimise kavandamine
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Nagu sätetes: { $value }

## The extract dialog.

extract-title = Ekstrakti arhiiv { $name }
extract = Ekstrakti
extract-to-title = Ekstraktimise sihtkoht
extract-show-plan = Kuva plaan
extract-changed-since-signed = Arhiiv { $name } muutus pärast allkirjastamist: ekstraktitav ei pruugi olla see, mille allkirjastaja lõi.
extract-anyway = Ekstrakti ikkagi
extract-destination = Sihtkoht
extract-smart = Arhiivi järgi nimetatud kausta, kui selles on rohkem kui üks üksus
extract-all-entries = Kõik kirjed
extract-selected-none = Valitud kirjed (ühtegi pole valitud)
extract-selected = Valitud kirjed ({ $count })
extract-existing = Olemasolevad failid
extract-overwrite-ask = Küsi iga kord
extract-overwrite-always = Asenda
extract-overwrite-newer = Asenda, kui arhiivis olev koopia on uuem
extract-overwrite-rename = Säilita mõlemad (uus nimetatakse ümber)
extract-overwrite-never = Jäta vahele
extract-password-hint = Ainult krüptitud kirjete jaoks.
extract-strip = Eemalda kaustad
extract-strip-hint = Nii mitu esimest kausta eemaldatakse iga kirje teelt.
extract-links = Loo sümboolsed lingid, mis jäävad sihtkoha sisse
extract-plan-empty = Midagi ei ekstraktitaks.
extract-plan = { $count ->
    [one] Kirjutataks { $count } kirje:
   *[other] Kirjutataks { $count } kirjet:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (vahele jäetud: { $why })

job-converting = Arhiivi { $name } teisendamine failiks { $output }
job-creating = Arhiivi { $name } loomine

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Puudub
level-name-fast = Kiire
level-name-balanced = Tasakaalus
level-name-high = Kõrge
level-name-max = Maksimaalne
level-note-none = Tihendamiseta
level-note-fast = zstd 3: kõige kiirem
level-note-balanced = zstd 6: kiire ja väike
level-note-high = LZMA2: väiksem, palju aeglasem
level-note-max = LZMA2: kõige väiksem, kõige aeglasem
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } on kõige kiirem, { $max } kõige väiksem
# { $value } is a level, or a level's name.
create-default = Vaikimisi { $value }.
create-default-configured = Vaikimisi { $value }, sätetest.
create-recovery-hint = Võimaldab käsul Paranda arhiivi kahjustatud osad baidihaaval taastada.
create-recovery-hint-off = Võimaldab käsul Paranda arhiivi kahjustatud osad baidihaaval taastada. Vaikimisi väljas.
create-recovery-hint-configured = Võimaldab käsul Paranda arhiivi kahjustatud osad baidihaaval taastada. Vaikimisi { $amount }, sätetest.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versioon { $version })
convert-keep-ways = Säilita, kes saab selle avada
convert-keep-ways-count = { $count ->
    [one] Säilita, kes saab selle avada: selle { $count } avamisviis
   *[other] Säilita, kes saab selle avada: selle { $count } avamisviisi
}
create-no-inputs = Lisage pakkimiseks failid või kaustad.
create-no-output = Valige, kuhu see salvestada.
convert-drops-encryption-password = Arhiiv { $name } on krüptitud: andke uuele arhiivile parool või kirjutage selle kirjed ilma paroolita.
convert-drops-encryption-way = Arhiiv { $name } on krüptitud: andke uuele arhiivile avamisviis või kirjutage selle kirjed krüptimata.
convert-drops-encryption-format = Arhiiv { $name } on krüptitud, kuid vormingut { $format } ei saa krüptida: kirjutage selle kirjed ilma paroolita või valige muu vorming.
create-weaker-zip = Zipi krüptimine jätab nimed, suurused ja kuupäevad loetavaks ning selle paroolide äraarvamine on kiire. .bhive peidab kõik ja muudab iga arvamiskatse aeglaseks.
create-weaker-7z = 7z-vormingu krüptimine ei märka muudetud baite ja selle paroolide äraarvamine on kiirem. .bhive peidab kõik ja muudab iga arvamiskatse aeglaseks.
create-use-bhive = Kasuta .bhive-vormingut
inputs-add-files-title = Failide lisamine
inputs-add-folders-title = Kaustade lisamine
inputs-label = Failid ja kaustad
inputs-list = Sisendid
inputs-empty = Lisage failid või kaustad või lohistage need siia.
inputs-remove = Eemalda { $name }
convert-title = Teisenda arhiiv { $name }
convert = Teisenda
create = Loo
create-instead = Failid lähevad selle asemel uude arhiivi.
convert-source = Allikas
create-save-as = Salvesta nimega
create-level = Tase
create-solid = Tihenda failid koos: väiksem, kuid ühe faili lugemine on aeglasem
create-threads-hint = Tühi väli kasutab konfiguratsioonifaili sätet; 0 tähendab üht lõime tuuma kohta.
create-password-hint = Krüptimiseta jätmiseks jätke tühjaks.
create-zipcrypto = ZipCrypto (nõrk, vanade tööriistade jaoks)
create-encrypt-names = Krüpti ka failinimed
convert-who-can-open = Kes saab selle avada
convert-keeps-ways-hint = Uus arhiiv avaneb samamoodi nagu { $name }. Käsuga „Kes saab selle avada“ saab seda hiljem muuta.
convert-new-ways = Uued avamisviisid, valitud allpool
convert-decrypt = Kirjuta arhiivi { $name } krüptitud kirjed ilma paroolita
convert-or-password = Või andke uuele arhiivile ülal parool.
convert-or-way = Või andke uuele arhiivile ülal avamisviis.
convert-cant-encrypt = Vormingut { $format } ei saa krüptida.
create-volumes = Tükelda köideteks
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Suurus, nt 100m, 4g või 700MB. Tühi tähendab üht faili.
create-volumes-none = Puudub
create-exclude = Jäta välja
create-exclude-hint = Üks muster rea kohta, nt *.tmp või node_modules.

job-adding-to = Lisamine arhiivi { $name }
job-checking = Arhiivi { $name } kontrollimine
job-updating = Arhiivi { $name } värskendamine

## Adding files to an archive.

edit-overwrite-ask = Küsi iga kord
edit-overwrite-always = Asenda arhiivi kirje
edit-overwrite-newer = Asenda, kui fail on uuem
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Säilita mõlemad, uus lisatakse nimega „nimi (1)“
edit-overwrite-never = Jäta fail vahele
add-no-inputs = Lisage failid või kaustad, mida sinna panna.
add-password-names = Tippige arhiivi parool: selle nimed on krüptitud.
add-password-new = Tippige uute failide jaoks parool või jätke need krüptimata.
add-names-encrypted-hint = Arhiivi nimed on krüptitud, seega saavad uued failid selle parooli.
add-unencrypted-hint = Uued failid lisatakse krüptimata, krüptitud failide kõrvale.
add-encrypt = Krüpti uued failid
add-title = Lisa arhiivi { $name }
add = Lisa
add-into = Sihtkaust
add-into-hint = Kaust arhiivi sees; tühi tähendab ülataset. Kui seda pole, see luuakse.
add-into-top = Arhiivi ülatase
add-already-there = Juba olemas
add-already-there-hint = Kui arhiivis on kirje sama teega nagu fail.
add-method-hint = Uutele failidele.
add-level-whole = Kogu arhiiv tihendatakse sellel tasemel uuesti.
add-level-own = Arhiivi enda tase, { $level }.
add-protection = Kaitse
add-protection-hint = Uued failid krüptitakse nagu ülejäänud ja samad avamisviisid avavad need. Avamisviiside muutmiseks kasutage käsku „Kes saab selle avada“.
add-drops-signatures = { $count ->
    [one] Lisamine muudab selle sisu, seega eemaldatakse selle allkiri. Allkirjastage see siin uuesti.
   *[other] Lisamine muudab selle sisu, seega eemaldatakse selle { $count } allkirja. Allkirjastage see siin uuesti.
}
add-sign-hint = Arhiiv allkirjastatakse, kui failid on lisatud.

## Updating an archive from a folder.

update-title = Värskenda arhiivi { $name } kaustast
update-no-folder = Valige kaust, millest seda värskendada.
update-nothing = Pole midagi värskendada: arhiiv vastab kaustale.
update-new = Uus
update-changed = Muudetud
update-unchanged = Muutmata
update-gone = Kadunud
update-description = Uued failid lisatakse ja muudetud asendatakse. Ülejäänud arhiivi ei puudutata.
update = Värskenda
update-folder = Kaust
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Selle failid on arhiivis asukohas { $path }/, nagu käsk Lisa kaust need salvestab.
update-folder-placeholder = Kaust kettal
update-into-hint = Kaust arhiivi sees, kuhu see lisati; tühi tähendab ülataset.
update-changes = Muudatused
update-remove = Eemalda failid, mida enam pole
update-content = Võrdle sisu (aeglasem)
update-content-hint = Fail, mille baidid erinevad, on muudetud.
update-time-hint = Fail, mille suurus või muutmisaeg erineb, on muudetud.
update-protection-hint = Uued failid krüptitakse nagu ülejäänud ja samad avamisviisid avavad need.
update-drops-signatures = { $count ->
    [one] Värskendamine muudab selle sisu, seega eemaldatakse selle allkiri. Allkirjastage see siin uuesti.
   *[other] Värskendamine muudab selle sisu, seega eemaldatakse selle { $count } allkirja. Allkirjastage see siin uuesti.
}
update-sign-hint = Arhiiv allkirjastatakse, kui see on värskendatud.
update-plan = Mis muutuks
update-checking = Arhiivi { $name } kontrollimine…
update-more = { $count ->
    [one] Veel { $count } muudatus
   *[other] Veel { $count } muudatust
}

job-deleting-from = Kustutamine arhiivist { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Üksuse { $what } ümbernimetamine arhiivis { $name }

sign-again-deleting = Kustutamine eemaldas selle allkirjad. Kas allkirjastada uuesti?
sign-again-renaming = Ümbernimetamine eemaldas selle allkirjad. Kas allkirjastada uuesti?
delete-cant-undo = Seda ei saa tagasi võtta.
rename-question = Kas nimetada { $from } ümber nimeks { $to }?
rename-new-name = Üksuse { $name } uus nimi

## A file opened from an archive and changed in its app.

changed-title = Faili { $name } muudeti
changed-question = Kas värskendada seda arhiivis { $name }?

## A program opened from an archive.

run-title = Kas käivitada programm { $name } arhiivist { $archive }?
run-description = Arhiividest pärit programmid võivad teie arvutit kahjustada. Windows kontrollib seda esmalt nagu allalaaditud faili.
run = Käivita

folders-list = Avatud kaustad
folders-heading = Kaustadena avatud
folders-copy-of = Arhiivi { $archive } koopia
folders-open-name = Ava { $name }
folders-open-in-explorer = Ava asukoht { $path } Failihalduris
folders-open = Ava
folders-close-name = Sule { $name }
folders-close-hint = Sule: kaust kaob
folders-closing-busy = Sulgemine…
folders-offer-title = Ava arhiiv { $name } kaustana
folders-offer-description = Windows saab kuvada arhiive kaustadena valikulise funktsiooniga Windows Projected File System. Kas lülitada see sisse? (Windows küsib luba.)
folders-extract-instead = Ekstrakti hoopis
folders-turn-on = Lülita sisse
folders-offer-note = „Ekstrakti hoopis“ paneb arhiivi koopia kausta: see võtab kettaruumi ja käsk Sule eemaldab selle.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows tuleb esmalt taaskäivitada
folders-no-projfs-restart = Funktsioon Projected File System on sisse lülitatud ja kuvab arhiive kaustadena pärast Windowsi taaskäivitamist. BeeZip saab selle asemel ekstraktida arhiivi { $name } koopia kausta.
folders-no-projfs-declined-title = Funktsiooni Projected File System ei lülitatud sisse
folders-no-projfs-declined = Windows ei saanud luba selle sisselülitamiseks. BeeZip saab selle asemel ekstraktida arhiivi { $name } koopia kausta.
folders-no-projfs-unsupported-title = See Windows ei saa kuvada arhiive kaustadena
folders-no-projfs-unsupported = Funktsioon Projected File System pole siin saadaval. BeeZip saab selle asemel ekstraktida arhiivi { $name } koopia kausta.
folders-no-projfs-failed-title = Funktsiooni Projected File System ei saanud kasutada
folders-no-projfs-failed = BeeZip saab selle asemel ekstraktida arhiivi { $name } koopia kausta.
folders-copy-note = Koopia võtab kettaruumi ja käsk Sule eemaldab selle.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arhiiv
folders-move-title = Kuhu teisaldada failid kaustast { $name }
folders-close-question = Kas sulgeda { $name }?
folders-keep = Säilita
folders-put = Pane arhiivi
folders-move = Teisalda…
folders-your-files = Teie failid
folders-more = ja veel { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] „Säilita“ paneb selle kausta „{ $folder }“ avatud kausta kõrvale. „Teisalda…“ paneb selle teie valitud kausta.
   *[other] „Säilita“ paneb need kausta „{ $folder }“ avatud kausta kõrvale. „Teisalda…“ paneb need teie valitud kausta.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] „Pane arhiivi“: { $archive } saab selle faili ja arhiivist eemaldatakse see, mis kaustast on kadunud.
       *[other] „Pane arhiivi“: { $archive } saab need failid ja arhiivist eemaldatakse see, mis kaustast on kadunud.
    }
   *[no] { $count ->
        [one] „Pane arhiivi“: { $archive } saab selle faili.
       *[other] „Pane arhiivi“: { $archive } saab need failid.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Paroolita jätmiseks jätke tühjaks.
password-hide = Peida parool
password-show = Kuva parool
password-suggest = Soovita parool
password-suggest-hint = Kuus juhuslikku sõna: umbes 77 bitti
password-cost = Äraarvamise kulu
password-cost-standard = Standardne: avamine võtab umbes 0,3 s ja vajab 1 GB mälu
password-cost-strong = Tugev: avamine võtab umbes 1 s ja vajab 2 GB mälu
filter-certificates = Sertifikaadid
filter-certificates-with-keys = Võtmetega sertifikaadid
recipients-pick-title = Krüpti sertifikaatidele
recipients-label = Inimesed ja võtmed
recipients-hint = Krüptige kellegi avalikule võtmele või sertifikaadile: ta avab selle oma privaatvõtmega.
recipients-chips = Krüptitud saajatele
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… või age1pq1… või kontakti nimi
recipients-input = Avalik võti või kontakt
recipients-add-contact = Lisa kontakt
recipients-add-contact-option = Lisa kontakt…
recipients-add-certificate = Lisa sertifikaat
recipients-add-certificate-option = Lisa sertifikaat…
certificate-file = Sertifikaadifail…
protection-recovery-key = Loo taastevõti: 48 numbrit, mis avavad selle, kui kõik muu nurjub; kuvatakse üks kord
protection-this-pc = Luba sellel arvutil seda avada võtmega, mis on selle TPM-is ega lahku sealt kunagi
protection-pin = Avamisviisi „See arvuti“ PIN-kood
protection-pin-placeholder = PIN-kood (valikuline)
protection-pin-hint = TPM kaitseb PIN-koodi äraarvamise eest. Ilma selleta saab seda avada igaüks, kes on selles arvutis teie kontoga sisse logitud.
protection-security-key = Luba turvavõtmel seda avada: Windows palub seda puudutada
protection-windows-hello = Luba Windows Hellol seda avada: teie nägu, sõrmejälg või PIN-kood, ainult selles arvutis
sign-with-pick-title = Allkirjasta sertifikaadifailiga
sign-with = Allkirjasta võtmega
sign-with-hint = Allkiri näitab, kes selle tegi ja et sellest ajast pole selles midagi muutunud.
sign-with-chips = Allkirjastavad võtmed
sign-with-none = Allkirjavõtmeid pole: looge üks sätetes
sign-with-dont = Ära allkirjasta
sign-with-add = Lisa allkirjastaja…

job-reading-who-can-open = Arhiivi { $name } avamisviiside lugemine
job-removing-way = Avamisviisi eemaldamine arhiivist { $name }
job-adding-ways = Avamisviiside lisamine arhiivile { $name }
job-new-key = Uue võtme loomine arhiivile { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Loo uus võti
new-key-description = Iga fail pitseeritakse uue võtmega uuesti ja iga avamisviis luuakse uuesti, nii et keegi, kes vana võtme alles hoidis, ei saa hilisemaid versioone avada.
new-key-recipients = Kas luua nende inimeste avamisviisid uuesti? Arhiiv ütleb, kes nad on, kuid igaüks, kellel oli selle võti, oleks võinud seda muuta: kontrollige iga võtit või sertifikaati.
new-key-recipients-list = Saajad
new-key-recipient-own = { $way }, teie võti { $name }
new-key-recipient-contact = { $way }, teie kontakt { $name }
new-key-certificate = Siin on teada ainult sertifikaadi subjekt, nagu arhiiv seda ütleb: enne uuesti loomist kontrollige seda selle omanikuga.
new-key-password-hint = { $count ->
    [one] Tippige selle parool uuesti või uus parool: vana ei saa tagasi lugeda. Parooli eemaldamiseks jätke väli tühjaks.
   *[other] Tippige selle parool uuesti või uus parool: vana ei saa tagasi lugeda. Sellel on { $count } parooli, uuel võtmel on üks. Parooli eemaldamiseks jätke väli tühjaks.
}
new-key-recovery-key = Taastevõti asendatakse uuega, mis kuvatakse üks kord: vana lakkab töötamast.
new-key-security-key = Iga turvavõtit tuleb puudutada.
new-key-windows-hello = Windows Hello küsib teie nägu, sõrmejälge või PIN-koodi.
new-key-this-pc = „See arvuti“ võib küsida oma PIN-koodi.
new-key-keep-portable = Säilitage vähemalt üks avamisviis, mis töötab ka teises arvutis.
who-remove-question = Kas eemaldada { $way } arhiivist { $name }?
who-remove-body = See ei ava enam arhiivi. Keegi, kes selle varem avas, võis selle võtme alles hoida: uus võti sulgeb neile hilisemad versioonid.
remove = Eemalda
who-title = Kes saab avada arhiivi { $name }
who-new-key-hint = Pitseeri kõik uue võtmega
who-new-key = Uus võti…
who-add-to-archive = Lisa arhiivi
who-add-way = Lisa avamisviis…
who-reading = Lugemine…
who-ways = Avamisviisid
who-your-key = (teie võti { $name })
who-contact = (kontakt { $name })
who-this-pc-only = Ainult selles arvutis.
who-post-quantum = Kvantkindel.
who-classic = Klassikaline: kvantarvuti suudaks selle avada.
who-last-stays = Viimane avamisviis, mis töötab teises arvutis, jääb alles
who-resists-quantum = Peab kvantarvutitele vastu: kõik avamisviisid on kvantkindlad.
who-doesnt-resist-quantum = Ei pea kvantarvutitele vastu: mõned avamisviisid kasutavad klassikalisi võtmeid.
who-removing-note = Avamisviisi eemaldamine ei võta seda tagasi: keegi, kes arhiivi varem avas, võis selle võtme alles hoida. Uus võti sulgeb neile hilisemad versioonid.
who-add-password = Lisa parool
who-add-password-hint = Kui te parooli lisada ei soovi, jätke väli tühjaks.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Kasuta turvavõtit või Windows Hellot
unlock-use-this-pc = Kasuta avamisviisi „See arvuti“ või oma sertifikaati
unlock-use-certificate = Kasuta oma sertifikaati
unlock-use-key = Kasuta oma võtit
unlock-use-password = Kasuta parooli
unlock-use-recovery-key = Kasuta taastevõtit
unlock-note-security-key = Windows palub puudutust, PIN-koodi või teie nägu.
unlock-note-pin = Windows võib küsida PIN-koodi.
unlock-with-this-pc = Ava lukust avamisviisiga „See arvuti“
unlock-pin-warning = Pärast mitut valet PIN-koodi blokeerib Windows TPM-i mõneks tunniks. Kui te pole kindel, avage see muul viisil.
unlock = Ava lukust
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arhiiv on krüptitud.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Sellega ei õnnestunud avada: { $reason }
unlock-failed = Sellega ei õnnestunud avada. Proovige uuesti või muud avamisviisi.
unlock-recovery-key-hint = 48 numbrit, 8 kuuekohalises rühmas.
unlock-here = Selles arvutis
unlock-elsewhere = Muud avamisviisid
unlock-not-here = { $way }: pole selles arvutis
unlock-this-job = BeeZip kasutab teie tipitut ainult selle töö jaoks ega salvesta seda kunagi.

job-signing = Arhiivi { $name } allkirjastamine
job-removing-signatures = Allkirjade eemaldamine arhiivist { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZipi taastevõti arhiivile { $name }
recovery-key-sheet-opens = See avab arhiivi { $path }, kui kõik muud avamisviisid nurjuvad.
recovery-key-sheet-keep-away = Igaüks, kellel see on, saab arhiivi avada: hoidke seda turvalises kohas, arhiivist eemal.
recovery-key-sheet-keep = Igaüks, kellel see on, saab arhiivi avada: hoidke seda turvalises kohas.
recovery-key-copied = Kopeeritud. Kleepige see turvalisse kohta, enne kui midagi muud kopeerite.
recovery-key-no-clipboard = Lõikelauale ei pääsenud juurde. Valige võti ja kopeerige see.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } taastevõti.txt
recovery-key-saved = Salvestatud asukohta { $path }. Hoidke faili kusagil mujal kui arhiivi kõrval.
recovery-key-saving = Taastevõtme salvestamine
recovery-key-printed = Saadetud printerisse. Hoidke lehte turvalises kohas.
recovery-key-title = Teie taastevõti
recovery-key-description = See avab arhiivi { $name }, kui kõik muud avamisviisid nurjuvad. BeeZip kuvab selle ainult seekord ega säilita seda.
recovery-key-copy = Kopeeri
recovery-key-save = Salvesta…
recovery-key-print = Prindi…
recovery-key-keep-hint = Igaüks, kellel see on, saab arhiivi avada. Hoidke seda arhiivist eemal: paberil või paroolihalduris.
recovery-key-noted = Olen selle üles kirjutanud

## Signing a .bhive.

sign-title = Allkirjasta arhiiv { $name }
sign-description = Allkiri näitab, kes selle sisu tegi ja et sellest ajast pole midagi muutunud. Avamisviiside muutmine säilitab allkirjad, failide muutmine eemaldab need.
sign = Allkirjasta
sign-its-signatures = Selle allkirjad
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Eemalda allkirjastaja { $signer } allkiri ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Teie võtmed, millega see on juba allkirjastatud: { $names }.

job-adding-contact = Kontakti { $name } lisamine

## A .bhive's signatures.

signature-status-valid = Kehtiv
signature-status-changed = Ei ühti: arhiiv muutus pärast allkirjastamist
signature-status-unknown-algorithm = Ei saanud kontrollida: algoritm, mida BeeZip ei tunne
signature-status-not-checked = Ei saanud kontrollida
contact-added = { $name } on kontakt
contact-added-body = Tema allkirjadel kuvatakse nüüdsest tema nimi.
contact-adding = Kontakti lisamine
contact-name = Kontakti nimi
contact-name-placeholder = Tema nimi
contact-add = Lisa kontaktidesse
signature-check-certificate = Süsteem ei usalda seda sertifikaati. Enne lisamist kontrollige selle sõrmejälge { $fingerprint } allkirjastajaga telefoni teel või isiklikult.
signature-check-fingerprint = Enne lisamist kontrollige sõrmejälge allkirjastajaga telefoni teel või isiklikult.
signatures-title = Arhiivi { $name } allkirjad
signature-signed-by = Allkirjastaja
signature-certificate-for = Sertifikaadi omanik
signature-as-certificate-says = { $subject }, nagu sertifikaat ütleb
signature-status = Olek
signature-known = Tuntud
signature-not-known = Ei: pole teie võti, kontakti võti ega süsteemi usaldatud sertifikaat
signature-fingerprint = Sõrmejälg
signature-certificate-fingerprint = Sertifikaadi sõrmejälg
signature-issued-by = Väljastaja
signature-algorithm = Algoritm
signature-algorithm-post-quantum = { $name }, kvantkindel
signature-signed-at = Allkirjastamise aeg
signature-claimed = { $time }, nagu allkirjastaja väidab: pole tõendatud
signature-note = Märkus
# { $note } comes from the engine, in English.
signature-cant-add = Seda ei saa teie kontaktidesse lisada: { $note }.
signature-untrusted = Süsteem ei usalda seda sertifikaati. Enne kui usaldate seda, mille allkirjastaja on allkirjastanud, kontrollige temaga sõrmejälge.
signature = Allkiri
signature-line-certificate-for = sertifikaadi omanik { $subject }
signature-details = Üksikasjad…

job-adding-recovery-data = Taasteandmete lisamine arhiivile { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Arhiiv { $name } paistab olevat kahjustatud. Selle taasteandmed võivad selle parandada.
damage-looks-because = Arhiiv { $name } paistab olevat kahjustatud: { $message }. Selle taasteandmed võivad selle parandada.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Mida need ei suuda parandada, läheb kaotsi: { $message }.
damage-reads-in-full = Kõik kirjed on endiselt täielikult loetavad.
damage-uncovered = Arhiiv { $name } on kahjustatud kohas, mida selle taasteandmed ei kata.
damage-uncovered-because = Arhiiv { $name } on kahjustatud kohas, mida selle taasteandmed ei kata: { $message }.
damage = Kahjustus
repair-button = Paranda…
damage-has-recovery-data = Sellel on taasteandmed, mis võivad selle parandada.
recovery-remove-question = Kas eemaldada arhiivist { $name } taasteandmed?
recovery-remove-body = BeeZip kirjutab arhiivi ilma nendeta uuesti, nagu kahandamisel. Pärast seda ei saa käsk Paranda selle kahjustusi parandada.
recovery-none = Puuduvad
recovery-add-button = Lisa taasteandmed…
recovery-remove-hint = Kirjuta arhiiv ilma taasteandmeteta uuesti
recovery-remove-button = Eemalda…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Taasteandmed { $mends }; { $before } → { $after }.
recovery-added = Arhiivile { $name } lisati taasteandmed
recovery-add-title = Lisa arhiivile { $name } taasteandmed
recovery-add-description = Taasteandmed võimaldavad käsul Paranda arhiivi kahjustatud osad baidihaaval taastada. Need lisatakse faili lõppu, seega ei vaja need parooli, säilitavad allkirjad ega lisa versiooni.
recovery-adding = Lisamine…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Sellel on nüüd taasteandmed: { $line }. Lisatavad katavad kogu arhiivi, olemasolevad jäävad alles, kuni arhiiv kahandatakse.
recovery-amount = Maht
recovery-amount-hint = Osa arhiivi suurusest. Suurem maht parandab rohkem kahjustusi ja suurendab faili sama palju.

## Repairing a damaged .bhive.

repair-no-file = Valige fail, kuhu kirjutada.
repair-same-file = Valige muu fail või parandage see kohapeal.
repair-lost = { $count ->
    [one] { $count } osas oli rohkem kahjustusi, kui taasteandmed parandavad, ja see jäeti nii, nagu oli: faile, mille baidid seal on, ei saa lugeda.
   *[other] { $count } osas oli rohkem kahjustusi, kui taasteandmed parandavad, ja need jäeti nii, nagu olid: faile, mille baidid seal on, ei saa lugeda.
}
repair-cut-short = Selle muutmine oli katkenud: parandatud arhiiv kärbiti versioonini { $version }, mis on viimane terviklik versioon ({ $before } → { $after }).
repair-nothing-mended = Arhiivis { $name } ei saanud midagi parandada.
repair-nothing-needed = Arhiivis { $name } polnud midagi vaja parandada.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Baidihaaval taastati { $rebuilt }.
repair-mended-where-it-is = Arhiiv { $name } parandati oma kohal.
repair-title = Paranda arhiiv { $name }
repair-showing = Parandatud arhiivi kuvamine
repair-open-it = Ava see
repair-mended-archive-label = Parandatud arhiiv:
repair-description = BeeZip kontrollib arhiivi selle taasteandmete abil ja taastab kahjustatud osad baidihaaval.
repair-repairing = Parandamine…
repair = Paranda
repair-mended-archive = Parandatud arhiiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Selle kõrvale, nimega { $name }
repair-to-file = Teise faili
repair-the-mended-archive = Parandatud arhiiv
repair-in-place = Kohapeal, arhiivi { $name } asemele
repair-failing-disk = Rikkis kettal on turvalisem kirjutada uus fail mujale.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Tühistatud. Failid, mille kirjutamist oli alustatud, eemaldati.
job-cancelled = Tühistatud.
# A line in a job's copied log.
job-log-warning = Hoiatus: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Arhiivis { $name } muudetaks { $count } kirje
   *[other] Arhiivis { $name } muudetaks { $count } kirjet
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] lisati { $count } fail
   *[other] lisati { $count } faili
}
edit-replaced = { $count ->
    [one] asendati { $count } kirje
   *[other] asendati { $count } kirjet
}
edit-removed = { $count ->
    [one] eemaldati { $count } kirje
   *[other] eemaldati { $count } kirjet
}
edit-renamed = { $count ->
    [one] nimetati ümber { $count } kirje
   *[other] nimetati ümber { $count } kirjet
}
# The last part was added files.
edit-done-to = Arhiiv { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = Arhiiv { $name }: { $parts }
# The last part was removed entries.
edit-done-from = Arhiiv { $name }: { $parts }
edit-nothing = Arhiivis { $name } ei muutunud midagi
edit-unchanged = { $count ->
    [one] { $count } fail muutmata
   *[other] { $count } faili muutmata
}
edit-in-place = salvestatud kohapeal
edit-copied = { $count ->
    [one] { $count } kirje kopeeriti muutmata
   *[other] { $count } kirjet kopeeriti muutmata
}
edit-recompressed = { $count ->
    [one] { $count } kirje tihendati uuesti
   *[other] { $count } kirjet tihendati uuesti
}
edit-skipped = { $count ->
    [one] { $count } fail jäeti vahele
   *[other] { $count } faili jäeti vahele
}
edit-unencrypted = { $count ->
    [one] { $count } uus fail on krüptimata
   *[other] { $count } uut faili on krüptimata
}
summary-volumes = { $count ->
    [one] { $count } köide
   *[other] { $count } köidet
}
summary-extract-would = { $count ->
    [one] Kausta { $dest } ekstraktitaks { $count } kirje
   *[other] Kausta { $dest } ekstraktitaks { $count } kirjet
}
summary-skipped = vahele jäetud: { $count }
summary-renamed = ümber nimetatud: { $count }
summary-extracted = { $count ->
    [one] Kausta { $dest } ekstraktiti { $count } fail, { $size }
   *[other] Kausta { $dest } ekstraktiti { $count } faili, { $size }
}
summary-create-would = { $count ->
    [one] Lisataks { $count } kirje
   *[other] Lisataks { $count } kirjet
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Kirjutati { $what }: { $count } fail, { $before } pakiti suuruseks { $after } ({ $ratio })
   *[other] Kirjutati { $what }: { $count } faili, { $before } pakiti suuruseks { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } kirje on korras (loeti { $size })
   *[other] Kõik { $count } kirjet on korras (loeti { $size })
}
summary-versions = { $count ->
    [one] { $count } versioon
   *[other] { $count } versiooni
}
summary-versions-cut-short = { $count ->
    [one] { $count } versioon; viimane muudatus katkes
   *[other] { $count } versiooni; viimane muudatus katkes
}
summary-compacted = { $count ->
    [one] Arhiiv { $name } kahandati, alles jäeti { $count } versioon
   *[other] Arhiiv { $name } kahandati, alles jäeti { $count } versiooni
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Arhiivile { $name } lisati taasteandmed, mis { $mends }
summary-convert-would = { $count ->
    [one] Kirjutataks { $count } kirje
   *[other] Kirjutataks { $count } kirjet
}
summary-converted = { $count ->
    [one] Kirjutati { $what }: { $count } fail, { $before } → { $after }
   *[other] Kirjutati { $what }: { $count } faili, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } kirje, mida see vorming ei saa sisaldada, jäeti välja
   *[other] { $text }; { $count } kirjet, mida see vorming ei saa sisaldada, jäeti välja
}
summary-opened = Avati { $path }
summary-wrote = Kirjutati { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } avamisviis, kvantkindel
       *[other] { $count } avamisviisi, kõik kvantkindlad
    }
    [some] { $count ->
        [one] { $count } avamisviis, klassikaline
       *[other] { $count } avamisviisi, osa neist klassikalised
    }
   *[none] { $count ->
        [one] { $count } avamisviis
       *[other] { $count } avamisviisi
    }
}
summary-signatures = { $count ->
    [0] Allkirju nüüd pole
    [one] Nüüd { $count } allkiri
   *[other] Nüüd { $count } allkirja
}
summary-folders = { $count ->
    [one] { $count } kaust avatud
   *[other] { $count } kausta avatud
}
summary-projfs-on = Windows Projected File System: sees
summary-projfs-off = Windows Projected File System: väljas
summary-projfs-restart_needed = Windows Projected File System: sees pärast Windowsi taaskäivitamist
summary-projfs-unsupported = Windows Projected File System: siin pole saadaval
summary-enabled-on = Funktsioon Windows Projected File System lülitati sisse
summary-enabled-restart_needed = Funktsioon Windows Projected File System lülitati sisse: see hakkab tööle pärast Windowsi taaskäivitamist
summary-enabled-declined = Funktsiooni Windows Projected File System ei lülitatud sisse: Windows ei saanud luba
summary-key-made = Loodi võti { $name } ({ $fingerprint })
summary-key-added = Lisati { $name } ({ $fingerprint })
summary-key-deleted = Kustutati { $name }
summary-key-exported = Võti eksporditi
summary-keys = { $count ->
    [one] { $count } võti
   *[other] { $count } võtit
}
summary-certificates = { $count ->
    [one] { $count } sertifikaat
   *[other] { $count } sertifikaati
}
job-no-clipboard = Lõikelauale ei pääsenud juurde
job-no-clipboard-body = Valige selle asemel töö tekst ja kopeerige see.
job-copy-hint = Kopeeri töö pealkiri, tulemus ja logi
job-copied = Kopeeritud
job-progress-bytes = { $done } / { $total }
job-progress-entries = { $count ->
    [one] { $done } / { $count } kirje
   *[other] { $done } / { $count } kirjet
}
job-progress-entries-done = { $count ->
    [one] { $count } kirje
   *[other] { $count } kirjet
}
job-not-done = Pole tehtud
job-hide-log = Peida logi
job-log = Logi ({ $count })
job-show-report = Kuva aruanne
job-log-label = { $title }: logi
job-log-more = { $count ->
    [one] Veel { $count } rida: nupp Kopeeri kopeerib kogu logi.
   *[other] Veel { $count } rida: nupp Kopeeri kopeerib kogu logi.
}
jobs-none = Töid pole
jobs-finished = { $count ->
    [one] { $count } lõpetatud töö
   *[other] { $count } lõpetatud tööd
}
jobs-running = { $count ->
    [one] { $count } töö pooleli
   *[other] { $count } tööd pooleli
}
jobs = Tööd
jobs-resize = Muuda tööpaani suurust
jobs-clear = Tühjenda lõpetatud
jobs-hide = Peida
jobs-show = Kuva
jobs-list = Tööde loend

## The report of an extraction that met unsafe entries.

report-title = Kirjed, mida ei ekstraktitud salvestatud kujul
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Vahele jäetud ({ $count })
report-renamed = Ümber nimetatud ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = sai nimeks
report-empty = Aruanne on tühi.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Midagi ei kirjutatud. Mida ei saa parandada, on kadunud; ekstraktimine toob siiski välja kõik failid, milleni kahjustus ei ulatu.
job-window-not-extracted = Ei ekstraktitud: see muutus pärast allkirjastamist.
job-window-changed-title = Arhiiv { $name } muutus pärast allkirjastamist
job-window-dont-extract = Ära ekstrakti
job-window-extract-anyway = Ekstrakti ikkagi
job-window-changed-warning = Ekstraktitav ei pruugi olla see, mille allkirjastaja lõi.
job-window-already-there = { $name } on juba olemas
job-window-skip = Jäta vahele
job-window-keep-both = Säilita mõlemad
job-window-replace = Asenda
job-window-add-to-it = Lisa sellesse
job-window-add-to-it-hint = „Lisa sellesse“ lisab failid sellesse arhiivi ja küsib nende kohta, mis seal juba on.
job-window-keep-both-hint = „Säilita mõlemad“ kirjutab selle kõrvale faili { $name }.
# How long a job has left: "2 min left".
job-time-left = { $time } jäänud
job-window-open-folder = Ava kaust
job-window-skipped = Vahele jäetud: arhiiv jäeti muutmata.
job-window-done = Valmis
job-window-cancelled = Tühistatud
job-window-failed = { $title } nurjus
job-window-some-failed = Valmis, kuid { $count }-st nurjus { $failed }
# Which step runs: "2 of 3".
job-window-position = { $position }/{ $count }
job-window-results = Tulemused

## Password and overwrite prompts.

password-needed = Vaja on parooli
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: „{ $name }“ on krüptitud.
password-this-job = BeeZip kasutab seda ainult selle töö jaoks ega salvesta seda kunagi.
overwrite-Replace = Asenda
overwrite-ReplaceAll = Asenda kõik
overwrite-Skip = Jäta vahele
overwrite-SkipAll = Jäta kõik vahele
overwrite-Rename = Säilita mõlemad
overwrite-already-in = { $name } on juba arhiivis { $archive }
overwrite-exists = Selle nimega fail on olemas
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Asenda“ paneb uue faili selle asemele, „Säilita mõlemad“ lisab selle uue nimega, nt „nimi (1).txt“.
overwrite-extracting-hint = „Säilita mõlemad“ ekstraktib selle uue nimega, nt „nimi (1).txt“.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = kõik
bench-cell-all-threads = { $cell }, kõik lõimed
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } lõim
   *[other] { $cell }, { $count } lõime
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Kuvatav kiirus
bench-compression-speed = Tihenduskiirus
bench-decompression-speed = Lahtipakkimiskiirus
bench-codecs = Koodekid
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 lõim · ■ mõned lõimed · ◆ kõik lõimed
bench-empty = Iga lahter kuvatakse siin, kui see on valmis.
bench-axis-compression = Tihenduskiirus, MB/s (logaritmiline skaala)
bench-axis-decompression = Lahtipakkimiskiirus, MB/s (logaritmiline skaala)
bench-axis-size = Suurus pärast tihendamist (väiksem on kõrgemal)
bench-tip-size = { $percent } suurusest ({ $size })
bench-tip-compressing = Tihendamine: { $speed }, { $memory } mälu
bench-tip-decompressing = Lahtipakkimine: { $speed }, { $memory } mälu
bench-results = Jõudlustesti tulemused
bench-codec = Koodek
bench-compressing = Tihendamine
bench-decompressing = Lahtipakkimine
bench-memory-compressing = Mälu tihendamisel
bench-memory-decompressing = Mälu lahtipakkimisel
bench-time = Aeg
# { $error } comes from the engine, in English.
bench-cell-failed = Nurjus: { $error }
bench-grid-default = Levinud koodekid ja tasemed (umbes 10 sekundit)
bench-grid-full = Kõik koodekid kõigil tasemetel (mõni minut)
bench-grid-threads = zstd ja xz 1, 4 ja kõigil lõimedel (64 MB, umbes minut)
bench = Jõudlustest
bench-pick-title = Jõudlustest faili põhjal
bench-description = Iga koodek tihendab näidise mälus ja pakib selle lahti. Midagi ei kirjutata.
bench-sample = Näidis
bench-sample-own = BeeZipi oma: 8 MB teksti, JSON-it, koodi, binaartabeleid ja juhuslikke baite
bench-sample-file = Fail, loetuna 16 lõiguna üle kogu faili
bench-file = Fail
bench-cells-label = Lahtrid
bench-cancelled = { $cells ->
    [one] Tühistati pärast { $cells } lahtrit, { $secs } s.
   *[other] Tühistati pärast { $cells } lahtrit, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } lahter { $secs } s jooksul, { $cpus } loogilisel protsessoril.
   *[other] { $cells } lahtrit { $secs } s jooksul, { $cpus } loogilisel protsessoril.
}
bench-failed = Nurjunud: { $count }.
bench-cell-of = Lahter { $cell }/{ $count }: { $current }
bench-preparing = Näidise ettevalmistamine…

## About BeeZip, and the update banner.

about-notices-failed = Teatisi ei saanud laadida. THIRD_PARTY_NOTICES.md on faili BeeZip.exe kõrval.
about-loading = Laadimine…
about-checking = Kontrollimine…
about-up-to-date = BeeZip { $version } on uusim versioon.
about-available-download = Saadaval on BeeZip { $version }: vahekaartide all olev riba laadib selle alla.
about-available-install = Saadaval on BeeZip { $version }: vahekaartide all olev riba installib selle.
about-store = Microsoft Store hoiab selle BeeZipi koopia ajakohasena.
about-check = Otsi värskendusi
about-update-check = Värskenduste otsimine
about-title = Teave BeeZipi kohta
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile }-järk.
about-version-commit = BeeZip { $version }, { $platform }, { $profile }-järk, sissekanne { $commit }.
about-license = Litsents: MIT või Apache-2.0, teie valikul.
about-formats = Vormingud
about-read = Lugemine
about-encrypt = Krüptimine
about-codecs = Koodekid: { $codecs }. Iga vormingu saab tükeldada köideteks („a.zip.001“…) ja tükeldatud arhiivi saab avada selle mis tahes osast.
about-notices = Kolmanda osapoole teatised
update-downloading-share = Allalaadimine… { $share }
update-downloading = Allalaadimine…
update-waiting = { $count ->
    [one] Ootamine, kuni töö on lõpetatud…
   *[other] Ootamine, kuni { $count } tööd on lõpetatud…
}
update-installing = Installimine; BeeZip taaskäivitub…
update-available = Saadaval on BeeZip { $version }.
update-whats-new = Mis on uut
update-download = Laadi alla
update-when-jobs-finish = Värskenda, kui tööd on lõpetatud
update-and-restart = Värskenda ja taaskäivita

## Copy as CLI.

cli-no-clipboard = Lõikelauale ei pääsenud juurde. Valige ülal olev rida ja kopeerige see.
cli-copy-hint = Kopeeri käsk beezip, mis teeb sama
cli-copy = Kopeeri CLI-käsuna
cli-password-left-out = Parool on välja jäetud, käsk küsib seda.

## The preview pane.

preview-too-big = See pilt on üle 16 MB, eelvaate jaoks liiga suur. Avamiseks ekstraktige see.
preview-cancelled = Eelvaade tühistati.
preview-first-64k = Kuvatakse esimesed 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Mõned baidid polnud UTF-8 ja neid kuvatakse märgina �.
preview-load-more = Laadi veel
preview-sha256-no-clipboard = Valige selle asemel SHA-256 ja kopeerige see.
preview-copy-sha256 = Kopeeri SHA-256
preview-copy-sha256-hint = Kopeeri faili SHA-256
preview-select = Eelvaate nägemiseks valige fail.
preview-solid = See arhiiv on pidev: faili eelvaade dekodeerib kõik, mis on selle plokis enne seda salvestatud, ja see võib võtta aega.
preview-files = Failide eelvaade

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Käsud
palette-placeholder = Tippige käsk või toiming…
palette-no-match = Ükski käsk ei sobi.
# The list of what matches what was typed, for screen readers.
palette-matches = Soovitused
form-no-arguments = Sellel käsul pole argumente.
form-choose = Vali…
form-default = Vaikimisi
form-one-per-line = Üks rea kohta

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (vaikelaiuse jaoks topeltklõpsake)
splitter-hint-height = { $label } (vaikekõrguse jaoks topeltklõpsake)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Avab arhiive, kvantkindel (age1pq1…)
key-kind-classic = Avab arhiive, klassikaline (age1…), vanemate age-tööriistade jaoks
key-kind-signing = Allkirjastab arhiive (bzsig1…)
key-kind-short-post-quantum = Avab arhiive, kvantkindel
key-kind-short-classic = Avab arhiive, klassikaline
key-kind-short-signing = Allkirjastab arhiive
key-kind-short-certificate = Sertifikaat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, väljastaja { $issuer }
contact-certificate-self = { $who }, iseallkirjastatud
contact-certificate-until = { $text }, kehtib kuni { $day }
contact-certificate-expired = { $text }, aegus { $day }
keys-sealed-windows = Privaatvõtmeid hoiab Windows teie konto jaoks pitseerituna ja need ei lahku sellest arvutist kunagi, kui te neid ei varunda.
keys-sealed-macos = Privaatvõtmeid hoitakse teie sisselogimise võtmehoidjas (login Keychain) ja need ei lahku sellest Macist kunagi, kui te neid ei varunda.
keys-sealed-other = Privaatvõtmeid hoitakse failides, mida saate lugeda ainult teie, nagu age ja ssh oma võtmeid hoiavad.
keys-no-clipboard-body = Klõpsake akent ja proovige uuesti.
keys-backup-title = Varunda võti { $name }
keys-backup-description = Igaüks, kellel see on, saab avada kõik, mida see võti avab, või allkirjastada teie nimel. Hoidke seda võrguühenduseta, turvalises kohas.
keys-private-copied = Privaatvõti kopeeriti
keys-certificate-copied = Võtme { $name } sertifikaat kopeeriti
keys-public-copied = Võtme { $name } avalik võti kopeeriti
keys-show-private-question = Kas kuvada võtme { $name } privaatvõti?
keys-show-private-body = { $signing ->
    [yes] Igaüks, kellel see on, saab avada kõik, mida see avab, või allkirjastada teie nimel.
   *[no] Igaüks, kellel see on, saab avada kõik, mida see avab.
}
keys-show-it = Kuva see
keys-delete-own-signing = Selle võtmega ei saa te enam allkirjastada.
keys-delete-own = Arhiive, mida avab ainult see võti, ei saa enam avada.
keys-delete-contact = Teie loodavad arhiivid ei paku seda enam.
keys-delete-question = Kas kustutada võti { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, lisatud { $date }
# { $reason } comes from the system, in English.
keys-refused = Tema allkirjad tuntakse ära, kuid arhiive ei saa sellele krüptida: { $reason }
keys-copy-certificate = Kopeeri võtme { $name } sertifikaat
keys-copy-public = Kopeeri võtme { $name } avalik võti
keys-copy-certificate-hint = Kopeeri sertifikaat (PEM)
keys-copy-public-hint = Kopeeri avalik võti jagamiseks
keys-backup-hint = Kuva privaatvõti varundamiseks
keys-backup = Varunda…
keys-delete-name = Kustuta võti { $name }
keys-ready = Võti { $name } on valmis
keys-ready-signing = Valige see jaotises „Allkirjasta võtmega“.
keys-ready-share = Jagage selle avalikku võtit, et teised saaksid teile krüptida.
keys-make = Loo võti
keys-name-placeholder = Nimi, nt Töö
keys-what-for = Milleks see on
keys-make-button = Loo
keys-add = Lisa võti või sertifikaat
filter-keys-certificates = Võtmed ja sertifikaadid
keys-one-of-yours = { $name } on üks teie võtmetest
keys-add-hint = Avalikust võtmest (age1…, age1pq1…, bzsig1…) või kellegi sertifikaadist (.cer, .crt, .der, .pem) saab kontakt, privaatvõtmest saab teie oma võti.
keys-whose = Kelle oma see on
keys-paste-instead = Kleebi selle asemel
keys-key = Võti
keys-paste-placeholder = Kleepige võti või sertifikaat siia
keys-from-file = Failist…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Saab krüptida ja allkirjastada
certificate-can-encrypt = Saab krüptida
certificate-can-sign = Saab allkirjastada
certificate-cant = Ei saa kasutada
certificate-key-software = selle privaatvõti on siin
certificate-key-smart-card = selle privaatvõti on kiipkaardil
certificate-key-tpm = selle privaatvõti on TPM-is
certificate-key-file = selle privaatvõti on failis
certificate-no-key = privaatvõtit siin pole
certificate-untrusted = süsteem ei usalda seda
certificate-expired = aegunud
certificates-list-failed = Sertifikaate ei saanud loetleda: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Salvedes Isiklik ja Teised inimesed pole ühtegi sertifikaati, millega saaks krüptida või allkirjastada.
certificates-none-macos = Teie võtmehoidjas (Keychain) pole ühtegi sertifikaati, millega saaks krüptida või allkirjastada.
certificates-none-other = Linuxis tulevad sertifikaadid failidest: valige üks jaotises „Inimesed ja võtmed“.
certificates-title = Sertifikaadid
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Väljastaja { $issuer }, { $algorithm }, kehtib kuni { $date }
certificate-line-store = Väljastaja { $issuer }, { $algorithm }, kehtib kuni { $date }, salves { $store }
certificate-store-other-people = Teised inimesed
certificate-store-personal = Isiklik
certificate-cant-encrypt = Ei saa krüptida: { $reason }
keys-yours = Teie võtmed
# { $sealed } says where the private keys are kept.
keys-yours-description = Võtmed, millele saab arhiive krüptida, ja võtmed, mis neid allkirjastavad. { $sealed }
keys-list-failed = Teie võtmeid ei saanud loetleda: { $error }
keys-none = Võtmeid veel pole.
keys-contacts = Kontaktid
keys-contacts-description = Teiste inimeste avalikud võtmed ja sertifikaadid nimepidi, et neile krüptida ja nende allkirju tunda.
keys-no-contacts = Kontakte veel pole.
certificates-description = Süsteemi sertifikaadid, millega saab arhiive krüptida või allkirjastada.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = tee väljub kaustast (..)
skip-reason-outside-dest = väljaspool sihtkohta
skip-reason-links-disabled = lingid on välja lülitatud
skip-reason-link-outside = link viib väljapoole
skip-reason-link-target-missing = lingi siht puudub
skip-reason-invalid-path = sobimatu tee
skip-reason-unsupported = pole toetatud
skip-reason-unreadable = loetamatu
skip-reason-exists = on juba olemas
skip-reason-not-newer = pole uuem
skip-reason-blocked = blokeeritud
skip-reason-link-failed = linki ei saanud luua
