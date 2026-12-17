# BeeZip's app, in Lithuanian (lt).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (lt): the words this translation uses throughout.
# archive → archyvas
# entry → įrašas
# item (a file or folder, as Explorer counts them) → elementas
# file → failas
# folder → aplankas
# extract → išskleisti, išskleidimas (as Explorer's „Išskleisti viską“)
# compress → suglaudinti, glaudinimas (as Explorer's „Suglaudintas (zip) aplankas“); pack → supakuoti
# add → įtraukti
# open → atidaryti
# test → tikrinti, tikrinimas
# convert → konvertuoti, konvertavimas
# repair → taisyti, taisymas (as Windows' „Taisyti“)
# mend → ištaisyti (what recovery data does to damage); rebuild (damaged parts) → atkurti
# recovery data → atkūrimo duomenys
# recovery key → atkūrimo raktas
# password → slaptažodis
# key → raktas
# public key → viešasis raktas; private key → privatusis raktas; signing key → pasirašymo raktas
# contact → kontaktas
# certificate → sertifikatas; certificate's subject → subjektas
# fingerprint (of a key or certificate) → kontrolinis kodas
# signature / sign → parašas / pasirašyti; signer → pasirašiusysis (one to sign with: pasirašantysis)
# encrypt / encrypted → šifruoti / šifruotas; encrypt to someone → šifruoti kam nors
# unlock → atrakinti
# way in → prieigos būdas
# post-quantum / classic → postkvantinis / klasikinis
# overwrite → perrašyti; replace → pakeisti; write (an archive) again → įrašyti iš naujo
# delete → naikinti (as Windows' „Naikinti“); remove → pašalinti
# skip → praleisti; leave out (a pattern) → neįtraukti
# job → užduotis (job window → užduoties langas)
# version → versija
# compact → sutankinti
# cut short (an edit) → nutrauktas
# cut back (to a version) → grąžinti į (versiją)
# in place → vietoje
# damaged / damage → pažeistas / pažeidimas; a damaged place → pažeista vieta
# settings → parametrai (the page: Parametrai, as Windows' Settings)
# preview → peržiūra
# preview pane → peržiūros sritis
# right-click menu → kontekstinis meniu
# Explorer → Failų naršyklė
# open as a folder → atidaryti kaip aplanką
# put in archive → įdėti į archyvą
# mark of the web → atsisiuntimo žymė
# app → programėlė (as Windows 11's „Numatytosios programėlės“); program → programa
# link → saitas (symbolic link → simbolinis saitas; hard link → standusis saitas)
# solid → ištisinis
# volume (of a split archive) → tomas
# compression level → glaudinimo lygis, lygis
# codec → kodekas
# benchmark → našumo testas
# tab → skirtukas
# command line → komandinė eilutė
# clipboard → mainų sritis
# This PC → Šis kompiuteris
# security key → saugos raktas
# PIN → PIN kodas
# size units → B, KB, MB, GB, TB, PB (as Explorer shows them)
# Projected File System → funkcija Windows Projected File System
# The user is addressed as „jūs“ (plural, lowercase), as Windows 11 does: buttons and menu
# items are infinitives („Atidaryti“), instructions imperatives („Pasirinkite“). A { $name }
# that would need a case gets a noun before it (archyvas { $name }) or a colon. Job titles are
# impersonal participles followed by the name: „Išskleidžiama { $name }“. BeeZip takes the
# feminine, as programa and programėlė do („BeeZip paleidžiama iš naujo“).

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip nepavyko to rasti.
error-UnsupportedFormat = BeeZip negali atidaryti šio tipo failų.
error-UnsupportedOperation = BeeZip negali to atlikti su šiuo archyvu.
error-PasswordRequired = Reikia slaptažodžio.
error-WrongPassword = Slaptažodis neteisingas.
error-Corrupt = Archyvas pažeistas.
error-OutsideSandbox = Tai už aplankų, į kuriuos BeeZip čia gali rašyti, ribų.
error-KeyRequired = Tai šifruota, o čia nėra nieko, kuo tai būtų galima atidaryti.
error-SignatureRequired = Nėra reikiamo pasirašiusiojo parašo.
error-Conflict = Ten jau kažkas yra.
error-LimitExceeded = Viršyta viena iš BeeZip ribų.
error-Cancelled = Atšaukta.
error-BackendUnavailable = Kažkas, ko BeeZip tam reikia, nepasiekiama.
error-Io = Nepavyko perskaityti arba įrašyti failo.
error-Unsafe = Kai kurie įrašai praleisti: išskleisti juos nebuvo saugu.
error-InvalidArgs = BeeZip paprašyta atlikti tai, ko ji negali.
error-Internal = Įvyko BeeZip klaida.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } pažeistas įrašas ({ $what })
    [few] { $count } pažeisti įrašai ({ $what })
    [many] { $count } pažeisto įrašo ({ $what })
   *[other] { $count } pažeistų įrašų ({ $what })
}
error-already-exists = `{ $path }` jau yra
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] Praleistas { $count } nesaugus įrašas
    [few] Praleisti { $count } nesaugūs įrašai
    [many] Praleista { $count } nesaugaus įrašo
   *[other] Praleista { $count } nesaugių įrašų
}; { $files ->
    [one] { $files } failas išskleistas į { $dest }
    [few] { $files } failai išskleisti į { $dest }
    [many] { $files } failo išskleista į { $dest }
   *[other] { $files } failų išskleista į { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Įrašas `{ $entry }` neišskleistas: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Archyve yra atkūrimo duomenų, kurie gali jį ištaisyti: { $command }
error-recovery-mends = { $error }. Archyvas pažeistas { $places ->
    [one] { $places } vietoje
    [few] { $places } vietose
    [many] { $places } vietos
   *[other] { $places } vietų
} ({ $size }), ir atkūrimo duomenys gali jį ištaisyti: { $command }
error-recovery-mends-itself = { $error }. Patys atkūrimo duomenys pažeisti { $places ->
    [one] { $places } vietoje
    [few] { $places } vietose
    [many] { $places } vietos
   *[other] { $places } vietų
}, ir atkūrimo duomenys gali tai ištaisyti: { $command }
error-recovery-too-much = { $error }. Archyvas pažeistas { $places ->
    [one] { $places } vietoje
    [few] { $places } vietose
    [many] { $places } vietos
   *[other] { $places } vietų
} ({ $size }), o tai daugiau, nei ištaiso atkūrimo duomenys (iki { $most ->
    [one] { $most } vietos
    [few] { $most } vietų
    [many] { $most } vietos
   *[other] { $most } vietų
} arba { $run } iš eilės), todėl jie archyvo ištaisyti negali
error-recovery-too-much-itself = { $error }. Patys atkūrimo duomenys pažeisti { $places ->
    [one] { $places } vietoje
    [few] { $places } vietose
    [many] { $places } vietos
   *[other] { $places } vietų
}, o tai daugiau, nei jie ištaiso (iki { $most ->
    [one] { $most } vietos
    [few] { $most } vietų
    [many] { $most } vietos
   *[other] { $most } vietų
} arba { $run } iš eilės), todėl jie to ištaisyti negali
error-recovery-no-damage = { $error }. Atkūrimo duomenys neranda pažeidimų toje dalyje, kurią apima, todėl šito ištaisyti negali

## The welcome screen, shown with no archive open.

welcome-drop-here = Numeskite failus čia
welcome-drop-to-open = Numeskite, kad atidarytumėte
welcome-intro = Numeskite archyvą, kad naršytumėte jo turinį, arba failus ir aplankus, kad supakuotumėte juos į naują archyvą. BeeZip skaito zip, 7z, RAR, tar ir suglaudintus failus, taip pat skaidytus archyvus.
welcome-open = Atidaryti archyvą…
welcome-open-as-folder = Atidaryti kaip aplanką…
welcome-open-as-folder-title = Rodyti archyvą kaip aplanką, kurį gali naudoti bet kuri programa
welcome-new = Naujas archyvas…
welcome-settings = Parametrai
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K parodo visas komandas.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Atidaryti archyvus naudojant BeeZip?
default-app-choose = Pasirinkti BeeZip…
default-app-not-now = Ne dabar
default-app-close = Uždaryti
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows leidžia pasirinkti BeeZip kiekvienam naudojamam tipui BeeZip puslapyje, esančiame Parametruose.
default-app-windows-settings = Windows leidžia pasirinkti BeeZip kiekvienam naudojamam tipui: Parametrai → Programėlės → Numatytosios programėlės.
default-app-other = BeeZip tampa programėle, kuri atidaro zip, 7z, tar ir kitus jos skaitomus archyvus.
default-app-macos = BeeZip tampa programėle, kuri atidaro zip, 7z, tar ir kitus jos skaitomus archyvus. macOS gali paprašyti tai patvirtinti.
default-app-choosing = Pasirenkama BeeZip
default-app-another = Kita programėlė

opening-title = Archyvų atidarymas
opening-description = { $platform ->
    [windows] Programėlė, kuria Failų naršyklė atidaro kiekvieno tipo archyvus.
    [macos] Programėlė, kuria Finder atidaro kiekvieno tipo archyvus.
   *[other] Programėlė, kuria jūsų failų tvarkyklė atidaro kiekvieno tipo archyvus.
}
opening-now = Dabar
opening-checking = Tikrinama…
opening-check-failed = Nepavyko patikrinti: { $error }
opening-unknown = Sistema nenurodo, kuri programėlė atidaro kiekvieną tipą.
opening-windows-asks = Windows klausia
opening-no-app = Nėra programėlės
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip iš Microsoft Store
opening-copy-in = BeeZip aplanke { $folder }
opening-another-copy = Kita BeeZip kopija
opening-no-types = Kol kas tipų nėra
opening-not-installed = Ši BeeZip kopija neįdiegta, todėl failų tipų nekeičia.
opening-default-apps = Numatytosios programėlės
opening-default-apps-title = BeeZip puslapis Windows parametruose, kuriame ją pasirenkate kiekvienam tipui
opening-with-beezip = Atidaryti archyvus naudojant BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Parametrai
settings-description = Pakeitimai įrašomi iš karto.
settings-created-later = (sukuriamas, kai pakeičiate parametrą)
settings-open-config = Atidaryti config.toml
settings-opening-config = Atidaromas config.toml
settings-show-in-folder = Rodyti aplanke
settings-showing-config = Rodomas config.toml
settings-done = Atlikta
settings-load-failed = Nepavyko perskaityti parametrų: { $error }
settings-config-broken = config.toml negalima naudoti, todėl BeeZip naudoja numatytuosius parametrus, kol failas bus pataisytas. Pakeitus parametrą čia, failas pataisomas, jei jis vis dar yra tinkamas TOML.
settings-paths-none = Nėra

settings-appearance = Išvaizda
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] „Sistemos“ atitinka macOS šviesųjį arba tamsųjį režimą.
    [linux] „Sistemos“ atitinka sistemos šviesųjį arba tamsųjį režimą.
   *[windows] „Sistemos“ atitinka Windows šviesųjį arba tamsųjį režimą.
}
theme-system = Sistemos
theme-light = Šviesi
theme-dark = Tamsi

settings-language = Kalba
settings-language-system = { $platform ->
    [macos] Kaip macOS ({ $name })
    [linux] Kaip sistemos ({ $name })
   *[windows] Kaip Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Programėlė, jos užduočių langai, Failų naršyklės meniu ir peržiūros sritis. Komandinė eilutė lieka anglų kalba.
   *[other] Programėlė. Komandinė eilutė lieka anglų kalba.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Išvertė Claude (DI).
settings-language-correct = Pasiūlyti pataisymą
settings-language-pseudo = Pseudokalba, testavimui

settings-extracting = Išskleidimas
settings-extract-overwrite = Kai failas jau yra
overwrite-ask = Klausti
overwrite-always = Pakeisti jį
overwrite-newer = Pakeisti, jei archyve esanti kopija naujesnė
overwrite-rename = Palikti abu, pervardijant naująjį
overwrite-never = Palikti esamą failą
settings-links = Saitai
settings-links-hint = Kai išjungta, archyvo simboliniai ir standieji saitai praleidžiami.
settings-links-check = Kurti archyve esančius saitus
settings-motw = Atsisiuntimo žymė
settings-motw-hint = { $platform ->
    [macos] macOS patikrina programą, pažymėtą kaip atsisiųstą iš interneto, prieš ją pirmą kartą atidarant.
   *[other] Windows įspėja prieš atidarant failus, pažymėtus kaip atsisiųstus iš interneto.
}
settings-motw-all = { $platform ->
    [macos] Palikti ją išskleistuose failuose, kaip daro Archive Utility
   *[other] Palikti ją išskleistuose failuose, kaip daro Failų naršyklė
}
settings-motw-none = Jos nepalikti
settings-names = Pavadinimų koduotė
settings-names-hint = Pavadinimams, kuriuos archyvas saugo kaip baitus: zip be UTF-8 žymos ir tar archyvams. Kiekvienas skirtukas gali pasirinkti savo.
settings-threads = Gijos
settings-extract-threads-hint = Zip ir xz archyvams. 0 – po vieną kiekvienam branduoliui; 1 – viena gija.

settings-editing = Redagavimas
settings-editing-description = Failų įtraukimas į archyvą iš įtraukimo dialogo lango arba naudojant beezip add.
settings-edit-overwrite = Kai įrašas jau yra

settings-creating = Kūrimas
settings-create-threads-hint = 0 – po vieną kiekvienam branduoliui.
settings-recovery = Atkūrimo duomenys
settings-recovery-hint = Naujiems .bhive archyvams, kuriamiems per „Naujas archyvas“ ir komandinę eilutę: leidžia „Taisyti“ atkurti pažeistas dalis baitas į baitą.
settings-codec = Pavienių failų kodekas
settings-codec-hint = Ką naudoja beezip compress, kai kodekas nenurodytas.

settings-levels = Glaudinimo lygiai
settings-levels-description = { $platform ->
    [windows] Lygis, kuriuo BeeZip glaudina, kai jo nepasirenkate, pvz., iš Failų naršyklės meniu ar komandinės eilutės. „Naujas archyvas“ ir „Įtraukti failus“ taip pat pradeda nuo jo. Žemesnis lygis greitesnis, aukštesnis sukuria mažesnius failus. Kol nepajudinate slankiklio, kiekvienas formatas naudoja savo numatytąjį lygį.
   *[other] Lygis, kuriuo BeeZip glaudina, kai jo nepasirenkate, pvz., iš komandinės eilutės. „Naujas archyvas“ ir „Įtraukti failus“ taip pat pradeda nuo jo. Žemesnis lygis greitesnis, aukštesnis sukuria mažesnius failus. Kol nepajudinate slankiklio, kiekvienas formatas naudoja savo numatytąjį lygį.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Skirta { $what }.
settings-levels-and = { $first }, taip pat { $second }
settings-levels-files = { $list } failams
settings-levels-streams = { $name } srautams
settings-levels-archives = { $list } archyvams
settings-levels-default-of = Formato { $name } numatytasis lygis: { $level }.
level-default = { $level } (numatytasis)
level-reset = Grąžinti numatytąjį lygį: { $name }
level-reset-all-title = Grąžinti numatytuosius
level-reset-title = Grąžinti numatytąjį lygį ({ $level })

settings-limits = Ribos
settings-limits-description = Apsauga nuo ZIP bombų ir nevaldomai išsiplečiančių archyvų. Palikus tuščią, grąžinama numatytoji riba.
settings-expansion = Išsiplėtimas
settings-expansion-hint = Kiek daugiausia archyvas gali išsiplėsti: išpakuoto ir suglaudinto dydžio santykis.
settings-entries = Įrašai
settings-entries-hint = Didžiausias įrašų skaičius archyve.
settings-memory = Dekoderio atmintis
settings-memory-hint = MB, kiekvienam dekoderiui.
settings-total = Bendras dydis
settings-total-hint = Kiek daugiausia gali išpakuoti viena užduotis, baitais.
settings-unlimited = Neribota

settings-job-windows = Užduočių langai
settings-job-windows-description = Failų naršyklės meniu atidaro po vieną langą kiekvienam spustelėjimui: „Išskleisti čia“, „Tikrinti archyvą“, „Įtraukti į…“
settings-when-done = Kai baigiama
settings-close-when-done = Uždaryti langą po sėkmingo atlikimo, jei niekas nepraleista ir nepervardyta

settings-store = Microsoft Store
settings-store-description = Microsoft Store naujina šią BeeZip kopiją.
settings-store-local-cache = Šie parametrai yra paties Store paketo aplanke, kurį Windows pašalina, kai BeeZip pašalinama.
settings-updates = Naujinimai
settings-updates-description = BeeZip klausia GitHub apie naujausią leidimą. Naujinimas atsisiunčiamas ir įdiegiamas tik jį spustelėjus.
settings-look-for-updates = Ieškoti naujinimų
settings-updates-check = Paleidžiant BeeZip, ne dažniau kaip kartą per dieną

settings-mcp = MCP serveris
settings-mcp-description = Skirta beezip mcp, kurį naudoja DI asistentai. Jo parinktys --root ir --read-only turi pirmenybę prieš šiuos parametrus.
settings-mcp-roots = Gali rašyti į
settings-mcp-roots-hint = Po vieną aplanką eilutėje. Jei nėra nė vieno, asistentai gali skaityti archyvus, bet nieko negali rašyti.
settings-read-only = Tik skaityti
settings-read-only-check = Siūlyti tik nerašančias komandas

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Failų naršyklės meniu
explorer-description = BeeZip elementai Failų naršyklės kontekstiniame meniu ir BeeZip peržiūra peržiūros srityje, jūsų Windows paskyrai.
explorer-menu = Meniu
explorer-checking = Tikrinama…
explorer-only-windows = Failų naršyklės meniu yra tik Windows sistemoje.
explorer-check-failed = Nepavyko patikrinti meniu: { $error }
explorer-installed-top = Įdiegta: elementai viršutiniame lygyje
explorer-installed-submenu = Įdiegta: papildomas meniu „BeeZip“
explorer-installed-modern-dev = Įdiegta: Windows 11 meniu, kaip kūrimo paketas
explorer-installed-modern = Įdiegta: Windows 11 meniu
explorer-from-store = Teikia Microsoft Store paketas
explorer-not-installed = Neįdiegta
explorer-other-store = Taip pat įdiegta BeeZip iš Microsoft Store, todėl Failų naršyklė rodo du BeeZip meniu. Pašalinkite vieną iš jų.
explorer-other-installer = BeeZip iš diegimo programos arba nešiojamoji kopija taip pat turi meniu, todėl Failų naršyklė rodo du BeeZip meniu. Pašalinkite vieną iš jų arba pašalinkite jos meniu tos kopijos parametruose.
explorer-install-question = Įtraukti BeeZip į Failų naršyklės kontekstinį meniu?
explorer-install = Įdiegti
explorer-repair-question = Iš naujo užregistruoti BeeZip Failų naršyklės meniu? Taip pataisomas nebeveikiantis meniu.
explorer-repair = Taisyti
explorer-remove-question = Pašalinti BeeZip iš Failų naršyklės kontekstinio meniu? Šie parametrai išliks, jei jį vėl įdiegsite.
explorer-remove = Pašalinti
explorer-cancel = Atšaukti
explorer-layout = Išdėstymas
explorer-layout-modern-hint = Paties Windows 11 meniu visada rodo papildomą meniu.
explorer-layout-hint = Kai išjungta, kiekvienas elementas yra meniu viršuje.
explorer-layout-check = Rodyti elementus papildomame meniu „BeeZip“
explorer-items = Elementai
explorer-items-hint = Archyvų elementai rodomi tik archyvams.
explorer-preview = Peržiūros sritis
explorer-preview-store-hint = Failų naršyklės peržiūros sritis (Alt+P) parodo pasirinkto archyvo turinį. Microsoft Store paketas visada turi savo peržiūrą, todėl, kai tai išjungta, sritis vietoj turinio praneša, kad peržiūros išjungtos.
explorer-preview-hint = Failų naršyklės peržiūros sritis (Alt+P) parodo pasirinkto archyvo turinį, net jei to tipo failus atidaro kita programėlė.
explorer-preview-check = Rodyti archyvo turinį peržiūros srityje
explorer-preview-skipped = { $count ->
    [1] Tipo { $types } peržiūrą ir toliau teikia kita programėlė.
    [one] Tipų { $types } peržiūrą ir toliau teikia kita programėlė.
    [few] Tipų { $types } peržiūrą ir toliau teikia kita programėlė.
    [many] Tipų { $types } peržiūrą ir toliau teikia kita programėlė.
   *[other] Tipų { $types } peržiūrą ir toliau teikia kita programėlė.
}
menu-item-open = Atidaryti naudojant BeeZip
menu-item-open-folder = Atidaryti kaip aplanką
menu-item-extract-here = Išskleisti čia
menu-item-extract-folder = Išskleisti į „a\“
menu-item-extract-to = Išskleisti į…
menu-item-test = Tikrinti archyvą
menu-item-close-folder = Uždaryti (atidarytame aplanke)
menu-item-add-zip = Įtraukti į „a.zip“
menu-item-add-bhive = Įtraukti į „a.bhive“
menu-item-add-7z = Įtraukti į „a.7z“
menu-item-add-tar-zst = Įtraukti į „a.tar.zst“
menu-item-compress-to = Suglaudinti į…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Norint atidaryti šį archyvą su jo slaptažodžiu, reikia { $need } GB atminties – daugiau nei pusės šio kompiuterio { $total } GB. Kol tai bus baigta, kitos programos gali veikti lėčiau.
memory-question-ask = Naudoti tiek atminties?
memory-use = Naudoti
memory-dont = Neatidaryti
update-store = Microsoft Store naujina šią BeeZip kopiją.
update-not-built = Ši BeeZip versija naujinimų neieško.
update-off = Naujinimų ieškojimas išjungtas parametruose.
update-portable = Nešiojamoji BeeZip kopija naujinimų nediegia: atsisiųskite naują versiją iš pranešimo juostos.
update-none = Nėra naujinimo, kurį būtų galima įdiegti: pirmiausia ieškokite naujinimų.
# { $error } is the updater's own message, in English.
update-download-failed = Nepavyko atsisiųsti { $version } versijos naujinimo: { $error }
update-install-failed = Nepavyko įdiegti { $version } versijos naujinimo: { $error }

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
duration-hours = { $h } val. { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Tema: { $theme }
# Beside the theme in use now.
palette-current = dabartinė

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatinė: UTF-8, kitaip Windows kodų puslapis
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, JAV (437)
encoding-cp850 = DOS, Vakarų Europos (850)
encoding-cp852 = DOS, Vidurio Europos (852)
encoding-cp866 = DOS, kirilica (866)
encoding-cp932 = Japonų, Shift-JIS (932)
encoding-euc-jp = Japonų, EUC-JP
encoding-cp936 = Supaprastintoji kinų, GBK (936)
encoding-gb18030 = Supaprastintoji kinų, GB18030
encoding-cp950 = Tradicinė kinų, Big5 (950)
encoding-cp949 = Korėjiečių (949)
encoding-cp874 = Tajų (874)
encoding-cp1250 = Windows, Vidurio Europos (1250)
encoding-cp1251 = Windows, kirilica (1251)
encoding-cp1252 = Windows, Vakarų Europos (1252)
encoding-cp1253 = Windows, graikų (1253)
encoding-cp1254 = Windows, turkų (1254)
encoding-cp1255 = Windows, hebrajų (1255)
encoding-cp1256 = Windows, arabų (1256)
encoding-cp1257 = Windows, Baltijos (1257)
encoding-cp1258 = Windows, vietnamiečių (1258)
encoding-koi8-r = Kirilica, KOI8-R
encoding-koi8-u = Kirilica, KOI8-U
encoding-iso-8859-1 = Lotynų-1 (ISO 8859-1)
encoding-iso-8859-2 = Lotynų-2 (ISO 8859-2)
encoding-iso-8859-5 = Kirilica (ISO 8859-5)
encoding-iso-8859-7 = Graikų (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Nepavyko perskaityti elemento { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [1] Vykdoma { $count } užduotis. Atšaukti ją ir išeiti?
    [one] Vykdoma { $count } užduotis. Atšaukti jas ir išeiti?
    [few] Vykdomos { $count } užduotys. Atšaukti jas ir išeiti?
    [many] Vykdoma { $count } užduoties. Atšaukti jas ir išeiti?
   *[other] Vykdoma { $count } užduočių. Atšaukti jas ir išeiti?
}
close-guard-close-question = { $count ->
    [1] Vykdoma { $count } užduotis. Atšaukti ją ir uždaryti?
    [one] Vykdoma { $count } užduotis. Atšaukti jas ir uždaryti?
    [few] Vykdomos { $count } užduotys. Atšaukti jas ir uždaryti?
    [many] Vykdoma { $count } užduoties. Atšaukti jas ir uždaryti?
   *[other] Vykdoma { $count } užduočių. Atšaukti jas ir uždaryti?
}
close-guard-quit = Atšaukti ir išeiti
close-guard-close = Atšaukti ir uždaryti
close-guard-keep-working = Tęsti darbą

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Skaitoma { $name }
job-adding = Įtraukiama { $name }
job-deleting = Naikinama { $name }
job-exporting = Eksportuojama { $name }
job-making = Kuriama { $name }

## Buttons many dialogs share.

dialog-done = Atlikta
dialog-cancel = Atšaukti
dialog-close = Uždaryti
dialog-browse = Naršyti…
dialog-dismiss = Atmesti

## A tab's name encoding.

encoding-as-settings = Kaip parametruose
encoding-hint = Pavadinimams, kuriuos archyvas saugo kaip baitus: zip be UTF-8 žymos ir tar archyvams. Jei pavadinimai atrodo netinkamai, pasirinkite kitą.
encoding-title = Pavadinimų koduotė: { $name }
encoding-read-as = Skaityti pavadinimus kaip

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Išjungta
recovery-amount-suggested = { $amount } (siūloma)
# { $run } is a size: "31.2 MiB".
recovery-mends = ištaiso iki { $places ->
    [one] { $places } pažeistos vietos
    [few] { $places } pažeistų vietų
    [many] { $places } pažeistos vietos
   *[other] { $places } pažeistų vietų
} arba { $run } iš eilės
recovery-mends-each-part = ištaiso iki { $places ->
    [one] { $places } pažeistos vietos
    [few] { $places } pažeistų vietų
    [many] { $places } pažeistos vietos
   *[other] { $places } pažeistų vietų
} arba { $run } iš eilės kiekvienoje iš { $parts ->
    [one] { $parts } jo dalies
    [few] { $parts } jo dalių
    [many] { $parts } jo dalies
   *[other] { $parts } jo dalių
}
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Atkūrimo duomenys neapima paskutinio keitimo: { $size } įrašė BeeZip versija, nepalaikanti atkūrimo duomenų.
recovery-no-damage = Atkūrimo duomenų apimamoje dalyje pažeidimų nėra.
recovery-damaged-own = Patys atkūrimo duomenys pažeisti { $count ->
    [one] { $count } vietoje
    [few] { $count } vietose
    [many] { $count } vietos
   *[other] { $count } vietų
}
recovery-damaged = Pažeista { $count ->
    [one] { $count } vietoje
    [few] { $count } vietose
    [many] { $count } vietos
   *[other] { $count } vietų
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; atkūrimo duomenys gali tai ištaisyti.
recovery-damage-too-much = { $where }: daugiau, nei ištaiso atkūrimo duomenys (iki { $places ->
    [one] { $places } vietos
    [few] { $places } vietų
    [many] { $places } vietos
   *[other] { $places } vietų
} arba { $run } iš eilės).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } pačių atkūrimo duomenų blokas
    [few] { $count } pačių atkūrimo duomenų blokai
    [many] { $count } pačių atkūrimo duomenų bloko
   *[other] { $count } pačių atkūrimo duomenų blokų
}
repair-places = { $count ->
    [one] { $count } pažeista vieta
    [few] { $count } pažeistos vietos
    [many] { $count } pažeistos vietos
   *[other] { $count } pažeistų vietų
} ({ $size })
repair-places-and-own = { $places } ir { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Archyvas { $name } ištaisytas vietoje; atkurta: { $rebuilt }
repair-mended-into = Archyvas { $name } ištaisytas ir įrašytas į { $out }; atkurta: { $rebuilt }
repair-couldnt-mend = Nepavyko ištaisyti archyvo { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } dalis, kurioje pažeidimų daugiau, nei ištaiso jos atkūrimo duomenys, palikta nepakeista
    [few] { $count } dalys, kuriose pažeidimų daugiau, nei ištaiso jų atkūrimo duomenys, paliktos nepakeistos
    [many] { $count } dalies, kuriose pažeidimų daugiau, nei ištaiso jų atkūrimo duomenys, palikta nepakeista
   *[other] { $count } dalių, kuriose pažeidimų daugiau, nei ištaiso jų atkūrimo duomenys, palikta nepakeista
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Archyvas { $name } grąžintas į { $version } versiją; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = archyvas { $name } grąžintas į { $version } versiją; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Archyvo { $name } taisyti nereikėjo: jo atkūrimo duomenys pažeidimų neranda
repair-not-needed = Archyvo { $name } taisyti nereikėjo

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Slaptažodis
slot-recovery-key = Atkūrimo raktas
slot-public-key = Viešasis raktas
slot-post-quantum-key = Postkvantinis viešasis raktas
slot-rsa-certificate = RSA sertifikatas
slot-ec-p256 = EC sertifikatas arba Šis kompiuteris (P-256)
slot-ec-p384 = EC sertifikatas (P-384)
slot-security-key = Saugos raktas arba Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Šis kompiuteris
way-security-key = Saugos raktas
way-ec-p256 = EC sertifikatas (P-256)

recipient-empty = Įklijuokite viešąjį raktą arba įveskite kontakto vardą.
recipient-private-key = Tai privatusis raktas: bet kas, kas jį turi, gali atidaryti tai, ką jis atidaro. Vietoj jo įklijuokite viešąjį raktą (age1…).
recipient-signing-key = Tai pasirašymo raktas (bzsig1…): juo tikrinami parašai, o archyvų jam šifruoti negalima.
recipient-unknown = Tai nei viešasis raktas (age1… ar age1pq1…), nei kontakto vardas.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (jūsų)

protection-only-here-this-pc = „Šis kompiuteris“ jį atidaro tik šiame kompiuteryje. Taip pat įtraukite slaptažodį, atkūrimo raktą, saugos raktą ar kieno nors raktą, kad jį būtų galima atidaryti kitur.
protection-only-here-hello = Windows Hello jį atidaro tik šiame kompiuteryje. Taip pat įtraukite slaptažodį, atkūrimo raktą, saugos raktą ar kieno nors raktą, kad jį būtų galima atidaryti kitur.
protection-only-here-both = „Šis kompiuteris“ ir Windows Hello jį atidaro tik šiame kompiuteryje. Taip pat įtraukite slaptažodį, atkūrimo raktą, saugos raktą ar kieno nors raktą, kad jį būtų galima atidaryti kitur.
protection-others-could-forge = Bet kas, galintis jį atidaryti, taip pat galėtų sukurti archyvą, kurį atidaro jūsų slaptažodis.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Atsparus kvantiniams kompiuteriams: visi prieigos būdai postkvantiniai.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Neatsparus kvantiniams kompiuteriams: { $names } naudoja klasikinius raktus.
    [few] Neatsparus kvantiniams kompiuteriams: { $names } naudoja klasikinius raktus.
    [many] Neatsparus kvantiniams kompiuteriams: { $names } naudoja klasikinius raktus.
   *[other] Neatsparus kvantiniams kompiuteriams: { $names } naudoja klasikinius raktus.
}

recovery-key-length = Atkūrimo raktą sudaro 48 skaitmenys, o šiame yra { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Grupėje { $group } ({ $digits }) yra klaida.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Apie { $bits ->
    [one] { $bits } bitą
    [few] { $bits } bitus
    [many] { $bits } bito
   *[other] { $bits } bitų
}: labai silpnas, atspėjamas akimirksniu.
strength-weak = Apie { $bits ->
    [one] { $bits } bitą
    [few] { $bits } bitus
    [many] { $bits } bito
   *[other] { $bits } bitų
}: silpnas. Saugiau – keturi ar daugiau atsitiktinių žodžių.
strength-good = Apie { $bits ->
    [one] { $bits } bitą
    [few] { $bits } bitus
    [many] { $bits } bito
   *[other] { $bits } bitų
}: geras.
strength-strong = Apie { $bits ->
    [one] { $bits } bitą
    [few] { $bits } bitus
    [many] { $bits } bito
   *[other] { $bits } bitų
}: stiprus.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Tikrinama Windows funkcija Projected File System
folders-turning-on-projfs = Įjungiama Windows funkcija Projected File System
folders-extracting-into = Archyvas { $name } išskleidžiamas į aplanką
folders-opening-as = Archyvas { $name } atidaromas kaip aplankas
folders-opening = Atidaroma { $name }
folders-closing = Uždaroma { $name }
folders-pick-title = Atidaryti kaip aplanką
folders-left-out-links = { $count ->
    [one] { $count } saitas
    [few] { $count } saitai
    [many] { $count } saito
   *[other] { $count } saitų
}
folders-left-out-names = { $count ->
    [one] { $count } pavadinimas, kurio Windows negali naudoti
    [few] { $count } pavadinimai, kurių Windows negali naudoti
    [many] { $count } pavadinimo, kurių Windows negali naudoti
   *[other] { $count } pavadinimų, kurių Windows negali naudoti
}
folders-left-out-unsafe = { $count ->
    [one] { $count } nesaugus kelias
    [few] { $count } nesaugūs keliai
    [many] { $count } nesaugaus kelio
   *[other] { $count } nesaugių kelių
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Nerodoma: { $list }
    [few] Nerodoma: { $list }
    [many] Nerodoma: { $list }
   *[other] Nerodoma: { $list }
}
folders-open-already = Jau buvo atidarytas: { $path }
folders-opened-copy = Kopija, išskleista į { $path }; „Uždaryti“ ją pašalina
folders-opened-in = Vieta: { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Archyvas { $name } atidarytas kaip kopija
folders-open-as-folder = Archyvas { $name } atidarytas kaip aplankas
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [1] { $whose ->
        [added] jūsų įtrauktas failas
        [changed] jūsų pakeistas failas
       *[both] jūsų įtrauktas arba pakeistas failas
    }
    [one] { $whose ->
        [added] { $count } jūsų įtrauktas failas
        [changed] { $count } jūsų pakeistas failas
       *[both] { $count } jūsų įtrauktas arba pakeistas failas
    }
    [few] { $whose ->
        [added] { $count } jūsų įtraukti failai
        [changed] { $count } jūsų pakeisti failai
       *[both] { $count } jūsų įtraukti arba pakeisti failai
    }
    [many] { $whose ->
        [added] { $count } jūsų įtraukto failo
        [changed] { $count } jūsų pakeisto failo
       *[both] { $count } jūsų įtraukto arba pakeisto failo
    }
   *[other] { $whose ->
        [added] { $count } jūsų įtrauktų failų
        [changed] { $count } jūsų pakeistų failų
       *[both] { $count } jūsų įtrauktų arba pakeistų failų
    }
}
# { $subject } is the phrase above.
folders-added-put = Į archyvą { $archive } įdėta: { $subject }
folders-added-moved = Perkelta į { $folder }: { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Perkelta į { $folder }, o ne į archyvą { $archive } ({ $why }): { $subject }
folders-added-deleted = Panaikinta: { $subject }
folders-closed = Uždaryta: { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Uždaryta: { $name }. { $line }
folders-closed-unchanged = Uždaryta: { $name }, bet archyvas nepasikeitė
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Šiame aplanke yra { $count } jūsų įtrauktas failas. Uždarant aplankas pašalinamas.
        [changed] Šiame aplanke yra { $count } jūsų pakeistas failas. Uždarant aplankas pašalinamas.
       *[both] Šiame aplanke yra { $count } jūsų įtrauktas arba pakeistas failas. Uždarant aplankas pašalinamas.
    }
    [few] { $whose ->
        [added] Šiame aplanke yra { $count } jūsų įtraukti failai. Uždarant aplankas pašalinamas.
        [changed] Šiame aplanke yra { $count } jūsų pakeisti failai. Uždarant aplankas pašalinamas.
       *[both] Šiame aplanke yra { $count } jūsų įtraukti arba pakeisti failai. Uždarant aplankas pašalinamas.
    }
    [many] { $whose ->
        [added] Šiame aplanke yra { $count } jūsų įtraukto failo. Uždarant aplankas pašalinamas.
        [changed] Šiame aplanke yra { $count } jūsų pakeisto failo. Uždarant aplankas pašalinamas.
       *[both] Šiame aplanke yra { $count } jūsų įtraukto arba pakeisto failo. Uždarant aplankas pašalinamas.
    }
   *[other] { $whose ->
        [added] Šiame aplanke yra { $count } jūsų įtrauktų failų. Uždarant aplankas pašalinamas.
        [changed] Šiame aplanke yra { $count } jūsų pakeistų failų. Uždarant aplankas pašalinamas.
       *[both] Šiame aplanke yra { $count } jūsų įtrauktų arba pakeistų failų. Uždarant aplankas pašalinamas.
    }
}
folders-item-changed = { $name } (pakeistas)
folders-item-gone = { $name } (nebėra)
folders-close-title = Uždaryti aplanką
folders-none-open = Nė vienas archyvas neatidarytas kaip aplankas.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Aplankas { $name } liko atidarytas, kai paskutinį kartą sustojo BeeZip arba Windows, ir dabar yra uždarytas. Jūsų įtraukti arba pakeisti failai yra čia: { $where }.
folders-cleaned-several = { $count ->
    [one] { $count } aplankas liko atidarytas, kai paskutinį kartą sustojo BeeZip arba Windows, ir dabar yra uždarytas. Jūsų įtraukti arba pakeisti failai yra čia: { $where }.
    [few] { $count } aplankai liko atidaryti, kai paskutinį kartą sustojo BeeZip arba Windows, ir dabar yra uždaryti. Jūsų įtraukti arba pakeisti failai yra čia: { $where }.
    [many] { $count } aplanko liko atidaryta, kai paskutinį kartą sustojo BeeZip arba Windows, ir dabar yra uždaryta. Jūsų įtraukti arba pakeisti failai yra čia: { $where }.
   *[other] { $count } aplankų liko atidaryta, kai paskutinį kartą sustojo BeeZip arba Windows, ir dabar yra uždaryta. Jūsų įtraukti arba pakeisti failai yra čia: { $where }.
}
folders-cleaned-one = Aplankas liko atidarytas, kai paskutinį kartą sustojo BeeZip arba Windows, ir dabar yra uždarytas. Jūsų įtraukti arba pakeisti failai yra čia: { $where }.
folders-kept-title = Jūsų įtraukti arba pakeisti failai išsaugoti

job-extracting = Išskleidžiama { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Išskleidžiama { $what } iš archyvo { $name }
job-extracting-items-from = { $count ->
    [one] Išskleidžiamas { $count } elementas iš archyvo { $name }
    [few] Išskleidžiami { $count } elementai iš archyvo { $name }
    [many] Išskleidžiama { $count } elemento iš archyvo { $name }
   *[other] Išskleidžiama { $count } elementų iš archyvo { $name }
}
job-measuring = Matuojamas archyvo { $name } dydis

## Dragging files out of an archive into Explorer.

drag-failed = Vilkimas iš archyvo
drag-changed-since-signed = Archyvas pakeistas po to, kai buvo pasirašytas, todėl jo failų nuvilkti negalima: jei vis tiek jų norite, išskleiskite juos iš čia.
drag-too-big = Tai { $size } – daugiau nei { $cap }, kiek leidžia vilkimas: Failų naršyklė nereaguotų, kol viskas būtų išskleista. Geriau išskleiskite iš čia.

## Unlocking an encrypted archive.

unlock-kept = BeeZip laiko šį archyvą atrakintą, kol uždarysite jo skirtuką, ir niekada neįrašo to, ką įvedate.

job-opening = Atidaroma { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Atnaujinama { $what } archyve { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip pasirašymo raktas (ML-DSA-65 ir Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = BeeZip nežinomas algoritmas
# Whom a signature is from, inside the lines below.
signer-you = { $name } (jūs)
signer-expired = { $name }, kurio sertifikato galiojimas baigėsi
signer-revoked = { $name }, kurio sertifikatas atšauktas
signer-unknown = nežinomas pasirašiusysis
signer-own-key = { $name } (jūsų pasirašymo raktas)
signer-certificate = { $subject } (sertifikatas)
signatures-changed = Pakeista po pasirašymo
signatures-unchecked = { $count ->
    [1] Pasirašyta, bet parašo nepavyko patikrinti
    [one] Pasirašyta, bet parašų nepavyko patikrinti
    [few] Pasirašyta, bet parašų nepavyko patikrinti
    [many] Pasirašyta, bet parašų nepavyko patikrinti
   *[other] Pasirašyta, bet parašų nepavyko patikrinti
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Pasirašė { $signers }
signatures-signed-by-unchecked = { $count ->
    [one] Pasirašė { $signers }; dar { $count } parašo nepavyko patikrinti
    [few] Pasirašė { $signers }; dar { $count } parašų nepavyko patikrinti
    [many] Pasirašė { $signers }; dar { $count } parašo nepavyko patikrinti
   *[other] Pasirašė { $signers }; dar { $count } parašų nepavyko patikrinti
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] Jo parašas taip pat pašalinamas. Tada BeeZip pasiūlo vėl jį pasirašyti jūsų raktu { $keys }.
    [one] Jo { $count } parašas taip pat pašalinamas. Tada BeeZip pasiūlo vėl jį pasirašyti jūsų raktu { $keys }.
    [few] Jo { $count } parašai taip pat pašalinami. Tada BeeZip pasiūlo vėl jį pasirašyti jūsų raktu { $keys }.
    [many] Jo { $count } parašo taip pat pašalinama. Tada BeeZip pasiūlo vėl jį pasirašyti jūsų raktu { $keys }.
   *[other] Jo { $count } parašų taip pat pašalinama. Tada BeeZip pasiūlo vėl jį pasirašyti jūsų raktu { $keys }.
}
signatures-dropped = { $count ->
    [1] Jo parašas taip pat pašalinamas: vėl jį pasirašyti gali tik pasirašiusysis.
    [one] Jo { $count } parašas taip pat pašalinamas: vėl jį pasirašyti gali tik pasirašiusieji.
    [few] Jo { $count } parašai taip pat pašalinami: vėl jį pasirašyti gali tik pasirašiusieji.
    [many] Jo { $count } parašo taip pat pašalinama: vėl jį pasirašyti gali tik pasirašiusieji.
   *[other] Jo { $count } parašų taip pat pašalinama: vėl jį pasirašyti gali tik pasirašiusieji.
}

keys-reading = Skaitomi jūsų raktai
certificates-reading = Skaitomi jūsų sertifikatai
certificate-expired-warning = jo sertifikato galiojimas baigėsi, tačiau tai netrukdo jam atidaryti archyvo
certificate-untrusted-warning = sistema nepasitiki jo sertifikatu, tačiau tai netrukdo jam atidaryti archyvo

## Changing an archive.

edit-earlier-version = Ankstesnė versija yra tik skaitoma.
edit-reading = Skaitomas archyvas…
delete-question-one = Naikinti { $name } iš archyvo { $archive }?
delete-question = { $count ->
    [one] Naikinti { $count } elementą iš archyvo { $archive }?
    [few] Naikinti { $count } elementus iš archyvo { $archive }?
    [many] Naikinti { $count } elemento iš archyvo { $archive }?
   *[other] Naikinti { $count } elementų iš archyvo { $archive }?
}
rename-empty = Pavadinimas negali būti tuščias.
rename-separator = Pavadinime negali būti / ar \.
rename-dots = Pavadinimas negali būti { $name }.

## The Open dialog's file types.

filter-archives = Archyvai
filter-all-files = Visi failai

## The main window.

app-not-archive = { $name } nėra archyvas
app-not-archive-pack = BeeZip gali jį supakuoti į naują archyvą: numeskite jį ant lango.
app-open-title = Atidaryti archyvą
app-opening = Atidaroma
app-update-title = Atnaujinti iš aplanko
app-recovery-data-title = Įtraukti atkūrimo duomenis
app-recovery-data-not-now = Į archyvą { $name } dabar negalima įtraukti atkūrimo duomenų.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Atkūrimo duomenų gali turėti tik .bhive; archyvo { $name } formatas – { $format }.
app-still-reading = Archyvas { $name } dar skaitomas.
app-protection-title = Kas gali atidaryti
app-protection-earlier = { $name } yra ankstesnė versija: keiskite, kas gali atidaryti archyvą, paties archyvo skirtuke.
app-protection-not-encrypted = { $name } nėra šifruotas .bhive: jame nėra prieigos būdų, kuriuos būtų galima keisti.
app-sign-title = Pasirašyti
app-sign-not-now = Archyvo { $name } dabar pasirašyti negalima.
app-sign-only-bhive = Pasirašyti galima tik .bhive; archyvo { $name } formatas – { $format }.
app-drop-cant-edit = Archyvo { $name } redaguoti negalima: numeskite, kad supakuotumėte failus į naują archyvą
app-drop-add = Numeskite, kad įtrauktumėte į archyvą { $name }
app-drop-open = Numeskite archyvą, kad jį atidarytumėte, arba failus, kad juos supakuotumėte

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Atidaryti archyvą…
palette-open-as-folder = Atidaryti archyvą kaip aplanką…
palette-new = Naujas archyvas…
palette-extract = Išskleisti { $name }…
palette-test = Tikrinti { $name }
palette-open-folder = Atidaryti { $name } kaip aplanką
palette-add-files = Įtraukti failus į { $name }…
palette-add-folder = Įtraukti aplanką į { $name }…
palette-update = Atnaujinti { $name } iš aplanko…
palette-rename = Pervardyti archyve { $name }
palette-delete = Naikinti pažymėtus elementus iš { $name }
palette-convert = Konvertuoti { $name }…
palette-info = Informacija apie { $name }
palette-encoding = Pavadinimų koduotė: { $name }…
palette-protection = Kas gali atidaryti { $name }…
palette-sign = Pasirašyti { $name }…
palette-recovery-data = Įtraukti atkūrimo duomenis į { $name }…
palette-repair = Taisyti { $name }…
palette-close = Uždaryti { $name }
palette-bench = Kodekų našumo testas…
palette-settings = Parametrai…
palette-about = Apie BeeZip

job-testing = Tikrinama { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Įtraukti failus į { $name }
browser-pick-folder-title = Įtraukti aplanką į { $name }
browser-test-damaged = Archyvas { $name } pažeistas
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Visus įrašus vis dar galima perskaityti.
browser-test-ok = Archyvas { $name } tvarkingas
browser-test-checked = { $count ->
    [one] Patikrinta: { $count } įrašas, { $size }.
    [few] Patikrinta: { $count } įrašai, { $size }.
    [many] Patikrinta: { $count } įrašo, { $size }.
   *[other] Patikrinta: { $count } įrašų, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Kelias
browser-up = Vienu aplanku aukštyn
browser-up-title = Vienu aplanku aukštyn (Backspace)
browser-listing-cancelled = Turinio skaitymas atšauktas.
browser-couldnt-open = Nepavyko atidaryti { $name }
browser-list-again = Skaityti iš naujo
browser-open-left = Atidaryti tai, kas liko
browser-open-left-hint = Šio archyvo pabaigos nėra. BeeZip vis tiek gali išvardyti ir išskleisti esamoje dalyje esančius failus.
browser-opening = Atidaroma { $name }…
browser-extract-title = Išskleisti (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Išskleisti { $count } elementą
    [few] Išskleisti { $count } elementus
    [many] Išskleisti { $count } elemento
   *[other] Išskleisti { $count } elementų
}
browser-extract-all = Išskleisti viską
browser-test-title = Tikrinti archyvo vientisumą
browser-test = Tikrinti
browser-open-folder = Atidaryti kaip aplanką
browser-open-folder-title = Atidaryti kaip aplanką: Failų naršyklė rodo archyvo failus, ir juos gali atidaryti bet kuri programa
browser-info = Archyvo informacija
browser-add-files = Įtraukti failus…
browser-add-folder = Įtraukti aplanką…
browser-update = Atnaujinti iš aplanko…
browser-rename = Pervardyti
browser-rename-title = Pervardyti (F2)
browser-delete = Naikinti
browser-delete-title = Naikinti (Del)
browser-convert = Konvertuoti…
browser-convert-title = Konvertuoti į kitą formatą…
browser-sign = Pasirašyti…
browser-sign-title = Pasirašyti arba pašalinti parašus…
browser-resize-tree = Keisti aplankų medžio dydį
browser-resize-preview = Keisti peržiūros dydį
browser-items = { $count ->
    [one] { $count } elementas
    [few] { $count } elementai
    [many] { $count } elemento
   *[other] { $count } elementų
}
browser-selected = Pažymėta: { $count }
browser-version-of = Versija { $version } iš { $versions }, tik skaitoma
browser-version = Versija { $version }, tik skaitoma
browser-cut-short = Paskutinis keitimas buvo nutrauktas
browser-missing-volumes = Ne visi tomai yra čia
browser-short-volumes = Ne visi tomai yra pilni
browser-incomplete = Nepilnas: rodoma tai, kas liko
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Negalima redaguoti: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, suglaudinta į { $packed }{ $encrypted ->
    [yes] , šifruotas
   *[no] { "" }
}{ $solid ->
    [yes] , ištisinis
   *[no] { "" }
}

job-listing = Skaitomas archyvo { $name } turinys
job-compacting = Sutankinama { $name }
job-repairing = Taisoma { $name }
job-reading-versions = Skaitomos archyvo { $name } versijos

## An archive's info.

info-reading = Skaitoma…
info-format = Formatas
info-version = Versija
# After the version: "3 of 5, read-only".
info-read-only = , tik skaitoma
info-levels = Lygiai
info-entries = Įrašai
info-entries-value = { $entries }: { $files ->
    [one] { $files } failas
    [few] { $files } failai
    [many] { $files } failo
   *[other] { $files } failų
}, { $dirs ->
    [one] { $dirs } aplankas
    [few] { $dirs } aplankai
    [many] { $dirs } aplanko
   *[other] { $dirs } aplankų
}, { $links ->
    [one] { $links } saitas
    [few] { $links } saitai
    [many] { $links } saito
   *[other] { $links } saitų
}
info-size = Dydis
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, suglaudinta į { $packed } ({ $ratio })
info-methods = Metodai
info-encryption = Šifravimas
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nėra
info-encryption-some = Kai kurie įrašai{ $names ->
    [yes] , įskaitant pavadinimus
   *[no] { "" }
}
info-encryption-all = Visi įrašai{ $names ->
    [yes] , įskaitant pavadinimus
   *[no] { "" }
}
info-solid = Ištisinis
info-solid-blocks = { $solid ->
    [yes] Taip
   *[no] Ne
} ({ $count ->
    [one] { $count } blokas
    [few] { $count } blokai
    [many] { $count } bloko
   *[other] { $count } blokų
})
info-yes = Taip
info-no = Ne
info-sfx = Savaime išsiskleidžiantis
info-volumes = Tomai
info-missing-volumes = Trūkstami tomai
info-missing-volumes-hint = Failų, kurių bent dalis baitų yra juose, išskleisti negalima. Kitus galima.
info-short-volumes = Nukirsti tomai
info-short-volumes-hint = Failų, kurių bent dalis baitų yra po šių tomų pabaigos, išskleisti negalima. Kitus galima.
info-locked = Užrakintas
info-locked-value = Taip, nuo pakeitimų
info-recovery-record = Atkūrimo įrašas
info-comment = Komentaras
info-note = Pastaba

## A .bhive's versions, in its info.

versions-of = { $version } iš { $versions }
versions-repair-question = Taisyti archyvą { $name }?
versions-repair-body = Jo keitimas buvo nutrauktas. BeeZip grąžina jį į { $version } versiją – paskutinę užbaigtą, tokią, kokia ji buvo prieš tą keitimą. Tai, ką keitimas įrašė, prarandama.
versions-repair-body-size = Jo keitimas buvo nutrauktas. BeeZip grąžina jį į { $version } versiją – paskutinę užbaigtą, tokią, kokia ji buvo prieš tą keitimą. Tai, ką keitimas įrašė ({ $size }), prarandama.
versions-repair = Taisyti
versions-repair-button = Taisyti…
versions-cut-short = Archyvo { $name } keitimas buvo nutrauktas.
versions-cut-short-shown = BeeZip rodo { $version } versiją – paskutinę užbaigtą. Po jos keitimo paliktus { $size } galima pašalinti.
versions-cut-short-shown-earlier = BeeZip rodo { $version } versiją – paskutinę užbaigtą. Po jos keitimo paliktus { $size } galima pašalinti. Norėdami jį pataisyti, atidarykite paties archyvo skirtuką.
versions-title = Versijos
versions-description = Kiekvienas keitimas papildo failą ir išsaugo ankstesnę versiją, kurią galima atidaryti tik skaitymui, kol archyvas bus sutankintas.
versions-written = Įrašyta
versions-signed = Pasirašyta
versions-open = Atidaryti
versions-current = (dabartinė)
versions-not-recorded = Neužfiksuota
versions-shown-here = Rodoma čia
versions-open-current = Atidaryti dabartinę versiją
versions-open-version = Atidaryti { $version } versiją
versions-open-version-title = Atidaryti { $version } versiją tik skaitymui, skirtuke
versions-earlier-use = Ankstesnės versijos užima
versions-compact = Sutankinti…
compact-title = Sutankinti archyvą { $name }?
compact-description = BeeZip įrašo jį iš naujo be to, ką naudoja tik ankstesnės versijos. Neišsaugotų versijų paskui atidaryti nebus galima.
compact-description-size = BeeZip įrašo jį iš naujo be to, ką naudoja tik ankstesnės versijos ({ $size }, jei neišsaugoma nė viena). Neišsaugotų versijų paskui atidaryti nebus galima.
compact = Sutankinti
compact-keep = Kiek ankstesnių versijų išsaugoti
compact-keep-none = Lieka tik dabartinė versija.
compact-keep-some = { $count ->
    [1] Lieka dabartinė versija ir viena ankstesnė.
    [one] Lieka dabartinė versija ir { $count } ankstesnė.
    [few] Lieka dabartinė versija ir { $count } ankstesnės.
    [many] Lieka dabartinė versija ir { $count } ankstesnės.
   *[other] Lieka dabartinė versija ir { $count } ankstesnių.
}
compact-recovery-own = Palikti esamus: { $amount }
compact-recovery-none = Nėra, kaip dabar
compact-recovery-off = Išjungta: neįtraukti
compact-recovery-off-hint = Sutankintas archyvas jų neturės.
compact-recovery-own-hint = Vienas blokas visam sutankintam archyvui, esamu kiekiu.

## The tab strip.

tabs-label = Atidaryti archyvai
tabs-open = Atidaryti
tabs-open-title = Atidaryti archyvą (Ctrl+O)
tabs-new = Naujas archyvas
tabs-new-title = Naujas archyvas (Ctrl+N)
tabs-commands = Komandos
tabs-commands-title = Visos komandos (Ctrl+K)

## The entry list's columns.

column-name = Pavadinimas
column-size = Dydis
column-packed = Suglaudinta
column-modified = Modifikuota
column-method = Metodas
column-crc = CRC
column-encrypted = Šifruota
column-name-sort = Rikiuoti pagal pavadinimą
column-size-sort = Rikiuoti pagal dydį
column-packed-sort = Rikiuoti pagal suglaudintą dydį
column-modified-sort = Rikiuoti pagal modifikavimo datą
column-method-sort = Rikiuoti pagal metodą
column-crc-sort = Rikiuoti pagal CRC
column-encrypted-sort = Rikiuoti pagal šifravimą
# { $share } is a percentage: "36%".
entries-packed-share = { $share } pradinio dydžio
entries-loading = Įkeliama

## The folder tree.

tree-label = Aplankai
tree-open = Išplėsti { $name }
tree-close = Sutraukti { $name }
tree-failed = Nepavyko pateikti šio aplanko turinio.

job-planning = Planuojama { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Kaip parametruose: { $value }

## The extract dialog.

extract-title = Išskleisti { $name }
extract = Išskleisti
extract-to-title = Išskleisti į
extract-show-plan = Rodyti planą
extract-changed-since-signed = Archyvas { $name } pakeistas po pasirašymo: tai, ką išskleisite, gali būti ne tai, ką sukūrė pasirašiusysis.
extract-anyway = Vis tiek išskleisti
extract-destination = Paskirties vieta
extract-smart = Į aplanką, pavadintą archyvo vardu, jei jame yra daugiau nei vienas elementas
extract-all-entries = Visi įrašai
extract-selected-none = Pažymėti įrašai (nepažymėtas nė vienas)
extract-selected = Pažymėti įrašai ({ $count })
extract-existing = Esami failai
extract-overwrite-ask = Klausti kiekvieną kartą
extract-overwrite-always = Pakeisti
extract-overwrite-newer = Pakeisti, jei archyve esanti kopija naujesnė
extract-overwrite-rename = Palikti abu (pervardyti naująjį)
extract-overwrite-never = Praleisti
extract-password-hint = Tik šifruotiems įrašams.
extract-strip = Atmesti aplankus
extract-strip-hint = Iš kiekvieno kelio pašalinti tiek pradinių aplankų.
extract-links = Kurti simbolinius saitus, kurie lieka paskirties vietoje
extract-plan-empty = Nebūtų išskleista nieko.
extract-plan = { $count ->
    [one] Būtų įrašytas { $count } įrašas:
    [few] Būtų įrašyti { $count } įrašai:
    [many] Būtų įrašyta { $count } įrašo:
   *[other] Būtų įrašyta { $count } įrašų:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (praleista: { $why })

job-converting = Konvertuojama { $name } į { $output }
job-creating = Kuriama { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Nėra
level-name-fast = Greitas
level-name-balanced = Subalansuotas
level-name-high = Aukštas
level-name-max = Didžiausias
level-note-none = Be glaudinimo
level-note-fast = zstd 3: greičiausias
level-note-balanced = zstd 6: greitas ir mažas
level-note-high = LZMA2: mažesnis, daug lėtesnis
level-note-max = LZMA2: mažiausias, lėčiausias
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } – greičiausias, { $max } – mažiausias
# { $value } is a level, or a level's name.
create-default = Numatytasis: { $value }.
create-default-configured = Numatytasis: { $value }, pagal parametrus.
create-recovery-hint = Leidžia „Taisyti“ atkurti pažeistas archyvo dalis baitas į baitą.
create-recovery-hint-off = Leidžia „Taisyti“ atkurti pažeistas archyvo dalis baitas į baitą. Pagal numatytuosius parametrus išjungta.
create-recovery-hint-configured = Leidžia „Taisyti“ atkurti pažeistas archyvo dalis baitas į baitą. Numatytasis kiekis: { $amount }, pagal parametrus.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } ({ $version } versija)
convert-keep-ways = Išsaugoti, kas gali jį atidaryti
convert-keep-ways-count = { $count ->
    [one] Išsaugoti, kas gali jį atidaryti: jo { $count } prieigos būdą
    [few] Išsaugoti, kas gali jį atidaryti: jo { $count } prieigos būdus
    [many] Išsaugoti, kas gali jį atidaryti: jo { $count } prieigos būdo
   *[other] Išsaugoti, kas gali jį atidaryti: jo { $count } prieigos būdų
}
create-no-inputs = Įtraukite failų arba aplankų, kuriuos norite supakuoti.
create-no-output = Pasirinkite, kur jį įrašyti.
convert-drops-encryption-password = Archyvas { $name } šifruotas: nustatykite naujam archyvui slaptažodį arba įrašykite jo įrašus be slaptažodžio.
convert-drops-encryption-way = Archyvas { $name } šifruotas: suteikite naujam archyvui prieigos būdą arba įrašykite jo įrašus nešifruotus.
convert-drops-encryption-format = Archyvas { $name } šifruotas, o { $format } formato šifruoti negalima: įrašykite jo įrašus be slaptažodžio arba pasirinkite kitą formatą.
create-weaker-zip = Zip šifravimas palieka matomus pavadinimus, dydžius ir datas, o jo slaptažodžius greita spėlioti. .bhive paslepia viską, o kiekvienas spėjimas užtrunka.
create-weaker-7z = 7z šifravimas nepastebi pakeistų baitų, o jo slaptažodžius greičiau spėlioti. .bhive paslepia viską, o kiekvienas spėjimas užtrunka.
create-use-bhive = Naudoti .bhive
inputs-add-files-title = Įtraukti failus
inputs-add-folders-title = Įtraukti aplankus
inputs-label = Failai ir aplankai
inputs-list = Įvesties elementai
inputs-empty = Įtraukite failų ar aplankų arba numeskite juos čia.
inputs-remove = Pašalinti { $name }
convert-title = Konvertuoti { $name }
convert = Konvertuoti
create = Kurti
create-instead = Vietoj to failai patenka į naują archyvą.
convert-source = Šaltinis
create-save-as = Įrašyti kaip
create-level = Lygis
create-solid = Glaudinti failus kartu: mažesnis dydis, bet vieną failą perskaityti lėčiau
create-threads-hint = Tuščia – naudojamas konfigūracijos parametras; 0 – po vieną kiekvienam branduoliui.
create-password-hint = Palikite tuščią, jei nenorite šifruoti.
create-zipcrypto = ZipCrypto (silpnas, senoms priemonėms)
create-encrypt-names = Šifruoti ir failų pavadinimus
convert-who-can-open = Kas gali jį atidaryti
convert-keeps-ways-hint = Naujas archyvas atidaromas taip pat, kaip { $name }. Vėliau tai galima pakeisti per „Kas gali atidaryti“.
convert-new-ways = Nauji prieigos būdai, pasirinkti toliau
convert-decrypt = Įrašyti archyvo { $name } šifruotus įrašus be slaptažodžio
convert-or-password = Arba nustatykite naujam archyvui slaptažodį aukščiau.
convert-or-way = Arba suteikite naujam archyvui prieigos būdą aukščiau.
convert-cant-encrypt = { $format } formato šifruoti negalima.
create-volumes = Skaidyti į tomus
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Dydis, pvz., 100m, 4g ar 700MB. Tuščia – vienas failas.
create-volumes-none = Nėra
create-exclude = Neįtraukti
create-exclude-hint = Po vieną šabloną eilutėje, pvz., *.tmp ar node_modules.

job-adding-to = Įtraukiama į { $name }
job-checking = Tikrinama { $name }
job-updating = Atnaujinama { $name }

## Adding files to an archive.

edit-overwrite-ask = Klausti kiekvieną kartą
edit-overwrite-always = Pakeisti archyvo įrašą
edit-overwrite-newer = Pakeisti, jei failas naujesnis
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Palikti abu, įtraukiant naująjį kaip „pavadinimas (1)“
edit-overwrite-never = Praleisti failą
add-no-inputs = Įtraukite failų arba aplankų, kuriuos norite į jį įdėti.
add-password-names = Įveskite archyvo slaptažodį: jo pavadinimai šifruoti.
add-password-new = Įveskite naujų failų slaptažodį arba jų nešifruokite.
add-names-encrypted-hint = Archyvo pavadinimai šifruoti, todėl nauji failai gauna jo slaptažodį.
add-unencrypted-hint = Nauji failai įtraukiami nešifruoti, šalia šifruotų.
add-encrypt = Šifruoti naujus failus
add-title = Įtraukti į { $name }
add = Įtraukti
add-into = Į aplanką
add-into-hint = Aplankas archyvo viduje; tuščia – viršutinis lygis. Jei jo nėra, jis sukuriamas.
add-into-top = Archyvo viršutinis lygis
add-already-there = Jau yra
add-already-there-hint = Kai archyve yra įrašas su failo keliu.
add-method-hint = Naujiems failams.
add-level-whole = Visas archyvas iš naujo suglaudinamas šiuo lygiu.
add-level-own = Paties archyvo lygis, { $level }.
add-protection = Apsauga
add-protection-hint = Nauji failai šifruojami kaip ir kiti, ir juos atidaro tie patys prieigos būdai. Norėdami pakeisti, kas gali jį atidaryti, naudokite „Kas gali atidaryti“.
add-drops-signatures = { $count ->
    [1] Įtraukimas pakeičia jo turinį, todėl jo parašas pašalinamas. Vėl pasirašykite čia.
    [one] Įtraukimas pakeičia jo turinį, todėl jo { $count } parašas pašalinamas. Vėl pasirašykite čia.
    [few] Įtraukimas pakeičia jo turinį, todėl jo { $count } parašai pašalinami. Vėl pasirašykite čia.
    [many] Įtraukimas pakeičia jo turinį, todėl jo { $count } parašo pašalinama. Vėl pasirašykite čia.
   *[other] Įtraukimas pakeičia jo turinį, todėl jo { $count } parašų pašalinama. Vėl pasirašykite čia.
}
add-sign-hint = Pasirašyti archyvą, kai failai bus įtraukti.

## Updating an archive from a folder.

update-title = Atnaujinti archyvą { $name } iš aplanko
update-no-folder = Pasirinkite aplanką, iš kurio jį atnaujinti.
update-nothing = Nėra ką atnaujinti: archyvas atitinka aplanką.
update-new = Nauja
update-changed = Pakeista
update-unchanged = Nepakeista
update-gone = Nebėra
update-description = Nauji failai įtraukiami, o pakeisti – pakeičiami. Likusi archyvo dalis nekeičiama.
update = Atnaujinti
update-folder = Aplankas
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Jo failai archyve yra aplanke { $path }/, kaip juos saugo „Įtraukti aplanką“.
update-folder-placeholder = Aplankas diske
update-into-hint = Aplankas archyvo viduje, į kurį jis buvo įtrauktas; tuščia – viršutinis lygis.
update-changes = Pakeitimai
update-remove = Pašalinti failus, kurių nebėra
update-content = Lyginti turinį (lėčiau)
update-content-hint = Failas, kurio baitai skiriasi, laikomas pakeistu.
update-time-hint = Failas, kurio dydis ar modifikavimo laikas skiriasi, laikomas pakeistu.
update-protection-hint = Nauji failai šifruojami kaip ir kiti, ir juos atidaro tie patys prieigos būdai.
update-drops-signatures = { $count ->
    [1] Atnaujinimas pakeičia jo turinį, todėl jo parašas pašalinamas. Vėl pasirašykite čia.
    [one] Atnaujinimas pakeičia jo turinį, todėl jo { $count } parašas pašalinamas. Vėl pasirašykite čia.
    [few] Atnaujinimas pakeičia jo turinį, todėl jo { $count } parašai pašalinami. Vėl pasirašykite čia.
    [many] Atnaujinimas pakeičia jo turinį, todėl jo { $count } parašo pašalinama. Vėl pasirašykite čia.
   *[other] Atnaujinimas pakeičia jo turinį, todėl jo { $count } parašų pašalinama. Vėl pasirašykite čia.
}
update-sign-hint = Pasirašyti archyvą, kai jis bus atnaujintas.
update-plan = Kas pasikeistų
update-checking = Tikrinama { $name }…
update-more = { $count ->
    [one] Dar { $count } pakeitimas
    [few] Dar { $count } pakeitimai
    [many] Dar { $count } pakeitimo
   *[other] Dar { $count } pakeitimų
}

job-deleting-from = Naikinama iš archyvo { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Pervardijama { $what } archyve { $name }

sign-again-deleting = Naikinant buvo pašalinti jo parašai. Pasirašyti vėl?
sign-again-renaming = Pervardijant buvo pašalinti jo parašai. Pasirašyti vėl?
delete-cant-undo = Šio veiksmo anuliuoti negalima.
rename-question = Pervardyti { $from } į { $to }?
rename-new-name = Naujas elemento { $name } pavadinimas

## A file opened from an archive and changed in its app.

changed-title = Failas { $name } pakeistas
changed-question = Atnaujinti jį archyve { $name }?

## A program opened from an archive.

run-title = Paleisti { $name } iš archyvo { $archive }?
run-description = Programos iš archyvų gali pakenkti jūsų kompiuteriui. Windows pirmiausia ją patikrina, kaip ir atsisiųstą failą.
run = Paleisti

folders-list = Atidaryti aplankai
folders-heading = Atidaryti kaip aplankai
folders-copy-of = Archyvo { $archive } kopija
folders-open-name = Atidaryti { $name }
folders-open-in-explorer = Atidaryti { $path } Failų naršyklėje
folders-open = Atidaryti
folders-close-name = Uždaryti { $name }
folders-close-hint = Uždaryti: aplankas pašalinamas
folders-closing-busy = Uždaroma…
folders-offer-title = Atidaryti { $name } kaip aplanką
folders-offer-description = Windows gali rodyti archyvus kaip aplankus naudodama Projected File System – pasirinktinę funkciją. Įjungti ją? (Windows paprašys leidimo.)
folders-extract-instead = Išskleisti vietoj to
folders-turn-on = Įjungti
folders-offer-note = „Išskleisti vietoj to“ įdeda archyvo kopiją į aplanką: ji užima vietos diske, o „Uždaryti“ ją pašalina.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Pirmiausia reikia iš naujo paleisti Windows
folders-no-projfs-restart = Funkcija Projected File System įjungta ir rodys archyvus kaip aplankus, kai Windows bus paleista iš naujo. BeeZip gali vietoj to išskleisti archyvo { $name } kopiją į aplanką.
folders-no-projfs-declined-title = Funkcija Projected File System nebuvo įjungta
folders-no-projfs-declined = Windows negavo leidimo ją įjungti. BeeZip gali vietoj to išskleisti archyvo { $name } kopiją į aplanką.
folders-no-projfs-unsupported-title = Ši Windows versija negali rodyti archyvų kaip aplankų
folders-no-projfs-unsupported = Funkcija Projected File System čia nepasiekiama. BeeZip gali vietoj to išskleisti archyvo { $name } kopiją į aplanką.
folders-no-projfs-failed-title = Nepavyko naudoti funkcijos Projected File System
folders-no-projfs-failed = BeeZip gali vietoj to išskleisti archyvo { $name } kopiją į aplanką.
folders-copy-note = Kopija užima vietos diske, o „Uždaryti“ ją pašalina.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = archyvą
folders-move-title = Pasirinkite, kur perkelti failus iš { $name }
folders-close-question = Uždaryti { $name }?
folders-keep = Palikti
folders-put = Įdėti į archyvą
folders-move = Perkelti…
folders-your-files = Jūsų failai
folders-more = ir dar { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [1] „Palikti“ įdeda jį į „{ $folder }“, šalia aplanko. „Perkelti…“ įdeda jį į jūsų pasirinktą aplanką.
    [one] „Palikti“ įdeda juos į „{ $folder }“, šalia aplanko. „Perkelti…“ įdeda juos į jūsų pasirinktą aplanką.
    [few] „Palikti“ įdeda juos į „{ $folder }“, šalia aplanko. „Perkelti…“ įdeda juos į jūsų pasirinktą aplanką.
    [many] „Palikti“ įdeda juos į „{ $folder }“, šalia aplanko. „Perkelti…“ įdeda juos į jūsų pasirinktą aplanką.
   *[other] „Palikti“ įdeda juos į „{ $folder }“, šalia aplanko. „Perkelti…“ įdeda juos į jūsų pasirinktą aplanką.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [1] „Įdėti į archyvą“ įdeda jį į { $archive } ir pašalina iš jo tai, ko aplanke nebėra.
        [one] „Įdėti į archyvą“ įdeda juos į { $archive } ir pašalina iš jo tai, ko aplanke nebėra.
        [few] „Įdėti į archyvą“ įdeda juos į { $archive } ir pašalina iš jo tai, ko aplanke nebėra.
        [many] „Įdėti į archyvą“ įdeda juos į { $archive } ir pašalina iš jo tai, ko aplanke nebėra.
       *[other] „Įdėti į archyvą“ įdeda juos į { $archive } ir pašalina iš jo tai, ko aplanke nebėra.
    }
   *[no] { $count ->
        [1] „Įdėti į archyvą“ įdeda jį į { $archive }.
        [one] „Įdėti į archyvą“ įdeda juos į { $archive }.
        [few] „Įdėti į archyvą“ įdeda juos į { $archive }.
        [many] „Įdėti į archyvą“ įdeda juos į { $archive }.
       *[other] „Įdėti į archyvą“ įdeda juos į { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Palikite tuščią, jei nenorite slaptažodžio.
password-hide = Slėpti slaptažodį
password-show = Rodyti slaptažodį
password-suggest = Pasiūlyti
password-suggest-hint = Šeši atsitiktiniai žodžiai: apie 77 bitus
password-cost = Spėjimo kaina
password-cost-standard = Standartinė: atidarymas trunka apie 0,3 s, reikia 1 GB atminties
password-cost-strong = Didelė: atidarymas trunka apie 1 s, reikia 2 GB atminties
filter-certificates = Sertifikatai
filter-certificates-with-keys = Sertifikatai su raktais
recipients-pick-title = Šifruoti sertifikatams
recipients-label = Žmonės ir raktai
recipients-hint = Šifruokite kieno nors viešajam raktui ar sertifikatui: gavėjas jį atidaro savo privačiuoju raktu.
recipients-chips = Šifruota šiems gavėjams
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… arba age1pq1…, arba kontakto vardas
recipients-input = Viešasis raktas arba kontaktas
recipients-add-contact = Įtraukti kontaktą
recipients-add-contact-option = Įtraukti kontaktą…
recipients-add-certificate = Įtraukti sertifikatą
recipients-add-certificate-option = Įtraukti sertifikatą…
certificate-file = Sertifikato failas…
protection-recovery-key = Sukurti atkūrimo raktą: 48 skaitmenys, kurie jį atidaro, kai nepadeda niekas kita; rodomas vieną kartą
protection-this-pc = Leisti šiam kompiuteriui jį atidaryti raktu, kuris saugomas TPM ir niekada iš jo neišeina
protection-pin = Šio kompiuterio PIN kodas
protection-pin-placeholder = PIN kodas (nebūtinas)
protection-pin-hint = TPM saugo PIN kodą nuo spėliojimo. Be jo bet kas, prisijungęs prie šio kompiuterio jūsų vardu, gali jį atidaryti.
protection-security-key = Leisti saugos raktui jį atidaryti: Windows paprašys jį paliesti
protection-windows-hello = Leisti Windows Hello jį atidaryti: jūsų veidas, pirštų atspaudas ar PIN kodas, tik šiame kompiuteryje
sign-with-pick-title = Pasirašyti sertifikato failu
sign-with = Pasirašyti naudojant
sign-with-hint = Parašas parodo, kas jį sukūrė ir kad niekas jame nuo tada nepasikeitė.
sign-with-chips = Pasirašyta naudojant
sign-with-none = Nėra pasirašymo raktų: sukurkite jį parametruose
sign-with-dont = Nepasirašyti
sign-with-add = Įtraukti pasirašantįjį…

job-reading-who-can-open = Skaitoma, kas gali atidaryti { $name }
job-removing-way = Šalinamas archyvo { $name } prieigos būdas
job-adding-ways = Įtraukiami archyvo { $name } prieigos būdai
job-new-key = Kuriamas naujas archyvo { $name } raktas

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Sukurti naują raktą
new-key-description = Kiekvienas failas iš naujo užsandarinamas nauju raktu ir visi prieigos būdai atkuriami, todėl tie, kurie išsaugojo senąjį raktą, negalės atidaryti vėlesnių versijų.
new-key-recipients = Atkurti šių žmonių prieigos būdus? Archyvas nurodo, kas jie, tačiau tai galėjo pakeisti bet kas, turėjęs jo raktą: patikrinkite kiekvieną raktą ar sertifikatą.
new-key-recipients-list = Gavėjai
new-key-recipient-own = { $way }, jūsų raktas { $name }
new-key-recipient-contact = { $way }, jūsų kontaktas { $name }
new-key-certificate = Čia žinomas tik sertifikato subjektas, kaip jį nurodo archyvas: prieš atkurdami šį prieigos būdą, pasitikrinkite su sertifikato savininku.
new-key-password-hint = { $count ->
    [1] Dar kartą įveskite jo slaptažodį arba naują: senojo perskaityti negalima. Palikite tuščią, kad pašalintumėte slaptažodį.
    [one] Dar kartą įveskite jo slaptažodį arba naują: senojo perskaityti negalima. Jis turi { $count } slaptažodį; naujasis raktas turės vieną. Palikite tuščią, kad pašalintumėte slaptažodį.
    [few] Dar kartą įveskite jo slaptažodį arba naują: senojo perskaityti negalima. Jis turi { $count } slaptažodžius; naujasis raktas turės vieną. Palikite tuščią, kad pašalintumėte slaptažodį.
    [many] Dar kartą įveskite jo slaptažodį arba naują: senojo perskaityti negalima. Jis turi { $count } slaptažodžio; naujasis raktas turės vieną. Palikite tuščią, kad pašalintumėte slaptažodį.
   *[other] Dar kartą įveskite jo slaptažodį arba naują: senojo perskaityti negalima. Jis turi { $count } slaptažodžių; naujasis raktas turės vieną. Palikite tuščią, kad pašalintumėte slaptažodį.
}
new-key-recovery-key = Atkūrimo raktas pakeičiamas nauju, kuris rodomas vieną kartą: senasis nustoja veikti.
new-key-security-key = Kiekvieną saugos raktą reikės paliesti.
new-key-windows-hello = Windows Hello paprašys jūsų veido, pirštų atspaudo ar PIN kodo.
new-key-this-pc = „Šis kompiuteris“ gali paprašyti PIN kodo.
new-key-keep-portable = Palikite bent vieną prieigos būdą, kuris veikia kitame kompiuteryje.
who-remove-question = Pašalinti { $way } iš archyvo { $name }?
who-remove-body = Jis nebeatidarys archyvo. Kas nors, anksčiau jį atidaręs, galėjo išsaugoti jo raktą: naujas raktas neleis jam atidaryti vėlesnių versijų.
remove = Pašalinti
who-title = Kas gali atidaryti { $name }
who-new-key-hint = Užsandarinti viską nauju raktu
who-new-key = Naujas raktas…
who-add-to-archive = Įtraukti į archyvą
who-add-way = Įtraukti prieigos būdą…
who-reading = Skaitoma…
who-ways = Prieigos būdai
who-your-key = (jūsų raktas { $name })
who-contact = (kontaktas { $name })
who-this-pc-only = Tik šiame kompiuteryje.
who-post-quantum = Postkvantinis.
who-classic = Klasikinis: kvantinis kompiuteris galėtų jį atidaryti.
who-last-stays = Paskutinis kitame kompiuteryje veikiantis prieigos būdas lieka
who-resists-quantum = Atsparus kvantiniams kompiuteriams: visi prieigos būdai postkvantiniai.
who-doesnt-resist-quantum = Neatsparus kvantiniams kompiuteriams: kai kurie prieigos būdai naudoja klasikinius raktus.
who-removing-note = Pašalinus prieigos būdą, jo suteikta prieiga neatšaukiama: kas nors, anksčiau atidaręs archyvą, galėjo išsaugoti jo raktą. Naujas raktas neleis jam atidaryti vėlesnių versijų.
who-add-password = Įtraukti slaptažodį
who-add-password-hint = Palikite tuščią, jei slaptažodžio įtraukti nenorite.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Naudoti saugos raktą arba Windows Hello
unlock-use-this-pc = Naudoti „Šis kompiuteris“ arba savo sertifikatą
unlock-use-certificate = Naudoti savo sertifikatą
unlock-use-key = Naudoti savo raktą
unlock-use-password = Naudoti slaptažodį
unlock-use-recovery-key = Naudoti atkūrimo raktą
unlock-note-security-key = Windows paprašys paliesti, įvesti PIN kodą arba parodyti veidą.
unlock-note-pin = Windows gali paprašyti PIN kodo.
unlock-with-this-pc = Atrakinti naudojant „Šis kompiuteris“
unlock-pin-warning = Po kelių neteisingų PIN kodų Windows kelioms valandoms užblokuoja TPM. Jei nesate tikri, atidarykite kitu būdu.
unlock = Atrakinti
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: archyvas šifruotas.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Atidaryti nepavyko: { $reason }
unlock-failed = Atidaryti nepavyko. Bandykite dar kartą arba naudokite kitą prieigos būdą.
unlock-recovery-key-hint = 48 skaitmenys, 8 grupės po 6.
unlock-here = Šiame kompiuteryje
unlock-elsewhere = Kiti prieigos būdai
unlock-not-here = { $way }: ne šiame kompiuteryje
unlock-this-job = BeeZip naudoja tai, ką įvedate, tik šiai užduočiai ir niekada to neįrašo.

job-signing = Pasirašoma { $name }
job-removing-signatures = Šalinami archyvo { $name } parašai

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip atkūrimo raktas archyvui { $name }
recovery-key-sheet-opens = Jis atidaro { $path }, kai nepadeda joks kitas prieigos būdas.
recovery-key-sheet-keep-away = Bet kas, kas jį turi, gali atidaryti archyvą: laikykite jį saugioje vietoje, atskirai nuo archyvo.
recovery-key-sheet-keep = Bet kas, kas jį turi, gali atidaryti archyvą: laikykite jį saugioje vietoje.
recovery-key-copied = Nukopijuota. Įklijuokite jį į saugią vietą, prieš kopijuodami ką nors kita.
recovery-key-no-clipboard = Nepavyko pasiekti mainų srities. Pažymėkite raktą ir nukopijuokite jį.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } atkūrimo raktas.txt
recovery-key-saved = Įrašyta į { $path }. Laikykite failą kur nors kitur, ne šalia archyvo.
recovery-key-saving = Įrašomas atkūrimo raktas
recovery-key-printed = Išsiųsta į spausdintuvą. Laikykite lapą saugioje vietoje.
recovery-key-title = Jūsų atkūrimo raktas
recovery-key-description = Jis atidaro archyvą { $name }, kai nepadeda joks kitas prieigos būdas. BeeZip jį parodo tik šį kartą ir jo nesaugo.
recovery-key-copy = Kopijuoti
recovery-key-save = Įrašyti…
recovery-key-print = Spausdinti…
recovery-key-keep-hint = Bet kas, kas jį turi, gali atidaryti archyvą. Laikykite jį atskirai nuo archyvo: popieriuje arba slaptažodžių tvarkytuvėje.
recovery-key-noted = Užsirašiau

## Signing a .bhive.

sign-title = Pasirašyti { $name }
sign-description = Parašas parodo, kas sukūrė jo turinį ir kad niekas nuo tada nepasikeitė. Pakeitus, kas gali jį atidaryti, parašai išlieka; pakeitus jo failus, jie pašalinami.
sign = Pasirašyti
sign-its-signatures = Jo parašai
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Pašalinti parašą: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Jūsų raktai, kuriais jis jau pasirašytas: { $names }.

job-adding-contact = Įtraukiamas kontaktas { $name }

## A .bhive's signatures.

signature-status-valid = Galiojantis
signature-status-changed = Neatitinka: archyvas pakeistas po pasirašymo
signature-status-unknown-algorithm = Nepavyko patikrinti: BeeZip nežinomas algoritmas
signature-status-not-checked = Nepavyko patikrinti
contact-added = { $name } dabar yra jūsų kontaktas
contact-added-body = Nuo šiol parašuose rodomas kontakto vardas.
contact-adding = Įtraukiamas kontaktas
contact-name = Kontakto vardas
contact-name-placeholder = Vardas
contact-add = Įtraukti į kontaktus
signature-check-certificate = Sistema nepasitiki šiuo sertifikatu. Prieš įtraukdami pasirašiusįjį, patikrinkite jo kontrolinį kodą, { $fingerprint }, su juo telefonu ar asmeniškai.
signature-check-fingerprint = Prieš įtraukdami pasirašiusįjį, patikrinkite kontrolinį kodą su juo telefonu ar asmeniškai.
signatures-title = Archyvo { $name } parašai
signature-signed-by = Pasirašė
signature-certificate-for = Sertifikatas, skirtas
signature-as-certificate-says = { $subject }, kaip nurodo sertifikatas
signature-status = Būsena
signature-known = Žinomas
signature-not-known = Ne: tai ne jūsų raktas, ne kontakto raktas ir ne sertifikatas, kuriuo pasitiki sistema
signature-fingerprint = Kontrolinis kodas
signature-certificate-fingerprint = Sertifikato kontrolinis kodas
signature-issued-by = Išdavė
signature-algorithm = Algoritmas
signature-algorithm-post-quantum = { $name }, postkvantinis
signature-signed-at = Pasirašymo laikas
signature-claimed = { $time }, kaip teigia pasirašiusysis: neįrodyta
signature-note = Pastaba
# { $note } comes from the engine, in English.
signature-cant-add = Jo negalima įtraukti į jūsų kontaktus: { $note }.
signature-untrusted = Sistema nepasitiki šiuo sertifikatu. Prieš pasitikėdami tuo, ką jis pasirašė, patikrinkite kontrolinį kodą su pasirašiusiuoju.
signature = Parašas
signature-line-certificate-for = sertifikatas, skirtas { $subject }
signature-details = Išsami informacija…

job-adding-recovery-data = Įtraukiami atkūrimo duomenys į archyvą { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Archyvas { $name } atrodo pažeistas. Jo atkūrimo duomenys gali jį ištaisyti.
damage-looks-because = Archyvas { $name } atrodo pažeistas: { $message }. Jo atkūrimo duomenys gali jį ištaisyti.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Tai, ko jie negali ištaisyti, prarasta: { $message }.
damage-reads-in-full = Visus įrašus vis dar galima perskaityti visiškai.
damage-uncovered = Archyvas { $name } pažeistas ten, kur jo neapima atkūrimo duomenys.
damage-uncovered-because = Archyvas { $name } pažeistas ten, kur jo neapima atkūrimo duomenys: { $message }.
damage = Pažeidimai
repair-button = Taisyti…
damage-has-recovery-data = Jame yra atkūrimo duomenų, kurie gali jį ištaisyti.
recovery-remove-question = Pašalinti atkūrimo duomenis iš archyvo { $name }?
recovery-remove-body = BeeZip įrašo archyvą iš naujo be jų, kaip ir sutankinant. Paskui „Taisyti“ nebegalės ištaisyti jo pažeidimų.
recovery-none = Nėra
recovery-add-button = Įtraukti atkūrimo duomenis…
recovery-remove-hint = Įrašyti archyvą iš naujo be jo atkūrimo duomenų
recovery-remove-button = Pašalinti…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Jie { $mends }; { $before } → { $after }.
recovery-added = Į archyvą { $name } įtraukti atkūrimo duomenys
recovery-add-title = Įtraukti atkūrimo duomenis į archyvą { $name }
recovery-add-description = Atkūrimo duomenys leidžia „Taisyti“ atkurti pažeistas archyvo dalis baitas į baitą. Jie įrašomi failo pabaigoje, todėl jiems nereikia slaptažodžio, jie išsaugo parašus ir neprideda versijos.
recovery-adding = Įtraukiama…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Jame jau yra atkūrimo duomenų: { $line }. Tai, ką įtrauksite, apims visą archyvą; esami duomenys išliks, kol archyvas bus sutankintas.
recovery-amount = Kiekis
recovery-amount-hint = Archyvo dydžio dalis. Daugiau duomenų ištaiso daugiau pažeidimų ir tiek pat padidina failą.

## Repairing a damaged .bhive.

repair-no-file = Pasirinkite failą, į kurį rašyti.
repair-same-file = Pasirinkite kitą failą arba taisykite jį vietoje.
repair-lost = { $count ->
    [one] { $count } dalis turėjo daugiau pažeidimų, nei ištaiso atkūrimo duomenys, ir buvo palikta nepakeista: failų, kurių baitai yra ten, perskaityti negalima.
    [few] { $count } dalys turėjo daugiau pažeidimų, nei ištaiso atkūrimo duomenys, ir buvo paliktos nepakeistos: failų, kurių baitai yra ten, perskaityti negalima.
    [many] { $count } dalies turėjo daugiau pažeidimų, nei ištaiso atkūrimo duomenys, ir buvo palikta nepakeista: failų, kurių baitai yra ten, perskaityti negalima.
   *[other] { $count } dalių turėjo daugiau pažeidimų, nei ištaiso atkūrimo duomenys, ir buvo palikta nepakeista: failų, kurių baitai yra ten, perskaityti negalima.
}
repair-cut-short = Jo keitimas buvo nutrauktas: ištaisytas archyvas grąžintas į { $version } versiją – paskutinę užbaigtą ({ $before } → { $after }).
repair-nothing-mended = Archyve { $name } nieko nepavyko ištaisyti.
repair-nothing-needed = Archyve { $name } nieko nereikėjo taisyti.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Atkurta baitas į baitą: { $rebuilt }.
repair-mended-where-it-is = Archyvas { $name } ištaisytas ten, kur yra.
repair-title = Taisyti { $name }
repair-showing = Rodomas ištaisytas archyvas
repair-open-it = Atidaryti jį
repair-mended-archive-label = Ištaisytas archyvas:
repair-description = BeeZip patikrina archyvą pagal jo atkūrimo duomenis ir baitas į baitą atkuria tai, kas pažeista.
repair-repairing = Taisoma…
repair = Taisyti
repair-mended-archive = Ištaisytas archyvas
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Šalia jo, kaip { $name }
repair-to-file = Į kitą failą
repair-the-mended-archive = Ištaisytas archyvas
repair-in-place = Vietoje, perrašant { $name }
repair-failing-disk = Gendančiame diske saugiau rašyti naują failą kitur.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Atšaukta. Failai, kuriuos užduotis buvo pradėjusi rašyti, pašalinti.
job-cancelled = Atšaukta.
# A line in a job's copied log.
job-log-warning = Įspėjimas: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Archyve { $name } būtų pakeistas { $count } įrašas
    [few] Archyve { $name } būtų pakeisti { $count } įrašai
    [many] Archyve { $name } būtų pakeista { $count } įrašo
   *[other] Archyve { $name } būtų pakeista { $count } įrašų
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] įtrauktas { $count } failas
    [few] įtraukti { $count } failai
    [many] įtraukta { $count } failo
   *[other] įtraukta { $count } failų
}
edit-replaced = { $count ->
    [one] pakeistas { $count } įrašas
    [few] pakeisti { $count } įrašai
    [many] pakeista { $count } įrašo
   *[other] pakeista { $count } įrašų
}
edit-removed = { $count ->
    [one] pašalintas { $count } įrašas
    [few] pašalinti { $count } įrašai
    [many] pašalinta { $count } įrašo
   *[other] pašalinta { $count } įrašų
}
edit-renamed = { $count ->
    [one] pervardytas { $count } įrašas
    [few] pervardyti { $count } įrašai
    [many] pervardyta { $count } įrašo
   *[other] pervardyta { $count } įrašų
}
# The last part was added files.
edit-done-to = { $parts } į archyvą { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } archyve { $name }
# The last part was removed entries.
edit-done-from = { $parts } iš archyvo { $name }
edit-nothing = Archyve { $name } nieko nepakeista
edit-unchanged = { $count ->
    [one] { $count } failas nepakeistas
    [few] { $count } failai nepakeisti
    [many] { $count } failo nepakeista
   *[other] { $count } failų nepakeista
}
edit-in-place = įrašyta vietoje
edit-copied = { $count ->
    [one] { $count } įrašas nukopijuotas be pakeitimų
    [few] { $count } įrašai nukopijuoti be pakeitimų
    [many] { $count } įrašo nukopijuota be pakeitimų
   *[other] { $count } įrašų nukopijuota be pakeitimų
}
edit-recompressed = { $count ->
    [one] { $count } įrašas suglaudintas iš naujo
    [few] { $count } įrašai suglaudinti iš naujo
    [many] { $count } įrašo suglaudinta iš naujo
   *[other] { $count } įrašų suglaudinta iš naujo
}
edit-skipped = { $count ->
    [one] { $count } failas praleistas
    [few] { $count } failai praleisti
    [many] { $count } failo praleista
   *[other] { $count } failų praleista
}
edit-unencrypted = { $count ->
    [one] { $count } naujas failas nešifruotas
    [few] { $count } nauji failai nešifruoti
    [many] { $count } naujo failo nešifruota
   *[other] { $count } naujų failų nešifruota
}
summary-volumes = { $count ->
    [one] { $count } tomas
    [few] { $count } tomai
    [many] { $count } tomo
   *[other] { $count } tomų
}
summary-extract-would = { $count ->
    [one] Būtų išskleistas { $count } įrašas į { $dest }
    [few] Būtų išskleisti { $count } įrašai į { $dest }
    [many] Būtų išskleista { $count } įrašo į { $dest }
   *[other] Būtų išskleista { $count } įrašų į { $dest }
}
summary-skipped = { $count ->
    [one] { $count } praleistas
    [few] { $count } praleisti
    [many] { $count } praleista
   *[other] { $count } praleista
}
summary-renamed = { $count ->
    [one] { $count } pervardytas
    [few] { $count } pervardyti
    [many] { $count } pervardyta
   *[other] { $count } pervardyta
}
summary-extracted = { $count ->
    [one] Išskleistas { $count } failas, { $size }, į { $dest }
    [few] Išskleisti { $count } failai, { $size }, į { $dest }
    [many] Išskleista { $count } failo, { $size }, į { $dest }
   *[other] Išskleista { $count } failų, { $size }, į { $dest }
}
summary-create-would = { $count ->
    [one] Būtų įtrauktas { $count } įrašas
    [few] Būtų įtraukti { $count } įrašai
    [many] Būtų įtraukta { $count } įrašo
   *[other] Būtų įtraukta { $count } įrašų
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Įrašyta { $what }: { $count } failas, { $before } suglaudinta į { $after } ({ $ratio })
    [few] Įrašyta { $what }: { $count } failai, { $before } suglaudinta į { $after } ({ $ratio })
    [many] Įrašyta { $what }: { $count } failo, { $before } suglaudinta į { $after } ({ $ratio })
   *[other] Įrašyta { $what }: { $count } failų, { $before } suglaudinta į { $after } ({ $ratio })
}
summary-tested = { $count ->
    [1] Įrašas tvarkingas (perskaityta { $size })
    [one] Visi įrašai tvarkingi: { $count } (perskaityta { $size })
    [few] Visi įrašai tvarkingi: { $count } (perskaityta { $size })
    [many] Visi įrašai tvarkingi: { $count } (perskaityta { $size })
   *[other] Visi įrašai tvarkingi: { $count } (perskaityta { $size })
}
summary-versions = { $count ->
    [one] { $count } versija
    [few] { $count } versijos
    [many] { $count } versijos
   *[other] { $count } versijų
}
summary-versions-cut-short = { $count ->
    [one] { $count } versija; paskutinis keitimas buvo nutrauktas
    [few] { $count } versijos; paskutinis keitimas buvo nutrauktas
    [many] { $count } versijos; paskutinis keitimas buvo nutrauktas
   *[other] { $count } versijų; paskutinis keitimas buvo nutrauktas
}
summary-compacted = { $count ->
    [one] Archyvas { $name } sutankintas, išsaugota { $count } versija
    [few] Archyvas { $name } sutankintas, išsaugotos { $count } versijos
    [many] Archyvas { $name } sutankintas, išsaugota { $count } versijos
   *[other] Archyvas { $name } sutankintas, išsaugota { $count } versijų
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Į archyvą { $name } įtraukti atkūrimo duomenys: jie { $mends }
summary-convert-would = { $count ->
    [one] Būtų įrašytas { $count } įrašas
    [few] Būtų įrašyti { $count } įrašai
    [many] Būtų įrašyta { $count } įrašo
   *[other] Būtų įrašyta { $count } įrašų
}
summary-converted = { $count ->
    [one] Įrašyta { $what }: { $count } failas, { $before } → { $after }
    [few] Įrašyta { $what }: { $count } failai, { $before } → { $after }
    [many] Įrašyta { $what }: { $count } failo, { $before } → { $after }
   *[other] Įrašyta { $what }: { $count } failų, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; neįtrauktas { $count } įrašas, kurio naujas formatas negali turėti
    [few] { $text }; neįtraukti { $count } įrašai, kurių naujas formatas negali turėti
    [many] { $text }; neįtraukta { $count } įrašo, kurių naujas formatas negali turėti
   *[other] { $text }; neįtraukta { $count } įrašų, kurių naujas formatas negali turėti
}
summary-opened = Atidaryta: { $path }
summary-wrote = Įrašyta: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [1] { $count } prieigos būdas, postkvantinis
        [one] { $count } prieigos būdas, visi postkvantiniai
        [few] { $count } prieigos būdai, visi postkvantiniai
        [many] { $count } prieigos būdo, visi postkvantiniai
       *[other] { $count } prieigos būdų, visi postkvantiniai
    }
    [some] { $count ->
        [one] { $count } prieigos būdas, kai kurie klasikiniai
        [few] { $count } prieigos būdai, kai kurie klasikiniai
        [many] { $count } prieigos būdo, kai kurie klasikiniai
       *[other] { $count } prieigos būdų, kai kurie klasikiniai
    }
   *[none] { $count ->
        [one] { $count } prieigos būdas
        [few] { $count } prieigos būdai
        [many] { $count } prieigos būdo
       *[other] { $count } prieigos būdų
    }
}
summary-signatures = { $count ->
    [0] Dabar parašų nėra
    [one] Dabar { $count } parašas
    [few] Dabar { $count } parašai
    [many] Dabar { $count } parašo
   *[other] Dabar { $count } parašų
}
summary-folders = { $count ->
    [one] { $count } atidarytas aplankas
    [few] { $count } atidaryti aplankai
    [many] { $count } atidaryto aplanko
   *[other] { $count } atidarytų aplankų
}
summary-projfs-on = Windows funkcija Projected File System: įjungta
summary-projfs-off = Windows funkcija Projected File System: išjungta
summary-projfs-restart_needed = Windows funkcija Projected File System: įsijungs, kai Windows bus paleista iš naujo
summary-projfs-unsupported = Windows funkcija Projected File System: čia nepasiekiama
summary-enabled-on = Įjungta Windows funkcija Projected File System
summary-enabled-restart_needed = Įjungta Windows funkcija Projected File System: ji veiks, kai Windows bus paleista iš naujo
summary-enabled-declined = Windows funkcija Projected File System nebuvo įjungta: Windows negavo leidimo
summary-key-made = Sukurtas raktas { $name } ({ $fingerprint })
summary-key-added = Įtraukta: { $name } ({ $fingerprint })
summary-key-deleted = Panaikinta: { $name }
summary-key-exported = Raktas eksportuotas
summary-keys = { $count ->
    [one] { $count } raktas
    [few] { $count } raktai
    [many] { $count } rakto
   *[other] { $count } raktų
}
summary-certificates = { $count ->
    [one] { $count } sertifikatas
    [few] { $count } sertifikatai
    [many] { $count } sertifikato
   *[other] { $count } sertifikatų
}
job-no-clipboard = Nepavyko pasiekti mainų srities
job-no-clipboard-body = Pažymėkite užduoties tekstą ir nukopijuokite jį.
job-copy-hint = Kopijuoti užduoties pavadinimą, rezultatą ir žurnalą
job-copied = Nukopijuota
job-progress-bytes = { $done } iš { $total }
job-progress-entries = { $count ->
    [one] { $done } iš { $count } įrašo
    [few] { $done } iš { $count } įrašų
    [many] { $done } iš { $count } įrašo
   *[other] { $done } iš { $count } įrašų
}
job-progress-entries-done = { $count ->
    [one] { $count } įrašas
    [few] { $count } įrašai
    [many] { $count } įrašo
   *[other] { $count } įrašų
}
job-not-done = Neatlikta
job-hide-log = Slėpti žurnalą
job-log = Žurnalas ({ $count })
job-show-report = Rodyti ataskaitą
job-log-label = { $title }: žurnalas
job-log-more = { $count ->
    [one] Dar { $count } eilutė: „Kopijuoti“ nukopijuoja visą žurnalą.
    [few] Dar { $count } eilutės: „Kopijuoti“ nukopijuoja visą žurnalą.
    [many] Dar { $count } eilutės: „Kopijuoti“ nukopijuoja visą žurnalą.
   *[other] Dar { $count } eilučių: „Kopijuoti“ nukopijuoja visą žurnalą.
}
jobs-none = Užduočių nėra
jobs-finished = { $count ->
    [one] { $count } baigta užduotis
    [few] { $count } baigtos užduotys
    [many] { $count } baigtos užduoties
   *[other] { $count } baigtų užduočių
}
jobs-running = { $count ->
    [one] Vykdoma { $count } užduotis
    [few] Vykdomos { $count } užduotys
    [many] Vykdoma { $count } užduoties
   *[other] Vykdoma { $count } užduočių
}
jobs = Užduotys
jobs-resize = Keisti užduočių srities dydį
jobs-clear = Išvalyti baigtas
jobs-hide = Slėpti
jobs-show = Rodyti
jobs-list = Užduočių sąrašas

## The report of an extraction that met unsafe entries.

report-title = Įrašai, kurie nebuvo išskleisti taip, kaip saugomi
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Praleisti įrašai ({ $count })
report-renamed = Pervardyti įrašai ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = tapo
report-empty = Ataskaita tuščia.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Niekas neįrašyta. Tai, ko negalima ištaisyti, prarasta; išskleidžiant vis tiek gaunami visi failai, kurių pažeidimai nepasiekia.
job-window-not-extracted = Neišskleista: archyvas pakeistas po pasirašymo.
job-window-changed-title = Archyvas { $name } pakeistas po pasirašymo
job-window-dont-extract = Neišskleisti
job-window-extract-anyway = Vis tiek išskleisti
job-window-changed-warning = Tai, ką išskleisite, gali būti ne tai, ką sukūrė pasirašiusysis.
job-window-already-there = { $name } jau yra
job-window-skip = Praleisti
job-window-keep-both = Palikti abu
job-window-replace = Pakeisti
job-window-add-to-it = Įtraukti į jį
job-window-add-to-it-hint = „Įtraukti į jį“ įtraukia failus į jį ir klausia apie tuos, kurie jame jau yra.
job-window-keep-both-hint = „Palikti abu“ įrašo { $name } šalia jo.
# How long a job has left: "2 min left".
job-time-left = Liko { $time }
job-window-open-folder = Atidaryti aplanką
job-window-skipped = Praleista: archyvas paliktas toks, koks buvo.
job-window-done = Atlikta
job-window-cancelled = Atšaukta
job-window-failed = { $title }: nepavyko
job-window-some-failed = Atlikta, bet nepavyko: { $failed } iš { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } iš { $count }
job-window-results = Rezultatai

## Password and overwrite prompts.

password-needed = Reikia slaptažodžio
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: įrašas „{ $name }“ šifruotas.
password-this-job = BeeZip jį naudoja tik šiai užduočiai ir niekada neįrašo.
overwrite-Replace = Pakeisti
overwrite-ReplaceAll = Pakeisti visus
overwrite-Skip = Praleisti
overwrite-SkipAll = Praleisti visus
overwrite-Rename = Palikti abu
overwrite-already-in = { $name } jau yra archyve { $archive }
overwrite-exists = Failas tokiu pavadinimu jau yra
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Pakeisti“ įdeda naują failą į jo vietą; „Palikti abu“ įtraukia jį nauju pavadinimu, pvz., „pavadinimas (1).txt“.
overwrite-extracting-hint = „Palikti abu“ išskleidžia jį nauju pavadinimu, pvz., „pavadinimas (1).txt“.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = visos
bench-cell-all-threads = { $cell }, visos gijos
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } gija
    [few] { $cell }, { $count } gijos
    [many] { $cell }, { $count } gijos
   *[other] { $cell }, { $count } gijų
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Rodomas greitis
bench-compression-speed = Glaudinimo greitis
bench-decompression-speed = Išglaudinimo greitis
bench-codecs = Kodekai
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 gija · ■ kelios gijos · ◆ visos gijos
bench-empty = Kiekvienas langelis rodomas čia, kai tik baigiamas.
bench-axis-compression = Glaudinimo greitis, MB/s (logaritminė skalė)
bench-axis-decompression = Išglaudinimo greitis, MB/s (logaritminė skalė)
bench-axis-size = Dydis po glaudinimo (kuo mažesnis, tuo aukščiau)
bench-tip-size = { $percent } pradinio dydžio ({ $size })
bench-tip-compressing = Glaudinimas: { $speed }, { $memory } atminties
bench-tip-decompressing = Išglaudinimas: { $speed }, { $memory } atminties
bench-results = Našumo testo rezultatai
bench-codec = Kodekas
bench-compressing = Glaudinimas
bench-decompressing = Išglaudinimas
bench-memory-compressing = Atmintis glaudinant
bench-memory-decompressing = Atmintis išglaudinant
bench-time = Laikas
# { $error } comes from the engine, in English.
bench-cell-failed = Nepavyko: { $error }
bench-grid-default = Įprasti kodekai ir lygiai (apie 10 sekundžių)
bench-grid-full = Visi kodekai visais lygiais (kelios minutės)
bench-grid-threads = zstd ir xz su 1, 4 ir visomis gijomis (64 MB, apie minutę)
bench = Našumo testas
bench-pick-title = Našumo testas su failu
bench-description = Kiekvienas kodekas atmintyje suglaudina ir išglaudina pavyzdį. Niekas neįrašoma.
bench-sample = Pavyzdys
bench-sample-own = BeeZip pavyzdys: 8 MB teksto, JSON, kodo, dvejetainių lentelių ir atsitiktinių baitų
bench-sample-file = Failas, iš kurio skaitoma 16 dalių per visą jo ilgį
bench-file = Failas
bench-cells-label = Langeliai
bench-cancelled = { $cells ->
    [one] Atšaukta po { $cells } langelio, { $secs } s.
    [few] Atšaukta po { $cells } langelių, { $secs } s.
    [many] Atšaukta po { $cells } langelio, { $secs } s.
   *[other] Atšaukta po { $cells } langelių, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } langelis per { $secs } s; loginių procesorių: { $cpus }.
    [few] { $cells } langeliai per { $secs } s; loginių procesorių: { $cpus }.
    [many] { $cells } langelio per { $secs } s; loginių procesorių: { $cpus }.
   *[other] { $cells } langelių per { $secs } s; loginių procesorių: { $cpus }.
}
bench-failed = Nepavyko: { $count }.
bench-cell-of = Langelis { $cell } iš { $count }: { $current }
bench-preparing = Ruošiamas pavyzdys…

## About BeeZip, and the update banner.

about-notices-failed = Nepavyko įkelti pranešimų. THIRD_PARTY_NOTICES.md yra šalia BeeZip.exe.
about-loading = Įkeliama…
about-checking = Tikrinama…
about-up-to-date = BeeZip { $version } yra naujausia versija.
about-available-download = Galima gauti BeeZip { $version }: pranešimo juosta po skirtukais ją atsisiunčia.
about-available-install = Galima gauti BeeZip { $version }: pranešimo juosta po skirtukais ją įdiegia.
about-store = Microsoft Store naujina šią BeeZip kopiją.
about-check = Ieškoti naujinimų
about-update-check = Naujinimų paieška
about-title = Apie BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile } kompiliacija.
about-version-commit = BeeZip { $version }, { $platform }, { $profile } kompiliacija, revizija { $commit }.
about-license = Licencijuota pagal MIT arba Apache-2.0 licenciją, jūsų pasirinkimu.
about-formats = Formatai
about-read = Skaityti
about-encrypt = Šifruoti
about-codecs = Kodekai: { $codecs }. Kiekvieną formatą galima skaidyti į tomus („a.zip.001“…), o skaidytą archyvą galima atidaryti nuo bet kurios jo dalies.
about-notices = Trečiųjų šalių pranešimai
update-downloading-share = Atsisiunčiama… { $share }
update-downloading = Atsisiunčiama…
update-waiting = { $count ->
    [1] Laukiama, kol baigsis užduotis…
    [one] Laukiama, kol baigsis { $count } užduotis…
    [few] Laukiama, kol baigsis { $count } užduotys…
    [many] Laukiama, kol baigsis { $count } užduoties…
   *[other] Laukiama, kol baigsis { $count } užduočių…
}
update-installing = Diegiama; BeeZip paleidžiama iš naujo…
update-available = Galima gauti BeeZip { $version }.
update-whats-new = Kas naujo
update-download = Atsisiųsti
update-when-jobs-finish = Atnaujinti, kai baigsis užduotys
update-and-restart = Atnaujinti ir paleisti iš naujo

## Copy as CLI.

cli-no-clipboard = Nepavyko pasiekti mainų srities. Pažymėkite eilutę aukščiau ir nukopijuokite ją.
cli-copy-hint = Kopijuoti beezip komandą, kuri atlieka tą patį
cli-copy = Kopijuoti kaip CLI komandą
cli-password-left-out = Slaptažodis praleistas; komanda jo paklaus.

## The preview pane.

preview-too-big = Šis vaizdas didesnis nei 16 MB – per didelis peržiūrai. Norėdami jį atidaryti, išskleiskite jį.
preview-cancelled = Peržiūra atšaukta.
preview-first-64k = Rodomi pirmieji 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Kai kurie baitai nebuvo UTF-8 ir rodomi kaip �.
preview-load-more = Įkelti daugiau
preview-sha256-no-clipboard = Pažymėkite SHA-256 ir nukopijuokite jį.
preview-copy-sha256 = Kopijuoti SHA-256
preview-copy-sha256-hint = Kopijuoti failo SHA-256
preview-select = Pažymėkite failą, kad jį peržiūrėtumėte.
preview-solid = Šis archyvas ištisinis: peržiūrint failą, iškoduojama viskas, kas jo bloke saugoma prieš jį, todėl tai gali užtrukti.
preview-files = Peržiūrėti failus

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Komandos
palette-placeholder = Įveskite komandą ar veiksmą…
palette-no-match = Jokia komanda neatitinka.
# The list of what matches what was typed, for screen readers.
palette-matches = Pasiūlymai
form-no-arguments = Ši komanda neturi argumentų.
form-choose = Pasirinkti…
form-default = Numatytasis
form-one-per-line = Po vieną eilutėje

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (dukart spustelėkite, kad grąžintumėte numatytąjį plotį)
splitter-hint-height = { $label } (dukart spustelėkite, kad grąžintumėte numatytąjį aukštį)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Atidaro archyvus, postkvantinis (age1pq1…)
key-kind-classic = Atidaro archyvus, klasikinis (age1…), senesnėms age priemonėms
key-kind-signing = Pasirašo archyvus (bzsig1…)
key-kind-short-post-quantum = Atidaro archyvus, postkvantinis
key-kind-short-classic = Atidaro archyvus, klasikinis
key-kind-short-signing = Pasirašo archyvus
key-kind-short-certificate = Sertifikatas
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, išdavė { $issuer }
contact-certificate-self = { $who }, savarankiškai pasirašytas
contact-certificate-until = { $text }, galioja iki { $day }
contact-certificate-expired = { $text }, nebegalioja nuo { $day }
keys-sealed-windows = Windows saugo privačiuosius raktus užsandarintus jūsų paskyrai; jie niekada nepalieka šio kompiuterio, nebent sukuriate jų atsarginę kopiją.
keys-sealed-macos = Privatieji raktai saugomi jūsų prisijungimo „Keychain“ ir niekada nepalieka šio „Mac“, nebent sukuriate jų atsarginę kopiją.
keys-sealed-other = Privatieji raktai saugomi failuose, kuriuos galite skaityti tik jūs, kaip savo raktus saugo age ir ssh.
keys-no-clipboard-body = Spustelėkite langą ir bandykite dar kartą.
keys-backup-title = Atsarginė rakto { $name } kopija
keys-backup-description = Bet kas, kas tai turi, gali atidaryti tai, ką atidaro raktas, arba pasirašyti jūsų vardu. Laikykite tai ne internete, saugioje vietoje.
keys-private-copied = Privatusis raktas nukopijuotas
keys-certificate-copied = Nukopijuotas sertifikatas: { $name }
keys-public-copied = Nukopijuotas viešasis raktas: { $name }
keys-show-private-question = Rodyti privatųjį raktą { $name }?
keys-show-private-body = { $signing ->
    [yes] Bet kas, kas jį turi, gali atidaryti tai, ką jis atidaro, arba pasirašyti jūsų vardu.
   *[no] Bet kas, kas jį turi, gali atidaryti tai, ką jis atidaro.
}
keys-show-it = Rodyti
keys-delete-own-signing = Nebegalėsite pasirašyti šiuo raktu.
keys-delete-own = Archyvų, kuriuos atidaro tik šis raktas, nebebus galima atidaryti.
keys-delete-contact = Jūsų kuriami archyvai jo nebesiūlys.
keys-delete-question = Naikinti { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, įtrauktas { $date }
# { $reason } comes from the system, in English.
keys-refused = Atpažįsta jo parašus; archyvų jam šifruoti negalima: { $reason }
keys-copy-certificate = Kopijuoti sertifikatą: { $name }
keys-copy-public = Kopijuoti viešąjį raktą: { $name }
keys-copy-certificate-hint = Kopijuoti sertifikatą (PEM)
keys-copy-public-hint = Kopijuoti viešąjį raktą, kad galėtumėte jį bendrinti
keys-backup-hint = Rodyti privatųjį raktą atsarginei kopijai
keys-backup = Kurti atsarginę kopiją…
keys-delete-name = Naikinti { $name }
keys-ready = Raktas { $name } paruoštas
keys-ready-signing = Pasirinkite jį skiltyje „Pasirašyti naudojant“.
keys-ready-share = Bendrinkite jo viešąjį raktą, kad kiti galėtų šifruoti jums.
keys-make = Sukurti raktą
keys-name-placeholder = Pavadinimas, pvz., Darbas
keys-what-for = Kam jis skirtas
keys-make-button = Sukurti
keys-add = Įtraukti raktą ar sertifikatą
filter-keys-certificates = Raktai ir sertifikatai
keys-one-of-yours = { $name } yra vienas iš jūsų raktų
keys-add-hint = Viešasis raktas (age1…, age1pq1…, bzsig1…) arba kieno nors sertifikatas (.cer, .crt, .der, .pem) tampa kontaktu; privatusis raktas tampa jūsų raktu.
keys-whose = Kieno jis
keys-paste-instead = Įklijuoti
keys-key = Raktas
keys-paste-placeholder = Įklijuokite raktą ar sertifikatą čia
keys-from-file = Iš failo…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Galima šifruoti jam ir juo pasirašyti
certificate-can-encrypt = Galima šifruoti jam
certificate-can-sign = Galima juo pasirašyti
certificate-cant = Negalima naudoti
certificate-key-software = jo privatusis raktas yra čia
certificate-key-smart-card = jo privatusis raktas yra intelektualiojoje kortelėje
certificate-key-tpm = jo privatusis raktas yra TPM
certificate-key-file = jo privatusis raktas yra faile
certificate-no-key = čia nėra privačiojo rakto
certificate-untrusted = sistema juo nepasitiki
certificate-expired = nebegalioja
certificates-list-failed = Nepavyko pateikti sertifikatų sąrašo: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Saugyklose „Asmeninis“ ir „Kiti žmonės“ nėra sertifikatų, kuriais galima šifruoti ar pasirašyti.
certificates-none-macos = Jūsų „Keychain“ nėra sertifikatų, kuriais galima šifruoti ar pasirašyti.
certificates-none-other = Linux sistemoje sertifikatai imami iš failų: pasirinkite vieną skiltyje „Žmonės ir raktai“.
certificates-title = Sertifikatai
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Išdavė { $issuer }, { $algorithm }, galioja iki { $date }
certificate-line-store = Išdavė { $issuer }, { $algorithm }, galioja iki { $date }, saugykloje „{ $store }“
certificate-store-other-people = Kiti žmonės
certificate-store-personal = Asmeninis
certificate-cant-encrypt = Negalima šifruoti: { $reason }
keys-yours = Jūsų raktai
# { $sealed } says where the private keys are kept.
keys-yours-description = Raktai, kuriems galima šifruoti archyvus, ir raktai, kuriais jie pasirašomi. { $sealed }
keys-list-failed = Nepavyko pateikti jūsų raktų sąrašo: { $error }
keys-none = Kol kas raktų nėra.
keys-contacts = Kontaktai
keys-contacts-description = Kitų žmonių viešieji raktai ir sertifikatai, pagal vardą, kad galėtumėte jiems šifruoti ir atpažinti jų parašus.
keys-no-contacts = Kol kas kontaktų nėra.
certificates-description = Sistemos sertifikatai, kuriais galima šifruoti archyvus arba juos pasirašyti.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = kelias išeina per ..
skip-reason-outside-dest = už paskirties vietos
skip-reason-links-disabled = saitai išjungti
skip-reason-link-outside = saitas veda už paskirties vietos
skip-reason-link-target-missing = nėra saito tikslo
skip-reason-invalid-path = netinkamas kelias
skip-reason-unsupported = nepalaikoma
skip-reason-unreadable = neperskaitoma
skip-reason-exists = jau yra
skip-reason-not-newer = ne naujesnis
skip-reason-blocked = užblokuota
skip-reason-link-failed = nepavyko sukurti saito
