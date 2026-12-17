# BeeZip's app, in Latvian (lv).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (lv): the words this translation uses throughout.
# archive → arhīvs
# entry → ieraksts (arhīva ieraksts)
# item (a file or folder, as Explorer counts them) → vienums (as Windows: "3 vienumi"); a menu's item → vienums
# file → fails
# folder → mape
# extract → izvilkt, izvilkšana (as Windows' "Izvilkt visu")
# compress → saspiest, saspiešana (as Windows' "Saspiesta (zip) mape"); pack → iepakot
# add → pievienot
# open → atvērt
# test → pārbaudīt, pārbaude
# convert → konvertēt
# repair → labot (the command "Labot", as Windows' Repair)
# mend → salabot (what recovery data does)
# rebuild (damaged parts) → atjaunot
# recovery data → atkopšanas dati (plural: "tie")
# recovery key → atkopšanas atslēga
# password → parole
# key → atslēga
# public key → publiskā atslēga; private key → privātā atslēga
# signing key → parakstīšanas atslēga
# contact → kontaktpersona
# certificate → sertifikāts; certificate's subject → subjekts
# fingerprint (of a key) → nospiedums; a finger's → pirksta nospiedums
# signature / sign → paraksts / parakstīt; signer → parakstītājs
# encrypt / encrypted → šifrēt / šifrēts; encrypt to someone → šifrēt kādam
# unlock → atbloķēt
# way in → piekļuves veids (plural: piekļuves veidi)
# post-quantum / classic → pēckvantu / klasisks
# overwrite → pārrakstīt; replace → aizstāt (as Windows' "Aizstāt")
# skip → izlaist; leave out (a pattern) → izslēgt
# job → uzdevums (job window → uzdevuma logs)
# version → versija
# compact → sablīvēt
# cut short (an edit) → pārtraukts
# cut back (to a version) → atgriezt (pie versijas)
# in place → uz vietas
# damaged / damage → bojāts / bojājums; a damaged place → bojāta vieta
# settings → iestatījumi (the page: Iestatījumi)
# preview → priekšskatījums
# preview pane → priekšskatījuma rūts
# right-click menu → kontekstizvēlne (Microsoft's term)
# Explorer → Failu pārlūks (Windows' File Explorer)
# open as a folder → atvērt kā mapi
# put in archive → ievietot arhīvā
# mark of the web → lejupielādes atzīme (Mark of the Web)
# link → saite (symbolic link → simboliskā saite; hard link → stingrā saite, Microsoft's term)
# solid → vienlaidu
# volume (of a split archive) → sējums; split archive → sadalīts arhīvs
# compression level → saspiešanas līmenis
# codec → kodeks
# benchmark → veiktspējas tests
# tab → cilne
# command line → komandrinda
# This PC → Šis dators
# security key → drošības atslēga
# PIN → PIN kods
# Projected File System → Windows Projected File System
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# Ctrl, Del, Backspace → Ctrl, Del, Backspace (as Latvian keyboards label them)
# Address: "jūs" (second person plural, lowercase), as Windows does; buttons and menu items
# in the infinitive ("Atvērt", "Izvilkt"). Quotation marks: “…”, as Microsoft's Latvian style
# guide asks for in software text. A { $name } that would need
# a case gets a noun before it ("arhīvs { $name }", "arhīvā { $name }") or stands before a
# noun as a genitive ("{ $name } izvilkšana"), as Latvian does with names that don't decline.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip to nevarēja atrast.
error-UnsupportedFormat = BeeZip nevar atvērt šāda tipa failu.
error-UnsupportedOperation = BeeZip to nevar izdarīt ar šo arhīvu.
error-PasswordRequired = Nepieciešama parole.
error-WrongPassword = Parole ir nepareiza.
error-Corrupt = Arhīvs ir bojāts.
error-OutsideSandbox = Tas atrodas ārpus mapēm, kurās BeeZip šeit drīkst rakstīt.
error-KeyRequired = Tas ir šifrēts, un nekas šeit to neatver.
error-SignatureRequired = To nav parakstījis parakstītājs, kuram tas jāparaksta.
error-Conflict = Tur jau kaut kas ir.
error-LimitExceeded = Tas pārsniedz kādu no BeeZip ierobežojumiem.
error-Cancelled = Atcelts.
error-BackendUnavailable = Kaut kas, kas BeeZip šim ir vajadzīgs, nav pieejams.
error-Io = Neizdevās nolasīt vai ierakstīt failu.
error-Unsafe = Daži ieraksti tika izlaisti: to izvilkšana nebija droša.
error-InvalidArgs = BeeZip tika lūgts izdarīt kaut ko, ko tas nevar.
error-Internal = BeeZip darbībā radās kļūda.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [zero] { $count } bojāti ieraksti ({ $what })
    [one] { $count } bojāts ieraksts ({ $what })
   *[other] { $count } bojāti ieraksti ({ $what })
}
error-already-exists = `{ $path }` jau pastāv
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [zero] { $count } nedroši ieraksti tika izlaisti
    [one] { $count } nedrošs ieraksts tika izlaists
   *[other] { $count } nedroši ieraksti tika izlaisti
}; { $files ->
    [zero] { $files } faili izvilkti mapē { $dest }
    [one] { $files } fails izvilkts mapē { $dest }
   *[other] { $files } faili izvilkti mapē { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` netika izvilkts: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arhīvā ir atkopšanas dati, kas to var salabot: { $command }
error-recovery-mends = { $error }. Tas ir bojāts { $places ->
    [zero] { $places } vietās
    [one] { $places } vietā
   *[other] { $places } vietās
} ({ $size }), un atkopšanas dati to var salabot: { $command }
error-recovery-mends-itself = { $error }. Paši atkopšanas dati ir bojāti { $places ->
    [zero] { $places } vietās
    [one] { $places } vietā
   *[other] { $places } vietās
}, un atkopšanas dati to var salabot: { $command }
error-recovery-too-much = { $error }. Tas ir bojāts { $places ->
    [zero] { $places } vietās
    [one] { $places } vietā
   *[other] { $places } vietās
} ({ $size }), un tas ir vairāk, nekā atkopšanas dati spēj salabot (ne vairāk kā { $most ->
    [zero] { $most } vietas
    [one] { $most } vietu
   *[other] { $most } vietas
} vai { $run } pēc kārtas), tāpēc tie to nevar salabot
error-recovery-too-much-itself = { $error }. Paši atkopšanas dati ir bojāti { $places ->
    [zero] { $places } vietās
    [one] { $places } vietā
   *[other] { $places } vietās
}, un tas ir vairāk, nekā atkopšanas dati spēj salabot (ne vairāk kā { $most ->
    [zero] { $most } vietas
    [one] { $most } vietu
   *[other] { $most } vietas
} vai { $run } pēc kārtas), tāpēc tie to nevar salabot
error-recovery-no-damage = { $error }. Atkopšanas dati neatrod bojājumus tajā, ko tie aptver, tāpēc tie to nevar salabot

## The welcome screen, shown with no archive open.

welcome-drop-here = Nometiet failus šeit
welcome-drop-to-open = Nometiet, lai atvērtu
welcome-intro = Nometiet arhīvu, lai to pārlūkotu, vai failus un mapes, lai tos iepakotu jaunā arhīvā. BeeZip lasa zip, 7z, RAR, tar un saspiestus failus, arī sadalītus arhīvus.
welcome-open = Atvērt arhīvu…
welcome-open-as-folder = Atvērt kā mapi…
welcome-open-as-folder-title = Rādīt arhīvu kā mapi, ko var izmantot jebkura programma
welcome-new = Jauns arhīvs…
welcome-settings = Iestatījumi
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Nospiediet Ctrl+K, lai redzētu visas komandas.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Vai atvērt arhīvus ar BeeZip?
default-app-choose = Izvēlēties BeeZip…
default-app-not-now = Ne tagad
default-app-close = Aizvērt
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows ļauj izvēlēties BeeZip katram izmantotajam tipam iestatījumos, BeeZip lapā.
default-app-windows-settings = Windows ļauj izvēlēties BeeZip katram izmantotajam tipam sadaļā Iestatījumi → Programmas → Noklusējuma programmas.
default-app-other = BeeZip kļūst par programmu, ar ko tiek atvērti zip, 7z, tar un citi arhīvi, ko tas lasa.
default-app-macos = BeeZip kļūst par programmu, ar ko tiek atvērti zip, 7z, tar un citi arhīvi, ko tas lasa. macOS var lūgt jums to apstiprināt.
default-app-choosing = BeeZip izvēle
default-app-another = Cita programma

opening-title = Arhīvu atvēršana
opening-description = { $platform ->
    [windows] Programma, ar ko Failu pārlūks atver katru arhīva tipu.
    [macos] Programma, ar ko Finder atver katru arhīva tipu.
   *[other] Programma, ar ko jūsu failu pārvaldnieks atver katru arhīva tipu.
}
opening-now = Pašlaik
opening-checking = Notiek pārbaude…
opening-check-failed = Nevarēja pārbaudīt: { $error }
opening-unknown = Sistēma nenorāda, kura programma atver katru tipu.
opening-windows-asks = Windows vaicā
opening-no-app = Nav programmas
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip no Microsoft Store
opening-copy-in = BeeZip mapē { $folder }
opening-another-copy = Cita BeeZip kopija
opening-no-types = Vēl nav neviena tipa
opening-not-installed = Šī BeeZip kopija nav instalēta, tāpēc tā nemaina failu tipu iestatījumus.
opening-default-apps = Noklusējuma programmas
opening-default-apps-title = BeeZip lapa Windows iestatījumos, kur to var izvēlēties katram tipam
opening-with-beezip = Atvērt arhīvus ar BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Iestatījumi
settings-description = Izmaiņas tiek saglabātas, tiklīdz tās veicat.
settings-created-later = (tiks izveidots, kad mainīsiet kādu iestatījumu)
settings-open-config = Atvērt config.toml
settings-opening-config = config.toml atvēršana
settings-show-in-folder = Rādīt mapē
settings-showing-config = config.toml parādīšana
settings-done = Gatavs
settings-load-failed = Nevarēja nolasīt iestatījumus: { $error }
settings-config-broken = config.toml nevar izmantot, tāpēc BeeZip izmanto noklusējuma vērtības, līdz fails tiek izlabots. Mainot kādu iestatījumu šeit, fails tiek izlabots, ja tas joprojām ir derīgs TOML.
settings-paths-none = Nav

settings-appearance = Izskats
settings-theme = Motīvs
settings-theme-hint = { $platform ->
    [macos] “Sistēmas noklusējums” seko macOS gaišajam vai tumšajam režīmam.
    [linux] “Sistēmas noklusējums” seko sistēmas gaišajam vai tumšajam režīmam.
   *[windows] “Sistēmas noklusējums” seko Windows gaišajam vai tumšajam režīmam.
}
theme-system = Sistēmas noklusējums
theme-light = Gaišs
theme-dark = Tumšs

settings-language = Valoda
settings-language-system = { $platform ->
    [macos] Tāda pati kā macOS ({ $name })
    [linux] Tāda pati kā sistēmai ({ $name })
   *[windows] Tāda pati kā Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Programma, tās uzdevumu logi, Failu pārlūka izvēlne un priekšskatījuma rūts. Komandrinda paliek angļu valodā.
   *[other] Programma. Komandrinda paliek angļu valodā.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Tulkojums: Claude (MI).
settings-language-correct = Ieteikt labojumu
settings-language-pseudo = Pseidovaloda testēšanai

settings-extracting = Izvilkšana
settings-extract-overwrite = Ja fails jau pastāv
overwrite-ask = Vaicāt
overwrite-always = Aizstāt to
overwrite-newer = Aizstāt to, ja arhīva kopija ir jaunāka
overwrite-rename = Paturēt abus, pārdēvējot jauno
overwrite-never = Paturēt esošo failu
settings-links = Saites
settings-links-hint = Ja izslēgts, arhīva simboliskās un stingrās saites tiek izlaistas.
settings-links-check = Izveidot arhīvā esošās saites
settings-motw = Lejupielādes atzīme
settings-motw-hint = { $platform ->
    [macos] macOS pārbauda programmu, kas atzīmēta kā lejupielādēta no interneta, pirms tā pirmo reizi tiek atvērta.
   *[other] Windows brīdina, pirms tiek atvērti faili, kas atzīmēti kā lejupielādēti no interneta.
}
settings-motw-all = { $platform ->
    [macos] Saglabāt to izvilktajiem failiem, kā to dara Archive Utility
   *[other] Saglabāt to izvilktajiem failiem, kā to dara Failu pārlūks
}
settings-motw-none = Nesaglabāt to
settings-names = Nosaukumu kodējums
settings-names-hint = Nosaukumiem, ko arhīvs glabā kā baitus: zip arhīviem bez UTF-8 karodziņa un tar arhīviem. Katrā cilnē var izvēlēties savu.
settings-threads = Pavedieni
settings-extract-threads-hint = Zip un xz arhīviem. 0 nozīmē vienu katram kodolam; 1 — tikai vienu.

settings-editing = Rediģēšana
settings-editing-description = Failu pievienošana arhīvam no pievienošanas dialoglodziņa vai ar beezip add.
settings-edit-overwrite = Ja ieraksts jau pastāv

settings-creating = Izveide
settings-create-threads-hint = 0 nozīmē vienu katram kodolam.
settings-recovery = Atkopšanas dati
settings-recovery-hint = Jauniem .bhive arhīviem, kas izveidoti ar “Jauns arhīvs” vai komandrindā: ļauj komandai “Labot” atjaunot bojātās daļas baitu pa baitam.
settings-codec = Atsevišķa faila kodeks
settings-codec-hint = Ko izmanto beezip compress, ja kodeks nav norādīts.

settings-levels = Saspiešanas līmeņi
settings-levels-description = { $platform ->
    [windows] Līmenis, ar kādu BeeZip saspiež, ja jūs to neizvēlaties, piemēram, no Failu pārlūka izvēlnes vai komandrindas. Arī “Jauns arhīvs” un “Pievienot failus” sāk ar to. Zemāks ir ātrāks; augstāks dod mazākus failus. Kamēr nepārvietojat slīdni, katrs formāts patur savu noklusējumu.
   *[other] Līmenis, ar kādu BeeZip saspiež, ja jūs to neizvēlaties, piemēram, no komandrindas. Arī “Jauns arhīvs” un “Pievienot failus” sāk ar to. Zemāks ir ātrāks; augstāks dod mazākus failus. Kamēr nepārvietojat slīdni, katrs formāts patur savu noklusējumu.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Paredzēts { $what }.
settings-levels-and = { $first }, kā arī { $second }
settings-levels-files = { $list } failiem
settings-levels-streams = { $name } straumēm
settings-levels-archives = { $list } arhīviem
settings-levels-default-of = { $name } noklusējuma līmenis ir { $level }.
level-default = { $level } (noklusējums)
level-reset = Atjaunot { $name } noklusējumu
level-reset-all-title = Atjaunot noklusējumus
level-reset-title = Atjaunot noklusējumu ({ $level })

settings-limits = Ierobežojumi
settings-limits-description = Kas aptur zip bumbas un nekontrolējami augošus arhīvus. Tukšs lauks atjauno ierobežojuma noklusējumu.
settings-expansion = Izplešanās
settings-expansion-hint = Cik daudz arhīvs drīkst izplesties: izpakotais lielums pret saspiesto lielumu.
settings-entries = Ieraksti
settings-entries-hint = Lielākais ierakstu skaits, kas drīkst būt arhīvā.
settings-memory = Dekodētāja atmiņa
settings-memory-hint = MB katram dekodētājam.
settings-total = Kopējais lielums
settings-total-hint = Lielākais apjoms baitos, ko viens uzdevums drīkst izpakot.
settings-unlimited = Neierobežots

settings-job-windows = Uzdevumu logi
settings-job-windows-description = Failu pārlūka izvēlne atver vienu logu katram klikšķim: “Izvilkt šeit”, “Pārbaudīt arhīvu”, “Pievienot arhīvam…”
settings-when-done = Kad uzdevums ir pabeigts
settings-close-when-done = Aizvērt logu pēc sekmīgas izpildes, ja nekas netika izlaists vai pārdēvēts

settings-store = Microsoft Store
settings-store-description = Microsoft Store uztur šo BeeZip kopiju atjauninātu.
settings-store-local-cache = Šie iestatījumi atrodas Store pakotnes mapē, ko Windows noņem, kad BeeZip tiek atinstalēts.
settings-updates = Atjauninājumi
settings-updates-description = BeeZip vaicā GitHub pēc jaunākā laidiena. Atjauninājums tiek lejupielādēts un instalēts tikai tad, kad uz tā noklikšķināt.
settings-look-for-updates = Meklēt atjauninājumus
settings-updates-check = Kad BeeZip startē, ne biežāk kā reizi dienā

settings-mcp = MCP serveris
settings-mcp-description = Komandai beezip mcp, ko izmanto MI asistenti. Tās opcijas --root un --read-only ir svarīgākas par šiem iestatījumiem.
settings-mcp-roots = Drīkst rakstīt mapēs
settings-mcp-roots-hint = Viena mape katrā rindā. Ja nav nevienas, asistenti var lasīt arhīvus, bet neko nevar ierakstīt.
settings-read-only = Tikai lasīšana
settings-read-only-check = Piedāvāt tikai komandas, kas neko neieraksta

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Failu pārlūka izvēlne
explorer-description = BeeZip vienumi Failu pārlūka kontekstizvēlnē un BeeZip priekšskatījums tā priekšskatījuma rūtī jūsu Windows kontam.
explorer-menu = Izvēlne
explorer-checking = Notiek pārbaude…
explorer-only-windows = Failu pārlūka izvēlne ir pieejama tikai sistēmā Windows.
explorer-check-failed = Nevarēja pārbaudīt izvēlni: { $error }
explorer-installed-top = Instalēts: vienumi izvēlnes augšējā līmenī
explorer-installed-submenu = Instalēts: apakšizvēlne “BeeZip”
explorer-installed-modern-dev = Instalēts: Windows 11 izvēlne kā izstrādes pakotne
explorer-installed-modern = Instalēts: Windows 11 izvēlne
explorer-from-store = Nodrošina Microsoft Store pakotne
explorer-not-installed = Nav instalēts
explorer-other-store = Ir instalēts arī BeeZip no Microsoft Store, tāpēc Failu pārlūks rāda divas BeeZip izvēlnes. Atinstalējiet vienu no tām.
explorer-other-installer = Arī BeeZip no instalēšanas programmas vai pārnēsājamai kopijai ir izvēlne, tāpēc Failu pārlūks rāda divas BeeZip izvēlnes. Atinstalējiet vienu no tām vai noņemiet tās izvēlni tās iestatījumos.
explorer-install-question = Vai pievienot BeeZip Failu pārlūka kontekstizvēlnei?
explorer-install = Instalēt
explorer-repair-question = Vai vēlreiz reģistrēt BeeZip Failu pārlūka izvēlni? Tas izlabo izvēlni, kas vairs nedarbojas.
explorer-repair = Labot
explorer-remove-question = Vai noņemt BeeZip no Failu pārlūka kontekstizvēlnes? Šie iestatījumi paliek gadījumam, ja to instalēsiet vēlreiz.
explorer-remove = Noņemt
explorer-cancel = Atcelt
explorer-layout = Izkārtojums
explorer-layout-modern-hint = Windows 11 izvēlne vienmēr rāda apakšizvēlni.
explorer-layout-hint = Ja izslēgts, katrs vienums ir izvēlnes augšējā līmenī.
explorer-layout-check = Rādīt vienumus apakšizvēlnē “BeeZip”
explorer-items = Vienumi
explorer-items-hint = Arhīvu vienumi tiek rādīti tikai arhīviem.
explorer-preview = Priekšskatījuma rūts
explorer-preview-store-hint = Failu pārlūka priekšskatījuma rūts (Alt+P) parāda atlasītā arhīva saturu. Microsoft Store pakotnei priekšskatījums ir vienmēr, tāpēc, ja šis iestatījums ir izslēgts, rūtī tiek norādīts, ka priekšskatījumi ir izslēgti.
explorer-preview-hint = Failu pārlūka priekšskatījuma rūts (Alt+P) parāda atlasītā arhīva saturu, arī tad, ja šo tipu atver cita programma.
explorer-preview-check = Rādīt arhīva saturu priekšskatījuma rūtī
explorer-preview-skipped = { $count ->
    [zero] { $types } priekšskatījumu joprojām nodrošina cita programma.
    [one] { $types } priekšskatījumu joprojām nodrošina cita programma.
   *[other] { $types } priekšskatījumu joprojām nodrošina cita programma.
}
menu-item-open = Atvērt ar BeeZip
menu-item-open-folder = Atvērt kā mapi
menu-item-extract-here = Izvilkt šeit
menu-item-extract-folder = Izvilkt uz “a\”
menu-item-extract-to = Izvilkt uz…
menu-item-test = Pārbaudīt arhīvu
menu-item-close-folder = Aizvērt (atvērtai mapei)
menu-item-add-zip = Pievienot arhīvam “a.zip”
menu-item-add-bhive = Pievienot arhīvam “a.bhive”
menu-item-add-7z = Pievienot arhīvam “a.7z”
menu-item-add-tar-zst = Pievienot arhīvam “a.tar.zst”
menu-item-compress-to = Saspiest uz…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Lai atvērtu šo arhīvu ar tā paroli, nepieciešami { $need } GB atmiņas — vairāk nekā puse no šī datora { $total } GB. Citas programmas var palēnināties, līdz darbība būs pabeigta.
memory-question-ask = Vai izmantot tik daudz atmiņas?
memory-use = Izmantot
memory-dont = Neatvērt
update-store = Microsoft Store uztur šo BeeZip kopiju atjauninātu.
update-not-built = Šis BeeZip būvējums nemeklē atjauninājumus.
update-off = Atjauninājumu meklēšana ir izslēgta iestatījumos.
update-portable = Pārnēsājamā BeeZip kopija neinstalē atjauninājumus: lejupielādējiet jauno versiju no paziņojuma joslas.
update-none = Nav atjauninājuma, ko instalēt: vispirms pārbaudiet, vai ir atjauninājumi.
# { $error } is the updater's own message, in English.
update-download-failed = Atjauninājumu uz versiju { $version } nevarēja lejupielādēt: { $error }
update-install-failed = Atjauninājumu uz versiju { $version } nevarēja instalēt: { $error }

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
palette-theme = Motīvs: { $theme }
# Beside the theme in use now.
palette-current = pašreizējais

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automātiski: UTF-8, citādi Windows kodu lapa
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, ASV (437)
encoding-cp850 = DOS, Rietumeiropas (850)
encoding-cp852 = DOS, Centrāleiropas (852)
encoding-cp866 = DOS, kirilica (866)
encoding-cp932 = Japāņu, Shift-JIS (932)
encoding-euc-jp = Japāņu, EUC-JP
encoding-cp936 = Ķīniešu (vienkāršotā), GBK (936)
encoding-gb18030 = Ķīniešu (vienkāršotā), GB18030
encoding-cp950 = Ķīniešu (tradicionālā), Big5 (950)
encoding-cp949 = Korejiešu (949)
encoding-cp874 = Taju (874)
encoding-cp1250 = Windows, Centrāleiropas (1250)
encoding-cp1251 = Windows, kirilica (1251)
encoding-cp1252 = Windows, Rietumeiropas (1252)
encoding-cp1253 = Windows, grieķu (1253)
encoding-cp1254 = Windows, turku (1254)
encoding-cp1255 = Windows, ivrits (1255)
encoding-cp1256 = Windows, arābu (1256)
encoding-cp1257 = Windows, Baltijas (1257)
encoding-cp1258 = Windows, vjetnamiešu (1258)
encoding-koi8-r = Kirilica, KOI8-R
encoding-koi8-u = Kirilica, KOI8-U
encoding-iso-8859-1 = Latīņu-1 (ISO 8859-1)
encoding-iso-8859-2 = Latīņu-2 (ISO 8859-2)
encoding-iso-8859-5 = Kirilica (ISO 8859-5)
encoding-iso-8859-7 = Grieķu (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Vienumu { $name } nevar nolasīt: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [1] Darbojas { $count } uzdevums. Vai to atcelt un iziet?
    [zero] Darbojas { $count } uzdevumi. Vai tos atcelt un iziet?
    [one] Darbojas { $count } uzdevums. Vai tos atcelt un iziet?
   *[other] Darbojas { $count } uzdevumi. Vai tos atcelt un iziet?
}
close-guard-close-question = { $count ->
    [1] Darbojas { $count } uzdevums. Vai to atcelt un aizvērt?
    [zero] Darbojas { $count } uzdevumi. Vai tos atcelt un aizvērt?
    [one] Darbojas { $count } uzdevums. Vai tos atcelt un aizvērt?
   *[other] Darbojas { $count } uzdevumi. Vai tos atcelt un aizvērt?
}
close-guard-quit = Atcelt un iziet
close-guard-close = Atcelt un aizvērt
close-guard-keep-working = Turpināt darbu

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = { $name } lasīšana
job-adding = { $name } pievienošana
job-deleting = { $name } dzēšana
job-exporting = { $name } eksportēšana
job-making = { $name } izveide

## Buttons many dialogs share.

dialog-done = Gatavs
dialog-cancel = Atcelt
dialog-close = Aizvērt
dialog-browse = Pārlūkot…
dialog-dismiss = Nerādīt

## A tab's name encoding.

encoding-as-settings = Kā iestatījumos
encoding-hint = Nosaukumiem, ko arhīvs glabā kā baitus: zip arhīviem bez UTF-8 karodziņa un tar arhīviem. Izvēlieties citu, ja nosaukumi izskatās nepareizi.
encoding-title = Arhīva { $name } nosaukumu kodējums
encoding-read-as = Lasīt nosaukumus kā

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Izslēgts
recovery-amount-suggested = { $amount } (ieteicams)
# { $run } is a size: "31.2 MiB".
recovery-mends = salabo ne vairāk kā { $places ->
    [zero] { $places } bojātas vietas
    [one] { $places } bojātu vietu
   *[other] { $places } bojātas vietas
} vai { $run } pēc kārtas
recovery-mends-each-part = salabo ne vairāk kā { $places ->
    [zero] { $places } bojātas vietas
    [one] { $places } bojātu vietu
   *[other] { $places } bojātas vietas
} vai { $run } pēc kārtas katrā no { $parts ->
    [zero] { $parts } daļām
    [one] { $parts } daļas
   *[other] { $parts } daļām
}
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Pēdējā rediģēšana nav aptverta: { $size } ierakstīja BeeZip versija bez atkopšanas datiem.
recovery-no-damage = Atkopšanas datu aptvertajā daļā bojājumu nav.
recovery-damaged-own = Paši atkopšanas dati ir bojāti { $count ->
    [zero] { $count } vietās
    [one] { $count } vietā
   *[other] { $count } vietās
}
recovery-damaged = Bojāts { $count ->
    [zero] { $count } vietās
    [one] { $count } vietā
   *[other] { $count } vietās
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; atkopšanas dati to var salabot.
recovery-damage-too-much = { $where }: vairāk, nekā atkopšanas dati spēj salabot (ne vairāk kā { $places ->
    [zero] { $places } vietas
    [one] { $places } vietu
   *[other] { $places } vietas
} vai { $run } pēc kārtas).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [zero] { $count } bloki pašos atkopšanas datos
    [one] { $count } bloks pašos atkopšanas datos
   *[other] { $count } bloki pašos atkopšanas datos
}
repair-places = { $count ->
    [zero] { $count } bojātas vietas ({ $size })
    [one] { $count } bojāta vieta ({ $size })
   *[other] { $count } bojātas vietas ({ $size })
}
repair-places-and-own = { $places } un { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Arhīvs { $name } salabots uz vietas; atjaunots: { $rebuilt }
repair-mended-into = Arhīvs { $name } salabots failā { $out }; atjaunots: { $rebuilt }
repair-couldnt-mend = Arhīvu { $name } nevarēja salabot
repair-unmendable-parts = { $count ->
    [zero] { $count } daļas, kurās ir vairāk bojājumu, nekā to atkopšanas dati spēj salabot, atstātas, kā bija
    [one] { $count } daļa, kurā ir vairāk bojājumu, nekā tās atkopšanas dati spēj salabot, atstāta, kā bija
   *[other] { $count } daļas, kurās ir vairāk bojājumu, nekā to atkopšanas dati spēj salabot, atstātas, kā bija
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Arhīvs { $name } atgriezts pie versijas { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = arhīvs { $name } atgriezts pie versijas { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Arhīvs { $name } nebija jālabo: atkopšanas dati neatrod bojājumus
repair-not-needed = Arhīvs { $name } nebija jālabo

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Parole
slot-recovery-key = Atkopšanas atslēga
slot-public-key = Publiskā atslēga
slot-post-quantum-key = Pēckvantu publiskā atslēga
slot-rsa-certificate = RSA sertifikāts
slot-ec-p256 = EC sertifikāts vai Šis dators (P-256)
slot-ec-p384 = EC sertifikāts (P-384)
slot-security-key = Drošības atslēga vai Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Šis dators
way-security-key = Drošības atslēga
way-ec-p256 = EC sertifikāts (P-256)

recipient-empty = Ielīmējiet publisko atslēgu vai ierakstiet kontaktpersonas vārdu.
recipient-private-key = Tā ir privātā atslēga: ikviens, kam tā ir, var atvērt to, ko tā atver. Tās vietā ielīmējiet publisko atslēgu (age1…).
recipient-signing-key = Tā ir parakstīšanas atslēga (bzsig1…): tā pārbauda parakstus, un arhīvus tai nevar šifrēt.
recipient-unknown = Tā nav publiskā atslēga (age1… vai age1pq1…) vai kontaktpersonas vārds.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (jūsu)

protection-only-here-this-pc = “Šis dators” to atver tikai šajā datorā. Pievienojiet arī paroli, atkopšanas atslēgu, drošības atslēgu vai kādas personas atslēgu, lai to varētu atvērt citur.
protection-only-here-hello = Windows Hello to atver tikai šajā datorā. Pievienojiet arī paroli, atkopšanas atslēgu, drošības atslēgu vai kādas personas atslēgu, lai to varētu atvērt citur.
protection-only-here-both = “Šis dators” un Windows Hello to atver tikai šajā datorā. Pievienojiet arī paroli, atkopšanas atslēgu, drošības atslēgu vai kādas personas atslēgu, lai to varētu atvērt citur.
protection-others-could-forge = Ikviens, kas var to atvērt, varētu arī izveidot arhīvu, ko atver jūsu parole.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Izturīgs pret kvantu datoriem: visi piekļuves veidi ir pēckvantu.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [zero] Nav izturīgs pret kvantu datoriem: { $names } izmanto klasiskas atslēgas.
    [one] Nav izturīgs pret kvantu datoriem: { $names } izmanto klasiskas atslēgas.
   *[other] Nav izturīgs pret kvantu datoriem: { $names } izmanto klasiskas atslēgas.
}

recovery-key-length = Atkopšanas atslēgā ir 48 cipari; šajā ir { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Grupā { $group } ({ $digits }) ir drukas kļūda.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = { $bits ->
    [zero] Aptuveni { $bits } biti: ļoti vāja, uzminama acumirklī.
    [one] Aptuveni { $bits } bits: ļoti vāja, uzminama acumirklī.
   *[other] Aptuveni { $bits } biti: ļoti vāja, uzminama acumirklī.
}
strength-weak = { $bits ->
    [zero] Aptuveni { $bits } biti: vāja. Četri vai vairāk nejauši vārdi ir drošāki.
    [one] Aptuveni { $bits } bits: vāja. Četri vai vairāk nejauši vārdi ir drošāki.
   *[other] Aptuveni { $bits } biti: vāja. Četri vai vairāk nejauši vārdi ir drošāki.
}
strength-good = { $bits ->
    [zero] Aptuveni { $bits } biti: laba.
    [one] Aptuveni { $bits } bits: laba.
   *[other] Aptuveni { $bits } biti: laba.
}
strength-strong = { $bits ->
    [zero] Aptuveni { $bits } biti: stipra.
    [one] Aptuveni { $bits } bits: stipra.
   *[other] Aptuveni { $bits } biti: stipra.
}

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Windows Projected File System pārbaude
folders-turning-on-projfs = Windows Projected File System ieslēgšana
folders-extracting-into = { $name } izvilkšana mapē
folders-opening-as = { $name } atvēršana kā mapi
folders-opening = { $name } atvēršana
folders-closing = { $name } aizvēršana
folders-pick-title = Atvērt kā mapi
folders-left-out-links = { $count ->
    [zero] { $count } saites
    [one] { $count } saite
   *[other] { $count } saites
}
folders-left-out-names = { $count ->
    [zero] { $count } nosaukumi, ko Windows nevar saglabāt
    [one] { $count } nosaukums, ko Windows nevar saglabāt
   *[other] { $count } nosaukumi, ko Windows nevar saglabāt
}
folders-left-out-unsafe = { $count ->
    [zero] { $count } nedroši ceļi
    [one] { $count } nedrošs ceļš
   *[other] { $count } nedroši ceļi
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [1] Netiek rādīts: { $list }
    [zero] Netiek rādīti: { $list }
    [one] Netiek rādīti: { $list }
   *[other] Netiek rādīti: { $list }
}
folders-open-already = Tas jau bija atvērts mapē { $path }
folders-opened-copy = Kopija, izvilkta mapē { $path }; “Aizvērt” to noņem
folders-opened-in = Mapē { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Arhīvs { $name } ir atvērts kā kopija
folders-open-as-folder = Arhīvs { $name } ir atvērts kā mape
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [1] { $whose ->
        [added] jūsu pievienoto failu
        [changed] jūsu mainīto failu
       *[both] jūsu pievienoto vai mainīto failu
    }
    [zero] { $whose ->
        [added] { $count } jūsu pievienotos failus
        [changed] { $count } jūsu mainītos failus
       *[both] { $count } jūsu pievienotos vai mainītos failus
    }
    [one] { $whose ->
        [added] { $count } jūsu pievienoto failu
        [changed] { $count } jūsu mainīto failu
       *[both] { $count } jūsu pievienoto vai mainīto failu
    }
   *[other] { $whose ->
        [added] { $count } jūsu pievienotos failus
        [changed] { $count } jūsu mainītos failus
       *[both] { $count } jūsu pievienotos vai mainītos failus
    }
}
# { $subject } is the phrase above.
folders-added-put = BeeZip ievietoja { $subject } arhīvā { $archive }
folders-added-moved = BeeZip pārvietoja { $subject } uz mapi { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = BeeZip pārvietoja { $subject } uz mapi { $folder }, nevis ievietoja arhīvā { $archive }: { $why }
folders-added-deleted = BeeZip izdzēsa { $subject }
folders-closed = Aizvērts: { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Aizvērts: { $name }. { $line }
folders-closed-unchanged = Aizvērts: { $name }, taču arhīvs netika mainīts
folders-added-question = { $count ->
    [zero] { $whose ->
        [added] Šajā mapē ir { $count } jūsu pievienoti faili. Aizverot mapi, tā tiek noņemta.
        [changed] Šajā mapē ir { $count } jūsu mainīti faili. Aizverot mapi, tā tiek noņemta.
       *[both] Šajā mapē ir { $count } jūsu pievienoti vai mainīti faili. Aizverot mapi, tā tiek noņemta.
    }
    [one] { $whose ->
        [added] Šajā mapē ir { $count } jūsu pievienots fails. Aizverot mapi, tā tiek noņemta.
        [changed] Šajā mapē ir { $count } jūsu mainīts fails. Aizverot mapi, tā tiek noņemta.
       *[both] Šajā mapē ir { $count } jūsu pievienots vai mainīts fails. Aizverot mapi, tā tiek noņemta.
    }
   *[other] { $whose ->
        [added] Šajā mapē ir { $count } jūsu pievienoti faili. Aizverot mapi, tā tiek noņemta.
        [changed] Šajā mapē ir { $count } jūsu mainīti faili. Aizverot mapi, tā tiek noņemta.
       *[both] Šajā mapē ir { $count } jūsu pievienoti vai mainīti faili. Aizverot mapi, tā tiek noņemta.
    }
}
folders-item-changed = { $name } (mainīts)
folders-item-gone = { $name } (izdzēsts)
folders-close-title = Aizvērt mapi
folders-none-open = Neviens arhīvs nav atvērts kā mape.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Arhīvs { $name } palika atvērts kā mape, kad BeeZip vai Windows pēdējoreiz beidza darbu, un tagad ir aizvērts. Jūsu pievienotie vai mainītie faili atrodas šeit: { $where }.
folders-cleaned-several = { $count ->
    [zero] { $count } mapes palika atvērtas, kad BeeZip vai Windows pēdējoreiz beidza darbu, un tagad ir aizvērtas. Jūsu pievienotie vai mainītie faili atrodas šeit: { $where }.
    [one] { $count } mape palika atvērta, kad BeeZip vai Windows pēdējoreiz beidza darbu, un tagad ir aizvērta. Jūsu pievienotie vai mainītie faili atrodas šeit: { $where }.
   *[other] { $count } mapes palika atvērtas, kad BeeZip vai Windows pēdējoreiz beidza darbu, un tagad ir aizvērtas. Jūsu pievienotie vai mainītie faili atrodas šeit: { $where }.
}
folders-cleaned-one = Viena mape palika atvērta, kad BeeZip vai Windows pēdējoreiz beidza darbu, un tagad ir aizvērta. Jūsu pievienotie vai mainītie faili atrodas šeit: { $where }.
folders-kept-title = Jūsu pievienotie vai mainītie faili ir saglabāti

job-extracting = { $name } izvilkšana
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = { $what } izvilkšana no arhīva { $name }
job-extracting-items-from = { $count ->
    [zero] { $count } vienumu izvilkšana no arhīva { $name }
    [one] { $count } vienuma izvilkšana no arhīva { $name }
   *[other] { $count } vienumu izvilkšana no arhīva { $name }
}
job-measuring = { $name } lieluma noteikšana

## Dragging files out of an archive into Explorer.

drag-failed = Vilkšana ārā
drag-changed-since-signed = Tas tika mainīts pēc parakstīšanas, tāpēc tā failus nevar izvilkt ar vilkšanu: ja tie joprojām ir vajadzīgi, izvelciet tos no šejienes.
drag-too-big = Tie ir { $size } — vairāk nekā { $cap }, ko var vilkt: Failu pārlūks nereaģētu, līdz viss būtu izvilkts. Tā vietā izvelciet to no šejienes.

## Unlocking an encrypted archive.

unlock-kept = BeeZip patur šo arhīvu atbloķētu, līdz aizverat tā cilni, un nekad nesaglabā to, ko ievadāt.

job-opening = { $name } atvēršana
# { $what } is a file in the archive { $name }.
job-updating-in = { $what } atjaunināšana arhīvā { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip parakstīšanas atslēga (ML-DSA-65 un Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algoritms, ko BeeZip nepazīst
# Whom a signature is from, inside the lines below.
signer-you = { $name } (jūs)
signer-expired = { $name } (sertifikāta derīgums ir beidzies)
signer-revoked = { $name } (sertifikāts ir atsaukts)
signer-unknown = nezināms parakstītājs
signer-own-key = { $name } (jūsu parakstīšanas atslēga)
signer-certificate = { $subject } (sertifikāts)
signatures-changed = Mainīts pēc parakstīšanas
signatures-unchecked = { $count ->
    [1] Parakstīts, bet parakstu nevarēja pārbaudīt
    [zero] Parakstīts, bet parakstus nevarēja pārbaudīt
    [one] Parakstīts, bet parakstus nevarēja pārbaudīt
   *[other] Parakstīts, bet parakstus nevarēja pārbaudīt
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Parakstīja { $signers }
signatures-signed-by-unchecked = Parakstīja { $signers }; vēl { $count ->
    [zero] { $count } parakstus
    [one] { $count } parakstu
   *[other] { $count } parakstus
} nevarēja pārbaudīt
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] Arī tā paraksts tiek noņemts. Pēc tam BeeZip piedāvā to atkal parakstīt ar jūsu atslēgu { $keys }.
    [zero] Arī tā { $count } paraksti tiek noņemti. Pēc tam BeeZip piedāvā to atkal parakstīt ar jūsu atslēgu { $keys }.
    [one] Arī tā { $count } paraksts tiek noņemts. Pēc tam BeeZip piedāvā to atkal parakstīt ar jūsu atslēgu { $keys }.
   *[other] Arī tā { $count } paraksti tiek noņemti. Pēc tam BeeZip piedāvā to atkal parakstīt ar jūsu atslēgu { $keys }.
}
signatures-dropped = { $count ->
    [1] Arī tā paraksts tiek noņemts: atkal to var parakstīt tikai tā parakstītājs.
    [zero] Arī tā { $count } paraksti tiek noņemti: atkal to var parakstīt tikai tā parakstītāji.
    [one] Arī tā { $count } paraksts tiek noņemts: atkal to var parakstīt tikai tā parakstītāji.
   *[other] Arī tā { $count } paraksti tiek noņemti: atkal to var parakstīt tikai tā parakstītāji.
}

keys-reading = Jūsu atslēgu nolasīšana
certificates-reading = Jūsu sertifikātu nolasīšana
certificate-expired-warning = tā sertifikāta derīgums ir beidzies, taču tas netraucē atvērt arhīvu
certificate-untrusted-warning = sistēma neuzticas tā sertifikātam, taču tas netraucē atvērt arhīvu

## Changing an archive.

edit-earlier-version = Agrākā versija ir tikai lasāma.
edit-reading = Notiek arhīva lasīšana…
delete-question-one = Vai dzēst vienumu { $name } no arhīva { $archive }?
delete-question = { $count ->
    [zero] Vai dzēst { $count } vienumus no arhīva { $archive }?
    [one] Vai dzēst { $count } vienumu no arhīva { $archive }?
   *[other] Vai dzēst { $count } vienumus no arhīva { $archive }?
}
rename-empty = Nosaukums nevar būt tukšs.
rename-separator = Nosaukumā nedrīkst būt / vai \.
rename-dots = Nosaukums nevar būt { $name }.

## The Open dialog's file types.

filter-archives = Arhīvi
filter-all-files = Visi faili

## The main window.

app-not-archive = { $name } nav arhīvs
app-not-archive-pack = BeeZip var to iepakot jaunā arhīvā: nometiet to logā.
app-open-title = Atvērt arhīvu
app-opening = Atvēršana
app-update-title = Atjaunināt no mapes
app-recovery-data-title = Pievienot atkopšanas datus
app-recovery-data-not-now = Arhīvam { $name } pašlaik nevar pievienot atkopšanas datus.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Atkopšanas dati var būt tikai .bhive arhīvam; { $name } ir { $format } arhīvs.
app-still-reading = Arhīvs { $name } joprojām tiek lasīts.
app-protection-title = Kas var atvērt šo arhīvu
app-protection-earlier = { $name } ir agrāka versija: mainiet, kas var atvērt arhīvu, tā paša cilnē.
app-protection-not-encrypted = { $name } nav šifrēts .bhive arhīvs: tam nav piekļuves veidu, ko mainīt.
app-sign-title = Parakstīt
app-sign-not-now = Arhīvu { $name } pašlaik nevar parakstīt.
app-sign-only-bhive = Parakstīt var tikai .bhive arhīvu; { $name } ir { $format } arhīvs.
app-drop-cant-edit = Arhīvu { $name } nevar rediģēt: nometiet, lai iepakotu failus jaunā arhīvā
app-drop-add = Nometiet, lai pievienotu arhīvam { $name }
app-drop-open = Nometiet arhīvu, lai to atvērtu, vai failus, lai tos iepakotu

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Atvērt arhīvu…
palette-open-as-folder = Atvērt arhīvu kā mapi…
palette-new = Jauns arhīvs…
palette-extract = Izvilkt arhīvu { $name }…
palette-test = Pārbaudīt arhīvu { $name }
palette-open-folder = Atvērt arhīvu { $name } kā mapi
palette-add-files = Pievienot failus arhīvam { $name }…
palette-add-folder = Pievienot mapi arhīvam { $name }…
palette-update = Atjaunināt arhīvu { $name } no mapes…
palette-rename = Pārdēvēt arhīvā { $name }
palette-delete = Dzēst atlasītos vienumus no arhīva { $name }
palette-convert = Konvertēt arhīvu { $name }…
palette-info = Informācija par arhīvu { $name }
palette-encoding = Arhīva { $name } nosaukumu kodējums…
palette-protection = Kas var atvērt arhīvu { $name }…
palette-sign = Parakstīt arhīvu { $name }…
palette-recovery-data = Pievienot atkopšanas datus arhīvam { $name }…
palette-repair = Labot arhīvu { $name }…
palette-close = Aizvērt arhīvu { $name }
palette-bench = Kodeku veiktspējas tests…
palette-settings = Iestatījumi…
palette-about = Par BeeZip

job-testing = { $name } pārbaude

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Pievienot failus arhīvam { $name }
browser-pick-folder-title = Pievienot mapi arhīvam { $name }
browser-test-damaged = Arhīvs { $name } ir bojāts
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Visi ieraksti joprojām ir nolasāmi.
browser-test-ok = Arhīvs { $name } ir kārtībā
browser-test-checked = { $count ->
    [zero] Pārbaudīti { $count } ieraksti, { $size }.
    [one] Pārbaudīts { $count } ieraksts, { $size }.
   *[other] Pārbaudīti { $count } ieraksti, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Ceļš
browser-up = Vienu mapi uz augšu
browser-up-title = Vienu mapi uz augšu (Backspace)
browser-listing-cancelled = Saraksta veidošana tika atcelta.
browser-couldnt-open = Nevarēja atvērt arhīvu { $name }
browser-list-again = Veidot sarakstu vēlreiz
browser-open-left = Atvērt to, kas palicis
browser-open-left-hint = Šī arhīva beigu trūkst. BeeZip tomēr var parādīt un izvilkt failus, kas ir pieejamajā daļā.
browser-opening = Notiek arhīva { $name } atvēršana…
browser-extract-title = Izvilkt (Ctrl+E)
browser-extract-selected = { $count ->
    [zero] Izvilkt { $count } vienumus
    [one] Izvilkt { $count } vienumu
   *[other] Izvilkt { $count } vienumus
}
browser-extract-all = Izvilkt visu
browser-test-title = Pārbaudīt arhīva integritāti
browser-test = Pārbaudīt
browser-open-folder = Atvērt kā mapi
browser-open-folder-title = Atvērt kā mapi: Failu pārlūks rāda arhīva failus, un tos var atvērt jebkura programma
browser-info = Informācija par arhīvu
browser-add-files = Pievienot failus…
browser-add-folder = Pievienot mapi…
browser-update = Atjaunināt no mapes…
browser-rename = Pārdēvēt
browser-rename-title = Pārdēvēt (F2)
browser-delete = Dzēst
browser-delete-title = Dzēst (Del)
browser-convert = Konvertēt…
browser-convert-title = Konvertēt citā formātā…
browser-sign = Parakstīt…
browser-sign-title = Parakstīt vai noņemt parakstus…
browser-resize-tree = Mainīt mapju koka platumu
browser-resize-preview = Mainīt priekšskatījuma izmēru
browser-items = { $count ->
    [zero] { $count } vienumi
    [one] { $count } vienums
   *[other] { $count } vienumi
}
browser-selected = { $count ->
    [zero] Atlasīti { $count } vienumi
    [one] Atlasīts { $count } vienums
   *[other] Atlasīti { $count } vienumi
}
browser-version-of = Versija { $version } no { $versions }, tikai lasāma
browser-version = Versija { $version }, tikai lasāma
browser-cut-short = Pēdējā rediģēšana tika pārtraukta
browser-missing-volumes = Ne visi sējumi ir pieejami
browser-short-volumes = Ne visi sējumi ir pilnīgi
browser-incomplete = Nepilnīgs: redzams tas, kas palicis
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nevar rediģēt: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, saspiests līdz { $packed }{ $encrypted ->
    [yes] , šifrēts
   *[no] { "" }
}{ $solid ->
    [yes] , vienlaidu
   *[no] { "" }
}

job-listing = { $name } saraksta veidošana
job-compacting = { $name } sablīvēšana
job-repairing = { $name } labošana
job-reading-versions = { $name } versiju nolasīšana

## An archive's info.

info-reading = Notiek lasīšana…
info-format = Formāts
info-version = Versija
# After the version: "3 of 5, read-only".
info-read-only = , tikai lasāma
info-levels = Līmeņi
info-entries = Ieraksti
info-entries-value = { $entries }: { $files ->
    [zero] { $files } faili
    [one] { $files } fails
   *[other] { $files } faili
}, { $dirs ->
    [zero] { $dirs } mapes
    [one] { $dirs } mape
   *[other] { $dirs } mapes
}, { $links ->
    [zero] { $links } saites
    [one] { $links } saite
   *[other] { $links } saites
}
info-size = Lielums
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, saspiests līdz { $packed } ({ $ratio })
info-methods = Metodes
info-encryption = Šifrēšana
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nav
info-encryption-some = Daži ieraksti{ $names ->
    [yes] , ieskaitot nosaukumus
   *[no] { "" }
}
info-encryption-all = Visi ieraksti{ $names ->
    [yes] , ieskaitot nosaukumus
   *[no] { "" }
}
info-solid = Vienlaidu
info-solid-blocks = { $solid ->
    [yes] Jā
   *[no] Nē
} ({ $count ->
    [zero] { $count } bloki
    [one] { $count } bloks
   *[other] { $count } bloki
})
info-yes = Jā
info-no = Nē
info-sfx = Pašizvelkošs
info-volumes = Sējumi
info-missing-volumes = Trūkstošie sējumi
info-missing-volumes-hint = Failus, kuru baiti kaut daļēji ir tajos, nevar izvilkt. Pārējos var.
info-short-volumes = Saīsinātie sējumi
info-short-volumes-hint = Failus, kuru baiti kaut daļēji ir aiz šo sējumu beigām, nevar izvilkt. Pārējos var.
info-locked = Bloķēts
info-locked-value = Jā, pret izmaiņām
info-recovery-record = Atkopšanas ieraksts
info-comment = Komentārs
info-note = Piezīme

## A .bhive's versions, in its info.

versions-of = { $version } no { $versions }
versions-repair-question = Vai labot arhīvu { $name }?
versions-repair-body = Tā rediģēšana tika pārtraukta. BeeZip to atgriež pie versijas { $version } — pēdējās pilnīgās versijas — tādu, kāds tas bija pirms šīs rediģēšanas. Tas, ko rediģēšana ierakstīja, tiek zaudēts.
versions-repair-body-size = Tā rediģēšana tika pārtraukta. BeeZip to atgriež pie versijas { $version } — pēdējās pilnīgās versijas — tādu, kāds tas bija pirms šīs rediģēšanas. Tas, ko rediģēšana ierakstīja ({ $size }), tiek zaudēts.
versions-repair = Labot
versions-repair-button = Labot…
versions-cut-short = Arhīva { $name } rediģēšana tika pārtraukta.
versions-cut-short-shown = BeeZip rāda versiju { $version } — pēdējo pilnīgo versiju. Pēc tās rediģēšana atstāja { $size }, ko var nogriezt.
versions-cut-short-shown-earlier = BeeZip rāda versiju { $version } — pēdējo pilnīgo versiju. Pēc tās rediģēšana atstāja { $size }, ko var nogriezt. Lai to labotu, atveriet paša arhīva cilni.
versions-title = Versijas
versions-description = Katra rediģēšana papildina failu un patur iepriekšējo versiju, ko var atvērt tikai lasīšanai, līdz arhīvs tiek sablīvēts.
versions-written = Ierakstīta
versions-signed = Parakstīta
versions-open = Atvērt
versions-current = (pašreizējā)
versions-not-recorded = Nav reģistrēts
versions-shown-here = Rādīta šeit
versions-open-current = Atvērt pašreizējo versiju
versions-open-version = Atvērt versiju { $version }
versions-open-version-title = Atvērt versiju { $version } tikai lasīšanai cilnē
versions-earlier-use = Agrāko versiju aizņemtā vieta
versions-compact = Sablīvēt…
compact-title = Vai sablīvēt arhīvu { $name }?
compact-description = BeeZip to ieraksta no jauna bez tā, ko izmanto tikai tā agrākās versijas. Versijas, ko tas nepatur, pēc tam nevar atvērt.
compact-description-size = BeeZip to ieraksta no jauna bez tā, ko izmanto tikai tā agrākās versijas ({ $size }, ja netiek paturēta neviena). Versijas, ko tas nepatur, pēc tam nevar atvērt.
compact = Sablīvēt
compact-keep = Paturamās agrākās versijas
compact-keep-none = Paliek tikai pašreizējā versija.
compact-keep-some = { $count ->
    [1] Paliek pašreizējā versija un versija pirms tās.
    [zero] Paliek pašreizējā versija un { $count } versijas pirms tās.
    [one] Paliek pašreizējā versija un { $count } versija pirms tās.
   *[other] Paliek pašreizējā versija un { $count } versijas pirms tās.
}
compact-recovery-own = Paturēt esošos: { $amount }
compact-recovery-none = Nav, tāpat kā tagad
compact-recovery-off = Izslēgts: neiekļaut
compact-recovery-off-hint = Sablīvētajam arhīvam atkopšanas datu nebūs.
compact-recovery-own-hint = Viens bloks visam sablīvētajam arhīvam ar esošo apjomu.

## The tab strip.

tabs-label = Atvērtie arhīvi
tabs-open = Atvērt
tabs-open-title = Atvērt arhīvu (Ctrl+O)
tabs-new = Jauns arhīvs
tabs-new-title = Jauns arhīvs (Ctrl+N)
tabs-commands = Komandas
tabs-commands-title = Visas komandas (Ctrl+K)

## The entry list's columns.

column-name = Nosaukums
column-size = Lielums
column-packed = Saspiests
column-modified = Modificēts
column-method = Metode
column-crc = CRC
column-encrypted = Šifrēts
column-name-sort = Kārtot pēc nosaukuma
column-size-sort = Kārtot pēc lieluma
column-packed-sort = Kārtot pēc saspiestā lieluma
column-modified-sort = Kārtot pēc modificēšanas datuma
column-method-sort = Kārtot pēc metodes
column-crc-sort = Kārtot pēc CRC
column-encrypted-sort = Kārtot pēc šifrēšanas
# { $share } is a percentage: "36%".
entries-packed-share = { $share } no tā lieluma
entries-loading = Notiek ielāde

## The folder tree.

tree-label = Mapes
tree-open = Izvērst mapi { $name }
tree-close = Sakļaut mapi { $name }
tree-failed = Nevarēja izveidot šīs mapes sarakstu.

job-planning = { $name } izvilkšanas plānošana
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Kā iestatījumos: { $value }

## The extract dialog.

extract-title = Izvilkt arhīvu { $name }
extract = Izvilkt
extract-to-title = Izvilkt uz
extract-show-plan = Rādīt plānu
extract-changed-since-signed = Arhīvs { $name } tika mainīts pēc parakstīšanas: tas, ko izvelkat, var nebūt tas, ko izveidoja parakstītājs.
extract-anyway = Tomēr izvilkt
extract-destination = Mērķis
extract-smart = Mapē ar arhīva nosaukumu, ja tajā ir vairāk nekā viens vienums
extract-all-entries = Visi ieraksti
extract-selected-none = Atlasītie ieraksti (nav atlasīts neviens)
extract-selected = Atlasītie ieraksti ({ $count })
extract-existing = Esošie faili
extract-overwrite-ask = Vaicāt katru reizi
extract-overwrite-always = Aizstāt
extract-overwrite-newer = Aizstāt, ja arhīva kopija ir jaunāka
extract-overwrite-rename = Paturēt abus (pārdēvēt jauno)
extract-overwrite-never = Izlaist
extract-password-hint = Tikai šifrētiem ierakstiem.
extract-strip = Noņemt mapes
extract-strip-hint = Tik daudz sākuma mapju tiek noņemts no katra ceļa.
extract-links = Izveidot simboliskās saites, kas paliek mērķa mapē
extract-plan-empty = Nekas netiktu izvilkts.
extract-plan = { $count ->
    [zero] Tiktu ierakstīti { $count } ieraksti:
    [one] Tiktu ierakstīts { $count } ieraksts:
   *[other] Tiktu ierakstīti { $count } ieraksti:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (izlaists: { $why })

job-converting = { $name } konvertēšana uz { $output }
job-creating = { $name } izveide

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Nav
level-name-fast = Ātrs
level-name-balanced = Līdzsvarots
level-name-high = Augsts
level-name-max = Maksimāls
level-note-none = Bez saspiešanas
level-note-fast = zstd 3: visātrākais
level-note-balanced = zstd 6: ātrs un mazs
level-note-high = LZMA2: mazāks, daudz lēnāks
level-note-max = LZMA2: vismazākais, vislēnākais
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } — visātrākais, { $max } — vismazākais
# { $value } is a level, or a level's name.
create-default = Noklusējums: { $value }.
create-default-configured = Noklusējums: { $value } (no iestatījumiem).
create-recovery-hint = Ļauj komandai “Labot” atjaunot bojātās arhīva daļas baitu pa baitam.
create-recovery-hint-off = Ļauj komandai “Labot” atjaunot bojātās arhīva daļas baitu pa baitam. Pēc noklusējuma izslēgts.
create-recovery-hint-configured = Ļauj komandai “Labot” atjaunot bojātās arhīva daļas baitu pa baitam. Noklusējums: { $amount } (no iestatījumiem).
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versija { $version })
convert-keep-ways = Saglabāt, kas var to atvērt
convert-keep-ways-count = { $count ->
    [zero] Saglabāt, kas var to atvērt: tā { $count } piekļuves veidi
    [one] Saglabāt, kas var to atvērt: tā { $count } piekļuves veids
   *[other] Saglabāt, kas var to atvērt: tā { $count } piekļuves veidi
}
create-no-inputs = Pievienojiet failus vai mapes, ko iepakot.
create-no-output = Izvēlieties, kur to saglabāt.
convert-drops-encryption-password = Arhīvs { $name } ir šifrēts: piešķiriet jaunajam arhīvam paroli vai ierakstiet tā ierakstus bez tās.
convert-drops-encryption-way = Arhīvs { $name } ir šifrēts: piešķiriet jaunajam arhīvam piekļuves veidu vai ierakstiet tā ierakstus bez tā.
convert-drops-encryption-format = Arhīvs { $name } ir šifrēts, bet { $format } nevar būt šifrēts: ierakstiet tā ierakstus bez paroles vai izvēlieties citu formātu.
create-weaker-zip = Zip šifrēšana atstāj nosaukumus, lielumus un datumus nolasāmus, un tās paroles ir ātri uzminamas. .bhive paslēpj visu un padara katru minējumu lēnu.
create-weaker-7z = 7z šifrēšana nepamana mainītus baitus, un tās paroles ir ātrāk uzminamas. .bhive paslēpj visu un padara katru minējumu lēnu.
create-use-bhive = Izmantot .bhive
inputs-add-files-title = Pievienot failus
inputs-add-folders-title = Pievienot mapes
inputs-label = Faili un mapes
inputs-list = Pievienotie vienumi
inputs-empty = Pievienojiet failus vai mapes vai nometiet tos šeit.
inputs-remove = Noņemt vienumu { $name }
convert-title = Konvertēt arhīvu { $name }
convert = Konvertēt
create = Izveidot
create-instead = Tā vietā faili tiek ievietoti jaunā arhīvā.
convert-source = Avots
create-save-as = Saglabāt kā
create-level = Līmenis
create-solid = Saspiest failus kopā: mazāks apjoms, bet viena faila nolasīšana ir lēnāka
create-threads-hint = Tukšs — izmanto konfigurācijas iestatījumu; 0 — viens katram kodolam.
create-password-hint = Atstājiet tukšu, ja šifrēšana nav vajadzīga.
create-zipcrypto = ZipCrypto (vāja, veciem rīkiem)
create-encrypt-names = Šifrēt arī failu nosaukumus
convert-who-can-open = Kas var to atvērt
convert-keeps-ways-hint = Jaunais arhīvs atveras tāpat kā { $name }. Pēc tam to var mainīt ar “Kas var atvērt šo arhīvu”.
convert-new-ways = Jauni piekļuves veidi, kas izvēlēti tālāk
convert-decrypt = Ierakstīt arhīva { $name } šifrētos ierakstus bez paroles
convert-or-password = Vai arī piešķiriet jaunajam arhīvam paroli augstāk.
convert-or-way = Vai arī piešķiriet jaunajam arhīvam piekļuves veidu augstāk.
convert-cant-encrypt = { $format } nevar šifrēt.
create-volumes = Sadalīt sējumos
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Lielums, piemēram, 100m, 4g vai 700MB. Tukšs — viens fails.
create-volumes-none = Nav
create-exclude = Izslēgt
create-exclude-hint = Viens paraugs katrā rindā, piemēram, *.tmp vai node_modules.

job-adding-to = Pievienošana arhīvam { $name }
job-checking = { $name } izmaiņu pārbaude
job-updating = { $name } atjaunināšana

## Adding files to an archive.

edit-overwrite-ask = Vaicāt katru reizi
edit-overwrite-always = Aizstāt arhīva ierakstu
edit-overwrite-newer = Aizstāt to, ja fails ir jaunāks
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Paturēt abus, pievienojot jauno kā “nosaukums (1)”
edit-overwrite-never = Izlaist failu
add-no-inputs = Pievienojiet failus vai mapes, ko tajā ievietot.
add-password-names = Ierakstiet arhīva paroli: tā nosaukumi ir šifrēti.
add-password-new = Ierakstiet paroli jaunajiem failiem vai nešifrējiet tos.
add-names-encrypted-hint = Arhīva nosaukumi ir šifrēti, tāpēc jaunajiem failiem tiek izmantota tā parole.
add-unencrypted-hint = Jaunie faili tiek pievienoti nešifrēti, līdzās šifrētajiem.
add-encrypt = Šifrēt jaunos failus
add-title = Pievienot arhīvam { $name }
add = Pievienot
add-into = Mapē
add-into-hint = Mape arhīvā; tukšs — augšējais līmenis. Ja tās nav, tā tiek izveidota.
add-into-top = Arhīva augšējais līmenis
add-already-there = Jau ir arhīvā
add-already-there-hint = Ja arhīvā ir ieraksts ar faila ceļu.
add-method-hint = Jaunajiem failiem.
add-level-whole = Viss arhīvs tiek no jauna saspiests ar šo līmeni.
add-level-own = Arhīva līmenis: { $level }.
add-protection = Aizsardzība
add-protection-hint = Jaunie faili tiek šifrēti tāpat kā pārējie, un tos atver tie paši piekļuves veidi. Lai mainītu, kas var to atvērt, izmantojiet “Kas var atvērt šo arhīvu”.
add-drops-signatures = { $count ->
    [1] Pievienošana maina tā saturu, tāpēc tā paraksts tiek noņemts. Parakstiet to atkal šeit.
    [zero] Pievienošana maina tā saturu, tāpēc tā { $count } paraksti tiek noņemti. Parakstiet to atkal šeit.
    [one] Pievienošana maina tā saturu, tāpēc tā { $count } paraksts tiek noņemts. Parakstiet to atkal šeit.
   *[other] Pievienošana maina tā saturu, tāpēc tā { $count } paraksti tiek noņemti. Parakstiet to atkal šeit.
}
add-sign-hint = Parakstīt arhīvu, kad faili ir pievienoti.

## Updating an archive from a folder.

update-title = Atjaunināt arhīvu { $name } no mapes
update-no-folder = Izvēlieties mapi, no kuras to atjaunināt.
update-nothing = Nav ko atjaunināt: arhīvs atbilst mapei.
update-new = Jauns
update-changed = Mainīts
update-unchanged = Nemainīts
update-gone = Vairs nav
update-description = Jaunie faili tiek pievienoti, un mainītie tiek aizstāti. Pārējā arhīva daļa netiek skarta.
update = Atjaunināt
update-folder = Mape
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Tās faili atrodas arhīvā mapē { $path }/, kā tos saglabā “Pievienot mapi”.
update-folder-placeholder = Mape diskā
update-into-hint = Mape arhīvā, kurai tā tika pievienota; tukšs — augšējais līmenis.
update-changes = Izmaiņas
update-remove = Izņemt failus, kuru vairs nav
update-content = Salīdzināt saturu (lēnāk)
update-content-hint = Fails, kura baiti atšķiras, ir mainīts.
update-time-hint = Fails, kura lielums vai modificēšanas laiks atšķiras, ir mainīts.
update-protection-hint = Jaunie faili tiek šifrēti tāpat kā pārējie, un tos atver tie paši piekļuves veidi.
update-drops-signatures = { $count ->
    [1] Atjaunināšana maina tā saturu, tāpēc tā paraksts tiek noņemts. Parakstiet to atkal šeit.
    [zero] Atjaunināšana maina tā saturu, tāpēc tā { $count } paraksti tiek noņemti. Parakstiet to atkal šeit.
    [one] Atjaunināšana maina tā saturu, tāpēc tā { $count } paraksts tiek noņemts. Parakstiet to atkal šeit.
   *[other] Atjaunināšana maina tā saturu, tāpēc tā { $count } paraksti tiek noņemti. Parakstiet to atkal šeit.
}
update-sign-hint = Parakstīt arhīvu, kad tas ir atjaunināts.
update-plan = Kas mainītos
update-checking = Notiek arhīva { $name } pārbaude…
update-more = { $count ->
    [zero] Vēl { $count } izmaiņas
    [one] Vēl { $count } izmaiņa
   *[other] Vēl { $count } izmaiņas
}

job-deleting-from = Dzēšana no arhīva { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = { $what } pārdēvēšana arhīvā { $name }

sign-again-deleting = Dzēšana noņēma tā parakstus. Vai parakstīt to atkal?
sign-again-renaming = Pārdēvēšana noņēma tā parakstus. Vai parakstīt to atkal?
delete-cant-undo = Šo darbību nevar atsaukt.
rename-question = Vai pārdēvēt “{ $from }” par “{ $to }”?
rename-new-name = Jaunais nosaukums vienumam { $name }

## A file opened from an archive and changed in its app.

changed-title = Fails { $name } tika mainīts
changed-question = Vai atjaunināt to arhīvā { $name }?

## A program opened from an archive.

run-title = Vai palaist { $name } no arhīva { $archive }?
run-description = Programmas no arhīviem var kaitēt jūsu datoram. Windows to vispirms pārbauda, tāpat kā lejupielādi.
run = Palaist

folders-list = Atvērtās mapes
folders-heading = Atvērti kā mapes
folders-copy-of = Arhīva { $archive } kopija
folders-open-name = Atvērt mapi { $name }
folders-open-in-explorer = Atvērt mapi { $path } Failu pārlūkā
folders-open = Atvērt
folders-close-name = Aizvērt mapi { $name }
folders-close-hint = Aizvērt: mape tiek noņemta
folders-closing-busy = Notiek aizvēršana…
folders-offer-title = Atvērt arhīvu { $name } kā mapi
folders-offer-description = Windows var rādīt arhīvus kā mapes, izmantojot papildu līdzekli Projected File System. Vai to ieslēgt? (Windows lūgs atļauju.)
folders-extract-instead = Tā vietā izvilkt
folders-turn-on = Ieslēgt
folders-offer-note = “Tā vietā izvilkt” ievieto mapē arhīva kopiju: tā aizņem vietu diskā, un “Aizvērt” to noņem.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Vispirms jārestartē Windows
folders-no-projfs-restart = Līdzeklis Projected File System ir ieslēgts un rādīs arhīvus kā mapes pēc Windows restartēšanas. Tā vietā BeeZip var izvilkt arhīva { $name } kopiju mapē.
folders-no-projfs-declined-title = Līdzeklis Projected File System netika ieslēgts
folders-no-projfs-declined = Windows nesaņēma atļauju to ieslēgt. Tā vietā BeeZip var izvilkt arhīva { $name } kopiju mapē.
folders-no-projfs-unsupported-title = Šī Windows versija nevar rādīt arhīvus kā mapes
folders-no-projfs-unsupported = Līdzeklis Projected File System šeit nav pieejams. Tā vietā BeeZip var izvilkt arhīva { $name } kopiju mapē.
folders-no-projfs-failed-title = Nevarēja izmantot līdzekli Projected File System
folders-no-projfs-failed = Tā vietā BeeZip var izvilkt arhīva { $name } kopiju mapē.
folders-copy-note = Kopija aizņem vietu diskā, un “Aizvērt” to noņem.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = tā
folders-move-title = Kur pārvietot failus no mapes { $name }
folders-close-question = Vai aizvērt mapi { $name }?
folders-keep = Paturēt
folders-put = Ievietot arhīvā
folders-move = Pārvietot…
folders-your-files = Jūsu faili
folders-more = un vēl { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [1] “Paturēt” to ievieto mapē “{ $folder }” blakus šai mapei. “Pārvietot…” to ievieto jūsu izvēlētā mapē.
    [zero] “Paturēt” tos ievieto mapē “{ $folder }” blakus šai mapei. “Pārvietot…” tos ievieto jūsu izvēlētā mapē.
    [one] “Paturēt” tos ievieto mapē “{ $folder }” blakus šai mapei. “Pārvietot…” tos ievieto jūsu izvēlētā mapē.
   *[other] “Paturēt” tos ievieto mapē “{ $folder }” blakus šai mapei. “Pārvietot…” tos ievieto jūsu izvēlētā mapē.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [1] “Ievietot arhīvā” to ievieto { $archive } arhīvā un izņem no arhīva to, kas no mapes ir izdzēsts.
        [zero] “Ievietot arhīvā” tos ievieto { $archive } arhīvā un izņem no arhīva to, kas no mapes ir izdzēsts.
        [one] “Ievietot arhīvā” tos ievieto { $archive } arhīvā un izņem no arhīva to, kas no mapes ir izdzēsts.
       *[other] “Ievietot arhīvā” tos ievieto { $archive } arhīvā un izņem no arhīva to, kas no mapes ir izdzēsts.
    }
   *[no] { $count ->
        [1] “Ievietot arhīvā” to ievieto { $archive } arhīvā.
        [zero] “Ievietot arhīvā” tos ievieto { $archive } arhīvā.
        [one] “Ievietot arhīvā” tos ievieto { $archive } arhīvā.
       *[other] “Ievietot arhīvā” tos ievieto { $archive } arhīvā.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Atstājiet tukšu, ja parole nav vajadzīga.
password-hide = Paslēpt paroli
password-show = Rādīt paroli
password-suggest = Ieteikt paroli
password-suggest-hint = Seši nejauši vārdi: aptuveni 77 biti
password-cost = Minēšanas izmaksas
password-cost-standard = Standarta: atvēršana aptuveni 0,3 s, nepieciešams 1 GB atmiņas
password-cost-strong = Augstas: atvēršana aptuveni 1 s, nepieciešami 2 GB atmiņas
filter-certificates = Sertifikāti
filter-certificates-with-keys = Sertifikāti ar atslēgām
recipients-pick-title = Šifrēt sertifikātiem
recipients-label = Personas un atslēgas
recipients-hint = Šifrējiet kādas personas publiskajai atslēgai vai sertifikātam: šī persona to atver ar savu privāto atslēgu.
recipients-chips = Šifrēts adresātiem
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… vai age1pq1…, vai kontaktpersonas vārds
recipients-input = Publiskā atslēga vai kontaktpersona
recipients-add-contact = Pievienot kontaktpersonu
recipients-add-contact-option = Pievienot kontaktpersonu…
recipients-add-certificate = Pievienot sertifikātu
recipients-add-certificate-option = Pievienot sertifikātu…
certificate-file = Sertifikāta fails…
protection-recovery-key = Izveidot atkopšanas atslēgu: 48 cipari, kas to atver, ja nekas cits nelīdz; tiek parādīta vienreiz
protection-this-pc = Ļaut šim datoram to atvērt ar atslēgu, kas glabājas tā TPM modulī un nekad to nepamet
protection-pin = “Šis dators” PIN kods
protection-pin-placeholder = PIN kods (nav obligāts)
protection-pin-hint = TPM aizsargā PIN kodu pret minēšanu. Bez tā ikviens, kas šajā datorā ir pierakstījies kā jūs, var to atvērt.
protection-security-key = Ļaut drošības atslēgai to atvērt: Windows lūdz pieskārienu
protection-windows-hello = Ļaut Windows Hello to atvērt: jūsu seja, pirksta nospiedums vai tā PIN kods, tikai šajā datorā
sign-with-pick-title = Parakstīt ar sertifikāta failu
sign-with = Parakstīt ar
sign-with-hint = Paraksts parāda, kas to izveidoja un ka kopš tā laika tajā nekas nav mainīts.
sign-with-chips = Parakstīts ar
sign-with-none = Nav parakstīšanas atslēgu: izveidojiet to iestatījumos
sign-with-dont = Neparakstīt
sign-with-add = Pievienot parakstītāju…

job-reading-who-can-open = { $name } piekļuves veidu nolasīšana
job-removing-way = { $name } piekļuves veida noņemšana
job-adding-ways = { $name } piekļuves veidu pievienošana
job-new-key = Jaunas atslēgas izveide arhīvam { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Izveidot jaunu atslēgu
new-key-description = Katrs fails tiek no jauna aizzīmogots ar jaunu atslēgu, un katrs piekļuves veids tiek izveidots no jauna, tāpēc ikviens, kas paturējis veco atslēgu, nevar atvērt vēlākas versijas.
new-key-recipients = Vai no jauna izveidot šo personu piekļuves veidus? Arhīvs norāda, kas viņi ir, taču ikviens, kam bija tā atslēga, to varēja mainīt: pārbaudiet katru atslēgu vai sertifikātu.
new-key-recipients-list = Adresāti
new-key-recipient-own = { $way }, jūsu atslēga { $name }
new-key-recipient-contact = { $way }, jūsu kontaktpersona { $name }
new-key-certificate = Šeit ir zināms tikai sertifikāta subjekts, kā to norāda arhīvs: pirms to izveidojat no jauna, sazinieties ar tā īpašnieku.
new-key-password-hint = { $count ->
    [1] Ierakstiet tā paroli vēlreiz vai jaunu paroli: veco nevar nolasīt. Atstājiet tukšu, lai noņemtu paroli.
    [zero] Ierakstiet tā paroli vēlreiz vai jaunu paroli: veco nevar nolasīt. Tam ir { $count } paroles; jaunajai atslēgai ir viena. Atstājiet tukšu, lai noņemtu paroli.
    [one] Ierakstiet tā paroli vēlreiz vai jaunu paroli: veco nevar nolasīt. Tam ir { $count } parole; jaunajai atslēgai ir viena. Atstājiet tukšu, lai noņemtu paroli.
   *[other] Ierakstiet tā paroli vēlreiz vai jaunu paroli: veco nevar nolasīt. Tam ir { $count } paroles; jaunajai atslēgai ir viena. Atstājiet tukšu, lai noņemtu paroli.
}
new-key-recovery-key = Atkopšanas atslēga tiek aizstāta ar jaunu, kas tiek parādīta vienreiz: vecā vairs nedarbojas.
new-key-security-key = Katrai drošības atslēgai nepieciešams pieskāriens.
new-key-windows-hello = Windows Hello lūdz jūsu seju, pirksta nospiedumu vai tā PIN kodu.
new-key-this-pc = “Šis dators” var lūgt savu PIN kodu.
new-key-keep-portable = Paturiet vismaz vienu piekļuves veidu, kas darbojas citā datorā.
who-remove-question = Vai noņemt piekļuves veidu { $way } no arhīva { $name }?
who-remove-body = Tas vairs neatvērs arhīvu. Kāds, kas to atvēra iepriekš, varēja paturēt tā atslēgu: jauna atslēga liedz viņam piekļuvi vēlākām versijām.
remove = Noņemt
who-title = Kas var atvērt arhīvu { $name }
who-new-key-hint = Aizzīmogot visu ar jaunu atslēgu
who-new-key = Jauna atslēga…
who-add-to-archive = Pievienot arhīvam
who-add-way = Pievienot piekļuves veidu…
who-reading = Notiek lasīšana…
who-ways = Piekļuves veidi
who-your-key = (jūsu atslēga { $name })
who-contact = (kontaktpersona { $name })
who-this-pc-only = Tikai šajā datorā.
who-post-quantum = Pēckvantu.
who-classic = Klasisks: kvantu dators to varētu atvērt.
who-last-stays = Pēdējais piekļuves veids, kas darbojas citā datorā, paliek
who-resists-quantum = Izturīgs pret kvantu datoriem: visi piekļuves veidi ir pēckvantu.
who-doesnt-resist-quantum = Nav izturīgs pret kvantu datoriem: daži piekļuves veidi izmanto klasiskas atslēgas.
who-removing-note = Piekļuves veida noņemšana to neatsauc: kāds, kas atvēra arhīvu iepriekš, varēja paturēt tā atslēgu. Jauna atslēga liedz viņiem piekļuvi vēlākām versijām.
who-add-password = Pievienot paroli
who-add-password-hint = Atstājiet tukšu, lai paroli nepievienotu.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Izmantot drošības atslēgu vai Windows Hello
unlock-use-this-pc = Izmantot “Šis dators” vai savu sertifikātu
unlock-use-certificate = Izmantot savu sertifikātu
unlock-use-key = Izmantot savu atslēgu
unlock-use-password = Izmantot paroli
unlock-use-recovery-key = Izmantot atkopšanas atslēgu
unlock-note-security-key = Windows lūdz pieskārienu, PIN kodu vai jūsu seju.
unlock-note-pin = Windows var lūgt PIN kodu.
unlock-with-this-pc = Atbloķēt ar “Šis dators”
unlock-pin-warning = Pēc vairākiem nepareiziem PIN kodiem Windows uz dažām stundām bloķē TPM. Ja šaubāties, atveriet to citā veidā.
unlock = Atbloķēt
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arhīvs ir šifrēts.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Tas to neatvēra: { $reason }
unlock-failed = Tas to neatvēra. Mēģiniet vēlreiz vai izmantojiet citu piekļuves veidu.
unlock-recovery-key-hint = 48 cipari, 8 grupās pa 6.
unlock-here = Šajā datorā
unlock-elsewhere = Citi piekļuves veidi
unlock-not-here = { $way }: nav šajā datorā
unlock-this-job = BeeZip izmanto ievadīto tikai šim uzdevumam un nekad to nesaglabā.

job-signing = { $name } parakstīšana
job-removing-signatures = { $name } parakstu noņemšana

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip atkopšanas atslēga arhīvam { $name }
recovery-key-sheet-opens = Tā atver arhīvu { $path }, ja visi citi piekļuves veidi nelīdz.
recovery-key-sheet-keep-away = Ikviens, kam tā ir, var atvērt arhīvu: glabājiet to drošā vietā, atsevišķi no arhīva.
recovery-key-sheet-keep = Ikviens, kam tā ir, var atvērt arhīvu: glabājiet to drošā vietā.
recovery-key-copied = Nokopēts. Pirms kopējat kaut ko citu, ielīmējiet to drošā vietā.
recovery-key-no-clipboard = Nevarēja piekļūt starpliktuvei. Atlasiet atslēgu un nokopējiet to.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } atkopšanas atslēga.txt
recovery-key-saved = Saglabāts failā { $path }. Glabājiet failu citur, nevis blakus arhīvam.
recovery-key-saving = Atkopšanas atslēgas saglabāšana
recovery-key-printed = Nosūtīts uz printeri. Glabājiet lapu drošā vietā.
recovery-key-title = Jūsu atkopšanas atslēga
recovery-key-description = Tā atver arhīvu { $name }, ja visi citi piekļuves veidi nelīdz. BeeZip to parāda tikai šoreiz un to nepatur.
recovery-key-copy = Kopēt
recovery-key-save = Saglabāt…
recovery-key-print = Drukāt…
recovery-key-keep-hint = Ikviens, kam tā ir, var atvērt arhīvu. Glabājiet to atsevišķi no arhīva: uz papīra vai paroļu pārvaldniekā.
recovery-key-noted = Atslēga ir pierakstīta

## Signing a .bhive.

sign-title = Parakstīt arhīvu { $name }
sign-description = Paraksts parāda, kas izveidoja tā saturu un ka kopš tā laika nekas nav mainīts. Mainot, kas var to atvērt, paraksti tiek saglabāti; mainot tā failus, tie tiek noņemti.
sign = Parakstīt
sign-its-signatures = Tā paraksti
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Noņemt parakstītāja { $signer } parakstu ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Jūsu atslēgas, kas to jau parakstījušas: { $names }.

job-adding-contact = { $name } pievienošana kontaktpersonām

## A .bhive's signatures.

signature-status-valid = Derīgs
signature-status-changed = Neatbilst: arhīvs tika mainīts pēc parakstīšanas
signature-status-unknown-algorithm = Nevarēja pārbaudīt: algoritms, ko BeeZip nepazīst
signature-status-not-checked = Nevarēja pārbaudīt
contact-added = { $name } ir kontaktpersona
contact-added-body = Turpmāk pie šīs personas parakstiem tiek rādīts tās vārds.
contact-adding = Kontaktpersonas pievienošana
contact-name = Kontaktpersonas vārds
contact-name-placeholder = Personas vārds
contact-add = Pievienot kontaktpersonām
signature-check-certificate = Sistēma neuzticas šim sertifikātam. Pirms pievienojat šo personu, pārbaudiet tā nospiedumu { $fingerprint } pie parakstītāja pa tālruni vai klātienē.
signature-check-fingerprint = Pirms pievienojat šo personu, pārbaudiet nospiedumu pie parakstītāja pa tālruni vai klātienē.
signatures-title = Arhīva { $name } paraksti
signature-signed-by = Parakstīja
signature-certificate-for = Sertifikāts personai
signature-as-certificate-says = { $subject }, kā norādīts sertifikātā
signature-status = Statuss
signature-known = Zināms
signature-not-known = Nē: tā nav jūsu atslēga, kontaktpersonas atslēga vai sertifikāts, kam sistēma uzticas
signature-fingerprint = Nospiedums
signature-certificate-fingerprint = Sertifikāta nospiedums
signature-issued-by = Izdevējs
signature-algorithm = Algoritms
signature-algorithm-post-quantum = { $name }, pēckvantu
signature-signed-at = Parakstīšanas laiks
signature-claimed = { $time }, kā apgalvo parakstītājs: nav pierādīts
signature-note = Piezīme
# { $note } comes from the engine, in English.
signature-cant-add = To nevar pievienot jūsu kontaktpersonām: { $note }.
signature-untrusted = Sistēma neuzticas šim sertifikātam. Pirms uzticaties tam, ko parakstītājs parakstījis, pārbaudiet nospiedumu pie parakstītāja.
signature = Paraksts
signature-line-certificate-for = sertifikāts personai { $subject }
signature-details = Detaļas…

job-adding-recovery-data = Atkopšanas datu pievienošana arhīvam { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Arhīvs { $name } izskatās bojāts. Tā atkopšanas dati var to salabot.
damage-looks-because = Arhīvs { $name } izskatās bojāts: { $message }. Tā atkopšanas dati var to salabot.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Tas, ko tie nevar salabot, ir zaudēts: { $message }.
damage-reads-in-full = Visi ieraksti joprojām ir pilnībā nolasāmi.
damage-uncovered = Arhīvs { $name } ir bojāts vietā, ko tā atkopšanas dati neaptver.
damage-uncovered-because = Arhīvs { $name } ir bojāts vietā, ko tā atkopšanas dati neaptver: { $message }.
damage = Bojājumi
repair-button = Labot…
damage-has-recovery-data = Tam ir atkopšanas dati, kas var to salabot.
recovery-remove-question = Vai noņemt atkopšanas datus no arhīva { $name }?
recovery-remove-body = BeeZip ieraksta arhīvu no jauna bez tiem, tāpat kā sablīvējot. Pēc tam “Labot” nevar salabot tā bojājumus.
recovery-none = Nav
recovery-add-button = Pievienot atkopšanas datus…
recovery-remove-hint = Ierakstīt arhīvu no jauna bez tā atkopšanas datiem
recovery-remove-button = Noņemt…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Tie { $mends }; { $before } → { $after }.
recovery-added = Arhīvam { $name } pievienoti atkopšanas dati
recovery-add-title = Pievienot atkopšanas datus arhīvam { $name }
recovery-add-description = Atkopšanas dati ļauj komandai “Labot” atjaunot bojātās arhīva daļas baitu pa baitam. Tie tiek pievienoti faila beigās, tāpēc tiem nav vajadzīga parole, paraksti tiek saglabāti un netiek pievienota jauna versija.
recovery-adding = Notiek pievienošana…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Tam jau ir atkopšanas dati: { $line }. Tas, ko pievienojat, aptver visu arhīvu; esošie dati paliek, līdz arhīvs tiek sablīvēts.
recovery-amount = Apjoms
recovery-amount-hint = Daļa no arhīva lieluma. Lielāks apjoms salabo vairāk bojājumu un tikpat daudz palielina failu.

## Repairing a damaged .bhive.

repair-no-file = Izvēlieties failu, kurā rakstīt.
repair-same-file = Izvēlieties citu failu vai salabojiet to uz vietas.
repair-lost = { $count ->
    [zero] { $count } daļās bija vairāk bojājumu, nekā atkopšanas dati spēj salabot, un tās tika atstātas, kā bija: failus, kuru baiti tur atrodas, nevar nolasīt.
    [one] { $count } daļā bija vairāk bojājumu, nekā atkopšanas dati spēj salabot, un tā tika atstāta, kā bija: failus, kuru baiti tur atrodas, nevar nolasīt.
   *[other] { $count } daļās bija vairāk bojājumu, nekā atkopšanas dati spēj salabot, un tās tika atstātas, kā bija: failus, kuru baiti tur atrodas, nevar nolasīt.
}
repair-cut-short = Tā rediģēšana bija pārtraukta: salabotais arhīvs ir atgriezts pie versijas { $version } — pēdējās pilnīgās versijas ({ $before } → { $after }).
repair-nothing-mended = Arhīvā { $name } neko nevarēja salabot.
repair-nothing-needed = Arhīvā { $name } nekas nebija jālabo.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Atjaunots baitu pa baitam: { $rebuilt }.
repair-mended-where-it-is = Arhīvs { $name } ir salabots turpat, kur tas atrodas.
repair-title = Labot arhīvu { $name }
repair-showing = Salabotā arhīva parādīšana
repair-open-it = Atvērt to
repair-mended-archive-label = Salabotais arhīvs:
repair-description = BeeZip pārbauda arhīvu, salīdzinot to ar tā atkopšanas datiem, un atjauno bojāto baitu pa baitam.
repair-repairing = Notiek labošana…
repair = Labot
repair-mended-archive = Salabotais arhīvs
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Blakus tam ar nosaukumu { $name }
repair-to-file = Citā failā
repair-the-mended-archive = Salabotais arhīvs
repair-in-place = Uz vietas, pārrakstot arhīvu { $name }
repair-failing-disk = Ja disks sāk bojāties, drošāk ir rakstīt jaunu failu citur.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Atcelts. Faili, kuru rakstīšana bija sākta, tika noņemti.
job-cancelled = Atcelts.
# A line in a job's copied log.
job-log-warning = Brīdinājums: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [zero] Arhīvā { $name } tiktu mainīti { $count } ieraksti
    [one] Arhīvā { $name } tiktu mainīts { $count } ieraksts
   *[other] Arhīvā { $name } tiktu mainīti { $count } ieraksti
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [zero] pievienoti { $count } faili
    [one] pievienots { $count } fails
   *[other] pievienoti { $count } faili
}
edit-replaced = { $count ->
    [zero] aizstāti { $count } ieraksti
    [one] aizstāts { $count } ieraksts
   *[other] aizstāti { $count } ieraksti
}
edit-removed = { $count ->
    [zero] noņemti { $count } ieraksti
    [one] noņemts { $count } ieraksts
   *[other] noņemti { $count } ieraksti
}
edit-renamed = { $count ->
    [zero] pārdēvēti { $count } ieraksti
    [one] pārdēvēts { $count } ieraksts
   *[other] pārdēvēti { $count } ieraksti
}
# The last part was added files.
edit-done-to = Arhīvam { $name } { $parts }
# The last part was replaced or renamed entries.
edit-done-in = Arhīvā { $name } { $parts }
# The last part was removed entries.
edit-done-from = Arhīvā { $name } { $parts }
edit-nothing = Arhīvā { $name } nekas netika mainīts
edit-unchanged = { $count ->
    [zero] { $count } faili nemainīti
    [one] { $count } fails nemainīts
   *[other] { $count } faili nemainīti
}
edit-in-place = saglabāts uz vietas
edit-copied = { $count ->
    [zero] { $count } ieraksti nokopēti bez izmaiņām
    [one] { $count } ieraksts nokopēts bez izmaiņām
   *[other] { $count } ieraksti nokopēti bez izmaiņām
}
edit-recompressed = { $count ->
    [zero] { $count } ieraksti saspiesti no jauna
    [one] { $count } ieraksts saspiests no jauna
   *[other] { $count } ieraksti saspiesti no jauna
}
edit-skipped = { $count ->
    [zero] { $count } faili izlaisti
    [one] { $count } fails izlaists
   *[other] { $count } faili izlaisti
}
edit-unencrypted = { $count ->
    [zero] { $count } jauni faili nav šifrēti
    [one] { $count } jauns fails nav šifrēts
   *[other] { $count } jauni faili nav šifrēti
}
summary-volumes = { $count ->
    [zero] { $count } sējumi
    [one] { $count } sējums
   *[other] { $count } sējumi
}
summary-extract-would = { $count ->
    [zero] Mapē { $dest } tiktu izvilkti { $count } ieraksti
    [one] Mapē { $dest } tiktu izvilkts { $count } ieraksts
   *[other] Mapē { $dest } tiktu izvilkti { $count } ieraksti
}
summary-skipped = { $count ->
    [zero] { $count } izlaisti
    [one] { $count } izlaists
   *[other] { $count } izlaisti
}
summary-renamed = { $count ->
    [zero] { $count } pārdēvēti
    [one] { $count } pārdēvēts
   *[other] { $count } pārdēvēti
}
summary-extracted = { $count ->
    [zero] Mapē { $dest } izvilkti { $count } faili, { $size }
    [one] Mapē { $dest } izvilkts { $count } fails, { $size }
   *[other] Mapē { $dest } izvilkti { $count } faili, { $size }
}
summary-create-would = { $count ->
    [zero] Tiktu pievienoti { $count } ieraksti
    [one] Tiktu pievienots { $count } ieraksts
   *[other] Tiktu pievienoti { $count } ieraksti
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [zero] Ierakstīts: { $what } — { $count } faili, { $before } → { $after } ({ $ratio })
    [one] Ierakstīts: { $what } — { $count } fails, { $before } → { $after } ({ $ratio })
   *[other] Ierakstīts: { $what } — { $count } faili, { $before } → { $after } ({ $ratio })
}
summary-tested = { $count ->
    [zero] Visi { $count } ieraksti ir kārtībā (nolasīts: { $size })
    [one] { $count } ieraksts ir kārtībā (nolasīts: { $size })
   *[other] Visi { $count } ieraksti ir kārtībā (nolasīts: { $size })
}
summary-versions = { $count ->
    [zero] { $count } versijas
    [one] { $count } versija
   *[other] { $count } versijas
}
summary-versions-cut-short = { $count ->
    [zero] { $count } versijas; pēdējā rediģēšana tika pārtraukta
    [one] { $count } versija; pēdējā rediģēšana tika pārtraukta
   *[other] { $count } versijas; pēdējā rediģēšana tika pārtraukta
}
summary-compacted = { $count ->
    [zero] Arhīvs { $name } sablīvēts, paturētas { $count } versijas
    [one] Arhīvs { $name } sablīvēts, paturēta { $count } versija
   *[other] Arhīvs { $name } sablīvēts, paturētas { $count } versijas
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Arhīvam { $name } pievienoti atkopšanas dati: tie { $mends }
summary-convert-would = { $count ->
    [zero] Tiktu ierakstīti { $count } ieraksti
    [one] Tiktu ierakstīts { $count } ieraksts
   *[other] Tiktu ierakstīti { $count } ieraksti
}
summary-converted = { $count ->
    [zero] Ierakstīts: { $what } — { $count } faili, { $before } → { $after }
    [one] Ierakstīts: { $what } — { $count } fails, { $before } → { $after }
   *[other] Ierakstīts: { $what } — { $count } faili, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [zero] { $text }; izlaisti { $count } ieraksti, ko formāts nevar saturēt
    [one] { $text }; izlaists { $count } ieraksts, ko formāts nevar saturēt
   *[other] { $text }; izlaisti { $count } ieraksti, ko formāts nevar saturēt
}
summary-opened = Atvērts: { $path }
summary-wrote = Ierakstīts: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [zero] { $count } piekļuves veidi; visi ir pēckvantu
        [one] { $count } piekļuves veids; visi ir pēckvantu
       *[other] { $count } piekļuves veidi; visi ir pēckvantu
    }
    [some] { $count ->
        [zero] { $count } piekļuves veidi; daži ir klasiski
        [one] { $count } piekļuves veids; daži ir klasiski
       *[other] { $count } piekļuves veidi; daži ir klasiski
    }
   *[none] { $count ->
        [zero] { $count } piekļuves veidi
        [one] { $count } piekļuves veids
       *[other] { $count } piekļuves veidi
    }
}
summary-signatures = { $count ->
    [0] Tagad parakstu nav
    [zero] Tagad { $count } paraksti
    [one] Tagad { $count } paraksts
   *[other] Tagad { $count } paraksti
}
summary-folders = { $count ->
    [zero] Atvērtas { $count } mapes
    [one] Atvērta { $count } mape
   *[other] Atvērtas { $count } mapes
}
summary-projfs-on = Windows Projected File System: ieslēgts
summary-projfs-off = Windows Projected File System: izslēgts
summary-projfs-restart_needed = Windows Projected File System: tiks ieslēgts pēc Windows restartēšanas
summary-projfs-unsupported = Windows Projected File System: šeit nav pieejams
summary-enabled-on = Windows Projected File System ir ieslēgts
summary-enabled-restart_needed = Windows Projected File System ir ieslēgts: tas darbosies pēc Windows restartēšanas
summary-enabled-declined = Windows Projected File System netika ieslēgts: Windows nesaņēma atļauju
summary-key-made = Izveidota atslēga { $name } ({ $fingerprint })
summary-key-added = Pievienots: { $name } ({ $fingerprint })
summary-key-deleted = Izdzēsts: { $name }
summary-key-exported = Atslēga eksportēta
summary-keys = { $count ->
    [zero] { $count } atslēgas
    [one] { $count } atslēga
   *[other] { $count } atslēgas
}
summary-certificates = { $count ->
    [zero] { $count } sertifikāti
    [one] { $count } sertifikāts
   *[other] { $count } sertifikāti
}
job-no-clipboard = Nevarēja piekļūt starpliktuvei
job-no-clipboard-body = Tā vietā atlasiet uzdevuma tekstu un nokopējiet to.
job-copy-hint = Kopēt uzdevuma nosaukumu, rezultātu un žurnālu
job-copied = Nokopēts
job-progress-bytes = { $done } no { $total }
job-progress-entries = { $count ->
    [zero] { $done } no { $count } ierakstiem
    [one] { $done } no { $count } ieraksta
   *[other] { $done } no { $count } ierakstiem
}
job-progress-entries-done = { $count ->
    [zero] { $count } ieraksti
    [one] { $count } ieraksts
   *[other] { $count } ieraksti
}
job-not-done = Nav pabeigts
job-hide-log = Paslēpt žurnālu
job-log = Žurnāls ({ $count })
job-show-report = Rādīt atskaiti
job-log-label = { $title }: žurnāls
job-log-more = { $count ->
    [zero] Vēl { $count } rindas: “Kopēt” nokopē visu žurnālu.
    [one] Vēl { $count } rinda: “Kopēt” nokopē visu žurnālu.
   *[other] Vēl { $count } rindas: “Kopēt” nokopē visu žurnālu.
}
jobs-none = Nav uzdevumu
jobs-finished = { $count ->
    [zero] { $count } pabeigti uzdevumi
    [one] { $count } pabeigts uzdevums
   *[other] { $count } pabeigti uzdevumi
}
jobs-running = { $count ->
    [zero] { $count } uzdevumi darbojas
    [one] { $count } uzdevums darbojas
   *[other] { $count } uzdevumi darbojas
}
jobs = Uzdevumi
jobs-resize = Mainīt uzdevumu paneļa izmēru
jobs-clear = Notīrīt pabeigtos
jobs-hide = Paslēpt
jobs-show = Rādīt
jobs-list = Uzdevumu saraksts

## The report of an extraction that met unsafe entries.

report-title = Ieraksti, kas netika izvilkti tā, kā tie saglabāti
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Izlaisti ({ $count })
report-renamed = Pārdēvēti ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = kļuva par
report-empty = Atskaite ir tukša.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Nekas netika ierakstīts. Tas, ko nevar salabot, ir zaudēts; izvelkot joprojām tiek iegūti visi faili, ko bojājums neskar.
job-window-not-extracted = Nav izvilkts: tas tika mainīts pēc parakstīšanas.
job-window-changed-title = Arhīvs { $name } tika mainīts pēc parakstīšanas
job-window-dont-extract = Neizvilkt
job-window-extract-anyway = Tomēr izvilkt
job-window-changed-warning = Tas, ko izvelkat, var nebūt tas, ko izveidoja parakstītājs.
job-window-already-there = { $name } jau pastāv
job-window-skip = Izlaist
job-window-keep-both = Paturēt abus
job-window-replace = Aizstāt
job-window-add-to-it = Pievienot tam
job-window-add-to-it-hint = “Pievienot tam” pievieno failus tam, vaicājot par tiem, kas tajā jau ir.
job-window-keep-both-hint = “Paturēt abus” ieraksta { $name } blakus tam.
# How long a job has left: "2 min left".
job-time-left = Atlicis: { $time }
job-window-open-folder = Atvērt mapi
job-window-skipped = Izlaists: arhīvs netika mainīts.
job-window-done = Gatavs
job-window-cancelled = Atcelts
job-window-failed = { $title } neizdevās
job-window-some-failed = Gatavs; neizdevās { $failed } no { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } no { $count }
job-window-results = Rezultāti

## Password and overwrite prompts.

password-needed = Nepieciešama parole
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” ir šifrēts.
password-this-job = BeeZip to izmanto tikai šim uzdevumam un nekad to nesaglabā.
overwrite-Replace = Aizstāt
overwrite-ReplaceAll = Aizstāt visus
overwrite-Skip = Izlaist
overwrite-SkipAll = Izlaist visus
overwrite-Rename = Paturēt abus
overwrite-already-in = { $name } jau ir arhīvā { $archive }
overwrite-exists = Fails ar šādu nosaukumu jau pastāv
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “Aizstāt” ievieto jauno failu tā vietā; “Paturēt abus” pievieno to ar jaunu nosaukumu, piemēram, “nosaukums (1).txt”.
overwrite-extracting-hint = “Paturēt abus” izvelk to ar jaunu nosaukumu, piemēram, “nosaukums (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = visi
bench-cell-all-threads = { $cell }, visi pavedieni
bench-cell-threads = { $count ->
    [zero] { $cell }, { $count } pavedieni
    [one] { $cell }, { $count } pavediens
   *[other] { $cell }, { $count } pavedieni
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Rādītais ātrums
bench-compression-speed = Saspiešanas ātrums
bench-decompression-speed = Atspiešanas ātrums
bench-codecs = Kodeki
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 pavediens · ■ daži pavedieni · ◆ visi pavedieni
bench-empty = Katra šūna tiek parādīta šeit, tiklīdz tā ir pabeigta.
bench-axis-compression = Saspiešanas ātrums, MB/s (logaritmiskā skala)
bench-axis-decompression = Atspiešanas ātrums, MB/s (logaritmiskā skala)
bench-axis-size = Lielums pēc saspiešanas (mazāks ir augstāk)
bench-tip-size = { $percent } no lieluma ({ $size })
bench-tip-compressing = Saspiešana: { $speed }, { $memory } atmiņas
bench-tip-decompressing = Atspiešana: { $speed }, { $memory } atmiņas
bench-results = Veiktspējas testa rezultāti
bench-codec = Kodeks
bench-compressing = Saspiešana
bench-decompressing = Atspiešana
bench-memory-compressing = Atmiņa saspiešanai
bench-memory-decompressing = Atmiņa atspiešanai
bench-time = Laiks
# { $error } comes from the engine, in English.
bench-cell-failed = Neizdevās: { $error }
bench-grid-default = Izplatītākie kodeki un līmeņi (aptuveni 10 sekundes)
bench-grid-full = Visi kodeki visos līmeņos (dažas minūtes)
bench-grid-threads = zstd un xz ar 1, 4 un visiem pavedieniem (64 MB, aptuveni minūte)
bench = Veiktspējas tests
bench-pick-title = Veiktspējas tests ar failu
bench-description = Katrs kodeks atmiņā saspiež un atspiež paraugu. Nekas netiek ierakstīts.
bench-sample = Paraugs
bench-sample-own = BeeZip paraugs: 8 MB teksta, JSON, koda, bināro tabulu un nejaušu baitu
bench-sample-file = Fails, nolasīts kā 16 šķēles visā tā garumā
bench-file = Fails
bench-cells-label = Šūnas
bench-cancelled = { $cells ->
    [zero] Atcelts pēc { $cells } šūnām, { $secs } s.
    [one] Atcelts pēc { $cells } šūnas, { $secs } s.
   *[other] Atcelts pēc { $cells } šūnām, { $secs } s.
}
bench-done = { $cells ->
    [zero] { $cells } šūnas { $secs } s; loģiskie procesori: { $cpus }.
    [one] { $cells } šūna { $secs } s; loģiskie procesori: { $cpus }.
   *[other] { $cells } šūnas { $secs } s; loģiskie procesori: { $cpus }.
}
bench-failed = Neizdevās: { $count }.
bench-cell-of = Šūna { $cell } no { $count }: { $current }
bench-preparing = Notiek parauga sagatavošana…

## About BeeZip, and the update banner.

about-notices-failed = Paziņojumus nevarēja ielādēt. THIRD_PARTY_NOTICES.md atrodas blakus BeeZip.exe.
about-loading = Notiek ielāde…
about-checking = Notiek pārbaude…
about-up-to-date = BeeZip { $version } ir jaunākā versija.
about-available-download = Ir pieejama BeeZip { $version }: josla zem cilnēm to lejupielādē.
about-available-install = Ir pieejama BeeZip { $version }: josla zem cilnēm to instalē.
about-store = Microsoft Store uztur šo BeeZip kopiju atjauninātu.
about-check = Pārbaudīt, vai ir atjauninājumi
about-update-check = Atjauninājumu pārbaude
about-title = Par BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, būvējums { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, būvējums { $profile }, iesūtījums { $commit }.
about-license = Licencēts saskaņā ar MIT vai Apache-2.0 licenci pēc jūsu izvēles.
about-formats = Formāti
about-read = Lasīt
about-encrypt = Šifrēt
about-codecs = Kodeki: { $codecs }. Jebkuru formātu var sadalīt sējumos (“a.zip.001”…), un sadalītu arhīvu var atvērt no jebkuras tā daļas.
about-notices = Trešo pušu paziņojumi
update-downloading-share = Notiek lejupielāde… { $share }
update-downloading = Notiek lejupielāde…
update-waiting = { $count ->
    [1] Gaida, līdz tiks pabeigts uzdevums…
    [zero] Gaida, līdz tiks pabeigti { $count } uzdevumi…
    [one] Gaida, līdz tiks pabeigts { $count } uzdevums…
   *[other] Gaida, līdz tiks pabeigti { $count } uzdevumi…
}
update-installing = Notiek instalēšana; BeeZip tiks restartēts…
update-available = Ir pieejama BeeZip { $version }.
update-whats-new = Jaunumi
update-download = Lejupielādēt
update-when-jobs-finish = Atjaunināt, kad uzdevumi būs pabeigti
update-and-restart = Atjaunināt un restartēt

## Copy as CLI.

cli-no-clipboard = Nevarēja piekļūt starpliktuvei. Atlasiet rindu augstāk un nokopējiet to.
cli-copy-hint = Kopēt beezip komandu, kas dara to pašu
cli-copy = Kopēt kā komandrindu
cli-password-left-out = Parole nav iekļauta; komanda to vaicās.

## The preview pane.

preview-too-big = Šis attēls ir lielāks par 16 MB — pārāk liels priekšskatījumam. Izvelciet to, lai atvērtu.
preview-cancelled = Priekšskatījums tika atcelts.
preview-first-64k = Tiek rādīti pirmie 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Daži baiti nebija UTF-8 un tiek rādīti kā �.
preview-load-more = Ielādēt vairāk
preview-sha256-no-clipboard = Tā vietā atlasiet SHA-256 un nokopējiet to.
preview-copy-sha256 = Kopēt SHA-256
preview-copy-sha256-hint = Kopēt faila SHA-256
preview-select = Atlasiet failu, lai to priekšskatītu.
preview-solid = Šis arhīvs ir vienlaidu: lai priekšskatītu failu, jāatkodē viss, kas tā blokā glabājas pirms tā, un tas var aizņemt laiku.
preview-files = Priekšskatīt failus

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Komandas
palette-placeholder = Ierakstiet komandu vai darbību…
palette-no-match = Neviena komanda neatbilst.
# The list of what matches what was typed, for screen readers.
palette-matches = Ieteikumi
form-no-arguments = Šai komandai nav argumentu.
form-choose = Izvēlēties…
form-default = Noklusējums
form-one-per-line = Viens katrā rindā

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (veiciet dubultklikšķi, lai atjaunotu noklusējuma platumu)
splitter-hint-height = { $label } (veiciet dubultklikšķi, lai atjaunotu noklusējuma augstumu)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Atver arhīvus, pēckvantu (age1pq1…)
key-kind-classic = Atver arhīvus, klasiska (age1…), vecākiem age rīkiem
key-kind-signing = Paraksta arhīvus (bzsig1…)
key-kind-short-post-quantum = Atver arhīvus, pēckvantu
key-kind-short-classic = Atver arhīvus, klasiska
key-kind-short-signing = Paraksta arhīvus
key-kind-short-certificate = Sertifikāts
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, izdevējs: { $issuer }
contact-certificate-self = { $who }, pašparakstīts
contact-certificate-until = { $text }, derīgs līdz { $day }
contact-certificate-expired = { $text }, derīgums beidzies { $day }
keys-sealed-windows = Privātās atslēgas jūsu kontam glabā aizzīmogotas sistēma Windows, un tās nekad nepamet šo datoru, ja vien neizveidojat to dublējumu.
keys-sealed-macos = Privātās atslēgas glabājas jūsu pieteikšanās atslēgu ķēdē (Keychain), un tās nekad nepamet šo Mac datoru, ja vien neizveidojat to dublējumu.
keys-sealed-other = Privātās atslēgas glabājas failos, ko varat lasīt tikai jūs, tāpat kā age un ssh glabā savējās.
keys-no-clipboard-body = Noklikšķiniet uz loga un mēģiniet vēlreiz.
keys-backup-title = Dublēt atslēgu { $name }
keys-backup-description = Ikviens, kam tā ir, var atvērt to, ko atver šī atslēga, vai parakstīt jūsu vārdā. Glabājiet to bezsaistē, drošā vietā.
keys-private-copied = Privātā atslēga nokopēta
keys-certificate-copied = { $name } sertifikāts nokopēts
keys-public-copied = { $name } publiskā atslēga nokopēta
keys-show-private-question = Vai rādīt { $name } privāto atslēgu?
keys-show-private-body = { $signing ->
    [yes] Ikviens, kam tā ir, var atvērt to, ko tā atver, vai parakstīt jūsu vārdā.
   *[no] Ikviens, kam tā ir, var atvērt to, ko tā atver.
}
keys-show-it = Rādīt
keys-delete-own-signing = Jūs vairs nevarēsiet parakstīt ar šo atslēgu.
keys-delete-own = Arhīvus, ko atver tikai šī atslēga, vairs nevarēs atvērt.
keys-delete-contact = Jūsu izveidotie arhīvi to vairs nepiedāvās.
keys-delete-question = Vai dzēst “{ $name }”?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }; pievienošanas datums: { $date }
# { $reason } comes from the system, in English.
keys-refused = Tās paraksti tiek atpazīti; arhīvus tai nevar šifrēt: { $reason }
keys-copy-certificate = Kopēt { $name } sertifikātu
keys-copy-public = Kopēt { $name } publisko atslēgu
keys-copy-certificate-hint = Kopēt sertifikātu (PEM)
keys-copy-public-hint = Kopēt publisko atslēgu, lai to kopīgotu
keys-backup-hint = Rādīt privāto atslēgu dublēšanai
keys-backup = Dublēt…
keys-delete-name = Dzēst “{ $name }”
keys-ready = Atslēga { $name } ir gatava
keys-ready-signing = Izvēlieties to sadaļā “Parakstīt ar”.
keys-ready-share = Kopīgojiet tās publisko atslēgu, lai citi varētu jums šifrēt.
keys-make = Izveidot atslēgu
keys-name-placeholder = Nosaukums, piemēram, Darbs
keys-what-for = Kam tā paredzēta
keys-make-button = Izveidot
keys-add = Pievienot atslēgu vai sertifikātu
filter-keys-certificates = Atslēgas un sertifikāti
keys-one-of-yours = { $name } ir viena no jūsu atslēgām
keys-add-hint = Publiskā atslēga (age1…, age1pq1…, bzsig1…) vai kādas personas sertifikāts (.cer, .crt, .der, .pem) kļūst par kontaktpersonu; privātā atslēga kļūst par jūsējo.
keys-whose = Kam tā pieder
keys-paste-instead = Tā vietā ielīmēt
keys-key = Atslēga
keys-paste-placeholder = Ielīmējiet atslēgu vai sertifikātu šeit
keys-from-file = No faila…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Var šifrēt un parakstīt
certificate-can-encrypt = Var šifrēt
certificate-can-sign = Var parakstīt
certificate-cant = Nevar izmantot
certificate-key-software = tā privātā atslēga ir šeit
certificate-key-smart-card = tā privātā atslēga ir viedkartē
certificate-key-tpm = tā privātā atslēga ir TPM modulī
certificate-key-file = tā privātā atslēga ir failā
certificate-no-key = šeit nav privātās atslēgas
certificate-untrusted = sistēma tam neuzticas
certificate-expired = derīgums beidzies
certificates-list-failed = Nevarēja izveidot sertifikātu sarakstu: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Neviens sertifikāts krātuvē “Personiskie” vai “Citas personas” nevar šifrēt vai parakstīt.
certificates-none-macos = Neviens sertifikāts jūsu atslēgu ķēdē (Keychain) nevar šifrēt vai parakstīt.
certificates-none-other = Sistēmā Linux sertifikāti tiek ņemti no failiem: izvēlieties to sadaļā “Personas un atslēgas”.
certificates-title = Sertifikāti
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Izdevējs: { $issuer }, { $algorithm }, derīgs līdz { $date }
certificate-line-store = Izdevējs: { $issuer }, { $algorithm }, derīgs līdz { $date }, krātuvē “{ $store }”
certificate-store-other-people = Citas personas
certificate-store-personal = Personiskie
certificate-cant-encrypt = Nevar šifrēt: { $reason }
keys-yours = Jūsu atslēgas
# { $sealed } says where the private keys are kept.
keys-yours-description = Atslēgas, kurām var šifrēt arhīvus, un atslēgas, ar kurām tos paraksta. { $sealed }
keys-list-failed = Nevarēja izveidot jūsu atslēgu sarakstu: { $error }
keys-none = Vēl nav atslēgu.
keys-contacts = Kontaktpersonas
keys-contacts-description = Citu personu publiskās atslēgas un sertifikāti, pēc vārda, lai tām šifrētu un atpazītu to parakstus.
keys-no-contacts = Vēl nav kontaktpersonu.
certificates-description = Sistēmas sertifikāti, ar kuriem var šifrēt vai parakstīt arhīvus.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = ceļš ar “..” iziet ārpus mērķa mapes
skip-reason-outside-dest = ceļš ved ārpus mērķa mapes
skip-reason-links-disabled = saites ir izslēgtas
skip-reason-link-outside = saite norāda ārpus mērķa mapes
skip-reason-link-target-missing = saites mērķis nav atrasts
skip-reason-invalid-path = nederīgs ceļš
skip-reason-unsupported = netiek atbalstīts
skip-reason-unreadable = nav nolasāms
skip-reason-exists = jau pastāv
skip-reason-not-newer = nav jaunāks
skip-reason-blocked = bloķēts
skip-reason-link-failed = saiti neizdevās izveidot
