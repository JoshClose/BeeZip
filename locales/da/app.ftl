# BeeZip's app, in Danish (da).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (da): the words this translation uses throughout.
# archive → arkiv
# entry → element (an archive's entries, as Explorer counts items: "3 elementer")
# item (a file or folder, as Explorer counts them) → element
# file → fil
# folder → mappe
# extract → udpakke (as Explorer's "Udpak alle")
# compress → komprimere (as Explorer's "Komprimer til")
# add → tilføje; add to (a menu item, a title) → føj til
# open → åbne
# test → teste
# convert → konvertere
# repair → reparere; the result is "det reparerede arkiv"
# mend → udbedre (damage: "udbedre skader")
# rebuild (damaged parts) → genopbygge
# recovery data → genoprettelsesdata (plural: "genoprettelsesdataene ... de")
# recovery key → genoprettelsesnøgle (as Windows' BitLocker names its own)
# password → adgangskode
# key → nøgle
# public key → offentlig nøgle
# private key → privat nøgle
# signing key → signeringsnøgle
# contact → kontakt
# certificate → certifikat
# certificate's subject → emne
# fingerprint → fingeraftryk
# signature / sign → signatur / signere
# signer → underskriver (as Windows' Digital Signatures tab names it)
# encrypt / encrypted → kryptere / krypteret
# unlock → låse op
# way in → adgang (plural: adgange)
# post-quantum / classic → kvantesikker / klassisk
# overwrite → overskrive; replace → erstatte
# skip → springe over
# job → opgave (job window → opgavevindue); a job's title is a noun phrase: "Udpakning af a.zip"
# version → version
# compact → kompaktere
# cut short (an edit) → afbrudt
# cut back (to a version) → rulle tilbage
# in place → på stedet
# damaged / damage → beskadiget / skade
# settings → indstillinger
# preview → eksempel
# preview pane → eksempelrude
# right-click menu → genvejsmenu
# Explorer → Stifinder
# open as a folder → åbne som mappe
# put in archive → lægge i arkivet
# mark of the web → downloadmærke (Mark of the Web)
# volume (of a split archive) → del
# split (archive) → opdelt
# compression level → komprimeringsniveau, niveau
# solid → solid
# tab → fane
# This PC → Denne pc
# PIN → PIN-kode
# security key → sikkerhedsnøgle
# Projected File System → Windows Projected File System (as Windows Features lists it)
# clipboard → udklipsholder
# turn on / off → slå til / fra
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# Ctrl, Del, Backspace → Ctrl, Delete, Backspace (as Microsoft's Danish style guide names the keys)
# Address: "du". Quotation marks: ”…” (Microsoft's Danish style).
# Windows, macOS: no genitive on a product's name, as Microsoft's Danish style guide asks ("i Windows", "Windows 11-menuen", not "Windows'").

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip kunne ikke finde det.
error-UnsupportedFormat = BeeZip kan ikke åbne denne filtype.
error-UnsupportedOperation = BeeZip kan ikke gøre det med dette arkiv.
error-PasswordRequired = Der kræves en adgangskode.
error-WrongPassword = Adgangskoden er forkert.
error-Corrupt = Arkivet er beskadiget.
error-OutsideSandbox = Det ligger uden for de mapper, BeeZip må skrive til her.
error-KeyRequired = Det er krypteret, og intet her kan åbne det.
error-SignatureRequired = Det er ikke signeret af den underskriver, der kræves.
error-Conflict = Der findes allerede noget dér.
error-LimitExceeded = Det overskrider en af BeeZips grænser.
error-Cancelled = Annulleret.
error-BackendUnavailable = Noget, BeeZip skal bruge til dette, er ikke tilgængeligt.
error-Io = Læsning eller skrivning af en fil mislykkedes.
error-Unsafe = Nogle elementer blev udeladt: det var ikke sikkert at udpakke dem.
error-InvalidArgs = BeeZip blev bedt om noget, det ikke kan.
error-Internal = Noget gik galt i BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } beskadiget element ({ $what })
   *[other] { $count } beskadigede elementer ({ $what })
}
error-already-exists = `{ $path }` findes allerede
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } usikkert element blev sprunget over
   *[other] { $count } usikre elementer blev sprunget over
}; { $files ->
    [one] { $files } fil udpakket til { $dest }
   *[other] { $files } filer udpakket til { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` blev ikke udpakket: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arkivet har genoprettelsesdata, som måske kan udbedre det: { $command }
error-recovery-mends = { $error }. Det er beskadiget på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} ({ $size }), og genoprettelsesdataene kan udbedre det: { $command }
error-recovery-mends-itself = { $error }. Det er beskadiget på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} i selve genoprettelsesdataene, og genoprettelsesdataene kan udbedre det: { $command }
error-recovery-too-much = { $error }. Det er beskadiget på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} ({ $size }), og det er mere, end genoprettelsesdataene kan udbedre (op til { $most } steder eller { $run } i træk), så de kan ikke udbedre det
error-recovery-too-much-itself = { $error }. Det er beskadiget på { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} i selve genoprettelsesdataene, og det er mere, end genoprettelsesdataene kan udbedre (op til { $most } steder eller { $run } i træk), så de kan ikke udbedre det
error-recovery-no-damage = { $error }. Arkivets genoprettelsesdata finder ingen skade i det, de dækker, så de kan ikke udbedre dette

## The welcome screen, shown with no archive open.

welcome-drop-here = Slip filer her
welcome-drop-to-open = Slip for at åbne
welcome-intro = Slip et arkiv for at gennemse det, eller slip filer og mapper for at pakke dem i et nyt. BeeZip læser zip, 7z, RAR, tar og komprimerede filer, også opdelte arkiver.
welcome-open = Åbn arkiv…
welcome-open-as-folder = Åbn som mappe…
welcome-open-as-folder-title = Vis et arkiv som en mappe, som alle programmer kan bruge
welcome-new = Nyt arkiv…
welcome-settings = Indstillinger
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K viser alle kommandoer.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Vil du åbne arkiver med BeeZip?
default-app-choose = Vælg BeeZip…
default-app-not-now = Ikke nu
default-app-close = Luk
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = I Windows kan du vælge BeeZip for hver filtype, du bruger, på BeeZips side i Indstillinger.
default-app-windows-settings = I Windows kan du vælge BeeZip for hver filtype, du bruger, under Indstillinger → Apps → Standardapps.
default-app-other = BeeZip bliver appen til zip, 7z, tar og de andre arkiver, det kan læse.
default-app-macos = BeeZip bliver appen til zip, 7z, tar og de andre arkiver, det kan læse. macOS beder dig muligvis om at bekræfte.
default-app-choosing = Vælger BeeZip
default-app-another = En anden app

opening-title = Åbning af arkiver
opening-description = { $platform ->
    [windows] Den app, Stifinder åbner hver type arkiv med.
    [macos] Den app, Finder åbner hver type arkiv med.
   *[other] Den app, din filhåndtering åbner hver type arkiv med.
}
opening-now = Nu
opening-checking = Kontrollerer…
opening-check-failed = Kunne ikke kontrollere: { $error }
opening-unknown = Systemet oplyser ikke, hvilken app der åbner hver type.
opening-windows-asks = Windows spørger
opening-no-app = Ingen app
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip fra Microsoft Store
opening-copy-in = BeeZip i { $folder }
opening-another-copy = En anden kopi af BeeZip
opening-no-types = Ingen typer endnu
opening-not-installed = Denne kopi af BeeZip er ikke installeret, så den rører ikke ved filtyperne.
opening-default-apps = Standardapps
opening-default-apps-title = BeeZips side under Indstillinger i Windows, hvor du vælger det for hver type
opening-with-beezip = Åbn arkiver med BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Indstillinger
settings-description = Ændringer gemmes, mens du foretager dem.
settings-created-later = (oprettes, når du ændrer en indstilling)
settings-open-config = Åbn config.toml
settings-opening-config = Åbner config.toml
settings-show-in-folder = Vis i mappe
settings-showing-config = Viser config.toml
settings-done = Udført
settings-load-failed = Kunne ikke læse indstillingerne: { $error }
settings-config-broken = config.toml kan ikke bruges, så BeeZip bruger standardindstillingerne, indtil filen er rettet. Hvis du ændrer en indstilling her, rettes filen, hvis den stadig er gyldig TOML.
settings-paths-none = Ingen

settings-appearance = Udseende
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] System følger den lyse eller mørke tilstand i macOS.
    [linux] System følger systemets lyse eller mørke tilstand.
   *[windows] System følger den lyse eller mørke tilstand i Windows.
}
theme-system = System
theme-light = Lys
theme-dark = Mørk

settings-language = Sprog
settings-language-system = { $platform ->
    [macos] Samme som macOS ({ $name })
    [linux] Samme som systemet ({ $name })
   *[windows] Samme som Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Appen, dens opgavevinduer, Stifinders menu og eksempelruden. Kommandolinjen forbliver på engelsk.
   *[other] Appen. Kommandolinjen forbliver på engelsk.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Oversat af Claude (AI).
settings-language-correct = Foreslå en rettelse
settings-language-pseudo = Pseudosprog, til test

settings-extracting = Udpakning
settings-extract-overwrite = Der findes allerede en fil
overwrite-ask = Spørg
overwrite-always = Erstat den
overwrite-newer = Erstat den, hvis arkivets kopi er nyere
overwrite-rename = Behold begge, og omdøb den nye
overwrite-never = Behold den eksisterende fil
settings-links = Links
settings-links-hint = Når det er slået fra, springes et arkivs symbolske og hårde links over.
settings-links-check = Opret de links, et arkiv indeholder
settings-motw = Downloadmærke
settings-motw-hint = { $platform ->
    [macos] macOS kontrollerer en app, der er mærket som downloadet fra internettet, før den åbnes første gang.
   *[other] Windows advarer, før filer, der er mærket som downloadet fra internettet, åbnes.
}
settings-motw-all = { $platform ->
    [macos] Behold det på de udpakkede filer, som Arkivværktøj gør
   *[other] Behold det på de udpakkede filer, som Stifinder gør
}
settings-motw-none = Udelad det
settings-names = Navnekodning
settings-names-hint = Til navne, som et arkiv gemmer som bytes: zip-filer uden UTF-8-flaget og tar-filer. Hver fane kan vælge sin egen.
settings-threads = Tråde
settings-extract-threads-hint = Til zip og xz. 0 er én pr. kerne; 1 bruger én.

settings-editing = Redigering
settings-editing-description = Tilføjelse af filer til et arkiv fra dialogboksen Tilføj eller beezip add.
settings-edit-overwrite = Der findes allerede et element

settings-creating = Oprettelse
settings-create-threads-hint = 0 er én pr. kerne.
settings-recovery = Genoprettelsesdata
settings-recovery-hint = Til nye .bhive-arkiver fra Nyt arkiv og kommandolinjen: gør det muligt for Reparer at genopbygge beskadigede dele byte for byte.
settings-codec = Codec til enkeltfiler
settings-codec-hint = Det, beezip compress bruger, når der ikke er angivet et codec.

settings-levels = Komprimeringsniveauer
settings-levels-description = { $platform ->
    [windows] Det niveau, BeeZip komprimerer med, når du ikke vælger et, f.eks. fra Stifinders menu eller kommandolinjen. Nyt arkiv og Tilføj filer starter også med det. Lavere er hurtigere; højere giver mindre filer. Indtil du flytter en skyder, beholder hvert format sin egen standard.
   *[other] Det niveau, BeeZip komprimerer med, når du ikke vælger et, f.eks. fra kommandolinjen. Nyt arkiv og Tilføj filer starter også med det. Lavere er hurtigere; højere giver mindre filer. Indtil du flytter en skyder, beholder hvert format sin egen standard.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Til { $what }.
settings-levels-and = { $first } samt { $second }
settings-levels-files = filer af typen { $list }
settings-levels-streams = { $name }-datastrømme
settings-levels-archives = arkiver af typen { $list }
settings-levels-default-of = Standard for { $name } er { $level }.
level-default = { $level } (standard)
level-reset = Sæt { $name } tilbage til standarden
level-reset-all-title = Tilbage til standarderne
level-reset-title = Tilbage til standarden, { $level }

settings-limits = Grænser
settings-limits-description = Det, der stopper zip-bomber og løbske arkiver. Et tomt felt sætter en grænse tilbage til standarden.
settings-expansion = Udvidelse
settings-expansion-hint = Det meste, et arkiv må vokse: udpakket størrelse i forhold til pakket størrelse.
settings-entries = Elementer
settings-entries-hint = Det største antal elementer, et arkiv må indeholde.
settings-memory = Dekoderhukommelse
settings-memory-hint = I MB for hver dekoder.
settings-total = Samlet størrelse
settings-total-hint = Det meste, én opgave må udpakke, i bytes.
settings-unlimited = Ubegrænset

settings-job-windows = Opgavevinduer
settings-job-windows-description = Stifinders menu åbner et for hvert klik: Udpak her, Test arkiv, Føj til…
settings-when-done = Når opgaven er færdig
settings-close-when-done = Luk vinduet efter et vellykket resultat, hvor intet blev sprunget over eller omdøbt

settings-store = Microsoft Store
settings-store-description = Microsoft Store holder denne kopi af BeeZip opdateret.
settings-store-local-cache = Disse indstillinger ligger i Store-pakkens egen mappe, som Windows fjerner, når BeeZip afinstalleres.
settings-updates = Opdateringer
settings-updates-description = BeeZip spørger GitHub efter den nyeste udgivelse. En opdatering downloades og installeres kun, når du klikker på den.
settings-look-for-updates = Søg efter opdateringer
settings-updates-check = Når BeeZip starter, højst én gang om dagen

settings-mcp = MCP-server
settings-mcp-description = Til beezip mcp, som AI-assistenter bruger. Dens flag --root og --read-only har forrang for disse.
settings-mcp-roots = Må skrive under
settings-mcp-roots-hint = Én mappe pr. linje. Uden nogen kan assistenter læse arkiver, men ikke skrive noget.
settings-read-only = Skrivebeskyttet
settings-read-only-check = Tilbyd kun de kommandoer, der ikke skriver

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Stifinders menu
explorer-description = BeeZips elementer i Stifinders genvejsmenu og BeeZips eksempelrude for din Windows-konto.
explorer-menu = Menu
explorer-checking = Kontrollerer…
explorer-only-windows = Stifinders menu findes kun i Windows.
explorer-check-failed = Kunne ikke kontrollere menuen: { $error }
explorer-installed-top = Installeret: elementer på øverste niveau
explorer-installed-submenu = Installeret: en undermenu ”BeeZip”
explorer-installed-modern-dev = Installeret: Windows 11-menuen som udviklingspakke
explorer-installed-modern = Installeret: Windows 11-menuen
explorer-from-store = Leveres af Microsoft Store-pakken
explorer-not-installed = Ikke installeret
explorer-other-store = BeeZip fra Microsoft Store er også installeret, så Stifinder viser to BeeZip-menuer. Afinstaller en af dem.
explorer-other-installer = BeeZip fra installationsprogrammet eller en portabel kopi har også en menu, så Stifinder viser to BeeZip-menuer. Afinstaller en af dem, eller fjern dens menu i dens indstillinger.
explorer-install-question = Vil du føje BeeZip til Stifinders genvejsmenu?
explorer-install = Installer
explorer-repair-question = Vil du registrere BeeZips menu i Stifinder igen? Det retter en menu, der er holdt op med at virke.
explorer-repair = Reparer
explorer-remove-question = Vil du fjerne BeeZip fra Stifinders genvejsmenu? Disse indstillinger bevares til næste gang, du installerer menuen.
explorer-remove = Fjern
explorer-cancel = Annuller
explorer-layout = Layout
explorer-layout-modern-hint = Windows 11-menuen viser altid en undermenu.
explorer-layout-hint = Når det er slået fra, ligger hvert element øverst i menuen.
explorer-layout-check = Vis elementerne i en undermenu ”BeeZip”
explorer-items = Elementer
explorer-items-hint = Arkivelementerne vises kun for arkiver.
explorer-preview = Eksempelrude
explorer-preview-store-hint = Stifinders eksempelrude (Alt+P) viser, hvad et arkiv, du markerer, indeholder. Microsoft Store-pakken har altid sit eksempel, så når dette er slået fra, viser ruden i stedet, at eksempler er slået fra.
explorer-preview-hint = Stifinders eksempelrude (Alt+P) viser, hvad et arkiv, du markerer, indeholder, også hvor en anden app åbner den type.
explorer-preview-check = Vis arkivers indhold i eksempelruden
explorer-preview-skipped = { $count ->
    [one] { $types } beholder sit eksempel fra en anden app.
   *[other] { $types } beholder deres eksempel fra en anden app.
}
menu-item-open = Åbn med BeeZip
menu-item-open-folder = Åbn som mappe
menu-item-extract-here = Udpak her
menu-item-extract-folder = Udpak til ”a\”
menu-item-extract-to = Udpak til…
menu-item-test = Test arkiv
menu-item-close-folder = Luk (på en åben mappe)
menu-item-add-zip = Føj til ”a.zip”
menu-item-add-bhive = Føj til ”a.bhive”
menu-item-add-7z = Føj til ”a.7z”
menu-item-add-tar-zst = Føj til ”a.tar.zst”
menu-item-compress-to = Komprimer til…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Åbning af dette arkiv med dets adgangskode kræver { $need } GB hukommelse, mere end halvdelen af computerens { $total } GB. Andre programmer kan blive langsommere, indtil det er færdigt.
memory-question-ask = Vil du bruge så meget hukommelse?
memory-use = Brug den
memory-dont = Åbn det ikke
update-store = Microsoft Store holder denne kopi af BeeZip opdateret.
update-not-built = Denne udgave af BeeZip søger ikke efter opdateringer.
update-off = Søgning efter opdateringer er slået fra i Indstillinger.
update-portable = En portabel kopi af BeeZip installerer ikke opdateringer: download den nye version fra banneret.
update-none = Der er ingen opdatering at installere: søg efter opdateringer først.
# { $error } is the updater's own message, in English.
update-download-failed = Opdateringen til { $version } kunne ikke downloades: { $error }
update-install-failed = Opdateringen til { $version } kunne ikke installeres: { $error }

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
duration-hours = { $h } t { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Tema: { $theme }
# Beside the theme in use now.
palette-current = nuværende

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatisk: UTF-8, ellers Windows-tegntabellen
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, Vesteuropa (850)
encoding-cp852 = DOS, Centraleuropa (852)
encoding-cp866 = DOS, kyrillisk (866)
encoding-cp932 = Japansk, Shift-JIS (932)
encoding-euc-jp = Japansk, EUC-JP
encoding-cp936 = Kinesisk (forenklet), GBK (936)
encoding-gb18030 = Kinesisk (forenklet), GB18030
encoding-cp950 = Kinesisk (traditionelt), Big5 (950)
encoding-cp949 = Koreansk (949)
encoding-cp874 = Thai (874)
encoding-cp1250 = Windows, Centraleuropa (1250)
encoding-cp1251 = Windows, kyrillisk (1251)
encoding-cp1252 = Windows, Vesteuropa (1252)
encoding-cp1253 = Windows, græsk (1253)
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
encoding-iso-8859-7 = Græsk (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } kan ikke læses: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } opgave kører. Vil du annullere den og afslutte?
   *[other] { $count } opgaver kører. Vil du annullere dem og afslutte?
}
close-guard-close-question = { $count ->
    [one] { $count } opgave kører. Vil du annullere den og lukke?
   *[other] { $count } opgaver kører. Vil du annullere dem og lukke?
}
close-guard-quit = Annuller og afslut
close-guard-close = Annuller og luk
close-guard-keep-working = Fortsæt arbejdet

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Læsning af { $name }
job-adding = Tilføjelse af { $name }
job-deleting = Sletning af { $name }
job-exporting = Eksport af { $name }
job-making = Oprettelse af { $name }

## Buttons many dialogs share.

dialog-done = Udført
dialog-cancel = Annuller
dialog-close = Luk
dialog-browse = Gennemse…
dialog-dismiss = Afvis

## A tab's name encoding.

encoding-as-settings = Som i indstillingerne
encoding-hint = Til navne, som et arkiv gemmer som bytes: zip-filer uden UTF-8-flaget og tar-filer. Vælg en anden, hvis navnene ser forkerte ud.
encoding-title = Navnekodning for { $name }
encoding-read-as = Læs navnene som

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Fra
recovery-amount-suggested = { $amount } (foreslået)
# { $run } is a size: "31.2 MiB".
recovery-mends = udbedrer op til { $places ->
    [one] { $places } beskadiget sted
   *[other] { $places } beskadigede steder
} eller { $run } i træk
recovery-mends-each-part = udbedrer op til { $places ->
    [one] { $places } beskadiget sted
   *[other] { $places } beskadigede steder
} eller { $run } i træk i hver af arkivets { $parts } dele
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Den seneste redigering er ikke dækket: { $size } skrevet af en version af BeeZip uden genoprettelsesdata.
recovery-no-damage = Ingen skade i det, genoprettelsesdataene dækker.
recovery-damaged-own = Beskadiget på { $count ->
    [one] { $count } sted
   *[other] { $count } steder
} i selve genoprettelsesdataene
recovery-damaged = Beskadiget på { $count ->
    [one] { $count } sted
   *[other] { $count } steder
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; genoprettelsesdataene kan udbedre det.
recovery-damage-too-much = { $where }: mere, end genoprettelsesdataene kan udbedre (op til { $places ->
    [one] { $places } sted
   *[other] { $places } steder
} eller { $run } i træk).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok
   *[other] { $count } blokke
} i selve genoprettelsesdataene
repair-places = { $count ->
    [one] { $count } beskadiget sted
   *[other] { $count } beskadigede steder
} ({ $size })
repair-places-and-own = { $places } og { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Udbedrede { $name } på stedet: genopbyggede { $rebuilt }
repair-mended-into = Udbedrede { $name } til { $out }: genopbyggede { $rebuilt }
repair-couldnt-mend = Kunne ikke udbedre { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } del med mere skade, end dens genoprettelsesdata kan udbedre, blev ikke ændret
   *[other] { $count } dele med mere skade, end deres genoprettelsesdata kan udbedre, blev ikke ændret
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Rullede { $name } tilbage til version { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = rullede { $name } tilbage til version { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } behøvede ingen reparation: arkivets genoprettelsesdata finder ingen skade
repair-not-needed = { $name } behøvede ingen reparation

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Adgangskode
slot-recovery-key = Genoprettelsesnøgle
slot-public-key = Offentlig nøgle
slot-post-quantum-key = Kvantesikker offentlig nøgle
slot-rsa-certificate = RSA-certifikat
slot-ec-p256 = EC-certifikat eller Denne pc (P-256)
slot-ec-p384 = EC-certifikat (P-384)
slot-security-key = Sikkerhedsnøgle eller Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Denne pc
way-security-key = Sikkerhedsnøgle
way-ec-p256 = EC-certifikat (P-256)

recipient-empty = Indsæt en offentlig nøgle, eller skriv navnet på en kontakt.
recipient-private-key = Det er en privat nøgle: alle, der har den, kan åbne det, den åbner. Indsæt den offentlige nøgle (age1…) i stedet.
recipient-signing-key = Det er en signeringsnøgle (bzsig1…): den kontrollerer signaturer, og arkiver kan ikke krypteres til den.
recipient-unknown = Hverken en offentlig nøgle (age1… eller age1pq1…) eller navnet på en kontakt.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (din)

protection-only-here-this-pc = Denne pc åbner det kun på denne computer. Tilføj også en adgangskode, en genoprettelsesnøgle, en sikkerhedsnøgle eller en andens nøgle, så det kan åbnes andre steder.
protection-only-here-hello = Windows Hello åbner det kun på denne computer. Tilføj også en adgangskode, en genoprettelsesnøgle, en sikkerhedsnøgle eller en andens nøgle, så det kan åbnes andre steder.
protection-only-here-both = Denne pc og Windows Hello åbner det kun på denne computer. Tilføj også en adgangskode, en genoprettelsesnøgle, en sikkerhedsnøgle eller en andens nøgle, så det kan åbnes andre steder.
protection-others-could-forge = Alle, der kan åbne dette, kan også lave et arkiv, som din adgangskode åbner.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Modstår kvantecomputere: alle adgange er kvantesikre.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Modstår ikke kvantecomputere: { $names } bruger klassiske nøgler.
   *[other] Modstår ikke kvantecomputere: { $names } bruger klassiske nøgler.
}

recovery-key-length = En genoprettelsesnøgle har 48 cifre; denne har { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Gruppe { $group } ({ $digits }) indeholder en tastefejl.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Ca. { $bits } bit: meget svag, gættes på et øjeblik.
strength-weak = Ca. { $bits } bit: svag. Fire eller flere tilfældige ord er sikrere.
strength-good = Ca. { $bits } bit: god.
strength-strong = Ca. { $bits } bit: stærk.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Kontrol af Windows Projected File System
folders-turning-on-projfs = Aktivering af Windows Projected File System
folders-extracting-into = Udpakning af { $name } til en mappe
folders-opening-as = Åbning af { $name } som mappe
folders-opening = Åbning af { $name }
folders-closing = Lukning af { $name }
folders-pick-title = Åbn som mappe
folders-left-out-links = { $count ->
    [one] { $count } link
   *[other] { $count } links
}
folders-left-out-names = { $count ->
    [one] { $count } navn, som Windows ikke kan håndtere
   *[other] { $count } navne, som Windows ikke kan håndtere
}
folders-left-out-unsafe = { $count ->
    [one] { $count } usikker sti
   *[other] { $count } usikre stier
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Vises ikke: { $list }
   *[other] Vises ikke: { $list }
}
folders-open-already = Det var allerede åbnet i { $path }
folders-opened-copy = En kopi, udpakket til { $path }; Luk fjerner den
folders-opened-in = I { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } er åbnet som kopi
folders-open-as-folder = { $name } er åbnet som mappe
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Filen, du tilføjede, blev
        [changed] Filen, du ændrede, blev
       *[both] Filen, du tilføjede eller ændrede, blev
    }
   *[other] { $whose ->
        [added] { $count } filer, du tilføjede, blev
        [changed] { $count } filer, du ændrede, blev
       *[both] { $count } filer, du tilføjede eller ændrede, blev
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } lagt i { $archive }
folders-added-moved = { $subject } flyttet til { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } flyttet til { $folder } i stedet for til { $archive }: { $why }
folders-added-deleted = { $subject } slettet
folders-closed = Lukkede { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Lukkede { $name }. { $line }
folders-closed-unchanged = Lukkede { $name }, men arkivet blev ikke ændret
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Denne mappe indeholder { $count } fil, du har tilføjet. Mappen fjernes, når du lukker.
        [changed] Denne mappe indeholder { $count } fil, du har ændret. Mappen fjernes, når du lukker.
       *[both] Denne mappe indeholder { $count } fil, du har tilføjet eller ændret. Mappen fjernes, når du lukker.
    }
   *[other] { $whose ->
        [added] Denne mappe indeholder { $count } filer, du har tilføjet. Mappen fjernes, når du lukker.
        [changed] Denne mappe indeholder { $count } filer, du har ændret. Mappen fjernes, når du lukker.
       *[both] Denne mappe indeholder { $count } filer, du har tilføjet eller ændret. Mappen fjernes, når du lukker.
    }
}
folders-item-changed = { $name } (ændret)
folders-item-gone = { $name } (fjernet)
folders-close-title = Luk en mappe
folders-none-open = Intet arkiv er åbnet som mappe.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Mappen { $name } var stadig åben, da BeeZip eller Windows sidst stoppede, og er lukket nu. De filer, du tilføjede eller ændrede, ligger i { $where }.
folders-cleaned-several = { $count } mapper var stadig åbne, da BeeZip eller Windows sidst stoppede, og er lukket nu. De filer, du tilføjede eller ændrede, ligger i { $where }.
folders-cleaned-one = En mappe var stadig åben, da BeeZip eller Windows sidst stoppede, og er lukket nu. De filer, du tilføjede eller ændrede, ligger i { $where }.
folders-kept-title = Beholdt de filer, du tilføjede eller ændrede

job-extracting = Udpakning af { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Udpakning af { $what } fra { $name }
job-extracting-items-from = { $count ->
    [one] Udpakning af { $count } element fra { $name }
   *[other] Udpakning af { $count } elementer fra { $name }
}
job-measuring = Måling af { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Træk ud af arkivet
drag-changed-since-signed = Det blev ændret, efter at det blev signeret, så filerne trækkes ikke ud: udpak dem herfra, hvis du stadig vil have dem.
drag-too-big = Det er { $size }, mere end de { $cap }, man kan trække ud: Stifinder ville holde op med at svare, indtil det hele var udpakket. Udpak det herfra i stedet.

## Unlocking an encrypted archive.

unlock-kept = BeeZip holder dette arkiv låst op, indtil du lukker dets fane, og gemmer aldrig det, du skriver.

job-opening = Åbning af { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Opdatering af { $what } i { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip-signeringsnøgle (ML-DSA-65 og Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = en algoritme, BeeZip ikke kender
# Whom a signature is from, inside the lines below.
signer-you = { $name } (dig)
signer-expired = { $name }, hvis certifikat er udløbet
signer-revoked = { $name }, hvis certifikat er tilbagekaldt
signer-unknown = en ukendt underskriver
signer-own-key = { $name } (din signeringsnøgle)
signer-certificate = { $subject } (certifikat)
signatures-changed = Ændret, efter at det blev signeret
signatures-unchecked = { $count ->
    [one] Signeret, men signaturen kunne ikke kontrolleres
   *[other] Signeret, men signaturerne kunne ikke kontrolleres
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Signeret af { $signers }
signatures-signed-by-unchecked = Signeret af { $signers }; yderligere { $count } kunne ikke kontrolleres
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Arkivets signatur fjernes også. BeeZip tilbyder derefter at signere det igen med din nøgle { $keys }.
   *[other] Arkivets { $count } signaturer fjernes også. BeeZip tilbyder derefter at signere det igen med din nøgle { $keys }.
}
signatures-dropped = { $count ->
    [one] Arkivets signatur fjernes også: kun dets underskriver kan signere det igen.
   *[other] Arkivets { $count } signaturer fjernes også: kun dets underskrivere kan signere det igen.
}

keys-reading = Læsning af dine nøgler
certificates-reading = Læsning af dine certifikater
certificate-expired-warning = certifikatet er udløbet, hvilket ikke forhindrer det i at åbne arkivet
certificate-untrusted-warning = systemet har ikke tillid til certifikatet, hvilket ikke forhindrer det i at åbne arkivet

## Changing an archive.

edit-earlier-version = En tidligere version er skrivebeskyttet.
edit-reading = Læser arkivet…
delete-question-one = Vil du slette { $name } fra { $archive }?
delete-question = { $count ->
    [one] Vil du slette { $count } element fra { $archive }?
   *[other] Vil du slette { $count } elementer fra { $archive }?
}
rename-empty = Et navn må ikke være tomt.
rename-separator = Et navn må ikke indeholde / eller \.
rename-dots = Et navn må ikke være { $name }.

## The Open dialog's file types.

filter-archives = Arkiver
filter-all-files = Alle filer

## The main window.

app-not-archive = { $name } er ikke et arkiv
app-not-archive-pack = BeeZip kan pakke det i et nyt arkiv: slip det på vinduet.
app-open-title = Åbn arkiv
app-opening = Åbner
app-update-title = Opdater fra en mappe
app-recovery-data-title = Tilføj genoprettelsesdata
app-recovery-data-not-now = Der kan ikke føjes genoprettelsesdata til { $name } lige nu.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Kun .bhive-arkiver har genoprettelsesdata; { $name } er af typen { $format }.
app-still-reading = { $name } læses stadig.
app-protection-title = Hvem kan åbne dette
app-protection-earlier = { $name } er en tidligere version: skift, hvem der kan åbne arkivet, under arkivets egen fane.
app-protection-not-encrypted = { $name } er ikke et krypteret .bhive-arkiv: det har ingen adgange at ændre.
app-sign-title = Signer
app-sign-not-now = { $name } kan ikke signeres lige nu.
app-sign-only-bhive = Kun .bhive-arkiver kan signeres; { $name } er af typen { $format }.
app-drop-cant-edit = { $name } kan ikke redigeres: slip for at pakke filerne i et nyt arkiv
app-drop-add = Slip for at føje til { $name }
app-drop-open = Slip et arkiv for at åbne det, eller slip filer for at pakke dem

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Delete

## The command palette's actions. { $name } is the open archive's name.

palette-open = Åbn arkiv…
palette-open-as-folder = Åbn et arkiv som mappe…
palette-new = Nyt arkiv…
palette-extract = Udpak { $name }…
palette-test = Test { $name }
palette-open-folder = Åbn { $name } som mappe
palette-add-files = Føj filer til { $name }…
palette-add-folder = Føj en mappe til { $name }…
palette-update = Opdater { $name } fra en mappe…
palette-rename = Omdøb i { $name }
palette-delete = Slet det markerede fra { $name }
palette-convert = Konverter { $name }…
palette-info = Oplysninger om { $name }
palette-encoding = Navnekodning for { $name }…
palette-protection = Hvem kan åbne { $name }…
palette-sign = Signer { $name }…
palette-recovery-data = Føj genoprettelsesdata til { $name }…
palette-repair = Reparer { $name }…
palette-close = Luk { $name }
palette-bench = Kør benchmark af codecs…
palette-settings = Indstillinger…
palette-about = Om BeeZip

job-testing = Test af { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Føj filer til { $name }
browser-pick-folder-title = Føj en mappe til { $name }
browser-test-damaged = { $name } er beskadiget
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Alle elementer kan stadig læses.
browser-test-ok = { $name } er OK
browser-test-checked = { $count ->
    [one] { $count } element, { $size } kontrolleret.
   *[other] { $count } elementer, { $size } kontrolleret.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Sti
browser-up = Én mappe op
browser-up-title = Én mappe op (Backspace)
browser-listing-cancelled = Visningen af indholdet blev annulleret.
browser-couldnt-open = Kunne ikke åbne { $name }
browser-list-again = Vis indholdet igen
browser-open-left = Åbn det, der er tilbage
browser-open-left-hint = Slutningen af dette arkiv mangler. BeeZip kan stadig vise og udpakke filerne i det, der er her.
browser-opening = Åbner { $name }…
browser-extract-title = Udpak (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Udpak { $count } element
   *[other] Udpak { $count } elementer
}
browser-extract-all = Udpak alle
browser-test-title = Test arkivets integritet
browser-test = Test
browser-open-folder = Åbn som mappe
browser-open-folder-title = Åbn som mappe: Stifinder viser arkivets filer, og alle programmer kan åbne dem
browser-info = Arkivoplysninger
browser-add-files = Tilføj filer…
browser-add-folder = Tilføj mappe…
browser-update = Opdater fra mappe…
browser-rename = Omdøb
browser-rename-title = Omdøb (F2)
browser-delete = Slet
browser-delete-title = Slet (Delete)
browser-convert = Konverter…
browser-convert-title = Konverter til et andet format…
browser-sign = Signer…
browser-sign-title = Signer, eller fjern signaturer…
browser-resize-tree = Tilpas størrelsen på mappetræet
browser-resize-preview = Tilpas størrelsen på eksemplet
browser-items = { $count ->
    [one] { $count } element
   *[other] { $count } elementer
}
browser-selected = Markeret: { $count }
browser-version-of = Version { $version } af { $versions }, skrivebeskyttet
browser-version = Version { $version }, skrivebeskyttet
browser-cut-short = Den seneste redigering blev afbrudt
browser-missing-volumes = Ikke alle dele er her
browser-short-volumes = Ikke alle dele er hele
browser-incomplete = Ufuldstændigt arkiv: viser det, der er tilbage
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Kan ikke redigeres: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } pakket til { $packed }{ $encrypted ->
    [yes] , krypteret
   *[no] { "" }
}{ $solid ->
    [yes] , solid
   *[no] { "" }
}

job-listing = Visning af indholdet i { $name }
job-compacting = Kompaktering af { $name }
job-repairing = Reparation af { $name }
job-reading-versions = Læsning af versionerne af { $name }

## An archive's info.

info-reading = Læser…
info-format = Format
info-version = Version
# After the version: "3 of 5, read-only".
info-read-only = , skrivebeskyttet
info-levels = Niveauer
info-entries = Elementer
info-entries-value = { $entries }: { $files ->
    [one] { $files } fil
   *[other] { $files } filer
}, { $dirs ->
    [one] { $dirs } mappe
   *[other] { $dirs } mapper
}, { $links ->
    [one] { $links } link
   *[other] { $links } links
}
info-size = Størrelse
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } pakket til { $packed } ({ $ratio })
info-methods = Metoder
info-encryption = Kryptering
# { $names } is yes when the names are encrypted too.
info-encryption-none = Ingen
info-encryption-some = Nogle elementer{ $names ->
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
   *[no] Nej
} ({ $count ->
    [one] { $count } blok
   *[other] { $count } blokke
})
info-yes = Ja
info-no = Nej
info-sfx = Selvudpakkende
info-volumes = Dele
info-missing-volumes = Manglende dele
info-missing-volumes-hint = Filer med blot nogle af deres bytes i dem kan ikke udpakkes. Resten kan.
info-short-volumes = Afkortede dele
info-short-volumes-hint = Filer med blot nogle af deres bytes efter slutningen af disse kan ikke udpakkes. Resten kan.
info-locked = Låst
info-locked-value = Ja, mod ændringer
info-recovery-record = Genoprettelsesoplysninger
info-comment = Kommentar
info-note = Bemærkning

## A .bhive's versions, in its info.

versions-of = { $version } af { $versions }
versions-repair-question = Vil du reparere { $name }?
versions-repair-body = En redigering af det blev afbrudt. BeeZip ruller det tilbage til version { $version }, den seneste fuldstændige, sådan som det var før den redigering. Det, redigeringen skrev, går tabt.
versions-repair-body-size = En redigering af det blev afbrudt. BeeZip ruller det tilbage til version { $version }, den seneste fuldstændige, sådan som det var før den redigering. Det, redigeringen skrev ({ $size }), går tabt.
versions-repair = Reparer
versions-repair-button = Reparer…
versions-cut-short = En redigering af { $name } blev afbrudt.
versions-cut-short-shown = BeeZip viser version { $version }, den seneste fuldstændige. De { $size }, som redigeringen efterlod efter den, kan skæres fra.
versions-cut-short-shown-earlier = BeeZip viser version { $version }, den seneste fuldstændige. De { $size }, som redigeringen efterlod efter den, kan skæres fra. Åbn arkivets egen fane for at reparere det.
versions-title = Versioner
versions-description = Hver redigering føjes til filen og bevarer versionen før den, som kan åbnes skrivebeskyttet, indtil arkivet kompakteres.
versions-written = Skrevet
versions-signed = Signeret
versions-open = Åbn
versions-current = (aktuel)
versions-not-recorded = Ikke registreret
versions-shown-here = Vises her
versions-open-current = Åbn den aktuelle version
versions-open-version = Åbn version { $version }
versions-open-version-title = Åbn version { $version } skrivebeskyttet i en fane
versions-earlier-use = Tidligere versioner bruger
versions-compact = Kompakter…
compact-title = Vil du kompaktere { $name }?
compact-description = BeeZip skriver det igen uden det, som kun dets tidligere versioner bruger. De versioner, det ikke beholder, kan ikke åbnes bagefter.
compact-description-size = BeeZip skriver det igen uden det, som kun dets tidligere versioner bruger ({ $size }, hvis det ikke beholder nogen). De versioner, det ikke beholder, kan ikke åbnes bagefter.
compact = Kompakter
compact-keep = Tidligere versioner, der skal beholdes
compact-keep-none = Kun den aktuelle version bevares.
compact-keep-some = { $count ->
    [one] Den aktuelle version bevares sammen med den forrige.
   *[other] Den aktuelle version bevares sammen med de { $count } forrige.
}
compact-recovery-own = Behold arkivets egne: { $amount }
compact-recovery-none = Ingen, som nu
compact-recovery-off = Fra: udelad dem
compact-recovery-off-hint = Det kompakterede arkiv har ingen.
compact-recovery-own-hint = Én blok for hele det kompakterede arkiv, med arkivets egen mængde.

## The tab strip.

tabs-label = Åbne arkiver
tabs-open = Åbn
tabs-open-title = Åbn et arkiv (Ctrl+O)
tabs-new = Nyt arkiv
tabs-new-title = Nyt arkiv (Ctrl+N)
tabs-commands = Kommandoer
tabs-commands-title = Alle kommandoer (Ctrl+K)

## The entry list's columns.

column-name = Navn
column-size = Størrelse
column-packed = Pakket
column-modified = Ændret
column-method = Metode
column-crc = CRC
column-encrypted = Krypteret
column-name-sort = Sortér efter navn
column-size-sort = Sortér efter størrelse
column-packed-sort = Sortér efter pakket størrelse
column-modified-sort = Sortér efter ændringsdato
column-method-sort = Sortér efter metode
column-crc-sort = Sortér efter CRC
column-encrypted-sort = Sortér efter kryptering
# { $share } is a percentage: "36%".
entries-packed-share = { $share } af størrelsen
entries-loading = Indlæser

## The folder tree.

tree-label = Mapper
tree-open = Udvid { $name }
tree-close = Skjul { $name }
tree-failed = Kunne ikke vise indholdet af denne mappe.

job-planning = Planlægning af { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Som i indstillingerne: { $value }

## The extract dialog.

extract-title = Udpak { $name }
extract = Udpak
extract-to-title = Udpak til
extract-show-plan = Vis plan
extract-changed-since-signed = { $name } blev ændret, efter at det blev signeret: det, du udpakker, er måske ikke det, underskriveren lavede.
extract-anyway = Udpak alligevel
extract-destination = Destination
extract-smart = Til en mappe opkaldt efter arkivet, hvis det indeholder mere end ét element
extract-all-entries = Alle elementer
extract-selected-none = Markerede elementer (ingen markeret)
extract-selected = Markerede elementer ({ $count })
extract-existing = Eksisterende filer
extract-overwrite-ask = Spørg hver gang
extract-overwrite-always = Erstat
extract-overwrite-newer = Erstat, hvis arkivets kopi er nyere
extract-overwrite-rename = Behold begge (omdøb den nye)
extract-overwrite-never = Spring over
extract-password-hint = Kun til krypterede elementer.
extract-strip = Fjern mapper
extract-strip-hint = Fjern så mange af de forreste mapper fra hver sti.
extract-links = Opret symbolske links, der bliver inden for destinationen
extract-plan-empty = Intet ville blive udpakket.
extract-plan = { $count ->
    [one] { $count } element ville blive skrevet:
   *[other] { $count } elementer ville blive skrevet:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (sprunget over: { $why })

job-converting = Konvertering af { $name } til { $output }
job-creating = Oprettelse af { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Ingen
level-name-fast = Hurtig
level-name-balanced = Balanceret
level-name-high = Høj
level-name-max = Maks.
level-note-none = Ingen komprimering
level-note-fast = zstd 3: den hurtigste
level-note-balanced = zstd 6: hurtig og lille
level-note-high = LZMA2: mindre, meget langsommere
level-note-max = LZMA2: den mindste, den langsomste
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } er hurtigst, { $max } mindst
# { $value } is a level, or a level's name.
create-default = Standard: { $value }.
create-default-configured = Standard: { $value }, fra indstillingerne.
create-recovery-hint = Gør det muligt for Reparer at genopbygge beskadigede dele af arkivet byte for byte.
create-recovery-hint-off = Gør det muligt for Reparer at genopbygge beskadigede dele af arkivet byte for byte. Standard: fra.
create-recovery-hint-configured = Gør det muligt for Reparer at genopbygge beskadigede dele af arkivet byte for byte. Standard: { $amount }, fra indstillingerne.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (version { $version })
convert-keep-ways = Behold, hvem der kan åbne det
convert-keep-ways-count = { $count ->
    [one] Behold, hvem der kan åbne det: dets { $count } adgang
   *[other] Behold, hvem der kan åbne det: dets { $count } adgange
}
create-no-inputs = Tilføj filer eller mapper, der skal pakkes.
create-no-output = Vælg, hvor det skal gemmes.
convert-drops-encryption-password = { $name } er krypteret: giv det nye arkiv en adgangskode, eller skriv dets elementer uden en.
convert-drops-encryption-way = { $name } er krypteret: giv det nye arkiv en adgang, eller skriv dets elementer uden en.
convert-drops-encryption-format = { $name } er krypteret, og { $format } kan ikke krypteres: skriv dets elementer uden adgangskode, eller vælg et andet format.
create-weaker-zip = Zips kryptering lader navne, størrelser og datoer være læsbare, og dens adgangskoder er hurtige at gætte. Et .bhive-arkiv skjuler alt og gør hvert gæt langsomt.
create-weaker-7z = 7z's kryptering opdager ikke ændrede bytes, og dens adgangskoder er hurtigere at gætte. Et .bhive-arkiv skjuler alt og gør hvert gæt langsomt.
create-use-bhive = Brug .bhive
inputs-add-files-title = Tilføj filer
inputs-add-folders-title = Tilføj mapper
inputs-label = Filer og mapper
inputs-list = Det, der skal pakkes
inputs-empty = Tilføj filer eller mapper, eller slip dem her.
inputs-remove = Fjern { $name }
convert-title = Konverter { $name }
convert = Konverter
create = Opret
create-instead = Filerne lægges i stedet i et nyt arkiv.
convert-source = Kilde
create-save-as = Gem som
create-level = Niveau
create-solid = Komprimer filerne samlet: mindre, men langsommere at læse en enkelt fil
create-threads-hint = Tom bruger konfigurationens indstilling; 0 er én pr. kerne.
create-password-hint = Lad feltet være tomt, hvis du ikke vil kryptere.
create-zipcrypto = ZipCrypto (svag, til gamle værktøjer)
create-encrypt-names = Krypter også filnavnene
convert-who-can-open = Hvem kan åbne det
convert-keeps-ways-hint = Det nye arkiv åbnes på samme måde som { $name }. ”Hvem kan åbne dette” ændrer det bagefter.
convert-new-ways = Nye adgange, valgt nedenfor
convert-decrypt = Skriv de krypterede elementer fra { $name } uden adgangskode
convert-or-password = Eller giv det nye arkiv en adgangskode ovenfor.
convert-or-way = Eller giv det nye arkiv en adgang ovenfor.
convert-cant-encrypt = { $format } kan ikke krypteres.
create-volumes = Opdel i dele
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = En størrelse som 100m, 4g eller 700MB. Tom giver én fil.
create-volumes-none = Ingen
create-exclude = Udelad
create-exclude-hint = Ét mønster pr. linje, f.eks. *.tmp eller node_modules.

job-adding-to = Tilføjelse til { $name }
job-checking = Kontrol af { $name }
job-updating = Opdatering af { $name }

## Adding files to an archive.

edit-overwrite-ask = Spørg hver gang
edit-overwrite-always = Erstat arkivets element
edit-overwrite-newer = Erstat det, hvis filen er nyere
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Behold begge, og tilføj den nye som ”navn (1)”
edit-overwrite-never = Spring filen over
add-no-inputs = Tilføj filer eller mapper, der skal lægges i det.
add-password-names = Skriv arkivets adgangskode: dets navne er krypteret.
add-password-new = Skriv en adgangskode til de nye filer, eller lad være med at kryptere dem.
add-names-encrypted-hint = Arkivets navne er krypteret, så nye filer får dets adgangskode.
add-unencrypted-hint = De nye filer lægges ukrypteret ved siden af de krypterede.
add-encrypt = Krypter de nye filer
add-title = Føj til { $name }
add = Tilføj
add-into = I mappen
add-into-hint = En mappe i arkivet; tom for øverste niveau. Den oprettes, hvis den ikke findes.
add-into-top = Arkivets øverste niveau
add-already-there = Findes allerede
add-already-there-hint = Når arkivet har et element med en fils sti.
add-method-hint = Til de nye filer.
add-level-whole = Hele arkivet komprimeres igen på dette niveau.
add-level-own = Arkivets eget niveau, { $level }.
add-protection = Beskyttelse
add-protection-hint = De nye filer krypteres ligesom resten, og de samme adgange åbner dem. Brug ”Hvem kan åbne dette” for at ændre, hvem der kan åbne det.
add-drops-signatures = { $count ->
    [one] Tilføjelsen ændrer indholdet, så arkivets signatur fjernes. Signer det igen her.
   *[other] Tilføjelsen ændrer indholdet, så arkivets { $count } signaturer fjernes. Signer det igen her.
}
add-sign-hint = Signer arkivet, når filerne er tilføjet.

## Updating an archive from a folder.

update-title = Opdater { $name } fra en mappe
update-no-folder = Vælg den mappe, det skal opdateres fra.
update-nothing = Intet at opdatere: arkivet svarer til mappen.
update-new = Ny
update-changed = Ændret
update-unchanged = Uændret
update-gone = Fjernet
update-description = Nye filer tilføjes, og ændrede filer erstattes. Resten af arkivet røres ikke.
update = Opdater
update-folder = Mappe
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Mappens filer ligger i arkivet under { $path }/, sådan som Tilføj mappe gemmer dem.
update-folder-placeholder = Mappen på disken
update-into-hint = Den mappe i arkivet, den blev tilføjet til; tom for øverste niveau.
update-changes = Ændringer
update-remove = Fjern filer, der ikke længere findes
update-content = Sammenlign indhold (langsommere)
update-content-hint = En fil, hvis bytes er forskellige, er ændret.
update-time-hint = En fil, hvis størrelse eller ændringstidspunkt er forskelligt, er ændret.
update-protection-hint = De nye filer krypteres ligesom resten, og de samme adgange åbner dem.
update-drops-signatures = { $count ->
    [one] Opdateringen ændrer indholdet, så arkivets signatur fjernes. Signer det igen her.
   *[other] Opdateringen ændrer indholdet, så arkivets { $count } signaturer fjernes. Signer det igen her.
}
update-sign-hint = Signer arkivet, når det er opdateret.
update-plan = Det, der ville blive ændret
update-checking = Kontrollerer { $name }…
update-more = { $count ->
    [one] { $count } ændring mere
   *[other] { $count } ændringer mere
}

job-deleting-from = Sletning fra { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Omdøbning af { $what } i { $name }

sign-again-deleting = Sletningen fjernede arkivets signaturer. Vil du signere det igen?
sign-again-renaming = Omdøbningen fjernede arkivets signaturer. Vil du signere det igen?
delete-cant-undo = Dette kan ikke fortrydes.
rename-question = Vil du omdøbe { $from } til { $to }?
rename-new-name = Nyt navn til { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } blev ændret
changed-question = Vil du opdatere filen i { $name }?

## A program opened from an archive.

run-title = Vil du køre { $name } fra { $archive }?
run-description = Programmer fra arkiver kan skade din computer. Windows kontrollerer det først, ligesom ved en download.
run = Kør

folders-list = Åbne mapper
folders-heading = Åbnet som mapper
folders-copy-of = En kopi af { $archive }
folders-open-name = Åbn { $name }
folders-open-in-explorer = Åbn { $path } i Stifinder
folders-open = Åbn
folders-close-name = Luk { $name }
folders-close-hint = Luk: mappen forsvinder
folders-closing-busy = Lukker…
folders-offer-title = Åbn { $name } som mappe
folders-offer-description = Windows kan vise arkiver som mapper med Windows Projected File System, en valgfri funktion. Vil du slå det til? (Windows beder om tilladelse.)
folders-extract-instead = Udpak i stedet
folders-turn-on = Slå til
folders-offer-note = ”Udpak i stedet” lægger en kopi af arkivet i mappen: kopien optager diskplads, og Luk fjerner den.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows skal genstartes først
folders-no-projfs-restart = Windows Projected File System er slået til og viser arkiver som mapper, når Windows er genstartet. BeeZip kan i stedet udpakke en kopi af { $name } til mappen.
folders-no-projfs-declined-title = Windows Projected File System blev ikke slået til
folders-no-projfs-declined = Windows fik ikke tilladelse til at slå det til. BeeZip kan i stedet udpakke en kopi af { $name } til mappen.
folders-no-projfs-unsupported-title = Denne version af Windows kan ikke vise arkiver som mapper
folders-no-projfs-unsupported = Windows Projected File System er ikke tilgængeligt her. BeeZip kan i stedet udpakke en kopi af { $name } til mappen.
folders-no-projfs-failed-title = Windows Projected File System kunne ikke bruges
folders-no-projfs-failed = BeeZip kan i stedet udpakke en kopi af { $name } til mappen.
folders-copy-note = Kopien optager diskplads, og Luk fjerner den.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arkivet
folders-move-title = Flyt filerne fra { $name } til
folders-close-question = Vil du lukke { $name }?
folders-keep = Behold
folders-put = Læg i arkivet
folders-move = Flyt…
folders-your-files = Dine filer
folders-more = og { $count } mere
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] ”Behold” lægger den i ”{ $folder }” ved siden af mappen. ”Flyt…” lægger den i en mappe, du vælger.
   *[other] ”Behold” lægger dem i ”{ $folder }” ved siden af mappen. ”Flyt…” lægger dem i en mappe, du vælger.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] ”Læg i arkivet” lægger den i { $archive } og fjerner det, der er slettet fra mappen, fra arkivet.
       *[other] ”Læg i arkivet” lægger dem i { $archive } og fjerner det, der er slettet fra mappen, fra arkivet.
    }
   *[no] { $count ->
        [one] ”Læg i arkivet” lægger den i { $archive }.
       *[other] ”Læg i arkivet” lægger dem i { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Lad feltet være tomt, hvis du ikke vil bruge en adgangskode.
password-hide = Skjul adgangskode
password-show = Vis adgangskode
password-suggest = Foreslå en
password-suggest-hint = Seks tilfældige ord: ca. 77 bit
password-cost = Beskyttelse mod gæt
password-cost-standard = Standard: åbnes på ca. 0,3 s, kræver 1 GB hukommelse
password-cost-strong = Stærk: åbnes på ca. 1 s, kræver 2 GB hukommelse
filter-certificates = Certifikater
filter-certificates-with-keys = Certifikater med nøgler
recipients-pick-title = Krypter til certifikater
recipients-label = Personer og nøgler
recipients-hint = Krypter til en persons offentlige nøgle eller certifikat: personen åbner det med sin private nøgle.
recipients-chips = Krypteret til
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… eller age1pq1… eller navnet på en kontakt
recipients-input = Offentlig nøgle eller kontakt
recipients-add-contact = Tilføj en kontakt
recipients-add-contact-option = Tilføj en kontakt…
recipients-add-certificate = Tilføj et certifikat
recipients-add-certificate-option = Tilføj et certifikat…
certificate-file = Certifikatfil…
protection-recovery-key = Opret en genoprettelsesnøgle: 48 cifre, der åbner det, når alt andet svigter, og som vises én gang
protection-this-pc = Lad denne pc åbne det med en nøgle i pc'ens TPM, som aldrig forlader den
protection-pin = PIN-kode til Denne pc
protection-pin-placeholder = En PIN-kode (valgfri)
protection-pin-hint = TPM'en beskytter en PIN-kode mod gæt. Uden en kan alle, der er logget på denne pc som dig, åbne det.
protection-security-key = Lad en sikkerhedsnøgle åbne det: Windows beder om en berøring
protection-windows-hello = Lad Windows Hello åbne det: dit ansigt, et fingeraftryk eller PIN-koden, kun på denne pc
sign-with-pick-title = Signer med en certifikatfil
sign-with = Signer med
sign-with-hint = En signatur viser, hvem der har lavet det, og at intet i det er ændret siden.
sign-with-chips = Signeret med
sign-with-none = Ingen signeringsnøgler: opret en i Indstillinger
sign-with-dont = Signer ikke
sign-with-add = Tilføj en underskriver…

job-reading-who-can-open = Læsning af adgangene til { $name }
job-removing-way = Fjernelse af en adgang til { $name }
job-adding-ways = Tilføjelse af adgange til { $name }
job-new-key = Oprettelse af en ny nøgle til { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Opret en ny nøgle
new-key-description = Alle filer forsegles igen med en ny nøgle, og alle adgange genopbygges, så ingen, der har beholdt den gamle nøgle, kan åbne senere versioner.
new-key-recipients = Vil du genopbygge disse personers adgange? Arkivet oplyser, hvem de er, men alle, der havde dets nøgle, kunne have ændret det: kontrollér hver nøgle og hvert certifikat.
new-key-recipients-list = Modtagere
new-key-recipient-own = { $way }, din nøgle { $name }
new-key-recipient-contact = { $way }, din kontakt { $name }
new-key-certificate = Kun certifikatets emne kendes her, sådan som arkivet oplyser det: kontrollér med ejeren, før du genopbygger adgangen.
new-key-password-hint = { $count ->
    [one] Skriv adgangskoden igen, eller skriv en ny: den gamle kan ikke læses tilbage. Lad feltet være tomt for at fjerne adgangskoden.
   *[other] Skriv adgangskoden igen, eller skriv en ny: den gamle kan ikke læses tilbage. Arkivet har { $count } adgangskoder; den nye nøgle har én. Lad feltet være tomt for at fjerne adgangskoden.
}
new-key-recovery-key = Genoprettelsesnøglen erstattes af en ny, som vises én gang: den gamle holder op med at virke.
new-key-security-key = Hver sikkerhedsnøgle kræver en berøring.
new-key-windows-hello = Windows Hello beder om dit ansigt, et fingeraftryk eller PIN-koden.
new-key-this-pc = Denne pc beder muligvis om sin PIN-kode.
new-key-keep-portable = Behold mindst én adgang, der virker på en anden computer.
who-remove-question = Vil du fjerne { $way } fra { $name }?
who-remove-body = Den åbner ikke arkivet længere. Nogen, der har åbnet det før, kan have beholdt dets nøgle: en ny nøgle lukker dem ude af senere versioner.
remove = Fjern
who-title = Hvem kan åbne { $name }
who-new-key-hint = Forsegl alt med en ny nøgle
who-new-key = Ny nøgle…
who-add-to-archive = Føj til arkivet
who-add-way = Tilføj en adgang…
who-reading = Læser…
who-ways = Adgange
who-your-key = (din nøgle { $name })
who-contact = (kontakt { $name })
who-this-pc-only = Kun på denne pc.
who-post-quantum = Kvantesikker.
who-classic = Klassisk: en kvantecomputer kunne åbne det.
who-last-stays = Den sidste adgang, der virker på en anden computer, bevares
who-resists-quantum = Modstår kvantecomputere: alle adgange er kvantesikre.
who-doesnt-resist-quantum = Modstår ikke kvantecomputere: nogle adgange bruger klassiske nøgler.
who-removing-note = At fjerne en adgang er ikke det samme som at tage den tilbage: nogen, der har åbnet arkivet før, kan have beholdt dets nøgle. En ny nøgle lukker dem ude af senere versioner.
who-add-password = Tilføj en adgangskode
who-add-password-hint = Lad feltet være tomt for ikke at tilføje en adgangskode.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Brug en sikkerhedsnøgle eller Windows Hello
unlock-use-this-pc = Brug Denne pc eller dit certifikat
unlock-use-certificate = Brug dit certifikat
unlock-use-key = Brug din nøgle
unlock-use-password = Brug adgangskoden
unlock-use-recovery-key = Brug genoprettelsesnøglen
unlock-note-security-key = Windows beder om en berøring, en PIN-kode eller dit ansigt.
unlock-note-pin = Windows beder muligvis om en PIN-kode.
unlock-with-this-pc = Lås op med Denne pc
unlock-pin-warning = Windows blokerer TPM'en i nogle timer efter flere forkerte PIN-koder. Hvis du ikke er sikker, så åbn det på en anden måde.
unlock = Lås op
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arkivet er krypteret.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Det åbnede ikke arkivet: { $reason }
unlock-failed = Det åbnede ikke arkivet. Prøv igen, eller brug en anden adgang.
unlock-recovery-key-hint = 48 cifre i 8 grupper med 6.
unlock-here = På denne computer
unlock-elsewhere = Andre adgange
unlock-not-here = { $way }: ikke på denne computer
unlock-this-job = BeeZip bruger det, du skriver, kun til denne opgave og gemmer det aldrig.

job-signing = Signering af { $name }
job-removing-signatures = Fjernelse af signaturer fra { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip-genoprettelsesnøgle til { $name }
recovery-key-sheet-opens = Den åbner { $path }, når alle andre adgange svigter.
recovery-key-sheet-keep-away = Alle, der har den, kan åbne arkivet: opbevar den et sikkert sted, væk fra arkivet.
recovery-key-sheet-keep = Alle, der har den, kan åbne arkivet: opbevar den et sikkert sted.
recovery-key-copied = Kopieret. Indsæt den et sikkert sted, før du kopierer noget andet.
recovery-key-no-clipboard = Kunne ikke få adgang til udklipsholderen. Markér nøglen, og kopiér den.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } genoprettelsesnøgle.txt
recovery-key-saved = Gemt i { $path }. Opbevar filen et andet sted end ved siden af arkivet.
recovery-key-saving = Lagring af genoprettelsesnøglen
recovery-key-printed = Sendt til printeren. Opbevar siden et sikkert sted.
recovery-key-title = Din genoprettelsesnøgle
recovery-key-description = Den åbner { $name }, når alle andre adgange svigter. BeeZip viser den denne ene gang og gemmer den ikke.
recovery-key-copy = Kopiér
recovery-key-save = Gem…
recovery-key-print = Udskriv…
recovery-key-keep-hint = Alle, der har den, kan åbne arkivet. Opbevar den væk fra arkivet: på papir eller i en adgangskodeadministrator.
recovery-key-noted = Jeg har skrevet den ned

## Signing a .bhive.

sign-title = Signer { $name }
sign-description = En signatur viser, hvem der har lavet indholdet, og at intet er ændret siden. Hvis du ændrer, hvem der kan åbne det, bevares signaturerne; hvis du ændrer dets filer, fjernes de.
sign = Signer
sign-its-signatures = Arkivets signaturer
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Fjern signaturen fra { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Dine nøgler, der allerede har signeret det: { $names }.

job-adding-contact = Tilføjelse af { $name } til dine kontakter

## A .bhive's signatures.

signature-status-valid = Gyldig
signature-status-changed = Passer ikke: arkivet blev ændret, efter at det blev signeret
signature-status-unknown-algorithm = Kunne ikke kontrolleres: en algoritme, BeeZip ikke kender
signature-status-not-checked = Kunne ikke kontrolleres
contact-added = { $name } er en kontakt
contact-added-body = Personens signaturer viser personens navn fra nu af.
contact-adding = Tilføjelse af kontakten
contact-name = Kontaktens navn
contact-name-placeholder = Personens navn
contact-add = Føj til kontakter
signature-check-certificate = Systemet har ikke tillid til dette certifikat. Kontrollér dets fingeraftryk, { $fingerprint }, med underskriveren pr. telefon eller personligt, før du tilføjer personen.
signature-check-fingerprint = Kontrollér fingeraftrykket med underskriveren pr. telefon eller personligt, før du tilføjer personen.
signatures-title = Signaturer på { $name }
signature-signed-by = Signeret af
signature-certificate-for = Certifikat til
signature-as-certificate-says = { $subject }, ifølge certifikatet
signature-status = Status
signature-known = Kendt
signature-not-known = Nej: hverken din nøgle, en kontakts eller et certifikat, som systemet har tillid til
signature-fingerprint = Fingeraftryk
signature-certificate-fingerprint = Certifikatets fingeraftryk
signature-issued-by = Udstedt af
signature-algorithm = Algoritme
signature-algorithm-post-quantum = { $name }, kvantesikker
signature-signed-at = Signeret
signature-claimed = { $time }, ifølge underskriveren: ikke bevist
signature-note = Bemærkning
# { $note } comes from the engine, in English.
signature-cant-add = Den kan ikke føjes til dine kontakter: { $note }.
signature-untrusted = Systemet har ikke tillid til dette certifikat. Kontrollér fingeraftrykket med underskriveren, før du stoler på det, vedkommende har signeret.
signature = Signatur
signature-line-certificate-for = certifikat til { $subject }
signature-details = Detaljer…

job-adding-recovery-data = Tilføjelse af genoprettelsesdata til { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } ser beskadiget ud. Arkivets genoprettelsesdata kan måske udbedre det.
damage-looks-because = { $name } ser beskadiget ud: { $message }. Arkivets genoprettelsesdata kan måske udbedre det.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Det, genoprettelsesdataene ikke kan udbedre, går tabt: { $message }.
damage-reads-in-full = Alle elementer kan stadig læses fuldt ud.
damage-uncovered = { $name } er beskadiget et sted, som dets genoprettelsesdata ikke dækker.
damage-uncovered-because = { $name } er beskadiget et sted, som dets genoprettelsesdata ikke dækker: { $message }.
damage = Skade
repair-button = Reparer…
damage-has-recovery-data = Det har genoprettelsesdata, som måske kan udbedre det.
recovery-remove-question = Vil du fjerne genoprettelsesdataene fra { $name }?
recovery-remove-body = BeeZip skriver arkivet igen uden dem, ligesom ved kompaktering. Reparer kan derefter ikke udbedre skader på arkivet.
recovery-none = Ingen
recovery-add-button = Tilføj genoprettelsesdata…
recovery-remove-hint = Skriv arkivet igen uden dets genoprettelsesdata
recovery-remove-button = Fjern…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Genoprettelsesdataene { $mends }; { $before } → { $after }.
recovery-added = Tilføjede genoprettelsesdata til { $name }
recovery-add-title = Føj genoprettelsesdata til { $name }
recovery-add-description = Genoprettelsesdata gør det muligt for Reparer at genopbygge beskadigede dele af arkivet byte for byte. De tilføjes sidst i filen, så de kræver ingen adgangskode, bevarer signaturerne og tilføjer ingen version.
recovery-adding = Tilføjer…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Arkivet har genoprettelsesdata nu: { $line }. Det, du tilføjer, dækker hele arkivet; de eksisterende genoprettelsesdata bevares, indtil arkivet kompakteres.
recovery-amount = Mængde
recovery-amount-hint = En andel af arkivets størrelse. Mere udbedrer flere skader og gør filen tilsvarende større.

## Repairing a damaged .bhive.

repair-no-file = Vælg den fil, der skal skrives.
repair-same-file = Vælg en anden fil, eller vælg at udbedre arkivet på stedet.
repair-lost = { $count ->
    [one] { $count } del havde mere skade, end genoprettelsesdataene kan udbedre, og blev ikke ændret: filer med bytes dér kan ikke læses.
   *[other] { $count } dele havde mere skade, end genoprettelsesdataene kan udbedre, og blev ikke ændret: filer med bytes dér kan ikke læses.
}
repair-cut-short = En redigering af det var blevet afbrudt: det reparerede arkiv rulles tilbage til version { $version }, den seneste fuldstændige ({ $before } → { $after }).
repair-nothing-mended = Intet i { $name } kunne udbedres.
repair-nothing-needed = Intet i { $name } behøvede at blive udbedret.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Genopbyggede { $rebuilt } byte for byte.
repair-mended-where-it-is = { $name } er udbedret, hvor det ligger.
repair-title = Reparer { $name }
repair-showing = Viser det reparerede arkiv
repair-open-it = Åbn det
repair-mended-archive-label = Det reparerede arkiv:
repair-description = BeeZip kontrollerer arkivet mod dets genoprettelsesdata og genopbygger det, der er beskadiget, byte for byte.
repair-repairing = Reparerer…
repair = Reparer
repair-mended-archive = Repareret arkiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Ved siden af det som { $name }
repair-to-file = Til en anden fil
repair-the-mended-archive = Det reparerede arkiv
repair-in-place = Overskriv { $name } på stedet
repair-failing-disk = På en disk, der er ved at svigte, er en ny fil et andet sted mere sikker.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Annulleret. Filer, som opgaven var begyndt at skrive, blev fjernet.
job-cancelled = Annulleret.
# A line in a job's copied log.
job-log-warning = Advarsel: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Ville ændre { $count } element i { $name }
   *[other] Ville ændre { $count } elementer i { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] tilføjede { $count } fil
   *[other] tilføjede { $count } filer
}
edit-replaced = { $count ->
    [one] erstattede { $count } element
   *[other] erstattede { $count } elementer
}
edit-removed = { $count ->
    [one] fjernede { $count } element
   *[other] fjernede { $count } elementer
}
edit-renamed = { $count ->
    [one] omdøbte { $count } element
   *[other] omdøbte { $count } elementer
}
# The last part was added files.
edit-done-to = { $parts } til { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } i { $name }
# The last part was removed entries.
edit-done-from = { $parts } fra { $name }
edit-nothing = Intet blev ændret i { $name }
edit-unchanged = { $count ->
    [one] { $count } fil uændret
   *[other] { $count } filer uændret
}
edit-in-place = gemt på stedet
edit-copied = { $count ->
    [one] { $count } element kopieret, som det var
   *[other] { $count } elementer kopieret, som de var
}
edit-recompressed = { $count ->
    [one] { $count } element komprimeret igen
   *[other] { $count } elementer komprimeret igen
}
edit-skipped = { $count ->
    [one] { $count } fil sprunget over
   *[other] { $count } filer sprunget over
}
edit-unencrypted = { $count ->
    [one] { $count } ny fil ikke krypteret
   *[other] { $count } nye filer ikke krypteret
}
summary-volumes = { $count ->
    [one] { $count } del
   *[other] { $count } dele
}
summary-extract-would = { $count ->
    [one] Ville udpakke { $count } element til { $dest }
   *[other] Ville udpakke { $count } elementer til { $dest }
}
summary-skipped = { $count } sprunget over
summary-renamed = { $count } omdøbt
summary-extracted = { $count ->
    [one] Udpakkede { $count } fil, { $size }, til { $dest }
   *[other] Udpakkede { $count } filer, { $size }, til { $dest }
}
summary-create-would = { $count ->
    [one] Ville tilføje { $count } element
   *[other] Ville tilføje { $count } elementer
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Skrev { $what }: { $count } fil, { $before } pakket til { $after } ({ $ratio })
   *[other] Skrev { $what }: { $count } filer, { $before } pakket til { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } element er OK ({ $size } læst)
   *[other] Alle { $count } elementer er OK ({ $size } læst)
}
summary-versions = { $count ->
    [one] { $count } version
   *[other] { $count } versioner
}
summary-versions-cut-short = { $count ->
    [one] { $count } version; den seneste redigering blev afbrudt
   *[other] { $count } versioner; den seneste redigering blev afbrudt
}
summary-compacted = { $count ->
    [one] Kompakterede { $name } og beholdt { $count } version
   *[other] Kompakterede { $name } og beholdt { $count } versioner
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Tilføjede genoprettelsesdata til { $name }, som { $mends }
summary-convert-would = { $count ->
    [one] Ville skrive { $count } element
   *[other] Ville skrive { $count } elementer
}
summary-converted = { $count ->
    [one] Skrev { $what }: { $count } fil, { $before } til { $after }
   *[other] Skrev { $what }: { $count } filer, { $before } til { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } element, som formatet ikke kan rumme, blev udeladt
   *[other] { $text }; { $count } elementer, som formatet ikke kan rumme, blev udeladt
}
summary-opened = Åbnede { $path }
summary-wrote = Skrev { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } adgang, kvantesikker
       *[other] { $count } adgange, alle kvantesikre
    }
    [some] { $count ->
        [one] { $count } adgang, klassisk
       *[other] { $count } adgange, nogle af dem klassiske
    }
   *[none] { $count ->
        [one] { $count } adgang
       *[other] { $count } adgange
    }
}
summary-signatures = { $count ->
    [0] Ingen signaturer nu
    [one] { $count } signatur nu
   *[other] { $count } signaturer nu
}
summary-folders = { $count ->
    [one] { $count } mappe åben
   *[other] { $count } mapper åbne
}
summary-projfs-on = Windows Projected File System: slået til
summary-projfs-off = Windows Projected File System: slået fra
summary-projfs-restart_needed = Windows Projected File System: slået til, når Windows er genstartet
summary-projfs-unsupported = Windows Projected File System: ikke tilgængeligt her
summary-enabled-on = Slog Windows Projected File System til
summary-enabled-restart_needed = Slog Windows Projected File System til: det virker, når Windows er genstartet
summary-enabled-declined = Windows Projected File System blev ikke slået til: Windows fik ikke tilladelse
summary-key-made = Oprettede { $name } ({ $fingerprint })
summary-key-added = Tilføjede { $name } ({ $fingerprint })
summary-key-deleted = Slettede { $name }
summary-key-exported = Eksporterede nøglen
summary-keys = { $count ->
    [one] { $count } nøgle
   *[other] { $count } nøgler
}
summary-certificates = { $count ->
    [one] { $count } certifikat
   *[other] { $count } certifikater
}
job-no-clipboard = Kunne ikke få adgang til udklipsholderen
job-no-clipboard-body = Markér opgavens tekst, og kopiér den i stedet.
job-copy-hint = Kopiér opgavens titel, resultat og log
job-copied = Kopieret
job-progress-bytes = { $done } af { $total }
job-progress-entries = { $count ->
    [one] { $done } af { $count } element
   *[other] { $done } af { $count } elementer
}
job-progress-entries-done = { $count ->
    [one] { $count } element
   *[other] { $count } elementer
}
job-not-done = Ikke udført
job-hide-log = Skjul log
job-log = Log ({ $count })
job-show-report = Vis rapport
job-log-label = { $title }: log
job-log-more = { $count ->
    [one] { $count } linje mere: ”Kopiér” tager hele loggen.
   *[other] { $count } linjer mere: ”Kopiér” tager hele loggen.
}
jobs-none = Ingen opgaver
jobs-finished = { $count ->
    [one] { $count } færdig opgave
   *[other] { $count } færdige opgaver
}
jobs-running = { $count ->
    [one] { $count } opgave kører
   *[other] { $count } opgaver kører
}
jobs = Opgaver
jobs-resize = Tilpas størrelsen på opgavelisten
jobs-clear = Ryd færdige
jobs-hide = Skjul
jobs-show = Vis
jobs-list = Opgaveliste

## The report of an extraction that met unsafe entries.

report-title = Elementer, der ikke blev udpakket, som de var gemt
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Sprunget over ({ $count })
report-renamed = Omdøbt ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = blev til
report-empty = Rapporten er tom.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Intet blev skrevet. Det, der ikke kan udbedres, går tabt; en udpakning får stadig alle de filer ud, som skaden ikke rammer.
job-window-not-extracted = Ikke udpakket: det blev ændret, efter at det blev signeret.
job-window-changed-title = { $name } blev ændret, efter at det blev signeret
job-window-dont-extract = Udpak ikke
job-window-extract-anyway = Udpak alligevel
job-window-changed-warning = Det, du udpakker, er måske ikke det, underskriveren lavede.
job-window-already-there = { $name } findes allerede
job-window-skip = Spring over
job-window-keep-both = Behold begge
job-window-replace = Erstat
job-window-add-to-it = Føj til det
job-window-add-to-it-hint = ”Føj til det” føjer filerne til det og spørger om dem, det allerede har.
job-window-keep-both-hint = ”Behold begge” skriver { $name } ved siden af det.
# How long a job has left: "2 min left".
job-time-left = { $time } tilbage
job-window-open-folder = Åbn mappe
job-window-skipped = Sprunget over: arkivet blev ikke ændret.
job-window-done = Udført
job-window-cancelled = Annulleret
job-window-failed = { $title } mislykkedes
job-window-some-failed = Udført, men { $failed } af { $count } mislykkedes
# Which step runs: "2 of 3".
job-window-position = { $position } af { $count }
job-window-results = Resultater

## Password and overwrite prompts.

password-needed = Adgangskode påkrævet
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: ”{ $name }” er krypteret.
password-this-job = BeeZip bruger den kun til denne opgave og gemmer den aldrig.
overwrite-Replace = Erstat
overwrite-ReplaceAll = Erstat alle
overwrite-Skip = Spring over
overwrite-SkipAll = Spring alle over
overwrite-Rename = Behold begge
overwrite-already-in = { $name } findes allerede i { $archive }
overwrite-exists = Der findes allerede en fil med dette navn
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = ”Erstat” lægger den nye fil i stedet for den gamle; ”Behold begge” tilføjer den under et nyt navn, f.eks. ”navn (1).txt”.
overwrite-extracting-hint = ”Behold begge” udpakker den under et nyt navn, f.eks. ”navn (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = alle
bench-cell-all-threads = { $cell }, alle tråde
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } tråd
   *[other] { $cell }, { $count } tråde
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Vist hastighed
bench-compression-speed = Komprimeringshastighed
bench-decompression-speed = Dekomprimeringshastighed
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 tråd · ■ nogle tråde · ◆ alle tråde
bench-empty = Hver celle vises her, når den er færdig.
bench-axis-compression = Komprimeringshastighed, MB/s (logaritmisk skala)
bench-axis-decompression = Dekomprimeringshastighed, MB/s (logaritmisk skala)
bench-axis-size = Størrelse efter komprimering (mindre er højere)
bench-tip-size = { $percent } af størrelsen ({ $size })
bench-tip-compressing = Komprimering: { $speed }, { $memory } hukommelse
bench-tip-decompressing = Dekomprimering: { $speed }, { $memory } hukommelse
bench-results = Benchmarkresultater
bench-codec = Codec
bench-compressing = Komprimering
bench-decompressing = Dekomprimering
bench-memory-compressing = Hukommelse ved komprimering
bench-memory-decompressing = Hukommelse ved dekomprimering
bench-time = Tid
# { $error } comes from the engine, in English.
bench-cell-failed = Mislykkedes: { $error }
bench-grid-default = De almindelige codecs og niveauer (ca. 10 sekunder)
bench-grid-full = Alle codecs på alle niveauer (et par minutter)
bench-grid-threads = zstd og xz på 1, 4 og alle tråde (64 MB, ca. et minut)
bench = Benchmark
bench-pick-title = Benchmark med en fil
bench-description = Hvert codec komprimerer og dekomprimerer en prøve i hukommelsen. Intet skrives.
bench-sample = Prøve
bench-sample-own = BeeZips egen: 8 MB tekst, JSON, kode, binære tabeller og tilfældige bytes
bench-sample-file = En fil, læst som 16 udsnit fordelt over den
bench-file = Fil
bench-cells-label = Celler
bench-cancelled = { $cells ->
    [one] Annulleret efter { $cells } celle, { $secs } s.
   *[other] Annulleret efter { $cells } celler, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } celle på { $secs } s med { $cpus } logiske CPU'er.
   *[other] { $cells } celler på { $secs } s med { $cpus } logiske CPU'er.
}
bench-failed = { $count } mislykkedes.
bench-cell-of = Celle { $cell } af { $count }: { $current }
bench-preparing = Forbereder prøven…

## About BeeZip, and the update banner.

about-notices-failed = Meddelelserne kunne ikke indlæses. THIRD_PARTY_NOTICES.md ligger ved siden af BeeZip.exe.
about-loading = Indlæser…
about-checking = Søger…
about-up-to-date = BeeZip { $version } er den nyeste version.
about-available-download = BeeZip { $version } er tilgængelig: banneret under fanerne downloader den.
about-available-install = BeeZip { $version } er tilgængelig: banneret under fanerne installerer den.
about-store = Microsoft Store holder denne kopi af BeeZip opdateret.
about-check = Søg efter opdateringer
about-update-check = Søgning efter opdateringer
about-title = Om BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile }-build.
about-version-commit = BeeZip { $version }, { $platform }, { $profile }-build, commit { $commit }.
about-license = Licenseret under MIT eller Apache-2.0 efter dit valg.
about-formats = Formater
about-read = Læs
about-encrypt = Krypter
about-codecs = Codecs: { $codecs }. Alle formater kan opdeles i dele (”a.zip.001”…), og et opdelt arkiv kan åbnes fra en hvilken som helst af sine dele.
about-notices = Meddelelser fra tredjeparter
update-downloading-share = Downloader… { $share }
update-downloading = Downloader…
update-waiting = { $count ->
    [one] Venter på, at en opgave bliver færdig…
   *[other] Venter på, at { $count } opgaver bliver færdige…
}
update-installing = Installerer; BeeZip genstarter…
update-available = BeeZip { $version } er tilgængelig.
update-whats-new = Nyheder
update-download = Download
update-when-jobs-finish = Opdater, når opgaverne er færdige
update-and-restart = Opdater og genstart

## Copy as CLI.

cli-no-clipboard = Kunne ikke få adgang til udklipsholderen. Markér linjen ovenfor, og kopiér den.
cli-copy-hint = Kopiér den beezip-kommando, der gør det samme
cli-copy = Kopiér som CLI
cli-password-left-out = Adgangskoden er udeladt; kommandoen beder om den.

## The preview pane.

preview-too-big = Dette billede er over 16 MB, hvilket er for stort til et eksempel. Udpak det for at åbne det.
preview-cancelled = Eksemplet blev annulleret.
preview-first-64k = Viser de første 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Nogle bytes var ikke UTF-8 og vises som �.
preview-load-more = Indlæs mere
preview-sha256-no-clipboard = Markér SHA-256-værdien, og kopiér den i stedet.
preview-copy-sha256 = Kopiér SHA-256
preview-copy-sha256-hint = Kopiér filens SHA-256
preview-select = Markér en fil for at se et eksempel.
preview-solid = Dette arkiv er solidt: et eksempel på en fil afkoder alt, hvad der er gemt før filen i dens blok, hvilket kan tage et stykke tid.
preview-files = Vis eksempel på filer

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Kommandoer
palette-placeholder = Skriv en kommando eller handling…
palette-no-match = Ingen kommandoer passer.
# The list of what matches what was typed, for screen readers.
palette-matches = Forslag
form-no-arguments = Denne kommando tager ingen argumenter.
form-choose = Vælg…
form-default = Standard
form-one-per-line = Én pr. linje

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dobbeltklik for standardbredden)
splitter-hint-height = { $label } (dobbeltklik for standardhøjden)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Åbner arkiver, kvantesikker (age1pq1…)
key-kind-classic = Åbner arkiver, klassisk (age1…), til ældre age-værktøjer
key-kind-signing = Signerer arkiver (bzsig1…)
key-kind-short-post-quantum = Åbner arkiver, kvantesikker
key-kind-short-classic = Åbner arkiver, klassisk
key-kind-short-signing = Signerer arkiver
key-kind-short-certificate = Certifikat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, udstedt af { $issuer }
contact-certificate-self = { $who }, selvsigneret
contact-certificate-until = { $text }, gyldigt til { $day }
contact-certificate-expired = { $text }, udløb { $day }
keys-sealed-windows = Private nøgler opbevares forseglet af Windows for din konto og forlader aldrig denne pc, medmindre du sikkerhedskopierer dem.
keys-sealed-macos = Private nøgler opbevares i din login-nøglering og forlader aldrig denne Mac, medmindre du sikkerhedskopierer dem.
keys-sealed-other = Private nøgler opbevares i filer, som kun du kan læse, ligesom age og ssh opbevarer deres.
keys-no-clipboard-body = Klik på vinduet, og prøv igen.
keys-backup-title = Sikkerhedskopiér { $name }
keys-backup-description = Alle, der har denne, kan åbne det, nøglen åbner, eller signere som dig. Opbevar den offline et sikkert sted.
keys-private-copied = Den private nøgle er kopieret
keys-certificate-copied = Certifikatet for { $name } er kopieret
keys-public-copied = Den offentlige nøgle for { $name } er kopieret
keys-show-private-question = Vil du vise den private nøgle for { $name }?
keys-show-private-body = { $signing ->
    [yes] Alle, der har den, kan åbne det, den åbner, eller signere som dig.
   *[no] Alle, der har den, kan åbne det, den åbner.
}
keys-show-it = Vis den
keys-delete-own-signing = Du vil ikke kunne signere som denne nøgle igen.
keys-delete-own = Arkiver, som kun denne nøgle åbner, kan ikke længere åbnes.
keys-delete-contact = Arkiver, du opretter, vil ikke tilbyde den.
keys-delete-question = Vil du slette { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, tilføjet { $date }
# { $reason } comes from the system, in English.
keys-refused = Kender personens signaturer; arkiver kan ikke krypteres til den: { $reason }
keys-copy-certificate = Kopiér certifikatet for { $name }
keys-copy-public = Kopiér den offentlige nøgle for { $name }
keys-copy-certificate-hint = Kopiér certifikatet (PEM)
keys-copy-public-hint = Kopiér den offentlige nøgle for at dele den
keys-backup-hint = Vis den private nøgle til en sikkerhedskopi
keys-backup = Sikkerhedskopiér…
keys-delete-name = Slet { $name }
keys-ready = { $name } er klar
keys-ready-signing = Vælg den under ”Signer med”.
keys-ready-share = Del dens offentlige nøgle, så andre kan kryptere til dig.
keys-make = Opret en nøgle
keys-name-placeholder = Et navn, f.eks. Arbejde
keys-what-for = Hvad den skal bruges til
keys-make-button = Opret
keys-add = Tilføj en nøgle eller et certifikat
filter-keys-certificates = Nøgler og certifikater
keys-one-of-yours = { $name } er en af dine nøgler
keys-add-hint = En offentlig nøgle (age1…, age1pq1…, bzsig1…) eller en andens certifikat (.cer, .crt, .der, .pem) bliver en kontakt; en privat nøgle bliver din.
keys-whose = Hvem den tilhører
keys-paste-instead = Indsæt i stedet
keys-key = Nøgle
keys-paste-placeholder = Indsæt nøglen eller certifikatet her
keys-from-file = Fra en fil…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Kan bruges til kryptering og signering
certificate-can-encrypt = Kan bruges til kryptering
certificate-can-sign = Kan bruges til signering
certificate-cant = Kan ikke bruges
certificate-key-software = dets private nøgle er her
certificate-key-smart-card = dets private nøgle er på et chipkort
certificate-key-tpm = dets private nøgle er i TPM'en
certificate-key-file = dets private nøgle er i en fil
certificate-no-key = ingen privat nøgle her
certificate-untrusted = systemet har ikke tillid til det
certificate-expired = udløbet
certificates-list-failed = Kunne ikke vise certifikaterne: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Ingen certifikater i Personlige eller Andre personer kan bruges til kryptering eller signering.
certificates-none-macos = Ingen certifikater i din nøglering kan bruges til kryptering eller signering.
certificates-none-other = På Linux kommer certifikater fra filer: vælg et under Personer og nøgler.
certificates-title = Certifikater
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Udstedt af { $issuer }, { $algorithm }, gyldigt til { $date }
certificate-line-store = Udstedt af { $issuer }, { $algorithm }, gyldigt til { $date }, i { $store }
certificate-store-other-people = Andre personer
certificate-store-personal = Personlige
certificate-cant-encrypt = Kan ikke kryptere: { $reason }
keys-yours = Dine nøgler
# { $sealed } says where the private keys are kept.
keys-yours-description = Nøgler, som arkiver kan krypteres til, og nøgler, der signerer dem. { $sealed }
keys-list-failed = Kunne ikke vise dine nøgler: { $error }
keys-none = Ingen nøgler endnu.
keys-contacts = Kontakter
keys-contacts-description = Andre personers offentlige nøgler og certifikater efter navn, så du kan kryptere til dem og genkende deres signaturer.
keys-no-contacts = Ingen kontakter endnu.
certificates-description = De certifikater i systemet, der kan kryptere eller signere arkiver.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = stien går ud af mappen med ..
skip-reason-outside-dest = fører uden for destinationen
skip-reason-links-disabled = links er slået fra
skip-reason-link-outside = linket peger uden for destinationen
skip-reason-link-target-missing = linkets mål mangler
skip-reason-invalid-path = ugyldig sti
skip-reason-unsupported = understøttes ikke
skip-reason-unreadable = kan ikke læses
skip-reason-exists = findes allerede
skip-reason-not-newer = ikke nyere
skip-reason-blocked = blokeret
skip-reason-link-failed = linket kunne ikke oprettes
