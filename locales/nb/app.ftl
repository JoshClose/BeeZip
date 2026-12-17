# BeeZip's app, in Norwegian Bokmål (nb).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (nb): the words this translation uses throughout.
# archive → arkiv
# entry → element (an archive's entries, as Explorer counts items: "3 elementer")
# item (a file or folder, as Explorer counts them) → element
# file → fil
# folder → mappe
# extract → pakke ut (as Explorer's "Pakk ut alle"); a job's title: "Utpakking av a.zip"
# compress → komprimere (as Explorer's "Komprimer til")
# add → legge til ("Legg til i «a.zip»"); a job's title: "Tilføyelse av filer til a.zip"
# open → åpne
# test → teste
# convert → konvertere
# repair → reparere; the result is "det reparerte arkivet"
# mend → utbedre (damage: "utbedre skader")
# rebuild (damaged parts) → gjenoppbygge
# recovery data → gjenopprettingsdata (plural: "gjenopprettingsdataene … de")
# recovery key → gjenopprettingsnøkkel (as Windows' BitLocker names its own)
# password → passord
# key → nøkkel
# public key → offentlig nøkkel
# private key → privat nøkkel
# signing key → signeringsnøkkel
# contact → kontakt
# certificate → sertifikat
# certificate's subject → emne
# fingerprint → fingeravtrykk
# signature / sign → signatur / signere
# signer → underskriver (as Windows' Digital Signatures tab names it)
# encrypt / encrypted → kryptere / kryptert
# unlock → låse opp
# way in → tilgang (plural: tilganger)
# post-quantum / classic → kvantesikker / klassisk
# overwrite → overskrive; replace → erstatte
# skip → hoppe over
# job → jobb (job window → jobbvindu); a job's title is a noun phrase: "Utpakking av a.zip"
# version → versjon
# compact → kompaktere
# cut short (an edit) → avbrutt
# cut back (to a version) → rulle tilbake
# in place → på stedet
# damaged / damage → skadet (plural: skadde) / skade
# settings → innstillinger
# preview → forhåndsvisning
# preview pane → forhåndsvisningsrute
# right-click menu → hurtigmeny
# Explorer → Filutforsker
# open as a folder → åpne som mappe
# put in archive → legge i arkivet
# mark of the web → nedlastingsmerke (Mark of the Web)
# volume (of a split archive) → volum (plural: volumer)
# split (archive) → oppdelt
# compression level → komprimeringsnivå, nivå
# solid → solid
# tab → fane
# select → merke (as Windows' "Merk alt")
# read-only → skrivebeskyttet
# This PC → Denne PC-en
# PIN → PIN-kode
# security key → sikkerhetsnøkkel
# Projected File System → Windows Projected File System (as Windows Features lists it)
# clipboard → utklippstavle
# turn on / off → slå på / av
# benchmark → ytelsestest
# codec → kodek
# thread → tråd
# KiB, MiB, GiB, TiB, PiB → kB, MB, GB, TB, PB (as Norwegian Windows writes them)
# Ctrl, Del, Backspace → Ctrl, Del, Tilbake (Microsoft's Norwegian key names)
# a button or command named in a sentence → "Med Behold …", "knappen Hvem kan åpne dette"
# Address: "du". Quotation marks: «…».

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip fant det ikke.
error-UnsupportedFormat = BeeZip kan ikke åpne denne filtypen.
error-UnsupportedOperation = BeeZip kan ikke gjøre det med dette arkivet.
error-PasswordRequired = Det krever et passord.
error-WrongPassword = Passordet er feil.
error-Corrupt = Arkivet er skadet.
error-OutsideSandbox = Det er utenfor mappene BeeZip har lov til å skrive til her.
error-KeyRequired = Det er kryptert, og ingenting her kan åpne det.
error-SignatureRequired = Det er ikke signert av den underskriveren det må være signert av.
error-Conflict = Noe finnes der allerede.
error-LimitExceeded = Det går over en av grensene i BeeZip.
error-Cancelled = Avbrutt.
error-BackendUnavailable = Noe BeeZip trenger for dette, er ikke tilgjengelig.
error-Io = Lesing eller skriving av en fil mislyktes.
error-Unsafe = Noen elementer ble utelatt: det var ikke trygt å pakke dem ut.
error-InvalidArgs = BeeZip ble bedt om noe den ikke kan gjøre.
error-Internal = Noe gikk galt i BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } skadet element ({ $what })
   *[other] { $count } skadde elementer ({ $what })
}
error-already-exists = `{ $path }` finnes allerede
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } utrygt element ble hoppet over
   *[other] { $count } utrygge elementer ble hoppet over
}; { $files ->
    [one] { $files } fil pakket ut til { $dest }
   *[other] { $files } filer pakket ut til { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` ble ikke pakket ut: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arkivet har gjenopprettingsdata, som kan utbedre det: { $command }
error-recovery-mends = { $error }. Det er skadet på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} ({ $size }), og gjenopprettingsdataene kan utbedre det: { $command }
error-recovery-mends-itself = { $error }. Det er skadet på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} i selve gjenopprettingsdataene, og gjenopprettingsdataene kan utbedre det: { $command }
error-recovery-too-much = { $error }. Det er skadet på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} ({ $size }), og det er mer enn gjenopprettingsdataene utbedrer (opptil { $most } steder, eller { $run } sammenhengende), så de kan ikke utbedre det
error-recovery-too-much-itself = { $error }. Det er skadet på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} i selve gjenopprettingsdataene, og det er mer enn gjenopprettingsdataene utbedrer (opptil { $most } steder, eller { $run } sammenhengende), så de kan ikke utbedre det
error-recovery-no-damage = { $error }. Gjenopprettingsdataene finner ingen skade i det de dekker, så de kan ikke utbedre dette

## The welcome screen, shown with no archive open.

welcome-drop-here = Slipp filer her
welcome-drop-to-open = Slipp for å åpne
welcome-intro = Slipp et arkiv for å bla gjennom det, eller filer og mapper for å pakke dem i et nytt. BeeZip leser zip, 7z, RAR, tar og komprimerte filer, også oppdelte arkiver.
welcome-open = Åpne arkiv…
welcome-open-as-folder = Åpne som mappe…
welcome-open-as-folder-title = Vis et arkiv som en mappe alle programmer kan bruke
welcome-new = Nytt arkiv…
welcome-settings = Innstillinger
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K viser alle kommandoer.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Vil du åpne arkiver med BeeZip?
default-app-choose = Velg BeeZip…
default-app-not-now = Ikke nå
default-app-close = Lukk
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = I Windows kan du velge BeeZip for hver filtype du bruker, på siden for BeeZip i Innstillinger.
default-app-windows-settings = I Windows kan du velge BeeZip for hver filtype du bruker, under Innstillinger → Apper → Standardapper.
default-app-other = BeeZip blir appen for zip, 7z, tar og de andre arkivene den leser.
default-app-macos = BeeZip blir appen for zip, 7z, tar og de andre arkivene den leser. macOS kan be deg om å bekrefte.
default-app-choosing = Velger BeeZip
default-app-another = En annen app

opening-title = Åpning av arkiver
opening-description = { $platform ->
    [windows] Appen Filutforsker bruker til å åpne hver arkivtype.
    [macos] Appen Finder bruker til å åpne hver arkivtype.
   *[other] Appen filbehandleren din bruker til å åpne hver arkivtype.
}
opening-now = Nå
opening-checking = Kontrollerer…
opening-check-failed = Kunne ikke kontrollere: { $error }
opening-unknown = Systemet oppgir ikke hvilken app som åpner hver type.
opening-windows-asks = Windows spør
opening-no-app = Ingen app
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip fra Microsoft Store
opening-copy-in = BeeZip i { $folder }
opening-another-copy = En annen kopi av BeeZip
opening-no-types = Ingen typer ennå
opening-not-installed = Denne kopien av BeeZip er ikke installert, så den lar filtypene være i fred.
opening-default-apps = Standardapper
opening-default-apps-title = Siden for BeeZip i Innstillinger i Windows, der du velger den for hver type
opening-with-beezip = Åpne arkiver med BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Innstillinger
settings-description = Endringer lagres etter hvert som du gjør dem.
settings-created-later = (opprettes når du endrer en innstilling)
settings-open-config = Åpne config.toml
settings-opening-config = Åpner config.toml
settings-show-in-folder = Vis i mappe
settings-showing-config = Viser config.toml
settings-done = Ferdig
settings-load-failed = Kunne ikke lese innstillingene: { $error }
settings-config-broken = config.toml kan ikke brukes, så BeeZip bruker standardverdiene til filen er rettet. Hvis du endrer en innstilling her, rettes filen så sant den fortsatt er gyldig TOML.
settings-paths-none = Ingen

settings-appearance = Utseende
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] System følger lys eller mørk modus i macOS.
    [linux] System følger lys eller mørk modus i systemet.
   *[windows] System følger lys eller mørk modus i Windows.
}
theme-system = System
theme-light = Lys
theme-dark = Mørk

settings-language = Språk
settings-language-system = { $platform ->
    [macos] Samme som macOS ({ $name })
    [linux] Samme som systemet ({ $name })
   *[windows] Samme som Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Appen, jobbvinduene, hurtigmenyen i Filutforsker og forhåndsvisningsruten. Kommandolinjen forblir på engelsk.
   *[other] Appen. Kommandolinjen forblir på engelsk.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Oversatt av Claude (KI).
settings-language-correct = Foreslå en rettelse
settings-language-pseudo = Pseudospråk, for testing

settings-extracting = Utpakking
settings-extract-overwrite = En fil finnes der allerede
overwrite-ask = Spør
overwrite-always = Erstatt den
overwrite-newer = Erstatt den hvis kopien i arkivet er nyere
overwrite-rename = Behold begge, og gi den nye et nytt navn
overwrite-never = Behold den eksisterende filen
settings-links = Koblinger
settings-links-hint = Når dette er av, hoppes symbolske og harde koblinger i et arkiv over.
settings-links-check = Opprett koblingene et arkiv inneholder
settings-motw = Nedlastingsmerke
settings-motw-hint = { $platform ->
    [macos] macOS kontrollerer en app som er merket som lastet ned fra Internett, før den åpnes første gang.
   *[other] Windows advarer før åpning av filer som er merket som lastet ned fra Internett.
}
settings-motw-all = { $platform ->
    [macos] Behold det på de utpakkede filene, slik Arkivverktøy gjør
   *[other] Behold det på de utpakkede filene, slik Filutforsker gjør
}
settings-motw-none = Ikke legg det på
settings-names = Navnekoding
settings-names-hint = For navn et arkiv lagrer som byte: zip-filer uten UTF-8-flagget, og tar-filer. Hver fane kan velge sin egen.
settings-threads = Tråder
settings-extract-threads-hint = For zip og xz. 0 er én per kjerne; 1 bruker én.

settings-editing = Redigering
settings-editing-description = Når filer legges til i et arkiv, fra dialogboksen Legg til eller med beezip add.
settings-edit-overwrite = Et element finnes der allerede

settings-creating = Oppretting
settings-create-threads-hint = 0 er én per kjerne.
settings-recovery = Gjenopprettingsdata
settings-recovery-hint = For nye .bhive-arkiver, fra Nytt arkiv og kommandolinjen: lar Reparer gjenoppbygge skadde deler byte for byte.
settings-codec = Kodek for enkeltfiler
settings-codec-hint = Det beezip compress bruker når ingen kodek er angitt.

settings-levels = Komprimeringsnivåer
settings-levels-description = { $platform ->
    [windows] Nivået BeeZip komprimerer med når du ikke velger et, for eksempel fra hurtigmenyen i Filutforsker eller kommandolinjen. Nytt arkiv og Legg til filer starter også på det. Lavere er raskere; høyere gir mindre filer. Til du flytter en glidebryter, beholder hvert format sin egen standard.
   *[other] Nivået BeeZip komprimerer med når du ikke velger et, for eksempel fra kommandolinjen. Nytt arkiv og Legg til filer starter også på det. Lavere er raskere; høyere gir mindre filer. Til du flytter en glidebryter, beholder hvert format sin egen standard.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = For { $what }.
settings-levels-and = { $first } samt { $second }
settings-levels-files = filer av typen { $list }
settings-levels-streams = { $name }-strømmer
settings-levels-archives = arkiver av typen { $list }
settings-levels-default-of = Standard for { $name } er { $level }.
level-default = { $level } (standard)
level-reset = Tilbakestill { $name } til standard
level-reset-all-title = Tilbake til standardverdiene
level-reset-title = Tilbake til standardverdien, { $level }

settings-limits = Grenser
settings-limits-description = Det som stopper zip-bomber og arkiver som løper løpsk. Tomt setter en grense tilbake til standard.
settings-expansion = Utvidelse
settings-expansion-hint = Det meste et arkiv kan vokse: utpakket størrelse delt på pakket størrelse.
settings-entries = Elementer
settings-entries-hint = Det høyeste antallet elementer et arkiv kan inneholde.
settings-memory = Dekoderminne
settings-memory-hint = I MB, for hver dekoder.
settings-total = Total størrelse
settings-total-hint = Det meste én jobb kan pakke ut, i byte.
settings-unlimited = Ubegrenset

settings-job-windows = Jobbvinduer
settings-job-windows-description = Hurtigmenyen i Filutforsker åpner ett for hvert klikk: Pakk ut her, Test arkivet, Legg til i…
settings-when-done = Når den er ferdig
settings-close-when-done = Lukk vinduet etter et vellykket resultat der ingenting ble hoppet over eller fikk nytt navn

settings-store = Microsoft Store
settings-store-description = Microsoft Store holder denne kopien av BeeZip oppdatert.
settings-store-local-cache = Disse innstillingene ligger i Store-pakkens egen mappe, som Windows fjerner når BeeZip avinstalleres.
settings-updates = Oppdateringer
settings-updates-description = BeeZip spør GitHub om den nyeste versjonen. En oppdatering lastes ned og installeres bare når du klikker på den.
settings-look-for-updates = Se etter oppdateringer
settings-updates-check = Når BeeZip starter, høyst én gang om dagen

settings-mcp = MCP-server
settings-mcp-description = For beezip mcp, som KI-assistenter bruker. Flaggene --root og --read-only går foran disse.
settings-mcp-roots = Kan skrive under
settings-mcp-roots-hint = Én mappe per linje. Uten noen kan assistenter lese arkiver, men ikke skrive noe.
settings-read-only = Skrivebeskyttet
settings-read-only-check = Tilby bare kommandoene som ikke skriver

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Meny i Filutforsker
explorer-description = Elementene til BeeZip i hurtigmenyen i Filutforsker, og forhåndsvisningsruten, for Windows-kontoen din.
explorer-menu = Meny
explorer-checking = Kontrollerer…
explorer-only-windows = Menyen i Filutforsker finnes bare i Windows.
explorer-check-failed = Kunne ikke kontrollere menyen: { $error }
explorer-installed-top = Installert: elementer på øverste nivå
explorer-installed-submenu = Installert: en undermeny «BeeZip»
explorer-installed-modern-dev = Installert: menyen i Windows 11, som utviklingspakke
explorer-installed-modern = Installert: menyen i Windows 11
explorer-from-store = Levert av Microsoft Store-pakken
explorer-not-installed = Ikke installert
explorer-other-store = BeeZip fra Microsoft Store er også installert, så Filutforsker viser to BeeZip-menyer. Avinstaller én av dem.
explorer-other-installer = BeeZip fra installasjonsprogrammet eller en bærbar kopi har også en meny, så Filutforsker viser to BeeZip-menyer. Avinstaller én av dem, eller fjern menyen i innstillingene til den andre kopien.
explorer-install-question = Vil du legge til BeeZip i hurtigmenyen i Filutforsker?
explorer-install = Installer
explorer-repair-question = Vil du registrere menyen til BeeZip i Filutforsker på nytt? Dette retter en meny som har sluttet å virke.
explorer-repair = Reparer
explorer-remove-question = Vil du fjerne BeeZip fra hurtigmenyen i Filutforsker? Disse innstillingene beholdes, slik at de er klare hvis du installerer den igjen.
explorer-remove = Fjern
explorer-cancel = Avbryt
explorer-layout = Oppsett
explorer-layout-modern-hint = Menyen i Windows 11 viser alltid en undermeny.
explorer-layout-hint = Når dette er av, ligger hvert element øverst i menyen.
explorer-layout-check = Vis elementene i en undermeny «BeeZip»
explorer-items = Elementer
explorer-items-hint = Arkivelementer vises bare for arkiver.
explorer-preview = Forhåndsvisningsrute
explorer-preview-store-hint = Forhåndsvisningsruten i Filutforsker (Alt+P) viser hva som er i et arkiv du merker. Microsoft Store-pakken har alltid forhåndsvisningen sin, så når dette er av, sier ruten i stedet at forhåndsvisninger er slått av.
explorer-preview-hint = Forhåndsvisningsruten i Filutforsker (Alt+P) viser hva som er i et arkiv du merker, selv der en annen app åpner den typen.
explorer-preview-check = Vis arkivinnhold i forhåndsvisningsruten
explorer-preview-skipped = { $count ->
    [one] { $types } beholder forhåndsvisningen fra en annen app.
   *[other] { $types } beholder forhåndsvisningen fra en annen app.
}
menu-item-open = Åpne med BeeZip
menu-item-open-folder = Åpne som mappe
menu-item-extract-here = Pakk ut her
menu-item-extract-folder = Pakk ut til «a\»
menu-item-extract-to = Pakk ut til…
menu-item-test = Test arkivet
menu-item-close-folder = Lukk (på en åpen mappe)
menu-item-add-zip = Legg til i «a.zip»
menu-item-add-bhive = Legg til i «a.bhive»
menu-item-add-7z = Legg til i «a.7z»
menu-item-add-tar-zst = Legg til i «a.tar.zst»
menu-item-compress-to = Komprimer til…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Å åpne dette arkivet med passordet krever { $need } GB minne, mer enn halvparten av de { $total } GB denne datamaskinen har. Andre programmer kan gå tregere til det er ferdig.
memory-question-ask = Vil du bruke så mye minne?
memory-use = Bruk det
memory-dont = Ikke åpne det
update-store = Microsoft Store holder denne kopien av BeeZip oppdatert.
update-not-built = Denne utgaven av BeeZip ser ikke etter oppdateringer.
update-off = «Se etter oppdateringer» er slått av i Innstillinger.
update-portable = En bærbar kopi av BeeZip installerer ikke oppdateringer: last ned den nye versjonen fra banneret.
update-none = Det finnes ingen oppdatering å installere: se etter oppdateringer først.
# { $error } is the updater's own message, in English.
update-download-failed = Oppdateringen til { $version } kunne ikke lastes ned: { $error }
update-install-failed = Oppdateringen til { $version } kunne ikke installeres: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } B
size-kib = { $n } kB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } s
duration-minutes = { $m } min
duration-hours = { $h } t { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Tema: { $theme }
# Beside the theme in use now.
palette-current = gjeldende

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatisk: UTF-8, ellers tegntabellen i Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, Vest-Europa (850)
encoding-cp852 = DOS, Sentral-Europa (852)
encoding-cp866 = DOS, kyrillisk (866)
encoding-cp932 = Japansk, Shift-JIS (932)
encoding-euc-jp = Japansk, EUC-JP
encoding-cp936 = Forenklet kinesisk, GBK (936)
encoding-gb18030 = Forenklet kinesisk, GB18030
encoding-cp950 = Tradisjonell kinesisk, Big5 (950)
encoding-cp949 = Koreansk (949)
encoding-cp874 = Thai (874)
encoding-cp1250 = Windows, Sentral-Europa (1250)
encoding-cp1251 = Windows, kyrillisk (1251)
encoding-cp1252 = Windows, Vest-Europa (1252)
encoding-cp1253 = Windows, gresk (1253)
encoding-cp1254 = Windows, tyrkisk (1254)
encoding-cp1255 = Windows, hebraisk (1255)
encoding-cp1256 = Windows, arabisk (1256)
encoding-cp1257 = Windows, baltisk (1257)
encoding-cp1258 = Windows, vietnamesisk (1258)
encoding-koi8-r = Kyrillisk, KOI8-R
encoding-koi8-u = Kyrillisk, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Kyrillisk (ISO 8859-5)
encoding-iso-8859-7 = Gresk (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } kan ikke leses: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } jobb kjører. Vil du avbryte den og avslutte?
   *[other] { $count } jobber kjører. Vil du avbryte dem og avslutte?
}
close-guard-close-question = { $count ->
    [one] { $count } jobb kjører. Vil du avbryte den og lukke?
   *[other] { $count } jobber kjører. Vil du avbryte dem og lukke?
}
close-guard-quit = Avbryt og avslutt
close-guard-close = Avbryt og lukk
close-guard-keep-working = Fortsett arbeidet

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Lesing av { $name }
job-adding = Tilføyelse av { $name }
job-deleting = Sletting av { $name }
job-exporting = Eksport av { $name }
job-making = Oppretting av { $name }

## Buttons many dialogs share.

dialog-done = Ferdig
dialog-cancel = Avbryt
dialog-close = Lukk
dialog-browse = Bla gjennom…
dialog-dismiss = Lukk

## A tab's name encoding.

encoding-as-settings = Som i innstillingene
encoding-hint = For navn et arkiv lagrer som byte: zip-filer uten UTF-8-flagget, og tar-filer. Velg en annen hvis navnene ser feil ut.
encoding-title = Navnekoding for { $name }
encoding-read-as = Les navnene som

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Av
recovery-amount-suggested = { $amount } (foreslått)
# { $run } is a size: "31.2 MiB".
recovery-mends = utbedrer opptil { $places ->
    [one] { $places } skadet sted
   *[other] { $places } skadde steder
}, eller { $run } sammenhengende
recovery-mends-each-part = utbedrer opptil { $places ->
    [one] { $places } skadet sted
   *[other] { $places } skadde steder
}, eller { $run } sammenhengende, i hver av de { $parts } delene
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Den siste redigeringen er ikke dekket: { $size } skrevet av en versjon av BeeZip uten gjenopprettingsdata.
recovery-no-damage = Ingen skade i det gjenopprettingsdataene dekker.
recovery-damaged-own = Skadet på { $count ->
    [one] { $count } sted
   *[other] { $count } steder
} i selve gjenopprettingsdataene
recovery-damaged = Skadet på { $count ->
    [one] { $count } sted
   *[other] { $count } steder
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; gjenopprettingsdataene kan utbedre det.
recovery-damage-too-much = { $where }: mer enn gjenopprettingsdataene utbedrer (opptil { $places ->
    [one] { $places } sted
   *[other] { $places } steder
}, eller { $run } sammenhengende).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blokk
   *[other] { $count } blokker
} i selve gjenopprettingsdataene
repair-places = { $count ->
    [one] { $count } skadet sted
   *[other] { $count } skadde steder
} ({ $size })
repair-places-and-own = { $places } og { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Utbedret { $name } på stedet: gjenoppbygde { $rebuilt }
repair-mended-into = Utbedret { $name } til { $out }: gjenoppbygde { $rebuilt }
repair-couldnt-mend = Kunne ikke utbedre { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } del med mer skade enn gjenopprettingsdataene utbedrer, ble latt være som den var
   *[other] { $count } deler med mer skade enn gjenopprettingsdataene utbedrer, ble latt være som de var
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Rullet { $name } tilbake til versjon { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = rullet { $name } tilbake til versjon { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } trengte ingen reparasjon: gjenopprettingsdataene finner ingen skade
repair-not-needed = { $name } trengte ingen reparasjon

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Passord
slot-recovery-key = Gjenopprettingsnøkkel
slot-public-key = Offentlig nøkkel
slot-post-quantum-key = Kvantesikker offentlig nøkkel
slot-rsa-certificate = RSA-sertifikat
slot-ec-p256 = EC-sertifikat eller Denne PC-en (P-256)
slot-ec-p384 = EC-sertifikat (P-384)
slot-security-key = Sikkerhetsnøkkel eller Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Denne PC-en
way-security-key = Sikkerhetsnøkkel
way-ec-p256 = EC-sertifikat (P-256)

recipient-empty = Lim inn en offentlig nøkkel, eller skriv inn navnet på en kontakt.
recipient-private-key = Det er en privat nøkkel: alle som har den, kan åpne det den åpner. Lim inn den offentlige nøkkelen (age1…) i stedet.
recipient-signing-key = Det er en signeringsnøkkel (bzsig1…): den kontrollerer signaturer, og arkiver kan ikke krypteres til den.
recipient-unknown = Ikke en offentlig nøkkel (age1… eller age1pq1…) eller navnet på en kontakt.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (din)

protection-only-here-this-pc = Denne PC-en åpner det bare på denne datamaskinen. Legg også til et passord, en gjenopprettingsnøkkel, en sikkerhetsnøkkel eller en annens nøkkel, slik at det kan åpnes andre steder.
protection-only-here-hello = Windows Hello åpner det bare på denne datamaskinen. Legg også til et passord, en gjenopprettingsnøkkel, en sikkerhetsnøkkel eller en annens nøkkel, slik at det kan åpnes andre steder.
protection-only-here-both = Denne PC-en og Windows Hello åpner det bare på denne datamaskinen. Legg også til et passord, en gjenopprettingsnøkkel, en sikkerhetsnøkkel eller en annens nøkkel, slik at det kan åpnes andre steder.
protection-others-could-forge = Alle som kan åpne dette, kan også lage et arkiv som passordet ditt åpner.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Står imot kvantedatamaskiner: alle tilgangene er kvantesikre.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Står ikke imot kvantedatamaskiner: { $names } bruker klassiske nøkler.
   *[other] Står ikke imot kvantedatamaskiner: { $names } bruker klassiske nøkler.
}

recovery-key-length = En gjenopprettingsnøkkel har 48 sifre; denne har { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Gruppe { $group } ({ $digits }) har en skrivefeil.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Omtrent { $bits } biter: svært svakt, gjettes på et øyeblikk.
strength-weak = Omtrent { $bits } biter: svakt. Fire eller flere tilfeldige ord er tryggere.
strength-good = Omtrent { $bits } biter: bra.
strength-strong = Omtrent { $bits } biter: sterkt.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Kontroll av Windows Projected File System
folders-turning-on-projfs = Aktivering av Windows Projected File System
folders-extracting-into = Utpakking av { $name } til en mappe
folders-opening-as = Åpning av { $name } som mappe
folders-opening = Åpning av { $name }
folders-closing = Lukking av { $name }
folders-pick-title = Åpne som mappe
folders-left-out-links = { $count ->
    [one] { $count } kobling
   *[other] { $count } koblinger
}
folders-left-out-names = { $count ->
    [one] { $count } navn som Windows ikke tillater
   *[other] { $count } navn som Windows ikke tillater
}
folders-left-out-unsafe = { $count ->
    [one] { $count } utrygg bane
   *[other] { $count } utrygge baner
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } vises ikke
   *[other] { $list } vises ikke
}
folders-open-already = Det var allerede åpnet, i { $path }
folders-opened-copy = En kopi, pakket ut til { $path }; Lukk fjerner den
folders-opened-in = I { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } er åpnet som en kopi
folders-open-as-folder = { $name } er åpnet som mappe
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Filen du la til, ble
        [changed] Filen du endret, ble
       *[both] Filen du la til eller endret, ble
    }
   *[other] { $whose ->
        [added] { $count } filer du la til, ble
        [changed] { $count } filer du endret, ble
       *[both] { $count } filer du la til eller endret, ble
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } lagt i { $archive }
folders-added-moved = { $subject } flyttet til { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } flyttet til { $folder } i stedet for å bli lagt i { $archive }: { $why }
folders-added-deleted = { $subject } slettet
folders-closed = Lukket { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Lukket { $name }. { $line }
folders-closed-unchanged = Lukket { $name }, men arkivet ble ikke endret
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Denne mappen har { $count } fil du la til. Når du lukker, fjernes mappen.
        [changed] Denne mappen har { $count } fil du endret. Når du lukker, fjernes mappen.
       *[both] Denne mappen har { $count } fil du la til eller endret. Når du lukker, fjernes mappen.
    }
   *[other] { $whose ->
        [added] Denne mappen har { $count } filer du la til. Når du lukker, fjernes mappen.
        [changed] Denne mappen har { $count } filer du endret. Når du lukker, fjernes mappen.
       *[both] Denne mappen har { $count } filer du la til eller endret. Når du lukker, fjernes mappen.
    }
}
folders-item-changed = { $name } (endret)
folders-item-gone = { $name } (borte)
folders-close-title = Lukk en mappe
folders-none-open = Ingen arkiver er åpnet som mappe.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Mappen { $name } ble stående åpen da BeeZip eller Windows sist stoppet, og er lukket nå. Filene du la til eller endret, ligger i { $where }.
folders-cleaned-several = { $count } mapper ble stående åpne da BeeZip eller Windows sist stoppet, og er lukket nå. Filene du la til eller endret, ligger i { $where }.
folders-cleaned-one = En mappe ble stående åpen da BeeZip eller Windows sist stoppet, og er lukket nå. Filene du la til eller endret, ligger i { $where }.
folders-kept-title = Beholdt filene du la til eller endret

job-extracting = Utpakking av { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Utpakking av { $what } fra { $name }
job-extracting-items-from = { $count ->
    [one] Utpakking av { $count } element fra { $name }
   *[other] Utpakking av { $count } elementer fra { $name }
}
job-measuring = Måling av { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Dra ut
drag-changed-since-signed = Det ble endret etter at det ble signert, så filene dras ikke ut: pakk dem ut herfra hvis du fortsatt vil ha dem.
drag-too-big = Det er { $size }, mer enn de { $cap } en draoperasjon kan ta: Filutforsker ville sluttet å svare til alt var pakket ut. Pakk det ut herfra i stedet.

## Unlocking an encrypted archive.

unlock-kept = BeeZip holder dette arkivet ulåst til du lukker fanen, og lagrer aldri det du skriver.

job-opening = Åpning av { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Oppdatering av { $what } i { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Signeringsnøkkel for BeeZip (ML-DSA-65 og Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = en algoritme BeeZip ikke kjenner
# Whom a signature is from, inside the lines below.
signer-you = { $name } (deg)
signer-expired = { $name }, med et sertifikat som er utløpt
signer-revoked = { $name }, med et sertifikat som er tilbakekalt
signer-unknown = en ukjent underskriver
signer-own-key = { $name } (signeringsnøkkelen din)
signer-certificate = { $subject } (sertifikat)
signatures-changed = Endret etter at det ble signert
signatures-unchecked = { $count ->
    [one] Signert, men signaturen kunne ikke kontrolleres
   *[other] Signert, men signaturene kunne ikke kontrolleres
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Signert av { $signers }
signatures-signed-by-unchecked = Signert av { $signers }; ytterligere { $count } kunne ikke kontrolleres
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Signaturen fjernes også. BeeZip tilbyr deretter å signere det på nytt med nøkkelen din { $keys }.
   *[other] De { $count } signaturene fjernes også. BeeZip tilbyr deretter å signere det på nytt med nøkkelen din { $keys }.
}
signatures-dropped = { $count ->
    [one] Signaturen fjernes også: bare underskriveren kan signere det på nytt.
   *[other] De { $count } signaturene fjernes også: bare underskriverne kan signere det på nytt.
}

keys-reading = Lesing av nøklene dine
certificates-reading = Lesing av sertifikatene dine
certificate-expired-warning = sertifikatet er utløpt, noe som ikke hindrer det i å åpne arkivet
certificate-untrusted-warning = systemet stoler ikke på sertifikatet, noe som ikke hindrer det i å åpne arkivet

## Changing an archive.

edit-earlier-version = En tidligere versjon er skrivebeskyttet.
edit-reading = Leser arkivet…
delete-question-one = Vil du slette { $name } fra { $archive }?
delete-question = { $count ->
    [one] Vil du slette { $count } element fra { $archive }?
   *[other] Vil du slette { $count } elementer fra { $archive }?
}
rename-empty = Et navn kan ikke være tomt.
rename-separator = Et navn kan ikke inneholde / eller \.
rename-dots = Et navn kan ikke være { $name }.

## The Open dialog's file types.

filter-archives = Arkiver
filter-all-files = Alle filer

## The main window.

app-not-archive = { $name } er ikke et arkiv
app-not-archive-pack = BeeZip kan pakke den i et nytt arkiv: slipp den på vinduet.
app-open-title = Åpne arkiv
app-opening = Åpner
app-update-title = Oppdater fra en mappe
app-recovery-data-title = Legg til gjenopprettingsdata
app-recovery-data-not-now = { $name } kan ikke få gjenopprettingsdata nå.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Bare et .bhive-arkiv har gjenopprettingsdata; { $name } er av typen { $format }.
app-still-reading = { $name } leses fortsatt.
app-protection-title = Hvem kan åpne dette
app-protection-earlier = { $name } er en tidligere versjon: endre hvem som kan åpne arkivet, fra arkivets egen fane.
app-protection-not-encrypted = { $name } er ikke et kryptert .bhive-arkiv: det har ingen tilganger å endre.
app-sign-title = Signer
app-sign-not-now = { $name } kan ikke signeres nå.
app-sign-only-bhive = Bare et .bhive-arkiv kan signeres; { $name } er av typen { $format }.
app-drop-cant-edit = { $name } kan ikke redigeres: slipp for å pakke filene i et nytt arkiv
app-drop-add = Slipp for å legge til i { $name }
app-drop-open = Slipp et arkiv for å åpne det, eller filer for å pakke dem

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Åpne arkiv…
palette-open-as-folder = Åpne et arkiv som mappe…
palette-new = Nytt arkiv…
palette-extract = Pakk ut { $name }…
palette-test = Test { $name }
palette-open-folder = Åpne { $name } som mappe
palette-add-files = Legg til filer i { $name }…
palette-add-folder = Legg til en mappe i { $name }…
palette-update = Oppdater { $name } fra en mappe…
palette-rename = Gi nytt navn i { $name }
palette-delete = Slett det merkede fra { $name }
palette-convert = Konverter { $name }…
palette-info = Informasjon om { $name }
palette-encoding = Navnekoding for { $name }…
palette-protection = Hvem kan åpne { $name }…
palette-sign = Signer { $name }…
palette-recovery-data = Legg til gjenopprettingsdata i { $name }…
palette-repair = Reparer { $name }…
palette-close = Lukk { $name }
palette-bench = Ytelsestest av kodekene…
palette-settings = Innstillinger…
palette-about = Om BeeZip

job-testing = Testing av { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Legg til filer i { $name }
browser-pick-folder-title = Legg til en mappe i { $name }
browser-test-damaged = { $name } er skadet
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Alle elementene kan fortsatt leses.
browser-test-ok = { $name } er OK
browser-test-checked = { $count ->
    [one] { $count } element, { $size } kontrollert.
   *[other] { $count } elementer, { $size } kontrollert.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Bane
browser-up = Opp én mappe
browser-up-title = Opp én mappe (Tilbake)
browser-listing-cancelled = Opplistingen ble avbrutt.
browser-couldnt-open = Kunne ikke åpne { $name }
browser-list-again = List opp på nytt
browser-open-left = Åpne det som er igjen
browser-open-left-hint = Slutten av dette arkivet mangler. BeeZip kan likevel vise og pakke ut filene i det som er her.
browser-opening = Åpner { $name }…
browser-extract-title = Pakk ut (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Pakk ut { $count } element
   *[other] Pakk ut { $count } elementer
}
browser-extract-all = Pakk ut alle
browser-test-title = Test integriteten til arkivet
browser-test = Test
browser-open-folder = Åpne som mappe
browser-open-folder-title = Åpne som mappe: Filutforsker viser filene i arkivet, og alle programmer kan åpne dem
browser-info = Arkivinformasjon
browser-add-files = Legg til filer…
browser-add-folder = Legg til mappe…
browser-update = Oppdater fra mappe…
browser-rename = Gi nytt navn
browser-rename-title = Gi nytt navn (F2)
browser-delete = Slett
browser-delete-title = Slett (Del)
browser-convert = Konverter…
browser-convert-title = Konverter til et annet format…
browser-sign = Signer…
browser-sign-title = Signer, eller fjern signaturer…
browser-resize-tree = Endre størrelse på mappetreet
browser-resize-preview = Endre størrelse på forhåndsvisningen
browser-items = { $count ->
    [one] { $count } element
   *[other] { $count } elementer
}
browser-selected = Merket: { $count }
browser-version-of = Versjon { $version } av { $versions }, skrivebeskyttet
browser-version = Versjon { $version }, skrivebeskyttet
browser-cut-short = Den siste redigeringen ble avbrutt
browser-missing-volumes = Ikke alle volumene er her
browser-short-volumes = Ikke alle volumene er hele
browser-incomplete = Ufullstendig: viser det som er igjen
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Kan ikke redigeres: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } pakket til { $packed }{ $encrypted ->
    [yes] , kryptert
   *[no] { "" }
}{ $solid ->
    [yes] , solid
   *[no] { "" }
}

job-listing = Opplisting av { $name }
job-compacting = Kompaktering av { $name }
job-repairing = Reparasjon av { $name }
job-reading-versions = Lesing av versjonene av { $name }

## An archive's info.

info-reading = Leser…
info-format = Format
info-version = Versjon
# After the version: "3 of 5, read-only".
info-read-only = , skrivebeskyttet
info-levels = Nivåer
info-entries = Elementer
info-entries-value = { $entries }: { $files ->
    [one] { $files } fil
   *[other] { $files } filer
}, { $dirs ->
    [one] { $dirs } mappe
   *[other] { $dirs } mapper
}, { $links ->
    [one] { $links } kobling
   *[other] { $links } koblinger
}
info-size = Størrelse
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } pakket til { $packed } ({ $ratio })
info-methods = Metoder
info-encryption = Kryptering
# { $names } is yes when the names are encrypted too.
info-encryption-none = Ingen
info-encryption-some = Noen elementer{ $names ->
    [yes] , også navnene
   *[no] { "" }
}
info-encryption-all = Alle elementer{ $names ->
    [yes] , også navnene
   *[no] { "" }
}
info-solid = Solid
info-solid-blocks = { $solid ->
    [yes] Ja
   *[no] Nei
} ({ $count ->
    [one] { $count } blokk
   *[other] { $count } blokker
})
info-yes = Ja
info-no = Nei
info-sfx = Selvutpakkende
info-volumes = Volumer
info-missing-volumes = Manglende volumer
info-missing-volumes-hint = Filer med noen av bytene sine i disse kan ikke pakkes ut. Resten kan.
info-short-volumes = Avkortede volumer
info-short-volumes-hint = Filer med noen av bytene sine etter slutten av disse kan ikke pakkes ut. Resten kan.
info-locked = Låst
info-locked-value = Ja, mot endringer
info-recovery-record = Gjenopprettingspost
info-comment = Kommentar
info-note = Merknad

## A .bhive's versions, in its info.

versions-of = { $version } av { $versions }
versions-repair-question = Vil du reparere { $name }?
versions-repair-body = En redigering av det ble avbrutt. BeeZip ruller det tilbake til versjon { $version }, den siste fullstendige, slik det var før den redigeringen. Det redigeringen skrev, går tapt.
versions-repair-body-size = En redigering av det ble avbrutt. BeeZip ruller det tilbake til versjon { $version }, den siste fullstendige, slik det var før den redigeringen. Det redigeringen skrev ({ $size }), går tapt.
versions-repair = Reparer
versions-repair-button = Reparer…
versions-cut-short = En redigering av { $name } ble avbrutt.
versions-cut-short-shown = BeeZip viser versjon { $version }, den siste fullstendige. De { $size } som redigeringen etterlot etter den, kan kuttes bort.
versions-cut-short-shown-earlier = BeeZip viser versjon { $version }, den siste fullstendige. De { $size } som redigeringen etterlot etter den, kan kuttes bort. Åpne arkivets egen fane for å reparere det.
versions-title = Versjoner
versions-description = Hver redigering legges til i filen og beholder versjonen før den, som kan åpnes skrivebeskyttet til arkivet kompakteres.
versions-written = Skrevet
versions-signed = Signert
versions-open = Åpne
versions-current = (gjeldende)
versions-not-recorded = Ikke registrert
versions-shown-here = Vises her
versions-open-current = Åpne den gjeldende versjonen
versions-open-version = Åpne versjon { $version }
versions-open-version-title = Åpne versjon { $version }, skrivebeskyttet, i en fane
versions-earlier-use = Tidligere versjoner bruker
versions-compact = Kompakter…
compact-title = Vil du kompaktere { $name }?
compact-description = BeeZip skriver det på nytt uten det bare de tidligere versjonene bruker. Versjonene som ikke beholdes, kan ikke åpnes etterpå.
compact-description-size = BeeZip skriver det på nytt uten det bare de tidligere versjonene bruker ({ $size } hvis ingen beholdes). Versjonene som ikke beholdes, kan ikke åpnes etterpå.
compact = Kompakter
compact-keep = Tidligere versjoner som skal beholdes
compact-keep-none = Bare den gjeldende versjonen blir værende.
compact-keep-some = { $count ->
    [one] Den gjeldende versjonen blir værende, sammen med den før den.
   *[other] Den gjeldende versjonen blir værende, sammen med de { $count } før den.
}
compact-recovery-own = Behold arkivets egne: { $amount }
compact-recovery-none = Ingen, som nå
compact-recovery-off = Av: utelat dem
compact-recovery-off-hint = Det kompakterte arkivet har ingen.
compact-recovery-own-hint = Én blokk for hele det kompakterte arkivet, med samme mengde.

## The tab strip.

tabs-label = Åpne arkiver
tabs-open = Åpne
tabs-open-title = Åpne et arkiv (Ctrl+O)
tabs-new = Nytt arkiv
tabs-new-title = Nytt arkiv (Ctrl+N)
tabs-commands = Kommandoer
tabs-commands-title = Alle kommandoer (Ctrl+K)

## The entry list's columns.

column-name = Navn
column-size = Størrelse
column-packed = Pakket
column-modified = Endret
column-method = Metode
column-crc = CRC
column-encrypted = Kryptert
column-name-sort = Sorter etter navn
column-size-sort = Sorter etter størrelse
column-packed-sort = Sorter etter pakket størrelse
column-modified-sort = Sorter etter endringsdato
column-method-sort = Sorter etter metode
column-crc-sort = Sorter etter CRC
column-encrypted-sort = Sorter etter kryptering
# { $share } is a percentage: "36%".
entries-packed-share = { $share } av størrelsen
entries-loading = Laster inn

## The folder tree.

tree-label = Mapper
tree-open = Utvid { $name }
tree-close = Skjul { $name }
tree-failed = Kunne ikke liste opp denne mappen.

job-planning = Planlegging av { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Som i innstillingene: { $value }

## The extract dialog.

extract-title = Pakk ut { $name }
extract = Pakk ut
extract-to-title = Pakk ut til
extract-show-plan = Vis plan
extract-changed-since-signed = { $name } ble endret etter at det ble signert: det du pakker ut, er kanskje ikke det underskriveren laget.
extract-anyway = Pakk det ut likevel
extract-destination = Mål
extract-smart = I en mappe oppkalt etter arkivet, hvis det inneholder mer enn ett element
extract-all-entries = Alle elementer
extract-selected-none = Merkede elementer (ingen er merket)
extract-selected = Merkede elementer ({ $count })
extract-existing = Eksisterende filer
extract-overwrite-ask = Spør hver gang
extract-overwrite-always = Erstatt
extract-overwrite-newer = Erstatt hvis kopien i arkivet er nyere
extract-overwrite-rename = Behold begge (gi den nye et nytt navn)
extract-overwrite-never = Hopp over
extract-password-hint = Bare for krypterte elementer.
extract-strip = Fjern mapper
extract-strip-hint = Fjern så mange mapper fra begynnelsen av hver bane.
extract-links = Opprett symbolske koblinger som holder seg innenfor målet
extract-plan-empty = Ingenting ville blitt pakket ut.
extract-plan = { $count ->
    [one] { $count } element ville blitt skrevet:
   *[other] { $count } elementer ville blitt skrevet:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (hoppet over: { $why })

job-converting = Konvertering av { $name } til { $output }
job-creating = Oppretting av { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Ingen
level-name-fast = Rask
level-name-balanced = Balansert
level-name-high = Høy
level-name-max = Maks
level-note-none = Ingen komprimering
level-note-fast = zstd 3: den raskeste
level-note-balanced = zstd 6: rask og liten
level-note-high = LZMA2: mindre, mye tregere
level-note-max = LZMA2: den minste, den tregeste
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } er raskest, { $max } minst
# { $value } is a level, or a level's name.
create-default = Standard: { $value }.
create-default-configured = Standard: { $value }, fra innstillingene.
create-recovery-hint = Lar Reparer gjenoppbygge skadde deler av arkivet byte for byte.
create-recovery-hint-off = Lar Reparer gjenoppbygge skadde deler av arkivet byte for byte. Standard: av.
create-recovery-hint-configured = Lar Reparer gjenoppbygge skadde deler av arkivet byte for byte. Standard: { $amount }, fra innstillingene.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versjon { $version })
convert-keep-ways = Behold hvem som kan åpne det
convert-keep-ways-count = { $count ->
    [one] Behold hvem som kan åpne det: { $count } tilgang
   *[other] Behold hvem som kan åpne det: { $count } tilganger
}
create-no-inputs = Legg til filer eller mapper som skal pakkes.
create-no-output = Velg hvor det skal lagres.
convert-drops-encryption-password = { $name } er kryptert: gi det nye arkivet et passord, eller skriv elementene uten.
convert-drops-encryption-way = { $name } er kryptert: gi det nye arkivet en tilgang, eller skriv elementene uten.
convert-drops-encryption-format = { $name } er kryptert, og { $format } kan ikke krypteres: skriv elementene uten passord, eller velg et annet format.
create-weaker-zip = Krypteringen i zip lar navn, størrelser og datoer være lesbare, og passordene er raske å gjette. Et .bhive-arkiv skjuler alt og gjør hver gjetning treg.
create-weaker-7z = Krypteringen i 7z merker ikke endrede byte, og passordene er raskere å gjette. Et .bhive-arkiv skjuler alt og gjør hver gjetning treg.
create-use-bhive = Bruk .bhive
inputs-add-files-title = Legg til filer
inputs-add-folders-title = Legg til mapper
inputs-label = Filer og mapper
inputs-list = Inndata
inputs-empty = Legg til filer eller mapper, eller slipp dem her.
inputs-remove = Fjern { $name }
convert-title = Konverter { $name }
convert = Konverter
create = Opprett
create-instead = Filene havner i et nytt arkiv i stedet.
convert-source = Kilde
create-save-as = Lagre som
create-level = Nivå
create-solid = Komprimer filene sammen: mindre, men tregere å lese én fil
create-threads-hint = Tomt bruker innstillingen i konfigurasjonen; 0 er én per kjerne.
create-password-hint = La stå tomt for ikke å kryptere.
create-zipcrypto = ZipCrypto (svak, for gamle verktøy)
create-encrypt-names = Krypter også filnavnene
convert-who-can-open = Hvem kan åpne det
convert-keeps-ways-hint = Det nye arkivet åpnes på samme måte som { $name }. Med knappen Hvem kan åpne dette kan du endre det etterpå.
convert-new-ways = Nye tilganger, valgt nedenfor
convert-decrypt = Skriv de krypterte elementene i { $name } uten passord
convert-or-password = Eller gi det nye arkivet et passord ovenfor.
convert-or-way = Eller gi det nye arkivet en tilgang ovenfor.
convert-cant-encrypt = { $format } kan ikke krypteres.
create-volumes = Del opp i volumer
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = En størrelse som 100m, 4g eller 700MB. Tomt for én fil.
create-volumes-none = Ingen
create-exclude = Utelat
create-exclude-hint = Ett mønster per linje, som *.tmp eller node_modules.

job-adding-to = Tilføyelse av filer til { $name }
job-checking = Kontroll av { $name }
job-updating = Oppdatering av { $name }

## Adding files to an archive.

edit-overwrite-ask = Spør hver gang
edit-overwrite-always = Erstatt elementet i arkivet
edit-overwrite-newer = Erstatt det hvis filen er nyere
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Behold begge, og legg til den nye som «navn (1)»
edit-overwrite-never = Hopp over filen
add-no-inputs = Legg til filer eller mapper som skal legges i det.
add-password-names = Skriv inn passordet til arkivet: navnene i det er kryptert.
add-password-new = Skriv inn et passord for de nye filene, eller ikke krypter dem.
add-names-encrypted-hint = Navnene i arkivet er kryptert, så nye filer får passordet til arkivet.
add-unencrypted-hint = De nye filene legges inn ukryptert, ved siden av krypterte filer.
add-encrypt = Krypter de nye filene
add-title = Legg til i { $name }
add = Legg til
add-into = I mappen
add-into-hint = En mappe i arkivet; tomt for øverste nivå. Den opprettes hvis den ikke finnes.
add-into-top = Øverste nivå i arkivet
add-already-there = Finnes allerede
add-already-there-hint = Når arkivet har et element med samme bane som en fil.
add-method-hint = For de nye filene.
add-level-whole = Hele arkivet komprimeres på nytt med dette nivået.
add-level-own = Arkivets eget nivå, { $level }.
add-protection = Beskyttelse
add-protection-hint = De nye filene krypteres som resten, og de samme tilgangene åpner dem. Bruk knappen Hvem kan åpne dette for å endre hvem som kan åpne det.
add-drops-signatures = { $count ->
    [one] Når du legger til, endres innholdet, så signaturen fjernes. Signer det på nytt her.
   *[other] Når du legger til, endres innholdet, så de { $count } signaturene fjernes. Signer det på nytt her.
}
add-sign-hint = Signer arkivet når filene er lagt inn.

## Updating an archive from a folder.

update-title = Oppdater { $name } fra en mappe
update-no-folder = Velg mappen det skal oppdateres fra.
update-nothing = Ingenting å oppdatere: arkivet samsvarer med mappen.
update-new = Ny
update-changed = Endret
update-unchanged = Uendret
update-gone = Borte
update-description = Nye filer legges inn, og endrede erstattes. Resten av arkivet røres ikke.
update = Oppdater
update-folder = Mappe
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Filene ligger i arkivet under { $path }/, slik Legg til mappe lagrer dem.
update-folder-placeholder = Mappen på disken
update-into-hint = Mappen i arkivet den ble lagt til i; tomt for øverste nivå.
update-changes = Endringer
update-remove = Fjern filer som er borte
update-content = Sammenlign innhold (tregere)
update-content-hint = En fil med andre byte er endret.
update-time-hint = En fil med annen størrelse eller endringstid er endret.
update-protection-hint = De nye filene krypteres som resten, og de samme tilgangene åpner dem.
update-drops-signatures = { $count ->
    [one] Når du oppdaterer, endres innholdet, så signaturen fjernes. Signer det på nytt her.
   *[other] Når du oppdaterer, endres innholdet, så de { $count } signaturene fjernes. Signer det på nytt her.
}
update-sign-hint = Signer arkivet når det er oppdatert.
update-plan = Hva som ville blitt endret
update-checking = Kontrollerer { $name }…
update-more = { $count ->
    [one] { $count } endring til
   *[other] { $count } endringer til
}

job-deleting-from = Sletting fra { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Navneendring for { $what } i { $name }

sign-again-deleting = Slettingen fjernet signaturene. Vil du signere det på nytt?
sign-again-renaming = Navneendringen fjernet signaturene. Vil du signere det på nytt?
delete-cant-undo = Dette kan ikke angres.
rename-question = Vil du gi { $from } det nye navnet { $to }?
rename-new-name = Nytt navn for { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } ble endret
changed-question = Vil du oppdatere den i { $name }?

## A program opened from an archive.

run-title = Vil du kjøre { $name } fra { $archive }?
run-description = Programmer fra arkiver kan skade datamaskinen. Windows kontrollerer det først, slik det gjør med en nedlasting.
run = Kjør

folders-list = Åpne mapper
folders-heading = Åpnet som mapper
folders-copy-of = En kopi av { $archive }
folders-open-name = Åpne { $name }
folders-open-in-explorer = Åpne { $path } i Filutforsker
folders-open = Åpne
folders-close-name = Lukk { $name }
folders-close-hint = Lukk: mappen forsvinner
folders-closing-busy = Lukker…
folders-offer-title = Åpne { $name } som mappe
folders-offer-description = Windows kan vise arkiver som mapper med Projected File System, en valgfri funksjon. Vil du slå den på? (Windows ber om tillatelse.)
folders-extract-instead = Pakk ut i stedet
folders-turn-on = Slå på
folders-offer-note = Med Pakk ut i stedet havner en kopi av arkivet i mappen: den tar opp diskplass, og Lukk fjerner den.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows må startes på nytt først
folders-no-projfs-restart = Projected File System er slått på og viser arkiver som mapper når Windows har startet på nytt. BeeZip kan pakke ut en kopi av { $name } til mappen i stedet.
folders-no-projfs-declined-title = Projected File System ble ikke slått på
folders-no-projfs-declined = Windows fikk ikke tillatelse til å slå det på. BeeZip kan pakke ut en kopi av { $name } til mappen i stedet.
folders-no-projfs-unsupported-title = Denne Windows-versjonen kan ikke vise arkiver som mapper
folders-no-projfs-unsupported = Projected File System er ikke tilgjengelig her. BeeZip kan pakke ut en kopi av { $name } til mappen i stedet.
folders-no-projfs-failed-title = Kunne ikke bruke Projected File System
folders-no-projfs-failed = BeeZip kan pakke ut en kopi av { $name } til mappen i stedet.
folders-copy-note = Kopien tar opp diskplass, og Lukk fjerner den.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arkivet
folders-move-title = Flytt filene fra { $name } til
folders-close-question = Vil du lukke { $name }?
folders-keep = Behold
folders-put = Legg i arkivet
folders-move = Flytt…
folders-your-files = Filene dine
folders-more = og { $count } til
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Med Behold havner den i «{ $folder }», ved siden av mappen. Med Flytt… havner den i en mappe du velger.
   *[other] Med Behold havner de i «{ $folder }», ved siden av mappen. Med Flytt… havner de i en mappe du velger.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Med Legg i arkivet havner den i { $archive }, og det som er borte fra mappen, fjernes fra arkivet.
       *[other] Med Legg i arkivet havner de i { $archive }, og det som er borte fra mappen, fjernes fra arkivet.
    }
   *[no] { $count ->
        [one] Med Legg i arkivet havner den i { $archive }.
       *[other] Med Legg i arkivet havner de i { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = La stå tomt for ikke å bruke passord.
password-hide = Skjul passord
password-show = Vis passord
password-suggest = Foreslå et
password-suggest-hint = Seks tilfeldige ord: omtrent 77 biter
password-cost = Gjettekostnad
password-cost-standard = Standard: omtrent 0,3 s å åpne, krever 1 GB minne
password-cost-strong = Sterk: omtrent 1 s å åpne, krever 2 GB minne
filter-certificates = Sertifikater
filter-certificates-with-keys = Sertifikater med nøkler
recipients-pick-title = Krypter til sertifikater
recipients-label = Personer og nøkler
recipients-hint = Krypter til en annens offentlige nøkkel eller sertifikat: vedkommende åpner det med sin private nøkkel.
recipients-chips = Kryptert til
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… eller age1pq1…, eller navnet på en kontakt
recipients-input = Offentlig nøkkel eller kontakt
recipients-add-contact = Legg til en kontakt
recipients-add-contact-option = Legg til en kontakt…
recipients-add-certificate = Legg til et sertifikat
recipients-add-certificate-option = Legg til et sertifikat…
certificate-file = Sertifikatfil…
protection-recovery-key = Lag en gjenopprettingsnøkkel: 48 sifre som åpner det når alt annet svikter, vist én gang
protection-this-pc = La denne PC-en åpne det, med en nøkkel i TPM-en som aldri forlater den
protection-pin = PIN-kode for Denne PC-en
protection-pin-placeholder = En PIN-kode (valgfritt)
protection-pin-hint = TPM-en beskytter en PIN-kode mot gjetting. Uten PIN-kode kan alle som er logget på denne PC-en som deg, åpne det.
protection-security-key = La en sikkerhetsnøkkel åpne det: Windows ber om en berøring
protection-windows-hello = La Windows Hello åpne det: ansiktet ditt, et fingeravtrykk eller PIN-koden, bare på denne PC-en
sign-with-pick-title = Signer med en sertifikatfil
sign-with = Signer med
sign-with-hint = En signatur viser hvem som laget det, og at ingenting i det er endret siden.
sign-with-chips = Signert med
sign-with-none = Ingen signeringsnøkler: lag en i Innstillinger
sign-with-dont = Ikke signer
sign-with-add = Legg til en underskriver…

job-reading-who-can-open = Lesing av hvem som kan åpne { $name }
job-removing-way = Fjerning av en tilgang til { $name }
job-adding-ways = Tilføyelse av tilganger til { $name }
job-new-key = Ny nøkkel for { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Lag en ny nøkkel
new-key-description = Hver fil forsegles på nytt med en ny nøkkel, og hver tilgang bygges opp på nytt, så de som beholdt den gamle nøkkelen, ikke kan åpne senere versjoner.
new-key-recipients = Vil du bygge opp disse personenes tilganger på nytt? Arkivet oppgir hvem de er, men alle som hadde nøkkelen til arkivet, kan ha endret det: kontroller hver nøkkel og hvert sertifikat.
new-key-recipients-list = Mottakere
new-key-recipient-own = { $way }, nøkkelen din { $name }
new-key-recipient-contact = { $way }, kontakten din { $name }
new-key-certificate = Bare sertifikatets emne er kjent her, slik arkivet oppgir det: sjekk med eieren før du bygger det opp på nytt.
new-key-password-hint = { $count ->
    [one] Skriv inn passordet på nytt, eller et nytt: det gamle kan ikke leses tilbake. La det stå tomt for å fjerne passordet.
   *[other] Skriv inn passordet på nytt, eller et nytt: det gamle kan ikke leses tilbake. Det har { $count } passord; den nye nøkkelen har ett. La det stå tomt for å fjerne passordet.
}
new-key-recovery-key = Gjenopprettingsnøkkelen erstattes av en ny, som vises én gang: den gamle slutter å virke.
new-key-security-key = Hver sikkerhetsnøkkel krever en berøring.
new-key-windows-hello = Windows Hello ber om ansiktet ditt, et fingeravtrykk eller PIN-koden.
new-key-this-pc = Denne PC-en kan be om PIN-koden.
new-key-keep-portable = Behold minst én tilgang som virker på en annen maskin.
who-remove-question = Vil du fjerne { $way } fra { $name }?
who-remove-body = Den vil ikke lenger åpne arkivet. Noen som har åpnet det før, kan ha beholdt nøkkelen: en ny nøkkel stenger dem ute fra senere versjoner.
remove = Fjern
who-title = Hvem kan åpne { $name }
who-new-key-hint = Forsegl alt med en ny nøkkel
who-new-key = Ny nøkkel…
who-add-to-archive = Legg til i arkivet
who-add-way = Legg til en tilgang…
who-reading = Leser…
who-ways = Tilganger
who-your-key = (nøkkelen din { $name })
who-contact = (kontakten { $name })
who-this-pc-only = Bare på denne PC-en.
who-post-quantum = Kvantesikker.
who-classic = Klassisk: en kvantedatamaskin kunne åpnet det.
who-last-stays = Den siste tilgangen som virker på en annen maskin, blir værende
who-resists-quantum = Står imot kvantedatamaskiner: alle tilgangene er kvantesikre.
who-doesnt-resist-quantum = Står ikke imot kvantedatamaskiner: noen tilganger bruker klassiske nøkler.
who-removing-note = Å fjerne en tilgang er ikke det samme som å trekke den tilbake: noen som har åpnet arkivet før, kan ha beholdt nøkkelen. En ny nøkkel stenger dem ute fra senere versjoner.
who-add-password = Legg til et passord
who-add-password-hint = La stå tomt for ikke å legge til et passord.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Bruk en sikkerhetsnøkkel eller Windows Hello
unlock-use-this-pc = Bruk Denne PC-en eller sertifikatet ditt
unlock-use-certificate = Bruk sertifikatet ditt
unlock-use-key = Bruk nøkkelen din
unlock-use-password = Bruk passordet
unlock-use-recovery-key = Bruk gjenopprettingsnøkkelen
unlock-note-security-key = Windows ber om en berøring, en PIN-kode eller ansiktet ditt.
unlock-note-pin = Windows kan be om en PIN-kode.
unlock-with-this-pc = Lås opp med Denne PC-en
unlock-pin-warning = Windows blokkerer TPM-en i noen timer etter flere feil PIN-koder. Hvis du er usikker, kan du åpne det på en annen måte.
unlock = Lås opp
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arkivet er kryptert.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Arkivet ble ikke åpnet: { $reason }
unlock-failed = Arkivet ble ikke åpnet. Prøv igjen, eller bruk en annen tilgang.
unlock-recovery-key-hint = 48 sifre, i 8 grupper på 6.
unlock-here = På denne maskinen
unlock-elsewhere = Andre tilganger
unlock-not-here = { $way }: ikke på denne maskinen
unlock-this-job = BeeZip bruker det du skriver, bare for denne jobben, og lagrer det aldri.

job-signing = Signering av { $name }
job-removing-signatures = Fjerning av signaturer fra { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Gjenopprettingsnøkkel for BeeZip til { $name }
recovery-key-sheet-opens = Den åpner { $path } når alle andre tilganger svikter.
recovery-key-sheet-keep-away = Alle som har den, kan åpne arkivet: oppbevar den på et trygt sted, borte fra arkivet.
recovery-key-sheet-keep = Alle som har den, kan åpne arkivet: oppbevar den på et trygt sted.
recovery-key-copied = Kopiert. Lim den inn på et trygt sted før du kopierer noe annet.
recovery-key-no-clipboard = Fikk ikke tilgang til utklippstavlen. Merk nøkkelen og kopier den.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } gjenopprettingsnøkkel.txt
recovery-key-saved = Lagret i { $path }. Oppbevar filen et annet sted enn ved siden av arkivet.
recovery-key-saving = Lagring av gjenopprettingsnøkkelen
recovery-key-printed = Sendt til skriveren. Oppbevar arket på et trygt sted.
recovery-key-title = Gjenopprettingsnøkkelen din
recovery-key-description = Den åpner { $name } når alle andre tilganger svikter. BeeZip viser den bare denne ene gangen og beholder den ikke.
recovery-key-copy = Kopier
recovery-key-save = Lagre…
recovery-key-print = Skriv ut…
recovery-key-keep-hint = Alle som har den, kan åpne arkivet. Oppbevar den borte fra arkivet: på papir eller i en passordbehandler.
recovery-key-noted = Jeg har skrevet den ned

## Signing a .bhive.

sign-title = Signer { $name }
sign-description = En signatur viser hvem som laget innholdet, og at ingenting er endret siden. Endringer i hvem som kan åpne det, beholder signaturene; endringer i filene fjerner dem.
sign = Signer
sign-its-signatures = Signaturene
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Fjern signaturen til { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Nøklene dine som allerede har signert det: { $names }.

job-adding-contact = Tilføyelse av { $name } til kontaktene dine

## A .bhive's signatures.

signature-status-valid = Gyldig
signature-status-changed = Samsvarer ikke: arkivet ble endret etter at det ble signert
signature-status-unknown-algorithm = Kunne ikke kontrolleres: en algoritme BeeZip ikke kjenner
signature-status-not-checked = Kunne ikke kontrolleres
contact-added = { $name } er en kontakt
contact-added-body = Signaturene til vedkommende viser navnet fra nå av.
contact-adding = Tilføyelse av kontakten
contact-name = Kontaktens navn
contact-name-placeholder = Navnet
contact-add = Legg til i kontakter
signature-check-certificate = Systemet stoler ikke på dette sertifikatet. Kontroller fingeravtrykket, { $fingerprint }, med underskriveren, på telefon eller personlig, før du legger vedkommende til.
signature-check-fingerprint = Kontroller fingeravtrykket med underskriveren, på telefon eller personlig, før du legger vedkommende til.
signatures-title = Signaturer på { $name }
signature-signed-by = Signert av
signature-certificate-for = Sertifikat for
signature-as-certificate-says = { $subject }, ifølge sertifikatet
signature-status = Status
signature-known = Kjent
signature-not-known = Nei: ikke nøkkelen din, en kontakts eller et sertifikat systemet stoler på
signature-fingerprint = Fingeravtrykk
signature-certificate-fingerprint = Sertifikatets fingeravtrykk
signature-issued-by = Utstedt av
signature-algorithm = Algoritme
signature-algorithm-post-quantum = { $name }, kvantesikker
signature-signed-at = Signert
signature-claimed = { $time }, ifølge underskriveren: ikke bevist
signature-note = Merknad
# { $note } comes from the engine, in English.
signature-cant-add = Den kan ikke legges til i kontaktene dine: { $note }.
signature-untrusted = Systemet stoler ikke på dette sertifikatet. Kontroller fingeravtrykket med underskriveren før du stoler på det vedkommende har signert.
signature = Signatur
signature-line-certificate-for = sertifikat for { $subject }
signature-details = Detaljer…

job-adding-recovery-data = Tilføyelse av gjenopprettingsdata til { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } ser ut til å være skadet. Gjenopprettingsdataene kan kanskje utbedre det.
damage-looks-because = { $name } ser ut til å være skadet: { $message }. Gjenopprettingsdataene kan kanskje utbedre det.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Det som ikke kan utbedres, går tapt: { $message }.
damage-reads-in-full = Alle elementene kan fortsatt leses i sin helhet.
damage-uncovered = { $name } er skadet der gjenopprettingsdataene ikke dekker det.
damage-uncovered-because = { $name } er skadet der gjenopprettingsdataene ikke dekker det: { $message }.
damage = Skade
repair-button = Reparer…
damage-has-recovery-data = Det har gjenopprettingsdata, som kan utbedre det.
recovery-remove-question = Vil du fjerne gjenopprettingsdataene fra { $name }?
recovery-remove-body = BeeZip skriver arkivet på nytt uten dem, slik kompaktering gjør. Reparer kan ikke utbedre skade på det etterpå.
recovery-none = Ingen
recovery-add-button = Legg til gjenopprettingsdata…
recovery-remove-hint = Skriv arkivet på nytt uten gjenopprettingsdataene
recovery-remove-button = Fjern…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Gjenopprettingsdataene { $mends }; { $before } → { $after }.
recovery-added = La til gjenopprettingsdata i { $name }
recovery-add-title = Legg til gjenopprettingsdata i { $name }
recovery-add-description = Med gjenopprettingsdata kan Reparer gjenoppbygge skadde deler av arkivet byte for byte. De legges til på slutten av filen, så de krever ikke passord, beholder signaturene og legger ikke til noen versjon.
recovery-adding = Legger til…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Det har gjenopprettingsdata nå: { $line }. Det du legger til, dekker hele arkivet; det som finnes fra før, blir værende til arkivet kompakteres.
recovery-amount = Mengde
recovery-amount-hint = En andel av arkivets størrelse. Mer utbedrer mer skade, og gjør filen like mye større.

## Repairing a damaged .bhive.

repair-no-file = Velg filen som skal skrives.
repair-same-file = Velg en annen fil, eller utbedre det på stedet.
repair-lost = { $count ->
    [one] { $count } del hadde mer skade enn gjenopprettingsdataene utbedrer, og ble latt være som den var: filene med byte der kan ikke leses.
   *[other] { $count } deler hadde mer skade enn gjenopprettingsdataene utbedrer, og ble latt være som de var: filene med byte der kan ikke leses.
}
repair-cut-short = En redigering av det var blitt avbrutt: det reparerte arkivet er rullet tilbake til versjon { $version }, den siste fullstendige ({ $before } → { $after }).
repair-nothing-mended = Ingenting i { $name } kunne utbedres.
repair-nothing-needed = Ingenting i { $name } trengte å utbedres.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Gjenoppbygde { $rebuilt }, byte for byte.
repair-mended-where-it-is = { $name } er utbedret der det ligger.
repair-title = Reparer { $name }
repair-showing = Viser det reparerte arkivet
repair-open-it = Åpne det
repair-mended-archive-label = Det reparerte arkivet:
repair-description = BeeZip kontrollerer arkivet mot gjenopprettingsdataene og gjenoppbygger det som er skadet, byte for byte.
repair-repairing = Reparerer…
repair = Reparer
repair-mended-archive = Reparert arkiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Ved siden av, som { $name }
repair-to-file = Til en annen fil
repair-the-mended-archive = Det reparerte arkivet
repair-in-place = Over { $name }, på stedet
repair-failing-disk = På en disk som svikter, er en ny fil et annet sted tryggere.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Avbrutt. Filer jobben hadde begynt å skrive, ble fjernet.
job-cancelled = Avbrutt.
# A line in a job's copied log.
job-log-warning = Advarsel: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Ville endret { $count } element i { $name }
   *[other] Ville endret { $count } elementer i { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] la til { $count } fil
   *[other] la til { $count } filer
}
edit-replaced = { $count ->
    [one] erstattet { $count } element
   *[other] erstattet { $count } elementer
}
edit-removed = { $count ->
    [one] fjernet { $count } element
   *[other] fjernet { $count } elementer
}
edit-renamed = { $count ->
    [one] ga nytt navn til { $count } element
   *[other] ga nytt navn til { $count } elementer
}
# The last part was added files.
edit-done-to = { $parts } i { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } i { $name }
# The last part was removed entries.
edit-done-from = { $parts } fra { $name }
edit-nothing = Ingenting ble endret i { $name }
edit-unchanged = { $count ->
    [one] { $count } fil uendret
   *[other] { $count } filer uendret
}
edit-in-place = lagret på stedet
edit-copied = { $count ->
    [one] { $count } element kopiert som det var
   *[other] { $count } elementer kopiert som de var
}
edit-recompressed = { $count ->
    [one] { $count } element komprimert på nytt
   *[other] { $count } elementer komprimert på nytt
}
edit-skipped = { $count ->
    [one] { $count } fil hoppet over
   *[other] { $count } filer hoppet over
}
edit-unencrypted = { $count ->
    [one] { $count } ny fil ikke kryptert
   *[other] { $count } nye filer ikke kryptert
}
summary-volumes = { $count ->
    [one] { $count } volum
   *[other] { $count } volumer
}
summary-extract-would = { $count ->
    [one] Ville pakket ut { $count } element til { $dest }
   *[other] Ville pakket ut { $count } elementer til { $dest }
}
summary-skipped = { $count } hoppet over
summary-renamed = { $count } fikk nytt navn
summary-extracted = { $count ->
    [one] Pakket ut { $count } fil, { $size }, til { $dest }
   *[other] Pakket ut { $count } filer, { $size }, til { $dest }
}
summary-create-would = { $count ->
    [one] Ville lagt til { $count } element
   *[other] Ville lagt til { $count } elementer
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Skrev { $what }: { $count } fil, { $before } pakket til { $after } ({ $ratio })
   *[other] Skrev { $what }: { $count } filer, { $before } pakket til { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } element er OK ({ $size } lest)
   *[other] Alle { $count } elementene er OK ({ $size } lest)
}
summary-versions = { $count ->
    [one] { $count } versjon
   *[other] { $count } versjoner
}
summary-versions-cut-short = { $count ->
    [one] { $count } versjon; den siste redigeringen ble avbrutt
   *[other] { $count } versjoner; den siste redigeringen ble avbrutt
}
summary-compacted = { $count ->
    [one] Kompakterte { $name } og beholdt { $count } versjon
   *[other] Kompakterte { $name } og beholdt { $count } versjoner
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = La til gjenopprettingsdata i { $name }: de { $mends }
summary-convert-would = { $count ->
    [one] Ville skrevet { $count } element
   *[other] Ville skrevet { $count } elementer
}
summary-converted = { $count ->
    [one] Skrev { $what }: { $count } fil, { $before } til { $after }
   *[other] Skrev { $what }: { $count } filer, { $before } til { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } element som formatet ikke kan inneholde, ble utelatt
   *[other] { $text }; { $count } elementer som formatet ikke kan inneholde, ble utelatt
}
summary-opened = Åpnet { $path }
summary-wrote = Skrev { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } tilgang, kvantesikker
       *[other] { $count } tilganger, alle kvantesikre
    }
    [some] { $count ->
        [one] { $count } tilgang, klassisk
       *[other] { $count } tilganger, noen av dem klassiske
    }
   *[none] { $count ->
        [one] { $count } tilgang
       *[other] { $count } tilganger
    }
}
summary-signatures = { $count ->
    [0] Ingen signaturer nå
    [one] { $count } signatur nå
   *[other] { $count } signaturer nå
}
summary-folders = { $count ->
    [one] { $count } åpen mappe
   *[other] { $count } åpne mapper
}
summary-projfs-on = Windows Projected File System: på
summary-projfs-off = Windows Projected File System: av
summary-projfs-restart_needed = Windows Projected File System: på når Windows har startet på nytt
summary-projfs-unsupported = Windows Projected File System: ikke tilgjengelig her
summary-enabled-on = Slo på Windows Projected File System
summary-enabled-restart_needed = Slo på Windows Projected File System: det virker når Windows har startet på nytt
summary-enabled-declined = Windows Projected File System ble ikke slått på: Windows fikk ikke tillatelse
summary-key-made = Laget { $name } ({ $fingerprint })
summary-key-added = La til { $name } ({ $fingerprint })
summary-key-deleted = Slettet { $name }
summary-key-exported = Eksporterte nøkkelen
summary-keys = { $count ->
    [one] { $count } nøkkel
   *[other] { $count } nøkler
}
summary-certificates = { $count ->
    [one] { $count } sertifikat
   *[other] { $count } sertifikater
}
job-no-clipboard = Fikk ikke tilgang til utklippstavlen
job-no-clipboard-body = Merk teksten til jobben og kopier den i stedet.
job-copy-hint = Kopier tittelen, resultatet og loggen til jobben
job-copied = Kopiert
job-progress-bytes = { $done } av { $total }
job-progress-entries = { $count ->
    [one] { $done } av { $count } element
   *[other] { $done } av { $count } elementer
}
job-progress-entries-done = { $count ->
    [one] { $count } element
   *[other] { $count } elementer
}
job-not-done = Ikke utført
job-hide-log = Skjul logg
job-log = Logg ({ $count })
job-show-report = Vis rapport
job-log-label = { $title }: logg
job-log-more = { $count ->
    [one] { $count } linje til: med Kopier får du hele loggen.
   *[other] { $count } linjer til: med Kopier får du hele loggen.
}
jobs-none = Ingen jobber
jobs-finished = { $count ->
    [one] { $count } fullført jobb
   *[other] { $count } fullførte jobber
}
jobs-running = { $count ->
    [one] { $count } jobb kjører
   *[other] { $count } jobber kjører
}
jobs = Jobber
jobs-resize = Endre størrelse på jobbpanelet
jobs-clear = Fjern fullførte
jobs-hide = Skjul
jobs-show = Vis
jobs-list = Jobbliste

## The report of an extraction that met unsafe entries.

report-title = Elementer som ikke ble pakket ut slik de var lagret
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Hoppet over ({ $count })
report-renamed = Fikk nytt navn ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = ble til
report-empty = Rapporten er tom.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Ingenting ble skrevet. Det som ikke kan utbedres, går tapt; utpakking får fortsatt ut alle filene skaden ikke rammer.
job-window-not-extracted = Ikke pakket ut: det ble endret etter at det ble signert.
job-window-changed-title = { $name } ble endret etter at det ble signert
job-window-dont-extract = Ikke pakk ut
job-window-extract-anyway = Pakk det ut likevel
job-window-changed-warning = Det du pakker ut, er kanskje ikke det underskriveren laget.
job-window-already-there = { $name } finnes allerede
job-window-skip = Hopp over
job-window-keep-both = Behold begge
job-window-replace = Erstatt
job-window-add-to-it = Legg til i det
job-window-add-to-it-hint = «Legg til i det» legger filene til i det og spør om dem det allerede har.
job-window-keep-both-hint = «Behold begge» skriver { $name } ved siden av.
# How long a job has left: "2 min left".
job-time-left = { $time } igjen
job-window-open-folder = Åpne mappe
job-window-skipped = Hoppet over: arkivet ble latt være som det var.
job-window-done = Ferdig
job-window-cancelled = Avbrutt
job-window-failed = { $title } mislyktes
job-window-some-failed = Ferdig, men { $failed } av { $count } mislyktes
# Which step runs: "2 of 3".
job-window-position = { $position } av { $count }
job-window-results = Resultater

## Password and overwrite prompts.

password-needed = Passord kreves
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: «{ $name }» er kryptert.
password-this-job = BeeZip bruker det bare for denne jobben, og lagrer det aldri.
overwrite-Replace = Erstatt
overwrite-ReplaceAll = Erstatt alle
overwrite-Skip = Hopp over
overwrite-SkipAll = Hopp over alle
overwrite-Rename = Behold begge
overwrite-already-in = { $name } finnes allerede i { $archive }
overwrite-exists = Det finnes allerede en fil med dette navnet
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = «Erstatt» setter den nye filen i stedet for den gamle; «Behold begge» legger den til under et nytt navn, for eksempel «navn (1).txt».
overwrite-extracting-hint = «Behold begge» pakker den ut under et nytt navn, for eksempel «navn (1).txt».

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = alle
bench-cell-all-threads = { $cell }, alle tråder
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } tråd
   *[other] { $cell }, { $count } tråder
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Hastighet som vises
bench-compression-speed = Komprimeringshastighet
bench-decompression-speed = Dekomprimeringshastighet
bench-codecs = Kodeker
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 tråd · ■ noen tråder · ◆ alle tråder
bench-empty = Hver celle vises her når den er ferdig.
bench-axis-compression = Komprimeringshastighet, MB/s (logaritmisk skala)
bench-axis-decompression = Dekomprimeringshastighet, MB/s (logaritmisk skala)
bench-axis-size = Størrelse etter komprimering (mindre er høyere)
bench-tip-size = { $percent } av størrelsen ({ $size })
bench-tip-compressing = Komprimering: { $speed }, { $memory } minne
bench-tip-decompressing = Dekomprimering: { $speed }, { $memory } minne
bench-results = Resultater av ytelsestesten
bench-codec = Kodek
bench-compressing = Komprimering
bench-decompressing = Dekomprimering
bench-memory-compressing = Minne ved komprimering
bench-memory-decompressing = Minne ved dekomprimering
bench-time = Tid
# { $error } comes from the engine, in English.
bench-cell-failed = Mislyktes: { $error }
bench-grid-default = De vanlige kodekene og nivåene (omtrent 10 sekunder)
bench-grid-full = Alle kodeker på alle nivåer (noen minutter)
bench-grid-threads = zstd og xz på 1, 4 og alle tråder (64 MB, omtrent ett minutt)
bench = Ytelsestest
bench-pick-title = Ytelsestest på en fil
bench-description = Hver kodek komprimerer og dekomprimerer testdata i minnet. Ingenting skrives.
bench-sample = Testdata
bench-sample-own = Fra BeeZip: 8 MB med tekst, JSON, kode, binære tabeller og tilfeldige byte
bench-sample-file = En fil, lest som 16 utsnitt fordelt over hele filen
bench-file = Fil
bench-cells-label = Celler
bench-cancelled = { $cells ->
    [one] Avbrutt etter { $cells } celle, { $secs } s.
   *[other] Avbrutt etter { $cells } celler, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } celle på { $secs } s, på { $cpus } logiske prosessorer.
   *[other] { $cells } celler på { $secs } s, på { $cpus } logiske prosessorer.
}
bench-failed = { $count } mislyktes.
bench-cell-of = Celle { $cell } av { $count }: { $current }
bench-preparing = Forbereder testdataene…

## About BeeZip, and the update banner.

about-notices-failed = Merknadene kunne ikke lastes inn. THIRD_PARTY_NOTICES.md ligger ved siden av BeeZip.exe.
about-loading = Laster inn…
about-checking = Kontrollerer…
about-up-to-date = BeeZip { $version } er den nyeste versjonen.
about-available-download = BeeZip { $version } er tilgjengelig: banneret under fanene laster den ned.
about-available-install = BeeZip { $version } er tilgjengelig: banneret under fanene installerer den.
about-store = Microsoft Store holder denne kopien av BeeZip oppdatert.
about-check = Se etter oppdateringer
about-update-check = Oppdateringssjekk
about-title = Om BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile }-bygg.
about-version-commit = BeeZip { $version }, { $platform }, { $profile }-bygg, commit { $commit }.
about-license = Lisensiert under MIT eller Apache-2.0, etter ditt valg.
about-formats = Formater
about-read = Lese
about-encrypt = Kryptere
about-codecs = Kodeker: { $codecs }. Alle formater kan deles opp i volumer («a.zip.001»…), og et oppdelt arkiv kan åpnes fra hvilken som helst av delene.
about-notices = Merknader fra tredjeparter
update-downloading-share = Laster ned… { $share }
update-downloading = Laster ned…
update-waiting = { $count ->
    [one] Venter på at en jobb skal bli ferdig…
   *[other] Venter på at { $count } jobber skal bli ferdige…
}
update-installing = Installerer; BeeZip starter på nytt…
update-available = BeeZip { $version } er tilgjengelig.
update-whats-new = Nyheter
update-download = Last ned
update-when-jobs-finish = Oppdater når jobbene er ferdige
update-and-restart = Oppdater og start på nytt

## Copy as CLI.

cli-no-clipboard = Fikk ikke tilgang til utklippstavlen. Merk linjen ovenfor og kopier den.
cli-copy-hint = Kopier beezip-kommandoen som gjør det samme
cli-copy = Kopier som CLI
cli-password-left-out = Passordet er utelatt; kommandoen spør etter det.

## The preview pane.

preview-too-big = Dette bildet er over 16 MB, for stort til å forhåndsvises. Pakk det ut for å åpne det.
preview-cancelled = Forhåndsvisningen ble avbrutt.
preview-first-64k = Viser de første 64 kB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Noen byte var ikke UTF-8 og vises som �.
preview-load-more = Last inn mer
preview-sha256-no-clipboard = Merk SHA-256-verdien og kopier den i stedet.
preview-copy-sha256 = Kopier SHA-256
preview-copy-sha256-hint = Kopier SHA-256-verdien for filen
preview-select = Merk en fil for å forhåndsvise den.
preview-solid = Dette arkivet er solid: forhåndsvisning av en fil dekoder alt som er lagret før den i blokken, noe som kan ta litt tid.
preview-files = Forhåndsvis filer

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Kommandoer
palette-placeholder = Skriv inn en kommando eller handling…
palette-no-match = Ingen kommandoer samsvarer.
# The list of what matches what was typed, for screen readers.
palette-matches = Forslag
form-no-arguments = Denne kommandoen tar ingen argumenter.
form-choose = Velg…
form-default = Standard
form-one-per-line = Én per linje

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dobbeltklikk for standardbredde)
splitter-hint-height = { $label } (dobbeltklikk for standardhøyde)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Åpner arkiver, kvantesikker (age1pq1…)
key-kind-classic = Åpner arkiver, klassisk (age1…), for eldre age-verktøy
key-kind-signing = Signerer arkiver (bzsig1…)
key-kind-short-post-quantum = Åpner arkiver, kvantesikker
key-kind-short-classic = Åpner arkiver, klassisk
key-kind-short-signing = Signerer arkiver
key-kind-short-certificate = Sertifikat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, utstedt av { $issuer }
contact-certificate-self = { $who }, selvsignert
contact-certificate-until = { $text }, til { $day }
contact-certificate-expired = { $text }, utløpt { $day }
keys-sealed-windows = Private nøkler holdes forseglet av Windows for kontoen din, og forlater aldri denne PC-en med mindre du sikkerhetskopierer dem.
keys-sealed-macos = Private nøkler oppbevares i påloggingsnøkkelringen din, og forlater aldri denne Mac-en med mindre du sikkerhetskopierer dem.
keys-sealed-other = Private nøkler oppbevares i filer bare du kan lese, slik age og ssh oppbevarer sine.
keys-no-clipboard-body = Klikk på vinduet og prøv igjen.
keys-backup-title = Sikkerhetskopier { $name }
keys-backup-description = Alle som har denne, kan åpne det nøkkelen åpner, eller signere som deg. Oppbevar den frakoblet, på et trygt sted.
keys-private-copied = Den private nøkkelen er kopiert
keys-certificate-copied = Sertifikatet til { $name } er kopiert
keys-public-copied = Den offentlige nøkkelen til { $name } er kopiert
keys-show-private-question = Vil du vise den private nøkkelen til { $name }?
keys-show-private-body = { $signing ->
    [yes] Alle som har den, kan åpne det den åpner, eller signere som deg.
   *[no] Alle som har den, kan åpne det den åpner.
}
keys-show-it = Vis den
keys-delete-own-signing = Du vil ikke kunne signere som denne nøkkelen igjen.
keys-delete-own = Arkiver som bare denne nøkkelen åpner, kan ikke åpnes lenger.
keys-delete-contact = Arkiver du lager, vil ikke tilby den.
keys-delete-question = Vil du slette { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, lagt til { $date }
# { $reason } comes from the system, in English.
keys-refused = Kjenner signaturene til vedkommende; arkiver kan ikke krypteres til den: { $reason }
keys-copy-certificate = Kopier sertifikatet til { $name }
keys-copy-public = Kopier den offentlige nøkkelen til { $name }
keys-copy-certificate-hint = Kopier sertifikatet (PEM)
keys-copy-public-hint = Kopier den offentlige nøkkelen, for å dele den
keys-backup-hint = Vis den private nøkkelen, for sikkerhetskopiering
keys-backup = Sikkerhetskopier…
keys-delete-name = Slett { $name }
keys-ready = { $name } er klar
keys-ready-signing = Velg den under Signer med.
keys-ready-share = Del den offentlige nøkkelen, slik at andre kan kryptere til deg.
keys-make = Lag en nøkkel
keys-name-placeholder = Et navn, for eksempel Jobb
keys-what-for = Hva den skal brukes til
keys-make-button = Lag
keys-add = Legg til en nøkkel eller et sertifikat
filter-keys-certificates = Nøkler og sertifikater
keys-one-of-yours = { $name } er en av nøklene dine
keys-add-hint = En offentlig nøkkel (age1…, age1pq1…, bzsig1…) eller en annens sertifikat (.cer, .crt, .der, .pem) blir en kontakt; en privat nøkkel blir din.
keys-whose = Hvem den tilhører
keys-paste-instead = Lim inn i stedet
keys-key = Nøkkel
keys-paste-placeholder = Lim inn nøkkelen eller sertifikatet her
keys-from-file = Fra en fil…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Kan kryptere til og signere med
certificate-can-encrypt = Kan kryptere til
certificate-can-sign = Kan signere med
certificate-cant = Kan ikke brukes
certificate-key-software = den private nøkkelen er her
certificate-key-smart-card = den private nøkkelen er på et smartkort
certificate-key-tpm = den private nøkkelen er i TPM-en
certificate-key-file = den private nøkkelen er i en fil
certificate-no-key = ingen privat nøkkel her
certificate-untrusted = systemet stoler ikke på det
certificate-expired = utløpt
certificates-list-failed = Kunne ikke liste opp sertifikatene: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Ingen sertifikater i Personlig eller Andre personer kan kryptere eller signere.
certificates-none-macos = Ingen sertifikater i nøkkelringen din kan kryptere eller signere.
certificates-none-other = Sertifikater kommer fra filer på Linux: velg et under Personer og nøkler.
certificates-title = Sertifikater
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Utstedt av { $issuer }, { $algorithm }, til { $date }
certificate-line-store = Utstedt av { $issuer }, { $algorithm }, til { $date }, i { $store }
certificate-store-other-people = Andre personer
certificate-store-personal = Personlig
certificate-cant-encrypt = Kan ikke kryptere: { $reason }
keys-yours = Nøklene dine
# { $sealed } says where the private keys are kept.
keys-yours-description = Nøkler arkiver kan krypteres til, og nøkler som signerer dem. { $sealed }
keys-list-failed = Kunne ikke liste opp nøklene dine: { $error }
keys-none = Ingen nøkler ennå.
keys-contacts = Kontakter
keys-contacts-description = Andre personers offentlige nøkler og sertifikater, etter navn, for å kryptere til dem og kjenne igjen signaturene deres.
keys-no-contacts = Ingen kontakter ennå.
certificates-description = Sertifikatene systemet har som kan kryptere arkiver eller signere dem.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = klatrer ut med ..
skip-reason-outside-dest = fører utenfor målet
skip-reason-links-disabled = koblinger er slått av
skip-reason-link-outside = koblingen peker ut av målet
skip-reason-link-target-missing = koblingsmålet mangler
skip-reason-invalid-path = ugyldig bane
skip-reason-unsupported = støttes ikke
skip-reason-unreadable = kan ikke leses
skip-reason-exists = finnes allerede
skip-reason-not-newer = ikke nyere
skip-reason-blocked = blokkert
skip-reason-link-failed = koblingen mislyktes
