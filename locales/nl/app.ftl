# BeeZip's app, in Dutch (nl).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (nl): the words this translation uses throughout.
# archive → archief (plural: archieven)
# entry → item (an entry in an archive)
# item (a file or folder, as Explorer counts them) → item
# file → bestand
# folder → map
# extract → uitpakken (as Explorer's "Alles uitpakken")
# compress → comprimeren (as Explorer's "Comprimeren naar")
# add → toevoegen
# open → openen
# test → testen
# convert → converteren
# repair → repareren
# mend → herstellen (damage: "schade herstellen"); mended → hersteld
# rebuild (damaged parts) → opnieuw opbouwen
# recovery data → herstelgegevens (plural noun)
# recovery key → herstelsleutel
# password → wachtwoord
# key → sleutel
# public key → openbare sleutel
# private key → persoonlijke sleutel
# signing key → ondertekeningssleutel
# contact → contactpersoon
# certificate → certificaat
# certificate's subject → onderwerp
# certificate's issuer → verleend door
# fingerprint → vingerafdruk
# signature / sign → handtekening / ondertekenen
# signer → ondertekenaar
# encrypt / encrypted → versleutelen / versleuteld; encrypt to (a key) → versleutelen voor
# unlock → ontgrendelen
# way in → ontgrendelmethode (plural: ontgrendelmethoden)
# post-quantum / classic → post-quantum / klassiek; quantum computer → quantumcomputer
# overwrite → overschrijven; replace → vervangen
# rename → naam wijzigen (renamed, in counts: hernoemd)
# skip → overslaan
# job → taak (plural: taken; job window → taakvenster)
# version → versie
# compact → compacteren
# cut short (an edit) → onderbroken
# cut back (to a version) → terugzetten
# in place → ter plaatse
# damaged / damage → beschadigd / schade; damaged place → beschadigde plaats
# settings → instellingen (BeeZip's and Windows' Settings → Instellingen)
# preview → voorbeeld
# preview pane → voorbeeldvenster
# right-click menu → snelmenu
# Explorer → Verkenner
# open as a folder → openen als map
# put in archive → in archief zetten
# mark of the web → downloadmarkering (Mark of the Web)
# volume (of a split archive) → volume; part → deel
# compression level → compressieniveau, niveau
# format → indeling
# packed → gecomprimeerd
# solid → solide
# link → koppeling (symbolic link → symbolische koppeling, hard link → vaste koppeling)
# This PC → Deze pc
# security key → beveiligingssleutel
# PIN → pincode
# destination → doel
# done → gereed
# sizes → B, kB, MB, GB, TB, PB, as Explorer shows them
# job titles → "<verb> van { $name }": "Uitpakken van foto's.zip"

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip kan het niet vinden.
error-UnsupportedFormat = BeeZip kan dit type bestand niet openen.
error-UnsupportedOperation = BeeZip kan dat niet doen met dit archief.
error-PasswordRequired = Er is een wachtwoord nodig.
error-WrongPassword = Het wachtwoord is onjuist.
error-Corrupt = Het archief is beschadigd.
error-OutsideSandbox = Dat valt buiten de mappen waarin BeeZip hier mag schrijven.
error-KeyRequired = Het is versleuteld en niets hier kan het openen.
error-SignatureRequired = Het is niet ondertekend door de ondertekenaar die vereist is.
error-Conflict = Er staat daar al iets.
error-LimitExceeded = Het overschrijdt een van de limieten van BeeZip.
error-Cancelled = Geannuleerd.
error-BackendUnavailable = Iets wat BeeZip hiervoor nodig heeft, is niet beschikbaar.
error-Io = Het lezen of schrijven van een bestand is mislukt.
error-Unsafe = Sommige items zijn weggelaten: het was niet veilig om ze uit te pakken.
error-InvalidArgs = BeeZip is gevraagd iets te doen wat het niet kan.
error-Internal = Er is iets misgegaan in BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } beschadigd item ({ $what })
   *[other] { $count } beschadigde items ({ $what })
}
error-already-exists = `{ $path }` bestaat al
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } onveilig item is overgeslagen
   *[other] { $count } onveilige items zijn overgeslagen
}; { $files ->
    [one] { $files } bestand uitgepakt naar { $dest }
   *[other] { $files } bestanden uitgepakt naar { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` is niet uitgepakt: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Het archief heeft herstelgegevens, die het misschien kunnen herstellen: { $command }
error-recovery-mends = { $error }. Het is beschadigd op { $places ->
    [one] { $places } plaats
   *[other] { $places } plaatsen
} ({ $size }), en de herstelgegevens kunnen het herstellen: { $command }
error-recovery-mends-itself = { $error }. Het is beschadigd op { $places ->
    [one] { $places } plaats
   *[other] { $places } plaatsen
} in de herstelgegevens zelf, en de herstelgegevens kunnen het herstellen: { $command }
error-recovery-too-much = { $error }. Het is beschadigd op { $places ->
    [one] { $places } plaats
   *[other] { $places } plaatsen
} ({ $size }), en dat is meer dan de herstelgegevens kunnen herstellen (tot { $most } plaatsen, of { $run } aaneengesloten), dus ze kunnen het niet herstellen
error-recovery-too-much-itself = { $error }. Het is beschadigd op { $places ->
    [one] { $places } plaats
   *[other] { $places } plaatsen
} in de herstelgegevens zelf, en dat is meer dan de herstelgegevens kunnen herstellen (tot { $most } plaatsen, of { $run } aaneengesloten), dus ze kunnen het niet herstellen
error-recovery-no-damage = { $error }. De herstelgegevens vinden geen schade in wat ze dekken, dus ze kunnen dit niet herstellen

## The welcome screen, shown with no archive open.

welcome-drop-here = Sleep bestanden hierheen
welcome-drop-to-open = Loslaten om te openen
welcome-intro = Sleep een archief hierheen om erin te bladeren, of bestanden en mappen om ze in een nieuw archief in te pakken. BeeZip leest zip, 7z, RAR, tar en gecomprimeerde bestanden, ook gesplitste archieven.
welcome-open = Archief openen…
welcome-open-as-folder = Openen als map…
welcome-open-as-folder-title = Een archief weergeven als een map die elk programma kan gebruiken
welcome-new = Nieuw archief…
welcome-settings = Instellingen
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Met Ctrl+K zie je alle opdrachten.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Archieven openen met BeeZip?
default-app-choose = BeeZip kiezen…
default-app-not-now = Niet nu
default-app-close = Sluiten
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = In Windows kies je BeeZip voor elk type dat je gebruikt, op de pagina van BeeZip in Instellingen.
default-app-windows-settings = In Windows kies je BeeZip voor elk type dat je gebruikt, in Instellingen → Apps → Standaard-apps.
default-app-other = BeeZip wordt de app voor zip, 7z, tar en de andere archieven die het leest.
default-app-macos = BeeZip wordt de app voor zip, 7z, tar en de andere archieven die het leest. macOS vraagt je misschien om dit te bevestigen.
default-app-choosing = BeeZip kiezen
default-app-another = Een andere app

opening-title = Archieven openen
opening-description = { $platform ->
    [windows] De app waarmee Verkenner elk type archief opent.
    [macos] De app waarmee Finder elk type archief opent.
   *[other] De app waarmee je bestandsbeheerder elk type archief opent.
}
opening-now = Nu
opening-checking = Controleren…
opening-check-failed = Kan niet controleren: { $error }
opening-unknown = Het systeem geeft niet aan welke app elk type opent.
opening-windows-asks = Windows vraagt het
opening-no-app = Geen app
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip uit de Microsoft Store
opening-copy-in = BeeZip in { $folder }
opening-another-copy = Een andere kopie van BeeZip
opening-no-types = Nog geen typen
opening-not-installed = Deze kopie van BeeZip is niet geïnstalleerd en laat bestandstypen dus ongemoeid.
opening-default-apps = Standaard-apps
opening-default-apps-title = De pagina van BeeZip in Instellingen van Windows, waar je het voor elk type kiest
opening-with-beezip = Archieven openen met BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Instellingen
settings-description = Wijzigingen worden meteen opgeslagen.
settings-created-later = (wordt gemaakt zodra je een instelling wijzigt)
settings-open-config = config.toml openen
settings-opening-config = config.toml openen
settings-show-in-folder = Weergeven in map
settings-showing-config = config.toml weergeven
settings-done = Gereed
settings-load-failed = Kan de instellingen niet lezen: { $error }
settings-config-broken = config.toml kan niet worden gebruikt, dus BeeZip gebruikt de standaardwaarden totdat het bestand is gecorrigeerd. Als je hier een instelling wijzigt, wordt het bestand gecorrigeerd, als het nog geldige TOML is.
settings-paths-none = Geen

settings-appearance = Weergave
settings-theme = Thema
settings-theme-hint = { $platform ->
    [macos] Systeem volgt de lichte of donkere modus van macOS.
    [linux] Systeem volgt de lichte of donkere modus van het systeem.
   *[windows] Systeem volgt de lichte of donkere modus van Windows.
}
theme-system = Systeem
theme-light = Licht
theme-dark = Donker

settings-language = Taal
settings-language-system = { $platform ->
    [macos] Zelfde als macOS ({ $name })
    [linux] Zelfde als het systeem ({ $name })
   *[windows] Zelfde als Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] De app, de taakvensters, het menu van Verkenner en het voorbeeldvenster. De opdrachtregel blijft in het Engels.
   *[other] De app. De opdrachtregel blijft in het Engels.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Vertaald door Claude (AI).
settings-language-correct = Een correctie voorstellen
settings-language-pseudo = Pseudotaal, om te testen

settings-extracting = Uitpakken
settings-extract-overwrite = Er staat al een bestand
overwrite-ask = Vragen
overwrite-always = Vervangen
overwrite-newer = Vervangen als de kopie in het archief nieuwer is
overwrite-rename = Beide behouden en de naam van het nieuwe wijzigen
overwrite-never = Het bestaande bestand behouden
settings-links = Koppelingen
settings-links-hint = Als dit uit staat, worden de symbolische en vaste koppelingen in een archief overgeslagen.
settings-links-check = De koppelingen in een archief maken
settings-motw = Downloadmarkering
settings-motw-hint = { $platform ->
    [macos] macOS controleert een app die is gemarkeerd als gedownload van internet, voordat die voor het eerst wordt geopend.
   *[other] Windows waarschuwt voordat bestanden worden geopend die zijn gemarkeerd als gedownload van internet.
}
settings-motw-all = { $platform ->
    [macos] Behouden op de uitgepakte bestanden, zoals Archiefhulpprogramma doet
   *[other] Behouden op de uitgepakte bestanden, zoals Verkenner doet
}
settings-motw-none = Weglaten
settings-names = Naamcodering
settings-names-hint = Voor namen die een archief als bytes opslaat: zips zonder de UTF-8-vlag, en tars. Elk tabblad kan zijn eigen codering kiezen.
settings-threads = Threads
settings-extract-threads-hint = Voor zips en xz. 0 is één per kern; 1 gebruikt er één.

settings-editing = Bewerken
settings-editing-description = Bestanden toevoegen aan een archief, via het dialoogvenster Toevoegen of beezip add.
settings-edit-overwrite = Er staat al een item

settings-creating = Maken
settings-create-threads-hint = 0 is één per kern.
settings-recovery = Herstelgegevens
settings-recovery-hint = Voor nieuwe .bhive-archieven, via Nieuw archief en de opdrachtregel: hiermee kan Repareren beschadigde delen byte voor byte opnieuw opbouwen.
settings-codec = Codec voor losse bestanden
settings-codec-hint = Wat beezip compress gebruikt als er geen codec is opgegeven.

settings-levels = Compressieniveaus
settings-levels-description = { $platform ->
    [windows] Het niveau waarop BeeZip comprimeert als je er zelf geen kiest, zoals vanuit het menu van Verkenner of de opdrachtregel. Nieuw archief en Bestanden toevoegen beginnen er ook mee. Lager is sneller; hoger maakt kleinere bestanden. Zolang je geen schuifregelaar verplaatst, houdt elke indeling zijn eigen standaardwaarde.
   *[other] Het niveau waarop BeeZip comprimeert als je er zelf geen kiest, zoals vanuit de opdrachtregel. Nieuw archief en Bestanden toevoegen beginnen er ook mee. Lager is sneller; hoger maakt kleinere bestanden. Zolang je geen schuifregelaar verplaatst, houdt elke indeling zijn eigen standaardwaarde.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Voor { $what }.
settings-levels-and = { $first }, en { $second }
settings-levels-files = bestanden van het type { $list }
settings-levels-streams = { $name }-streams
settings-levels-archives = archieven van het type { $list }
settings-levels-default-of = De standaardwaarde van { $name } is { $level }.
level-default = { $level } (standaard)
level-reset = { $name } terugzetten naar de standaardwaarde
level-reset-all-title = Terug naar de standaardwaarden
level-reset-title = Terug naar de standaardwaarde, { $level }

settings-limits = Limieten
settings-limits-description = Wat zipbommen en uit de hand lopende archieven tegenhoudt. Leeg zet een limiet terug naar de standaardwaarde.
settings-expansion = Expansie
settings-expansion-hint = Hoeveel een archief maximaal mag groeien: uitgepakte grootte gedeeld door gecomprimeerde grootte.
settings-entries = Items
settings-entries-hint = Het maximale aantal items in een archief.
settings-memory = Decodergeheugen
settings-memory-hint = In MiB, per decoder.
settings-total = Totale grootte
settings-total-hint = Het maximum dat één taak mag uitpakken, in bytes.
settings-unlimited = Onbeperkt

settings-job-windows = Taakvensters
settings-job-windows-description = Het menu van Verkenner opent er een voor elke klik: Hier uitpakken, Archief testen, Toevoegen aan…
settings-when-done = Als het klaar is
settings-close-when-done = Het venster sluiten als het is gelukt en er niets is overgeslagen of hernoemd

settings-store = Microsoft Store
settings-store-description = De Microsoft Store houdt deze kopie van BeeZip up-to-date.
settings-store-local-cache = Deze instellingen staan in de eigen map van het Store-pakket, die Windows verwijdert wanneer BeeZip wordt verwijderd.
settings-updates = Updates
settings-updates-description = BeeZip vraagt GitHub naar de nieuwste release. Een update wordt pas gedownload en geïnstalleerd als je erop klikt.
settings-look-for-updates = Naar updates zoeken
settings-updates-check = Wanneer BeeZip start, hooguit één keer per dag

settings-mcp = MCP-server
settings-mcp-description = Voor beezip mcp, dat AI-assistenten gebruiken. De vlaggen --root en --read-only gaan voor op deze instellingen.
settings-mcp-roots = Mag schrijven in
settings-mcp-roots-hint = Eén map per regel. Zonder mappen kunnen assistenten archieven lezen, maar niets schrijven.
settings-read-only = Alleen-lezen
settings-read-only-check = Alleen de opdrachten aanbieden die niets schrijven

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Menu in Verkenner
explorer-description = De items van BeeZip in het snelmenu van Verkenner, en het voorbeeldvenster ervan, voor je Windows-account.
explorer-menu = Menu
explorer-checking = Controleren…
explorer-only-windows = Het menu van Verkenner bestaat alleen in Windows.
explorer-check-failed = Kan het menu niet controleren: { $error }
explorer-installed-top = Geïnstalleerd: items op het hoogste niveau
explorer-installed-submenu = Geïnstalleerd: een submenu "BeeZip"
explorer-installed-modern-dev = Geïnstalleerd: het menu van Windows 11, als ontwikkelingspakket
explorer-installed-modern = Geïnstalleerd: het menu van Windows 11
explorer-from-store = Geleverd door het Microsoft Store-pakket
explorer-not-installed = Niet geïnstalleerd
explorer-other-store = BeeZip uit de Microsoft Store is ook geïnstalleerd, dus Verkenner toont twee BeeZip-menu's. Verwijder een van beide.
explorer-other-installer = BeeZip uit het installatieprogramma of een draagbare kopie heeft ook een menu, dus Verkenner toont twee BeeZip-menu's. Verwijder een van beide, of verwijder het menu in de instellingen van die kopie.
explorer-install-question = BeeZip toevoegen aan het snelmenu van Verkenner?
explorer-install = Installeren
explorer-repair-question = Het menu van BeeZip in Verkenner opnieuw registreren? Dit lost het op als het menu niet meer werkt.
explorer-repair = Repareren
explorer-remove-question = BeeZip verwijderen uit het snelmenu van Verkenner? Deze instellingen blijven bewaard voor als je het opnieuw installeert.
explorer-remove = Verwijderen
explorer-cancel = Annuleren
explorer-layout = Indeling
explorer-layout-modern-hint = Het eigen menu van Windows 11 toont altijd een submenu.
explorer-layout-hint = Als dit uit staat, staat elk item bovenaan in het menu.
explorer-layout-check = De items weergeven in een submenu "BeeZip"
explorer-items = Items
explorer-items-hint = Archiefitems worden alleen bij archieven weergegeven.
explorer-preview = Voorbeeldvenster
explorer-preview-store-hint = Het voorbeeldvenster van Verkenner (Alt+P) toont wat er in een geselecteerd archief zit. Het Microsoft Store-pakket heeft altijd zijn voorbeeld; als dit uit staat, meldt het venster in plaats daarvan dat voorbeelden zijn uitgeschakeld.
explorer-preview-hint = Het voorbeeldvenster van Verkenner (Alt+P) toont wat er in een geselecteerd archief zit, ook als een andere app dat type opent.
explorer-preview-check = Archiefinhoud weergeven in het voorbeeldvenster
explorer-preview-skipped = { $count ->
    [one] { $types } behoudt het voorbeeld van een andere app.
   *[other] { $types } behouden het voorbeeld van een andere app.
}
menu-item-open = Openen met BeeZip
menu-item-open-folder = Openen als map
menu-item-extract-here = Hier uitpakken
menu-item-extract-folder = Uitpakken naar "a\"
menu-item-extract-to = Uitpakken naar…
menu-item-test = Archief testen
menu-item-close-folder = Sluiten (bij een geopende map)
menu-item-add-zip = Toevoegen aan "a.zip"
menu-item-add-bhive = Toevoegen aan "a.bhive"
menu-item-add-7z = Toevoegen aan "a.7z"
menu-item-add-tar-zst = Toevoegen aan "a.tar.zst"
menu-item-compress-to = Comprimeren naar…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Om dit archief met het wachtwoord te openen is { $need } GB geheugen nodig, meer dan de helft van de { $total } GB van deze computer. Andere programma's kunnen trager worden totdat het klaar is.
memory-question-ask = Zoveel geheugen gebruiken?
memory-use = Gebruiken
memory-dont = Niet openen
update-store = De Microsoft Store houdt deze kopie van BeeZip up-to-date.
update-not-built = Deze build van BeeZip zoekt niet naar updates.
update-off = Zoeken naar updates is uitgeschakeld in Instellingen.
update-portable = Een draagbare kopie van BeeZip installeert geen updates: download de nieuwe versie via de banner.
update-none = Er is geen update om te installeren: zoek eerst naar updates.
# { $error } is the updater's own message, in English.
update-download-failed = De update naar { $version } kan niet worden gedownload: { $error }
update-install-failed = De update naar { $version } kan niet worden geïnstalleerd: { $error }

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
duration-hours = { $h } u { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Thema: { $theme }
# Beside the theme in use now.
palette-current = huidig

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatisch: UTF-8, anders de codetabel van Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, VS (437)
encoding-cp850 = DOS, West-Europees (850)
encoding-cp852 = DOS, Centraal-Europees (852)
encoding-cp866 = DOS, Cyrillisch (866)
encoding-cp932 = Japans, Shift-JIS (932)
encoding-euc-jp = Japans, EUC-JP
encoding-cp936 = Chinees (vereenvoudigd), GBK (936)
encoding-gb18030 = Chinees (vereenvoudigd), GB18030
encoding-cp950 = Chinees (traditioneel), Big5 (950)
encoding-cp949 = Koreaans (949)
encoding-cp874 = Thais (874)
encoding-cp1250 = Windows, Centraal-Europees (1250)
encoding-cp1251 = Windows, Cyrillisch (1251)
encoding-cp1252 = Windows, West-Europees (1252)
encoding-cp1253 = Windows, Grieks (1253)
encoding-cp1254 = Windows, Turks (1254)
encoding-cp1255 = Windows, Hebreeuws (1255)
encoding-cp1256 = Windows, Arabisch (1256)
encoding-cp1257 = Windows, Baltisch (1257)
encoding-cp1258 = Windows, Vietnamees (1258)
encoding-koi8-r = Cyrillisch, KOI8-R
encoding-koi8-u = Cyrillisch, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cyrillisch (ISO 8859-5)
encoding-iso-8859-7 = Grieks (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } kan niet worden gelezen: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Er wordt { $count } taak uitgevoerd. De taak annuleren en afsluiten?
   *[other] Er worden { $count } taken uitgevoerd. De taken annuleren en afsluiten?
}
close-guard-close-question = { $count ->
    [one] Er wordt { $count } taak uitgevoerd. De taak annuleren en sluiten?
   *[other] Er worden { $count } taken uitgevoerd. De taken annuleren en sluiten?
}
close-guard-quit = Annuleren en afsluiten
close-guard-close = Annuleren en sluiten
close-guard-keep-working = Doorwerken

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Lezen van { $name }
job-adding = Toevoegen van { $name }
job-deleting = Verwijderen van { $name }
job-exporting = Exporteren van { $name }
job-making = Maken van { $name }

## Buttons many dialogs share.

dialog-done = Gereed
dialog-cancel = Annuleren
dialog-close = Sluiten
dialog-browse = Bladeren…
dialog-dismiss = Negeren

## A tab's name encoding.

encoding-as-settings = Zoals in de instellingen
encoding-hint = Voor namen die een archief als bytes opslaat: zips zonder de UTF-8-vlag, en tars. Kies een andere codering als de namen er verkeerd uitzien.
encoding-title = Naamcodering voor { $name }
encoding-read-as = De namen lezen als

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Uit
recovery-amount-suggested = { $amount } (aanbevolen)
# { $run } is a size: "31.2 MiB".
recovery-mends = herstel van maximaal { $places ->
    [one] { $places } beschadigde plaats
   *[other] { $places } beschadigde plaatsen
}, of { $run } aaneengesloten
recovery-mends-each-part = herstel van maximaal { $places ->
    [one] { $places } beschadigde plaats
   *[other] { $places } beschadigde plaatsen
}, of { $run } aaneengesloten, in elk van de { $parts } delen
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = De laatste bewerking valt er niet onder: { $size } geschreven door een BeeZip-versie zonder herstelgegevens.
recovery-no-damage = Geen schade in wat de herstelgegevens dekken.
recovery-damaged-own = Beschadigd op { $count ->
    [one] { $count } plaats
   *[other] { $count } plaatsen
} in de herstelgegevens zelf
recovery-damaged = Beschadigd op { $count ->
    [one] { $count } plaats
   *[other] { $count } plaatsen
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; de herstelgegevens kunnen het herstellen.
recovery-damage-too-much = { $where }: meer dan de herstelgegevens kunnen herstellen (tot { $places ->
    [one] { $places } plaats
   *[other] { $places } plaatsen
}, of { $run } aaneengesloten).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok
   *[other] { $count } blokken
} van de herstelgegevens zelf
repair-places = { $count ->
    [one] { $count } beschadigde plaats
   *[other] { $count } beschadigde plaatsen
} ({ $size })
repair-places-and-own = { $places } en { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } ter plaatse hersteld: { $rebuilt } opnieuw opgebouwd
repair-mended-into = { $name } hersteld naar { $out }: { $rebuilt } opnieuw opgebouwd
repair-couldnt-mend = Kan { $name } niet herstellen
repair-unmendable-parts = { $count ->
    [one] { $count } deel met meer schade dan de herstelgegevens ervan kunnen herstellen, is gelaten zoals het was
   *[other] { $count } delen met meer schade dan hun herstelgegevens kunnen herstellen, zijn gelaten zoals ze waren
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } teruggezet naar versie { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } teruggezet naar versie { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } hoefde niet te worden gerepareerd: de herstelgegevens vinden geen schade
repair-not-needed = { $name } hoefde niet te worden gerepareerd

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Wachtwoord
slot-recovery-key = Herstelsleutel
slot-public-key = Openbare sleutel
slot-post-quantum-key = Openbare sleutel (post-quantum)
slot-rsa-certificate = RSA-certificaat
slot-ec-p256 = EC-certificaat of Deze pc (P-256)
slot-ec-p384 = EC-certificaat (P-384)
slot-security-key = Beveiligingssleutel of Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Deze pc
way-security-key = Beveiligingssleutel
way-ec-p256 = EC-certificaat (P-256)

recipient-empty = Plak een openbare sleutel of typ de naam van een contactpersoon.
recipient-private-key = Dat is een persoonlijke sleutel: iedereen die hem heeft, kan openen wat hij opent. Plak in plaats daarvan de openbare sleutel (age1…).
recipient-signing-key = Dat is een ondertekeningssleutel (bzsig1…): hij controleert handtekeningen, en archieven kunnen er niet voor worden versleuteld.
recipient-unknown = Geen openbare sleutel (age1… of age1pq1…) en geen naam van een contactpersoon.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (van jou)

protection-only-here-this-pc = Deze pc opent het alleen op deze computer. Voeg ook een wachtwoord, een herstelsleutel, een beveiligingssleutel of de sleutel van iemand anders toe, zodat het ook elders kan worden geopend.
protection-only-here-hello = Windows Hello opent het alleen op deze computer. Voeg ook een wachtwoord, een herstelsleutel, een beveiligingssleutel of de sleutel van iemand anders toe, zodat het ook elders kan worden geopend.
protection-only-here-both = Deze pc en Windows Hello openen het alleen op deze computer. Voeg ook een wachtwoord, een herstelsleutel, een beveiligingssleutel of de sleutel van iemand anders toe, zodat het ook elders kan worden geopend.
protection-others-could-forge = Iedereen die dit kan openen, kan ook een archief maken dat met jouw wachtwoord opengaat.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Bestand tegen quantumcomputers: elke ontgrendelmethode is post-quantum.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Niet bestand tegen quantumcomputers: { $names } gebruikt klassieke sleutels.
   *[other] Niet bestand tegen quantumcomputers: { $names } gebruiken klassieke sleutels.
}

recovery-key-length = Een herstelsleutel heeft 48 cijfers; deze heeft er { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Groep { $group } ({ $digits }) bevat een typfout.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Ongeveer { $bits } bits: zeer zwak, in een oogwenk geraden.
strength-weak = Ongeveer { $bits } bits: zwak. Vier of meer willekeurige woorden zijn veiliger.
strength-good = Ongeveer { $bits } bits: goed.
strength-strong = Ongeveer { $bits } bits: sterk.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Controleren van het Projected File System van Windows
folders-turning-on-projfs = Inschakelen van het Projected File System van Windows
folders-extracting-into = Uitpakken van { $name } naar een map
folders-opening-as = Openen van { $name } als map
folders-opening = Openen van { $name }
folders-closing = Sluiten van { $name }
folders-pick-title = Openen als map
folders-left-out-links = { $count ->
    [one] { $count } koppeling
   *[other] { $count } koppelingen
}
folders-left-out-names = { $count ->
    [one] { $count } naam die Windows niet aankan
   *[other] { $count } namen die Windows niet aankan
}
folders-left-out-unsafe = { $count ->
    [one] { $count } onveilig pad
   *[other] { $count } onveilige paden
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } wordt niet weergegeven
   *[other] { $list } worden niet weergegeven
}
folders-open-already = Het was al geopend, in { $path }
folders-opened-copy = Een kopie, uitgepakt naar { $path }; Sluiten verwijdert die
folders-opened-in = In { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } is geopend als kopie
folders-open-as-folder = { $name } is geopend als map
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Het bestand dat je hebt toegevoegd, is
        [changed] Het bestand dat je hebt gewijzigd, is
       *[both] Het bestand dat je hebt toegevoegd of gewijzigd, is
    }
   *[other] { $whose ->
        [added] { $count } bestanden die je hebt toegevoegd, zijn
        [changed] { $count } bestanden die je hebt gewijzigd, zijn
       *[both] { $count } bestanden die je hebt toegevoegd of gewijzigd, zijn
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } in { $archive } gezet
folders-added-moved = { $subject } verplaatst naar { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } verplaatst naar { $folder } in plaats van in { $archive } gezet: { $why }
folders-added-deleted = { $subject } verwijderd
folders-closed = { $name } gesloten
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } gesloten. { $line }
folders-closed-unchanged = { $name } gesloten, maar het archief is niet gewijzigd
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Deze map bevat { $count } bestand dat je hebt toegevoegd. Bij het sluiten wordt de map verwijderd.
        [changed] Deze map bevat { $count } bestand dat je hebt gewijzigd. Bij het sluiten wordt de map verwijderd.
       *[both] Deze map bevat { $count } bestand dat je hebt toegevoegd of gewijzigd. Bij het sluiten wordt de map verwijderd.
    }
   *[other] { $whose ->
        [added] Deze map bevat { $count } bestanden die je hebt toegevoegd. Bij het sluiten wordt de map verwijderd.
        [changed] Deze map bevat { $count } bestanden die je hebt gewijzigd. Bij het sluiten wordt de map verwijderd.
       *[both] Deze map bevat { $count } bestanden die je hebt toegevoegd of gewijzigd. Bij het sluiten wordt de map verwijderd.
    }
}
folders-item-changed = { $name } (gewijzigd)
folders-item-gone = { $name } (verdwenen)
folders-close-title = Een map sluiten
folders-none-open = Er is geen archief geopend als map.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } was nog geopend toen BeeZip of Windows voor het laatst stopte, en is nu gesloten. De bestanden die je hebt toegevoegd of gewijzigd, staan in { $where }.
folders-cleaned-several = { $count } mappen waren nog geopend toen BeeZip of Windows voor het laatst stopte, en zijn nu gesloten. De bestanden die je hebt toegevoegd of gewijzigd, staan in { $where }.
folders-cleaned-one = Een map was nog geopend toen BeeZip of Windows voor het laatst stopte, en is nu gesloten. De bestanden die je hebt toegevoegd of gewijzigd, staan in { $where }.
folders-kept-title = De bestanden die je hebt toegevoegd of gewijzigd, zijn bewaard

job-extracting = Uitpakken van { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Uitpakken van { $what } uit { $name }
job-extracting-items-from = { $count ->
    [one] Uitpakken van { $count } item uit { $name }
   *[other] Uitpakken van { $count } items uit { $name }
}
job-measuring = Meten van { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Naar buiten slepen
drag-changed-since-signed = Het is gewijzigd nadat het is ondertekend, dus de bestanden worden niet naar buiten gesleept: pak ze vanuit hier uit als je ze toch wilt hebben.
drag-too-big = Dat is { $size }, meer dan de { $cap } die slepen aankan: Verkenner zou niet meer reageren totdat alles is uitgepakt. Pak het in plaats daarvan vanuit hier uit.

## Unlocking an encrypted archive.

unlock-kept = BeeZip houdt dit archief ontgrendeld totdat je het tabblad sluit, en slaat nooit op wat je typt.

job-opening = Openen van { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Bijwerken van { $what } in { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip-ondertekeningssleutel (ML-DSA-65 en Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = een algoritme dat BeeZip niet kent
# Whom a signature is from, inside the lines below.
signer-you = { $name } (jij)
signer-expired = { $name }, van wie het certificaat is verlopen
signer-revoked = { $name }, van wie het certificaat is ingetrokken
signer-unknown = een onbekende ondertekenaar
signer-own-key = { $name } (je ondertekeningssleutel)
signer-certificate = { $subject } (certificaat)
signatures-changed = Gewijzigd nadat het is ondertekend
signatures-unchecked = { $count ->
    [one] Ondertekend, maar de handtekening kan niet worden gecontroleerd
   *[other] Ondertekend, maar de handtekeningen kunnen niet worden gecontroleerd
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Ondertekend door { $signers }
signatures-signed-by-unchecked = Ondertekend door { $signers }; { $count ->
    [one] nog { $count } kan niet worden gecontroleerd
   *[other] nog { $count } kunnen niet worden gecontroleerd
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] De handtekening vervalt dan ook. BeeZip biedt daarna aan het opnieuw te ondertekenen met je sleutel { $keys }.
   *[other] De { $count } handtekeningen vervallen dan ook. BeeZip biedt daarna aan het opnieuw te ondertekenen met je sleutel { $keys }.
}
signatures-dropped = { $count ->
    [one] De handtekening vervalt dan ook: alleen de ondertekenaar kan het opnieuw ondertekenen.
   *[other] De { $count } handtekeningen vervallen dan ook: alleen de ondertekenaars kunnen het opnieuw ondertekenen.
}

keys-reading = Lezen van je sleutels
certificates-reading = Lezen van je certificaten
certificate-expired-warning = het certificaat is verlopen, maar het kan het archief nog wel openen
certificate-untrusted-warning = het systeem vertrouwt het certificaat niet, maar het kan het archief nog wel openen

## Changing an archive.

edit-earlier-version = Een eerdere versie is alleen-lezen.
edit-reading = Archief lezen…
delete-question-one = { $name } verwijderen uit { $archive }?
delete-question = { $count ->
    [one] { $count } item verwijderen uit { $archive }?
   *[other] { $count } items verwijderen uit { $archive }?
}
rename-empty = Een naam mag niet leeg zijn.
rename-separator = Een naam mag geen / of \ bevatten.
rename-dots = Een naam mag niet { $name } zijn.

## The Open dialog's file types.

filter-archives = Archieven
filter-all-files = Alle bestanden

## The main window.

app-not-archive = { $name } is geen archief
app-not-archive-pack = BeeZip kan het in een nieuw archief inpakken: sleep het naar het venster.
app-open-title = Archief openen
app-opening = Openen
app-update-title = Bijwerken vanuit een map
app-recovery-data-title = Herstelgegevens toevoegen
app-recovery-data-not-now = Aan { $name } kunnen nu geen herstelgegevens worden toegevoegd.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Alleen een .bhive heeft herstelgegevens; { $name } is een { $format }-archief.
app-still-reading = { $name } wordt nog gelezen.
app-protection-title = Wie kan dit openen
app-protection-earlier = { $name } is een eerdere versie: wijzig in het eigen tabblad van het archief wie het kan openen.
app-protection-not-encrypted = { $name } is geen versleutelde .bhive: er zijn geen ontgrendelmethoden om te wijzigen.
app-sign-title = Ondertekenen
app-sign-not-now = { $name } kan nu niet worden ondertekend.
app-sign-only-bhive = Alleen een .bhive kan worden ondertekend; { $name } is een { $format }-archief.
app-drop-cant-edit = { $name } kan niet worden bewerkt: laat los om de bestanden in een nieuw archief in te pakken
app-drop-add = Laat los om toe te voegen aan { $name }
app-drop-open = Sleep een archief hierheen om het te openen, of bestanden om ze in te pakken

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Archief openen…
palette-open-as-folder = Een archief openen als map…
palette-new = Nieuw archief…
palette-extract = { $name } uitpakken…
palette-test = { $name } testen
palette-open-folder = { $name } openen als map
palette-add-files = Bestanden toevoegen aan { $name }…
palette-add-folder = Een map toevoegen aan { $name }…
palette-update = { $name } bijwerken vanuit een map…
palette-rename = Naam wijzigen binnen { $name }
palette-delete = Selectie verwijderen uit { $name }
palette-convert = { $name } converteren…
palette-info = Info over { $name }
palette-encoding = Naamcodering voor { $name }…
palette-protection = Wie kan { $name } openen…
palette-sign = { $name } ondertekenen…
palette-recovery-data = Herstelgegevens toevoegen aan { $name }…
palette-repair = { $name } repareren…
palette-close = { $name } sluiten
palette-bench = Codecs benchmarken…
palette-settings = Instellingen…
palette-about = Over BeeZip

job-testing = Testen van { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Bestanden toevoegen aan { $name }
browser-pick-folder-title = Een map toevoegen aan { $name }
browser-test-damaged = { $name } is beschadigd
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Elk item is nog leesbaar.
browser-test-ok = { $name } is in orde
browser-test-checked = { $count ->
    [one] { $count } item, { $size } gecontroleerd.
   *[other] { $count } items, { $size } gecontroleerd.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Pad
browser-up = Eén map omhoog
browser-up-title = Eén map omhoog (Backspace)
browser-listing-cancelled = Het weergeven van de inhoud is geannuleerd.
browser-couldnt-open = Kan { $name } niet openen
browser-list-again = Opnieuw weergeven
browser-open-left = Openen wat er nog is
browser-open-left-hint = Het einde van dit archief ontbreekt. BeeZip kan de bestanden in wat er nog is wel weergeven en uitpakken.
browser-opening = { $name } openen…
browser-extract-title = Uitpakken (Ctrl+E)
browser-extract-selected = { $count ->
    [one] { $count } item uitpakken
   *[other] { $count } items uitpakken
}
browser-extract-all = Alles uitpakken
browser-test-title = De integriteit van het archief testen
browser-test = Testen
browser-open-folder = Openen als map
browser-open-folder-title = Openen als map: Verkenner toont de bestanden van het archief, en elk programma kan ze openen
browser-info = Archiefinfo
browser-add-files = Bestanden toevoegen…
browser-add-folder = Map toevoegen…
browser-update = Bijwerken vanuit map…
browser-rename = Naam wijzigen
browser-rename-title = Naam wijzigen (F2)
browser-delete = Verwijderen
browser-delete-title = Verwijderen (Del)
browser-convert = Converteren…
browser-convert-title = Converteren naar een andere indeling…
browser-sign = Ondertekenen…
browser-sign-title = Ondertekenen of handtekeningen verwijderen…
browser-resize-tree = Grootte van de mappenstructuur wijzigen
browser-resize-preview = Grootte van het voorbeeld wijzigen
browser-items = { $count ->
    [one] { $count } item
   *[other] { $count } items
}
browser-selected = { $count } geselecteerd
browser-version-of = Versie { $version } van { $versions }, alleen-lezen
browser-version = Versie { $version }, alleen-lezen
browser-cut-short = De laatste bewerking is onderbroken
browser-missing-volumes = Niet alle volumes zijn er
browser-short-volumes = Niet alle volumes zijn compleet
browser-incomplete = Onvolledig: wat er nog is, wordt getoond
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Kan niet worden bewerkt: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } in { $packed }{ $encrypted ->
    [yes] , versleuteld
   *[no] { "" }
}{ $solid ->
    [yes] , solide
   *[no] { "" }
}

job-listing = Lezen van de inhoud van { $name }
job-compacting = Compacteren van { $name }
job-repairing = Repareren van { $name }
job-reading-versions = Lezen van de versies van { $name }

## An archive's info.

info-reading = Lezen…
info-format = Indeling
info-version = Versie
# After the version: "3 of 5, read-only".
info-read-only = , alleen-lezen
info-levels = Lagen
info-entries = Items
info-entries-value = { $entries }: { $files ->
    [one] { $files } bestand
   *[other] { $files } bestanden
}, { $dirs ->
    [one] { $dirs } map
   *[other] { $dirs } mappen
}, { $links ->
    [one] { $links } koppeling
   *[other] { $links } koppelingen
}
info-size = Grootte
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } in { $packed } ({ $ratio })
info-methods = Methoden
info-encryption = Versleuteling
# { $names } is yes when the names are encrypted too.
info-encryption-none = Geen
info-encryption-some = Sommige items{ $names ->
    [yes] , namen inbegrepen
   *[no] { "" }
}
info-encryption-all = Alle items{ $names ->
    [yes] , namen inbegrepen
   *[no] { "" }
}
info-solid = Solide
info-solid-blocks = { $solid ->
    [yes] Ja
   *[no] Nee
} ({ $count ->
    [one] { $count } blok
   *[other] { $count } blokken
})
info-yes = Ja
info-no = Nee
info-sfx = Zelfuitpakkend
info-volumes = Volumes
info-missing-volumes = Ontbrekende volumes
info-missing-volumes-hint = Bestanden waarvan ook maar een deel van de bytes erin staat, kunnen niet worden uitgepakt. De rest wel.
info-short-volumes = Afgebroken volumes
info-short-volumes-hint = Bestanden waarvan ook maar een deel van de bytes na het einde ervan staat, kunnen niet worden uitgepakt. De rest wel.
info-locked = Vergrendeld
info-locked-value = Ja, tegen wijzigingen
info-recovery-record = Herstelrecord
info-comment = Opmerking
info-note = Notitie

## A .bhive's versions, in its info.

versions-of = { $version } van { $versions }
versions-repair-question = { $name } repareren?
versions-repair-body = Een bewerking ervan is onderbroken. BeeZip zet het terug naar versie { $version }, de laatste volledige, zoals het was vóór die bewerking. Wat de bewerking heeft geschreven, gaat verloren.
versions-repair-body-size = Een bewerking ervan is onderbroken. BeeZip zet het terug naar versie { $version }, de laatste volledige, zoals het was vóór die bewerking. Wat de bewerking heeft geschreven ({ $size }), gaat verloren.
versions-repair = Repareren
versions-repair-button = Repareren…
versions-cut-short = Een bewerking van { $name } is onderbroken.
versions-cut-short-shown = BeeZip toont versie { $version }, de laatste volledige. De { $size } die de bewerking daarna heeft achtergelaten, kan worden verwijderd.
versions-cut-short-shown-earlier = BeeZip toont versie { $version }, de laatste volledige. De { $size } die de bewerking daarna heeft achtergelaten, kan worden verwijderd. Open het eigen tabblad van het archief om het te repareren.
versions-title = Versies
versions-description = Elke bewerking wordt aan het bestand toegevoegd en bewaart de versie ervoor, die alleen-lezen kan worden geopend totdat het archief wordt gecompacteerd.
versions-written = Geschreven
versions-signed = Ondertekend
versions-open = Openen
versions-current = (huidig)
versions-not-recorded = Niet vastgelegd
versions-shown-here = Hier weergegeven
versions-open-current = De huidige versie openen
versions-open-version = Versie { $version } openen
versions-open-version-title = Versie { $version } alleen-lezen openen in een tabblad
versions-earlier-use = Eerdere versies gebruiken
versions-compact = Compacteren…
compact-title = { $name } compacteren?
compact-description = BeeZip schrijft het opnieuw zonder wat alleen de eerdere versies gebruiken. De versies die het niet bewaart, kunnen daarna niet meer worden geopend.
compact-description-size = BeeZip schrijft het opnieuw zonder wat alleen de eerdere versies gebruiken ({ $size } als het er geen bewaart). De versies die het niet bewaart, kunnen daarna niet meer worden geopend.
compact = Compacteren
compact-keep = Te bewaren eerdere versies
compact-keep-none = Alleen de huidige versie blijft.
compact-keep-some = { $count ->
    [one] De huidige versie blijft, met de versie ervoor.
   *[other] De huidige versie blijft, met de { $count } versies ervoor.
}
compact-recovery-own = De huidige behouden: { $amount }
compact-recovery-none = Geen, zoals nu
compact-recovery-off = Uit: weglaten
compact-recovery-off-hint = Het gecompacteerde archief heeft geen herstelgegevens.
compact-recovery-own-hint = Eén blok voor het hele gecompacteerde archief, met de huidige hoeveelheid.

## The tab strip.

tabs-label = Geopende archieven
tabs-open = Openen
tabs-open-title = Een archief openen (Ctrl+O)
tabs-new = Nieuw archief
tabs-new-title = Nieuw archief (Ctrl+N)
tabs-commands = Opdrachten
tabs-commands-title = Alle opdrachten (Ctrl+K)

## The entry list's columns.

column-name = Naam
column-size = Grootte
column-packed = Gecomprimeerd
column-modified = Gewijzigd op
column-method = Methode
column-crc = CRC
column-encrypted = Versleuteld
column-name-sort = Sorteren op naam
column-size-sort = Sorteren op grootte
column-packed-sort = Sorteren op gecomprimeerde grootte
column-modified-sort = Sorteren op wijzigingsdatum
column-method-sort = Sorteren op methode
column-crc-sort = Sorteren op CRC
column-encrypted-sort = Sorteren op versleuteling
# { $share } is a percentage: "36%".
entries-packed-share = { $share } van de grootte
entries-loading = Laden

## The folder tree.

tree-label = Mappen
tree-open = { $name } uitvouwen
tree-close = { $name } samenvouwen
tree-failed = Kan de inhoud van deze map niet weergeven.

job-planning = Plannen van { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Zoals in de instellingen: { $value }

## The extract dialog.

extract-title = { $name } uitpakken
extract = Uitpakken
extract-to-title = Uitpakken naar
extract-show-plan = Plan weergeven
extract-changed-since-signed = { $name } is gewijzigd nadat het is ondertekend: wat je uitpakt, is misschien niet wat de ondertekenaar heeft gemaakt.
extract-anyway = Toch uitpakken
extract-destination = Doel
extract-smart = In een map met de naam van het archief, als het meer dan één item bevat
extract-all-entries = Alle items
extract-selected-none = Geselecteerde items (geen geselecteerd)
extract-selected = Geselecteerde items ({ $count })
extract-existing = Bestaande bestanden
extract-overwrite-ask = Elke keer vragen
extract-overwrite-always = Vervangen
extract-overwrite-newer = Vervangen als de kopie in het archief nieuwer is
extract-overwrite-rename = Beide behouden (de naam van het nieuwe wijzigen)
extract-overwrite-never = Overslaan
extract-password-hint = Alleen voor versleutelde items.
extract-strip = Mappen weglaten
extract-strip-hint = Laat dit aantal mappen aan het begin van elk pad weg.
extract-links = Symbolische koppelingen maken die binnen het doel blijven
extract-plan-empty = Er zou niets worden uitgepakt.
extract-plan = { $count ->
    [one] { $count } item zou worden geschreven:
   *[other] { $count } items zouden worden geschreven:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (overgeslagen: { $why })

job-converting = Converteren van { $name } naar { $output }
job-creating = Maken van { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Geen
level-name-fast = Snel
level-name-balanced = Gebalanceerd
level-name-high = Hoog
level-name-max = Max
level-note-none = Geen compressie
level-note-fast = zstd 3: het snelst
level-note-balanced = zstd 6: snel en klein
level-note-high = LZMA2: kleiner, veel trager
level-note-max = LZMA2: het kleinst, het traagst
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } is het snelst, { $max } het kleinst
# { $value } is a level, or a level's name.
create-default = Standaard { $value }.
create-default-configured = Standaard { $value }, uit de instellingen.
create-recovery-hint = Hiermee kan Repareren beschadigde delen van het archief byte voor byte opnieuw opbouwen.
create-recovery-hint-off = Hiermee kan Repareren beschadigde delen van het archief byte voor byte opnieuw opbouwen. Standaard uit.
create-recovery-hint-configured = Hiermee kan Repareren beschadigde delen van het archief byte voor byte opnieuw opbouwen. Standaard { $amount }, uit de instellingen.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versie { $version })
convert-keep-ways = Behouden wie het kan openen
convert-keep-ways-count = { $count ->
    [one] Behouden wie het kan openen: { $count } ontgrendelmethode
   *[other] Behouden wie het kan openen: { $count } ontgrendelmethoden
}
create-no-inputs = Voeg bestanden of mappen toe om in te pakken.
create-no-output = Kies waar je het wilt opslaan.
convert-drops-encryption-password = { $name } is versleuteld: geef het nieuwe archief een wachtwoord, of schrijf de items zonder wachtwoord.
convert-drops-encryption-way = { $name } is versleuteld: geef het nieuwe archief een ontgrendelmethode, of schrijf de items zonder versleuteling.
convert-drops-encryption-format = { $name } is versleuteld en { $format } kan niet worden versleuteld: schrijf de items zonder wachtwoord, of kies een andere indeling.
create-weaker-zip = De versleuteling van zip laat namen, grootten en datums leesbaar, en het raden van de wachtwoorden gaat snel. Een .bhive verbergt alles en maakt elke poging om te raden traag.
create-weaker-7z = De versleuteling van 7z merkt gewijzigde bytes niet op, en het raden van de wachtwoorden gaat sneller. Een .bhive verbergt alles en maakt elke poging om te raden traag.
create-use-bhive = .bhive gebruiken
inputs-add-files-title = Bestanden toevoegen
inputs-add-folders-title = Mappen toevoegen
inputs-label = Bestanden en mappen
inputs-list = Invoer
inputs-empty = Voeg bestanden of mappen toe, of sleep ze hierheen.
inputs-remove = { $name } verwijderen
convert-title = { $name } converteren
convert = Converteren
create = Maken
create-instead = De bestanden gaan in plaats daarvan naar een nieuw archief.
convert-source = Bron
create-save-as = Opslaan als
create-level = Niveau
create-solid = Bestanden samen comprimeren: kleiner, maar één bestand lezen gaat trager
create-threads-hint = Leeg gebruikt de instelling uit de configuratie; 0 is één per kern.
create-password-hint = Laat leeg om niet te versleutelen.
create-zipcrypto = ZipCrypto (zwak, voor oude programma's)
create-encrypt-names = Ook bestandsnamen versleutelen
convert-who-can-open = Wie het kan openen
convert-keeps-ways-hint = Het nieuwe archief gaat op dezelfde manier open als { $name }. Met Wie kan dit openen wijzig je dat daarna.
convert-new-ways = Nieuwe ontgrendelmethoden, hieronder gekozen
convert-decrypt = De versleutelde items van { $name } zonder wachtwoord schrijven
convert-or-password = Of geef het nieuwe archief hierboven een wachtwoord.
convert-or-way = Of geef het nieuwe archief hierboven een ontgrendelmethode.
convert-cant-encrypt = { $format } kan niet worden versleuteld.
create-volumes = Splitsen in volumes
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Een grootte zoals 100m, 4g of 700MB. Leeg voor één bestand.
create-volumes-none = Geen
create-exclude = Weglaten
create-exclude-hint = Eén patroon per regel, zoals *.tmp of node_modules.

job-adding-to = Toevoegen aan { $name }
job-checking = Controleren van { $name }
job-updating = Bijwerken van { $name }

## Adding files to an archive.

edit-overwrite-ask = Elke keer vragen
edit-overwrite-always = Het item in het archief vervangen
edit-overwrite-newer = Vervangen als het bestand nieuwer is
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Beide behouden en het nieuwe toevoegen als “naam (1)”
edit-overwrite-never = Het bestand overslaan
add-no-inputs = Voeg bestanden of mappen toe om erin te zetten.
add-password-names = Typ het wachtwoord van het archief: de namen zijn versleuteld.
add-password-new = Typ een wachtwoord voor de nieuwe bestanden, of versleutel ze niet.
add-names-encrypted-hint = De namen in het archief zijn versleuteld, dus nieuwe bestanden krijgen het wachtwoord van het archief.
add-unencrypted-hint = De nieuwe bestanden worden onversleuteld toegevoegd, naast versleutelde.
add-encrypt = De nieuwe bestanden versleutelen
add-title = Toevoegen aan { $name }
add = Toevoegen
add-into = In de map
add-into-hint = Een map in het archief; leeg voor het hoogste niveau. De map wordt gemaakt als die er nog niet is.
add-into-top = Het hoogste niveau van het archief
add-already-there = Al aanwezig
add-already-there-hint = Als het archief een item heeft met het pad van een bestand.
add-method-hint = Voor de nieuwe bestanden.
add-level-whole = Het hele archief wordt opnieuw gecomprimeerd op dit niveau.
add-level-own = Het eigen niveau van het archief, { $level }.
add-protection = Beveiliging
add-protection-hint = De nieuwe bestanden worden versleuteld zoals de rest, en dezelfde ontgrendelmethoden openen ze. Gebruik Wie kan dit openen om te wijzigen wie het kan openen.
add-drops-signatures = { $count ->
    [one] Toevoegen wijzigt de inhoud, dus de handtekening vervalt. Onderteken het hier opnieuw.
   *[other] Toevoegen wijzigt de inhoud, dus de { $count } handtekeningen vervallen. Onderteken het hier opnieuw.
}
add-sign-hint = Het archief ondertekenen zodra de bestanden erin staan.

## Updating an archive from a folder.

update-title = { $name } bijwerken vanuit een map
update-no-folder = Kies de map waaruit je het wilt bijwerken.
update-nothing = Niets bij te werken: het archief komt overeen met de map.
update-new = Nieuw
update-changed = Gewijzigd
update-unchanged = Ongewijzigd
update-gone = Verdwenen
update-description = Nieuwe bestanden worden toegevoegd en gewijzigde worden vervangen. De rest van het archief blijft ongemoeid.
update = Bijwerken
update-folder = Map
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = De bestanden ervan staan in het archief onder { $path }/, zoals Map toevoegen ze opslaat.
update-folder-placeholder = De map op schijf
update-into-hint = De map in het archief waaraan deze map is toegevoegd; leeg voor het hoogste niveau.
update-changes = Wijzigingen
update-remove = Verdwenen bestanden eruit halen
update-content = Inhoud vergelijken (trager)
update-content-hint = Een bestand waarvan de bytes verschillen, is gewijzigd.
update-time-hint = Een bestand waarvan de grootte of wijzigingstijd verschilt, is gewijzigd.
update-protection-hint = De nieuwe bestanden worden versleuteld zoals de rest, en dezelfde ontgrendelmethoden openen ze.
update-drops-signatures = { $count ->
    [one] Bijwerken wijzigt de inhoud, dus de handtekening vervalt. Onderteken het hier opnieuw.
   *[other] Bijwerken wijzigt de inhoud, dus de { $count } handtekeningen vervallen. Onderteken het hier opnieuw.
}
update-sign-hint = Het archief ondertekenen zodra het is bijgewerkt.
update-plan = Wat er zou veranderen
update-checking = Controleren van { $name }…
update-more = { $count ->
    [one] Nog { $count } wijziging
   *[other] Nog { $count } wijzigingen
}

job-deleting-from = Verwijderen uit { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Naam wijzigen van { $what } binnen { $name }

sign-again-deleting = Door het verwijderen zijn de handtekeningen vervallen. Opnieuw ondertekenen?
sign-again-renaming = Door de naamswijziging zijn de handtekeningen vervallen. Opnieuw ondertekenen?
delete-cant-undo = Dit kan niet ongedaan worden gemaakt.
rename-question = Naam van { $from } wijzigen in { $to }?
rename-new-name = Nieuwe naam voor { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } is gewijzigd
changed-question = Bijwerken in { $name }?

## A program opened from an archive.

run-title = { $name } uitvoeren vanuit { $archive }?
run-description = Programma's uit archieven kunnen schade toebrengen aan je computer. Windows controleert het eerst, zoals bij een download.
run = Uitvoeren

folders-list = Geopende mappen
folders-heading = Geopend als mappen
folders-copy-of = Een kopie van { $archive }
folders-open-name = { $name } openen
folders-open-in-explorer = { $path } openen in Verkenner
folders-open = Openen
folders-close-name = { $name } sluiten
folders-close-hint = Sluiten: de map verdwijnt
folders-closing-busy = Sluiten…
folders-offer-title = { $name } openen als map
folders-offer-description = Windows kan archieven als mappen weergeven met het Projected File System, een optionele functie. Inschakelen? (Windows vraagt om toestemming.)
folders-extract-instead = In plaats daarvan uitpakken
folders-turn-on = Inschakelen
folders-offer-note = In plaats daarvan uitpakken zet een kopie van het archief in de map: die neemt schijfruimte in, en Sluiten verwijdert hem.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows moet eerst opnieuw worden opgestart
folders-no-projfs-restart = Het Projected File System is ingeschakeld en geeft archieven als mappen weer zodra Windows opnieuw is opgestart. BeeZip kan in plaats daarvan een kopie van { $name } naar de map uitpakken.
folders-no-projfs-declined-title = Het Projected File System is niet ingeschakeld
folders-no-projfs-declined = Windows heeft geen toestemming gekregen om het in te schakelen. BeeZip kan in plaats daarvan een kopie van { $name } naar de map uitpakken.
folders-no-projfs-unsupported-title = Deze versie van Windows kan archieven niet als mappen weergeven
folders-no-projfs-unsupported = Het Projected File System is hier niet beschikbaar. BeeZip kan in plaats daarvan een kopie van { $name } naar de map uitpakken.
folders-no-projfs-failed-title = Kan het Projected File System niet gebruiken
folders-no-projfs-failed = BeeZip kan in plaats daarvan een kopie van { $name } naar de map uitpakken.
folders-copy-note = De kopie neemt schijfruimte in, en Sluiten verwijdert hem.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = het archief
folders-move-title = De bestanden van { $name } verplaatsen naar
folders-close-question = { $name } sluiten?
folders-keep = Behouden
folders-put = In archief zetten
folders-move = Verplaatsen…
folders-your-files = Je bestanden
folders-more = en nog { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Behouden zet het in “{ $folder }”, naast de map. Verplaatsen… zet het in een map die je kiest.
   *[other] Behouden zet ze in “{ $folder }”, naast de map. Verplaatsen… zet ze in een map die je kiest.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] In archief zetten zet het in { $archive }, en haalt eruit wat uit de map is verdwenen.
       *[other] In archief zetten zet ze in { $archive }, en haalt eruit wat uit de map is verdwenen.
    }
   *[no] { $count ->
        [one] In archief zetten zet het in { $archive }.
       *[other] In archief zetten zet ze in { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Laat leeg als je geen wachtwoord wilt.
password-hide = Wachtwoord verbergen
password-show = Wachtwoord weergeven
password-suggest = Voorstellen
password-suggest-hint = Zes willekeurige woorden: ongeveer 77 bits
password-cost = Kosten per poging
password-cost-standard = Standaard: ongeveer 0,3 s om te openen, vereist 1 GB geheugen
password-cost-strong = Sterk: ongeveer 1 s om te openen, vereist 2 GB geheugen
filter-certificates = Certificaten
filter-certificates-with-keys = Certificaten met sleutels
recipients-pick-title = Versleutelen voor certificaten
recipients-label = Personen en sleutels
recipients-hint = Versleutel voor de openbare sleutel of het certificaat van iemand: die opent het met de eigen persoonlijke sleutel.
recipients-chips = Versleuteld voor
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… of age1pq1…, of de naam van een contactpersoon
recipients-input = Openbare sleutel of contactpersoon
recipients-add-contact = Een contactpersoon toevoegen
recipients-add-contact-option = Een contactpersoon toevoegen…
recipients-add-certificate = Een certificaat toevoegen
recipients-add-certificate-option = Een certificaat toevoegen…
certificate-file = Certificaatbestand…
protection-recovery-key = Een herstelsleutel maken: 48 cijfers die het openen als al het andere faalt, één keer weergegeven
protection-this-pc = Deze pc het laten openen, met een sleutel in de TPM die de pc nooit verlaat
protection-pin = Pincode voor Deze pc
protection-pin-placeholder = Een pincode (optioneel)
protection-pin-hint = De TPM beschermt een pincode tegen raden. Zonder pincode kan iedereen die met jouw account op deze pc is aangemeld, het openen.
protection-security-key = Een beveiligingssleutel het laten openen: Windows vraagt om een aanraking
protection-windows-hello = Windows Hello het laten openen: je gezicht, een vingerafdruk of de pincode, alleen op deze pc
sign-with-pick-title = Ondertekenen met een certificaatbestand
sign-with = Ondertekenen met
sign-with-hint = Een handtekening laat zien wie het heeft gemaakt, en dat er sindsdien niets aan is gewijzigd.
sign-with-chips = Ondertekend met
sign-with-none = Geen ondertekeningssleutels: maak er een in Instellingen
sign-with-dont = Niet ondertekenen
sign-with-add = Een ondertekenaar toevoegen…

job-reading-who-can-open = Nagaan wie { $name } kan openen
job-removing-way = Verwijderen van een ontgrendelmethode uit { $name }
job-adding-ways = Toevoegen van ontgrendelmethoden aan { $name }
job-new-key = Maken van een nieuwe sleutel voor { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Een nieuwe sleutel maken
new-key-description = Elk bestand wordt opnieuw verzegeld met een nieuwe sleutel en elke ontgrendelmethode wordt opnieuw opgebouwd, zodat iemand die de oude sleutel heeft bewaard, latere versies niet kan openen.
new-key-recipients = De ontgrendelmethoden van deze personen opnieuw opbouwen? Het archief zegt wie ze zijn, maar iedereen die de sleutel ervan had, kan dat hebben gewijzigd: controleer elke sleutel en elk certificaat.
new-key-recipients-list = Ontvangers
new-key-recipient-own = { $way }, je sleutel { $name }
new-key-recipient-contact = { $way }, je contactpersoon { $name }
new-key-certificate = Alleen het onderwerp van het certificaat is hier bekend, zoals het archief het vermeldt: controleer het bij de eigenaar voordat je het opnieuw opbouwt.
new-key-password-hint = { $count ->
    [one] Typ het wachtwoord opnieuw, of een nieuw wachtwoord: het oude kan niet worden teruggelezen. Laat het leeg om het wachtwoord te verwijderen.
   *[other] Typ het wachtwoord opnieuw, of een nieuw wachtwoord: het oude kan niet worden teruggelezen. Het archief heeft { $count } wachtwoorden; de nieuwe sleutel heeft er één. Laat het leeg om het wachtwoord te verwijderen.
}
new-key-recovery-key = De herstelsleutel wordt vervangen door een nieuwe, die één keer wordt weergegeven: de oude werkt dan niet meer.
new-key-security-key = Elke beveiligingssleutel moet worden aangeraakt.
new-key-windows-hello = Windows Hello vraagt om je gezicht, een vingerafdruk of de pincode.
new-key-this-pc = Deze pc vraagt misschien om de pincode.
new-key-keep-portable = Behoud minstens één ontgrendelmethode die op een andere computer werkt.
who-remove-question = { $way } verwijderen uit { $name }?
who-remove-body = Daarmee kan het archief dan niet meer worden geopend. Iemand die het eerder heeft geopend, kan de sleutel ervan hebben bewaard: een nieuwe sleutel sluit diegene uit van latere versies.
remove = Verwijderen
who-title = Wie kan { $name } openen
who-new-key-hint = Alles verzegelen met een nieuwe sleutel
who-new-key = Nieuwe sleutel…
who-add-to-archive = Toevoegen aan het archief
who-add-way = Een ontgrendelmethode toevoegen…
who-reading = Lezen…
who-ways = Ontgrendelmethoden
who-your-key = (je sleutel { $name })
who-contact = (contactpersoon { $name })
who-this-pc-only = Alleen op deze pc.
who-post-quantum = Post-quantum.
who-classic = Klassiek: een quantumcomputer zou het kunnen openen.
who-last-stays = De laatste ontgrendelmethode die op een andere computer werkt, blijft
who-resists-quantum = Bestand tegen quantumcomputers: elke ontgrendelmethode is post-quantum.
who-doesnt-resist-quantum = Niet bestand tegen quantumcomputers: sommige ontgrendelmethoden gebruiken klassieke sleutels.
who-removing-note = Een ontgrendelmethode verwijderen is niet hetzelfde als de toegang intrekken: iemand die het archief eerder heeft geopend, kan de sleutel ervan hebben bewaard. Een nieuwe sleutel sluit diegene uit van latere versies.
who-add-password = Een wachtwoord toevoegen
who-add-password-hint = Laat leeg om geen wachtwoord toe te voegen.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Een beveiligingssleutel of Windows Hello gebruiken
unlock-use-this-pc = Deze pc of je certificaat gebruiken
unlock-use-certificate = Je certificaat gebruiken
unlock-use-key = Je sleutel gebruiken
unlock-use-password = Het wachtwoord gebruiken
unlock-use-recovery-key = De herstelsleutel gebruiken
unlock-note-security-key = Windows vraagt om een aanraking, een pincode of je gezicht.
unlock-note-pin = Windows vraagt misschien om een pincode.
unlock-with-this-pc = Ontgrendelen met Deze pc
unlock-pin-warning = Windows blokkeert de TPM enkele uren na meerdere onjuiste pincodes. Als je het niet zeker weet, open het dan op een andere manier.
unlock = Ontgrendelen
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: het archief is versleuteld.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Daarmee is het niet geopend: { $reason }
unlock-failed = Daarmee is het niet geopend. Probeer het opnieuw, of gebruik een andere ontgrendelmethode.
unlock-recovery-key-hint = 48 cijfers, in 8 groepen van 6.
unlock-here = Op deze computer
unlock-elsewhere = Andere ontgrendelmethoden
unlock-not-here = { $way }: niet op deze computer
unlock-this-job = BeeZip gebruikt wat je typt alleen voor deze taak en slaat het nooit op.

job-signing = Ondertekenen van { $name }
job-removing-signatures = Verwijderen van handtekeningen uit { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip-herstelsleutel voor { $name }
recovery-key-sheet-opens = Hiermee open je { $path } als alle andere ontgrendelmethoden falen.
recovery-key-sheet-keep-away = Iedereen die deze sleutel heeft, kan het archief openen: bewaar hem op een veilige plek, niet bij het archief.
recovery-key-sheet-keep = Iedereen die deze sleutel heeft, kan het archief openen: bewaar hem op een veilige plek.
recovery-key-copied = Gekopieerd. Plak hem op een veilige plek voordat je iets anders kopieert.
recovery-key-no-clipboard = Kan het klembord niet bereiken. Selecteer de sleutel en kopieer hem.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } herstelsleutel.txt
recovery-key-saved = Opgeslagen in { $path }. Bewaar het bestand ergens anders dan naast het archief.
recovery-key-saving = Herstelsleutel opslaan
recovery-key-printed = Naar de printer verzonden. Bewaar de pagina op een veilige plek.
recovery-key-title = Je herstelsleutel
recovery-key-description = Hiermee open je { $name } als alle andere ontgrendelmethoden falen. BeeZip toont hem deze ene keer en bewaart hem niet.
recovery-key-copy = Kopiëren
recovery-key-save = Opslaan…
recovery-key-print = Afdrukken…
recovery-key-keep-hint = Iedereen die hem heeft, kan het archief openen. Bewaar hem niet bij het archief: op papier, of in een wachtwoordbeheerder.
recovery-key-noted = Ik heb hem opgeschreven

## Signing a .bhive.

sign-title = { $name } ondertekenen
sign-description = Een handtekening laat zien wie de inhoud heeft gemaakt, en dat er sindsdien niets is gewijzigd. Als je wijzigt wie het kan openen, blijven de handtekeningen behouden; als je de bestanden wijzigt, vervallen ze.
sign = Ondertekenen
sign-its-signatures = De handtekeningen
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Handtekening van { $signer } verwijderen ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Je sleutels die het al hebben ondertekend: { $names }.

job-adding-contact = Toevoegen van { $name } aan je contactpersonen

## A .bhive's signatures.

signature-status-valid = Geldig
signature-status-changed = Komt niet overeen: het archief is gewijzigd nadat het is ondertekend
signature-status-unknown-algorithm = Kan niet worden gecontroleerd: een algoritme dat BeeZip niet kent
signature-status-not-checked = Kan niet worden gecontroleerd
contact-added = { $name } is een contactpersoon
contact-added-body = Bij hun handtekeningen staat voortaan hun naam.
contact-adding = Contactpersoon toevoegen
contact-name = Naam van de contactpersoon
contact-name-placeholder = Naam
contact-add = Toevoegen aan contactpersonen
signature-check-certificate = Het systeem vertrouwt dit certificaat niet. Controleer de vingerafdruk, { $fingerprint }, bij de ondertekenaar, telefonisch of persoonlijk, voordat je deze persoon toevoegt.
signature-check-fingerprint = Controleer de vingerafdruk bij de ondertekenaar, telefonisch of persoonlijk, voordat je deze persoon toevoegt.
signatures-title = Handtekeningen op { $name }
signature-signed-by = Ondertekend door
signature-certificate-for = Certificaat voor
signature-as-certificate-says = { $subject }, volgens het certificaat
signature-status = Status
signature-known = Bekend
signature-not-known = Nee: niet je eigen sleutel, niet die van een contactpersoon en geen certificaat dat het systeem vertrouwt
signature-fingerprint = Vingerafdruk
signature-certificate-fingerprint = Vingerafdruk van het certificaat
signature-issued-by = Verleend door
signature-algorithm = Algoritme
signature-algorithm-post-quantum = { $name }, post-quantum
signature-signed-at = Ondertekend op
signature-claimed = { $time }, volgens de ondertekenaar: niet bewezen
signature-note = Notitie
# { $note } comes from the engine, in English.
signature-cant-add = Het kan niet worden toegevoegd aan je contactpersonen: { $note }.
signature-untrusted = Het systeem vertrouwt dit certificaat niet. Controleer de vingerafdruk bij de ondertekenaar voordat je vertrouwt wat die heeft ondertekend.
signature = Handtekening
signature-line-certificate-for = certificaat voor { $subject }
signature-details = Details…

job-adding-recovery-data = Toevoegen van herstelgegevens aan { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } lijkt beschadigd. De herstelgegevens kunnen het misschien herstellen.
damage-looks-because = { $name } lijkt beschadigd: { $message }. De herstelgegevens kunnen het misschien herstellen.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Wat niet kan worden hersteld, gaat verloren: { $message }.
damage-reads-in-full = Elk item is nog volledig leesbaar.
damage-uncovered = { $name } is beschadigd op een plek die de herstelgegevens niet dekken.
damage-uncovered-because = { $name } is beschadigd op een plek die de herstelgegevens niet dekken: { $message }.
damage = Schade
repair-button = Repareren…
damage-has-recovery-data = Het heeft herstelgegevens, die het misschien kunnen herstellen.
recovery-remove-question = De herstelgegevens verwijderen uit { $name }?
recovery-remove-body = BeeZip schrijft het archief opnieuw zonder herstelgegevens, zoals bij compacteren. Repareren kan schade eraan daarna niet herstellen.
recovery-none = Geen
recovery-add-button = Herstelgegevens toevoegen…
recovery-remove-hint = Het archief opnieuw schrijven zonder de herstelgegevens
recovery-remove-button = Verwijderen…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Dit biedt { $mends }; { $before } → { $after }.
recovery-added = Herstelgegevens toegevoegd aan { $name }
recovery-add-title = Herstelgegevens toevoegen aan { $name }
recovery-add-description = Met herstelgegevens kan Repareren beschadigde delen van het archief byte voor byte opnieuw opbouwen. Ze worden aan het eind van het bestand toegevoegd, dus ze vereisen geen wachtwoord, behouden de handtekeningen en voegen geen versie toe.
recovery-adding = Toevoegen…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Het heeft nu herstelgegevens: { $line }. Wat je toevoegt, dekt het hele archief; wat het al heeft, blijft totdat het archief wordt gecompacteerd.
recovery-amount = Hoeveelheid
recovery-amount-hint = Een deel van de grootte van het archief. Meer herstelt meer schade, en maakt het bestand evenveel groter.

## Repairing a damaged .bhive.

repair-no-file = Kies het bestand om te schrijven.
repair-same-file = Kies een ander bestand, of herstel het ter plaatse.
repair-lost = { $count ->
    [one] { $count } deel had meer schade dan de herstelgegevens kunnen herstellen, en is gelaten zoals het was: de bestanden met bytes op die plek kunnen niet worden gelezen.
   *[other] { $count } delen hadden meer schade dan de herstelgegevens kunnen herstellen, en zijn gelaten zoals ze waren: de bestanden met bytes op die plekken kunnen niet worden gelezen.
}
repair-cut-short = Een bewerking ervan was onderbroken: het herstelde archief is teruggezet naar versie { $version }, de laatste volledige ({ $before } → { $after }).
repair-nothing-mended = Niets in { $name } kon worden hersteld.
repair-nothing-needed = Niets in { $name } hoefde te worden hersteld.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = { $rebuilt } opnieuw opgebouwd, byte voor byte.
repair-mended-where-it-is = { $name } is ter plaatse hersteld.
repair-title = { $name } repareren
repair-showing = Het herstelde archief weergeven
repair-open-it = Openen
repair-mended-archive-label = Het herstelde archief:
repair-description = BeeZip controleert het archief aan de hand van de herstelgegevens en bouwt wat beschadigd is byte voor byte opnieuw op.
repair-repairing = Repareren…
repair = Repareren
repair-mended-archive = Hersteld archief
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Ernaast, als { $name }
repair-to-file = Naar een ander bestand
repair-the-mended-archive = Het herstelde archief
repair-in-place = { $name } overschrijven, ter plaatse
repair-failing-disk = Op een schijf die het begeeft, is een nieuw bestand op een andere plek veiliger.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Geannuleerd. Bestanden die al werden geschreven, zijn verwijderd.
job-cancelled = Geannuleerd.
# A line in a job's copied log.
job-log-warning = Waarschuwing: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Zou { $count } item in { $name } wijzigen
   *[other] Zou { $count } items in { $name } wijzigen
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } bestand toegevoegd
   *[other] { $count } bestanden toegevoegd
}
edit-replaced = { $count ->
    [one] { $count } item vervangen
   *[other] { $count } items vervangen
}
edit-removed = { $count ->
    [one] { $count } item verwijderd
   *[other] { $count } items verwijderd
}
edit-renamed = { $count ->
    [one] { $count } item hernoemd
   *[other] { $count } items hernoemd
}
# The last part was added files.
edit-done-to = { $parts } aan { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } in { $name }
# The last part was removed entries.
edit-done-from = { $parts } uit { $name }
edit-nothing = Niets gewijzigd in { $name }
edit-unchanged = { $count ->
    [one] { $count } bestand ongewijzigd
   *[other] { $count } bestanden ongewijzigd
}
edit-in-place = ter plaatse opgeslagen
edit-copied = { $count ->
    [one] { $count } item gekopieerd zoals het was
   *[other] { $count } items gekopieerd zoals ze waren
}
edit-recompressed = { $count ->
    [one] { $count } item opnieuw gecomprimeerd
   *[other] { $count } items opnieuw gecomprimeerd
}
edit-skipped = { $count ->
    [one] { $count } bestand overgeslagen
   *[other] { $count } bestanden overgeslagen
}
edit-unencrypted = { $count ->
    [one] { $count } nieuw bestand niet versleuteld
   *[other] { $count } nieuwe bestanden niet versleuteld
}
summary-volumes = { $count ->
    [one] { $count } volume
   *[other] { $count } volumes
}
summary-extract-would = { $count ->
    [one] Zou { $count } item uitpakken naar { $dest }
   *[other] Zou { $count } items uitpakken naar { $dest }
}
summary-skipped = { $count } overgeslagen
summary-renamed = { $count } hernoemd
summary-extracted = { $count ->
    [one] { $count } bestand, { $size }, uitgepakt naar { $dest }
   *[other] { $count } bestanden, { $size }, uitgepakt naar { $dest }
}
summary-create-would = { $count ->
    [one] Zou { $count } item toevoegen
   *[other] Zou { $count } items toevoegen
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] { $what } geschreven: { $count } bestand, { $before } gecomprimeerd tot { $after } ({ $ratio })
   *[other] { $what } geschreven: { $count } bestanden, { $before } gecomprimeerd tot { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } item is in orde ({ $size } gelezen)
   *[other] Alle { $count } items zijn in orde ({ $size } gelezen)
}
summary-versions = { $count ->
    [one] { $count } versie
   *[other] { $count } versies
}
summary-versions-cut-short = { $count ->
    [one] { $count } versie; de laatste bewerking is onderbroken
   *[other] { $count } versies; de laatste bewerking is onderbroken
}
summary-compacted = { $count ->
    [one] { $name } gecompacteerd, { $count } versie behouden
   *[other] { $name } gecompacteerd, { $count } versies behouden
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Herstelgegevens toegevoegd aan { $name }: { $mends }
summary-convert-would = { $count ->
    [one] Zou { $count } item schrijven
   *[other] Zou { $count } items schrijven
}
summary-converted = { $count ->
    [one] { $what } geschreven: { $count } bestand, { $before } naar { $after }
   *[other] { $what } geschreven: { $count } bestanden, { $before } naar { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } item dat het niet kan bevatten, is weggelaten
   *[other] { $text }; { $count } items die het niet kan bevatten, zijn weggelaten
}
summary-opened = { $path } geopend
summary-wrote = { $path } geschreven
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } ontgrendelmethode, allemaal post-quantum
       *[other] { $count } ontgrendelmethoden, allemaal post-quantum
    }
    [some] { $count ->
        [one] { $count } ontgrendelmethode, deels klassiek
       *[other] { $count } ontgrendelmethoden, deels klassiek
    }
   *[none] { $count ->
        [one] { $count } ontgrendelmethode
       *[other] { $count } ontgrendelmethoden
    }
}
summary-signatures = { $count ->
    [0] Nu geen handtekeningen
    [one] Nu { $count } handtekening
   *[other] Nu { $count } handtekeningen
}
summary-folders = { $count ->
    [one] { $count } map geopend
   *[other] { $count } mappen geopend
}
summary-projfs-on = Projected File System van Windows: aan
summary-projfs-off = Projected File System van Windows: uit
summary-projfs-restart_needed = Projected File System van Windows: aan zodra Windows opnieuw is opgestart
summary-projfs-unsupported = Projected File System van Windows: hier niet beschikbaar
summary-enabled-on = Het Projected File System van Windows is ingeschakeld
summary-enabled-restart_needed = Het Projected File System van Windows is ingeschakeld: het werkt zodra Windows opnieuw is opgestart
summary-enabled-declined = Het Projected File System van Windows is niet ingeschakeld: Windows heeft geen toestemming gekregen
summary-key-made = { $name } gemaakt ({ $fingerprint })
summary-key-added = { $name } toegevoegd ({ $fingerprint })
summary-key-deleted = { $name } verwijderd
summary-key-exported = De sleutel is geëxporteerd
summary-keys = { $count ->
    [one] { $count } sleutel
   *[other] { $count } sleutels
}
summary-certificates = { $count ->
    [one] { $count } certificaat
   *[other] { $count } certificaten
}
job-no-clipboard = Kan het klembord niet bereiken
job-no-clipboard-body = Selecteer in plaats daarvan de tekst van de taak en kopieer die.
job-copy-hint = De titel, het resultaat en het logboek van de taak kopiëren
job-copied = Gekopieerd
job-progress-bytes = { $done } van { $total }
job-progress-entries = { $count ->
    [one] { $done } van { $count } item
   *[other] { $done } van { $count } items
}
job-progress-entries-done = { $count ->
    [one] { $count } item
   *[other] { $count } items
}
job-not-done = Niet voltooid
job-hide-log = Logboek verbergen
job-log = Logboek ({ $count })
job-show-report = Rapport weergeven
job-log-label = { $title }: logboek
job-log-more = { $count ->
    [one] Nog { $count } regel: Kopiëren neemt het hele logboek mee.
   *[other] Nog { $count } regels: Kopiëren neemt het hele logboek mee.
}
jobs-none = Geen taken
jobs-finished = { $count ->
    [one] { $count } voltooide taak
   *[other] { $count } voltooide taken
}
jobs-running = { $count ->
    [one] { $count } taak actief
   *[other] { $count } taken actief
}
jobs = Taken
jobs-resize = Grootte van de takenlijst wijzigen
jobs-clear = Voltooide wissen
jobs-hide = Verbergen
jobs-show = Weergeven
jobs-list = Takenlijst

## The report of an extraction that met unsafe entries.

report-title = Items die niet zijn uitgepakt zoals ze zijn opgeslagen
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Overgeslagen ({ $count })
report-renamed = Hernoemd ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = werd
report-empty = Het rapport is leeg.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Er is niets geschreven. Wat niet kan worden hersteld, gaat verloren; uitpakken levert nog steeds elk bestand op dat de schade niet raakt.
job-window-not-extracted = Niet uitgepakt: het is gewijzigd nadat het is ondertekend.
job-window-changed-title = { $name } is gewijzigd nadat het is ondertekend
job-window-dont-extract = Niet uitpakken
job-window-extract-anyway = Toch uitpakken
job-window-changed-warning = Wat je uitpakt, is misschien niet wat de ondertekenaar heeft gemaakt.
job-window-already-there = { $name } bestaat al
job-window-skip = Overslaan
job-window-keep-both = Beide behouden
job-window-replace = Vervangen
job-window-add-to-it = Eraan toevoegen
job-window-add-to-it-hint = “Eraan toevoegen” voegt de bestanden eraan toe en vraagt wat er moet gebeuren met bestanden die er al in staan.
job-window-keep-both-hint = “Beide behouden” schrijft { $name } ernaast.
# How long a job has left: "2 min left".
job-time-left = Nog { $time }
job-window-open-folder = Map openen
job-window-skipped = Overgeslagen: het archief is gelaten zoals het was.
job-window-done = Gereed
job-window-cancelled = Geannuleerd
job-window-failed = { $title } is mislukt
job-window-some-failed = Gereed, { $failed } van { $count } mislukt
# Which step runs: "2 of 3".
job-window-position = { $position } van { $count }
job-window-results = Resultaten

## Password and overwrite prompts.

password-needed = Wachtwoord vereist
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” is versleuteld.
password-this-job = BeeZip gebruikt het alleen voor deze taak en slaat het nooit op.
overwrite-Replace = Vervangen
overwrite-ReplaceAll = Alles vervangen
overwrite-Skip = Overslaan
overwrite-SkipAll = Alles overslaan
overwrite-Rename = Beide behouden
overwrite-already-in = { $name } staat al in { $archive }
overwrite-exists = Er bestaat al een bestand met deze naam
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “Vervangen” zet het nieuwe bestand op de plaats van het bestaande; “Beide behouden” voegt het toe onder een nieuwe naam, zoals “naam (1).txt”.
overwrite-extracting-hint = “Beide behouden” pakt het uit onder een nieuwe naam, zoals “naam (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = alle
bench-cell-all-threads = { $cell }, alle threads
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } thread
   *[other] { $cell }, { $count } threads
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Weergegeven snelheid
bench-compression-speed = Compressiesnelheid
bench-decompression-speed = Decompressiesnelheid
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 thread · ■ enkele threads · ◆ alle threads
bench-empty = Elke cel verschijnt hier zodra die klaar is.
bench-axis-compression = Compressiesnelheid, MB/s (logaritmische schaal)
bench-axis-decompression = Decompressiesnelheid, MB/s (logaritmische schaal)
bench-axis-size = Grootte na compressie (kleiner is hoger)
bench-tip-size = { $percent } van de grootte ({ $size })
bench-tip-compressing = Comprimeren: { $speed }, { $memory } geheugen
bench-tip-decompressing = Decomprimeren: { $speed }, { $memory } geheugen
bench-results = Benchmarkresultaten
bench-codec = Codec
bench-compressing = Comprimeren
bench-decompressing = Decomprimeren
bench-memory-compressing = Geheugen bij comprimeren
bench-memory-decompressing = Geheugen bij decomprimeren
bench-time = Tijd
# { $error } comes from the engine, in English.
bench-cell-failed = Mislukt: { $error }
bench-grid-default = De gangbare codecs en niveaus (ongeveer 10 seconden)
bench-grid-full = Elke codec op elk niveau (een paar minuten)
bench-grid-threads = zstd en xz op 1, 4 en alle threads (64 MB, ongeveer een minuut)
bench = Benchmark
bench-pick-title = Benchmark op een bestand
bench-description = Elke codec comprimeert en decomprimeert testdata in het geheugen. Er wordt niets geschreven.
bench-sample = Testdata
bench-sample-own = Die van BeeZip: 8 MB tekst, JSON, code, binaire tabellen en willekeurige bytes
bench-sample-file = Een bestand, gelezen als 16 stukken verspreid over het bestand
bench-file = Bestand
bench-cells-label = Cellen
bench-cancelled = { $cells ->
    [one] Geannuleerd na { $cells } cel, { $secs } s.
   *[other] Geannuleerd na { $cells } cellen, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } cel in { $secs } s, op { $cpus } logische CPU's.
   *[other] { $cells } cellen in { $secs } s, op { $cpus } logische CPU's.
}
bench-failed = { $count } mislukt.
bench-cell-of = Cel { $cell } van { $count }: { $current }
bench-preparing = Testdata voorbereiden…

## About BeeZip, and the update banner.

about-notices-failed = De kennisgevingen kunnen niet worden geladen. THIRD_PARTY_NOTICES.md staat naast BeeZip.exe.
about-loading = Laden…
about-checking = Controleren…
about-up-to-date = BeeZip { $version } is de nieuwste versie.
about-available-download = BeeZip { $version } is beschikbaar: download het via de banner onder de tabbladen.
about-available-install = BeeZip { $version } is beschikbaar: installeer het via de banner onder de tabbladen.
about-store = De Microsoft Store houdt deze kopie van BeeZip up-to-date.
about-check = Controleren op updates
about-update-check = Updatecontrole
about-title = Over BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile }-build.
about-version-commit = BeeZip { $version }, { $platform }, { $profile }-build, commit { $commit }.
about-license = Gelicentieerd onder MIT of Apache-2.0, naar keuze.
about-formats = Indelingen
about-read = Lezen
about-encrypt = Versleutelen
about-codecs = Codecs: { $codecs }. Elke indeling kan worden gesplitst in volumes (“a.zip.001”…), en een gesplitst archief gaat open vanuit elk van de delen.
about-notices = Kennisgevingen van derden
update-downloading-share = Downloaden… { $share }
update-downloading = Downloaden…
update-waiting = { $count ->
    [one] Wachten tot een taak klaar is…
   *[other] Wachten tot { $count } taken klaar zijn…
}
update-installing = Installeren; BeeZip wordt opnieuw gestart…
update-available = BeeZip { $version } is beschikbaar.
update-whats-new = Wat is er nieuw
update-download = Downloaden
update-when-jobs-finish = Bijwerken als de taken klaar zijn
update-and-restart = Bijwerken en opnieuw starten

## Copy as CLI.

cli-no-clipboard = Kan het klembord niet bereiken. Selecteer de regel hierboven en kopieer die.
cli-copy-hint = De beezip-opdracht kopiëren die hetzelfde doet
cli-copy = Kopiëren als CLI
cli-password-left-out = Het wachtwoord is weggelaten; de opdracht vraagt erom.

## The preview pane.

preview-too-big = Deze afbeelding is groter dan 16 MB, te groot voor een voorbeeld. Pak hem uit om hem te openen.
preview-cancelled = Het voorbeeld is geannuleerd.
preview-first-64k = De eerste 64 kB worden weergegeven.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Sommige bytes waren geen UTF-8 en worden weergegeven als �.
preview-load-more = Meer laden
preview-sha256-no-clipboard = Selecteer in plaats daarvan de SHA-256 en kopieer die.
preview-copy-sha256 = De SHA-256 kopiëren
preview-copy-sha256-hint = De SHA-256 van het bestand kopiëren
preview-select = Selecteer een bestand om er een voorbeeld van te zien.
preview-solid = Dit archief is solide: voor een voorbeeld van een bestand wordt alles gedecodeerd wat ervoor in hetzelfde blok is opgeslagen, en dat kan even duren.
preview-files = Voorbeelden weergeven

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Opdrachten
palette-placeholder = Typ een opdracht of actie…
palette-no-match = Geen overeenkomende opdracht.
# The list of what matches what was typed, for screen readers.
palette-matches = Suggesties
form-no-arguments = Deze opdracht heeft geen argumenten.
form-choose = Kiezen…
form-default = Standaard
form-one-per-line = Eén per regel

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dubbelklik voor de standaardbreedte)
splitter-hint-height = { $label } (dubbelklik voor de standaardhoogte)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Opent archieven, post-quantum (age1pq1…)
key-kind-classic = Opent archieven, klassiek (age1…), voor oudere age-programma's
key-kind-signing = Ondertekent archieven (bzsig1…)
key-kind-short-post-quantum = Opent archieven, post-quantum
key-kind-short-classic = Opent archieven, klassiek
key-kind-short-signing = Ondertekent archieven
key-kind-short-certificate = Certificaat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, verleend door { $issuer }
contact-certificate-self = { $who }, zelfondertekend
contact-certificate-until = { $text }, geldig tot { $day }
contact-certificate-expired = { $text }, verlopen op { $day }
keys-sealed-windows = Persoonlijke sleutels worden door Windows verzegeld bewaard voor je account, en verlaten deze pc nooit, tenzij je er een back-up van maakt.
keys-sealed-macos = Persoonlijke sleutels worden bewaard in je inlogsleutelhanger, en verlaten deze Mac nooit, tenzij je er een back-up van maakt.
keys-sealed-other = Persoonlijke sleutels worden bewaard in bestanden die alleen jij kunt lezen, zoals age en ssh dat ook doen.
keys-no-clipboard-body = Klik op het venster en probeer het opnieuw.
keys-backup-title = Back-up maken van { $name }
keys-backup-description = Iedereen die dit heeft, kan openen wat de sleutel opent, of namens jou ondertekenen. Bewaar het offline, op een veilige plek.
keys-private-copied = De persoonlijke sleutel is gekopieerd
keys-certificate-copied = Het certificaat van { $name } is gekopieerd
keys-public-copied = De openbare sleutel van { $name } is gekopieerd
keys-show-private-question = De persoonlijke sleutel van { $name } weergeven?
keys-show-private-body = { $signing ->
    [yes] Iedereen die hem heeft, kan openen wat hij opent, of namens jou ondertekenen.
   *[no] Iedereen die hem heeft, kan openen wat hij opent.
}
keys-show-it = Weergeven
keys-delete-own-signing = Je kunt dan niet meer ondertekenen met deze sleutel.
keys-delete-own = Archieven die alleen deze sleutel opent, kunnen dan niet meer worden geopend.
keys-delete-contact = Archieven die je maakt, bieden deze contactpersoon dan niet meer aan.
keys-delete-question = { $name } verwijderen?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, toegevoegd op { $date }
# { $reason } comes from the system, in English.
keys-refused = Herkent de handtekeningen; archieven kunnen er niet voor worden versleuteld: { $reason }
keys-copy-certificate = Certificaat van { $name } kopiëren
keys-copy-public = Openbare sleutel van { $name } kopiëren
keys-copy-certificate-hint = Het certificaat kopiëren (PEM)
keys-copy-public-hint = De openbare sleutel kopiëren, om te delen
keys-backup-hint = De persoonlijke sleutel weergeven, voor een back-up
keys-backup = Back-up…
keys-delete-name = { $name } verwijderen
keys-ready = { $name } is klaar
keys-ready-signing = Kies de sleutel onder Ondertekenen met.
keys-ready-share = Deel de openbare sleutel, zodat anderen voor jou kunnen versleutelen.
keys-make = Een sleutel maken
keys-name-placeholder = Een naam, zoals Werk
keys-what-for = Waarvoor die dient
keys-make-button = Maken
keys-add = Een sleutel of certificaat toevoegen
filter-keys-certificates = Sleutels en certificaten
keys-one-of-yours = { $name } is een van je sleutels
keys-add-hint = Een openbare sleutel (age1…, age1pq1…, bzsig1…) of het certificaat van iemand (.cer, .crt, .der, .pem) wordt een contactpersoon; een persoonlijke sleutel wordt van jou.
keys-whose = Van wie die is
keys-paste-instead = In plaats daarvan plakken
keys-key = Sleutel
keys-paste-placeholder = Plak hier de sleutel of het certificaat
keys-from-file = Uit een bestand…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Kan versleutelen en ondertekenen
certificate-can-encrypt = Kan versleutelen
certificate-can-sign = Kan ondertekenen
certificate-cant = Kan niet worden gebruikt
certificate-key-software = de persoonlijke sleutel staat hier
certificate-key-smart-card = de persoonlijke sleutel staat op een smartcard
certificate-key-tpm = de persoonlijke sleutel staat in de TPM
certificate-key-file = de persoonlijke sleutel staat in een bestand
certificate-no-key = geen persoonlijke sleutel hier
certificate-untrusted = niet vertrouwd door het systeem
certificate-expired = verlopen
certificates-list-failed = Kan de certificaten niet weergeven: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Geen enkel certificaat in Persoonlijk of Andere personen kan versleutelen of ondertekenen.
certificates-none-macos = Geen enkel certificaat in je sleutelhanger kan versleutelen of ondertekenen.
certificates-none-other = In Linux komen certificaten uit bestanden: kies er een onder Personen en sleutels.
certificates-title = Certificaten
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Verleend door { $issuer }, { $algorithm }, geldig tot { $date }
certificate-line-store = Verleend door { $issuer }, { $algorithm }, geldig tot { $date }, in { $store }
certificate-store-other-people = Andere personen
certificate-store-personal = Persoonlijk
certificate-cant-encrypt = Kan niet versleutelen: { $reason }
keys-yours = Je sleutels
# { $sealed } says where the private keys are kept.
keys-yours-description = Sleutels waarvoor archieven kunnen worden versleuteld, en sleutels die ze ondertekenen. { $sealed }
keys-list-failed = Kan je sleutels niet weergeven: { $error }
keys-none = Nog geen sleutels.
keys-contacts = Contactpersonen
keys-contacts-description = Openbare sleutels en certificaten van anderen, op naam, om voor te versleutelen en om hun handtekeningen te herkennen.
keys-no-contacts = Nog geen contactpersonen.
certificates-description = De certificaten van het systeem die archieven kunnen versleutelen of ondertekenen.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = pad gaat via .. uit het doel
skip-reason-outside-dest = pad buiten het doel
skip-reason-links-disabled = koppelingen uitgeschakeld
skip-reason-link-outside = koppeling naar buiten het doel
skip-reason-link-target-missing = doel van koppeling ontbreekt
skip-reason-invalid-path = ongeldig pad
skip-reason-unsupported = niet ondersteund
skip-reason-unreadable = onleesbaar
skip-reason-exists = bestaat al
skip-reason-not-newer = niet nieuwer
skip-reason-blocked = geblokkeerd
skip-reason-link-failed = koppeling mislukt
