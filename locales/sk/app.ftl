# BeeZip's app, in Slovak (sk).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (sk): the words this translation uses throughout.
# archive → archív
# entry → položka (archívu)
# item (a file or folder, as Explorer counts them) → položka
# file → súbor
# folder → priečinok
# extract → extrahovať, extrahovanie (as Explorer's „Extrahovať všetko“)
# compress → komprimovať, kompresia; pack → zbaliť
# add → pridať
# open → otvoriť
# test → otestovať, testovanie; check (a signature) → overiť
# convert → konvertovať, konverzia
# repair → opraviť, oprava (the command „Opraviť“)
# mend → opraviť (what recovery data does); rebuild → obnoviť
# recovery data → údaje na obnovenie (plural: they „opravia“)
# recovery key → kľúč na obnovenie (as BitLocker's)
# password → heslo
# key → kľúč
# public key → verejný kľúč; private key → súkromný kľúč; signing key → podpisový kľúč
# contact → kontakt
# certificate → certifikát; certificate's subject → subjekt
# fingerprint → odtlačok (a finger's: odtlačok prsta)
# signature / sign → podpis / podpísať; signer → podpisovateľ
# encrypt / encrypted → zašifrovať / zašifrovaný; encryption → šifrovanie; encrypt to someone → zašifrovať pre niekoho
# unlock → odomknúť
# way in → spôsob otvorenia (plural: spôsoby otvorenia)
# post-quantum / classic → postkvantový / klasický
# overwrite → prepísať; replace → nahradiť
# skip → preskočiť; leave out → vynechať
# job → úloha (job window → okno úlohy); a job's title reads „Extrahuje sa a.zip“
# version → verzia
# compact → zhutniť, zhutnenie
# cut short (an edit) → prerušená
# cut back (to a version) → vrátiť (na verziu)
# in place → priamo
# damaged / damage → poškodený / poškodenie
# settings → nastavenia (the page: Nastavenia)
# preview → ukážka
# preview pane → tabla ukážky (as Explorer's)
# right-click menu → kontextová ponuka
# Explorer → Prieskumník
# open as a folder → otvoriť ako priečinok
# put in archive → vložiť do archívu
# mark of the web → označenie stiahnutia (Mark of the Web)
# size units → B, KB, MB, GB, TB, PB (as Explorer shows them)
# link → prepojenie (symbolic link → symbolické prepojenie; hard link → pevné prepojenie)
# solid → súvislý (súvislý archív)
# volume (of a split archive) → zväzok
# codec → kodek
# compression level → úroveň kompresie, úroveň
# thread → vlákno
# benchmark → test výkonu
# tab → karta
# command line → príkazový riadok; command palette → paleta príkazov
# This PC → Tento počítač
# security key → bezpečnostný kľúč
# Projected File System → funkcia Windows Projected File System
# The user is addressed formally ("vy"), lowercase, as Windows 11 does in Slovak; buttons and
# menu items are infinitives („Extrahovať“), as Windows' are. A { $name } that would need a case
# gets a noun before it (archív { $name }) or a colon.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip to nenašiel.
error-UnsupportedFormat = BeeZip nedokáže otvoriť tento typ súboru.
error-UnsupportedOperation = BeeZip to s týmto archívom nedokáže urobiť.
error-PasswordRequired = Vyžaduje sa heslo.
error-WrongPassword = Heslo je nesprávne.
error-Corrupt = Archív je poškodený.
error-OutsideSandbox = To je mimo priečinkov, do ktorých tu BeeZip môže zapisovať.
error-KeyRequired = Je zašifrovaný a nič z toho, čo je tu, ho neotvorí.
error-SignatureRequired = Nemá podpis od podpisovateľa, ktorý sa vyžaduje.
error-Conflict = Niečo tam už je.
error-LimitExceeded = Prekračuje jeden z limitov BeeZip.
error-Cancelled = Zrušené.
error-BackendUnavailable = Niečo, čo BeeZip na to potrebuje, nie je k dispozícii.
error-Io = Čítanie alebo zápis súboru zlyhalo.
error-Unsafe = Niektoré položky boli vynechané: ich extrahovanie nebolo bezpečné.
error-InvalidArgs = BeeZip dostal požiadavku, ktorú nedokáže splniť.
error-Internal = V BeeZip sa niečo pokazilo.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } poškodená položka ({ $what })
    [few] { $count } poškodené položky ({ $what })
   *[other] { $count } poškodených položiek ({ $what })
}
error-already-exists = `{ $path }` už existuje
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } nebezpečná položka bola preskočená
    [few] { $count } nebezpečné položky boli preskočené
   *[other] { $count } nebezpečných položiek bolo preskočených
}; { $files ->
    [one] { $files } súbor bol extrahovaný do priečinka { $dest }
    [few] { $files } súbory boli extrahované do priečinka { $dest }
   *[other] { $files } súborov bolo extrahovaných do priečinka { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Položka `{ $entry }` nebola extrahovaná: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Archív má údaje na obnovenie, ktoré ho môžu opraviť: { $command }
error-recovery-mends = { $error }. Archív je poškodený na { $places ->
    [one] { $places } mieste
    [few] { $places } miestach
   *[other] { $places } miestach
} ({ $size }) a údaje na obnovenie ho dokážu opraviť: { $command }
error-recovery-mends-itself = { $error }. Samotné údaje na obnovenie sú poškodené na { $places ->
    [one] { $places } mieste
    [few] { $places } miestach
   *[other] { $places } miestach
} a dokážu to opraviť: { $command }
error-recovery-too-much = { $error }. Archív je poškodený na { $places ->
    [one] { $places } mieste
    [few] { $places } miestach
   *[other] { $places } miestach
} ({ $size }), a to je viac, než údaje na obnovenie opravia (najviac { $most ->
    [one] { $most } miesto
    [few] { $most } miesta
   *[other] { $most } miest
} alebo { $run } za sebou), takže ho nedokážu opraviť
error-recovery-too-much-itself = { $error }. Samotné údaje na obnovenie sú poškodené na { $places ->
    [one] { $places } mieste
    [few] { $places } miestach
   *[other] { $places } miestach
}, a to je viac, než údaje na obnovenie opravia (najviac { $most ->
    [one] { $most } miesto
    [few] { $most } miesta
   *[other] { $most } miest
} alebo { $run } za sebou), takže to nedokážu opraviť
error-recovery-no-damage = { $error }. Údaje na obnovenie nenachádzajú v tom, čo pokrývajú, žiadne poškodenie, takže toto opraviť nedokážu

## The welcome screen, shown with no archive open.

welcome-drop-here = Presuňte súbory sem
welcome-drop-to-open = Pustením otvoríte
welcome-intro = Presuňte sem archív a prezrite si ho, alebo súbory a priečinky a zbaľte ich do nového archívu. BeeZip číta zip, 7z, RAR, tar a komprimované súbory vrátane rozdelených archívov.
welcome-open = Otvoriť archív…
welcome-open-as-folder = Otvoriť ako priečinok…
welcome-open-as-folder-title = Zobraziť archív ako priečinok, ktorý môže používať ľubovoľný program
welcome-new = Nový archív…
welcome-settings = Nastavenia
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K zobrazí všetky príkazy.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Otvárať archívy pomocou BeeZip?
default-app-choose = Vybrať BeeZip…
default-app-not-now = Teraz nie
default-app-close = Zavrieť
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows vám umožňuje vybrať BeeZip pre každý typ, ktorý používate, na stránke BeeZip v Nastaveniach.
default-app-windows-settings = Windows vám umožňuje vybrať BeeZip pre každý typ, ktorý používate, v časti Nastavenia → Aplikácie → Predvolené aplikácie.
default-app-other = BeeZip sa stane aplikáciou pre zip, 7z, tar a ďalšie archívy, ktoré číta.
default-app-macos = BeeZip sa stane aplikáciou pre zip, 7z, tar a ďalšie archívy, ktoré číta. macOS vás môže požiadať o potvrdenie.
default-app-choosing = Vyberá sa BeeZip
default-app-another = Iná aplikácia

opening-title = Otváranie archívov
opening-description = { $platform ->
    [windows] Aplikácia, pomocou ktorej Prieskumník otvára jednotlivé typy archívov.
    [macos] Aplikácia, pomocou ktorej Finder otvára jednotlivé typy archívov.
   *[other] Aplikácia, pomocou ktorej váš správca súborov otvára jednotlivé typy archívov.
}
opening-now = Teraz
opening-checking = Kontroluje sa…
opening-check-failed = Nepodarilo sa skontrolovať: { $error }
opening-unknown = Systém neuvádza, ktorá aplikácia otvára jednotlivé typy.
opening-windows-asks = Windows sa opýta
opening-no-app = Žiadna aplikácia
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip z Microsoft Store
opening-copy-in = BeeZip v priečinku { $folder }
opening-another-copy = Iná kópia BeeZip
opening-no-types = Zatiaľ žiadne typy
opening-not-installed = Táto kópia BeeZip nie je nainštalovaná, takže typy súborov nemení.
opening-default-apps = Predvolené aplikácie
opening-default-apps-title = Stránka BeeZip v Nastaveniach systému Windows, kde ho vyberiete pre jednotlivé typy
opening-with-beezip = Otvárať archívy pomocou BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Nastavenia
settings-description = Zmeny sa ukladajú hneď, ako ich urobíte.
settings-created-later = (vytvorí sa, keď zmeníte nastavenie)
settings-open-config = Otvoriť config.toml
settings-opening-config = Otvára sa config.toml
settings-show-in-folder = Zobraziť v priečinku
settings-showing-config = Zobrazuje sa config.toml
settings-done = Hotovo
settings-load-failed = Nastavenia sa nepodarilo prečítať: { $error }
settings-config-broken = Súbor config.toml sa nedá použiť, takže BeeZip používa predvolené hodnoty, kým sa neopraví. Zmena nastavenia tu súbor opraví, ak je to stále platný TOML.
settings-paths-none = Žiadne

settings-appearance = Vzhľad
settings-theme = Motív
settings-theme-hint = { $platform ->
    [macos] Možnosť Systém sa riadi svetlým alebo tmavým režimom systému macOS.
    [linux] Možnosť Systém sa riadi svetlým alebo tmavým režimom systému.
   *[windows] Možnosť Systém sa riadi svetlým alebo tmavým režimom systému Windows.
}
theme-system = Systém
theme-light = Svetlý
theme-dark = Tmavý

settings-language = Jazyk
settings-language-system = { $platform ->
    [macos] Podľa systému macOS ({ $name })
    [linux] Podľa systému ({ $name })
   *[windows] Podľa systému Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Aplikácia, jej okná úloh, ponuka Prieskumníka a tabla ukážky. Príkazový riadok zostáva v angličtine.
   *[other] Aplikácia. Príkazový riadok zostáva v angličtine.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Preložil Claude (AI).
settings-language-correct = Navrhnúť opravu
settings-language-pseudo = Pseudojazyk na testovanie

settings-extracting = Extrahovanie
settings-extract-overwrite = Súbor už existuje
overwrite-ask = Opýtať sa
overwrite-always = Nahradiť ho
overwrite-newer = Nahradiť ho, ak je kópia v archíve novšia
overwrite-rename = Ponechať oba a nový premenovať
overwrite-never = Ponechať existujúci súbor
settings-links = Prepojenia
settings-links-hint = Ak je to vypnuté, symbolické a pevné prepojenia v archíve sa preskočia.
settings-links-check = Vytvárať prepojenia, ktoré archív obsahuje
settings-motw = Označenie stiahnutia
settings-motw-hint = { $platform ->
    [macos] macOS skontroluje aplikáciu označenú ako stiahnutú z internetu pred jej prvým otvorením.
   *[other] Windows pred otvorením súborov označených ako stiahnuté z internetu zobrazí upozornenie.
}
settings-motw-all = { $platform ->
    [macos] Ponechať ho na extrahovaných súboroch, ako to robí Archive Utility
   *[other] Ponechať ho na extrahovaných súboroch, ako to robí Prieskumník
}
settings-motw-none = Nepridávať ho
settings-names = Kódovanie názvov
settings-names-hint = Pre názvy, ktoré archív ukladá ako bajty: súbory zip bez príznaku UTF-8 a súbory tar. Každá karta si môže vybrať vlastné.
settings-threads = Vlákna
settings-extract-threads-hint = Pre zip a xz. 0 znamená jedno na jadro; 1 použije jedno.

settings-editing = Úpravy
settings-editing-description = Pridávanie súborov do archívu z dialógového okna Pridať alebo príkazom beezip add.
settings-edit-overwrite = Položka už existuje

settings-creating = Vytváranie
settings-create-threads-hint = 0 znamená jedno na jadro.
settings-recovery = Údaje na obnovenie
settings-recovery-hint = Pre nové archívy .bhive z okna Nový archív a z príkazového riadka: príkaz Opraviť podľa nich obnoví poškodené časti bajt po bajte.
settings-codec = Kodek pre jeden súbor
settings-codec-hint = Čo použije beezip compress, keď nie je zadaný kodek.

settings-levels = Úrovne kompresie
settings-levels-description = { $platform ->
    [windows] Úroveň, na ktorej BeeZip komprimuje, keď ju nevyberiete, napríklad z ponuky Prieskumníka alebo z príkazového riadka. Okná Nový archív a Pridať súbory na nej aj začínajú. Nižšia je rýchlejšia, vyššia vytvára menšie súbory. Kým nepohnete posúvačom, každý formát si ponecháva vlastnú predvolenú úroveň.
   *[other] Úroveň, na ktorej BeeZip komprimuje, keď ju nevyberiete, napríklad z príkazového riadka. Okná Nový archív a Pridať súbory na nej aj začínajú. Nižšia je rýchlejšia, vyššia vytvára menšie súbory. Kým nepohnete posúvačom, každý formát si ponecháva vlastnú predvolenú úroveň.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Pre { $what }.
settings-levels-and = { $first }, ako aj { $second }
settings-levels-files = súbory { $list }
settings-levels-streams = prúdy { $name }
settings-levels-archives = archívy { $list }
settings-levels-default-of = Predvolená úroveň pre { $name } je { $level }.
level-default = { $level } (predvolená)
level-reset = Vrátiť { $name } na predvolenú úroveň
level-reset-all-title = Späť na predvolené hodnoty
level-reset-title = Späť na predvolenú úroveň { $level }

settings-limits = Limity
settings-limits-description = Čo zastaví zip bomby a archívy, ktoré sa vymknú kontrole. Prázdne pole vráti limit na predvolenú hodnotu.
settings-expansion = Pomer rozbalenia
settings-expansion-hint = Najviac, koľkokrát môže archív narásť: rozbalená veľkosť ku komprimovanej veľkosti.
settings-entries = Položky
settings-entries-hint = Najväčší počet položiek, ktoré môže archív obsahovať.
settings-memory = Pamäť dekodéra
settings-memory-hint = V MB, pre každý dekodér.
settings-total = Celková veľkosť
settings-total-hint = Najviac, koľko môže jedna úloha rozbaliť, v bajtoch.
settings-unlimited = Neobmedzené

settings-job-windows = Okná úloh
settings-job-windows-description = Ponuka Prieskumníka otvorí jedno pre každé kliknutie: Extrahovať sem, Otestovať archív, Pridať do…
settings-when-done = Po dokončení
settings-close-when-done = Zavrieť okno po úspechu, pri ktorom sa nič nepreskočilo ani nepremenovalo

settings-store = Microsoft Store
settings-store-description = Microsoft Store udržiava túto kópiu BeeZip aktuálnu.
settings-store-local-cache = Tieto nastavenia sú vo vlastnom priečinku balíka zo Store, ktorý Windows pri odinštalovaní BeeZip odstráni.
settings-updates = Aktualizácie
settings-updates-description = BeeZip sa pýta GitHubu na najnovšie vydanie. Aktualizácia sa stiahne a nainštaluje, len keď na ňu kliknete.
settings-look-for-updates = Hľadať aktualizácie
settings-updates-check = Pri spustení BeeZip, najviac raz denne

settings-mcp = Server MCP
settings-mcp-description = Pre beezip mcp, ktorý používajú asistenti AI. Jeho prepínače --root a --read-only majú prednosť pred týmito nastaveniami.
settings-mcp-roots = Môže zapisovať do
settings-mcp-roots-hint = Jeden priečinok na riadok. Bez nich môžu asistenti čítať archívy, ale nič nezapíšu.
settings-read-only = Iba na čítanie
settings-read-only-check = Ponúkať len príkazy, ktoré nezapisujú

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Ponuka Prieskumníka
explorer-description = Položky BeeZip v kontextovej ponuke Prieskumníka a ukážky BeeZip na table ukážky pre vaše konto Windows.
explorer-menu = Ponuka
explorer-checking = Kontroluje sa…
explorer-only-windows = Ponuka Prieskumníka je iba vo Windows.
explorer-check-failed = Ponuku sa nepodarilo skontrolovať: { $error }
explorer-installed-top = Nainštalované: položky na najvyššej úrovni
explorer-installed-submenu = Nainštalované: podponuka „BeeZip“
explorer-installed-modern-dev = Nainštalované: ponuka Windows 11 ako vývojový balík
explorer-installed-modern = Nainštalované: ponuka Windows 11
explorer-from-store = Poskytuje ju balík z Microsoft Store
explorer-not-installed = Nenainštalované
explorer-other-store = BeeZip z Microsoft Store je tiež nainštalovaný, takže Prieskumník zobrazuje dve ponuky BeeZip. Jeden z nich odinštalujte.
explorer-other-installer = BeeZip z inštalátora alebo prenosná kópia má tiež ponuku, takže Prieskumník zobrazuje dve ponuky BeeZip. Jeden z nich odinštalujte alebo v jeho Nastaveniach odstráňte jeho ponuku.
explorer-install-question = Pridať BeeZip do kontextovej ponuky Prieskumníka?
explorer-install = Inštalovať
explorer-repair-question = Znova zaregistrovať ponuku BeeZip v Prieskumníkovi? Opraví to ponuku, ktorá prestala fungovať.
explorer-repair = Opraviť
explorer-remove-question = Odstrániť BeeZip z kontextovej ponuky Prieskumníka? Tieto nastavenia zostanú pre prípad, že ho znova nainštalujete.
explorer-remove = Odstrániť
explorer-cancel = Zrušiť
explorer-layout = Rozloženie
explorer-layout-modern-hint = Vlastná ponuka Windows 11 vždy zobrazuje podponuku.
explorer-layout-hint = Ak je to vypnuté, každá položka je na najvyššej úrovni ponuky.
explorer-layout-check = Zobraziť položky v podponuke „BeeZip“
explorer-items = Položky
explorer-items-hint = Položky pre archívy sa zobrazujú iba pri archívoch.
explorer-preview = Tabla ukážky
explorer-preview-store-hint = Tabla ukážky Prieskumníka (Alt+P) zobrazí obsah archívu, ktorý vyberiete. Balík z Microsoft Store má ukážku vždy, takže ak je toto vypnuté, tabla namiesto toho oznámi, že ukážky sú vypnuté.
explorer-preview-hint = Tabla ukážky Prieskumníka (Alt+P) zobrazí obsah archívu, ktorý vyberiete, aj keď daný typ otvára iná aplikácia.
explorer-preview-check = Zobrazovať obsah archívov na table ukážky
explorer-preview-skipped = { $count ->
    [one] { $types } si ponecháva ukážku z inej aplikácie.
    [few] { $types } si ponechávajú ukážku z inej aplikácie.
   *[other] { $types } si ponechávajú ukážku z inej aplikácie.
}
menu-item-open = Otvoriť pomocou BeeZip
menu-item-open-folder = Otvoriť ako priečinok
menu-item-extract-here = Extrahovať sem
menu-item-extract-folder = Extrahovať do „a\“
menu-item-extract-to = Extrahovať do…
menu-item-test = Otestovať archív
menu-item-close-folder = Zavrieť (pri otvorenom priečinku)
menu-item-add-zip = Pridať do „a.zip“
menu-item-add-bhive = Pridať do „a.bhive“
menu-item-add-7z = Pridať do „a.7z“
menu-item-add-tar-zst = Pridať do „a.tar.zst“
menu-item-compress-to = Komprimovať do…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Otvorenie tohto archívu jeho heslom vyžaduje { $need } GB pamäte, viac ako polovicu z { $total } GB tohto počítača. Ostatné programy sa môžu spomaliť, kým sa to nedokončí.
memory-question-ask = Použiť toľko pamäte?
memory-use = Použiť
memory-dont = Neotvárať
update-store = Microsoft Store udržiava túto kópiu BeeZip aktuálnu.
update-not-built = Táto zostava BeeZip nehľadá aktualizácie.
update-off = Hľadanie aktualizácií je vypnuté v Nastaveniach.
update-portable = Prenosná kópia BeeZip neinštaluje aktualizácie: novú verziu si stiahnite z bannera.
update-none = Nie je čo inštalovať: najprv vyhľadajte aktualizácie.
# { $error } is the updater's own message, in English.
update-download-failed = Aktualizáciu na verziu { $version } sa nepodarilo stiahnuť: { $error }
update-install-failed = Aktualizáciu na verziu { $version } sa nepodarilo nainštalovať: { $error }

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
palette-theme = Motív: { $theme }
# Beside the theme in use now.
palette-current = aktuálny

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automaticky: UTF-8, inak znaková stránka systému Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, západná Európa (850)
encoding-cp852 = DOS, stredná Európa (852)
encoding-cp866 = DOS, cyrilika (866)
encoding-cp932 = Japončina, Shift-JIS (932)
encoding-euc-jp = Japončina, EUC-JP
encoding-cp936 = Zjednodušená čínština, GBK (936)
encoding-gb18030 = Zjednodušená čínština, GB18030
encoding-cp950 = Tradičná čínština, Big5 (950)
encoding-cp949 = Kórejčina (949)
encoding-cp874 = Thajčina (874)
encoding-cp1250 = Windows, stredná Európa (1250)
encoding-cp1251 = Windows, cyrilika (1251)
encoding-cp1252 = Windows, západná Európa (1252)
encoding-cp1253 = Windows, gréčtina (1253)
encoding-cp1254 = Windows, turečtina (1254)
encoding-cp1255 = Windows, hebrejčina (1255)
encoding-cp1256 = Windows, arabčina (1256)
encoding-cp1257 = Windows, pobaltské jazyky (1257)
encoding-cp1258 = Windows, vietnamčina (1258)
encoding-koi8-r = Cyrilika, KOI8-R
encoding-koi8-u = Cyrilika, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cyrilika (ISO 8859-5)
encoding-iso-8859-7 = Gréčtina (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } sa nedá prečítať: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Prebieha { $count } úloha. Zrušiť ju a skončiť?
    [few] Prebiehajú { $count } úlohy. Zrušiť ich a skončiť?
   *[other] Prebieha { $count } úloh. Zrušiť ich a skončiť?
}
close-guard-close-question = { $count ->
    [one] Prebieha { $count } úloha. Zrušiť ju a zavrieť?
    [few] Prebiehajú { $count } úlohy. Zrušiť ich a zavrieť?
   *[other] Prebieha { $count } úloh. Zrušiť ich a zavrieť?
}
close-guard-quit = Zrušiť a skončiť
close-guard-close = Zrušiť a zavrieť
close-guard-keep-working = Pokračovať v práci

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Číta sa { $name }
job-adding = Pridáva sa { $name }
job-deleting = Odstraňuje sa { $name }
job-exporting = Exportuje sa { $name }
job-making = Vytvára sa { $name }

## Buttons many dialogs share.

dialog-done = Hotovo
dialog-cancel = Zrušiť
dialog-close = Zavrieť
dialog-browse = Prehľadávať…
dialog-dismiss = Zavrieť

## A tab's name encoding.

encoding-as-settings = Podľa nastavení
encoding-hint = Pre názvy, ktoré archív ukladá ako bajty: súbory zip bez príznaku UTF-8 a súbory tar. Ak názvy vyzerajú nesprávne, vyberte iné.
encoding-title = Kódovanie názvov pre { $name }
encoding-read-as = Čítať názvy ako

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Vypnuté
recovery-amount-suggested = { $amount } (odporúčané)
# { $run } is a size: "31.2 MiB".
recovery-mends = opravia až { $places ->
    [one] { $places } poškodené miesto
    [few] { $places } poškodené miesta
   *[other] { $places } poškodených miest
} alebo { $run } za sebou
recovery-mends-each-part = opravia až { $places ->
    [one] { $places } poškodené miesto
    [few] { $places } poškodené miesta
   *[other] { $places } poškodených miest
} alebo { $run } za sebou, v každej z jeho { $parts } častí
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Posledná úprava nie je pokrytá: { $size } zapísala verzia BeeZip bez údajov na obnovenie.
recovery-no-damage = V tom, čo údaje na obnovenie pokrývajú, nie je žiadne poškodenie.
recovery-damaged-own = Poškodenie na { $count ->
    [one] { $count } mieste
    [few] { $count } miestach
   *[other] { $count } miestach
} samotných údajov na obnovenie
recovery-damaged = Poškodenie na { $count ->
    [one] { $count } mieste
    [few] { $count } miestach
   *[other] { $count } miestach
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; údaje na obnovenie ho dokážu opraviť.
recovery-damage-too-much = { $where }: viac, než údaje na obnovenie opravia (najviac { $places ->
    [one] { $places } miesto
    [few] { $places } miesta
   *[other] { $places } miest
} alebo { $run } za sebou).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok
    [few] { $count } bloky
   *[other] { $count } blokov
} samotných údajov na obnovenie
repair-places = { $count ->
    [one] { $count } poškodené miesto
    [few] { $count } poškodené miesta
   *[other] { $count } poškodených miest
} ({ $size })
repair-places-and-own = { $places } a { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Archív { $name } bol opravený priamo; obnovené: { $rebuilt }
repair-mended-into = Archív { $name } bol opravený do súboru { $out }; obnovené: { $rebuilt }
repair-couldnt-mend = Archív { $name } sa nepodarilo opraviť
repair-unmendable-parts = { $count ->
    [one] { $count } časť s väčším poškodením, než jej údaje na obnovenie opravia, zostala bez zmeny
    [few] { $count } časti s väčším poškodením, než ich údaje na obnovenie opravia, zostali bez zmeny
   *[other] { $count } častí s väčším poškodením, než ich údaje na obnovenie opravia, zostalo bez zmeny
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Archív { $name } bol vrátený na verziu { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = archív { $name } bol vrátený na verziu { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Archív { $name } nepotreboval opravu: jeho údaje na obnovenie nenachádzajú žiadne poškodenie
repair-not-needed = Archív { $name } nepotreboval opravu

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Heslo
slot-recovery-key = Kľúč na obnovenie
slot-public-key = Verejný kľúč
slot-post-quantum-key = Postkvantový verejný kľúč
slot-rsa-certificate = Certifikát RSA
slot-ec-p256 = Certifikát EC alebo Tento počítač (P-256)
slot-ec-p384 = Certifikát EC (P-384)
slot-security-key = Bezpečnostný kľúč alebo Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Tento počítač
way-security-key = Bezpečnostný kľúč
way-ec-p256 = Certifikát EC (P-256)

recipient-empty = Vložte verejný kľúč alebo zadajte meno kontaktu.
recipient-private-key = To je súkromný kľúč: ktokoľvek, kto ho má, otvorí všetko, čo tento kľúč otvára. Namiesto neho vložte verejný kľúč (age1…).
recipient-signing-key = To je podpisový kľúč (bzsig1…): overuje podpisy a archívy pre neho nemožno zašifrovať.
recipient-unknown = Nie je to verejný kľúč (age1… alebo age1pq1…) ani meno kontaktu.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (váš)

protection-only-here-this-pc = Tento počítač ho otvorí iba na tomto počítači. Pridajte aj heslo, kľúč na obnovenie, bezpečnostný kľúč alebo niečí kľúč, aby sa dal otvoriť aj inde.
protection-only-here-hello = Windows Hello ho otvorí iba na tomto počítači. Pridajte aj heslo, kľúč na obnovenie, bezpečnostný kľúč alebo niečí kľúč, aby sa dal otvoriť aj inde.
protection-only-here-both = Tento počítač a Windows Hello ho otvoria iba na tomto počítači. Pridajte aj heslo, kľúč na obnovenie, bezpečnostný kľúč alebo niečí kľúč, aby sa dal otvoriť aj inde.
protection-others-could-forge = Ktokoľvek, kto ho dokáže otvoriť, by mohol vytvoriť aj archív, ktorý otvorí vaše heslo.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Odolá kvantovým počítačom: každý spôsob otvorenia je postkvantový.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Neodolá kvantovým počítačom: { $names } používa klasické kľúče.
    [few] Neodolá kvantovým počítačom: { $names } používajú klasické kľúče.
   *[other] Neodolá kvantovým počítačom: { $names } používajú klasické kľúče.
}

recovery-key-length = Kľúč na obnovenie má 48 číslic; tento má { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Skupina { $group } ({ $digits }) obsahuje preklep.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = { $bits ->
    [one] Približne { $bits } bit: veľmi slabé, uhádne sa za okamih.
    [few] Približne { $bits } bity: veľmi slabé, uhádne sa za okamih.
   *[other] Približne { $bits } bitov: veľmi slabé, uhádne sa za okamih.
}
strength-weak = { $bits ->
    [one] Približne { $bits } bit: slabé. Bezpečnejšie sú štyri alebo viac náhodných slov.
    [few] Približne { $bits } bity: slabé. Bezpečnejšie sú štyri alebo viac náhodných slov.
   *[other] Približne { $bits } bitov: slabé. Bezpečnejšie sú štyri alebo viac náhodných slov.
}
strength-good = { $bits ->
    [one] Približne { $bits } bit: dobré.
    [few] Približne { $bits } bity: dobré.
   *[other] Približne { $bits } bitov: dobré.
}
strength-strong = { $bits ->
    [one] Približne { $bits } bit: silné.
    [few] Približne { $bits } bity: silné.
   *[other] Približne { $bits } bitov: silné.
}

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Kontroluje sa funkcia Windows Projected File System
folders-turning-on-projfs = Zapína sa funkcia Windows Projected File System
folders-extracting-into = Extrahuje sa { $name } do priečinka
folders-opening-as = Otvára sa { $name } ako priečinok
folders-opening = Otvára sa { $name }
folders-closing = Zatvára sa { $name }
folders-pick-title = Otvoriť ako priečinok
folders-left-out-links = { $count ->
    [one] { $count } prepojenie
    [few] { $count } prepojenia
   *[other] { $count } prepojení
}
folders-left-out-names = { $count ->
    [one] { $count } názov, ktorý Windows nedokáže uložiť
    [few] { $count } názvy, ktoré Windows nedokáže uložiť
   *[other] { $count } názvov, ktoré Windows nedokáže uložiť
}
folders-left-out-unsafe = { $count ->
    [one] { $count } nebezpečná cesta
    [few] { $count } nebezpečné cesty
   *[other] { $count } nebezpečných ciest
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Nezobrazuje sa: { $list }
   *[other] Nezobrazujú sa: { $list }
}
folders-open-already = Už bol otvorený v priečinku { $path }
folders-opened-copy = Kópia extrahovaná do priečinka { $path }; príkaz Zavrieť ju odstráni
folders-opened-in = V priečinku { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Archív { $name } je otvorený ako kópia
folders-open-as-folder = Archív { $name } je otvorený ako priečinok
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] pridaný súbor
        [changed] zmenený súbor
       *[both] pridaný alebo zmenený súbor
    }
    [few] { $whose ->
        [added] { $count } pridané súbory
        [changed] { $count } zmenené súbory
       *[both] { $count } pridané alebo zmenené súbory
    }
   *[other] { $whose ->
        [added] { $count } pridaných súborov
        [changed] { $count } zmenených súborov
       *[both] { $count } pridaných alebo zmenených súborov
    }
}
# { $subject } is the phrase above.
folders-added-put = BeeZip vložil { $subject } do archívu { $archive }
folders-added-moved = BeeZip presunul { $subject } do priečinka { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = BeeZip presunul { $subject } do priečinka { $folder } namiesto do archívu { $archive }: { $why }
folders-added-deleted = BeeZip odstránil { $subject }
folders-closed = Zatvorené: { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Zatvorené: { $name }. { $line }
folders-closed-unchanged = Zatvorené: { $name }, ale archív sa nezmenil
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Tento priečinok obsahuje { $count } súbor, ktorý ste pridali. Zatvorením sa priečinok odstráni.
        [changed] Tento priečinok obsahuje { $count } súbor, ktorý ste zmenili. Zatvorením sa priečinok odstráni.
       *[both] Tento priečinok obsahuje { $count } súbor, ktorý ste pridali alebo zmenili. Zatvorením sa priečinok odstráni.
    }
    [few] { $whose ->
        [added] Tento priečinok obsahuje { $count } súbory, ktoré ste pridali. Zatvorením sa priečinok odstráni.
        [changed] Tento priečinok obsahuje { $count } súbory, ktoré ste zmenili. Zatvorením sa priečinok odstráni.
       *[both] Tento priečinok obsahuje { $count } súbory, ktoré ste pridali alebo zmenili. Zatvorením sa priečinok odstráni.
    }
   *[other] { $whose ->
        [added] Tento priečinok obsahuje { $count } súborov, ktoré ste pridali. Zatvorením sa priečinok odstráni.
        [changed] Tento priečinok obsahuje { $count } súborov, ktoré ste zmenili. Zatvorením sa priečinok odstráni.
       *[both] Tento priečinok obsahuje { $count } súborov, ktoré ste pridali alebo zmenili. Zatvorením sa priečinok odstráni.
    }
}
folders-item-changed = { $name } (zmenené)
folders-item-gone = { $name } (odstránené)
folders-close-title = Zavrieť priečinok
folders-none-open = Žiadny archív nie je otvorený ako priečinok.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Priečinok { $name } zostal otvorený, keď sa naposledy ukončil BeeZip alebo Windows, a teraz je zatvorený. Súbory, ktoré ste pridali alebo zmenili, nájdete tu: { $where }.
folders-cleaned-several = { $count ->
    [one] { $count } priečinok zostal otvorený, keď sa naposledy ukončil BeeZip alebo Windows, a teraz je zatvorený. Súbory, ktoré ste pridali alebo zmenili, nájdete tu: { $where }.
    [few] { $count } priečinky zostali otvorené, keď sa naposledy ukončil BeeZip alebo Windows, a teraz sú zatvorené. Súbory, ktoré ste pridali alebo zmenili, nájdete tu: { $where }.
   *[other] { $count } priečinkov zostalo otvorených, keď sa naposledy ukončil BeeZip alebo Windows, a teraz sú zatvorené. Súbory, ktoré ste pridali alebo zmenili, nájdete tu: { $where }.
}
folders-cleaned-one = Jeden priečinok zostal otvorený, keď sa naposledy ukončil BeeZip alebo Windows, a teraz je zatvorený. Súbory, ktoré ste pridali alebo zmenili, nájdete tu: { $where }.
folders-kept-title = Súbory, ktoré ste pridali alebo zmenili, sa ponechali

job-extracting = Extrahuje sa { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extrahuje sa { $what } z archívu { $name }
job-extracting-items-from = { $count ->
    [one] Extrahuje sa { $count } položka z archívu { $name }
    [few] Extrahujú sa { $count } položky z archívu { $name }
   *[other] Extrahuje sa { $count } položiek z archívu { $name }
}
job-measuring = Meria sa { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Presúvanie z archívu
drag-changed-since-signed = Archív sa po podpísaní zmenil, preto sa jeho súbory nepresunú von: ak ich stále chcete, extrahujte ich odtiaľto.
drag-too-big = To je { $size }, viac, než zvládne presunutie myšou ({ $cap }): Prieskumník by prestal reagovať, kým by sa všetko neextrahovalo. Extrahujte to radšej odtiaľto.

## Unlocking an encrypted archive.

unlock-kept = BeeZip ponechá tento archív odomknutý, kým nezavriete jeho kartu, a nikdy neukladá to, čo zadáte.

job-opening = Otvára sa { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Aktualizuje sa { $what } v archíve { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Podpisový kľúč BeeZip (ML-DSA-65 a Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algoritmus, ktorý BeeZip nepozná
# Whom a signature is from, inside the lines below.
signer-you = { $name } (vy)
signer-expired = { $name } s certifikátom, ktorého platnosť vypršala
signer-revoked = { $name } s odvolaným certifikátom
signer-unknown = neznámy podpisovateľ
signer-own-key = { $name } (váš podpisový kľúč)
signer-certificate = { $subject } (certifikát)
signatures-changed = Zmenené po podpísaní
signatures-unchecked = { $count ->
    [one] Podpísané, ale podpis sa nepodarilo overiť
    [few] Podpísané, ale podpisy sa nepodarilo overiť
   *[other] Podpísané, ale podpisy sa nepodarilo overiť
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Podpísané: { $signers }
signatures-signed-by-unchecked = { $count ->
    [one] Podpísané: { $signers }; { $count } ďalší podpis sa nepodarilo overiť
    [few] Podpísané: { $signers }; ďalšie { $count } podpisy sa nepodarilo overiť
   *[other] Podpísané: { $signers }; ďalších { $count } podpisov sa nepodarilo overiť
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Jeho podpis sa tiež odstráni. BeeZip potom ponúkne, že ho znova podpíše vaším kľúčom { $keys }.
    [few] Jeho { $count } podpisy sa tiež odstránia. BeeZip potom ponúkne, že ho znova podpíše vaším kľúčom { $keys }.
   *[other] Jeho { $count } podpisov sa tiež odstráni. BeeZip potom ponúkne, že ho znova podpíše vaším kľúčom { $keys }.
}
signatures-dropped = { $count ->
    [one] Jeho podpis sa tiež odstráni: znova ho môže podpísať iba jeho podpisovateľ.
    [few] Jeho { $count } podpisy sa tiež odstránia: znova ho môžu podpísať iba jeho podpisovatelia.
   *[other] Jeho { $count } podpisov sa tiež odstráni: znova ho môžu podpísať iba jeho podpisovatelia.
}

keys-reading = Čítajú sa vaše kľúče
certificates-reading = Čítajú sa vaše certifikáty
certificate-expired-warning = platnosť jeho certifikátu vypršala, čo mu nebráni archív otvoriť
certificate-untrusted-warning = systém jeho certifikátu nedôveruje, čo mu nebráni archív otvoriť

## Changing an archive.

edit-earlier-version = Staršia verzia je iba na čítanie.
edit-reading = Číta sa archív…
delete-question-one = Odstrániť { $name } z archívu { $archive }?
delete-question = { $count ->
    [one] Odstrániť { $count } položku z archívu { $archive }?
    [few] Odstrániť { $count } položky z archívu { $archive }?
   *[other] Odstrániť { $count } položiek z archívu { $archive }?
}
rename-empty = Názov nemôže byť prázdny.
rename-separator = Názov nemôže obsahovať / ani \.
rename-dots = Názov nemôže byť { $name }.

## The Open dialog's file types.

filter-archives = Archívy
filter-all-files = Všetky súbory

## The main window.

app-not-archive = { $name } nie je archív
app-not-archive-pack = BeeZip ho môže zbaliť do nového archívu: presuňte ho do okna.
app-open-title = Otvoriť archív
app-opening = Otvára sa
app-update-title = Aktualizovať z priečinka
app-recovery-data-title = Pridať údaje na obnovenie
app-recovery-data-not-now = Do archívu { $name } teraz nemožno pridať údaje na obnovenie.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Údaje na obnovenie má iba .bhive; { $name } má formát { $format }.
app-still-reading = Archív { $name } sa ešte číta.
app-protection-title = Kto môže otvoriť tento archív
app-protection-earlier = { $name } je staršia verzia: kto môže otvoriť archív, zmeníte na jeho vlastnej karte.
app-protection-not-encrypted = Archív { $name } nie je zašifrovaný súbor .bhive: nemá žiadne spôsoby otvorenia, ktoré by sa dali zmeniť.
app-sign-title = Podpísať
app-sign-not-now = Archív { $name } teraz nemožno podpísať.
app-sign-only-bhive = Podpísať možno iba .bhive; { $name } má formát { $format }.
app-drop-cant-edit = Archív { $name } nemožno upraviť: pustením zbalíte súbory do nového archívu
app-drop-add = Pustením pridáte do archívu { $name }
app-drop-open = Presuňte sem archív, ktorý chcete otvoriť, alebo súbory, ktoré chcete zbaliť

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Otvoriť archív…
palette-open-as-folder = Otvoriť archív ako priečinok…
palette-new = Nový archív…
palette-extract = Extrahovať { $name }…
palette-test = Otestovať { $name }
palette-open-folder = Otvoriť { $name } ako priečinok
palette-add-files = Pridať súbory do archívu { $name }…
palette-add-folder = Pridať priečinok do archívu { $name }…
palette-update = Aktualizovať { $name } z priečinka…
palette-rename = Premenovať v archíve { $name }
palette-delete = Odstrániť vybraté z archívu { $name }
palette-convert = Konvertovať { $name }…
palette-info = Informácie o archíve { $name }
palette-encoding = Kódovanie názvov pre { $name }…
palette-protection = Kto môže otvoriť { $name }…
palette-sign = Podpísať { $name }…
palette-recovery-data = Pridať údaje na obnovenie do archívu { $name }…
palette-repair = Opraviť { $name }…
palette-close = Zavrieť { $name }
palette-bench = Otestovať výkon kodekov…
palette-settings = Nastavenia…
palette-about = O aplikácii BeeZip

job-testing = Testuje sa { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Pridať súbory do archívu { $name }
browser-pick-folder-title = Pridať priečinok do archívu { $name }
browser-test-damaged = Archív { $name } je poškodený
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Každú položku možno stále prečítať.
browser-test-ok = Archív { $name } je v poriadku
browser-test-checked = { $count ->
    [one] Skontrolovaná { $count } položka, { $size }.
    [few] Skontrolované { $count } položky, { $size }.
   *[other] Skontrolovaných { $count } položiek, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Cesta
browser-up = O priečinok vyššie
browser-up-title = O priečinok vyššie (Backspace)
browser-listing-cancelled = Načítanie obsahu bolo zrušené.
browser-couldnt-open = { $name } sa nepodarilo otvoriť
browser-list-again = Znova načítať
browser-open-left = Otvoriť, čo zostalo
browser-open-left-hint = Koniec tohto archívu chýba. BeeZip aj tak dokáže vypísať a extrahovať súbory z toho, čo je k dispozícii.
browser-opening = Otvára sa { $name }…
browser-extract-title = Extrahovať (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extrahovať { $count } položku
    [few] Extrahovať { $count } položky
   *[other] Extrahovať { $count } položiek
}
browser-extract-all = Extrahovať všetko
browser-test-title = Otestovať integritu archívu
browser-test = Otestovať
browser-open-folder = Otvoriť ako priečinok
browser-open-folder-title = Otvoriť ako priečinok: Prieskumník zobrazí súbory archívu a môže ich otvoriť ľubovoľný program
browser-info = Informácie o archíve
browser-add-files = Pridať súbory…
browser-add-folder = Pridať priečinok…
browser-update = Aktualizovať z priečinka…
browser-rename = Premenovať
browser-rename-title = Premenovať (F2)
browser-delete = Odstrániť
browser-delete-title = Odstrániť (Del)
browser-convert = Konvertovať…
browser-convert-title = Konvertovať do iného formátu…
browser-sign = Podpísať…
browser-sign-title = Podpísať alebo odstrániť podpisy…
browser-resize-tree = Zmeniť veľkosť stromu priečinkov
browser-resize-preview = Zmeniť veľkosť ukážky
browser-items = { $count ->
    [one] { $count } položka
    [few] { $count } položky
   *[other] { $count } položiek
}
browser-selected = Vybraté: { $count }
browser-version-of = Verzia { $version } z { $versions }, iba na čítanie
browser-version = Verzia { $version }, iba na čítanie
browser-cut-short = Posledná úprava bola prerušená
browser-missing-volumes = Nie sú k dispozícii všetky zväzky
browser-short-volumes = Nie všetky zväzky sú celé
browser-incomplete = Neúplný archív: zobrazuje sa, čo zostalo
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nemožno upravovať: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, po komprimovaní { $packed }{ $encrypted ->
    [yes] , zašifrovaný
   *[no] { "" }
}{ $solid ->
    [yes] , súvislý
   *[no] { "" }
}

job-listing = Načítava sa obsah archívu { $name }
job-compacting = Zhutňuje sa { $name }
job-repairing = Opravuje sa { $name }
job-reading-versions = Čítajú sa verzie archívu { $name }

## An archive's info.

info-reading = Číta sa…
info-format = Formát
info-version = Verzia
# After the version: "3 of 5, read-only".
info-read-only = , iba na čítanie
info-levels = Úrovne
info-entries = Položky
info-entries-value = { $entries }: { $files ->
    [one] { $files } súbor
    [few] { $files } súbory
   *[other] { $files } súborov
}, { $dirs ->
    [one] { $dirs } priečinok
    [few] { $dirs } priečinky
   *[other] { $dirs } priečinkov
}, { $links ->
    [one] { $links } prepojenie
    [few] { $links } prepojenia
   *[other] { $links } prepojení
}
info-size = Veľkosť
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, po komprimovaní { $packed } ({ $ratio })
info-methods = Metódy
info-encryption = Šifrovanie
# { $names } is yes when the names are encrypted too.
info-encryption-none = Žiadne
info-encryption-some = Niektoré položky{ $names ->
    [yes] , vrátane názvov
   *[no] { "" }
}
info-encryption-all = Všetky položky{ $names ->
    [yes] , vrátane názvov
   *[no] { "" }
}
info-solid = Súvislý
info-solid-blocks = { $solid ->
    [yes] Áno
   *[no] Nie
} ({ $count ->
    [one] { $count } blok
    [few] { $count } bloky
   *[other] { $count } blokov
})
info-yes = Áno
info-no = Nie
info-sfx = Samorozbaľovací
info-volumes = Zväzky
info-missing-volumes = Chýbajúce zväzky
info-missing-volumes-hint = Súbory, ktorých bajty sú aspoň čiastočne v nich, nemožno extrahovať. Ostatné áno.
info-short-volumes = Skrátené zväzky
info-short-volumes-hint = Súbory, ktorých bajty sú aspoň čiastočne za koncom týchto zväzkov, nemožno extrahovať. Ostatné áno.
info-locked = Uzamknutý
info-locked-value = Áno, proti zmenám
info-recovery-record = Záznam na obnovenie
info-comment = Komentár
info-note = Poznámka

## A .bhive's versions, in its info.

versions-of = { $version } z { $versions }
versions-repair-question = Opraviť { $name }?
versions-repair-body = Jeho úprava bola prerušená. BeeZip ho vráti na verziu { $version }, poslednú úplnú, do stavu pred touto úpravou. To, čo úprava zapísala, sa stratí.
versions-repair-body-size = Jeho úprava bola prerušená. BeeZip ho vráti na verziu { $version }, poslednú úplnú, do stavu pred touto úpravou. To, čo úprava zapísala ({ $size }), sa stratí.
versions-repair = Opraviť
versions-repair-button = Opraviť…
versions-cut-short = Úprava archívu { $name } bola prerušená.
versions-cut-short-shown = BeeZip zobrazuje verziu { $version }, poslednú úplnú. Údaje ({ $size }), ktoré úprava zanechala za ňou, možno odrezať.
versions-cut-short-shown-earlier = BeeZip zobrazuje verziu { $version }, poslednú úplnú. Údaje ({ $size }), ktoré úprava zanechala za ňou, možno odrezať. Ak ho chcete opraviť, otvorte vlastnú kartu archívu.
versions-title = Verzie
versions-description = Každá úprava pridáva do súboru a ponecháva predchádzajúcu verziu, ktorú možno otvoriť iba na čítanie, kým sa archív nezhutní.
versions-written = Zapísané
versions-signed = Podpísané
versions-open = Otvoriť
versions-current = (aktuálna)
versions-not-recorded = Nezaznamenané
versions-shown-here = Zobrazená tu
versions-open-current = Otvoriť aktuálnu verziu
versions-open-version = Otvoriť verziu { $version }
versions-open-version-title = Otvoriť verziu { $version } iba na čítanie na novej karte
versions-earlier-use = Staršie verzie používajú
versions-compact = Zhutniť…
compact-title = Zhutniť { $name }?
compact-description = BeeZip ho zapíše znova bez toho, čo používajú iba jeho staršie verzie. Verzie, ktoré neponechá, potom nebude možné otvoriť.
compact-description-size = BeeZip ho zapíše znova bez toho, čo používajú iba jeho staršie verzie ({ $size }, ak neponechá žiadnu). Verzie, ktoré neponechá, potom nebude možné otvoriť.
compact = Zhutniť
compact-keep = Ponechať staršie verzie
compact-keep-none = Zostane iba aktuálna verzia.
compact-keep-some = { $count ->
    [one] Zostane aktuálna verzia a jedna predchádzajúca.
    [few] Zostane aktuálna verzia a { $count } predchádzajúce.
   *[other] Zostane aktuálna verzia a { $count } predchádzajúcich.
}
compact-recovery-own = Ponechať vlastné: { $amount }
compact-recovery-none = Žiadne, ako teraz
compact-recovery-off = Vypnuté: vynechať ich
compact-recovery-off-hint = Zhutnený archív ich nebude mať.
compact-recovery-own-hint = Jeden blok pre celý zhutnený archív, v rovnakom množstve.

## The tab strip.

tabs-label = Otvorené archívy
tabs-open = Otvoriť
tabs-open-title = Otvoriť archív (Ctrl+O)
tabs-new = Nový archív
tabs-new-title = Nový archív (Ctrl+N)
tabs-commands = Príkazy
tabs-commands-title = Všetky príkazy (Ctrl+K)

## The entry list's columns.

column-name = Názov
column-size = Veľkosť
column-packed = Komprimované
column-modified = Dátum úpravy
column-method = Metóda
column-crc = CRC
column-encrypted = Zašifrované
column-name-sort = Zoradiť podľa názvu
column-size-sort = Zoradiť podľa veľkosti
column-packed-sort = Zoradiť podľa komprimovanej veľkosti
column-modified-sort = Zoradiť podľa dátumu úpravy
column-method-sort = Zoradiť podľa metódy
column-crc-sort = Zoradiť podľa CRC
column-encrypted-sort = Zoradiť podľa zašifrovania
# { $share } is a percentage: "36%".
entries-packed-share = { $share } pôvodnej veľkosti
entries-loading = Načítava sa

## The folder tree.

tree-label = Priečinky
tree-open = Rozbaliť { $name }
tree-close = Zbaliť { $name }
tree-failed = Tento priečinok sa nepodarilo načítať.

job-planning = Pripravuje sa plán pre archív { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Podľa nastavení: { $value }

## The extract dialog.

extract-title = Extrahovať { $name }
extract = Extrahovať
extract-to-title = Extrahovať do
extract-show-plan = Zobraziť plán
extract-changed-since-signed = Archív { $name } sa po podpísaní zmenil: to, čo extrahujete, nemusí byť to, čo vytvoril podpisovateľ.
extract-anyway = Napriek tomu extrahovať
extract-destination = Cieľ
extract-smart = Do priečinka pomenovaného podľa archívu, ak obsahuje viac ako jednu položku
extract-all-entries = Všetky položky
extract-selected-none = Vybraté položky (žiadna nie je vybratá)
extract-selected = Vybraté položky ({ $count })
extract-existing = Existujúce súbory
extract-overwrite-ask = Vždy sa opýtať
extract-overwrite-always = Nahradiť
extract-overwrite-newer = Nahradiť, ak je kópia v archíve novšia
extract-overwrite-rename = Ponechať oba (nový premenovať)
extract-overwrite-never = Preskočiť
extract-password-hint = Iba pre zašifrované položky.
extract-strip = Odstrániť priečinky
extract-strip-hint = Z každej cesty odstrániť toľkoto úvodných priečinkov.
extract-links = Vytvárať symbolické prepojenia, ktoré zostávajú v cieľovom priečinku
extract-plan-empty = Nič by sa neextrahovalo.
extract-plan = { $count ->
    [one] Zapísala by sa { $count } položka:
    [few] Zapísali by sa { $count } položky:
   *[other] Zapísalo by sa { $count } položiek:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (preskočené: { $why })

job-converting = Konvertuje sa { $name } na { $output }
job-creating = Vytvára sa { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Žiadna
level-name-fast = Rýchla
level-name-balanced = Vyvážená
level-name-high = Vysoká
level-name-max = Maximálna
level-note-none = Bez kompresie
level-note-fast = zstd 3: najrýchlejšia
level-note-balanced = zstd 6: rýchla a úsporná
level-note-high = LZMA2: menšie súbory, oveľa pomalšia
level-note-max = LZMA2: najmenšie súbory, najpomalšia
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } je najrýchlejšia, { $max } dáva najmenšie súbory
# { $value } is a level, or a level's name.
create-default = Predvolená: { $value }.
create-default-configured = Predvolená: { $value }, z nastavení.
create-recovery-hint = Príkaz Opraviť podľa nich obnoví poškodené časti archívu bajt po bajte.
create-recovery-hint-off = Príkaz Opraviť podľa nich obnoví poškodené časti archívu bajt po bajte. Predvolene vypnuté.
create-recovery-hint-configured = Príkaz Opraviť podľa nich obnoví poškodené časti archívu bajt po bajte. Predvolene { $amount }, z nastavení.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (verzia { $version })
convert-keep-ways = Ponechať, kto ho môže otvoriť
convert-keep-ways-count = { $count ->
    [one] Ponechať, kto ho môže otvoriť: jeho { $count } spôsob otvorenia
    [few] Ponechať, kto ho môže otvoriť: jeho { $count } spôsoby otvorenia
   *[other] Ponechať, kto ho môže otvoriť: jeho { $count } spôsobov otvorenia
}
create-no-inputs = Pridajte súbory alebo priečinky, ktoré chcete zbaliť.
create-no-output = Vyberte, kam ho uložiť.
convert-drops-encryption-password = Archív { $name } je zašifrovaný: zadajte pre nový archív heslo alebo zapíšte jeho položky bez hesla.
convert-drops-encryption-way = Archív { $name } je zašifrovaný: pridajte novému archívu spôsob otvorenia alebo zapíšte jeho položky bez neho.
convert-drops-encryption-format = Archív { $name } je zašifrovaný a formát { $format } šifrovanie nepodporuje: zapíšte jeho položky bez hesla alebo vyberte iný formát.
create-weaker-zip = Šifrovanie formátu zip ponecháva názvy, veľkosti a dátumy čitateľné a jeho heslá sa dajú rýchlo hádať. .bhive skryje všetko a každý pokus o uhádnutie spomalí.
create-weaker-7z = Šifrovanie formátu 7z nezistí zmenené bajty a jeho heslá sa dajú hádať rýchlejšie. .bhive skryje všetko a každý pokus o uhádnutie spomalí.
create-use-bhive = Použiť .bhive
inputs-add-files-title = Pridať súbory
inputs-add-folders-title = Pridať priečinky
inputs-label = Súbory a priečinky
inputs-list = Vstupy
inputs-empty = Pridajte súbory alebo priečinky, alebo ich presuňte sem.
inputs-remove = Odstrániť { $name }
convert-title = Konvertovať { $name }
convert = Konvertovať
create = Vytvoriť
create-instead = Súbory sa namiesto toho vložia do nového archívu.
convert-source = Zdroj
create-save-as = Uložiť ako
create-level = Úroveň
create-solid = Komprimovať súbory spolu: menší archív, ale pomalšie čítanie jedného súboru
create-threads-hint = Prázdne použije nastavenie z konfigurácie; 0 znamená jedno na jadro.
create-password-hint = Ak nechcete šifrovať, nechajte prázdne.
create-zipcrypto = ZipCrypto (slabé, pre staré nástroje)
create-encrypt-names = Zašifrovať aj názvy súborov
convert-who-can-open = Kto ho môže otvoriť
convert-keeps-ways-hint = Nový archív sa otvára rovnako ako { $name }. Neskôr to zmeníte v okne Kto môže otvoriť tento archív.
convert-new-ways = Nové spôsoby otvorenia, vybraté nižšie
convert-decrypt = Zapísať zašifrované položky archívu { $name } bez hesla
convert-or-password = Alebo vyššie zadajte heslo pre nový archív.
convert-or-way = Alebo vyššie pridajte novému archívu spôsob otvorenia.
convert-cant-encrypt = Formát { $format } nepodporuje šifrovanie.
create-volumes = Rozdeliť na zväzky
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Veľkosť, napríklad 100m, 4g alebo 700MB. Prázdne pre jeden súbor.
create-volumes-none = Žiadne
create-exclude = Vynechať
create-exclude-hint = Jeden vzor na riadok, napríklad *.tmp alebo node_modules.

job-adding-to = Pridáva sa do archívu { $name }
job-checking = Kontroluje sa { $name }
job-updating = Aktualizuje sa { $name }

## Adding files to an archive.

edit-overwrite-ask = Vždy sa opýtať
edit-overwrite-always = Nahradiť položku archívu
edit-overwrite-newer = Nahradiť ju, ak je súbor novší
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Ponechať obe a nový súbor pridať ako „názov (1)“
edit-overwrite-never = Preskočiť súbor
add-no-inputs = Pridajte súbory alebo priečinky, ktoré doň chcete vložiť.
add-password-names = Zadajte heslo archívu: jeho názvy sú zašifrované.
add-password-new = Zadajte heslo pre nové súbory alebo ich nešifrujte.
add-names-encrypted-hint = Názvy v archíve sú zašifrované, takže nové súbory dostanú jeho heslo.
add-unencrypted-hint = Nové súbory sa vložia nezašifrované, vedľa zašifrovaných.
add-encrypt = Zašifrovať nové súbory
add-title = Pridať do archívu { $name }
add = Pridať
add-into = Do priečinka
add-into-hint = Priečinok v archíve; prázdne pre najvyššiu úroveň. Ak neexistuje, vytvorí sa.
add-into-top = Najvyššia úroveň archívu
add-already-there = Už existuje
add-already-there-hint = Keď archív obsahuje položku s cestou súboru.
add-method-hint = Pre nové súbory.
add-level-whole = Celý archív sa znova skomprimuje na tejto úrovni.
add-level-own = Vlastná úroveň archívu, { $level }.
add-protection = Ochrana
add-protection-hint = Nové súbory sa zašifrujú rovnako ako ostatné a otvoria ich tie isté spôsoby otvorenia. Ak chcete zmeniť, kto ho môže otvoriť, použite okno Kto môže otvoriť tento archív.
add-drops-signatures = { $count ->
    [one] Pridaním sa zmení jeho obsah, preto sa jeho podpis odstráni. Podpíšte ho znova tu.
    [few] Pridaním sa zmení jeho obsah, preto sa jeho { $count } podpisy odstránia. Podpíšte ho znova tu.
   *[other] Pridaním sa zmení jeho obsah, preto sa jeho { $count } podpisov odstráni. Podpíšte ho znova tu.
}
add-sign-hint = Podpísať archív po pridaní súborov.

## Updating an archive from a folder.

update-title = Aktualizovať { $name } z priečinka
update-no-folder = Vyberte priečinok, z ktorého ho chcete aktualizovať.
update-nothing = Nie je čo aktualizovať: archív sa zhoduje s priečinkom.
update-new = Nové
update-changed = Zmenené
update-unchanged = Nezmenené
update-gone = Chýbajúce
update-description = Nové súbory sa pridajú a zmenené sa nahradia. Zvyšok archívu zostane nedotknutý.
update = Aktualizovať
update-folder = Priečinok
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Jeho súbory sú v archíve v priečinku { $path }/, ako ich ukladá príkaz Pridať priečinok.
update-folder-placeholder = Priečinok na disku
update-into-hint = Priečinok v archíve, do ktorého bol pridaný; prázdne pre najvyššiu úroveň.
update-changes = Zmeny
update-remove = Odstrániť súbory, ktoré už neexistujú
update-content = Porovnať obsah (pomalšie)
update-content-hint = Súbor, ktorého bajty sa líšia, sa považuje za zmenený.
update-time-hint = Súbor, ktorého veľkosť alebo čas úpravy sa líši, sa považuje za zmenený.
update-protection-hint = Nové súbory sa zašifrujú rovnako ako ostatné a otvoria ich tie isté spôsoby otvorenia.
update-drops-signatures = { $count ->
    [one] Aktualizáciou sa zmení jeho obsah, preto sa jeho podpis odstráni. Podpíšte ho znova tu.
    [few] Aktualizáciou sa zmení jeho obsah, preto sa jeho { $count } podpisy odstránia. Podpíšte ho znova tu.
   *[other] Aktualizáciou sa zmení jeho obsah, preto sa jeho { $count } podpisov odstráni. Podpíšte ho znova tu.
}
update-sign-hint = Podpísať archív po aktualizácii.
update-plan = Čo by sa zmenilo
update-checking = Kontroluje sa { $name }…
update-more = { $count ->
    [one] ešte { $count } zmena
    [few] ešte { $count } zmeny
   *[other] ešte { $count } zmien
}

job-deleting-from = Odstraňujú sa položky z archívu { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Premenúva sa { $what } v archíve { $name }

sign-again-deleting = Pri odstraňovaní sa zrušili jeho podpisy. Podpísať ho znova?
sign-again-renaming = Pri premenovaní sa zrušili jeho podpisy. Podpísať ho znova?
delete-cant-undo = Túto akciu nemožno vrátiť späť.
rename-question = Premenovať { $from } na { $to }?
rename-new-name = Nový názov pre { $name }

## A file opened from an archive and changed in its app.

changed-title = Súbor { $name } sa zmenil
changed-question = Aktualizovať ho v archíve { $name }?

## A program opened from an archive.

run-title = Spustiť { $name } z archívu { $archive }?
run-description = Programy z archívov môžu poškodiť váš počítač. Windows ho najprv skontroluje, ako to robí pri stiahnutých súboroch.
run = Spustiť

folders-list = Otvorené priečinky
folders-heading = Otvorené ako priečinky
folders-copy-of = Kópia archívu { $archive }
folders-open-name = Otvoriť { $name }
folders-open-in-explorer = Otvoriť { $path } v Prieskumníkovi
folders-open = Otvoriť
folders-close-name = Zavrieť { $name }
folders-close-hint = Zavrieť: priečinok zmizne
folders-closing-busy = Zatvára sa…
folders-offer-title = Otvoriť { $name } ako priečinok
folders-offer-description = Windows dokáže zobrazovať archívy ako priečinky pomocou voliteľnej funkcie Projected File System. Zapnúť ju? (Windows požiada o povolenie.)
folders-extract-instead = Radšej extrahovať
folders-turn-on = Zapnúť
folders-offer-note = Možnosť Radšej extrahovať vloží do priečinka kópiu archívu: zaberá miesto na disku a príkaz Zavrieť ju odstráni.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows sa najprv musí reštartovať
folders-no-projfs-restart = Funkcia Projected File System je zapnutá a archívy zobrazí ako priečinky po reštartovaní systému Windows. BeeZip môže namiesto toho extrahovať kópiu archívu { $name } do priečinka.
folders-no-projfs-declined-title = Funkcia Projected File System nebola zapnutá
folders-no-projfs-declined = Windows nedostal povolenie na jej zapnutie. BeeZip môže namiesto toho extrahovať kópiu archívu { $name } do priečinka.
folders-no-projfs-unsupported-title = Tento systém Windows nedokáže zobrazovať archívy ako priečinky
folders-no-projfs-unsupported = Funkcia Projected File System tu nie je k dispozícii. BeeZip môže namiesto toho extrahovať kópiu archívu { $name } do priečinka.
folders-no-projfs-failed-title = Funkciu Projected File System sa nepodarilo použiť
folders-no-projfs-failed = BeeZip môže namiesto toho extrahovať kópiu archívu { $name } do priečinka.
folders-copy-note = Kópia zaberá miesto na disku a príkaz Zavrieť ju odstráni.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = archívu
folders-move-title = { $name }: presunúť súbory do
folders-close-question = Zavrieť { $name }?
folders-keep = Ponechať
folders-put = Vložiť do archívu
folders-move = Presunúť…
folders-your-files = Vaše súbory
folders-more = a ešte { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Možnosť Ponechať ho vloží do priečinka „{ $folder }“ vedľa tohto priečinka. Možnosť Presunúť… ho vloží do priečinka, ktorý vyberiete.
    [few] Možnosť Ponechať ich vloží do priečinka „{ $folder }“ vedľa tohto priečinka. Možnosť Presunúť… ich vloží do priečinka, ktorý vyberiete.
   *[other] Možnosť Ponechať ich vloží do priečinka „{ $folder }“ vedľa tohto priečinka. Možnosť Presunúť… ich vloží do priečinka, ktorý vyberiete.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Možnosť Vložiť do archívu ho vloží do { $archive } a odstráni z neho to, čo z priečinka zmizlo.
        [few] Možnosť Vložiť do archívu ich vloží do { $archive } a odstráni z neho to, čo z priečinka zmizlo.
       *[other] Možnosť Vložiť do archívu ich vloží do { $archive } a odstráni z neho to, čo z priečinka zmizlo.
    }
   *[no] { $count ->
        [one] Možnosť Vložiť do archívu ho vloží do { $archive }.
        [few] Možnosť Vložiť do archívu ich vloží do { $archive }.
       *[other] Možnosť Vložiť do archívu ich vloží do { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Ak nechcete heslo, nechajte prázdne.
password-hide = Skryť heslo
password-show = Zobraziť heslo
password-suggest = Navrhnúť
password-suggest-hint = Šesť náhodných slov: približne 77 bitov
password-cost = Náročnosť uhádnutia
password-cost-standard = Štandardná: otvorenie trvá približne 0,3 s, vyžaduje 1 GB pamäte
password-cost-strong = Silná: otvorenie trvá približne 1 s, vyžaduje 2 GB pamäte
filter-certificates = Certifikáty
filter-certificates-with-keys = Certifikáty s kľúčmi
recipients-pick-title = Zašifrovať pre certifikáty
recipients-label = Ľudia a kľúče
recipients-hint = Zašifrujte pre niečí verejný kľúč alebo certifikát: príjemca ho otvorí svojím súkromným kľúčom.
recipients-chips = Zašifrované pre
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… alebo age1pq1…, alebo meno kontaktu
recipients-input = Verejný kľúč alebo kontakt
recipients-add-contact = Pridať kontakt
recipients-add-contact-option = Pridať kontakt…
recipients-add-certificate = Pridať certifikát
recipients-add-certificate-option = Pridať certifikát…
certificate-file = Súbor certifikátu…
protection-recovery-key = Vytvoriť kľúč na obnovenie: 48 číslic, ktoré ho otvoria, keď všetko ostatné zlyhá, zobrazených iba raz
protection-this-pc = Povoliť tomuto počítaču otvoriť ho pomocou kľúča v čipe TPM, ktorý ho nikdy neopustí
protection-pin = PIN pre Tento počítač
protection-pin-placeholder = PIN (voliteľné)
protection-pin-hint = TPM chráni PIN pred hádaním. Bez neho ho môže otvoriť ktokoľvek, kto je na tomto počítači prihlásený ako vy.
protection-security-key = Povoliť otvorenie bezpečnostným kľúčom: Windows požiada o dotyk
protection-windows-hello = Povoliť otvorenie pomocou Windows Hello: tvárou, odtlačkom prsta alebo PIN, iba na tomto počítači
sign-with-pick-title = Podpísať súborom certifikátu
sign-with = Podpísať pomocou
sign-with-hint = Podpis ukazuje, kto ho vytvoril a že sa v ňom odvtedy nič nezmenilo.
sign-with-chips = Podpísané pomocou
sign-with-none = Žiadne podpisové kľúče: vytvorte si jeden v Nastaveniach
sign-with-dont = Nepodpisovať
sign-with-add = Pridať podpisovateľa…

job-reading-who-can-open = Zisťuje sa, kto môže otvoriť archív { $name }
job-removing-way = Odstraňuje sa spôsob otvorenia archívu { $name }
job-adding-ways = Pridávajú sa spôsoby otvorenia archívu { $name }
job-new-key = Vytvára sa nový kľúč pre archív { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Vytvoriť nový kľúč
new-key-description = Každý súbor sa znova zapečatí novým kľúčom a každý spôsob otvorenia sa vytvorí znova, takže nikto, kto si ponechal starý kľúč, nedokáže otvoriť novšie verzie.
new-key-recipients = Znova vytvoriť spôsoby otvorenia pre týchto ľudí? Archív uvádza, kto to je, ale ktokoľvek, kto mal jeho kľúč, to mohol zmeniť: skontrolujte každý kľúč alebo certifikát.
new-key-recipients-list = Príjemcovia
new-key-recipient-own = { $way }, váš kľúč { $name }
new-key-recipient-contact = { $way }, váš kontakt { $name }
new-key-certificate = Tu je známy iba subjekt certifikátu, ako ho uvádza archív: skôr než tento spôsob otvorenia znova vytvoríte, overte si to u vlastníka certifikátu.
new-key-password-hint = { $count ->
    [one] Zadajte jeho heslo znova alebo nové: staré sa nedá spätne prečítať. Ak chcete heslo odstrániť, nechajte pole prázdne.
    [few] Zadajte jeho heslo znova alebo nové: staré sa nedá spätne prečítať. Archív má { $count } heslá; nový kľúč bude mať jedno. Ak chcete heslo odstrániť, nechajte pole prázdne.
   *[other] Zadajte jeho heslo znova alebo nové: staré sa nedá spätne prečítať. Archív má { $count } hesiel; nový kľúč bude mať jedno. Ak chcete heslo odstrániť, nechajte pole prázdne.
}
new-key-recovery-key = Kľúč na obnovenie sa nahradí novým, ktorý sa zobrazí iba raz: starý prestane fungovať.
new-key-security-key = Každý bezpečnostný kľúč vyžaduje dotyk.
new-key-windows-hello = Windows Hello požiada o vašu tvár, odtlačok prsta alebo PIN.
new-key-this-pc = Tento počítač môže požiadať o svoj PIN.
new-key-keep-portable = Ponechajte aspoň jeden spôsob otvorenia, ktorý funguje na inom počítači.
who-remove-question = Odstrániť { $way } z archívu { $name }?
who-remove-body = Archív sa ním už nebude dať otvoriť. Niekto, kto ho predtým otvoril, si mohol ponechať jeho kľúč: nový kľúč mu zabráni otvoriť novšie verzie.
remove = Odstrániť
who-title = Kto môže otvoriť { $name }
who-new-key-hint = Zapečatiť všetko novým kľúčom
who-new-key = Nový kľúč…
who-add-to-archive = Pridať do archívu
who-add-way = Pridať spôsob otvorenia…
who-reading = Číta sa…
who-ways = Spôsoby otvorenia
who-your-key = (váš kľúč { $name })
who-contact = (kontakt { $name })
who-this-pc-only = Iba na tomto počítači.
who-post-quantum = Postkvantový.
who-classic = Klasický: kvantový počítač by ho dokázal otvoriť.
who-last-stays = Posledný spôsob otvorenia, ktorý funguje na inom počítači, zostáva
who-resists-quantum = Odolá kvantovým počítačom: každý spôsob otvorenia je postkvantový.
who-doesnt-resist-quantum = Neodolá kvantovým počítačom: niektoré spôsoby otvorenia používajú klasické kľúče.
who-removing-note = Odstránením spôsobu otvorenia sa prístup neodoberie: niekto, kto archív predtým otvoril, si mohol ponechať jeho kľúč. Nový kľúč mu zabráni otvoriť novšie verzie.
who-add-password = Pridať heslo
who-add-password-hint = Ak nechcete pridať heslo, nechajte prázdne.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Použiť bezpečnostný kľúč alebo Windows Hello
unlock-use-this-pc = Použiť Tento počítač alebo váš certifikát
unlock-use-certificate = Použiť váš certifikát
unlock-use-key = Použiť váš kľúč
unlock-use-password = Použiť heslo
unlock-use-recovery-key = Použiť kľúč na obnovenie
unlock-note-security-key = Windows požiada o dotyk, PIN alebo vašu tvár.
unlock-note-pin = Windows môže požiadať o PIN.
unlock-with-this-pc = Odomknúť pomocou možnosti Tento počítač
unlock-pin-warning = Po niekoľkých nesprávnych PIN Windows zablokuje TPM na niekoľko hodín. Ak si nie ste istí, otvorte ho iným spôsobom.
unlock = Odomknúť
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: archív je zašifrovaný.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Nepodarilo sa ho otvoriť: { $reason }
unlock-failed = Nepodarilo sa ho otvoriť. Skúste to znova alebo iným spôsobom otvorenia.
unlock-recovery-key-hint = 48 číslic v 8 skupinách po 6.
unlock-here = Na tomto počítači
unlock-elsewhere = Iné spôsoby otvorenia
unlock-not-here = { $way }: nie na tomto počítači
unlock-this-job = BeeZip použije to, čo zadáte, iba pre túto úlohu a nikdy to neuloží.

job-signing = Podpisuje sa { $name }
job-removing-signatures = Odstraňujú sa podpisy z archívu { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Kľúč na obnovenie BeeZip pre { $name }
recovery-key-sheet-opens = Otvorí { $path }, keď všetky ostatné spôsoby otvorenia zlyhajú.
recovery-key-sheet-keep-away = Ktokoľvek, kto ho má, dokáže archív otvoriť: uchovávajte ho na bezpečnom mieste, mimo archívu.
recovery-key-sheet-keep = Ktokoľvek, kto ho má, dokáže archív otvoriť: uchovávajte ho na bezpečnom mieste.
recovery-key-copied = Skopírované. Skôr než skopírujete čokoľvek iné, vložte ho na bezpečné miesto.
recovery-key-no-clipboard = Schránka nie je dostupná. Vyberte kľúč a skopírujte ho.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } kľúč na obnovenie.txt
recovery-key-saved = Uložené do súboru { $path }. Súbor uchovávajte inde než vedľa archívu.
recovery-key-saving = Ukladá sa kľúč na obnovenie
recovery-key-printed = Odoslané do tlačiarne. Stránku uchovávajte na bezpečnom mieste.
recovery-key-title = Váš kľúč na obnovenie
recovery-key-description = Otvorí archív { $name }, keď všetky ostatné spôsoby otvorenia zlyhajú. BeeZip ho zobrazí iba tento raz a neuchová si ho.
recovery-key-copy = Kopírovať
recovery-key-save = Uložiť…
recovery-key-print = Tlačiť…
recovery-key-keep-hint = Ktokoľvek, kto ho má, dokáže archív otvoriť. Uchovávajte ho mimo archívu: na papieri alebo v správcovi hesiel.
recovery-key-noted = Mám ho zapísaný

## Signing a .bhive.

sign-title = Podpísať { $name }
sign-description = Podpis ukazuje, kto vytvoril jeho obsah a že sa odvtedy nič nezmenilo. Zmena toho, kto ho môže otvoriť, podpisy zachová; zmena jeho súborov ich odstráni.
sign = Podpísať
sign-its-signatures = Jeho podpisy
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Odstrániť podpis: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Vaše kľúče, ktoré ho už podpísali: { $names }.

job-adding-contact = Pridáva sa { $name } do kontaktov

## A .bhive's signatures.

signature-status-valid = Platný
signature-status-changed = Nezhoduje sa: archív sa po podpísaní zmenil
signature-status-unknown-algorithm = Nepodarilo sa overiť: algoritmus, ktorý BeeZip nepozná
signature-status-not-checked = Nepodarilo sa overiť
contact-added = { $name } je teraz medzi kontaktmi
contact-added-body = Pri podpisoch tohto kontaktu sa odteraz zobrazí jeho meno.
contact-adding = Pridáva sa kontakt
contact-name = Meno kontaktu
contact-name-placeholder = Meno
contact-add = Pridať do kontaktov
signature-check-certificate = Systém tomuto certifikátu nedôveruje. Pred pridaním si overte jeho odtlačok, { $fingerprint }, u podpisovateľa telefonicky alebo osobne.
signature-check-fingerprint = Pred pridaním si overte odtlačok u podpisovateľa telefonicky alebo osobne.
signatures-title = Podpisy archívu { $name }
signature-signed-by = Podpisovateľ
signature-certificate-for = Certifikát pre
signature-as-certificate-says = { $subject }, podľa certifikátu
signature-status = Stav
signature-known = Známy
signature-not-known = Nie: nie je to váš kľúč, kľúč kontaktu ani certifikát, ktorému systém dôveruje
signature-fingerprint = Odtlačok
signature-certificate-fingerprint = Odtlačok certifikátu
signature-issued-by = Vystavil
signature-algorithm = Algoritmus
signature-algorithm-post-quantum = { $name }, postkvantový
signature-signed-at = Čas podpísania
signature-claimed = { $time }, ako uvádza podpisovateľ: nepreukázané
signature-note = Poznámka
# { $note } comes from the engine, in English.
signature-cant-add = Nemožno ho pridať do kontaktov: { $note }.
signature-untrusted = Systém tomuto certifikátu nedôveruje. Skôr než budete dôverovať tomu, čo podpísal, overte si odtlačok u podpisovateľa.
signature = Podpis
signature-line-certificate-for = certifikát pre { $subject }
signature-details = Podrobnosti…

job-adding-recovery-data = Pridávajú sa údaje na obnovenie do archívu { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Archív { $name } sa zdá poškodený. Jeho údaje na obnovenie ho môžu opraviť.
damage-looks-because = Archív { $name } sa zdá poškodený: { $message }. Jeho údaje na obnovenie ho môžu opraviť.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = To, čo nedokážu opraviť, sa stratí: { $message }.
damage-reads-in-full = Každú položku možno stále prečítať celú.
damage-uncovered = Archív { $name } je poškodený tam, kde ho jeho údaje na obnovenie nepokrývajú.
damage-uncovered-because = Archív { $name } je poškodený tam, kde ho jeho údaje na obnovenie nepokrývajú: { $message }.
damage = Poškodenie
repair-button = Opraviť…
damage-has-recovery-data = Má údaje na obnovenie, ktoré ho môžu opraviť.
recovery-remove-question = Odstrániť údaje na obnovenie z archívu { $name }?
recovery-remove-body = BeeZip zapíše archív znova bez nich, ako pri zhutnení. Príkaz Opraviť potom jeho poškodenie nedokáže opraviť.
recovery-none = Žiadne
recovery-add-button = Pridať údaje na obnovenie…
recovery-remove-hint = Zapísať archív znova bez údajov na obnovenie
recovery-remove-button = Odstrániť…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Údaje na obnovenie { $mends }; { $before } → { $after }.
recovery-added = Do archívu { $name } sa pridali údaje na obnovenie
recovery-add-title = Pridať údaje na obnovenie do archívu { $name }
recovery-add-description = Príkaz Opraviť podľa údajov na obnovenie obnoví poškodené časti archívu bajt po bajte. Pridávajú sa na koniec súboru, takže nevyžadujú heslo, zachovajú podpisy a nepridajú verziu.
recovery-adding = Pridáva sa…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Archív už má údaje na obnovenie: { $line }. To, čo pridáte, pokryje celý archív; tie, ktoré už má, zostanú, kým sa archív nezhutní.
recovery-amount = Množstvo
recovery-amount-hint = Podiel z veľkosti archívu. Viac opraví väčšie poškodenie a o toľko zväčší súbor.

## Repairing a damaged .bhive.

repair-no-file = Vyberte súbor, do ktorého sa má zapísať.
repair-same-file = Vyberte iný súbor alebo ho opravte priamo.
repair-lost = { $count ->
    [one] { $count } časť mala väčšie poškodenie, než údaje na obnovenie opravia, a zostala bez zmeny: súbory s bajtmi v nej nemožno prečítať.
    [few] { $count } časti mali väčšie poškodenie, než údaje na obnovenie opravia, a zostali bez zmeny: súbory s bajtmi v nich nemožno prečítať.
   *[other] { $count } častí malo väčšie poškodenie, než údaje na obnovenie opravia, a zostalo bez zmeny: súbory s bajtmi v nich nemožno prečítať.
}
repair-cut-short = Jeho úprava bola prerušená: opravený archív sa vráti na verziu { $version }, poslednú úplnú ({ $before } → { $after }).
repair-nothing-mended = V archíve { $name } sa nedalo nič opraviť.
repair-nothing-needed = V archíve { $name } nebolo treba nič opravovať.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Obnovené: { $rebuilt }, bajt po bajte.
repair-mended-where-it-is = Archív { $name } je opravený priamo na mieste.
repair-title = Opraviť { $name }
repair-showing = Zobrazuje sa opravený archív
repair-open-it = Otvoriť ho
repair-mended-archive-label = Opravený archív:
repair-description = BeeZip porovná archív s jeho údajmi na obnovenie a obnoví to, čo je poškodené, bajt po bajte.
repair-repairing = Opravuje sa…
repair = Opraviť
repair-mended-archive = Opravený archív
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Vedľa neho ako { $name }
repair-to-file = Do iného súboru
repair-the-mended-archive = Opravený archív
repair-in-place = Prepísať { $name } priamo
repair-failing-disk = Na zlyhávajúcom disku je bezpečnejší nový súbor inde.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Zrušené. Súbory, ktoré sa začali zapisovať, boli odstránené.
job-cancelled = Zrušené.
# A line in a job's copied log.
job-log-warning = Upozornenie: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Zmenila by sa { $count } položka v archíve { $name }
    [few] Zmenili by sa { $count } položky v archíve { $name }
   *[other] Zmenilo by sa { $count } položiek v archíve { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] pridaný { $count } súbor
    [few] pridané { $count } súbory
   *[other] pridaných { $count } súborov
}
edit-replaced = { $count ->
    [one] nahradená { $count } položka
    [few] nahradené { $count } položky
   *[other] nahradených { $count } položiek
}
edit-removed = { $count ->
    [one] odstránená { $count } položka
    [few] odstránené { $count } položky
   *[other] odstránených { $count } položiek
}
edit-renamed = { $count ->
    [one] premenovaná { $count } položka
    [few] premenované { $count } položky
   *[other] premenovaných { $count } položiek
}
# The last part was added files.
edit-done-to = Archív { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = Archív { $name }: { $parts }
# The last part was removed entries.
edit-done-from = Archív { $name }: { $parts }
edit-nothing = V archíve { $name } sa nič nezmenilo
edit-unchanged = { $count ->
    [one] { $count } súbor bez zmeny
    [few] { $count } súbory bez zmeny
   *[other] { $count } súborov bez zmeny
}
edit-in-place = uložené priamo
edit-copied = { $count ->
    [one] { $count } položka skopírovaná bez zmeny
    [few] { $count } položky skopírované bez zmeny
   *[other] { $count } položiek skopírovaných bez zmeny
}
edit-recompressed = { $count ->
    [one] { $count } položka znova skomprimovaná
    [few] { $count } položky znova skomprimované
   *[other] { $count } položiek znova skomprimovaných
}
edit-skipped = { $count ->
    [one] { $count } súbor preskočený
    [few] { $count } súbory preskočené
   *[other] { $count } súborov preskočených
}
edit-unencrypted = { $count ->
    [one] { $count } nový súbor nezašifrovaný
    [few] { $count } nové súbory nezašifrované
   *[other] { $count } nových súborov nezašifrovaných
}
summary-volumes = { $count ->
    [one] { $count } zväzok
    [few] { $count } zväzky
   *[other] { $count } zväzkov
}
summary-extract-would = { $count ->
    [one] Extrahovala by sa { $count } položka do priečinka { $dest }
    [few] Extrahovali by sa { $count } položky do priečinka { $dest }
   *[other] Extrahovalo by sa { $count } položiek do priečinka { $dest }
}
summary-skipped = preskočené: { $count }
summary-renamed = premenované: { $count }
summary-extracted = { $count ->
    [one] Extrahovaný { $count } súbor, { $size }, do priečinka { $dest }
    [few] Extrahované { $count } súbory, { $size }, do priečinka { $dest }
   *[other] Extrahovaných { $count } súborov, { $size }, do priečinka { $dest }
}
summary-create-would = { $count ->
    [one] Pridala by sa { $count } položka
    [few] Pridali by sa { $count } položky
   *[other] Pridalo by sa { $count } položiek
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Zapísané: { $what } – { $count } súbor, { $before } skomprimované na { $after } ({ $ratio })
    [few] Zapísané: { $what } – { $count } súbory, { $before } skomprimované na { $after } ({ $ratio })
   *[other] Zapísané: { $what } – { $count } súborov, { $before } skomprimované na { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } položka je v poriadku (prečítané: { $size })
    [few] Všetky { $count } položky sú v poriadku (prečítané: { $size })
   *[other] Všetkých { $count } položiek je v poriadku (prečítané: { $size })
}
summary-versions = { $count ->
    [one] { $count } verzia
    [few] { $count } verzie
   *[other] { $count } verzií
}
summary-versions-cut-short = { $count ->
    [one] { $count } verzia; posledná úprava bola prerušená
    [few] { $count } verzie; posledná úprava bola prerušená
   *[other] { $count } verzií; posledná úprava bola prerušená
}
summary-compacted = { $count ->
    [one] Archív { $name } bol zhutnený, ponechaná { $count } verzia
    [few] Archív { $name } bol zhutnený, ponechané { $count } verzie
   *[other] Archív { $name } bol zhutnený, ponechaných { $count } verzií
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Do archívu { $name } sa pridali údaje na obnovenie, ktoré { $mends }
summary-convert-would = { $count ->
    [one] Zapísala by sa { $count } položka
    [few] Zapísali by sa { $count } položky
   *[other] Zapísalo by sa { $count } položiek
}
summary-converted = { $count ->
    [one] Zapísané: { $what } – { $count } súbor, { $before } na { $after }
    [few] Zapísané: { $what } – { $count } súbory, { $before } na { $after }
   *[other] Zapísané: { $what } – { $count } súborov, { $before } na { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } položka, ktorú formát nedokáže obsahovať, bola vynechaná
    [few] { $text }; { $count } položky, ktoré formát nedokáže obsahovať, boli vynechané
   *[other] { $text }; { $count } položiek, ktoré formát nedokáže obsahovať, bolo vynechaných
}
summary-opened = Otvorené: { $path }
summary-wrote = Zapísané: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } spôsob otvorenia, postkvantový
        [few] { $count } spôsoby otvorenia, všetky postkvantové
       *[other] { $count } spôsobov otvorenia, všetky postkvantové
    }
    [some] { $count ->
        [one] { $count } spôsob otvorenia, klasický
        [few] { $count } spôsoby otvorenia, niektoré z nich klasické
       *[other] { $count } spôsobov otvorenia, niektoré z nich klasické
    }
   *[none] { $count ->
        [one] { $count } spôsob otvorenia
        [few] { $count } spôsoby otvorenia
       *[other] { $count } spôsobov otvorenia
    }
}
summary-signatures = { $count ->
    [0] Teraz bez podpisov
    [one] Teraz { $count } podpis
    [few] Teraz { $count } podpisy
   *[other] Teraz { $count } podpisov
}
summary-folders = { $count ->
    [one] { $count } otvorený priečinok
    [few] { $count } otvorené priečinky
   *[other] { $count } otvorených priečinkov
}
summary-projfs-on = Funkcia Windows Projected File System: zapnutá
summary-projfs-off = Funkcia Windows Projected File System: vypnutá
summary-projfs-restart_needed = Funkcia Windows Projected File System: zapne sa po reštartovaní systému Windows
summary-projfs-unsupported = Funkcia Windows Projected File System: tu nie je k dispozícii
summary-enabled-on = Funkcia Windows Projected File System bola zapnutá
summary-enabled-restart_needed = Funkcia Windows Projected File System bola zapnutá: bude fungovať po reštartovaní systému Windows
summary-enabled-declined = Funkcia Windows Projected File System nebola zapnutá: Windows nedostal povolenie
summary-key-made = Vytvorené: { $name } ({ $fingerprint })
summary-key-added = Pridané: { $name } ({ $fingerprint })
summary-key-deleted = Odstránené: { $name }
summary-key-exported = Kľúč bol exportovaný
summary-keys = { $count ->
    [one] { $count } kľúč
    [few] { $count } kľúče
   *[other] { $count } kľúčov
}
summary-certificates = { $count ->
    [one] { $count } certifikát
    [few] { $count } certifikáty
   *[other] { $count } certifikátov
}
job-no-clipboard = Schránka nie je dostupná
job-no-clipboard-body = Namiesto toho vyberte text úlohy a skopírujte ho.
job-copy-hint = Kopírovať názov, výsledok a denník úlohy
job-copied = Skopírované
job-progress-bytes = { $done } z { $total }
job-progress-entries = { $count ->
    [one] { $done } z { $count } položky
    [few] { $done } z { $count } položiek
   *[other] { $done } z { $count } položiek
}
job-progress-entries-done = { $count ->
    [one] { $count } položka
    [few] { $count } položky
   *[other] { $count } položiek
}
job-not-done = Nedokončené
job-hide-log = Skryť denník
job-log = Denník ({ $count })
job-show-report = Zobraziť správu
job-log-label = { $title }: denník
job-log-more = { $count ->
    [one] Ešte { $count } riadok: tlačidlo Kopírovať skopíruje celý denník.
    [few] Ešte { $count } riadky: tlačidlo Kopírovať skopíruje celý denník.
   *[other] Ešte { $count } riadkov: tlačidlo Kopírovať skopíruje celý denník.
}
jobs-none = Žiadne úlohy
jobs-finished = { $count ->
    [one] { $count } dokončená úloha
    [few] { $count } dokončené úlohy
   *[other] { $count } dokončených úloh
}
jobs-running = { $count ->
    [one] Prebieha { $count } úloha
    [few] Prebiehajú { $count } úlohy
   *[other] Prebieha { $count } úloh
}
jobs = Úlohy
jobs-resize = Zmeniť veľkosť panela úloh
jobs-clear = Vymazať dokončené
jobs-hide = Skryť
jobs-show = Zobraziť
jobs-list = Zoznam úloh

## The report of an extraction that met unsafe entries.

report-title = Položky, ktoré neboli extrahované tak, ako sú uložené
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Preskočené ({ $count })
report-renamed = Premenované ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = uložené ako
report-empty = Správa je prázdna.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Nič sa nezapísalo. To, čo nedokážu opraviť, sa stratí; extrahovaním však stále získate každý súbor, ku ktorému poškodenie nesiaha.
job-window-not-extracted = Neextrahované: po podpísaní sa zmenil.
job-window-changed-title = Archív { $name } sa po podpísaní zmenil
job-window-dont-extract = Neextrahovať
job-window-extract-anyway = Napriek tomu extrahovať
job-window-changed-warning = To, čo extrahujete, nemusí byť to, čo vytvoril podpisovateľ.
job-window-already-there = { $name } už existuje
job-window-skip = Preskočiť
job-window-keep-both = Ponechať oba
job-window-replace = Nahradiť
job-window-add-to-it = Pridať doň
job-window-add-to-it-hint = „Pridať doň“ pridá súbory do existujúceho archívu a opýta sa na tie, ktoré už obsahuje.
job-window-keep-both-hint = „Ponechať oba“ zapíše { $name } vedľa neho.
# How long a job has left: "2 min left".
job-time-left = Zostáva { $time }
job-window-open-folder = Otvoriť priečinok
job-window-skipped = Preskočené: archív zostal bez zmeny.
job-window-done = Hotovo
job-window-cancelled = Zrušené
job-window-failed = Úloha „{ $title }“ zlyhala
job-window-some-failed = Hotovo, neúspešné: { $failed } z { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } z { $count }
job-window-results = Výsledky

## Password and overwrite prompts.

password-needed = Vyžaduje sa heslo
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: položka „{ $name }“ je zašifrovaná.
password-this-job = BeeZip ho použije iba pre túto úlohu a nikdy ho neuloží.
overwrite-Replace = Nahradiť
overwrite-ReplaceAll = Nahradiť všetko
overwrite-Skip = Preskočiť
overwrite-SkipAll = Preskočiť všetko
overwrite-Rename = Ponechať oba
overwrite-already-in = { $name } už je v archíve { $archive }
overwrite-exists = Súbor s týmto názvom už existuje
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Nahradiť“ vloží nový súbor na jeho miesto; „Ponechať oba“ ho pridá pod novým názvom, napríklad „názov (1).txt“.
overwrite-extracting-hint = „Ponechať oba“ ho extrahuje pod novým názvom, napríklad „názov (1).txt“.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = všetky
bench-cell-all-threads = { $cell }, všetky vlákna
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } vlákno
    [few] { $cell }, { $count } vlákna
   *[other] { $cell }, { $count } vlákien
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Zobrazená rýchlosť
bench-compression-speed = Rýchlosť kompresie
bench-decompression-speed = Rýchlosť dekompresie
bench-codecs = Kodeky
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 vlákno · ■ niekoľko vlákien · ◆ všetky vlákna
bench-empty = Každá bunka sa tu zobrazí po dokončení.
bench-axis-compression = Rýchlosť kompresie, MB/s (logaritmická mierka)
bench-axis-decompression = Rýchlosť dekompresie, MB/s (logaritmická mierka)
bench-axis-size = Veľkosť po kompresii (menšia je vyššie)
bench-tip-size = { $percent } veľkosti ({ $size })
bench-tip-compressing = Kompresia: { $speed }, { $memory } pamäte
bench-tip-decompressing = Dekompresia: { $speed }, { $memory } pamäte
bench-results = Výsledky testu výkonu
bench-codec = Kodek
bench-compressing = Kompresia
bench-decompressing = Dekompresia
bench-memory-compressing = Pamäť pri kompresii
bench-memory-decompressing = Pamäť pri dekompresii
bench-time = Čas
# { $error } comes from the engine, in English.
bench-cell-failed = Zlyhalo: { $error }
bench-grid-default = Bežné kodeky a úrovne (približne 10 sekúnd)
bench-grid-full = Každý kodek na každej úrovni (niekoľko minút)
bench-grid-threads = zstd a xz na 1, 4 a všetkých vláknach (64 MB, približne minúta)
bench = Test výkonu
bench-pick-title = Test výkonu na súbore
bench-description = Každý kodek skomprimuje a dekomprimuje vzorku v pamäti. Nič sa nezapisuje.
bench-sample = Vzorka
bench-sample-own = Vlastná vzorka BeeZip: 8 MB textu, JSON, kódu, binárnych tabuliek a náhodných bajtov
bench-sample-file = Súbor, prečítaný ako 16 úsekov z celej jeho dĺžky
bench-file = Súbor
bench-cells-label = Bunky
bench-cancelled = { $cells ->
    [one] Zrušené po { $cells } bunke, { $secs } s.
    [few] Zrušené po { $cells } bunkách, { $secs } s.
   *[other] Zrušené po { $cells } bunkách, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } bunka za { $secs } s, logické procesory: { $cpus }.
    [few] { $cells } bunky za { $secs } s, logické procesory: { $cpus }.
   *[other] { $cells } buniek za { $secs } s, logické procesory: { $cpus }.
}
bench-failed = Neúspešné: { $count }.
bench-cell-of = Bunka { $cell } z { $count }: { $current }
bench-preparing = Pripravuje sa vzorka…

## About BeeZip, and the update banner.

about-notices-failed = Upozornenia sa nepodarilo načítať. Súbor THIRD_PARTY_NOTICES.md je vedľa súboru BeeZip.exe.
about-loading = Načítava sa…
about-checking = Kontroluje sa…
about-up-to-date = BeeZip { $version } je najnovšia verzia.
about-available-download = K dispozícii je BeeZip { $version }: stiahnete ho pomocou bannera pod kartami.
about-available-install = K dispozícii je BeeZip { $version }: nainštalujete ho pomocou bannera pod kartami.
about-store = Microsoft Store udržiava túto kópiu BeeZip aktuálnu.
about-check = Vyhľadať aktualizácie
about-update-check = Kontrola aktualizácií
about-title = O aplikácii BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, zostava { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, zostava { $profile }, commit { $commit }.
about-license = Licencia MIT alebo Apache-2.0, podľa vášho výberu.
about-formats = Formáty
about-read = Čítanie
about-encrypt = Šifrovanie
about-codecs = Kodeky: { $codecs }. Každý formát možno rozdeliť na zväzky („a.zip.001“…) a rozdelený archív sa otvorí z ktorejkoľvek časti.
about-notices = Upozornenia tretích strán
update-downloading-share = Sťahuje sa… { $share }
update-downloading = Sťahuje sa…
update-waiting = { $count ->
    [one] Čaká sa na dokončenie úlohy…
    [few] Čaká sa na dokončenie { $count } úloh…
   *[other] Čaká sa na dokončenie { $count } úloh…
}
update-installing = Inštaluje sa; BeeZip sa reštartuje…
update-available = K dispozícii je BeeZip { $version }.
update-whats-new = Novinky
update-download = Stiahnuť
update-when-jobs-finish = Aktualizovať po dokončení úloh
update-and-restart = Aktualizovať a reštartovať

## Copy as CLI.

cli-no-clipboard = Schránka nie je dostupná. Vyberte riadok vyššie a skopírujte ho.
cli-copy-hint = Kopírovať príkaz beezip, ktorý urobí to isté
cli-copy = Kopírovať ako CLI
cli-password-left-out = Heslo je vynechané; príkaz si oň vypýta.

## The preview pane.

preview-too-big = Tento obrázok má viac ako 16 MB, a to je na ukážku príliš veľa. Ak ho chcete otvoriť, extrahujte ho.
preview-cancelled = Ukážka bola zrušená.
preview-first-64k = Zobrazuje sa prvých 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Niektoré bajty neboli v kódovaní UTF-8 a zobrazujú sa ako �.
preview-load-more = Načítať viac
preview-sha256-no-clipboard = Namiesto toho vyberte SHA-256 a skopírujte ho.
preview-copy-sha256 = Kopírovať SHA-256
preview-copy-sha256-hint = Kopírovať SHA-256 súboru
preview-select = Ak chcete zobraziť ukážku súboru, vyberte ho.
preview-solid = Tento archív je súvislý: ukážka súboru dekóduje všetko, čo je v jeho bloku uložené pred ním, a to môže chvíľu trvať.
preview-files = Zobrazovať ukážky súborov

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Príkazy
palette-placeholder = Zadajte príkaz alebo akciu…
palette-no-match = Žiadny príkaz sa nezhoduje.
# The list of what matches what was typed, for screen readers.
palette-matches = Návrhy
form-no-arguments = Tento príkaz nemá žiadne argumenty.
form-choose = Vybrať…
form-default = Predvolené
form-one-per-line = Jeden na riadok

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dvojitým kliknutím obnovíte predvolenú šírku)
splitter-hint-height = { $label } (dvojitým kliknutím obnovíte predvolenú výšku)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Otvára archívy, postkvantový (age1pq1…)
key-kind-classic = Otvára archívy, klasický (age1…), pre staršie nástroje age
key-kind-signing = Podpisuje archívy (bzsig1…)
key-kind-short-post-quantum = Otvára archívy, postkvantový
key-kind-short-classic = Otvára archívy, klasický
key-kind-short-signing = Podpisuje archívy
key-kind-short-certificate = Certifikát
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, vystavil { $issuer }
contact-certificate-self = { $who }, samopodpísaný
contact-certificate-until = { $text }, platný do { $day }
contact-certificate-expired = { $text }, platnosť vypršala { $day }
keys-sealed-windows = Súkromné kľúče uchováva Windows zapečatené pre vaše konto a nikdy neopustia tento počítač, pokiaľ ich nezálohujete.
keys-sealed-macos = Súkromné kľúče sa uchovávajú vo vašej prihlasovacej kľúčenke (Keychain) a nikdy neopustia tento Mac, pokiaľ ich nezálohujete.
keys-sealed-other = Súkromné kľúče sa uchovávajú v súboroch, ktoré môžete čítať iba vy, rovnako ako to robia age a ssh.
keys-no-clipboard-body = Kliknite do okna a skúste to znova.
keys-backup-title = Zálohovať „{ $name }“
keys-backup-description = Ktokoľvek, kto to má, môže otvoriť to, čo kľúč otvára, alebo podpisovať vaším menom. Uchovávajte to offline na bezpečnom mieste.
keys-private-copied = Súkromný kľúč bol skopírovaný
keys-certificate-copied = Certifikát „{ $name }“ bol skopírovaný
keys-public-copied = Verejný kľúč „{ $name }“ bol skopírovaný
keys-show-private-question = Zobraziť súkromný kľúč „{ $name }“?
keys-show-private-body = { $signing ->
    [yes] Ktokoľvek, kto ho má, môže otvoriť to, čo otvára, alebo podpisovať vaším menom.
   *[no] Ktokoľvek, kto ho má, môže otvoriť to, čo otvára.
}
keys-show-it = Zobraziť ho
keys-delete-own-signing = Týmto kľúčom už nebudete môcť podpisovať.
keys-delete-own = Archívy, ktoré otvára iba tento kľúč, už nebude možné otvoriť.
keys-delete-contact = Archívy, ktoré vytvoríte, ho už nebudú ponúkať.
keys-delete-question = Odstrániť „{ $name }“?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, pridaný { $date }
# { $reason } comes from the system, in English.
keys-refused = Jeho podpisy sa rozpoznajú; archívy preň nemožno zašifrovať: { $reason }
keys-copy-certificate = Kopírovať certifikát „{ $name }“
keys-copy-public = Kopírovať verejný kľúč „{ $name }“
keys-copy-certificate-hint = Kopírovať certifikát (PEM)
keys-copy-public-hint = Kopírovať verejný kľúč na zdieľanie
keys-backup-hint = Zobraziť súkromný kľúč na zálohovanie
keys-backup = Zálohovať…
keys-delete-name = Odstrániť „{ $name }“
keys-ready = Kľúč „{ $name }“ je pripravený
keys-ready-signing = Vyberte ho v časti Podpísať pomocou.
keys-ready-share = Zdieľajte jeho verejný kľúč, aby pre vás mohli ostatní šifrovať.
keys-make = Vytvoriť kľúč
keys-name-placeholder = Názov, napríklad Práca
keys-what-for = Na čo slúži
keys-make-button = Vytvoriť
keys-add = Pridať kľúč alebo certifikát
filter-keys-certificates = Kľúče a certifikáty
keys-one-of-yours = „{ $name }“ je jeden z vašich kľúčov
keys-add-hint = Verejný kľúč (age1…, age1pq1…, bzsig1…) alebo niečí certifikát (.cer, .crt, .der, .pem) sa stane kontaktom; súkromný kľúč sa stane vaším.
keys-whose = Čí je
keys-paste-instead = Radšej vložiť
keys-key = Kľúč
keys-paste-placeholder = Sem vložte kľúč alebo certifikát
keys-from-file = Zo súboru…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Možno preň šifrovať a podpisovať ním
certificate-can-encrypt = Možno preň šifrovať
certificate-can-sign = Možno ním podpisovať
certificate-cant = Nemožno použiť
certificate-key-software = jeho súkromný kľúč je tu
certificate-key-smart-card = jeho súkromný kľúč je na čipovej karte
certificate-key-tpm = jeho súkromný kľúč je v TPM
certificate-key-file = jeho súkromný kľúč je v súbore
certificate-no-key = súkromný kľúč tu nie je
certificate-untrusted = systém mu nedôveruje
certificate-expired = platnosť vypršala
certificates-list-failed = Certifikáty sa nepodarilo načítať: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Žiadny certifikát v úložiskách Osobné a Iní ľudia nedokáže šifrovať ani podpisovať.
certificates-none-macos = Žiadny certifikát vo vašej kľúčenke (Keychain) nedokáže šifrovať ani podpisovať.
certificates-none-other = V Linuxe pochádzajú certifikáty zo súborov: vyberte ho v časti Ľudia a kľúče.
certificates-title = Certifikáty
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Vystavil { $issuer }, { $algorithm }, platný do { $date }
certificate-line-store = Vystavil { $issuer }, { $algorithm }, platný do { $date }, v úložisku { $store }
certificate-store-other-people = Iní ľudia
certificate-store-personal = Osobné
certificate-cant-encrypt = Nemožno šifrovať: { $reason }
keys-yours = Vaše kľúče
# { $sealed } says where the private keys are kept.
keys-yours-description = Kľúče, pre ktoré možno šifrovať archívy, a kľúče, ktoré ich podpisujú. { $sealed }
keys-list-failed = Vaše kľúče sa nepodarilo načítať: { $error }
keys-none = Zatiaľ žiadne kľúče.
keys-contacts = Kontakty
keys-contacts-description = Verejné kľúče a certifikáty iných ľudí podľa mena, na šifrovanie pre nich a rozpoznanie ich podpisov.
keys-no-contacts = Zatiaľ žiadne kontakty.
certificates-description = Certifikáty v systéme, ktoré dokážu šifrovať alebo podpisovať archívy.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = cesta vystupuje von pomocou ..
skip-reason-outside-dest = mimo cieľového priečinka
skip-reason-links-disabled = prepojenia sú vypnuté
skip-reason-link-outside = prepojenie mimo cieľa
skip-reason-link-target-missing = cieľ prepojenia chýba
skip-reason-invalid-path = neplatná cesta
skip-reason-unsupported = nepodporované
skip-reason-unreadable = nečitateľné
skip-reason-exists = už existuje
skip-reason-not-newer = nie je novší
skip-reason-blocked = blokované
skip-reason-link-failed = prepojenie sa nepodarilo vytvoriť
