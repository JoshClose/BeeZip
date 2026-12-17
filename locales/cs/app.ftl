# BeeZip's app, in Czech (cs).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (cs): the words this translation uses throughout.
# archive → archiv
# entry → položka (archivu)
# item (a file or folder, as Explorer counts them) → položka
# file → soubor
# folder → složka
# extract → extrahovat, extrahování (Windows: „Extrahovat vše…“)
# compress → komprimovat, komprese (Windows: „Komprimovat do…“); pack → zabalit
# add → přidat
# open → otevřít
# test → otestovat, testování
# convert → převést, převod
# repair → opravit, oprava (the command, „Opravit“)
# mend → opravit (what recovery data does); rebuild → obnovit
# recovery data → data pro obnovení
# recovery key → obnovovací klíč (as BitLocker's)
# password → heslo
# key → klíč
# public key → veřejný klíč; private key → soukromý klíč; signing key → podpisový klíč
# contact → kontakt
# certificate → certifikát; certificate's subject → předmět; issued by → vystavitel, vystavil
# fingerprint → otisk (a finger's: otisk prstu)
# signature / sign → podpis / podepsat; signer → podepisující
# encrypt / encrypted → zašifrovat, šifrovat / zašifrovaný; encrypt to someone → zašifrovat pro někoho
# unlock → odemknout
# way in → způsob otevření (plural: způsoby otevření)
# post-quantum / classic → postkvantový / klasický
# overwrite → přepsat; replace → nahradit (Windows: „Nahradit soubor v cíli“)
# skip → přeskočit; leave out (a pattern) → vynechat
# job → úloha (job window → okno úlohy)
# version → verze
# compact → zhutnit (as Access's „Zhutnit a opravit databázi“)
# cut short (an edit) → přerušený; cut back (to a version) → vrátit na verzi
# in place → na místě
# damaged / damage → poškozený / poškození
# settings → nastavení (the page: Nastavení)
# preview → náhled
# preview pane → podokno náhledu
# right-click menu → místní nabídka
# Explorer → Průzkumník souborů (short: Průzkumník)
# open as a folder → otevřít jako složku
# open with BeeZip → otevřít v aplikaci BeeZip
# put in archive → vložit do archivu
# mark of the web → označení stažení z internetu
# link → odkaz (symbolic link → symbolický odkaz; hard link → pevný odkaz)
# solid → souvislý (archiv)
# volume (of a split archive) → svazek
# codec → kodek
# compression level → úroveň komprese
# benchmark → test výkonu
# tab → karta
# command line → příkazový řádek
# This PC → Tento počítač
# security key → klíč zabezpečení
# Projected File System → funkce Windows Projected File System (Windows keeps its English name)
# size units → B, kB, MB, GB, TB, PB (as Explorer shows them)
# The user is addressed formally (vykání), as Windows 11 does, with "vy" and "váš" in lowercase;
# past participles that would show the user's gender are avoided. A { $name } that would need
# a case gets a noun before it (archiv { $name }), quotes, or a colon.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip to nemůže najít.
error-UnsupportedFormat = BeeZip nemůže otevřít tento typ souboru.
error-UnsupportedOperation = BeeZip tuto akci s tímto archivem provést nemůže.
error-PasswordRequired = Je potřeba heslo.
error-WrongPassword = Heslo je nesprávné.
error-Corrupt = Archiv je poškozený.
error-OutsideSandbox = To je mimo složky, do kterých tady BeeZip smí zapisovat.
error-KeyRequired = Je to zašifrované a nic, co je tady k dispozici, to neotevře.
error-SignatureRequired = Není to podepsané tím, kým to podepsané být musí.
error-Conflict = Něco už tam je.
error-LimitExceeded = Překračuje to jeden z limitů aplikace BeeZip.
error-Cancelled = Zrušeno.
error-BackendUnavailable = Něco, co k tomu BeeZip potřebuje, není k dispozici.
error-Io = Soubor se nepodařilo přečíst nebo zapsat.
error-Unsafe = Některé položky byly vynechány: jejich extrahování nebylo bezpečné.
error-InvalidArgs = BeeZip dostal požadavek, který nemůže splnit.
error-Internal = V aplikaci BeeZip došlo k chybě.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } poškozená položka ({ $what })
    [few] { $count } poškozené položky ({ $what })
    [many] { $count } poškozené položky ({ $what })
   *[other] { $count } poškozených položek ({ $what })
}
error-already-exists = `{ $path }` už existuje
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } nebezpečná položka byla přeskočena
    [few] { $count } nebezpečné položky byly přeskočeny
    [many] { $count } nebezpečné položky bylo přeskočeno
   *[other] { $count } nebezpečných položek bylo přeskočeno
}; { $files ->
    [one] { $files } soubor byl extrahován do složky { $dest }
    [few] { $files } soubory byly extrahovány do složky { $dest }
    [many] { $files } souboru bylo extrahováno do složky { $dest }
   *[other] { $files } souborů bylo extrahováno do složky { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Položka `{ $entry }` nebyla extrahována: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Archiv obsahuje data pro obnovení, která ho mohou opravit: { $command }
error-recovery-mends = { $error }. Archiv je poškozený na { $places ->
    [one] { $places } místě
    [few] { $places } místech
    [many] { $places } místa
   *[other] { $places } místech
} ({ $size }) a data pro obnovení ho mohou opravit: { $command }
error-recovery-mends-itself = { $error }. Archiv je poškozený na { $places ->
    [one] { $places } místě
    [few] { $places } místech
    [many] { $places } místa
   *[other] { $places } místech
} v samotných datech pro obnovení a data pro obnovení ho mohou opravit: { $command }
error-recovery-too-much = { $error }. Archiv je poškozený na { $places ->
    [one] { $places } místě
    [few] { $places } místech
    [many] { $places } místa
   *[other] { $places } místech
} ({ $size }) a to je víc, než data pro obnovení opraví (nejvýše { $most ->
    [one] { $most } místo
    [few] { $most } místa
    [many] { $most } místa
   *[other] { $most } míst
} nebo souvislý úsek { $run }), takže ho opravit nemohou
error-recovery-too-much-itself = { $error }. Archiv je poškozený na { $places ->
    [one] { $places } místě
    [few] { $places } místech
    [many] { $places } místa
   *[other] { $places } místech
} v samotných datech pro obnovení a to je víc, než data pro obnovení opraví (nejvýše { $most ->
    [one] { $most } místo
    [few] { $most } místa
    [many] { $most } místa
   *[other] { $most } míst
} nebo souvislý úsek { $run }), takže ho opravit nemohou
error-recovery-no-damage = { $error }. Data pro obnovení v části, kterou pokrývají, nenacházejí žádné poškození, takže tohle opravit nemohou

## The welcome screen, shown with no archive open.

welcome-drop-here = Přetáhněte sem soubory
welcome-drop-to-open = Pusťte a otevře se
welcome-intro = Přetáhněte sem archiv a procházejte ho, nebo soubory a složky a zabalte je do nového archivu. BeeZip čte zip, 7z, RAR, tar a komprimované soubory včetně rozdělených archivů.
welcome-open = Otevřít archiv…
welcome-open-as-folder = Otevřít jako složku…
welcome-open-as-folder-title = Zobrazit archiv jako složku, kterou může použít jakýkoli program
welcome-new = Nový archiv…
welcome-settings = Nastavení
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K zobrazí všechny příkazy.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Otevírat archivy v aplikaci BeeZip?
default-app-choose = Zvolit BeeZip…
default-app-not-now = Teď ne
default-app-close = Zavřít
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows vám umožňuje zvolit BeeZip pro každý typ, který používáte, na stránce aplikace BeeZip v Nastavení.
default-app-windows-settings = Windows vám umožňuje zvolit BeeZip pro každý typ, který používáte, v Nastavení → Aplikace → Výchozí aplikace.
default-app-other = BeeZip se stane aplikací pro zip, 7z, tar a další archivy, které čte.
default-app-macos = BeeZip se stane aplikací pro zip, 7z, tar a další archivy, které čte. macOS vás může požádat o potvrzení.
default-app-choosing = Volba aplikace BeeZip
default-app-another = Jiná aplikace

opening-title = Otevírání archivů
opening-description = { $platform ->
    [windows] Aplikace, ve které Průzkumník souborů otevírá jednotlivé typy archivů.
    [macos] Aplikace, ve které Finder otevírá jednotlivé typy archivů.
   *[other] Aplikace, ve které váš správce souborů otevírá jednotlivé typy archivů.
}
opening-now = Aktuálně
opening-checking = Probíhá kontrola…
opening-check-failed = Kontrola se nezdařila: { $error }
opening-unknown = Systém neuvádí, která aplikace otevírá jednotlivé typy.
opening-windows-asks = Windows se zeptá
opening-no-app = Žádná aplikace
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip z obchodu Microsoft Store
opening-copy-in = BeeZip ve složce { $folder }
opening-another-copy = Jiná kopie aplikace BeeZip
opening-no-types = Zatím žádné typy
opening-not-installed = Tato kopie aplikace BeeZip není nainstalovaná, takže typy souborů nemění.
opening-default-apps = Výchozí aplikace
opening-default-apps-title = Stránka aplikace BeeZip v Nastavení Windows, kde ji zvolíte pro jednotlivé typy
opening-with-beezip = Otevírat archivy v aplikaci BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Nastavení
settings-description = Změny se ukládají průběžně.
settings-created-later = (vytvoří se, až změníte nastavení)
settings-open-config = Otevřít config.toml
settings-opening-config = Otevírání souboru config.toml
settings-show-in-folder = Zobrazit ve složce
settings-showing-config = Zobrazení souboru config.toml
settings-done = Hotovo
settings-load-failed = Nastavení nejde načíst: { $error }
settings-config-broken = Soubor config.toml nejde použít, takže BeeZip do jeho opravy používá výchozí hodnoty. Změna nastavení tady soubor opraví, pokud je to stále platný TOML.
settings-paths-none = Žádné

settings-appearance = Vzhled
settings-theme = Motiv
settings-theme-hint = { $platform ->
    [macos] Možnost Podle systému se řídí světlým nebo tmavým režimem macOS.
    [linux] Možnost Podle systému se řídí světlým nebo tmavým režimem systému.
   *[windows] Možnost Podle systému se řídí světlým nebo tmavým režimem Windows.
}
theme-system = Podle systému
theme-light = Světlý
theme-dark = Tmavý

settings-language = Jazyk
settings-language-system = { $platform ->
    [macos] Stejný jako macOS ({ $name })
    [linux] Stejný jako systém ({ $name })
   *[windows] Stejný jako Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Aplikace, její okna úloh, nabídka Průzkumníka souborů a podokno náhledu. Příkazový řádek zůstává v angličtině.
   *[other] Aplikace. Příkazový řádek zůstává v angličtině.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Přeložil Claude (AI).
settings-language-correct = Navrhnout opravu
settings-language-pseudo = Pseudojazyk pro testování

settings-extracting = Extrahování
settings-extract-overwrite = Soubor už existuje
overwrite-ask = Zeptat se
overwrite-always = Nahradit ho
overwrite-newer = Nahradit ho, pokud je kopie v archivu novější
overwrite-rename = Ponechat oba a nový přejmenovat
overwrite-never = Ponechat stávající soubor
settings-links = Odkazy
settings-links-hint = Když je to vypnuté, symbolické a pevné odkazy v archivu se přeskočí.
settings-links-check = Vytvářet odkazy, které archiv obsahuje
settings-motw = Označení stažení
settings-motw-hint = { $platform ->
    [macos] macOS zkontroluje aplikaci označenou jako staženou z internetu, než se poprvé otevře.
   *[other] Windows před otevřením souborů označených jako stažené z internetu zobrazí upozornění.
}
settings-motw-all = { $platform ->
    [macos] Ponechat ho u extrahovaných souborů, jako to dělá Archivační nástroj
   *[other] Ponechat ho u extrahovaných souborů, jako to dělá Průzkumník souborů
}
settings-motw-none = Nepřidávat ho
settings-names = Kódování názvů
settings-names-hint = Pro názvy, které archiv ukládá jako bajty: archivy zip bez příznaku UTF-8 a archivy tar. Každá karta si může zvolit vlastní.
settings-threads = Vlákna
settings-extract-threads-hint = Pro zip a xz. 0 znamená jedno na jádro; 1 použije jedno.

settings-editing = Úpravy
settings-editing-description = Přidávání souborů do archivu z dialogu pro přidání nebo příkazem beezip add.
settings-edit-overwrite = Položka už existuje

settings-creating = Vytváření
settings-create-threads-hint = 0 znamená jedno na jádro.
settings-recovery = Data pro obnovení
settings-recovery-hint = Pro nové archivy .bhive vytvořené přes Nový archiv a z příkazového řádku: umožní příkazu Opravit obnovit poškozené části bajt po bajtu.
settings-codec = Kodek pro jednotlivé soubory
settings-codec-hint = Co použije beezip compress, když není zadaný kodek.

settings-levels = Úrovně komprese
settings-levels-description = { $platform ->
    [windows] Úroveň, na kterou BeeZip komprimuje, když žádnou nezvolíte, například z nabídky Průzkumníka souborů nebo z příkazového řádku. Začínají na ní i Nový archiv a Přidat soubory. Nižší je rychlejší, vyšší vytváří menší soubory. Dokud nepohnete posuvníkem, každý formát si ponechá vlastní výchozí úroveň.
   *[other] Úroveň, na kterou BeeZip komprimuje, když žádnou nezvolíte, například z příkazového řádku. Začínají na ní i Nový archiv a Přidat soubory. Nižší je rychlejší, vyšší vytváří menší soubory. Dokud nepohnete posuvníkem, každý formát si ponechá vlastní výchozí úroveň.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Pro { $what }.
settings-levels-and = { $first } a { $second }
settings-levels-files = soubory { $list }
settings-levels-streams = datové proudy { $name }
settings-levels-archives = archivy { $list }
settings-levels-default-of = Výchozí úroveň pro { $name } je { $level }.
level-default = { $level } (výchozí)
level-reset = Vrátit { $name } na výchozí úroveň
level-reset-all-title = Zpět na výchozí hodnoty
level-reset-title = Zpět na výchozí hodnotu { $level }

settings-limits = Limity
settings-limits-description = Co zastaví zip bomby a nekontrolovaně rostoucí archivy. Prázdné pole vrátí limit na výchozí hodnotu.
settings-expansion = Nárůst
settings-expansion-hint = Nejvýše kolikrát může archiv narůst: rozbalená velikost vůči komprimované velikosti.
settings-entries = Položky
settings-entries-hint = Nejvyšší počet položek, které archiv může obsahovat.
settings-memory = Paměť dekodéru
settings-memory-hint = V MB, pro každý dekodér.
settings-total = Celková velikost
settings-total-hint = Nejvíc, co může jedna úloha rozbalit, v bajtech.
settings-unlimited = Neomezeno

settings-job-windows = Okna úloh
settings-job-windows-description = Nabídka Průzkumníka souborů otevře jedno pro každé kliknutí: Extrahovat sem, Otestovat archiv, Přidat do…
settings-when-done = Po dokončení
settings-close-when-done = Zavřít okno po úspěchu, kdy se nic nepřeskočilo ani nepřejmenovalo

settings-store = Microsoft Store
settings-store-description = Tuto kopii aplikace BeeZip udržuje aktuální Microsoft Store.
settings-store-local-cache = Tato nastavení jsou ve vlastní složce balíčku z obchodu Microsoft Store, kterou Windows při odinstalaci aplikace BeeZip odebere.
settings-updates = Aktualizace
settings-updates-description = BeeZip zjišťuje nejnovější verzi na GitHubu. Aktualizace se stáhne a nainstaluje, jen když na ni kliknete.
settings-look-for-updates = Hledat aktualizace
settings-updates-check = Při spuštění aplikace BeeZip, nejvýše jednou denně

settings-mcp = Server MCP
settings-mcp-description = Pro beezip mcp, který používají asistenti AI. Jeho přepínače --root a --read-only mají před tímto nastavením přednost.
settings-mcp-roots = Smí zapisovat do
settings-mcp-roots-hint = Jedna složka na řádek. Bez nich mohou asistenti archivy číst, ale nic nezapíšou.
settings-read-only = Jen pro čtení
settings-read-only-check = Nabízet jen příkazy, které nezapisují

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Nabídka Průzkumníka
explorer-description = Položky aplikace BeeZip v místní nabídce Průzkumníka souborů a její podokno náhledu pro váš účet Windows.
explorer-menu = Nabídka
explorer-checking = Probíhá kontrola…
explorer-only-windows = Nabídka Průzkumníka je jen ve Windows.
explorer-check-failed = Nabídku nejde zkontrolovat: { $error }
explorer-installed-top = Nainstalováno: položky na nejvyšší úrovni
explorer-installed-submenu = Nainstalováno: podnabídka „BeeZip“
explorer-installed-modern-dev = Nainstalováno: nabídka Windows 11, jako vývojový balíček
explorer-installed-modern = Nainstalováno: nabídka Windows 11
explorer-from-store = Poskytuje balíček z obchodu Microsoft Store
explorer-not-installed = Nenainstalováno
explorer-other-store = Je nainstalovaný i BeeZip z obchodu Microsoft Store, takže Průzkumník souborů zobrazuje dvě nabídky BeeZip. Jeden z nich odinstalujte.
explorer-other-installer = BeeZip z instalačního programu nebo přenosná kopie má také nabídku, takže Průzkumník souborů zobrazuje dvě nabídky BeeZip. Jeden z nich odinstalujte, nebo jeho nabídku odeberte v jeho Nastavení.
explorer-install-question = Přidat BeeZip do místní nabídky Průzkumníka souborů?
explorer-install = Nainstalovat
explorer-repair-question = Znovu zaregistrovat nabídku aplikace BeeZip v Průzkumníku? Tím se opraví nabídka, která přestala fungovat.
explorer-repair = Opravit
explorer-remove-question = Odebrat BeeZip z místní nabídky Průzkumníka souborů? Tato nastavení zůstanou pro případ, že ji znovu nainstalujete.
explorer-remove = Odebrat
explorer-cancel = Zrušit
explorer-layout = Rozložení
explorer-layout-modern-hint = Nabídka Windows 11 vždy zobrazuje podnabídku.
explorer-layout-hint = Když je to vypnuté, každá položka je na nejvyšší úrovni nabídky.
explorer-layout-check = Zobrazit položky v podnabídce „BeeZip“
explorer-items = Položky
explorer-items-hint = Položky pro archivy se zobrazují jen u archivů.
explorer-preview = Podokno náhledu
explorer-preview-store-hint = Podokno náhledu Průzkumníka souborů (Alt+P) zobrazí obsah vybraného archivu. Balíček z obchodu Microsoft Store má náhled vždy, takže když je to vypnuté, podokno místo toho uvede, že náhledy jsou vypnuté.
explorer-preview-hint = Podokno náhledu Průzkumníka souborů (Alt+P) zobrazí obsah vybraného archivu, i když tento typ otevírá jiná aplikace.
explorer-preview-check = Zobrazovat obsah archivů v podokně náhledu
explorer-preview-skipped = { $count ->
    [one] { $types } si ponechává náhled z jiné aplikace.
    [few] { $types } si ponechávají náhled z jiné aplikace.
    [many] { $types } si ponechávají náhled z jiné aplikace.
   *[other] { $types } si ponechávají náhled z jiné aplikace.
}
menu-item-open = Otevřít v aplikaci BeeZip
menu-item-open-folder = Otevřít jako složku
menu-item-extract-here = Extrahovat sem
menu-item-extract-folder = Extrahovat do „a\“
menu-item-extract-to = Extrahovat do…
menu-item-test = Otestovat archiv
menu-item-close-folder = Zavřít (u otevřené složky)
menu-item-add-zip = Přidat do „a.zip“
menu-item-add-bhive = Přidat do „a.bhive“
menu-item-add-7z = Přidat do „a.7z“
menu-item-add-tar-zst = Přidat do „a.tar.zst“
menu-item-compress-to = Komprimovat do…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = K otevření tohoto archivu pomocí hesla je potřeba { $need } GB paměti, což je víc než polovina z celkových { $total } GB tohoto počítače. Jiné programy se mohou do dokončení zpomalit.
memory-question-ask = Použít tolik paměti?
memory-use = Použít
memory-dont = Neotevírat
update-store = Tuto kopii aplikace BeeZip udržuje aktuální Microsoft Store.
update-not-built = Toto sestavení aplikace BeeZip aktualizace nehledá.
update-off = Hledání aktualizací je v Nastavení vypnuté.
update-portable = Přenosná kopie aplikace BeeZip aktualizace neinstaluje: novou verzi stáhněte z banneru.
update-none = Není žádná aktualizace k instalaci: nejdřív vyhledejte aktualizace.
# { $error } is the updater's own message, in English.
update-download-failed = Aktualizaci na verzi { $version } nejde stáhnout: { $error }
update-install-failed = Aktualizaci na verzi { $version } nejde nainstalovat: { $error }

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
duration-hours = { $h } h { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Motiv: { $theme }
# Beside the theme in use now.
palette-current = aktuální

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automaticky: UTF-8, jinak znaková stránka Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, západní Evropa (850)
encoding-cp852 = DOS, střední Evropa (852)
encoding-cp866 = DOS, cyrilice (866)
encoding-cp932 = Japonština, Shift-JIS (932)
encoding-euc-jp = Japonština, EUC-JP
encoding-cp936 = Čínština (zjednodušená), GBK (936)
encoding-gb18030 = Čínština (zjednodušená), GB18030
encoding-cp950 = Čínština (tradiční), Big5 (950)
encoding-cp949 = Korejština (949)
encoding-cp874 = Thajština (874)
encoding-cp1250 = Windows, střední Evropa (1250)
encoding-cp1251 = Windows, cyrilice (1251)
encoding-cp1252 = Windows, západní Evropa (1252)
encoding-cp1253 = Windows, řečtina (1253)
encoding-cp1254 = Windows, turečtina (1254)
encoding-cp1255 = Windows, hebrejština (1255)
encoding-cp1256 = Windows, arabština (1256)
encoding-cp1257 = Windows, pobaltské jazyky (1257)
encoding-cp1258 = Windows, vietnamština (1258)
encoding-koi8-r = Cyrilice, KOI8-R
encoding-koi8-u = Cyrilice, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cyrilice (ISO 8859-5)
encoding-iso-8859-7 = Řečtina (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } nejde přečíst: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Běží { $count } úloha. Zrušit ji a ukončit aplikaci?
    [few] Běží { $count } úlohy. Zrušit je a ukončit aplikaci?
    [many] Běží { $count } úlohy. Zrušit je a ukončit aplikaci?
   *[other] Běží { $count } úloh. Zrušit je a ukončit aplikaci?
}
close-guard-close-question = { $count ->
    [one] Běží { $count } úloha. Zrušit ji a zavřít okno?
    [few] Běží { $count } úlohy. Zrušit je a zavřít okno?
    [many] Běží { $count } úlohy. Zrušit je a zavřít okno?
   *[other] Běží { $count } úloh. Zrušit je a zavřít okno?
}
close-guard-quit = Zrušit a ukončit
close-guard-close = Zrušit a zavřít
close-guard-keep-working = Pokračovat v práci

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Čtení „{ $name }“
job-adding = Přidávání „{ $name }“
job-deleting = Odstraňování „{ $name }“
job-exporting = Exportování „{ $name }“
job-making = Vytváření „{ $name }“

## Buttons many dialogs share.

dialog-done = Hotovo
dialog-cancel = Zrušit
dialog-close = Zavřít
dialog-browse = Procházet…
dialog-dismiss = Skrýt

## A tab's name encoding.

encoding-as-settings = Podle nastavení
encoding-hint = Pro názvy, které archiv ukládá jako bajty: archivy zip bez příznaku UTF-8 a archivy tar. Pokud názvy vypadají špatně, zvolte jiné.
encoding-title = Kódování názvů pro archiv { $name }
encoding-read-as = Číst názvy jako

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Vypnuto
recovery-amount-suggested = { $amount } (doporučeno)
# { $run } is a size: "31.2 MiB".
recovery-mends = opraví až { $places ->
    [one] { $places } poškozené místo
    [few] { $places } poškozená místa
    [many] { $places } poškozeného místa
   *[other] { $places } poškozených míst
} nebo souvislý úsek { $run }
recovery-mends-each-part = opraví až { $places ->
    [one] { $places } poškozené místo
    [few] { $places } poškozená místa
    [many] { $places } poškozeného místa
   *[other] { $places } poškozených míst
} nebo souvislý úsek { $run } v každé ze svých { $parts } částí
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Poslední úprava není pokrytá: { $size } zapsala verze aplikace BeeZip bez dat pro obnovení.
recovery-no-damage = V části pokryté daty pro obnovení není žádné poškození.
recovery-damaged-own = Poškozeno na { $count ->
    [one] { $count } místě
    [few] { $count } místech
    [many] { $count } místa
   *[other] { $count } místech
} v samotných datech pro obnovení
recovery-damaged = Poškozeno na { $count ->
    [one] { $count } místě
    [few] { $count } místech
    [many] { $count } místa
   *[other] { $count } místech
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; data pro obnovení to mohou opravit.
recovery-damage-too-much = { $where }: víc, než data pro obnovení opraví (nejvýše { $places ->
    [one] { $places } místo
    [few] { $places } místa
    [many] { $places } místa
   *[other] { $places } míst
} nebo souvislý úsek { $run }).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok
    [few] { $count } bloky
    [many] { $count } bloku
   *[other] { $count } bloků
} samotných dat pro obnovení
repair-places = { $count ->
    [one] { $count } poškozené místo
    [few] { $count } poškozená místa
    [many] { $count } poškozeného místa
   *[other] { $count } poškozených míst
} ({ $size })
repair-places-and-own = { $places } a { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Archiv { $name } byl opraven na místě, obnoveno: { $rebuilt }
repair-mended-into = Archiv { $name } byl opraven do souboru { $out }, obnoveno: { $rebuilt }
repair-couldnt-mend = Archiv { $name } nejde opravit
repair-unmendable-parts = { $count ->
    [one] { $count } část s větším poškozením, než její data pro obnovení opraví, zůstala beze změny
    [few] { $count } části s větším poškozením, než jejich data pro obnovení opraví, zůstaly beze změny
    [many] { $count } části s větším poškozením, než jejich data pro obnovení opraví, zůstalo beze změny
   *[other] { $count } částí s větším poškozením, než jejich data pro obnovení opraví, zůstalo beze změny
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Archiv { $name } byl vrácen na verzi { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = archiv { $name } byl vrácen na verzi { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Archiv { $name } opravu nepotřeboval: data pro obnovení nenacházejí žádné poškození
repair-not-needed = Archiv { $name } opravu nepotřeboval

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Heslo
slot-recovery-key = Obnovovací klíč
slot-public-key = Veřejný klíč
slot-post-quantum-key = Postkvantový veřejný klíč
slot-rsa-certificate = Certifikát RSA
slot-ec-p256 = Certifikát EC nebo Tento počítač (P-256)
slot-ec-p384 = Certifikát EC (P-384)
slot-security-key = Klíč zabezpečení nebo Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Tento počítač
way-security-key = Klíč zabezpečení
way-ec-p256 = Certifikát EC (P-256)

recipient-empty = Vložte veřejný klíč nebo zadejte jméno kontaktu.
recipient-private-key = To je soukromý klíč: kdokoli, kdo ho má, otevře vše, co tento klíč otevírá. Vložte místo něj veřejný klíč (age1…).
recipient-signing-key = To je podpisový klíč (bzsig1…): ověřuje podpisy a archivy pro něj zašifrovat nejde.
recipient-unknown = Není to veřejný klíč (age1… nebo age1pq1…) ani jméno kontaktu.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (váš)

protection-only-here-this-pc = Tento počítač ho otevře jen na tomto počítači. Přidejte také heslo, obnovovací klíč, klíč zabezpečení nebo klíč jiné osoby, aby ho šlo otevřít i jinde.
protection-only-here-hello = Windows Hello ho otevře jen na tomto počítači. Přidejte také heslo, obnovovací klíč, klíč zabezpečení nebo klíč jiné osoby, aby ho šlo otevřít i jinde.
protection-only-here-both = Tento počítač a Windows Hello ho otevřou jen na tomto počítači. Přidejte také heslo, obnovovací klíč, klíč zabezpečení nebo klíč jiné osoby, aby ho šlo otevřít i jinde.
protection-others-could-forge = Kdokoli, kdo ho může otevřít, by mohl vytvořit i archiv, který otevře vaše heslo.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Odolá kvantovým počítačům: všechny způsoby otevření jsou postkvantové.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Neodolá kvantovým počítačům: { $names } používá klasické klíče.
    [few] Neodolá kvantovým počítačům: { $names } používají klasické klíče.
    [many] Neodolá kvantovým počítačům: { $names } používají klasické klíče.
   *[other] Neodolá kvantovým počítačům: { $names } používají klasické klíče.
}

recovery-key-length = Obnovovací klíč má 48 číslic; tento má { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Ve skupině { $group } ({ $digits }) je překlep.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = { $bits ->
    [one] Přibližně { $bits } bit: velmi slabé, uhodne se během chvilky.
    [few] Přibližně { $bits } bity: velmi slabé, uhodne se během chvilky.
    [many] Přibližně { $bits } bitu: velmi slabé, uhodne se během chvilky.
   *[other] Přibližně { $bits } bitů: velmi slabé, uhodne se během chvilky.
}
strength-weak = { $bits ->
    [one] Přibližně { $bits } bit: slabé. Bezpečnější jsou čtyři nebo více náhodných slov.
    [few] Přibližně { $bits } bity: slabé. Bezpečnější jsou čtyři nebo více náhodných slov.
    [many] Přibližně { $bits } bitu: slabé. Bezpečnější jsou čtyři nebo více náhodných slov.
   *[other] Přibližně { $bits } bitů: slabé. Bezpečnější jsou čtyři nebo více náhodných slov.
}
strength-good = { $bits ->
    [one] Přibližně { $bits } bit: dobré.
    [few] Přibližně { $bits } bity: dobré.
    [many] Přibližně { $bits } bitu: dobré.
   *[other] Přibližně { $bits } bitů: dobré.
}
strength-strong = { $bits ->
    [one] Přibližně { $bits } bit: silné.
    [few] Přibližně { $bits } bity: silné.
    [many] Přibližně { $bits } bitu: silné.
   *[other] Přibližně { $bits } bitů: silné.
}

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Kontrola funkce Windows Projected File System
folders-turning-on-projfs = Zapínání funkce Windows Projected File System
folders-extracting-into = Extrahování archivu { $name } do složky
folders-opening-as = Otevírání archivu { $name } jako složky
folders-opening = Otevírání složky { $name }
folders-closing = Zavírání složky { $name }
folders-pick-title = Otevřít jako složku
folders-left-out-links = { $count ->
    [one] { $count } odkaz
    [few] { $count } odkazy
    [many] { $count } odkazu
   *[other] { $count } odkazů
}
folders-left-out-names = { $count ->
    [one] { $count } název, který Windows nedokáže uložit
    [few] { $count } názvy, které Windows nedokáže uložit
    [many] { $count } názvu, které Windows nedokáže uložit
   *[other] { $count } názvů, které Windows nedokáže uložit
}
folders-left-out-unsafe = { $count ->
    [one] { $count } nebezpečná cesta
    [few] { $count } nebezpečné cesty
    [many] { $count } nebezpečné cesty
   *[other] { $count } nebezpečných cest
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Nezobrazeno: { $list }
    [few] Nezobrazeno: { $list }
    [many] Nezobrazeno: { $list }
   *[other] Nezobrazeno: { $list }
}
folders-open-already = Už byl otevřený, ve složce { $path }
folders-opened-copy = Kopie extrahovaná do složky { $path }; „Zavřít“ ji odebere
folders-opened-in = Ve složce { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Archiv { $name } je otevřený jako kopie
folders-open-as-folder = Archiv { $name } je otevřený jako složka
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] přidaný soubor
        [changed] změněný soubor
       *[both] přidaný nebo změněný soubor
    }
    [few] { $whose ->
        [added] { $count } přidané soubory
        [changed] { $count } změněné soubory
       *[both] { $count } přidané nebo změněné soubory
    }
    [many] { $whose ->
        [added] { $count } přidaného souboru
        [changed] { $count } změněného souboru
       *[both] { $count } přidaného nebo změněného souboru
    }
   *[other] { $whose ->
        [added] { $count } přidaných souborů
        [changed] { $count } změněných souborů
       *[both] { $count } přidaných nebo změněných souborů
    }
}
# { $subject } is the phrase above.
folders-added-put = Vloženo do archivu { $archive }: { $subject }
folders-added-moved = Přesunuto do složky { $folder }: { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Přesunuto do složky { $folder } místo do archivu { $archive }: { $subject }. Důvod: { $why }
folders-added-deleted = Odstraněno: { $subject }
folders-closed = Zavřeno: { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Zavřeno: { $name }. { $line }
folders-closed-unchanged = Zavřeno: { $name }, ale archiv se nezměnil
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Tato složka obsahuje { $count } přidaný soubor. Zavřením se složka odebere.
        [changed] Tato složka obsahuje { $count } změněný soubor. Zavřením se složka odebere.
       *[both] Tato složka obsahuje { $count } přidaný nebo změněný soubor. Zavřením se složka odebere.
    }
    [few] { $whose ->
        [added] Tato složka obsahuje { $count } přidané soubory. Zavřením se složka odebere.
        [changed] Tato složka obsahuje { $count } změněné soubory. Zavřením se složka odebere.
       *[both] Tato složka obsahuje { $count } přidané nebo změněné soubory. Zavřením se složka odebere.
    }
    [many] { $whose ->
        [added] Tato složka obsahuje { $count } přidaného souboru. Zavřením se složka odebere.
        [changed] Tato složka obsahuje { $count } změněného souboru. Zavřením se složka odebere.
       *[both] Tato složka obsahuje { $count } přidaného nebo změněného souboru. Zavřením se složka odebere.
    }
   *[other] { $whose ->
        [added] Tato složka obsahuje { $count } přidaných souborů. Zavřením se složka odebere.
        [changed] Tato složka obsahuje { $count } změněných souborů. Zavřením se složka odebere.
       *[both] Tato složka obsahuje { $count } přidaných nebo změněných souborů. Zavřením se složka odebere.
    }
}
folders-item-changed = { $name } (změněno)
folders-item-gone = { $name } (chybí)
folders-close-title = Zavřít složku
folders-none-open = Žádný archiv není otevřený jako složka.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Složka { $name } zůstala otevřená při posledním ukončení aplikace BeeZip nebo Windows a teď je zavřená. Přidané nebo změněné soubory najdete tady: { $where }.
folders-cleaned-several = Složky, které zůstaly otevřené při posledním ukončení aplikace BeeZip nebo Windows, jsou teď zavřené (počet: { $count }). Přidané nebo změněné soubory najdete tady: { $where }.
folders-cleaned-one = Jedna složka zůstala otevřená při posledním ukončení aplikace BeeZip nebo Windows a teď je zavřená. Přidané nebo změněné soubory najdete tady: { $where }.
folders-kept-title = Přidané nebo změněné soubory byly ponechány

job-extracting = Extrahování archivu { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extrahování položky { $what } z archivu { $name }
job-extracting-items-from = { $count ->
    [one] Extrahování { $count } položky z archivu { $name }
    [few] Extrahování { $count } položek z archivu { $name }
    [many] Extrahování { $count } položky z archivu { $name }
   *[other] Extrahování { $count } položek z archivu { $name }
}
job-measuring = Měření archivu { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Přetahování ven
drag-changed-since-signed = Archiv se po podepsání změnil, takže jeho soubory nejde přetáhnout ven: pokud je přesto chcete, extrahujte je odtud.
drag-too-big = Jde o { $size }, víc než { $cap }, které zvládne přetažení: Průzkumník souborů by přestal reagovat, dokud by se vše neextrahovalo. Extrahujte to raději odtud.

## Unlocking an encrypted archive.

unlock-kept = BeeZip ponechá tento archiv odemčený, dokud nezavřete jeho kartu, a nikdy neukládá, co zadáte.

job-opening = Otevírání „{ $name }“
# { $what } is a file in the archive { $name }.
job-updating-in = Aktualizace položky { $what } v archivu { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Podpisový klíč BeeZip (ML-DSA-65 a Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algoritmus, který BeeZip nezná
# Whom a signature is from, inside the lines below.
signer-you = { $name } (vy)
signer-expired = { $name } (certifikát s vypršenou platností)
signer-revoked = { $name } (odvolaný certifikát)
signer-unknown = neznámý podepisující
signer-own-key = { $name } (váš podpisový klíč)
signer-certificate = { $subject } (certifikát)
signatures-changed = Změněno po podepsání
signatures-unchecked = { $count ->
    [one] Podepsáno, ale podpis nejde ověřit
    [few] Podepsáno, ale podpisy nejde ověřit
    [many] Podepsáno, ale podpisy nejde ověřit
   *[other] Podepsáno, ale podpisy nejde ověřit
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Podepsáno: { $signers }
signatures-signed-by-unchecked = Podepsáno: { $signers }; další podpisy, které nejde ověřit: { $count }
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Odebere se také jeho podpis. BeeZip pak nabídne, že ho znovu podepíše vaším klíčem { $keys }.
    [few] Odeberou se také jeho { $count } podpisy. BeeZip pak nabídne, že ho znovu podepíše vaším klíčem { $keys }.
    [many] Odebere se také jeho { $count } podpisu. BeeZip pak nabídne, že ho znovu podepíše vaším klíčem { $keys }.
   *[other] Odebere se také jeho { $count } podpisů. BeeZip pak nabídne, že ho znovu podepíše vaším klíčem { $keys }.
}
signatures-dropped = { $count ->
    [one] Odebere se také jeho podpis: znovu ho může podepsat jen jeho podepisující.
    [few] Odeberou se také jeho { $count } podpisy: znovu ho mohou podepsat jen jeho podepisující.
    [many] Odebere se také jeho { $count } podpisu: znovu ho mohou podepsat jen jeho podepisující.
   *[other] Odebere se také jeho { $count } podpisů: znovu ho mohou podepsat jen jeho podepisující.
}

keys-reading = Čtení vašich klíčů
certificates-reading = Čtení vašich certifikátů
certificate-expired-warning = platnost jeho certifikátu vypršela, což otevření archivu nebrání
certificate-untrusted-warning = systém jeho certifikátu nedůvěřuje, což otevření archivu nebrání

## Changing an archive.

edit-earlier-version = Starší verze je jen pro čtení.
edit-reading = Čtení archivu…
delete-question-one = Odstranit položku { $name } z archivu { $archive }?
delete-question = { $count ->
    [one] Odstranit { $count } položku z archivu { $archive }?
    [few] Odstranit { $count } položky z archivu { $archive }?
    [many] Odstranit { $count } položky z archivu { $archive }?
   *[other] Odstranit { $count } položek z archivu { $archive }?
}
rename-empty = Název nemůže být prázdný.
rename-separator = Název nemůže obsahovat / ani \.
rename-dots = Název nemůže být { $name }.

## The Open dialog's file types.

filter-archives = Archivy
filter-all-files = Všechny soubory

## The main window.

app-not-archive = { $name } není archiv
app-not-archive-pack = BeeZip ho může zabalit do nového archivu: přetáhněte ho do okna.
app-open-title = Otevřít archiv
app-opening = Otevírání
app-update-title = Aktualizovat ze složky
app-recovery-data-title = Přidat data pro obnovení
app-recovery-data-not-now = Do archivu { $name } teď nejde přidat data pro obnovení.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Data pro obnovení má jen archiv .bhive; { $name } je ve formátu { $format }.
app-still-reading = Archiv { $name } se ještě načítá.
app-protection-title = Kdo ho může otevřít
app-protection-earlier = { $name } je starší verze: kdo může archiv otevřít, změníte na jeho vlastní kartě.
app-protection-not-encrypted = { $name } není zašifrovaný archiv .bhive: nemá žádné způsoby otevření, které by šlo změnit.
app-sign-title = Podepsat
app-sign-not-now = Archiv { $name } teď nejde podepsat.
app-sign-only-bhive = Podepsat jde jen archiv .bhive; { $name } je ve formátu { $format }.
app-drop-cant-edit = Archiv { $name } nejde upravit: pusťte soubory a zabalí se do nového archivu
app-drop-add = Pusťte a soubory se přidají do archivu { $name }
app-drop-open = Pusťte archiv a otevře se, nebo soubory a zabalí se

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Otevřít archiv…
palette-open-as-folder = Otevřít archiv jako složku…
palette-new = Nový archiv…
palette-extract = Extrahovat archiv { $name }…
palette-test = Otestovat archiv { $name }
palette-open-folder = Otevřít archiv { $name } jako složku
palette-add-files = Přidat soubory do archivu { $name }…
palette-add-folder = Přidat složku do archivu { $name }…
palette-update = Aktualizovat archiv { $name } ze složky…
palette-rename = Přejmenovat v archivu { $name }
palette-delete = Odstranit vybrané z archivu { $name }
palette-convert = Převést archiv { $name }…
palette-info = Informace o archivu { $name }
palette-encoding = Kódování názvů pro archiv { $name }…
palette-protection = Kdo může otevřít archiv { $name }…
palette-sign = Podepsat archiv { $name }…
palette-recovery-data = Přidat data pro obnovení do archivu { $name }…
palette-repair = Opravit archiv { $name }…
palette-close = Zavřít archiv { $name }
palette-bench = Test výkonu kodeků…
palette-settings = Nastavení…
palette-about = O aplikaci BeeZip

job-testing = Testování archivu { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Přidat soubory do archivu { $name }
browser-pick-folder-title = Přidat složku do archivu { $name }
browser-test-damaged = Archiv { $name } je poškozený
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Všechny položky jdou stále přečíst.
browser-test-ok = Archiv { $name } je v pořádku
browser-test-checked = { $count ->
    [one] { $count } položka, zkontrolováno { $size }.
    [few] { $count } položky, zkontrolováno { $size }.
    [many] { $count } položky, zkontrolováno { $size }.
   *[other] { $count } položek, zkontrolováno { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Cesta
browser-up = O složku výš
browser-up-title = O složku výš (Backspace)
browser-listing-cancelled = Výpis byl zrušen.
browser-couldnt-open = Archiv { $name } nejde otevřít
browser-list-again = Vypsat znovu
browser-open-left = Otevřít, co zbylo
browser-open-left-hint = Konec tohoto archivu chybí. BeeZip přesto dokáže vypsat a extrahovat soubory z toho, co je k dispozici.
browser-opening = Otevírání archivu { $name }…
browser-extract-title = Extrahovat (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extrahovat { $count } položku
    [few] Extrahovat { $count } položky
    [many] Extrahovat { $count } položky
   *[other] Extrahovat { $count } položek
}
browser-extract-all = Extrahovat vše
browser-test-title = Otestovat integritu archivu
browser-test = Otestovat
browser-open-folder = Otevřít jako složku
browser-open-folder-title = Otevřít jako složku: Průzkumník souborů zobrazí soubory archivu a otevřít je může jakýkoli program
browser-info = Informace o archivu
browser-add-files = Přidat soubory…
browser-add-folder = Přidat složku…
browser-update = Aktualizovat ze složky…
browser-rename = Přejmenovat
browser-rename-title = Přejmenovat (F2)
browser-delete = Odstranit
browser-delete-title = Odstranit (Del)
browser-convert = Převést…
browser-convert-title = Převést do jiného formátu…
browser-sign = Podepsat…
browser-sign-title = Podepsat nebo odebrat podpisy…
browser-resize-tree = Změnit velikost stromu složek
browser-resize-preview = Změnit velikost náhledu
browser-items = { $count ->
    [one] { $count } položka
    [few] { $count } položky
    [many] { $count } položky
   *[other] { $count } položek
}
browser-selected = Vybráno: { $count }
browser-version-of = Verze { $version } z { $versions }, jen pro čtení
browser-version = Verze { $version }, jen pro čtení
browser-cut-short = Poslední úprava byla přerušena
browser-missing-volumes = Nejsou k dispozici všechny svazky
browser-short-volumes = Ne všechny svazky jsou celé
browser-incomplete = Neúplný archiv: zobrazuje se, co zbylo
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nejde upravit: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } komprimováno na { $packed }{ $encrypted ->
    [yes] , zašifrovaný
   *[no] { "" }
}{ $solid ->
    [yes] , souvislý
   *[no] { "" }
}

job-listing = Výpis archivu { $name }
job-compacting = Zhutňování archivu { $name }
job-repairing = Oprava archivu { $name }
job-reading-versions = Čtení verzí archivu { $name }

## An archive's info.

info-reading = Čtení…
info-format = Formát
info-version = Verze
# After the version: "3 of 5, read-only".
info-read-only = , jen pro čtení
info-levels = Úrovně
info-entries = Položky
info-entries-value = { $entries }: { $files ->
    [one] { $files } soubor
    [few] { $files } soubory
    [many] { $files } souboru
   *[other] { $files } souborů
}, { $dirs ->
    [one] { $dirs } složka
    [few] { $dirs } složky
    [many] { $dirs } složky
   *[other] { $dirs } složek
}, { $links ->
    [one] { $links } odkaz
    [few] { $links } odkazy
    [many] { $links } odkazu
   *[other] { $links } odkazů
}
info-size = Velikost
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } komprimováno na { $packed } ({ $ratio })
info-methods = Metody
info-encryption = Šifrování
# { $names } is yes when the names are encrypted too.
info-encryption-none = Žádné
info-encryption-some = Některé položky{ $names ->
    [yes] , včetně názvů
   *[no] { "" }
}
info-encryption-all = Všechny položky{ $names ->
    [yes] , včetně názvů
   *[no] { "" }
}
info-solid = Souvislý
info-solid-blocks = { $solid ->
    [yes] Ano
   *[no] Ne
} ({ $count ->
    [one] { $count } blok
    [few] { $count } bloky
    [many] { $count } bloku
   *[other] { $count } bloků
})
info-yes = Ano
info-no = Ne
info-sfx = Samorozbalovací
info-volumes = Svazky
info-missing-volumes = Chybějící svazky
info-missing-volumes-hint = Soubory, jejichž bajty jsou alespoň zčásti v nich, nelze extrahovat. Ostatní ano.
info-short-volumes = Zkrácené svazky
info-short-volumes-hint = Soubory, jejichž bajty jsou alespoň zčásti za koncem těchto svazků, nelze extrahovat. Ostatní ano.
info-locked = Uzamčeno
info-locked-value = Ano, proti změnám
info-recovery-record = Záznam pro obnovení
info-comment = Komentář
info-note = Poznámka

## A .bhive's versions, in its info.

versions-of = { $version } z { $versions }
versions-repair-question = Opravit archiv { $name }?
versions-repair-body = Jeho úprava byla přerušena. BeeZip ho vrátí na verzi { $version }, poslední úplnou, do stavu před touto úpravou. Co úprava zapsala, se ztratí.
versions-repair-body-size = Jeho úprava byla přerušena. BeeZip ho vrátí na verzi { $version }, poslední úplnou, do stavu před touto úpravou. Co úprava zapsala ({ $size }), se ztratí.
versions-repair = Opravit
versions-repair-button = Opravit…
versions-cut-short = Úprava archivu { $name } byla přerušena.
versions-cut-short-shown = BeeZip zobrazuje verzi { $version }, poslední úplnou. Data ({ $size }), která po ní úprava zanechala, jde odříznout.
versions-cut-short-shown-earlier = BeeZip zobrazuje verzi { $version }, poslední úplnou. Data ({ $size }), která po ní úprava zanechala, jde odříznout. Archiv opravíte na jeho vlastní kartě.
versions-title = Verze
versions-description = Každá úprava se do souboru přidá a ponechá předchozí verzi, kterou jde otevřít jen pro čtení, dokud se archiv nezhutní.
versions-written = Zapsáno
versions-signed = Podepsáno
versions-open = Otevřít
versions-current = (aktuální)
versions-not-recorded = Nezaznamenáno
versions-shown-here = Zobrazeno zde
versions-open-current = Otevřít aktuální verzi
versions-open-version = Otevřít verzi { $version }
versions-open-version-title = Otevřít verzi { $version } jen pro čtení na kartě
versions-earlier-use = Starší verze zabírají
versions-compact = Zhutnit…
compact-title = Zhutnit archiv { $name }?
compact-description = BeeZip ho zapíše znovu bez toho, co používají jen jeho starší verze. Verze, které neponechá, pak nepůjde otevřít.
compact-description-size = BeeZip ho zapíše znovu bez toho, co používají jen jeho starší verze ({ $size }, pokud žádnou neponechá). Verze, které neponechá, pak nepůjde otevřít.
compact = Zhutnit
compact-keep = Starší verze, které se ponechají
compact-keep-none = Zůstane jen aktuální verze.
compact-keep-some = { $count ->
    [one] Zůstane aktuální verze a jedna verze před ní.
    [few] Zůstane aktuální verze a { $count } verze před ní.
    [many] Zůstane aktuální verze a { $count } verze před ní.
   *[other] Zůstane aktuální verze a { $count } verzí před ní.
}
compact-recovery-own = Ponechat vlastní: { $amount }
compact-recovery-none = Žádná, jako teď
compact-recovery-off = Vypnuto: vynechat
compact-recovery-off-hint = Zhutněný archiv je mít nebude.
compact-recovery-own-hint = Jeden blok pro celý zhutněný archiv ve stejném množství jako dosud.

## The tab strip.

tabs-label = Otevřené archivy
tabs-open = Otevřít
tabs-open-title = Otevřít archiv (Ctrl+O)
tabs-new = Nový archiv
tabs-new-title = Nový archiv (Ctrl+N)
tabs-commands = Příkazy
tabs-commands-title = Všechny příkazy (Ctrl+K)

## The entry list's columns.

column-name = Název
column-size = Velikost
column-packed = Komprimováno
column-modified = Datum změny
column-method = Metoda
column-crc = CRC
column-encrypted = Zašifrováno
column-name-sort = Seřadit podle názvu
column-size-sort = Seřadit podle velikosti
column-packed-sort = Seřadit podle komprimované velikosti
column-modified-sort = Seřadit podle data změny
column-method-sort = Seřadit podle metody
column-crc-sort = Seřadit podle CRC
column-encrypted-sort = Seřadit podle zašifrování
# { $share } is a percentage: "36%".
entries-packed-share = { $share } původní velikosti
entries-loading = Načítání

## The folder tree.

tree-label = Složky
tree-open = Rozbalit složku { $name }
tree-close = Sbalit složku { $name }
tree-failed = Tuto složku nejde vypsat.

job-planning = Plánování pro archiv { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Podle nastavení: { $value }

## The extract dialog.

extract-title = Extrahovat archiv { $name }
extract = Extrahovat
extract-to-title = Extrahovat do
extract-show-plan = Zobrazit plán
extract-changed-since-signed = Archiv { $name } se po podepsání změnil: co extrahujete, nemusí být to, co vytvořil podepisující.
extract-anyway = Přesto extrahovat
extract-destination = Cíl
extract-smart = Do složky pojmenované podle archivu, pokud obsahuje víc než jednu položku
extract-all-entries = Všechny položky
extract-selected-none = Vybrané položky (nic není vybráno)
extract-selected = Vybrané položky ({ $count })
extract-existing = Existující soubory
extract-overwrite-ask = Pokaždé se zeptat
extract-overwrite-always = Nahradit
extract-overwrite-newer = Nahradit, pokud je kopie v archivu novější
extract-overwrite-rename = Ponechat oba (nový přejmenovat)
extract-overwrite-never = Přeskočit
extract-password-hint = Jen pro zašifrované položky.
extract-strip = Odebrat složky
extract-strip-hint = Odebrat tolik úvodních složek z každé cesty.
extract-links = Vytvářet symbolické odkazy, které zůstávají uvnitř cíle
extract-plan-empty = Nic by se neextrahovalo.
extract-plan = { $count ->
    [one] Zapsala by se { $count } položka:
    [few] Zapsaly by se { $count } položky:
    [many] Zapsalo by se { $count } položky:
   *[other] Zapsalo by se { $count } položek:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (přeskočeno: { $why })

job-converting = Převod archivu { $name } na { $output }
job-creating = Vytváření archivu { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Žádná
level-name-fast = Rychlá
level-name-balanced = Vyvážená
level-name-high = Vysoká
level-name-max = Maximální
level-note-none = Bez komprese
level-note-fast = zstd 3: nejrychlejší
level-note-balanced = zstd 6: rychlá a úsporná
level-note-high = LZMA2: menší, mnohem pomalejší
level-note-max = LZMA2: nejmenší, nejpomalejší
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } je nejrychlejší, { $max } nejmenší
# { $value } is a level, or a level's name.
create-default = Výchozí: { $value }.
create-default-configured = Výchozí: { $value }, podle nastavení.
create-recovery-hint = Umožní příkazu Opravit obnovit poškozené části archivu bajt po bajtu.
create-recovery-hint-off = Umožní příkazu Opravit obnovit poškozené části archivu bajt po bajtu. Výchozí: vypnuto.
create-recovery-hint-configured = Umožní příkazu Opravit obnovit poškozené části archivu bajt po bajtu. Výchozí: { $amount }, podle nastavení.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (verze { $version })
convert-keep-ways = Zachovat, kdo ho může otevřít
convert-keep-ways-count = { $count ->
    [one] Zachovat, kdo ho může otevřít: jeho { $count } způsob otevření
    [few] Zachovat, kdo ho může otevřít: jeho { $count } způsoby otevření
    [many] Zachovat, kdo ho může otevřít: jeho { $count } způsobu otevření
   *[other] Zachovat, kdo ho může otevřít: jeho { $count } způsobů otevření
}
create-no-inputs = Přidejte soubory nebo složky k zabalení.
create-no-output = Zvolte, kam ho uložit.
convert-drops-encryption-password = Archiv { $name } je zašifrovaný: zadejte pro nový archiv heslo, nebo jeho položky zapište bez hesla.
convert-drops-encryption-way = Archiv { $name } je zašifrovaný: dejte novému archivu způsob otevření, nebo jeho položky zapište bez něj.
convert-drops-encryption-format = Archiv { $name } je zašifrovaný a formát { $format } zašifrovaný být nemůže: zapište jeho položky bez hesla, nebo zvolte jiný formát.
create-weaker-zip = Šifrování formátu zip ponechává názvy, velikosti a data změny čitelné a jeho hesla jde rychle hádat. Archiv .bhive skryje vše a každý pokus o uhodnutí zpomalí.
create-weaker-7z = Šifrování formátu 7z nepozná změněné bajty a jeho hesla jde hádat rychleji. Archiv .bhive skryje vše a každý pokus o uhodnutí zpomalí.
create-use-bhive = Použít .bhive
inputs-add-files-title = Přidat soubory
inputs-add-folders-title = Přidat složky
inputs-label = Soubory a složky
inputs-list = Vstupy
inputs-empty = Přidejte soubory nebo složky, nebo je sem přetáhněte.
inputs-remove = Odebrat { $name }
convert-title = Převést archiv { $name }
convert = Převést
create = Vytvořit
create-instead = Soubory se místo toho vloží do nového archivu.
convert-source = Zdroj
create-save-as = Uložit jako
create-level = Úroveň
create-solid = Komprimovat soubory dohromady: menší, ale čtení jednoho souboru je pomalejší
create-threads-hint = Prázdné použije nastavení z konfigurace; 0 znamená jedno na jádro.
create-password-hint = Pokud nechcete šifrovat, nechte prázdné.
create-zipcrypto = ZipCrypto (slabé, pro staré nástroje)
create-encrypt-names = Zašifrovat i názvy souborů
convert-who-can-open = Kdo ho může otevřít
convert-keeps-ways-hint = Nový archiv půjde otevřít stejně jako { $name }. Později to změníte v dialogu „Kdo ho může otevřít“.
convert-new-ways = Nové způsoby otevření, zvolené níže
convert-decrypt = Zapsat zašifrované položky archivu { $name } bez hesla
convert-or-password = Nebo novému archivu výše zadejte heslo.
convert-or-way = Nebo novému archivu výše dejte způsob otevření.
convert-cant-encrypt = Formát { $format } nejde zašifrovat.
create-volumes = Rozdělit na svazky
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Velikost, například 100m, 4g nebo 700MB. Prázdné pro jeden soubor.
create-volumes-none = Žádné
create-exclude = Vynechat
create-exclude-hint = Jeden vzor na řádek, například *.tmp nebo node_modules.

job-adding-to = Přidávání do archivu { $name }
job-checking = Kontrola archivu { $name }
job-updating = Aktualizace „{ $name }“

## Adding files to an archive.

edit-overwrite-ask = Pokaždé se zeptat
edit-overwrite-always = Nahradit položku v archivu
edit-overwrite-newer = Nahradit ji, pokud je soubor novější
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Ponechat obě a přidat novou jako „název (1)“
edit-overwrite-never = Přeskočit soubor
add-no-inputs = Přidejte soubory nebo složky, které do něj chcete vložit.
add-password-names = Zadejte heslo archivu: jeho názvy jsou zašifrované.
add-password-new = Zadejte heslo pro nové soubory, nebo je nešifrujte.
add-names-encrypted-hint = Názvy v archivu jsou zašifrované, takže nové soubory dostanou jeho heslo.
add-unencrypted-hint = Nové soubory se přidají nezašifrované vedle zašifrovaných.
add-encrypt = Zašifrovat nové soubory
add-title = Přidat do archivu { $name }
add = Přidat
add-into = Do složky
add-into-hint = Složka uvnitř archivu; prázdné pro nejvyšší úroveň. Pokud neexistuje, vytvoří se.
add-into-top = Nejvyšší úroveň archivu
add-already-there = Už existuje
add-already-there-hint = Když archiv obsahuje položku se stejnou cestou jako soubor.
add-method-hint = Pro nové soubory.
add-level-whole = Celý archiv se znovu zkomprimuje na této úrovni.
add-level-own = Vlastní úroveň archivu, { $level }.
add-protection = Ochrana
add-protection-hint = Nové soubory se zašifrují jako ostatní a otevřou je stejné způsoby otevření. Pokud chcete změnit, kdo může archiv otevřít, použijte „Kdo ho může otevřít“.
add-drops-signatures = { $count ->
    [one] Přidání změní obsah archivu, takže se jeho podpis odebere. Znovu ho podepište tady.
    [few] Přidání změní obsah archivu, takže se jeho { $count } podpisy odeberou. Znovu ho podepište tady.
    [many] Přidání změní obsah archivu, takže se jeho { $count } podpisu odebere. Znovu ho podepište tady.
   *[other] Přidání změní obsah archivu, takže se jeho { $count } podpisů odebere. Znovu ho podepište tady.
}
add-sign-hint = Podepsat archiv, až v něm budou soubory.

## Updating an archive from a folder.

update-title = Aktualizovat archiv { $name } ze složky
update-no-folder = Zvolte složku, ze které ho chcete aktualizovat.
update-nothing = Není co aktualizovat: archiv odpovídá složce.
update-new = Nové
update-changed = Změněné
update-unchanged = Nezměněné
update-gone = Chybí
update-description = Nové soubory se přidají a změněné se nahradí. Zbytku archivu se nic nestane.
update = Aktualizovat
update-folder = Složka
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Soubory složky jsou v archivu v cestě { $path }/, jak je ukládá příkaz Přidat složku.
update-folder-placeholder = Složka na disku
update-into-hint = Složka uvnitř archivu, do které byla přidána; prázdné pro nejvyšší úroveň.
update-changes = Změny
update-remove = Odebrat soubory, které chybí
update-content = Porovnat obsah (pomalejší)
update-content-hint = Soubor, jehož bajty se liší, je změněný.
update-time-hint = Soubor, jehož velikost nebo čas změny se liší, je změněný.
update-protection-hint = Nové soubory se zašifrují jako ostatní a otevřou je stejné způsoby otevření.
update-drops-signatures = { $count ->
    [one] Aktualizace změní obsah archivu, takže se jeho podpis odebere. Znovu ho podepište tady.
    [few] Aktualizace změní obsah archivu, takže se jeho { $count } podpisy odeberou. Znovu ho podepište tady.
    [many] Aktualizace změní obsah archivu, takže se jeho { $count } podpisu odebere. Znovu ho podepište tady.
   *[other] Aktualizace změní obsah archivu, takže se jeho { $count } podpisů odebere. Znovu ho podepište tady.
}
update-sign-hint = Podepsat archiv po aktualizaci.
update-plan = Co by se změnilo
update-checking = Kontrola archivu { $name }…
update-more = { $count ->
    [one] { $count } další změna
    [few] { $count } další změny
    [many] { $count } další změny
   *[other] { $count } dalších změn
}

job-deleting-from = Odstraňování z archivu { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Přejmenování položky { $what } v archivu { $name }

sign-again-deleting = Odstraněním se odebraly podpisy archivu. Podepsat ho znovu?
sign-again-renaming = Přejmenováním se odebraly podpisy archivu. Podepsat ho znovu?
delete-cant-undo = Tuto akci nejde vrátit zpět.
rename-question = Přejmenovat { $from } na { $to }?
rename-new-name = Nový název pro { $name }

## A file opened from an archive and changed in its app.

changed-title = Soubor { $name } byl změněn
changed-question = Aktualizovat ho v archivu { $name }?

## A program opened from an archive.

run-title = Spustit { $name } z archivu { $archive }?
run-description = Programy z archivů mohou poškodit počítač. Windows ho nejdřív zkontroluje, stejně jako stažený soubor.
run = Spustit

folders-list = Otevřené složky
folders-heading = Otevřené jako složky
folders-copy-of = Kopie archivu { $archive }
folders-open-name = Otevřít { $name }
folders-open-in-explorer = Otevřít { $path } v Průzkumníku souborů
folders-open = Otevřít
folders-close-name = Zavřít { $name }
folders-close-hint = Zavřít: složka zmizí
folders-closing-busy = Zavírání…
folders-offer-title = Otevřít archiv { $name } jako složku
folders-offer-description = Windows umí zobrazovat archivy jako složky pomocí funkce Projected File System, což je volitelná funkce. Zapnout ji? (Windows požádá o oprávnění.)
folders-extract-instead = Raději extrahovat
folders-turn-on = Zapnout
folders-offer-note = „Raději extrahovat“ vloží do složky kopii archivu: zabere místo na disku a „Zavřít“ ji odebere.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows se musí nejdřív restartovat
folders-no-projfs-restart = Funkce Projected File System je zapnutá a archivy jako složky zobrazí po restartování Windows. BeeZip může místo toho extrahovat kopii archivu { $name } do složky.
folders-no-projfs-declined-title = Funkce Projected File System nebyla zapnuta
folders-no-projfs-declined = Systém Windows nedostal oprávnění ji zapnout. BeeZip může místo toho extrahovat kopii archivu { $name } do složky.
folders-no-projfs-unsupported-title = Tato verze Windows neumí zobrazit archivy jako složky
folders-no-projfs-unsupported = Funkce Projected File System tu není k dispozici. BeeZip může místo toho extrahovat kopii archivu { $name } do složky.
folders-no-projfs-failed-title = Funkci Projected File System nejde použít
folders-no-projfs-failed = BeeZip může místo toho extrahovat kopii archivu { $name } do složky.
folders-copy-note = Kopie zabere místo na disku a „Zavřít“ ji odebere.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = archivu
folders-move-title = Přesunout soubory z „{ $name }“ do
folders-close-question = Zavřít { $name }?
folders-keep = Ponechat
folders-put = Vložit do archivu
folders-move = Přesunout…
folders-your-files = Vaše soubory
folders-more = { $count ->
    [one] a { $count } další
    [few] a { $count } další
    [many] a { $count } dalšího
   *[other] a { $count } dalších
}
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] „Ponechat“ ho vloží do složky „{ $folder }“ vedle této složky. „Přesunout…“ ho vloží do složky, kterou zvolíte.
    [few] „Ponechat“ je vloží do složky „{ $folder }“ vedle této složky. „Přesunout…“ je vloží do složky, kterou zvolíte.
    [many] „Ponechat“ je vloží do složky „{ $folder }“ vedle této složky. „Přesunout…“ je vloží do složky, kterou zvolíte.
   *[other] „Ponechat“ je vloží do složky „{ $folder }“ vedle této složky. „Přesunout…“ je vloží do složky, kterou zvolíte.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] „Vložit do archivu“ ho vloží do { $archive } a odebere z něj, co ze složky zmizelo.
        [few] „Vložit do archivu“ je vloží do { $archive } a odebere z něj, co ze složky zmizelo.
        [many] „Vložit do archivu“ je vloží do { $archive } a odebere z něj, co ze složky zmizelo.
       *[other] „Vložit do archivu“ je vloží do { $archive } a odebere z něj, co ze složky zmizelo.
    }
   *[no] { $count ->
        [one] „Vložit do archivu“ ho vloží do { $archive }.
        [few] „Vložit do archivu“ je vloží do { $archive }.
        [many] „Vložit do archivu“ je vloží do { $archive }.
       *[other] „Vložit do archivu“ je vloží do { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Pokud nechcete heslo, nechte prázdné.
password-hide = Skrýt heslo
password-show = Zobrazit heslo
password-suggest = Navrhnout
password-suggest-hint = Šest náhodných slov: přibližně 77 bitů
password-cost = Náročnost hádání
password-cost-standard = Standardní: otevření trvá asi 0,3 s a potřebuje 1 GB paměti
password-cost-strong = Vysoká: otevření trvá asi 1 s a potřebuje 2 GB paměti
filter-certificates = Certifikáty
filter-certificates-with-keys = Certifikáty s klíči
recipients-pick-title = Zašifrovat pro certifikáty
recipients-label = Lidé a klíče
recipients-hint = Zašifrujte pro veřejný klíč nebo certifikát jiné osoby: otevře ho svým soukromým klíčem.
recipients-chips = Zašifrováno pro
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… nebo age1pq1…, nebo jméno kontaktu
recipients-input = Veřejný klíč nebo kontakt
recipients-add-contact = Přidat kontakt
recipients-add-contact-option = Přidat kontakt…
recipients-add-certificate = Přidat certifikát
recipients-add-certificate-option = Přidat certifikát…
certificate-file = Soubor certifikátu…
protection-recovery-key = Vytvořit obnovovací klíč: 48 číslic, které ho otevřou, když vše ostatní selže, zobrazí se jen jednou
protection-this-pc = Povolit tomuto počítači ho otevřít klíčem v jeho čipu TPM, který ho nikdy neopustí
protection-pin = PIN pro Tento počítač
protection-pin-placeholder = PIN (volitelný)
protection-pin-hint = TPM chrání PIN proti hádání. Bez něj ho může otevřít kdokoli, kdo je k tomuto počítači přihlášený pod vaším účtem.
protection-security-key = Povolit otevření klíčem zabezpečení: Windows požádá o dotyk
protection-windows-hello = Povolit otevření přes Windows Hello: obličejem, otiskem prstu nebo kódem PIN, jen na tomto počítači
sign-with-pick-title = Podepsat souborem certifikátu
sign-with = Podepsat pomocí
sign-with-hint = Podpis ukazuje, kdo archiv vytvořil a že se v něm od té doby nic nezměnilo.
sign-with-chips = Podepsáno pomocí
sign-with-none = Žádné podpisové klíče: vytvořte si klíč v Nastavení
sign-with-dont = Nepodepisovat
sign-with-add = Přidat podepisujícího…

job-reading-who-can-open = Zjišťování, kdo může otevřít archiv { $name }
job-removing-way = Odebírání způsobu otevření archivu { $name }
job-adding-ways = Přidávání způsobů otevření archivu { $name }
job-new-key = Vytváření nového klíče pro archiv { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Vytvořit nový klíč
new-key-description = Každý soubor se znovu zapečetí novým klíčem a každý způsob otevření se vytvoří znovu, takže kdo si ponechal starý klíč, novější verze neotevře.
new-key-recipients = Znovu vytvořit způsoby otevření pro tyto lidi? Archiv uvádí, kdo to je, ale kdokoli, kdo měl jeho klíč, to mohl změnit: zkontrolujte každý klíč nebo certifikát.
new-key-recipients-list = Příjemci
new-key-recipient-own = { $way }, váš klíč { $name }
new-key-recipient-contact = { $way }, váš kontakt { $name }
new-key-certificate = Tady je znám jen předmět certifikátu, jak ho uvádí archiv: než tento způsob otevření znovu vytvoříte, ověřte si ho u vlastníka certifikátu.
new-key-password-hint = { $count ->
    [one] Zadejte jeho heslo znovu, nebo nové: staré nejde zpětně přečíst. Pokud chcete heslo odebrat, nechte prázdné.
    [few] Zadejte jeho heslo znovu, nebo nové: staré nejde zpětně přečíst. Má { $count } hesla; nový klíč bude mít jedno. Pokud chcete heslo odebrat, nechte prázdné.
    [many] Zadejte jeho heslo znovu, nebo nové: staré nejde zpětně přečíst. Má { $count } hesla; nový klíč bude mít jedno. Pokud chcete heslo odebrat, nechte prázdné.
   *[other] Zadejte jeho heslo znovu, nebo nové: staré nejde zpětně přečíst. Má { $count } hesel; nový klíč bude mít jedno. Pokud chcete heslo odebrat, nechte prázdné.
}
new-key-recovery-key = Obnovovací klíč se nahradí novým, který se zobrazí jen jednou: starý přestane fungovat.
new-key-security-key = Každý klíč zabezpečení vyžaduje dotyk.
new-key-windows-hello = Windows Hello požádá o obličej, otisk prstu nebo PIN.
new-key-this-pc = Tento počítač může požádat o svůj PIN.
new-key-keep-portable = Ponechte aspoň jeden způsob otevření, který funguje na jiném počítači.
who-remove-question = Odebrat způsob otevření { $way } z archivu { $name }?
who-remove-body = Tento způsob otevření už archiv neotevře. Kdo ho otevřel dřív, si mohl ponechat jeho klíč: nový klíč mu zabrání otevřít novější verze.
remove = Odebrat
who-title = Kdo může otevřít archiv { $name }
who-new-key-hint = Zapečetit vše novým klíčem
who-new-key = Nový klíč…
who-add-to-archive = Přidat do archivu
who-add-way = Přidat způsob otevření…
who-reading = Čtení…
who-ways = Způsoby otevření
who-your-key = (váš klíč { $name })
who-contact = (kontakt { $name })
who-this-pc-only = Jen na tomto počítači.
who-post-quantum = Postkvantový.
who-classic = Klasický: kvantový počítač by ho mohl otevřít.
who-last-stays = Poslední způsob otevření, který funguje na jiném počítači, zůstane
who-resists-quantum = Odolá kvantovým počítačům: všechny způsoby otevření jsou postkvantové.
who-doesnt-resist-quantum = Neodolá kvantovým počítačům: některé způsoby otevření používají klasické klíče.
who-removing-note = Odebrání způsobu otevření neznamená jeho odvolání: kdo archiv otevřel dřív, si mohl ponechat jeho klíč. Nový klíč mu zabrání otevřít novější verze.
who-add-password = Přidat heslo
who-add-password-hint = Pokud heslo přidat nechcete, nechte prázdné.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Použít klíč zabezpečení nebo Windows Hello
unlock-use-this-pc = Použít Tento počítač nebo váš certifikát
unlock-use-certificate = Použít váš certifikát
unlock-use-key = Použít váš klíč
unlock-use-password = Použít heslo
unlock-use-recovery-key = Použít obnovovací klíč
unlock-note-security-key = Windows požádá o dotyk, PIN nebo obličej.
unlock-note-pin = Windows může požádat o PIN.
unlock-with-this-pc = Odemknout přes Tento počítač
unlock-pin-warning = Po několika nesprávně zadaných kódech PIN Windows na několik hodin zablokuje čip TPM. Pokud PIN jistě neznáte, otevřete archiv jiným způsobem.
unlock = Odemknout
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: archiv je zašifrovaný.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Tím se otevřít nepodařilo: { $reason }
unlock-failed = Tím se otevřít nepodařilo. Zkuste to znovu, nebo použijte jiný způsob otevření.
unlock-recovery-key-hint = 48 číslic v 8 skupinách po 6.
unlock-here = Na tomto počítači
unlock-elsewhere = Jiné způsoby otevření
unlock-not-here = { $way }: ne na tomto počítači
unlock-this-job = BeeZip použije, co zadáte, jen pro tuto úlohu a nikdy to neuloží.

job-signing = Podepisování archivu { $name }
job-removing-signatures = Odebírání podpisů z archivu { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Obnovovací klíč BeeZip pro { $name }
recovery-key-sheet-opens = Otevře { $path }, když všechny ostatní způsoby otevření selžou.
recovery-key-sheet-keep-away = Kdokoli, kdo ho má, může archiv otevřít: uložte ho na bezpečné místo, mimo archiv.
recovery-key-sheet-keep = Kdokoli, kdo ho má, může archiv otevřít: uložte ho na bezpečné místo.
recovery-key-copied = Zkopírováno. Než zkopírujete cokoli jiného, vložte ho na bezpečné místo.
recovery-key-no-clipboard = Nepodařilo se získat přístup ke schránce. Vyberte klíč a zkopírujte ho.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } obnovovací klíč.txt
recovery-key-saved = Uloženo do { $path }. Soubor uchovávejte jinde než vedle archivu.
recovery-key-saving = Ukládání obnovovacího klíče
recovery-key-printed = Odesláno na tiskárnu. Stránku uložte na bezpečné místo.
recovery-key-title = Váš obnovovací klíč
recovery-key-description = Otevře archiv { $name }, když všechny ostatní způsoby otevření selžou. BeeZip ho zobrazí jen teď a neuchová si ho.
recovery-key-copy = Kopírovat
recovery-key-save = Uložit…
recovery-key-print = Tisk…
recovery-key-keep-hint = Kdokoli, kdo ho má, může archiv otevřít. Uchovávejte ho mimo archiv: na papíře nebo ve správci hesel.
recovery-key-noted = Mám ho zapsaný

## Signing a .bhive.

sign-title = Podepsat archiv { $name }
sign-description = Podpis ukazuje, kdo vytvořil jeho obsah a že se od té doby nic nezměnilo. Změna toho, kdo ho může otevřít, podpisy zachová; změna jeho souborů je odebere.
sign = Podepsat
sign-its-signatures = Jeho podpisy
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Odebrat podpis: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Vaše klíče, které ho už podepsaly: { $names }.

job-adding-contact = Přidávání „{ $name }“ do kontaktů

## A .bhive's signatures.

signature-status-valid = Platný
signature-status-changed = Neodpovídá: archiv se po podepsání změnil
signature-status-unknown-algorithm = Nejde ověřit: algoritmus, který BeeZip nezná
signature-status-not-checked = Nejde ověřit
contact-added = { $name } je teď mezi kontakty
contact-added-body = U podpisů tohoto kontaktu se od teď zobrazí jeho jméno.
contact-adding = Přidávání kontaktu
contact-name = Jméno kontaktu
contact-name-placeholder = Jméno
contact-add = Přidat do kontaktů
signature-check-certificate = Systém tomuto certifikátu nedůvěřuje. Než podepisujícího přidáte, ověřte si s ním otisk { $fingerprint } telefonicky nebo osobně.
signature-check-fingerprint = Než podepisujícího přidáte, ověřte si s ním otisk telefonicky nebo osobně.
signatures-title = Podpisy archivu { $name }
signature-signed-by = Podepisující
signature-certificate-for = Certifikát pro
signature-as-certificate-says = { $subject }, jak uvádí certifikát
signature-status = Stav
signature-known = Známý
signature-not-known = Ne: není to váš klíč, kontakt ani certifikát, kterému systém důvěřuje
signature-fingerprint = Otisk
signature-certificate-fingerprint = Otisk certifikátu
signature-issued-by = Vystavitel
signature-algorithm = Algoritmus
signature-algorithm-post-quantum = { $name }, postkvantový
signature-signed-at = Čas podpisu
signature-claimed = { $time }, jak tvrdí podepisující: neprokázáno
signature-note = Poznámka
# { $note } comes from the engine, in English.
signature-cant-add = Nejde ho přidat do kontaktů: { $note }.
signature-untrusted = Systém tomuto certifikátu nedůvěřuje. Než budete podepsanému obsahu důvěřovat, ověřte si otisk s podepisujícím.
signature = Podpis
signature-line-certificate-for = certifikát pro { $subject }
signature-details = Podrobnosti…

job-adding-recovery-data = Přidávání dat pro obnovení do archivu { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Archiv { $name } vypadá poškozeně. Data pro obnovení ho mohou opravit.
damage-looks-because = Archiv { $name } vypadá poškozeně: { $message }. Data pro obnovení ho mohou opravit.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Co nejde opravit, je ztraceno: { $message }.
damage-reads-in-full = Všechny položky jdou stále přečíst celé.
damage-uncovered = Archiv { $name } je poškozený v místě, které data pro obnovení nepokrývají.
damage-uncovered-because = Archiv { $name } je poškozený v místě, které data pro obnovení nepokrývají: { $message }.
damage = Poškození
repair-button = Opravit…
damage-has-recovery-data = Obsahuje data pro obnovení, která ho mohou opravit.
recovery-remove-question = Odebrat data pro obnovení z archivu { $name }?
recovery-remove-body = BeeZip archiv zapíše znovu bez nich, stejně jako při zhutnění. Příkaz Opravit pak jeho poškození nebude moct opravit.
recovery-none = Žádná
recovery-add-button = Přidat data pro obnovení…
recovery-remove-hint = Zapsat archiv znovu bez dat pro obnovení
recovery-remove-button = Odebrat…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Data pro obnovení { $mends }; { $before } → { $after }.
recovery-added = Do archivu { $name } byla přidána data pro obnovení
recovery-add-title = Přidat data pro obnovení do archivu { $name }
recovery-add-description = Data pro obnovení umožní příkazu Opravit obnovit poškozené části archivu bajt po bajtu. Přidávají se na konec souboru, takže nepotřebují heslo, zachovají podpisy a nepřidají verzi.
recovery-adding = Přidávání…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Archiv teď obsahuje data pro obnovení: { $line }. Co přidáte, pokryje celý archiv; stávající data zůstanou, dokud se archiv nezhutní.
recovery-amount = Množství
recovery-amount-hint = Podíl z velikosti archivu. Čím víc, tím víc poškození opraví a o tolik zvětší soubor.

## Repairing a damaged .bhive.

repair-no-file = Zvolte soubor, do kterého se má zapsat.
repair-same-file = Zvolte jiný soubor, nebo archiv opravte na místě.
repair-lost = { $count ->
    [one] { $count } část měla víc poškození, než data pro obnovení opraví, a zůstala beze změny: soubory s bajty v ní nejde přečíst.
    [few] { $count } části měly víc poškození, než data pro obnovení opraví, a zůstaly beze změny: soubory s bajty v nich nejde přečíst.
    [many] { $count } části mělo víc poškození, než data pro obnovení opraví, a zůstalo beze změny: soubory s bajty v nich nejde přečíst.
   *[other] { $count } částí mělo víc poškození, než data pro obnovení opraví, a zůstalo beze změny: soubory s bajty v nich nejde přečíst.
}
repair-cut-short = Jeho úprava byla přerušena: opravený archiv je vrácený na verzi { $version }, poslední úplnou ({ $before } → { $after }).
repair-nothing-mended = V archivu { $name } nešlo nic opravit.
repair-nothing-needed = V archivu { $name } nebylo potřeba nic opravovat.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Obnoveno bajt po bajtu: { $rebuilt }.
repair-mended-where-it-is = Archiv { $name } je opravený na místě.
repair-title = Opravit archiv { $name }
repair-showing = Zobrazení opraveného archivu
repair-open-it = Otevřít ho
repair-mended-archive-label = Opravený archiv:
repair-description = BeeZip porovná archiv s jeho daty pro obnovení a obnoví poškozené části bajt po bajtu.
repair-repairing = Opravuje se…
repair = Opravit
repair-mended-archive = Opravený archiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Vedle něj jako { $name }
repair-to-file = Do jiného souboru
repair-the-mended-archive = Opravený archiv
repair-in-place = Přepsat { $name } na místě
repair-failing-disk = Na selhávajícím disku je bezpečnější nový soubor jinde.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Zrušeno. Soubory, které se začaly zapisovat, byly odebrány.
job-cancelled = Zrušeno.
# A line in a job's copied log.
job-log-warning = Upozornění: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Změnila by se { $count } položka v archivu { $name }
    [few] Změnily by se { $count } položky v archivu { $name }
    [many] Změnilo by se { $count } položky v archivu { $name }
   *[other] Změnilo by se { $count } položek v archivu { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] přidán { $count } soubor
    [few] přidány { $count } soubory
    [many] přidáno { $count } souboru
   *[other] přidáno { $count } souborů
}
edit-replaced = { $count ->
    [one] nahrazena { $count } položka
    [few] nahrazeny { $count } položky
    [many] nahrazeno { $count } položky
   *[other] nahrazeno { $count } položek
}
edit-removed = { $count ->
    [one] odstraněna { $count } položka
    [few] odstraněny { $count } položky
    [many] odstraněno { $count } položky
   *[other] odstraněno { $count } položek
}
edit-renamed = { $count ->
    [one] přejmenována { $count } položka
    [few] přejmenovány { $count } položky
    [many] přejmenováno { $count } položky
   *[other] přejmenováno { $count } položek
}
# The last part was added files.
edit-done-to = Archiv { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = Archiv { $name }: { $parts }
# The last part was removed entries.
edit-done-from = Archiv { $name }: { $parts }
edit-nothing = V archivu { $name } se nic nezměnilo
edit-unchanged = { $count ->
    [one] { $count } soubor beze změny
    [few] { $count } soubory beze změny
    [many] { $count } souboru beze změny
   *[other] { $count } souborů beze změny
}
edit-in-place = uloženo na místě
edit-copied = { $count ->
    [one] { $count } položka zkopírována beze změny
    [few] { $count } položky zkopírovány beze změny
    [many] { $count } položky zkopírováno beze změny
   *[other] { $count } položek zkopírováno beze změny
}
edit-recompressed = { $count ->
    [one] { $count } položka znovu zkomprimována
    [few] { $count } položky znovu zkomprimovány
    [many] { $count } položky znovu zkomprimováno
   *[other] { $count } položek znovu zkomprimováno
}
edit-skipped = { $count ->
    [one] { $count } soubor přeskočen
    [few] { $count } soubory přeskočeny
    [many] { $count } souboru přeskočeno
   *[other] { $count } souborů přeskočeno
}
edit-unencrypted = { $count ->
    [one] { $count } nový soubor nezašifrován
    [few] { $count } nové soubory nezašifrovány
    [many] { $count } nového souboru nezašifrováno
   *[other] { $count } nových souborů nezašifrováno
}
summary-volumes = { $count ->
    [one] { $count } svazek
    [few] { $count } svazky
    [many] { $count } svazku
   *[other] { $count } svazků
}
summary-extract-would = { $count ->
    [one] Extrahovala by se { $count } položka do složky { $dest }
    [few] Extrahovaly by se { $count } položky do složky { $dest }
    [many] Extrahovalo by se { $count } položky do složky { $dest }
   *[other] Extrahovalo by se { $count } položek do složky { $dest }
}
summary-skipped = přeskočeno: { $count }
summary-renamed = přejmenováno: { $count }
summary-extracted = { $count ->
    [one] Extrahován { $count } soubor, { $size }, do složky { $dest }
    [few] Extrahovány { $count } soubory, { $size }, do složky { $dest }
    [many] Extrahováno { $count } souboru, { $size }, do složky { $dest }
   *[other] Extrahováno { $count } souborů, { $size }, do složky { $dest }
}
summary-create-would = { $count ->
    [one] Přidala by se { $count } položka
    [few] Přidaly by se { $count } položky
    [many] Přidalo by se { $count } položky
   *[other] Přidalo by se { $count } položek
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Zapsáno { $what }: { $count } soubor, { $before } zkomprimováno na { $after } ({ $ratio })
    [few] Zapsáno { $what }: { $count } soubory, { $before } zkomprimováno na { $after } ({ $ratio })
    [many] Zapsáno { $what }: { $count } souboru, { $before } zkomprimováno na { $after } ({ $ratio })
   *[other] Zapsáno { $what }: { $count } souborů, { $before } zkomprimováno na { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } položka je v pořádku (přečteno { $size })
    [few] Všechny { $count } položky jsou v pořádku (přečteno { $size })
    [many] { $count } položky je v pořádku (přečteno { $size })
   *[other] Všech { $count } položek je v pořádku (přečteno { $size })
}
summary-versions = { $count ->
    [one] { $count } verze
    [few] { $count } verze
    [many] { $count } verze
   *[other] { $count } verzí
}
summary-versions-cut-short = { $count ->
    [one] { $count } verze; poslední úprava byla přerušena
    [few] { $count } verze; poslední úprava byla přerušena
    [many] { $count } verze; poslední úprava byla přerušena
   *[other] { $count } verzí; poslední úprava byla přerušena
}
summary-compacted = { $count ->
    [one] Archiv { $name } byl zhutněn, ponechána { $count } verze
    [few] Archiv { $name } byl zhutněn, ponechány { $count } verze
    [many] Archiv { $name } byl zhutněn, ponecháno { $count } verze
   *[other] Archiv { $name } byl zhutněn, ponecháno { $count } verzí
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Do archivu { $name } byla přidána data pro obnovení: { $mends }
summary-convert-would = { $count ->
    [one] Zapsala by se { $count } položka
    [few] Zapsaly by se { $count } položky
    [many] Zapsalo by se { $count } položky
   *[other] Zapsalo by se { $count } položek
}
summary-converted = { $count ->
    [one] Zapsáno { $what }: { $count } soubor, { $before } na { $after }
    [few] Zapsáno { $what }: { $count } soubory, { $before } na { $after }
    [many] Zapsáno { $what }: { $count } souboru, { $before } na { $after }
   *[other] Zapsáno { $what }: { $count } souborů, { $before } na { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } položka, kterou nový formát nemůže obsahovat, byla vynechána
    [few] { $text }; { $count } položky, které nový formát nemůže obsahovat, byly vynechány
    [many] { $text }; { $count } položky, které nový formát nemůže obsahovat, bylo vynecháno
   *[other] { $text }; { $count } položek, které nový formát nemůže obsahovat, bylo vynecháno
}
summary-opened = Otevřeno: { $path }
summary-wrote = Zapsáno: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } způsob otevření, postkvantový
        [few] { $count } způsoby otevření, všechny postkvantové
        [many] { $count } způsobu otevření, všechny postkvantové
       *[other] { $count } způsobů otevření, všechny postkvantové
    }
    [some] { $count ->
        [one] { $count } způsob otevření, klasický
        [few] { $count } způsoby otevření, některé z nich klasické
        [many] { $count } způsobu otevření, některé z nich klasické
       *[other] { $count } způsobů otevření, některé z nich klasické
    }
   *[none] { $count ->
        [one] { $count } způsob otevření
        [few] { $count } způsoby otevření
        [many] { $count } způsobu otevření
       *[other] { $count } způsobů otevření
    }
}
summary-signatures = { $count ->
    [0] Nyní žádné podpisy
    [one] Nyní { $count } podpis
    [few] Nyní { $count } podpisy
    [many] Nyní { $count } podpisu
   *[other] Nyní { $count } podpisů
}
summary-folders = { $count ->
    [one] { $count } otevřená složka
    [few] { $count } otevřené složky
    [many] { $count } otevřené složky
   *[other] { $count } otevřených složek
}
summary-projfs-on = Windows Projected File System: zapnuto
summary-projfs-off = Windows Projected File System: vypnuto
summary-projfs-restart_needed = Windows Projected File System: zapne se po restartování Windows
summary-projfs-unsupported = Windows Projected File System: tady není k dispozici
summary-enabled-on = Funkce Windows Projected File System byla zapnuta
summary-enabled-restart_needed = Funkce Windows Projected File System byla zapnuta: začne fungovat po restartování Windows
summary-enabled-declined = Funkce Windows Projected File System nebyla zapnuta: systém Windows nedostal oprávnění
summary-key-made = Vytvořeno: { $name } ({ $fingerprint })
summary-key-added = Přidáno: { $name } ({ $fingerprint })
summary-key-deleted = Odstraněno: { $name }
summary-key-exported = Klíč byl exportován
summary-keys = { $count ->
    [one] { $count } klíč
    [few] { $count } klíče
    [many] { $count } klíče
   *[other] { $count } klíčů
}
summary-certificates = { $count ->
    [one] { $count } certifikát
    [few] { $count } certifikáty
    [many] { $count } certifikátu
   *[other] { $count } certifikátů
}
job-no-clipboard = Nepodařilo se získat přístup ke schránce
job-no-clipboard-body = Vyberte text úlohy a zkopírujte ho ručně.
job-copy-hint = Zkopírovat název úlohy, výsledek a protokol
job-copied = Zkopírováno
job-progress-bytes = { $done } z { $total }
job-progress-entries = { $count ->
    [one] { $done } z { $count } položky
    [few] { $done } z { $count } položek
    [many] { $done } z { $count } položky
   *[other] { $done } z { $count } položek
}
job-progress-entries-done = { $count ->
    [one] { $count } položka
    [few] { $count } položky
    [many] { $count } položky
   *[other] { $count } položek
}
job-not-done = Nedokončeno
job-hide-log = Skrýt protokol
job-log = Protokol ({ $count })
job-show-report = Zobrazit zprávu
job-log-label = { $title }: protokol
job-log-more = { $count ->
    [one] Ještě { $count } řádek: „Kopírovat“ zkopíruje celý protokol.
    [few] Ještě { $count } řádky: „Kopírovat“ zkopíruje celý protokol.
    [many] Ještě { $count } řádku: „Kopírovat“ zkopíruje celý protokol.
   *[other] Ještě { $count } řádků: „Kopírovat“ zkopíruje celý protokol.
}
jobs-none = Žádné úlohy
jobs-finished = { $count ->
    [one] { $count } dokončená úloha
    [few] { $count } dokončené úlohy
    [many] { $count } dokončené úlohy
   *[other] { $count } dokončených úloh
}
jobs-running = { $count ->
    [one] Běží { $count } úloha
    [few] Běží { $count } úlohy
    [many] Běží { $count } úlohy
   *[other] Běží { $count } úloh
}
jobs = Úlohy
jobs-resize = Změnit velikost seznamu úloh
jobs-clear = Vymazat dokončené
jobs-hide = Skrýt
jobs-show = Zobrazit
jobs-list = Seznam úloh

## The report of an extraction that met unsafe entries.

report-title = Položky, které nebyly extrahovány tak, jak jsou uložené
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Přeskočeno ({ $count })
report-renamed = Přejmenováno ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = zapsáno jako
report-empty = Zpráva je prázdná.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Nic nebylo zapsáno. Co nejde opravit, je ztraceno; extrahováním stále získáte všechny soubory, kterých se poškození netýká.
job-window-not-extracted = Neextrahováno: archiv se po podepsání změnil.
job-window-changed-title = Archiv { $name } se po podepsání změnil
job-window-dont-extract = Neextrahovat
job-window-extract-anyway = Přesto extrahovat
job-window-changed-warning = Co extrahujete, nemusí být to, co vytvořil podepisující.
job-window-already-there = { $name } už existuje
job-window-skip = Přeskočit
job-window-keep-both = Ponechat oba
job-window-replace = Nahradit
job-window-add-to-it = Přidat do něj
job-window-add-to-it-hint = „Přidat do něj“ do něj přidá soubory a zeptá se na ty, které už obsahuje.
job-window-keep-both-hint = „Ponechat oba“ zapíše vedle něj { $name }.
# How long a job has left: "2 min left".
job-time-left = Zbývá { $time }
job-window-open-folder = Otevřít složku
job-window-skipped = Přeskočeno: archiv zůstal beze změny.
job-window-done = Hotovo
job-window-cancelled = Zrušeno
job-window-failed = Úloha se nezdařila: { $title }
job-window-some-failed = Hotovo, nezdařilo se: { $failed } z { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } z { $count }
job-window-results = Výsledky

## Password and overwrite prompts.

password-needed = Je potřeba heslo
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: položka „{ $name }“ je zašifrovaná.
password-this-job = BeeZip ho použije jen pro tuto úlohu a nikdy ho neuloží.
overwrite-Replace = Nahradit
overwrite-ReplaceAll = Nahradit vše
overwrite-Skip = Přeskočit
overwrite-SkipAll = Přeskočit vše
overwrite-Rename = Ponechat oba
overwrite-already-in = { $name } už je v archivu { $archive }
overwrite-exists = Soubor s tímto názvem už existuje
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Nahradit“ vloží nový soubor na jeho místo; „Ponechat oba“ ho přidá pod novým názvem, například „název (1).txt“.
overwrite-extracting-hint = „Ponechat oba“ ho extrahuje pod novým názvem, například „název (1).txt“.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = všechna
bench-cell-all-threads = { $cell }, všechna vlákna
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } vlákno
    [few] { $cell }, { $count } vlákna
    [many] { $cell }, { $count } vlákna
   *[other] { $cell }, { $count } vláken
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Zobrazená rychlost
bench-compression-speed = Rychlost komprese
bench-decompression-speed = Rychlost dekomprese
bench-codecs = Kodeky
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 vlákno · ■ několik vláken · ◆ všechna vlákna
bench-empty = Každá buňka se tu zobrazí, jakmile se dokončí.
bench-axis-compression = Rychlost komprese, MB/s (logaritmická stupnice)
bench-axis-decompression = Rychlost dekomprese, MB/s (logaritmická stupnice)
bench-axis-size = Velikost po kompresi (menší je výš)
bench-tip-size = { $percent } velikosti ({ $size })
bench-tip-compressing = Komprese: { $speed }, { $memory } paměti
bench-tip-decompressing = Dekomprese: { $speed }, { $memory } paměti
bench-results = Výsledky testu výkonu
bench-codec = Kodek
bench-compressing = Komprese
bench-decompressing = Dekomprese
bench-memory-compressing = Paměť při kompresi
bench-memory-decompressing = Paměť při dekompresi
bench-time = Čas
# { $error } comes from the engine, in English.
bench-cell-failed = Selhalo: { $error }
bench-grid-default = Běžné kodeky a úrovně (asi 10 sekund)
bench-grid-full = Všechny kodeky na všech úrovních (několik minut)
bench-grid-threads = zstd a xz na 1, 4 a všech vláknech (64 MB, asi minuta)
bench = Test výkonu
bench-pick-title = Test výkonu na souboru
bench-description = Každý kodek v paměti zkomprimuje a dekomprimuje vzorek. Nic se nezapisuje.
bench-sample = Vzorek
bench-sample-own = Vlastní vzorek BeeZip: 8 MB textu, JSON, kódu, binárních tabulek a náhodných bajtů
bench-sample-file = Soubor, čtený jako 16 úseků rozložených po celém souboru
bench-file = Soubor
bench-cells-label = Buňky
bench-cancelled = { $cells ->
    [one] Zrušeno po { $cells } buňce, { $secs } s.
    [few] Zrušeno po { $cells } buňkách, { $secs } s.
    [many] Zrušeno po { $cells } buňky, { $secs } s.
   *[other] Zrušeno po { $cells } buňkách, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } buňka za { $secs } s na { $cpus } logických procesorech.
    [few] { $cells } buňky za { $secs } s na { $cpus } logických procesorech.
    [many] { $cells } buňky za { $secs } s na { $cpus } logických procesorech.
   *[other] { $cells } buněk za { $secs } s na { $cpus } logických procesorech.
}
bench-failed = Nezdařilo se: { $count }.
bench-cell-of = Buňka { $cell } z { $count }: { $current }
bench-preparing = Příprava vzorku…

## About BeeZip, and the update banner.

about-notices-failed = Oznámení nejde načíst. Soubor THIRD_PARTY_NOTICES.md je vedle souboru BeeZip.exe.
about-loading = Načítání…
about-checking = Probíhá kontrola…
about-up-to-date = BeeZip { $version } je nejnovější verze.
about-available-download = Je k dispozici BeeZip { $version }: stáhnete ho přes banner pod kartami.
about-available-install = Je k dispozici BeeZip { $version }: nainstalujete ho přes banner pod kartami.
about-store = Tuto kopii aplikace BeeZip udržuje aktuální Microsoft Store.
about-check = Vyhledat aktualizace
about-update-check = Kontrola aktualizací
about-title = O aplikaci BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, sestavení { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, sestavení { $profile }, commit { $commit }.
about-license = Licencováno pod licencí MIT nebo Apache-2.0, podle vaší volby.
about-formats = Formáty
about-read = Čtení
about-encrypt = Šifrování
about-codecs = Kodeky: { $codecs }. Každý formát jde rozdělit na svazky („a.zip.001“…) a rozdělený archiv se otevře z kterékoli své části.
about-notices = Oznámení třetích stran
update-downloading-share = Stahování… { $share }
update-downloading = Stahování…
update-waiting = { $count ->
    [one] Čeká se na dokončení úlohy…
    [few] Čeká se na dokončení { $count } úloh…
    [many] Čeká se na dokončení { $count } úlohy…
   *[other] Čeká se na dokončení { $count } úloh…
}
update-installing = Instaluje se; BeeZip se restartuje…
update-available = Je k dispozici BeeZip { $version }.
update-whats-new = Co je nového
update-download = Stáhnout
update-when-jobs-finish = Aktualizovat po dokončení úloh
update-and-restart = Aktualizovat a restartovat

## Copy as CLI.

cli-no-clipboard = Nepodařilo se získat přístup ke schránce. Vyberte řádek výše a zkopírujte ho.
cli-copy-hint = Zkopírovat příkaz beezip, který udělá totéž
cli-copy = Kopírovat jako CLI
cli-password-left-out = Heslo je vynechané; příkaz si o něj řekne.

## The preview pane.

preview-too-big = Tento obrázek má přes 16 MB, takže je na náhled příliš velký. Otevřete ho po extrahování.
preview-cancelled = Náhled byl zrušen.
preview-first-64k = Zobrazuje se prvních 64 kB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Některé bajty nebyly v UTF-8 a zobrazují se jako �.
preview-load-more = Načíst další
preview-sha256-no-clipboard = Vyberte SHA-256 a zkopírujte ho ručně.
preview-copy-sha256 = Kopírovat SHA-256
preview-copy-sha256-hint = Zkopírovat SHA-256 souboru
preview-select = Vyberte soubor, který chcete zobrazit v náhledu.
preview-solid = Tento archiv je souvislý: náhled souboru dekóduje vše, co je v jeho bloku uložené před ním, což může chvíli trvat.
preview-files = Náhled souborů

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Příkazy
palette-placeholder = Zadejte příkaz nebo akci…
palette-no-match = Žádný příkaz neodpovídá.
# The list of what matches what was typed, for screen readers.
palette-matches = Návrhy
form-no-arguments = Tento příkaz nemá žádné argumenty.
form-choose = Zvolit…
form-default = Výchozí
form-one-per-line = Jeden na řádek

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (poklikáním nastavíte výchozí šířku)
splitter-hint-height = { $label } (poklikáním nastavíte výchozí výšku)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Otevírá archivy, postkvantový (age1pq1…)
key-kind-classic = Otevírá archivy, klasický (age1…), pro starší nástroje age
key-kind-signing = Podepisuje archivy (bzsig1…)
key-kind-short-post-quantum = Otevírá archivy, postkvantový
key-kind-short-classic = Otevírá archivy, klasický
key-kind-short-signing = Podepisuje archivy
key-kind-short-certificate = Certifikát
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, vystavil { $issuer }
contact-certificate-self = { $who }, podepsaný svým držitelem
contact-certificate-until = { $text }, platný do { $day }
contact-certificate-expired = { $text }, platnost vypršela { $day }
keys-sealed-windows = Soukromé klíče uchovává systém Windows zapečetěné pro váš účet a nikdy neopustí tento počítač, pokud je nezálohujete.
keys-sealed-macos = Soukromé klíče jsou ve vaší přihlašovací klíčence a nikdy neopustí tento Mac, pokud je nezálohujete.
keys-sealed-other = Soukromé klíče jsou v souborech, které můžete číst jen vy, stejně jako u age a ssh.
keys-no-clipboard-body = Klikněte do okna a zkuste to znovu.
keys-backup-title = Zálohovat klíč { $name }
keys-backup-description = Kdokoli, kdo ho má, otevře vše, co tento klíč otevírá, nebo může podepisovat vaším jménem. Uchovávejte ho offline na bezpečném místě.
keys-private-copied = Soukromý klíč byl zkopírován
keys-certificate-copied = Certifikát { $name } byl zkopírován
keys-public-copied = Veřejný klíč { $name } byl zkopírován
keys-show-private-question = Zobrazit soukromý klíč { $name }?
keys-show-private-body = { $signing ->
    [yes] Kdokoli, kdo ho má, otevře vše, co tento klíč otevírá, nebo může podepisovat vaším jménem.
   *[no] Kdokoli, kdo ho má, otevře vše, co tento klíč otevírá.
}
keys-show-it = Zobrazit
keys-delete-own-signing = Tímto klíčem už nebudete moct podepisovat.
keys-delete-own = Archivy, které otevírá jen tento klíč, už nepůjde otevřít.
keys-delete-contact = Archivy, které vytvoříte, ho už nebudou nabízet.
keys-delete-question = Odstranit { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, přidáno { $date }
# { $reason } comes from the system, in English.
keys-refused = Rozpozná jeho podpisy; archivy pro něj zašifrovat nejde: { $reason }
keys-copy-certificate = Kopírovat certifikát { $name }
keys-copy-public = Kopírovat veřejný klíč { $name }
keys-copy-certificate-hint = Zkopírovat certifikát (PEM)
keys-copy-public-hint = Zkopírovat veřejný klíč ke sdílení
keys-backup-hint = Zobrazit soukromý klíč pro zálohu
keys-backup = Zálohovat…
keys-delete-name = Odstranit { $name }
keys-ready = Klíč { $name } je připravený
keys-ready-signing = Vyberte ho v části Podepsat pomocí.
keys-ready-share = Sdílejte jeho veřejný klíč, aby pro vás ostatní mohli šifrovat.
keys-make = Vytvořit klíč
keys-name-placeholder = Název, například Práce
keys-what-for = K čemu slouží
keys-make-button = Vytvořit
keys-add = Přidat klíč nebo certifikát
filter-keys-certificates = Klíče a certifikáty
keys-one-of-yours = { $name } je jeden z vašich klíčů
keys-add-hint = Veřejný klíč (age1…, age1pq1…, bzsig1…) nebo certifikát jiné osoby (.cer, .crt, .der, .pem) se stane kontaktem; soukromý klíč se stane vaším.
keys-whose = Čí je
keys-paste-instead = Raději vložit
keys-key = Klíč
keys-paste-placeholder = Sem vložte klíč nebo certifikát
keys-from-file = Ze souboru…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Lze pro něj šifrovat a podepisovat jím
certificate-can-encrypt = Lze pro něj šifrovat
certificate-can-sign = Lze jím podepisovat
certificate-cant = Nelze použít
certificate-key-software = jeho soukromý klíč je tady
certificate-key-smart-card = jeho soukromý klíč je na čipové kartě
certificate-key-tpm = jeho soukromý klíč je v čipu TPM
certificate-key-file = jeho soukromý klíč je v souboru
certificate-no-key = soukromý klíč tu není
certificate-untrusted = systém mu nedůvěřuje
certificate-expired = platnost vypršela
certificates-list-failed = Certifikáty nejde vypsat: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Žádný certifikát v úložištích Osobní a Ostatní uživatelé neumí šifrovat ani podepisovat.
certificates-none-macos = Žádný certifikát ve vaší klíčence neumí šifrovat ani podepisovat.
certificates-none-other = V Linuxu pocházejí certifikáty ze souborů: vyberte jeden v části Lidé a klíče.
certificates-title = Certifikáty
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Vystavil { $issuer }, { $algorithm }, platný do { $date }
certificate-line-store = Vystavil { $issuer }, { $algorithm }, platný do { $date }, v úložišti { $store }
certificate-store-other-people = Ostatní uživatelé
certificate-store-personal = Osobní
certificate-cant-encrypt = Nelze šifrovat: { $reason }
keys-yours = Vaše klíče
# { $sealed } says where the private keys are kept.
keys-yours-description = Klíče, pro které lze archivy šifrovat, a klíče, které je podepisují. { $sealed }
keys-list-failed = Vaše klíče nejde vypsat: { $error }
keys-none = Zatím žádné klíče.
keys-contacts = Kontakty
keys-contacts-description = Veřejné klíče a certifikáty jiných lidí podle jména, k šifrování pro ně a k rozpoznání jejich podpisů.
keys-no-contacts = Zatím žádné kontakty.
certificates-description = Certifikáty v systému, které mohou šifrovat nebo podepisovat archivy.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = cesta vede ven přes ..
skip-reason-outside-dest = vede mimo cíl
skip-reason-links-disabled = odkazy jsou vypnuté
skip-reason-link-outside = odkaz vede mimo cíl
skip-reason-link-target-missing = cíl odkazu chybí
skip-reason-invalid-path = neplatná cesta
skip-reason-unsupported = nepodporováno
skip-reason-unreadable = nejde přečíst
skip-reason-exists = už existuje
skip-reason-not-newer = existující soubor je stejně nový
skip-reason-blocked = blokováno
skip-reason-link-failed = odkaz nejde vytvořit
