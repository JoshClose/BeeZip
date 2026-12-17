# BeeZip's app, in Swedish (sv).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (sv): the words this translation uses throughout.
# archive → arkiv
# entry → post (plural: poster)
# item (a file or folder, as Explorer counts them) → objekt
# file → fil
# folder → mapp
# extract → extrahera (as Explorer's "Extrahera alla")
# compress → komprimera
# add → lägga till
# open → öppna
# test → testa
# convert → konvertera
# repair → reparera
# mend → laga (damage: "laga skador"); a mended archive is "lagat"
# rebuild (damaged parts) → återskapa
# damaged place → skadat ställe (plural: skadade ställen)
# recovery data → återställningsdata (definite: återställningsdatan)
# recovery key → återställningsnyckel
# password → lösenord
# key → nyckel
# public key → offentlig nyckel
# private key → privat nyckel
# signing key → signeringsnyckel
# contact → kontakt
# certificate → certifikat
# certificate's subject → certifikatets ämne
# issued by → utfärdat av
# fingerprint → fingeravtryck
# signature / sign → signatur / signera
# signer → signerare
# encrypt / encrypted → kryptera / krypterad
# unlock → låsa upp
# way in → åtkomstväg (plural: åtkomstvägar)
# post-quantum / classic → kvantsäker / klassisk
# overwrite → skriva över; replace → ersätta
# skip → hoppa över
# job → jobb (job window → jobbfönster)
# version → version
# compact → kompaktera
# cut short (an edit) → avbruten
# cut back (to a version) → återställa (till version …)
# in place → på plats
# damaged / damage → skadad / skada
# settings → inställningar (Windows' and BeeZip's page: Inställningar)
# preview → förhandsgranskning; to preview → förhandsgranska
# preview pane → förhandsgranskningsfönster
# right-click menu → snabbmeny
# Explorer → Utforskaren
# open as a folder → öppna som mapp
# put in archive → lägga i arkivet
# mark of the web → nedladdningsmarkering (Mark of the Web)
# volume (of a split archive) → volym
# split (archive) → uppdelat (uppdelat arkiv)
# compression level → komprimeringsnivå, nivå
# solid → solid (a solid archive: solitt arkiv)
# tab → flik
# This PC → Den här datorn
# security key → säkerhetsnyckel
# PIN → PIN-kod
# Projected File System → Windows Projected File System (as Windows-funktioner lists it)
# clipboard → Urklipp
# codec → codec (plural: codecs)
# benchmark → prestandatest
# turn on / off → aktivera / inaktivera
# KiB, MiB, GiB, TiB, PiB → kB, MB, GB, TB, PB (as Explorer shows sizes); B → byte
# Ctrl, Del, Backspace → Ctrl, Delete, Backsteg
# recovery record (RAR's) → återställningsinformation
# Address: "du". Quotation marks: ”…”, for names and quoted text. Buttons and dialogs are named
# without quotes, marked by their capital ("Om du väljer Behåll …"), as Microsoft's Swedish does.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip hittade det inte.
error-UnsupportedFormat = BeeZip kan inte öppna den här typen av fil.
error-UnsupportedOperation = BeeZip kan inte göra det med det här arkivet.
error-PasswordRequired = Det krävs ett lösenord.
error-WrongPassword = Lösenordet är fel.
error-Corrupt = Arkivet är skadat.
error-OutsideSandbox = Det ligger utanför de mappar som BeeZip får skriva till här.
error-KeyRequired = Det är krypterat, och inget här kan öppna det.
error-SignatureRequired = Det är inte signerat av den signerare som krävs.
error-Conflict = Något finns redan där.
error-LimitExceeded = Det överskrider en av BeeZips gränser.
error-Cancelled = Avbrutet.
error-BackendUnavailable = Något som BeeZip behöver för det här är inte tillgängligt.
error-Io = Det gick inte att läsa eller skriva en fil.
error-Unsafe = Vissa poster utelämnades: det var inte säkert att extrahera dem.
error-InvalidArgs = BeeZip ombads göra något som inte går.
error-Internal = Något gick fel i BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } skadad post ({ $what })
   *[other] { $count } skadade poster ({ $what })
}
error-already-exists = `{ $path }` finns redan
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } osäker post hoppades över
   *[other] { $count } osäkra poster hoppades över
}; { $files ->
    [one] { $files } fil extraherades till { $dest }
   *[other] { $files } filer extraherades till { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` extraherades inte: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arkivet har återställningsdata som kanske kan laga det: { $command }
error-recovery-mends = { $error }. Det är skadat på { $places ->
    [one] { $places } ställe
   *[other] { $places } ställen
} ({ $size }), och återställningsdatan kan laga det: { $command }
error-recovery-mends-itself = { $error }. Själva återställningsdatan är skadad på { $places ->
    [one] { $places } ställe
   *[other] { $places } ställen
}, och återställningsdatan kan laga det: { $command }
error-recovery-too-much = { $error }. Det är skadat på { $places ->
    [one] { $places } ställe
   *[other] { $places } ställen
} ({ $size }), och det är mer än återställningsdatan kan laga (upp till { $most } ställen, eller { $run } i följd), så den kan inte laga det
error-recovery-too-much-itself = { $error }. Själva återställningsdatan är skadad på { $places ->
    [one] { $places } ställe
   *[other] { $places } ställen
}, och det är mer än återställningsdatan kan laga (upp till { $most } ställen, eller { $run } i följd), så den kan inte laga det
error-recovery-no-damage = { $error }. Återställningsdatan hittar inga skador i det som den täcker, så den kan inte laga det här

## The welcome screen, shown with no archive open.

welcome-drop-here = Släpp filer här
welcome-drop-to-open = Släpp för att öppna
welcome-intro = Släpp ett arkiv för att bläddra i det, eller filer och mappar för att packa dem i ett nytt. BeeZip läser zip, 7z, RAR, tar och komprimerade filer, även uppdelade arkiv.
welcome-open = Öppna arkiv…
welcome-open-as-folder = Öppna som mapp…
welcome-open-as-folder-title = Visa ett arkiv som en mapp som alla program kan använda
welcome-new = Nytt arkiv…
welcome-settings = Inställningar
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K visar alla kommandon.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Vill du öppna arkiv med BeeZip?
default-app-choose = Välj BeeZip…
default-app-not-now = Inte nu
default-app-close = Stäng
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = I Windows kan du välja BeeZip för varje typ som du använder, på BeeZips sida i Inställningar.
default-app-windows-settings = I Windows kan du välja BeeZip för varje typ som du använder, under Inställningar → Appar → Standardappar.
default-app-other = BeeZip blir appen för zip, 7z, tar och de andra arkiv som BeeZip läser.
default-app-macos = BeeZip blir appen för zip, 7z, tar och de andra arkiv som BeeZip läser. macOS kan be dig att bekräfta.
default-app-choosing = Väljer BeeZip
default-app-another = En annan app

opening-title = Öppna arkiv
opening-description = { $platform ->
    [windows] Appen som Utforskaren öppnar varje typ av arkiv med.
    [macos] Appen som Finder öppnar varje typ av arkiv med.
   *[other] Appen som din filhanterare öppnar varje typ av arkiv med.
}
opening-now = Nu
opening-checking = Kontrollerar…
opening-check-failed = Det gick inte att kontrollera: { $error }
opening-unknown = Systemet anger inte vilken app som öppnar varje typ.
opening-windows-asks = Windows frågar
opening-no-app = Ingen app
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip från Microsoft Store
opening-copy-in = BeeZip i { $folder }
opening-another-copy = En annan kopia av BeeZip
opening-no-types = Inga typer än
opening-not-installed = Den här kopian av BeeZip är inte installerad, så den rör inte filtyperna.
opening-default-apps = Standardappar
opening-default-apps-title = BeeZips sida i Inställningar i Windows, där du väljer BeeZip för varje typ
opening-with-beezip = Öppna arkiv med BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Inställningar
settings-description = Ändringar sparas medan du gör dem.
settings-created-later = (skapas när du ändrar en inställning)
settings-open-config = Öppna config.toml
settings-opening-config = Öppnar config.toml
settings-show-in-folder = Visa i mapp
settings-showing-config = Visar config.toml
settings-done = Klar
settings-load-failed = Det gick inte att läsa inställningarna: { $error }
settings-config-broken = config.toml kan inte användas, så BeeZip använder standardvärdena tills filen har rättats. Om du ändrar en inställning här rättas filen, så länge den fortfarande är giltig TOML.
settings-paths-none = Inga

settings-appearance = Utseende
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] System följer det ljusa eller mörka läget i macOS.
    [linux] System följer systemets ljusa eller mörka läge.
   *[windows] System följer det ljusa eller mörka läget i Windows.
}
theme-system = System
theme-light = Ljust
theme-dark = Mörkt

settings-language = Språk
settings-language-system = { $platform ->
    [macos] Samma som macOS ({ $name })
    [linux] Samma som systemet ({ $name })
   *[windows] Samma som Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Appen, dess jobbfönster, Utforskarens meny och förhandsgranskningsfönstret. Kommandoraden förblir på engelska.
   *[other] Appen. Kommandoraden förblir på engelska.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Översatt av Claude (AI).
settings-language-correct = Föreslå en rättelse
settings-language-pseudo = Pseudospråk, för testning

settings-extracting = Extrahering
settings-extract-overwrite = En fil finns redan där
overwrite-ask = Fråga
overwrite-always = Ersätt den
overwrite-newer = Ersätt den om arkivets kopia är nyare
overwrite-rename = Behåll båda och byt namn på den nya
overwrite-never = Behåll den befintliga filen
settings-links = Länkar
settings-links-hint = Av: ett arkivs symboliska och hårda länkar hoppas över.
settings-links-check = Skapa de länkar som ett arkiv innehåller
settings-motw = Nedladdningsmarkering
settings-motw-hint = { $platform ->
    [macos] macOS kontrollerar en app som är markerad som nedladdad från internet innan den öppnas första gången.
   *[other] Windows varnar innan filer som är markerade som nedladdade från internet öppnas.
}
settings-motw-all = { $platform ->
    [macos] Behåll den på de extraherade filerna, som Arkivverktyg gör
   *[other] Behåll den på de extraherade filerna, som Utforskaren gör
}
settings-motw-none = Utelämna den
settings-names = Namnkodning
settings-names-hint = För namn som ett arkiv lagrar som byte: zip-filer utan UTF-8-flaggan och tar-arkiv. Varje flik kan välja sin egen.
settings-threads = Trådar
settings-extract-threads-hint = För zip och xz. 0 betyder en per kärna; 1 använder en.

settings-editing = Redigering
settings-editing-description = När filer läggs till i ett arkiv, från dialogrutan Lägg till eller med beezip add.
settings-edit-overwrite = En post finns redan där

settings-creating = Skapande
settings-create-threads-hint = 0 betyder en per kärna.
settings-recovery = Återställningsdata
settings-recovery-hint = För nya .bhive-arkiv, från Nytt arkiv och kommandoraden: gör att Reparera kan återskapa skadade delar byte för byte.
settings-codec = Codec för enskilda filer
settings-codec-hint = Det som beezip compress använder när ingen codec anges.

settings-levels = Komprimeringsnivåer
settings-levels-description = { $platform ->
    [windows] Nivån som BeeZip komprimerar med när du inte väljer någon, som från Utforskarens meny eller kommandoraden. Nytt arkiv och Lägg till filer börjar också på den. Lägre går snabbare; högre ger mindre filer. Tills du flyttar ett skjutreglage behåller varje format sin egen standardnivå.
   *[other] Nivån som BeeZip komprimerar med när du inte väljer någon, som från kommandoraden. Nytt arkiv och Lägg till filer börjar också på den. Lägre går snabbare; högre ger mindre filer. Tills du flyttar ett skjutreglage behåller varje format sin egen standardnivå.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = För { $what }.
settings-levels-and = { $first } samt { $second }
settings-levels-files = filer av typen { $list }
settings-levels-streams = { $name }-strömmar
settings-levels-archives = arkiv av typen { $list }
settings-levels-default-of = Standardnivån för { $name } är { $level }.
level-default = { $level } (standard)
level-reset = Återställ { $name } till standardnivån
level-reset-all-title = Återställ till standardvärdena
level-reset-title = Återställ till standardnivån, { $level }

settings-limits = Gränser
settings-limits-description = Det som stoppar zip-bomber och arkiv som skenar iväg. Ett tomt fält återställer gränsen till standardvärdet.
settings-expansion = Expansion
settings-expansion-hint = Hur mycket ett arkiv högst får växa: uppackad storlek delat med packad storlek.
settings-entries = Poster
settings-entries-hint = Det högsta antalet poster som ett arkiv får innehålla.
settings-memory = Avkodarminne
settings-memory-hint = I MB, för varje avkodare.
settings-total = Total storlek
settings-total-hint = Det mesta som ett jobb får packa upp, i byte.
settings-unlimited = Obegränsad

settings-job-windows = Jobbfönster
settings-job-windows-description = Utforskarens meny öppnar ett för varje klick: Extrahera här, Testa arkivet, Lägg till i…
settings-when-done = När det är klart
settings-close-when-done = Stäng fönstret när jobbet har lyckats och inget har hoppats över eller fått nytt namn

settings-store = Microsoft Store
settings-store-description = Microsoft Store håller den här kopian av BeeZip uppdaterad.
settings-store-local-cache = De här inställningarna finns i Store-paketets egen mapp, som Windows tar bort när BeeZip avinstalleras.
settings-updates = Uppdateringar
settings-updates-description = BeeZip frågar GitHub efter den senaste versionen. En uppdatering laddas ned och installeras bara när du klickar på den.
settings-look-for-updates = Sök efter uppdateringar
settings-updates-check = När BeeZip startar, högst en gång om dagen

settings-mcp = MCP-server
settings-mcp-description = För beezip mcp, som AI-assistenter använder. Dess flaggor --root och --read-only går före de här.
settings-mcp-roots = Får skriva under
settings-mcp-roots-hint = En mapp per rad. Utan någon kan assistenter läsa arkiv men inte skriva något.
settings-read-only = Skrivskyddat
settings-read-only-check = Erbjud bara de kommandon som inte skriver

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Utforskarens meny
explorer-description = BeeZips objekt i Utforskarens snabbmeny och BeeZips förhandsgranskning, för ditt Windows-konto.
explorer-menu = Meny
explorer-checking = Kontrollerar…
explorer-only-windows = Utforskarens meny finns bara i Windows.
explorer-check-failed = Det gick inte att kontrollera menyn: { $error }
explorer-installed-top = Installerad: objekt på översta nivån
explorer-installed-submenu = Installerad: en undermeny ”BeeZip”
explorer-installed-modern-dev = Installerad: menyn i Windows 11, som utvecklingspaket
explorer-installed-modern = Installerad: menyn i Windows 11
explorer-from-store = Tillhandahålls av Microsoft Store-paketet
explorer-not-installed = Inte installerad
explorer-other-store = BeeZip från Microsoft Store är också installerat, så Utforskaren visar två BeeZip-menyer. Avinstallera en av dem.
explorer-other-installer = BeeZip från installationsprogrammet eller en portabel kopia har också en meny, så Utforskaren visar två BeeZip-menyer. Avinstallera en av dem, eller ta bort dess meny i dess inställningar.
explorer-install-question = Vill du lägga till BeeZip i Utforskarens snabbmeny?
explorer-install = Installera
explorer-repair-question = Vill du registrera BeeZips meny i Utforskaren igen? Det åtgärdar en meny som har slutat fungera.
explorer-repair = Reparera
explorer-remove-question = Vill du ta bort BeeZip från Utforskarens snabbmeny? De här inställningarna finns kvar till när du installerar den igen.
explorer-remove = Ta bort
explorer-cancel = Avbryt
explorer-layout = Layout
explorer-layout-modern-hint = Windows 11:s egen meny visar alltid en undermeny.
explorer-layout-hint = Av: varje objekt ligger på menyns översta nivå.
explorer-layout-check = Visa objekten i en undermeny ”BeeZip”
explorer-items = Objekt
explorer-items-hint = Arkivobjekten visas bara för arkiv.
explorer-preview = Förhandsgranskningsfönster
explorer-preview-store-hint = Utforskarens förhandsgranskningsfönster (Alt+P) visar vad ett arkiv som du markerar innehåller. Microsoft Store-paketet har alltid sin förhandsgranskning, så när det här är avmarkerat visar fönstret i stället att förhandsgranskning är inaktiverad.
explorer-preview-hint = Utforskarens förhandsgranskningsfönster (Alt+P) visar vad ett arkiv som du markerar innehåller, även där en annan app öppnar den typen.
explorer-preview-check = Visa arkivens innehåll i förhandsgranskningsfönstret
explorer-preview-skipped = { $count ->
    [one] { $types } behåller sin förhandsgranskning från en annan app.
   *[other] { $types } behåller sin förhandsgranskning från en annan app.
}
menu-item-open = Öppna med BeeZip
menu-item-open-folder = Öppna som mapp
menu-item-extract-here = Extrahera här
menu-item-extract-folder = Extrahera till ”a\”
menu-item-extract-to = Extrahera till…
menu-item-test = Testa arkivet
menu-item-close-folder = Stäng (på en öppen mapp)
menu-item-add-zip = Lägg till i ”a.zip”
menu-item-add-bhive = Lägg till i ”a.bhive”
menu-item-add-7z = Lägg till i ”a.7z”
menu-item-add-tar-zst = Lägg till i ”a.tar.zst”
menu-item-compress-to = Komprimera till…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Att öppna det här arkivet med lösenordet kräver { $need } GB minne, mer än hälften av datorns { $total } GB. Andra program kan bli långsammare tills det är klart.
memory-question-ask = Vill du använda så mycket minne?
memory-use = Använd det
memory-dont = Öppna det inte
update-store = Microsoft Store håller den här kopian av BeeZip uppdaterad.
update-not-built = Den här versionen av BeeZip söker inte efter uppdateringar.
update-off = Sökning efter uppdateringar är inaktiverad i Inställningar.
update-portable = En portabel kopia av BeeZip installerar inte uppdateringar: ladda ned den nya versionen från banderollen.
update-none = Det finns ingen uppdatering att installera: sök efter uppdateringar först.
# { $error } is the updater's own message, in English.
update-download-failed = Uppdateringen till { $version } kunde inte laddas ned: { $error }
update-install-failed = Uppdateringen till { $version } kunde inte installeras: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } byte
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
duration-hours = { $h } h { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Tema: { $theme }
# Beside the theme in use now.
palette-current = aktuellt

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatiskt: UTF-8, annars teckentabellen i Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, Västeuropa (850)
encoding-cp852 = DOS, Centraleuropa (852)
encoding-cp866 = DOS, kyrilliska (866)
encoding-cp932 = Japanska, Shift-JIS (932)
encoding-euc-jp = Japanska, EUC-JP
encoding-cp936 = Kinesiska (förenklad), GBK (936)
encoding-gb18030 = Kinesiska (förenklad), GB18030
encoding-cp950 = Kinesiska (traditionell), Big5 (950)
encoding-cp949 = Koreanska (949)
encoding-cp874 = Thailändska (874)
encoding-cp1250 = Windows, Centraleuropa (1250)
encoding-cp1251 = Windows, kyrilliska (1251)
encoding-cp1252 = Windows, Västeuropa (1252)
encoding-cp1253 = Windows, grekiska (1253)
encoding-cp1254 = Windows, turkiska (1254)
encoding-cp1255 = Windows, hebreiska (1255)
encoding-cp1256 = Windows, arabiska (1256)
encoding-cp1257 = Windows, baltiska (1257)
encoding-cp1258 = Windows, vietnamesiska (1258)
encoding-koi8-r = Kyrilliska, KOI8-R
encoding-koi8-u = Kyrilliska, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Kyrilliska (ISO 8859-5)
encoding-iso-8859-7 = Grekiska (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } kan inte läsas: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } jobb körs. Vill du avbryta det och avsluta?
   *[other] { $count } jobb körs. Vill du avbryta dem och avsluta?
}
close-guard-close-question = { $count ->
    [one] { $count } jobb körs. Vill du avbryta det och stänga?
   *[other] { $count } jobb körs. Vill du avbryta dem och stänga?
}
close-guard-quit = Avbryt och avsluta
close-guard-close = Avbryt och stäng
close-guard-keep-working = Fortsätt arbeta

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Läser { $name }
job-adding = Lägger till { $name }
job-deleting = Tar bort { $name }
job-exporting = Exporterar { $name }
job-making = Skapar { $name }

## Buttons many dialogs share.

dialog-done = Klar
dialog-cancel = Avbryt
dialog-close = Stäng
dialog-browse = Bläddra…
dialog-dismiss = Stäng

## A tab's name encoding.

encoding-as-settings = Som i inställningarna
encoding-hint = För namn som ett arkiv lagrar som byte: zip-filer utan UTF-8-flaggan och tar-arkiv. Välj en annan om namnen ser fel ut.
encoding-title = Namnkodning för { $name }
encoding-read-as = Läs namnen som

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Av
recovery-amount-suggested = { $amount } (föreslaget)
# { $run } is a size: "31.2 MiB".
recovery-mends = lagar upp till { $places ->
    [one] { $places } skadat ställe
   *[other] { $places } skadade ställen
}, eller { $run } i följd
recovery-mends-each-part = lagar upp till { $places ->
    [one] { $places } skadat ställe
   *[other] { $places } skadade ställen
}, eller { $run } i följd, i var och en av dess { $parts } delar
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Den senaste redigeringen täcks inte: { $size } skrevs av en BeeZip-version utan återställningsdata.
recovery-no-damage = Inga skador i det som återställningsdatan täcker.
recovery-damaged-own = Skadat på { $count ->
    [one] { $count } ställe
   *[other] { $count } ställen
} i själva återställningsdatan
recovery-damaged = Skadat på { $count ->
    [one] { $count } ställe
   *[other] { $count } ställen
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; återställningsdatan kan laga det.
recovery-damage-too-much = { $where }: mer än återställningsdatan kan laga (upp till { $places ->
    [one] { $places } ställe
   *[other] { $places } ställen
}, eller { $run } i följd).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } block
   *[other] { $count } block
} av själva återställningsdatan
repair-places = { $count ->
    [one] { $count } skadat ställe
   *[other] { $count } skadade ställen
} ({ $size })
repair-places-and-own = { $places } och { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Lagade { $name } på plats: återskapade { $rebuilt }
repair-mended-into = Lagade { $name } och skrev det till { $out }: återskapade { $rebuilt }
repair-couldnt-mend = Det gick inte att laga { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } del med mer skada än dess återställningsdata kan laga lämnades som den var
   *[other] { $count } delar med mer skada än deras återställningsdata kan laga lämnades som de var
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Återställde { $name } till version { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = återställde { $name } till version { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } behövde ingen reparation: återställningsdatan hittar inga skador
repair-not-needed = { $name } behövde ingen reparation

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Lösenord
slot-recovery-key = Återställningsnyckel
slot-public-key = Offentlig nyckel
slot-post-quantum-key = Kvantsäker offentlig nyckel
slot-rsa-certificate = RSA-certifikat
slot-ec-p256 = EC-certifikat eller Den här datorn (P-256)
slot-ec-p384 = EC-certifikat (P-384)
slot-security-key = Säkerhetsnyckel eller Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Den här datorn
way-security-key = Säkerhetsnyckel
way-ec-p256 = EC-certifikat (P-256)

recipient-empty = Klistra in en offentlig nyckel, eller skriv en kontakts namn.
recipient-private-key = Det där är en privat nyckel: alla som har den kan öppna det som den öppnar. Klistra in den offentliga nyckeln (age1…) i stället.
recipient-signing-key = Det där är en signeringsnyckel (bzsig1…): den kontrollerar signaturer, och arkiv kan inte krypteras till den.
recipient-unknown = Varken en offentlig nyckel (age1… eller age1pq1…) eller en kontakts namn.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (din)

protection-only-here-this-pc = Åtkomstvägen Den här datorn fungerar bara på den här datorn. Lägg också till ett lösenord, en återställningsnyckel, en säkerhetsnyckel eller någons nyckel, så att arkivet kan öppnas på andra datorer.
protection-only-here-hello = Windows Hello öppnar det bara på den här datorn. Lägg också till ett lösenord, en återställningsnyckel, en säkerhetsnyckel eller någons nyckel, så att arkivet kan öppnas på andra datorer.
protection-only-here-both = Åtkomstvägarna Den här datorn och Windows Hello fungerar bara på den här datorn. Lägg också till ett lösenord, en återställningsnyckel, en säkerhetsnyckel eller någons nyckel, så att arkivet kan öppnas på andra datorer.
protection-others-could-forge = Alla som kan öppna det här kan också skapa ett arkiv som ditt lösenord öppnar.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Står emot kvantdatorer: varje åtkomstväg är kvantsäker.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Står inte emot kvantdatorer: { $names } använder klassiska nycklar.
   *[other] Står inte emot kvantdatorer: { $names } använder klassiska nycklar.
}

recovery-key-length = En återställningsnyckel har 48 siffror; den här har { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Grupp { $group } ({ $digits }) innehåller ett skrivfel.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Cirka { $bits } bitar: mycket svagt, gissas på nolltid.
strength-weak = Cirka { $bits } bitar: svagt. Fyra eller fler slumpmässiga ord är säkrare.
strength-good = Cirka { $bits } bitar: bra.
strength-strong = Cirka { $bits } bitar: starkt.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Kontrollerar Windows Projected File System
folders-turning-on-projfs = Aktiverar Windows Projected File System
folders-extracting-into = Extraherar { $name } till en mapp
folders-opening-as = Öppnar { $name } som mapp
folders-opening = Öppnar { $name }
folders-closing = Stänger { $name }
folders-pick-title = Öppna som mapp
folders-left-out-links = { $count ->
    [one] { $count } länk
   *[other] { $count } länkar
}
folders-left-out-names = { $count ->
    [one] { $count } namn som Windows inte kan hantera
   *[other] { $count } namn som Windows inte kan hantera
}
folders-left-out-unsafe = { $count ->
    [one] { $count } osäker sökväg
   *[other] { $count } osäkra sökvägar
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } visas inte
   *[other] { $list } visas inte
}
folders-open-already = Det var redan öppet, i { $path }
folders-opened-copy = En kopia, extraherad till { $path }; Stäng tar bort den
folders-opened-in = I { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } är öppet som kopia
folders-open-as-folder = { $name } är öppet som mapp
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Filen som du lade till
        [changed] Filen som du ändrade
       *[both] Filen som du lade till eller ändrade
    }
   *[other] { $whose ->
        [added] { $count } filer som du lade till
        [changed] { $count } filer som du ändrade
       *[both] { $count } filer som du lade till eller ändrade
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } har lagts in i { $archive }
folders-added-moved = { $subject } har flyttats till { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } har flyttats till { $folder } i stället för in i { $archive }: { $why }
folders-added-deleted = { $subject } har tagits bort
folders-closed = Stängde { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Stängde { $name }. { $line }
folders-closed-unchanged = Stängde { $name }, men arkivet ändrades inte
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Den här mappen innehåller { $count } fil som du har lagt till. Om du stänger tas mappen bort.
        [changed] Den här mappen innehåller { $count } fil som du har ändrat. Om du stänger tas mappen bort.
       *[both] Den här mappen innehåller { $count } fil som du har lagt till eller ändrat. Om du stänger tas mappen bort.
    }
   *[other] { $whose ->
        [added] Den här mappen innehåller { $count } filer som du har lagt till. Om du stänger tas mappen bort.
        [changed] Den här mappen innehåller { $count } filer som du har ändrat. Om du stänger tas mappen bort.
       *[both] Den här mappen innehåller { $count } filer som du har lagt till eller ändrat. Om du stänger tas mappen bort.
    }
}
folders-item-changed = { $name } (ändrad)
folders-item-gone = { $name } (borta)
folders-close-title = Stäng en mapp
folders-none-open = Inget arkiv är öppet som mapp.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } var fortfarande öppet när BeeZip eller Windows senast stoppades, och är stängt nu. Filerna som du lade till eller ändrade finns i { $where }.
folders-cleaned-several = { $count } mappar var fortfarande öppna när BeeZip eller Windows senast stoppades, och är stängda nu. Filerna som du lade till eller ändrade finns i { $where }.
folders-cleaned-one = En mapp var fortfarande öppen när BeeZip eller Windows senast stoppades, och är stängd nu. Filerna som du lade till eller ändrade finns i { $where }.
folders-kept-title = Filerna som du lade till eller ändrade har behållits

job-extracting = Extraherar { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extraherar { $what } från { $name }
job-extracting-items-from = { $count ->
    [one] Extraherar { $count } objekt från { $name }
   *[other] Extraherar { $count } objekt från { $name }
}
job-measuring = Mäter { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Dra ut filer
drag-changed-since-signed = Det har ändrats sedan det signerades, så filerna dras inte ut: extrahera dem härifrån om du ändå vill ha dem.
drag-too-big = Det är { $size }, mer än de { $cap } som en dragning klarar: Utforskaren skulle sluta svara tills allt var extraherat. Extrahera det härifrån i stället.

## Unlocking an encrypted archive.

unlock-kept = BeeZip håller arkivet upplåst tills du stänger dess flik, och sparar aldrig det du skriver.

job-opening = Öppnar { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Uppdaterar { $what } i { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip-signeringsnyckel (ML-DSA-65 och Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = en algoritm som BeeZip inte känner till
# Whom a signature is from, inside the lines below.
signer-you = { $name } (du)
signer-expired = { $name }, vars certifikat har upphört att gälla
signer-revoked = { $name }, vars certifikat har återkallats
signer-unknown = en okänd signerare
signer-own-key = { $name } (din signeringsnyckel)
signer-certificate = { $subject } (certifikat)
signatures-changed = Ändrat efter att det signerades
signatures-unchecked = { $count ->
    [one] Signerat, men signaturen kunde inte kontrolleras
   *[other] Signerat, men signaturerna kunde inte kontrolleras
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Signerat av { $signers }
signatures-signed-by-unchecked = Signerat av { $signers }; ytterligare { $count } kunde inte kontrolleras
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Dess signatur tas också bort. BeeZip erbjuder sedan att signera det igen med din nyckel { $keys }.
   *[other] Dess { $count } signaturer tas också bort. BeeZip erbjuder sedan att signera det igen med din nyckel { $keys }.
}
signatures-dropped = { $count ->
    [one] Dess signatur tas också bort: bara signeraren kan signera det igen.
   *[other] Dess { $count } signaturer tas också bort: bara signerarna kan signera det igen.
}

keys-reading = Läser dina nycklar
certificates-reading = Läser dina certifikat
certificate-expired-warning = dess certifikat har upphört att gälla, vilket inte hindrar det från att öppna arkivet
certificate-untrusted-warning = systemet litar inte på dess certifikat, vilket inte hindrar det från att öppna arkivet

## Changing an archive.

edit-earlier-version = En tidigare version är skrivskyddad.
edit-reading = Läser arkivet…
delete-question-one = Vill du ta bort { $name } från { $archive }?
delete-question = { $count ->
    [one] Vill du ta bort { $count } objekt från { $archive }?
   *[other] Vill du ta bort { $count } objekt från { $archive }?
}
rename-empty = Ett namn kan inte vara tomt.
rename-separator = Ett namn får inte innehålla / eller \.
rename-dots = Ett namn kan inte vara { $name }.

## The Open dialog's file types.

filter-archives = Arkiv
filter-all-files = Alla filer

## The main window.

app-not-archive = { $name } är inte ett arkiv
app-not-archive-pack = BeeZip kan packa det i ett nytt arkiv: släpp det i fönstret.
app-open-title = Öppna arkiv
app-opening = Öppnar
app-update-title = Uppdatera från en mapp
app-recovery-data-title = Lägg till återställningsdata
app-recovery-data-not-now = Det går inte att lägga till återställningsdata i { $name } just nu.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Bara ett .bhive-arkiv kan ha återställningsdata; { $name } är i formatet { $format }.
app-still-reading = { $name } läses fortfarande.
app-protection-title = Vem som kan öppna det här
app-protection-earlier = { $name } är en tidigare version: ändra vem som kan öppna arkivet från dess egen flik.
app-protection-not-encrypted = { $name } är inte ett krypterat .bhive-arkiv: det har inga åtkomstvägar att ändra.
app-sign-title = Signera
app-sign-not-now = { $name } kan inte signeras just nu.
app-sign-only-bhive = Bara ett .bhive-arkiv kan signeras; { $name } är i formatet { $format }.
app-drop-cant-edit = { $name } kan inte redigeras: släpp för att packa filerna i ett nytt arkiv
app-drop-add = Släpp för att lägga till i { $name }
app-drop-open = Släpp ett arkiv för att öppna det, eller filer för att packa dem

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Delete

## The command palette's actions. { $name } is the open archive's name.

palette-open = Öppna arkiv…
palette-open-as-folder = Öppna ett arkiv som mapp…
palette-new = Nytt arkiv…
palette-extract = Extrahera { $name }…
palette-test = Testa { $name }
palette-open-folder = Öppna { $name } som mapp
palette-add-files = Lägg till filer i { $name }…
palette-add-folder = Lägg till en mapp i { $name }…
palette-update = Uppdatera { $name } från en mapp…
palette-rename = Byt namn i { $name }
palette-delete = Ta bort markerade från { $name }
palette-convert = Konvertera { $name }…
palette-info = Information om { $name }
palette-encoding = Namnkodning för { $name }…
palette-protection = Vem som kan öppna { $name }…
palette-sign = Signera { $name }…
palette-recovery-data = Lägg till återställningsdata i { $name }…
palette-repair = Reparera { $name }…
palette-close = Stäng { $name }
palette-bench = Prestandatest av codecs…
palette-settings = Inställningar…
palette-about = Om BeeZip

job-testing = Testar { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Lägg till filer i { $name }
browser-pick-folder-title = Lägg till en mapp i { $name }
browser-test-damaged = { $name } är skadat
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Alla poster kan fortfarande läsas.
browser-test-ok = { $name } är OK
browser-test-checked = { $count ->
    [one] Kontrollerade { $count } post, { $size }.
   *[other] Kontrollerade { $count } poster, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Sökväg
browser-up = Upp en mapp
browser-up-title = Upp en mapp (Backsteg)
browser-listing-cancelled = Listningen avbröts.
browser-couldnt-open = Det gick inte att öppna { $name }
browser-list-again = Lista igen
browser-open-left = Öppna det som finns kvar
browser-open-left-hint = Slutet av det här arkivet saknas. BeeZip kan ändå lista och extrahera filerna i det som finns.
browser-opening = Öppnar { $name }…
browser-extract-title = Extrahera (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extrahera { $count } objekt
   *[other] Extrahera { $count } objekt
}
browser-extract-all = Extrahera alla
browser-test-title = Testa arkivets integritet
browser-test = Testa
browser-open-folder = Öppna som mapp
browser-open-folder-title = Öppna som mapp: Utforskaren visar arkivets filer, och alla program kan öppna dem
browser-info = Arkivinformation
browser-add-files = Lägg till filer…
browser-add-folder = Lägg till mapp…
browser-update = Uppdatera från mapp…
browser-rename = Byt namn
browser-rename-title = Byt namn (F2)
browser-delete = Ta bort
browser-delete-title = Ta bort (Delete)
browser-convert = Konvertera…
browser-convert-title = Konvertera till ett annat format…
browser-sign = Signera…
browser-sign-title = Signera eller ta bort signaturer…
browser-resize-tree = Ändra storlek på mappträdet
browser-resize-preview = Ändra storlek på förhandsgranskningen
browser-items = { $count ->
    [one] { $count } objekt
   *[other] { $count } objekt
}
browser-selected = { $count ->
    [one] { $count } objekt markerat
   *[other] { $count } objekt markerade
}
browser-version-of = Version { $version } av { $versions }, skrivskyddad
browser-version = Version { $version }, skrivskyddad
browser-cut-short = Den senaste redigeringen avbröts
browser-missing-volumes = Alla volymer finns inte här
browser-short-volumes = Alla volymer är inte hela
browser-incomplete = Ofullständigt: visar det som finns kvar
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Kan inte redigeras: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } i { $packed }{ $encrypted ->
    [yes] , krypterat
   *[no] { "" }
}{ $solid ->
    [yes] , solitt
   *[no] { "" }
}

job-listing = Listar { $name }
job-compacting = Kompakterar { $name }
job-repairing = Reparerar { $name }
job-reading-versions = Läser versionerna av { $name }

## An archive's info.

info-reading = Läser…
info-format = Format
info-version = Version
# After the version: "3 of 5, read-only".
info-read-only = , skrivskyddad
info-levels = Nivåer
info-entries = Poster
info-entries-value = { $entries }: { $files ->
    [one] { $files } fil
   *[other] { $files } filer
}, { $dirs ->
    [one] { $dirs } mapp
   *[other] { $dirs } mappar
}, { $links ->
    [one] { $links } länk
   *[other] { $links } länkar
}
info-size = Storlek
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } i { $packed } ({ $ratio })
info-methods = Metoder
info-encryption = Kryptering
# { $names } is yes when the names are encrypted too.
info-encryption-none = Ingen
info-encryption-some = Vissa poster{ $names ->
    [yes] , även namnen
   *[no] { "" }
}
info-encryption-all = Alla poster{ $names ->
    [yes] , även namnen
   *[no] { "" }
}
info-solid = Solid
info-solid-blocks = { $solid ->
    [yes] Ja
   *[no] Nej
} ({ $count ->
    [one] { $count } block
   *[other] { $count } block
})
info-yes = Ja
info-no = Nej
info-sfx = Självextraherande
info-volumes = Volymer
info-missing-volumes = Saknade volymer
info-missing-volumes-hint = Filer med någon av sina byte i dessa kan inte extraheras. Resten kan.
info-short-volumes = Avkortade volymer
info-short-volumes-hint = Filer med någon av sina byte efter slutet av dessa kan inte extraheras. Resten kan.
info-locked = Låst
info-locked-value = Ja, mot ändringar
info-recovery-record = Återställningsinformation
info-comment = Kommentar
info-note = Anmärkning

## A .bhive's versions, in its info.

versions-of = { $version } av { $versions }
versions-repair-question = Vill du reparera { $name }?
versions-repair-body = En redigering av det avbröts. BeeZip återställer det till version { $version }, den senaste fullständiga, som det var före redigeringen. Det som redigeringen skrev går förlorat.
versions-repair-body-size = En redigering av det avbröts. BeeZip återställer det till version { $version }, den senaste fullständiga, som det var före redigeringen. Det som redigeringen skrev ({ $size }) går förlorat.
versions-repair = Reparera
versions-repair-button = Reparera…
versions-cut-short = En redigering av { $name } avbröts.
versions-cut-short-shown = BeeZip visar version { $version }, den senaste fullständiga. De { $size } som redigeringen lämnade efter den kan klippas bort.
versions-cut-short-shown-earlier = BeeZip visar version { $version }, den senaste fullständiga. De { $size } som redigeringen lämnade efter den kan klippas bort. Öppna arkivets egen flik för att reparera det.
versions-title = Versioner
versions-description = Varje redigering lägger till i filen och behåller versionen före den, som kan öppnas skrivskyddad tills arkivet kompakteras.
versions-written = Skriven
versions-signed = Signerad
versions-open = Öppna
versions-current = (aktuell)
versions-not-recorded = Inte registrerad
versions-shown-here = Visas här
versions-open-current = Öppna den aktuella versionen
versions-open-version = Öppna version { $version }
versions-open-version-title = Öppna version { $version }, skrivskyddad, i en flik
versions-earlier-use = Tidigare versioner använder
versions-compact = Kompaktera…
compact-title = Vill du kompaktera { $name }?
compact-description = BeeZip skriver om det utan det som bara dess tidigare versioner använder. De versioner som inte behålls kan inte öppnas efteråt.
compact-description-size = BeeZip skriver om det utan det som bara dess tidigare versioner använder ({ $size } om inga behålls). De versioner som inte behålls kan inte öppnas efteråt.
compact = Kompaktera
compact-keep = Tidigare versioner att behålla
compact-keep-none = Bara den aktuella versionen blir kvar.
compact-keep-some = { $count ->
    [one] Den aktuella versionen blir kvar, med versionen före den.
   *[other] Den aktuella versionen blir kvar, med de { $count } före den.
}
compact-recovery-own = Behåll dess egen: { $amount }
compact-recovery-none = Ingen, som nu
compact-recovery-off = Av: utelämna den
compact-recovery-off-hint = Det kompakterade arkivet har ingen.
compact-recovery-own-hint = Ett block för hela det kompakterade arkivet, med dess mängd.

## The tab strip.

tabs-label = Öppnade arkiv
tabs-open = Öppna
tabs-open-title = Öppna ett arkiv (Ctrl+O)
tabs-new = Nytt arkiv
tabs-new-title = Nytt arkiv (Ctrl+N)
tabs-commands = Kommandon
tabs-commands-title = Alla kommandon (Ctrl+K)

## The entry list's columns.

column-name = Namn
column-size = Storlek
column-packed = Packad
column-modified = Ändrad
column-method = Metod
column-crc = CRC
column-encrypted = Krypterad
column-name-sort = Sortera efter namn
column-size-sort = Sortera efter storlek
column-packed-sort = Sortera efter packad storlek
column-modified-sort = Sortera efter ändringsdatum
column-method-sort = Sortera efter metod
column-crc-sort = Sortera efter CRC
column-encrypted-sort = Sortera efter kryptering
# { $share } is a percentage: "36%".
entries-packed-share = { $share } av storleken
entries-loading = Läser in

## The folder tree.

tree-label = Mappar
tree-open = Expandera { $name }
tree-close = Fäll ihop { $name }
tree-failed = Det gick inte att lista den här mappen.

job-planning = Planerar { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Som i inställningarna: { $value }

## The extract dialog.

extract-title = Extrahera { $name }
extract = Extrahera
extract-to-title = Extrahera till
extract-show-plan = Visa plan
extract-changed-since-signed = { $name } har ändrats sedan det signerades: det du extraherar kanske inte är det som signeraren skapade.
extract-anyway = Extrahera ändå
extract-destination = Mål
extract-smart = Till en mapp med arkivets namn, om det innehåller mer än ett objekt
extract-all-entries = Alla poster
extract-selected-none = Markerade poster (inga markerade)
extract-selected = Markerade poster ({ $count })
extract-existing = Befintliga filer
extract-overwrite-ask = Fråga varje gång
extract-overwrite-always = Ersätt
extract-overwrite-newer = Ersätt om arkivets kopia är nyare
extract-overwrite-rename = Behåll båda (byt namn på den nya)
extract-overwrite-never = Hoppa över
extract-password-hint = Bara för krypterade poster.
extract-strip = Ta bort mappnivåer
extract-strip-hint = Ta bort så här många inledande mappar från varje sökväg.
extract-links = Skapa symboliska länkar som stannar inom målet
extract-plan-empty = Inget skulle extraheras.
extract-plan = { $count ->
    [one] { $count } post skulle skrivas:
   *[other] { $count } poster skulle skrivas:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (hoppas över: { $why })

job-converting = Konverterar { $name } till { $output }
job-creating = Skapar { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Ingen
level-name-fast = Snabb
level-name-balanced = Balanserad
level-name-high = Hög
level-name-max = Max
level-note-none = Ingen komprimering
level-note-fast = zstd 3: snabbast
level-note-balanced = zstd 6: snabb och liten
level-note-high = LZMA2: mindre, mycket långsammare
level-note-max = LZMA2: minst, långsammast
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } är snabbast, { $max } minst
# { $value } is a level, or a level's name.
create-default = Standard: { $value }.
create-default-configured = Standard: { $value }, från inställningarna.
create-recovery-hint = Gör att Reparera kan återskapa skadade delar av arkivet byte för byte.
create-recovery-hint-off = Gör att Reparera kan återskapa skadade delar av arkivet byte för byte. Standard: av.
create-recovery-hint-configured = Gör att Reparera kan återskapa skadade delar av arkivet byte för byte. Standard: { $amount }, från inställningarna.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (version { $version })
convert-keep-ways = Behåll vem som kan öppna det
convert-keep-ways-count = { $count ->
    [one] Behåll vem som kan öppna det: dess { $count } åtkomstväg
   *[other] Behåll vem som kan öppna det: dess { $count } åtkomstvägar
}
create-no-inputs = Lägg till filer eller mappar att packa.
create-no-output = Välj var det ska sparas.
convert-drops-encryption-password = { $name } är krypterat: ge det nya arkivet ett lösenord, eller skriv dess poster utan lösenord.
convert-drops-encryption-way = { $name } är krypterat: ge det nya arkivet en åtkomstväg, eller skriv dess poster utan någon.
convert-drops-encryption-format = { $name } är krypterat, och { $format } kan inte vara det: skriv dess poster utan lösenord, eller välj ett annat format.
create-weaker-zip = Zip-kryptering lämnar namn, storlekar och datum läsbara, och det går snabbt att gissa dess lösenord. Ett .bhive-arkiv döljer allt och gör varje gissning långsam.
create-weaker-7z = 7z-kryptering märker inte ändrade byte, och det går snabbare att gissa dess lösenord. Ett .bhive-arkiv döljer allt och gör varje gissning långsam.
create-use-bhive = Använd .bhive
inputs-add-files-title = Lägg till filer
inputs-add-folders-title = Lägg till mappar
inputs-label = Filer och mappar
inputs-list = Indata
inputs-empty = Lägg till filer eller mappar, eller släpp dem här.
inputs-remove = Ta bort { $name }
convert-title = Konvertera { $name }
convert = Konvertera
create = Skapa
create-instead = Filerna läggs i ett nytt arkiv i stället.
convert-source = Källa
create-save-as = Spara som
create-level = Nivå
create-solid = Komprimera filerna tillsammans: mindre, men långsammare att läsa en enskild fil
create-threads-hint = Tomt använder konfigurationens inställning; 0 betyder en per kärna.
create-password-hint = Lämna tomt om arkivet inte ska krypteras.
create-zipcrypto = ZipCrypto (svag, för gamla verktyg)
create-encrypt-names = Kryptera även filnamnen
convert-who-can-open = Vem som kan öppna det
convert-keeps-ways-hint = Det nya arkivet öppnas på samma sätt som { $name }. Du kan ändra det efteråt med knappen Vem som kan öppna det här.
convert-new-ways = Nya åtkomstvägar, valda nedan
convert-decrypt = Skriv de krypterade posterna i { $name } utan lösenord
convert-or-password = Eller ge det nya arkivet ett lösenord ovan.
convert-or-way = Eller ge det nya arkivet en åtkomstväg ovan.
convert-cant-encrypt = { $format } kan inte krypteras.
create-volumes = Dela upp i volymer
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = En storlek som 100m, 4g eller 700MB. Tomt för en enda fil.
create-volumes-none = Ingen
create-exclude = Utelämna
create-exclude-hint = Ett mönster per rad, till exempel *.tmp eller node_modules.

job-adding-to = Lägger till i { $name }
job-checking = Kontrollerar { $name }
job-updating = Uppdaterar { $name }

## Adding files to an archive.

edit-overwrite-ask = Fråga varje gång
edit-overwrite-always = Ersätt arkivets post
edit-overwrite-newer = Ersätt den om filen är nyare
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Behåll båda och lägg till den nya som ”namn (1)”
edit-overwrite-never = Hoppa över filen
add-no-inputs = Lägg till filer eller mappar att lägga i det.
add-password-names = Skriv arkivets lösenord: dess namn är krypterade.
add-password-new = Skriv ett lösenord för de nya filerna, eller kryptera dem inte.
add-names-encrypted-hint = Arkivets namn är krypterade, så nya filer får dess lösenord.
add-unencrypted-hint = De nya filerna läggs till okrypterade, bredvid krypterade filer.
add-encrypt = Kryptera de nya filerna
add-title = Lägg till i { $name }
add = Lägg till
add-into = I mappen
add-into-hint = En mapp i arkivet; tomt för översta nivån. Den skapas om den inte finns.
add-into-top = Arkivets översta nivå
add-already-there = Finns redan
add-already-there-hint = När arkivet har en post med en fils sökväg.
add-method-hint = För de nya filerna.
add-level-whole = Hela arkivet komprimeras om på den här nivån.
add-level-own = Arkivets egen nivå, { $level }.
add-protection = Skydd
add-protection-hint = De nya filerna krypteras som resten, och samma åtkomstvägar öppnar dem. Du ändrar vem som kan öppna arkivet med knappen Vem som kan öppna det här.
add-drops-signatures = { $count ->
    [one] Tillägget ändrar innehållet, så dess signatur tas bort. Signera det igen här.
   *[other] Tillägget ändrar innehållet, så dess { $count } signaturer tas bort. Signera det igen här.
}
add-sign-hint = Signera arkivet när filerna har lagts till.

## Updating an archive from a folder.

update-title = Uppdatera { $name } från en mapp
update-no-folder = Välj mappen att uppdatera från.
update-nothing = Inget att uppdatera: arkivet stämmer med mappen.
update-new = Ny
update-changed = Ändrad
update-unchanged = Oförändrad
update-gone = Borta
update-description = Nya filer läggs till och ändrade ersätts. Resten av arkivet rörs inte.
update = Uppdatera
update-folder = Mapp
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Dess filer ligger i arkivet under { $path }/, så som Lägg till mapp lagrar dem.
update-folder-placeholder = Mappen på disken
update-into-hint = Mappen i arkivet som den lades till i; tomt för översta nivån.
update-changes = Ändringar
update-remove = Ta bort filer som är borta
update-content = Jämför innehåll (långsammare)
update-content-hint = En fil vars byte skiljer sig räknas som ändrad.
update-time-hint = En fil vars storlek eller ändringstid skiljer sig räknas som ändrad.
update-protection-hint = De nya filerna krypteras som resten, och samma åtkomstvägar öppnar dem.
update-drops-signatures = { $count ->
    [one] Uppdateringen ändrar innehållet, så dess signatur tas bort. Signera det igen här.
   *[other] Uppdateringen ändrar innehållet, så dess { $count } signaturer tas bort. Signera det igen här.
}
update-sign-hint = Signera arkivet när det har uppdaterats.
update-plan = Vad som skulle ändras
update-checking = Kontrollerar { $name }…
update-more = { $count ->
    [one] { $count } ändring till
   *[other] { $count } ändringar till
}

job-deleting-from = Tar bort från { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Byter namn på { $what } i { $name }

sign-again-deleting = Borttagningen tog bort dess signaturer. Vill du signera det igen?
sign-again-renaming = Namnbytet tog bort dess signaturer. Vill du signera det igen?
delete-cant-undo = Det går inte att ångra.
rename-question = Vill du byta namn på { $from } till { $to }?
rename-new-name = Nytt namn för { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } har ändrats
changed-question = Vill du uppdatera den i { $name }?

## A program opened from an archive.

run-title = Vill du köra { $name } från { $archive }?
run-description = Program från arkiv kan skada datorn. Windows kontrollerar programmet först, som det gör med en nedladdning.
run = Kör

folders-list = Öppnade mappar
folders-heading = Öppnade som mappar
folders-copy-of = En kopia av { $archive }
folders-open-name = Öppna { $name }
folders-open-in-explorer = Öppna { $path } i Utforskaren
folders-open = Öppna
folders-close-name = Stäng { $name }
folders-close-hint = Stäng: mappen försvinner
folders-closing-busy = Stänger…
folders-offer-title = Öppna { $name } som mapp
folders-offer-description = Windows kan visa arkiv som mappar med Projected File System, en valfri funktion. Vill du aktivera den? (Windows ber om behörighet.)
folders-extract-instead = Extrahera i stället
folders-turn-on = Aktivera
folders-offer-note = Om du väljer Extrahera i stället hamnar en kopia av arkivet i mappen: den tar diskutrymme, och Stäng tar bort den.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows måste startas om först
folders-no-projfs-restart = Projected File System är aktiverat och visar arkiv som mappar när Windows har startats om. BeeZip kan extrahera en kopia av { $name } till mappen i stället.
folders-no-projfs-declined-title = Projected File System aktiverades inte
folders-no-projfs-declined = Windows fick inte behörighet att aktivera det. BeeZip kan extrahera en kopia av { $name } till mappen i stället.
folders-no-projfs-unsupported-title = Den här Windows-versionen kan inte visa arkiv som mappar
folders-no-projfs-unsupported = Projected File System är inte tillgängligt här. BeeZip kan extrahera en kopia av { $name } till mappen i stället.
folders-no-projfs-failed-title = Det gick inte att använda Projected File System
folders-no-projfs-failed = BeeZip kan extrahera en kopia av { $name } till mappen i stället.
folders-copy-note = Kopian tar diskutrymme, och Stäng tar bort den.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arkivet
folders-move-title = Flytta filerna från { $name } till
folders-close-question = Vill du stänga { $name }?
folders-keep = Behåll
folders-put = Lägg i arkivet
folders-move = Flytta…
folders-your-files = Dina filer
folders-more = och { $count } till
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Om du väljer Behåll hamnar den i ”{ $folder }”, bredvid mappen. Om du väljer Flytta får du välja mappen själv.
   *[other] Om du väljer Behåll hamnar de i ”{ $folder }”, bredvid mappen. Om du väljer Flytta får du välja mappen själv.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Om du väljer Lägg i arkivet hamnar den i { $archive }, och det som har tagits bort från mappen tas också bort ur arkivet.
       *[other] Om du väljer Lägg i arkivet hamnar de i { $archive }, och det som har tagits bort från mappen tas också bort ur arkivet.
    }
   *[no] { $count ->
        [one] Om du väljer Lägg i arkivet hamnar den i { $archive }.
       *[other] Om du väljer Lägg i arkivet hamnar de i { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Lämna tomt om du inte vill ha något lösenord.
password-hide = Dölj lösenordet
password-show = Visa lösenordet
password-suggest = Föreslå ett
password-suggest-hint = Sex slumpmässiga ord: cirka 77 bitar
password-cost = Gissningskostnad
password-cost-standard = Standard: cirka 0,3 s att öppna, kräver 1 GB minne
password-cost-strong = Stark: cirka 1 s att öppna, kräver 2 GB minne
filter-certificates = Certifikat
filter-certificates-with-keys = Certifikat med nycklar
recipients-pick-title = Kryptera till certifikat
recipients-label = Personer och nycklar
recipients-hint = Kryptera till någons offentliga nyckel eller certifikat: mottagaren öppnar det med sin privata nyckel.
recipients-chips = Krypterat till
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… eller age1pq1…, eller en kontakts namn
recipients-input = Offentlig nyckel eller kontakt
recipients-add-contact = Lägg till en kontakt
recipients-add-contact-option = Lägg till en kontakt…
recipients-add-certificate = Lägg till ett certifikat
recipients-add-certificate-option = Lägg till ett certifikat…
certificate-file = Certifikatfil…
protection-recovery-key = Skapa en återställningsnyckel: 48 siffror som öppnar det när allt annat misslyckas, visas en gång
protection-this-pc = Låt den här datorn öppna det, med en nyckel i dess TPM som aldrig lämnar den
protection-pin = PIN-kod för Den här datorn
protection-pin-placeholder = En PIN-kod (valfritt)
protection-pin-hint = TPM skyddar en PIN-kod mot gissning. Utan PIN-kod kan alla som är inloggade med ditt konto på den här datorn öppna det.
protection-security-key = Låt en säkerhetsnyckel öppna det: Windows ber om en beröring
protection-windows-hello = Låt Windows Hello öppna det: ditt ansikte, ett fingeravtryck eller din PIN-kod, bara på den här datorn
sign-with-pick-title = Signera med en certifikatfil
sign-with = Signera med
sign-with-hint = En signatur visar vem som skapade det, och att inget i det har ändrats sedan dess.
sign-with-chips = Signerat med
sign-with-none = Inga signeringsnycklar: skapa en i Inställningar
sign-with-dont = Signera inte
sign-with-add = Lägg till en signerare…

job-reading-who-can-open = Läser vem som kan öppna { $name }
job-removing-way = Tar bort en åtkomstväg till { $name }
job-adding-ways = Lägger till åtkomstvägar till { $name }
job-new-key = Skapar en ny nyckel för { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Skapa en ny nyckel
new-key-description = Varje fil förseglas på nytt med en ny nyckel och varje åtkomstväg byggs om, så att den som har behållit den gamla nyckeln inte kan öppna senare versioner.
new-key-recipients = Vill du bygga om de här personernas åtkomstvägar? Arkivet anger vilka de är, men den som hade dess nyckel kan ha ändrat det: kontrollera varje nyckel eller certifikat.
new-key-recipients-list = Mottagare
new-key-recipient-own = { $way }, din nyckel { $name }
new-key-recipient-contact = { $way }, din kontakt { $name }
new-key-certificate = Här är bara certifikatets ämne känt, så som arkivet anger det: kontrollera med ägaren innan du bygger om åtkomstvägen.
new-key-password-hint = { $count ->
    [one] Skriv lösenordet igen, eller ett nytt: det gamla kan inte läsas tillbaka. Lämna tomt för att ta bort lösenordet.
   *[other] Skriv lösenordet igen, eller ett nytt: det gamla kan inte läsas tillbaka. Arkivet har { $count } lösenord; den nya nyckeln har ett. Lämna tomt för att ta bort lösenordet.
}
new-key-recovery-key = Återställningsnyckeln ersätts av en ny, som visas en gång: den gamla slutar fungera.
new-key-security-key = Varje säkerhetsnyckel kräver en beröring.
new-key-windows-hello = Windows Hello ber om ditt ansikte, ett fingeravtryck eller din PIN-kod.
new-key-this-pc = Den här datorn kan be om sin PIN-kod.
new-key-keep-portable = Behåll minst en åtkomstväg som fungerar på en annan dator.
who-remove-question = Vill du ta bort { $way } från { $name }?
who-remove-body = Den öppnar inte längre arkivet. Någon som har öppnat det tidigare kan ha behållit dess nyckel: en ny nyckel stänger ute dem från senare versioner.
remove = Ta bort
who-title = Vem som kan öppna { $name }
who-new-key-hint = Försegla allt med en ny nyckel
who-new-key = Ny nyckel…
who-add-to-archive = Lägg till i arkivet
who-add-way = Lägg till en åtkomstväg…
who-reading = Läser…
who-ways = Åtkomstvägar
who-your-key = (din nyckel { $name })
who-contact = (kontakten { $name })
who-this-pc-only = Bara på den här datorn.
who-post-quantum = Kvantsäker.
who-classic = Klassisk: en kvantdator skulle kunna öppna det.
who-last-stays = Den sista åtkomstvägen som fungerar på en annan dator blir kvar
who-resists-quantum = Står emot kvantdatorer: varje åtkomstväg är kvantsäker.
who-doesnt-resist-quantum = Står inte emot kvantdatorer: vissa åtkomstvägar använder klassiska nycklar.
who-removing-note = Att ta bort en åtkomstväg är inte att ta tillbaka den: någon som har öppnat arkivet tidigare kan ha behållit dess nyckel. En ny nyckel stänger ute dem från senare versioner.
who-add-password = Lägg till ett lösenord
who-add-password-hint = Lämna tomt för att inte lägga till något lösenord.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Använd en säkerhetsnyckel eller Windows Hello
unlock-use-this-pc = Använd Den här datorn eller ditt certifikat
unlock-use-certificate = Använd ditt certifikat
unlock-use-key = Använd din nyckel
unlock-use-password = Använd lösenordet
unlock-use-recovery-key = Använd återställningsnyckeln
unlock-note-security-key = Windows ber om en beröring, en PIN-kod eller ditt ansikte.
unlock-note-pin = Windows kan be om en PIN-kod.
unlock-with-this-pc = Lås upp med Den här datorn
unlock-pin-warning = Windows spärrar TPM i några timmar efter flera felaktiga PIN-koder. Om du är osäker kan du öppna det på ett annat sätt.
unlock = Lås upp
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arkivet är krypterat.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Det gick inte att öppna det: { $reason }
unlock-failed = Det gick inte att öppna det. Försök igen, eller använd en annan åtkomstväg.
unlock-recovery-key-hint = 48 siffror, i 8 grupper om 6.
unlock-here = På den här datorn
unlock-elsewhere = Andra åtkomstvägar
unlock-not-here = { $way }: inte på den här datorn
unlock-this-job = BeeZip använder det du skriver bara för det här jobbet, och sparar det aldrig.

job-signing = Signerar { $name }
job-removing-signatures = Tar bort signaturer från { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip-återställningsnyckel för { $name }
recovery-key-sheet-opens = Den öppnar { $path } när alla andra åtkomstvägar misslyckas.
recovery-key-sheet-keep-away = Alla som har den kan öppna arkivet: förvara den på ett säkert ställe, åtskild från arkivet.
recovery-key-sheet-keep = Alla som har den kan öppna arkivet: förvara den på ett säkert ställe.
recovery-key-copied = Kopierad. Klistra in den på ett säkert ställe innan du kopierar något annat.
recovery-key-no-clipboard = Det gick inte att komma åt Urklipp. Markera nyckeln och kopiera den.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } återställningsnyckel.txt
recovery-key-saved = Sparad i { $path }. Förvara filen någon annanstans än bredvid arkivet.
recovery-key-saving = Sparar återställningsnyckeln
recovery-key-printed = Skickad till skrivaren. Förvara sidan på ett säkert ställe.
recovery-key-title = Din återställningsnyckel
recovery-key-description = Den öppnar { $name } när alla andra åtkomstvägar misslyckas. BeeZip visar den bara den här gången och sparar den inte.
recovery-key-copy = Kopiera
recovery-key-save = Spara…
recovery-key-print = Skriv ut…
recovery-key-keep-hint = Alla som har den kan öppna arkivet. Förvara den åtskild från arkivet: på papper eller i en lösenordshanterare.
recovery-key-noted = Jag har skrivit upp den

## Signing a .bhive.

sign-title = Signera { $name }
sign-description = En signatur visar vem som skapade innehållet, och att inget har ändrats sedan dess. Om du ändrar vem som kan öppna det behålls signaturerna; om du ändrar dess filer tas de bort.
sign = Signera
sign-its-signatures = Dess signaturer
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Ta bort signaturen från { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Dina nycklar som redan har signerat det: { $names }.

job-adding-contact = Lägger till { $name } i dina kontakter

## A .bhive's signatures.

signature-status-valid = Giltig
signature-status-changed = Stämmer inte: arkivet har ändrats sedan det signerades
signature-status-unknown-algorithm = Kunde inte kontrolleras: en algoritm som BeeZip inte känner till
signature-status-not-checked = Kunde inte kontrolleras
contact-added = { $name } är en kontakt
contact-added-body = Personens signaturer visar personens namn från och med nu.
contact-adding = Lägger till kontakten
contact-name = Kontaktens namn
contact-name-placeholder = Personens namn
contact-add = Lägg till i kontakter
signature-check-certificate = Systemet litar inte på det här certifikatet. Kontrollera dess fingeravtryck, { $fingerprint }, med signeraren, per telefon eller personligen, innan du lägger till personen.
signature-check-fingerprint = Kontrollera fingeravtrycket med signeraren, per telefon eller personligen, innan du lägger till personen.
signatures-title = Signaturer på { $name }
signature-signed-by = Signerat av
signature-certificate-for = Certifikat för
signature-as-certificate-says = { $subject }, enligt certifikatet
signature-status = Status
signature-known = Känd
signature-not-known = Nej: inte din nyckel, en kontakts eller ett certifikat som systemet litar på
signature-fingerprint = Fingeravtryck
signature-certificate-fingerprint = Certifikatets fingeravtryck
signature-issued-by = Utfärdat av
signature-algorithm = Algoritm
signature-algorithm-post-quantum = { $name }, kvantsäker
signature-signed-at = Signerat
signature-claimed = { $time }, enligt signeraren: inte bevisat
signature-note = Anmärkning
# { $note } comes from the engine, in English.
signature-cant-add = Det kan inte läggas till i dina kontakter: { $note }.
signature-untrusted = Systemet litar inte på det här certifikatet. Kontrollera fingeravtrycket med signeraren innan du litar på det som har signerats.
signature = Signatur
signature-line-certificate-for = certifikat för { $subject }
signature-details = Detaljer…

job-adding-recovery-data = Lägger till återställningsdata i { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } verkar vara skadat. Dess återställningsdata kanske kan laga det.
damage-looks-because = { $name } verkar vara skadat: { $message }. Dess återställningsdata kanske kan laga det.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Det som inte kan lagas går förlorat: { $message }.
damage-reads-in-full = Alla poster kan fortfarande läsas fullständigt.
damage-uncovered = { $name } är skadat där dess återställningsdata inte täcker det.
damage-uncovered-because = { $name } är skadat där dess återställningsdata inte täcker det: { $message }.
damage = Skada
repair-button = Reparera…
damage-has-recovery-data = Det har återställningsdata som kanske kan laga det.
recovery-remove-question = Vill du ta bort återställningsdatan från { $name }?
recovery-remove-body = BeeZip skriver om arkivet utan den, som vid kompaktering. Reparera kan inte laga skador på det efteråt.
recovery-none = Ingen
recovery-add-button = Lägg till återställningsdata…
recovery-remove-hint = Skriv om arkivet utan dess återställningsdata
recovery-remove-button = Ta bort…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Återställningsdatan { $mends }; { $before } → { $after }.
recovery-added = Lade till återställningsdata i { $name }
recovery-add-title = Lägg till återställningsdata i { $name }
recovery-add-description = Med återställningsdata kan Reparera återskapa skadade delar av arkivet byte för byte. Den läggs till i slutet av filen, så den kräver inget lösenord, behåller signaturerna och lägger inte till någon version.
recovery-adding = Lägger till…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Det har återställningsdata nu: { $line }. Det du lägger till täcker hela arkivet; det som redan finns blir kvar tills arkivet kompakteras.
recovery-amount = Mängd
recovery-amount-hint = En andel av arkivets storlek. Mer lagar mer skada, och lägger till lika mycket till filen.

## Repairing a damaged .bhive.

repair-no-file = Välj filen att skriva.
repair-same-file = Välj en annan fil, eller laga det på plats.
repair-lost = { $count ->
    [one] { $count } del hade mer skada än återställningsdatan kan laga och lämnades som den var: filerna med byte där kan inte läsas.
   *[other] { $count } delar hade mer skada än återställningsdatan kan laga och lämnades som de var: filerna med byte där kan inte läsas.
}
repair-cut-short = En redigering av det hade avbrutits: det lagade arkivet återställs till version { $version }, den senaste fullständiga ({ $before } → { $after }).
repair-nothing-mended = Inget i { $name } kunde lagas.
repair-nothing-needed = Inget i { $name } behövde lagas.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Återskapade { $rebuilt }, byte för byte.
repair-mended-where-it-is = { $name } har lagats där det ligger.
repair-title = Reparera { $name }
repair-showing = Visar det lagade arkivet
repair-open-it = Öppna det
repair-mended-archive-label = Det lagade arkivet:
repair-description = BeeZip kontrollerar arkivet mot dess återställningsdata och återskapar det som är skadat, byte för byte.
repair-repairing = Reparerar…
repair = Reparera
repair-mended-archive = Lagat arkiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Bredvid det, som { $name }
repair-to-file = Till en annan fil
repair-the-mended-archive = Det lagade arkivet
repair-in-place = Över { $name }, på plats
repair-failing-disk = På en disk som håller på att gå sönder är en ny fil någon annanstans säkrare.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Avbrutet. Filer som jobbet hade börjat skriva togs bort.
job-cancelled = Avbrutet.
# A line in a job's copied log.
job-log-warning = Varning: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Skulle ändra { $count } post i { $name }
   *[other] Skulle ändra { $count } poster i { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] lade till { $count } fil
   *[other] lade till { $count } filer
}
edit-replaced = { $count ->
    [one] ersatte { $count } post
   *[other] ersatte { $count } poster
}
edit-removed = { $count ->
    [one] tog bort { $count } post
   *[other] tog bort { $count } poster
}
edit-renamed = { $count ->
    [one] bytte namn på { $count } post
   *[other] bytte namn på { $count } poster
}
# The last part was added files.
edit-done-to = { $parts } i { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } i { $name }
# The last part was removed entries.
edit-done-from = { $parts } från { $name }
edit-nothing = Inget ändrades i { $name }
edit-unchanged = { $count ->
    [one] { $count } fil oförändrad
   *[other] { $count } filer oförändrade
}
edit-in-place = sparat på plats
edit-copied = { $count ->
    [one] { $count } post kopierad som den var
   *[other] { $count } poster kopierade som de var
}
edit-recompressed = { $count ->
    [one] { $count } post omkomprimerad
   *[other] { $count } poster omkomprimerade
}
edit-skipped = { $count ->
    [one] { $count } fil överhoppad
   *[other] { $count } filer överhoppade
}
edit-unencrypted = { $count ->
    [one] { $count } ny fil inte krypterad
   *[other] { $count } nya filer inte krypterade
}
summary-volumes = { $count ->
    [one] { $count } volym
   *[other] { $count } volymer
}
summary-extract-would = { $count ->
    [one] Skulle extrahera { $count } post till { $dest }
   *[other] Skulle extrahera { $count } poster till { $dest }
}
summary-skipped = { $count ->
    [one] { $count } överhoppad
   *[other] { $count } överhoppade
}
summary-renamed = { $count ->
    [one] { $count } omdöpt
   *[other] { $count } omdöpta
}
summary-extracted = { $count ->
    [one] Extraherade { $count } fil, { $size }, till { $dest }
   *[other] Extraherade { $count } filer, { $size }, till { $dest }
}
summary-create-would = { $count ->
    [one] Skulle lägga till { $count } post
   *[other] Skulle lägga till { $count } poster
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Skrev { $what }: { $count } fil, { $before } packat till { $after } ({ $ratio })
   *[other] Skrev { $what }: { $count } filer, { $before } packat till { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } post är OK ({ $size } läst)
   *[other] Alla { $count } poster är OK ({ $size } läst)
}
summary-versions = { $count ->
    [one] { $count } version
   *[other] { $count } versioner
}
summary-versions-cut-short = { $count ->
    [one] { $count } version; den senaste redigeringen avbröts
   *[other] { $count } versioner; den senaste redigeringen avbröts
}
summary-compacted = { $count ->
    [one] Kompakterade { $name } och behöll { $count } version
   *[other] Kompakterade { $name } och behöll { $count } versioner
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Lade till återställningsdata i { $name }: den { $mends }
summary-convert-would = { $count ->
    [one] Skulle skriva { $count } post
   *[other] Skulle skriva { $count } poster
}
summary-converted = { $count ->
    [one] Skrev { $what }: { $count } fil, { $before } till { $after }
   *[other] Skrev { $what }: { $count } filer, { $before } till { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } post som formatet inte kan hantera utelämnades
   *[other] { $text }; { $count } poster som formatet inte kan hantera utelämnades
}
summary-opened = Öppnade { $path }
summary-wrote = Skrev { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } åtkomstväg, kvantsäker
       *[other] { $count } åtkomstvägar, alla kvantsäkra
    }
    [some] { $count ->
        [one] { $count } åtkomstväg, klassisk
       *[other] { $count } åtkomstvägar, varav några klassiska
    }
   *[none] { $count ->
        [one] { $count } åtkomstväg
       *[other] { $count } åtkomstvägar
    }
}
summary-signatures = { $count ->
    [0] Inga signaturer nu
    [one] { $count } signatur nu
   *[other] { $count } signaturer nu
}
summary-folders = { $count ->
    [one] { $count } mapp öppen
   *[other] { $count } mappar öppna
}
summary-projfs-on = Windows Projected File System: aktiverat
summary-projfs-off = Windows Projected File System: inaktiverat
summary-projfs-restart_needed = Windows Projected File System: aktiveras när Windows har startats om
summary-projfs-unsupported = Windows Projected File System: inte tillgängligt här
summary-enabled-on = Aktiverade Windows Projected File System
summary-enabled-restart_needed = Aktiverade Windows Projected File System: det fungerar när Windows har startats om
summary-enabled-declined = Windows Projected File System aktiverades inte: Windows fick inte behörighet
summary-key-made = Skapade { $name } ({ $fingerprint })
summary-key-added = Lade till { $name } ({ $fingerprint })
summary-key-deleted = Tog bort { $name }
summary-key-exported = Exporterade nyckeln
summary-keys = { $count ->
    [one] { $count } nyckel
   *[other] { $count } nycklar
}
summary-certificates = { $count ->
    [one] { $count } certifikat
   *[other] { $count } certifikat
}
job-no-clipboard = Det gick inte att komma åt Urklipp
job-no-clipboard-body = Markera jobbets text och kopiera den i stället.
job-copy-hint = Kopiera jobbets rubrik, resultat och logg
job-copied = Kopierat
job-progress-bytes = { $done } av { $total }
job-progress-entries = { $count ->
    [one] { $done } av { $count } post
   *[other] { $done } av { $count } poster
}
job-progress-entries-done = { $count ->
    [one] { $count } post
   *[other] { $count } poster
}
job-not-done = Inte klart
job-hide-log = Dölj logg
job-log = Logg ({ $count })
job-show-report = Visa rapport
job-log-label = { $title }: logg
job-log-more = { $count ->
    [one] { $count } rad till: Kopiera tar med hela loggen.
   *[other] { $count } rader till: Kopiera tar med hela loggen.
}
jobs-none = Inga jobb
jobs-finished = { $count ->
    [one] { $count } avslutat jobb
   *[other] { $count } avslutade jobb
}
jobs-running = { $count ->
    [one] { $count } jobb körs
   *[other] { $count } jobb körs
}
jobs = Jobb
jobs-resize = Ändra storlek på jobbpanelen
jobs-clear = Rensa avslutade
jobs-hide = Dölj
jobs-show = Visa
jobs-list = Jobblista

## The report of an extraction that met unsafe entries.

report-title = Poster som inte extraherades som de lagrats
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Överhoppade ({ $count })
report-renamed = Omdöpta ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = blev
report-empty = Rapporten är tom.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Inget skrevs. Det som inte kan lagas går förlorat; extrahering tar fortfarande ut alla filer som skadan inte når.
job-window-not-extracted = Inte extraherat: det har ändrats sedan det signerades.
job-window-changed-title = { $name } har ändrats sedan det signerades
job-window-dont-extract = Extrahera inte
job-window-extract-anyway = Extrahera ändå
job-window-changed-warning = Det du extraherar kanske inte är det som signeraren skapade.
job-window-already-there = { $name } finns redan
job-window-skip = Hoppa över
job-window-keep-both = Behåll båda
job-window-replace = Ersätt
job-window-add-to-it = Lägg till i det
job-window-add-to-it-hint = Om du väljer Lägg till i det läggs filerna till i arkivet, och BeeZip frågar om dem som redan finns där.
job-window-keep-both-hint = Om du väljer Behåll båda skrivs { $name } bredvid det.
# How long a job has left: "2 min left".
job-time-left = { $time } kvar
job-window-open-folder = Öppna mapp
job-window-skipped = Överhoppat: arkivet lämnades som det var.
job-window-done = Klart
job-window-cancelled = Avbrutet
job-window-failed = { $title }: misslyckades
job-window-some-failed = Klart, men { $failed } av { $count } misslyckades
# Which step runs: "2 of 3".
job-window-position = { $position } av { $count }
job-window-results = Resultat

## Password and overwrite prompts.

password-needed = Lösenord krävs
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: ”{ $name }” är krypterad.
password-this-job = BeeZip använder det bara för det här jobbet, och sparar det aldrig.
overwrite-Replace = Ersätt
overwrite-ReplaceAll = Ersätt alla
overwrite-Skip = Hoppa över
overwrite-SkipAll = Hoppa över alla
overwrite-Rename = Behåll båda
overwrite-already-in = { $name } finns redan i { $archive }
overwrite-exists = Det finns redan en fil med det här namnet
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = Om du väljer Ersätt hamnar den nya filen i stället för den befintliga; om du väljer Behåll båda läggs den till med ett nytt namn, till exempel ”namn (1).txt”.
overwrite-extracting-hint = Om du väljer Behåll båda extraheras den med ett nytt namn, till exempel ”namn (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = alla
bench-cell-all-threads = { $cell }, alla trådar
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } tråd
   *[other] { $cell }, { $count } trådar
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Visad hastighet
bench-compression-speed = Komprimeringshastighet
bench-decompression-speed = Dekomprimeringshastighet
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 tråd · ■ några trådar · ◆ alla trådar
bench-empty = Varje cell visas här när den är klar.
bench-axis-compression = Komprimeringshastighet, MB/s (logaritmisk skala)
bench-axis-decompression = Dekomprimeringshastighet, MB/s (logaritmisk skala)
bench-axis-size = Storlek efter komprimering (mindre är högre)
bench-tip-size = { $percent } av storleken ({ $size })
bench-tip-compressing = Komprimering: { $speed }, { $memory } minne
bench-tip-decompressing = Dekomprimering: { $speed }, { $memory } minne
bench-results = Resultat av prestandatestet
bench-codec = Codec
bench-compressing = Komprimering
bench-decompressing = Dekomprimering
bench-memory-compressing = Minne vid komprimering
bench-memory-decompressing = Minne vid dekomprimering
bench-time = Tid
# { $error } comes from the engine, in English.
bench-cell-failed = Misslyckades: { $error }
bench-grid-default = Vanliga codecs och nivåer (cirka 10 sekunder)
bench-grid-full = Alla codecs på alla nivåer (några minuter)
bench-grid-threads = zstd och xz på 1, 4 och alla trådar (64 MB, cirka en minut)
bench = Prestandatest
bench-pick-title = Prestandatest på en fil
bench-description = Varje codec komprimerar och dekomprimerar testdata i minnet. Inget skrivs.
bench-sample = Testdata
bench-sample-own = BeeZips egna: 8 MB text, JSON, kod, binära tabeller och slumpmässiga byte
bench-sample-file = En fil, läst som 16 utsnitt spridda över filen
bench-file = Fil
bench-cells-label = Celler
bench-cancelled = { $cells ->
    [one] Avbröts efter { $cells } cell, { $secs } s.
   *[other] Avbröts efter { $cells } celler, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } cell på { $secs } s, på { $cpus } logiska processorer.
   *[other] { $cells } celler på { $secs } s, på { $cpus } logiska processorer.
}
bench-failed = { $count } misslyckades.
bench-cell-of = Cell { $cell } av { $count }: { $current }
bench-preparing = Förbereder testdata…

## About BeeZip, and the update banner.

about-notices-failed = Meddelandena kunde inte läsas in. THIRD_PARTY_NOTICES.md finns bredvid BeeZip.exe.
about-loading = Läser in…
about-checking = Kontrollerar…
about-up-to-date = BeeZip { $version } är den senaste versionen.
about-available-download = BeeZip { $version } är tillgänglig: banderollen under flikarna laddar ned den.
about-available-install = BeeZip { $version } är tillgänglig: banderollen under flikarna installerar den.
about-store = Microsoft Store håller den här kopian av BeeZip uppdaterad.
about-check = Sök efter uppdateringar
about-update-check = Uppdateringskontroll
about-title = Om BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile }-bygge.
about-version-commit = BeeZip { $version }, { $platform }, { $profile }-bygge, commit { $commit }.
about-license = Licensierat under MIT eller Apache-2.0, efter ditt val.
about-formats = Format
about-read = Läsa
about-encrypt = Kryptera
about-codecs = Codecs: { $codecs }. Alla format kan delas upp i volymer (”a.zip.001”…), och ett uppdelat arkiv öppnas från vilken del som helst.
about-notices = Tredjepartsmeddelanden
update-downloading-share = Laddar ned… { $share }
update-downloading = Laddar ned…
update-waiting = { $count ->
    [one] Väntar på att ett jobb ska bli klart…
   *[other] Väntar på att { $count } jobb ska bli klara…
}
update-installing = Installerar; BeeZip startar om…
update-available = BeeZip { $version } är tillgänglig.
update-whats-new = Nyheter
update-download = Ladda ned
update-when-jobs-finish = Uppdatera när jobben är klara
update-and-restart = Uppdatera och starta om

## Copy as CLI.

cli-no-clipboard = Det gick inte att komma åt Urklipp. Markera raden ovan och kopiera den.
cli-copy-hint = Kopiera beezip-kommandot som gör samma sak
cli-copy = Kopiera som CLI
cli-password-left-out = Lösenordet är utelämnat; kommandot frågar efter det.

## The preview pane.

preview-too-big = Bilden är större än 16 MB, för stor för att förhandsgranska. Extrahera den för att öppna den.
preview-cancelled = Förhandsgranskningen avbröts.
preview-first-64k = Visar de första 64 kB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Vissa byte var inte UTF-8 och visas som �.
preview-load-more = Läs in mer
preview-sha256-no-clipboard = Markera SHA-256-värdet och kopiera det i stället.
preview-copy-sha256 = Kopiera SHA-256
preview-copy-sha256-hint = Kopiera filens SHA-256
preview-select = Markera en fil för att förhandsgranska den.
preview-solid = Arkivet är solitt: att förhandsgranska en fil avkodar allt som lagrats före den i dess block, vilket kan ta en stund.
preview-files = Förhandsgranska filer

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Kommandon
palette-placeholder = Skriv ett kommando eller en åtgärd…
palette-no-match = Inget kommando matchar.
# The list of what matches what was typed, for screen readers.
palette-matches = Förslag
form-no-arguments = Det här kommandot tar inga argument.
form-choose = Välj…
form-default = Standard
form-one-per-line = En per rad

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dubbelklicka för standardbredd)
splitter-hint-height = { $label } (dubbelklicka för standardhöjd)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Öppnar arkiv, kvantsäker (age1pq1…)
key-kind-classic = Öppnar arkiv, klassisk (age1…), för äldre age-verktyg
key-kind-signing = Signerar arkiv (bzsig1…)
key-kind-short-post-quantum = Öppnar arkiv, kvantsäker
key-kind-short-classic = Öppnar arkiv, klassisk
key-kind-short-signing = Signerar arkiv
key-kind-short-certificate = Certifikat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, utfärdat av { $issuer }
contact-certificate-self = { $who }, självsignerat
contact-certificate-until = { $text }, giltigt till { $day }
contact-certificate-expired = { $text }, upphörde att gälla { $day }
keys-sealed-windows = Privata nycklar förvaras förseglade av Windows för ditt konto, och lämnar aldrig den här datorn om du inte säkerhetskopierar dem.
keys-sealed-macos = Privata nycklar förvaras i din inloggningsnyckelring, och lämnar aldrig den här Macen om du inte säkerhetskopierar dem.
keys-sealed-other = Privata nycklar förvaras i filer som bara du kan läsa, så som age och ssh förvarar sina.
keys-no-clipboard-body = Klicka på fönstret och försök igen.
keys-backup-title = Säkerhetskopiera { $name }
keys-backup-description = Alla som har det här kan öppna det som nyckeln öppnar, eller signera som du. Förvara det offline, på ett säkert ställe.
keys-private-copied = Den privata nyckeln har kopierats
keys-certificate-copied = Certifikatet för { $name } har kopierats
keys-public-copied = Den offentliga nyckeln för { $name } har kopierats
keys-show-private-question = Vill du visa den privata nyckeln för { $name }?
keys-show-private-body = { $signing ->
    [yes] Alla som har den kan öppna det som den öppnar, eller signera som du.
   *[no] Alla som har den kan öppna det som den öppnar.
}
keys-show-it = Visa den
keys-delete-own-signing = Du kan inte längre signera med den här nyckeln.
keys-delete-own = Arkiv som bara den här nyckeln öppnar kan inte öppnas längre.
keys-delete-contact = Den erbjuds inte längre när du skapar arkiv.
keys-delete-question = Vill du ta bort { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, tillagd { $date }
# { $reason } comes from the system, in English.
keys-refused = Känner igen personens signaturer; arkiv kan inte krypteras till den: { $reason }
keys-copy-certificate = Kopiera certifikatet för { $name }
keys-copy-public = Kopiera den offentliga nyckeln för { $name }
keys-copy-certificate-hint = Kopiera certifikatet (PEM)
keys-copy-public-hint = Kopiera den offentliga nyckeln för att dela den
keys-backup-hint = Visa den privata nyckeln, för en säkerhetskopia
keys-backup = Säkerhetskopiera…
keys-delete-name = Ta bort { $name }
keys-ready = { $name } är klar
keys-ready-signing = Välj den under Signera med.
keys-ready-share = Dela dess offentliga nyckel så att andra kan kryptera till dig.
keys-make = Skapa en nyckel
keys-name-placeholder = Ett namn, till exempel Arbete
keys-what-for = Vad den är till för
keys-make-button = Skapa
keys-add = Lägg till en nyckel eller ett certifikat
filter-keys-certificates = Nycklar och certifikat
keys-one-of-yours = { $name } är en av dina nycklar
keys-add-hint = En offentlig nyckel (age1…, age1pq1…, bzsig1…) eller någons certifikat (.cer, .crt, .der, .pem) blir en kontakt; en privat nyckel blir din.
keys-whose = Vems den är
keys-paste-instead = Klistra in i stället
keys-key = Nyckel
keys-paste-placeholder = Klistra in nyckeln eller certifikatet här
keys-from-file = Från en fil…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Kan användas för kryptering och signering
certificate-can-encrypt = Kan användas för kryptering
certificate-can-sign = Kan användas för signering
certificate-cant = Kan inte användas
certificate-key-software = dess privata nyckel finns här
certificate-key-smart-card = dess privata nyckel finns på ett smartkort
certificate-key-tpm = dess privata nyckel finns i TPM
certificate-key-file = dess privata nyckel finns i en fil
certificate-no-key = ingen privat nyckel här
certificate-untrusted = systemet litar inte på det
certificate-expired = har upphört att gälla
certificates-list-failed = Det gick inte att lista certifikaten: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Inga certifikat i Personligt eller Andra personer kan kryptera eller signera.
certificates-none-macos = Inga certifikat i din nyckelring kan kryptera eller signera.
certificates-none-other = Certifikat kommer från filer i Linux: välj ett under Personer och nycklar.
certificates-title = Certifikat
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Utfärdat av { $issuer }, { $algorithm }, giltigt till { $date }
certificate-line-store = Utfärdat av { $issuer }, { $algorithm }, giltigt till { $date }, i { $store }
certificate-store-other-people = Andra personer
certificate-store-personal = Personligt
certificate-cant-encrypt = Kan inte kryptera: { $reason }
keys-yours = Dina nycklar
# { $sealed } says where the private keys are kept.
keys-yours-description = Nycklar som arkiv kan krypteras till, och nycklar som signerar dem. { $sealed }
keys-list-failed = Det gick inte att lista dina nycklar: { $error }
keys-none = Inga nycklar än.
keys-contacts = Kontakter
keys-contacts-description = Andra personers offentliga nycklar och certifikat, med namn, för att kryptera till dem och känna igen deras signaturer.
keys-no-contacts = Inga kontakter än.
certificates-description = De certifikat i systemet som kan kryptera arkiv eller signera dem.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = sökvägen går uppåt med ..
skip-reason-outside-dest = utanför målet
skip-reason-links-disabled = länkar är inaktiverade
skip-reason-link-outside = länken pekar utanför målet
skip-reason-link-target-missing = länkens mål saknas
skip-reason-invalid-path = ogiltig sökväg
skip-reason-unsupported = stöds inte
skip-reason-unreadable = kan inte läsas
skip-reason-exists = finns redan
skip-reason-not-newer = inte nyare
skip-reason-blocked = blockerad
skip-reason-link-failed = länken kunde inte skapas
