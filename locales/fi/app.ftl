# BeeZip's app, in Finnish (fi).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (fi): the words this translation uses throughout.
# archive → arkisto
# entry → kohde (a file, folder or link in an archive; also item, as Explorer counts them: "3 kohdetta")
# file → tiedosto
# folder → kansio
# extract → purkaa (as Explorer's "Pura kaikki")
# compress → pakata
# add → lisätä
# open → avata
# test → testata
# convert → muuntaa
# repair → korjata (the command: Korjaa)
# mend → korjata (damage: "korjata vauriot"); rebuild (damaged parts) → palauttaa
# recovery data → palautustiedot
# recovery key → palautusavain (as BitLocker's)
# password → salasana
# key → avain
# public key → julkinen avain
# private key → yksityinen avain
# signing key → allekirjoitusavain
# contact → yhteystieto
# certificate → varmenne
# certificate's subject → kohde (as Windows' certificate dialog names it)
# fingerprint → sormenjälki
# signature / sign → allekirjoitus / allekirjoittaa
# signer → allekirjoittaja
# encrypt / encrypted → salata / salattu
# unlock → avata lukitus
# way in → avaustapa (plural: avaustavat)
# post-quantum / classic → kvanttiturvallinen / perinteinen
# overwrite, replace → korvata
# skip → ohittaa
# job → tehtävä (job window → tehtäväikkuna); a job's title is a noun phrase ("Arkiston x.zip purkaminen")
# version → versio
# compact → tiivistää
# cut short (an edit) → keskeytyä (keskeytynyt muokkaus)
# cut back (to a version) → palauttaa versioon
# in place → paikallaan
# damaged / damage → vioittunut / vaurio; a damaged place → kohta ("vioittunut 3 kohdasta")
# settings → asetukset
# preview → esikatselu
# preview pane → esikatseluruutu
# right-click menu → pikavalikko
# Explorer → Resurssienhallinta
# open as a folder → avata kansiona
# put in archive → viedä arkistoon
# mark of the web → latausmerkintä (Mark of the Web)
# volume (of a split archive) → osa
# split (archive) → osiin jaettu (osiin jaettu arkisto)
# compression level → pakkaustaso, taso
# solid → kiinteä
# tab → välilehti
# This PC → Tämä tietokone
# security key → suojausavain
# PIN → PIN-koodi
# Projected File System → Windows Projected File System -ominaisuus (as Windows Features lists it, untranslated)
# jobs panel → Tehtävät
# KiB, MiB, GiB, TiB, PiB, B → kt, Mt, Gt, Tt, Pt, t (as Explorer shows sizes)
# Ctrl, Del, Backspace → Ctrl, Del, askelpalautin
# A name BeeZip fills in follows the word for its kind, which takes the case: "arkistoon { $name }".
# BeeZip, Windows and Microsoft Store take Finnish case endings: BeeZipin, BeeZipissä, Windowsin, Microsoft Storesta.
# Address: "sinä", mostly implied by the verb, as Windows 11 in Finnish. Quotation marks: ”…”.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip ei löytänyt sitä.
error-UnsupportedFormat = BeeZip ei voi avata tämäntyyppistä tiedostoa.
error-UnsupportedOperation = BeeZip ei voi tehdä sitä tälle arkistolle.
error-PasswordRequired = Tarvitaan salasana.
error-WrongPassword = Salasana on väärä.
error-Corrupt = Arkisto on vioittunut.
error-OutsideSandbox = Se on niiden kansioiden ulkopuolella, joihin BeeZip saa tässä kirjoittaa.
error-KeyRequired = Se on salattu, eikä mikään täällä avaa sitä.
error-SignatureRequired = Sitä ei ole allekirjoittanut vaadittu allekirjoittaja.
error-Conflict = Siellä on jo jotain.
error-LimitExceeded = Se ylittää jonkin BeeZipin rajoituksista.
error-Cancelled = Peruutettu.
error-BackendUnavailable = Jotain, mitä BeeZip tarvitsee tähän, ei ole käytettävissä.
error-Io = Tiedoston lukeminen tai kirjoittaminen epäonnistui.
error-Unsafe = Osa kohteista jätettiin pois: niiden purkaminen ei ollut turvallista.
error-InvalidArgs = BeeZipiltä pyydettiin jotain, mitä se ei voi tehdä.
error-Internal = BeeZipissä tapahtui virhe.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } vioittunut kohde ({ $what })
   *[other] { $count } vioittunutta kohdetta ({ $what })
}
error-already-exists = `{ $path }` on jo olemassa
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } vaarallinen kohde ohitettiin
   *[other] { $count } vaarallista kohdetta ohitettiin
}; { $files ->
    [one] { $files } tiedosto purettiin kansioon { $dest }
   *[other] { $files } tiedostoa purettiin kansioon { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Kohdetta `{ $entry }` ei purettu: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arkistossa on palautustiedot, joilla se voidaan ehkä korjata: { $command }
error-recovery-mends = { $error }. Se on vioittunut { $places ->
    [one] { $places } kohdasta
   *[other] { $places } kohdasta
} ({ $size }), ja palautustiedoilla se voidaan korjata: { $command }
error-recovery-mends-itself = { $error }. Se on vioittunut { $places ->
    [one] { $places } kohdasta
   *[other] { $places } kohdasta
} itse palautustiedoissa, ja palautustiedoilla se voidaan korjata: { $command }
error-recovery-too-much = { $error }. Se on vioittunut { $places ->
    [one] { $places } kohdasta
   *[other] { $places } kohdasta
} ({ $size }), mikä on enemmän kuin palautustiedoilla voidaan korjata (enintään { $most } kohtaa tai { $run } peräkkäin), joten sitä ei voida korjata
error-recovery-too-much-itself = { $error }. Se on vioittunut { $places ->
    [one] { $places } kohdasta
   *[other] { $places } kohdasta
} itse palautustiedoissa, mikä on enemmän kuin palautustiedoilla voidaan korjata (enintään { $most } kohtaa tai { $run } peräkkäin), joten sitä ei voida korjata
error-recovery-no-damage = { $error }. Sen palautustiedot eivät löydä vaurioita alueelta, jonka ne kattavat, joten niillä ei voida korjata tätä

## The welcome screen, shown with no archive open.

welcome-drop-here = Pudota tiedostot tähän
welcome-drop-to-open = Avaa pudottamalla
welcome-intro = Pudota arkisto tähän selataksesi sitä tai pudota tiedostoja ja kansioita pakataksesi ne uuteen arkistoon. BeeZip lukee zip-, 7z-, RAR- ja tar-arkistoja sekä pakattuja tiedostoja, myös osiin jaettuja arkistoja.
welcome-open = Avaa arkisto…
welcome-open-as-folder = Avaa kansiona…
welcome-open-as-folder-title = Näytä arkisto kansiona, jota mikä tahansa ohjelma voi käyttää
welcome-new = Uusi arkisto…
welcome-settings = Asetukset
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K näyttää kaikki komennot.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Avataanko arkistot BeeZipillä?
default-app-choose = Valitse BeeZip…
default-app-not-now = Ei nyt
default-app-close = Sulje
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windowsissa voit valita BeeZipin jokaiselle käyttämällesi tyypille BeeZipin sivulla Asetuksissa.
default-app-windows-settings = Windowsissa voit valita BeeZipin jokaiselle käyttämällesi tyypille kohdassa Asetukset → Sovellukset → Oletussovellukset.
default-app-other = BeeZipistä tulee sovellus, joka avaa zip-, 7z- ja tar-arkistot sekä muut sen lukemat arkistot.
default-app-macos = BeeZipistä tulee sovellus, joka avaa zip-, 7z- ja tar-arkistot sekä muut sen lukemat arkistot. macOS saattaa pyytää sinua vahvistamaan.
default-app-choosing = BeeZipin valitseminen
default-app-another = Toinen sovellus

opening-title = Arkistojen avaaminen
opening-description = { $platform ->
    [windows] Sovellus, jolla Resurssienhallinta avaa kunkin arkistotyypin.
    [macos] Sovellus, jolla Finder avaa kunkin arkistotyypin.
   *[other] Sovellus, jolla tiedostonhallintasi avaa kunkin arkistotyypin.
}
opening-now = Nyt
opening-checking = Tarkistetaan…
opening-check-failed = Tarkistus epäonnistui: { $error }
opening-unknown = Järjestelmä ei kerro, mikä sovellus avaa kunkin tyypin.
opening-windows-asks = Windows kysyy
opening-no-app = Ei sovellusta
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip Microsoft Storesta
opening-copy-in = BeeZip kansiossa { $folder }
opening-another-copy = Toinen BeeZip-kopio
opening-no-types = Ei vielä tyyppejä
opening-not-installed = Tätä BeeZip-kopiota ei ole asennettu, joten se ei muuta tiedostotyyppejä.
opening-default-apps = Oletussovellukset
opening-default-apps-title = BeeZipin sivu Windowsin Asetuksissa, jossa valitset sen kullekin tyypille
opening-with-beezip = Avaa arkistot BeeZipillä

## Settings. A `$platform` is windows, macos or linux.

settings-title = Asetukset
settings-description = Muutokset tallennetaan heti, kun teet ne.
settings-created-later = (luodaan, kun muutat jotakin asetusta)
settings-open-config = Avaa config.toml
settings-opening-config = config.toml-tiedoston avaaminen
settings-show-in-folder = Näytä kansiossa
settings-showing-config = config.toml-tiedoston näyttäminen
settings-done = Valmis
settings-load-failed = Asetuksia ei voitu lukea: { $error }
settings-config-broken = config.toml-tiedostoa ei voi käyttää, joten BeeZip käyttää oletusasetuksia, kunnes tiedosto on korjattu. Asetuksen muuttaminen tässä korjaa tiedoston, jos se on yhä kelvollista TOML:ää.
settings-paths-none = Ei mitään

settings-appearance = Ulkoasu
settings-theme = Teema
settings-theme-hint = { $platform ->
    [macos] ”Järjestelmä” noudattaa macOS:n vaaleaa tai tummaa tilaa.
    [linux] ”Järjestelmä” noudattaa järjestelmän vaaleaa tai tummaa tilaa.
   *[windows] ”Järjestelmä” noudattaa Windowsin vaaleaa tai tummaa tilaa.
}
theme-system = Järjestelmä
theme-light = Vaalea
theme-dark = Tumma

settings-language = Kieli
settings-language-system = { $platform ->
    [macos] Sama kuin macOS:ssä ({ $name })
    [linux] Sama kuin järjestelmässä ({ $name })
   *[windows] Sama kuin Windowsissa ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Sovellus, sen tehtäväikkunat, Resurssienhallinnan valikko ja esikatseluruutu. Komentorivi pysyy englanninkielisenä.
   *[other] Sovellus. Komentorivi pysyy englanninkielisenä.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Kääntänyt Claude (tekoäly).
settings-language-correct = Ehdota korjausta
settings-language-pseudo = Pseudokieli testausta varten

settings-extracting = Purkaminen
settings-extract-overwrite = Tiedosto on jo olemassa
overwrite-ask = Kysy
overwrite-always = Korvaa se
overwrite-newer = Korvaa se, jos arkiston kopio on uudempi
overwrite-rename = Säilytä molemmat ja nimeä uusi uudelleen
overwrite-never = Säilytä nykyinen tiedosto
settings-links = Linkit
settings-links-hint = Kun tämä ei ole käytössä, arkiston symboliset linkit ja kiintolinkit ohitetaan.
settings-links-check = Luo arkiston sisältämät linkit
settings-motw = Latausmerkintä
settings-motw-hint = { $platform ->
    [macos] macOS tarkistaa internetistä ladatuksi merkityn sovelluksen ennen kuin se avataan ensimmäisen kerran.
   *[other] Windows varoittaa ennen kuin avaat tiedostoja, jotka on merkitty internetistä ladatuiksi.
}
settings-motw-all = { $platform ->
    [macos] Säilytä se puretuissa tiedostoissa, kuten Arkistotyökalu tekee
   *[other] Säilytä se puretuissa tiedostoissa, kuten Resurssienhallinta tekee
}
settings-motw-none = Jätä se pois
settings-names = Nimien merkistö
settings-names-hint = Nimille, jotka arkisto tallentaa tavuina: zip-arkistot ilman UTF-8-lippua sekä tar-arkistot. Kukin välilehti voi valita omansa.
settings-threads = Säikeet
settings-extract-threads-hint = Zip- ja xz-tiedostoille. 0 tarkoittaa yhtä säiettä ydintä kohden; 1 käyttää yhtä.

settings-editing = Muokkaaminen
settings-editing-description = Tiedostojen lisääminen arkistoon lisäysikkunasta tai komennolla beezip add.
settings-edit-overwrite = Kohde on jo olemassa

settings-creating = Luominen
settings-create-threads-hint = 0 tarkoittaa yhtä säiettä ydintä kohden.
settings-recovery = Palautustiedot
settings-recovery-hint = Uusille .bhive-arkistoille, jotka luodaan Uusi arkisto -toiminnolla tai komentoriviltä: niiden avulla Korjaa voi palauttaa vioittuneet osat tavu tavulta.
settings-codec = Yksittäisen tiedoston koodekki
settings-codec-hint = Koodekki, jota beezip compress käyttää, kun koodekkia ei anneta.

settings-levels = Pakkaustasot
settings-levels-description = { $platform ->
    [windows] Taso, jolla BeeZip pakkaa, kun et valitse tasoa, esimerkiksi Resurssienhallinnan valikosta tai komentoriviltä. Myös Uusi arkisto ja Lisää tiedostoja alkavat siitä. Pienempi on nopeampi, suurempi tekee pienempiä tiedostoja. Kunnes siirrät liukusäädintä, kukin muoto käyttää omaa oletustasoaan.
   *[other] Taso, jolla BeeZip pakkaa, kun et valitse tasoa, esimerkiksi komentoriviltä. Myös Uusi arkisto ja Lisää tiedostoja alkavat siitä. Pienempi on nopeampi, suurempi tekee pienempiä tiedostoja. Kunnes siirrät liukusäädintä, kukin muoto käyttää omaa oletustasoaan.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Koskee: { $what }.
settings-levels-and = { $first } sekä { $second }
settings-levels-files = tiedostot { $list }
settings-levels-streams = { $name }-virrat
settings-levels-archives = arkistot { $list }
settings-levels-default-of = Muodon { $name } oletustaso on { $level }.
level-default = { $level } (oletus)
level-reset = Palauta muodon { $name } oletustaso
level-reset-all-title = Palauta oletukset
level-reset-title = Palauta oletus, { $level }

settings-limits = Rajoitukset
settings-limits-description = Rajoitukset pysäyttävät zip-pommit ja hallitsemattomasti kasvavat arkistot. Tyhjä kenttä palauttaa rajoituksen oletusarvoonsa.
settings-expansion = Laajeneminen
settings-expansion-hint = Kuinka paljon arkisto saa enintään kasvaa: purettu koko jaettuna pakatulla koolla.
settings-entries = Kohteet
settings-entries-hint = Kuinka monta kohdetta arkistossa saa enintään olla.
settings-memory = Purkajan muisti
settings-memory-hint = Megatavuina (Mt) kullekin purkajalle.
settings-total = Kokonaiskoko
settings-total-hint = Kuinka paljon yksi tehtävä saa enintään purkaa, tavuina.
settings-unlimited = Rajoittamaton

settings-job-windows = Tehtäväikkunat
settings-job-windows-description = Resurssienhallinnan valikko avaa yhden jokaista napsautusta kohden: Pura tähän, Testaa arkisto, Lisää arkistoon…
settings-when-done = Kun tehtävä on valmis
settings-close-when-done = Sulje ikkuna onnistumisen jälkeen, jos mitään ei ohitettu eikä nimetty uudelleen

settings-store = Microsoft Store
settings-store-description = Microsoft Store pitää tämän BeeZip-kopion ajan tasalla.
settings-store-local-cache = Nämä asetukset ovat Store-paketin omassa kansiossa, jonka Windows poistaa, kun BeeZipin asennus poistetaan.
settings-updates = Päivitykset
settings-updates-description = BeeZip kysyy GitHubista uusinta julkaisuaan. Päivitys ladataan ja asennetaan vain, kun napsautat sitä.
settings-look-for-updates = Etsi päivityksiä
settings-updates-check = Kun BeeZip käynnistyy, enintään kerran päivässä

settings-mcp = MCP-palvelin
settings-mcp-description = Komennolle beezip mcp, jota tekoälyavustajat käyttävät. Sen valitsimet --root ja --read-only ohittavat nämä.
settings-mcp-roots = Saa kirjoittaa kansioihin
settings-mcp-roots-hint = Yksi kansio riviä kohden. Jos kansioita ei ole, avustajat voivat lukea arkistoja mutta eivät voi kirjoittaa mitään.
settings-read-only = Vain luku
settings-read-only-check = Tarjoa vain komennot, jotka eivät kirjoita

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Resurssienhallinnan valikko
explorer-description = BeeZipin kohteet Resurssienhallinnan pikavalikossa ja sen esikatseluruutu Windows-tilillesi.
explorer-menu = Valikko
explorer-checking = Tarkistetaan…
explorer-only-windows = Resurssienhallinnan valikko on vain Windowsissa.
explorer-check-failed = Valikkoa ei voitu tarkistaa: { $error }
explorer-installed-top = Asennettu: kohteet ylimmällä tasolla
explorer-installed-submenu = Asennettu: ”BeeZip”-alivalikko
explorer-installed-modern-dev = Asennettu: Windows 11:n valikko, kehityspakettina
explorer-installed-modern = Asennettu: Windows 11:n valikko
explorer-from-store = Microsoft Store -paketin tarjoama
explorer-not-installed = Ei asennettu
explorer-other-store = Myös Microsoft Storen BeeZip on asennettu, joten Resurssienhallinta näyttää kaksi BeeZip-valikkoa. Poista niistä toisen asennus.
explorer-other-installer = Myös asennusohjelmalla asennetulla tai kannettavalla BeeZipillä on valikko, joten Resurssienhallinta näyttää kaksi BeeZip-valikkoa. Poista niistä toisen asennus tai poista sen valikko sen asetuksista.
explorer-install-question = Lisätäänkö BeeZip Resurssienhallinnan pikavalikkoon?
explorer-install = Asenna
explorer-repair-question = Rekisteröidäänkö BeeZipin valikko Resurssienhallintaan uudelleen? Tämä korjaa valikon, joka on lakannut toimimasta.
explorer-repair = Korjaa
explorer-remove-question = Poistetaanko BeeZip Resurssienhallinnan pikavalikosta? Nämä asetukset säilyvät siltä varalta, että asennat sen uudelleen.
explorer-remove = Poista
explorer-cancel = Peruuta
explorer-layout = Asettelu
explorer-layout-modern-hint = Windows 11:n oma valikko näyttää aina alivalikon.
explorer-layout-hint = Kun tämä ei ole käytössä, jokainen kohde on valikon ylimmällä tasolla.
explorer-layout-check = Näytä kohteet ”BeeZip”-alivalikossa
explorer-items = Kohteet
explorer-items-hint = Arkistoja koskevat kohteet näkyvät vain arkistoille.
explorer-preview = Esikatseluruutu
explorer-preview-store-hint = Resurssienhallinnan esikatseluruutu (Alt+P) näyttää valitsemasi arkiston sisällön. Microsoft Store -paketissa esikatselu on aina mukana, joten kun tämä ei ole käytössä, ruutu kertoo sen sijaan, että esikatselut on poistettu käytöstä.
explorer-preview-hint = Resurssienhallinnan esikatseluruutu (Alt+P) näyttää valitsemasi arkiston sisällön silloinkin, kun tämän tyypin avaa toinen sovellus.
explorer-preview-check = Näytä arkistojen sisältö esikatseluruudussa
explorer-preview-skipped = { $count ->
    [one] { $types } säilyttää toisen sovelluksen esikatselun.
   *[other] { $types } säilyttävät toisen sovelluksen esikatselun.
}
menu-item-open = Avaa BeeZipissä
menu-item-open-folder = Avaa kansiona
menu-item-extract-here = Pura tähän
menu-item-extract-folder = Pura kansioon ”a\”
menu-item-extract-to = Pura kansioon…
menu-item-test = Testaa arkisto
menu-item-close-folder = Sulje (avoimessa kansiossa)
menu-item-add-zip = Lisää arkistoon ”a.zip”
menu-item-add-bhive = Lisää arkistoon ”a.bhive”
menu-item-add-7z = Lisää arkistoon ”a.7z”
menu-item-add-tar-zst = Lisää arkistoon ”a.tar.zst”
menu-item-compress-to = Pakkaa arkistoon…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Tämän arkiston avaaminen salasanalla vaatii { $need } Gt muistia, yli puolet tämän tietokoneen muistista ({ $total } Gt). Muut ohjelmat saattavat hidastua, kunnes se on valmis.
memory-question-ask = Käytetäänkö näin paljon muistia?
memory-use = Käytä
memory-dont = Älä avaa
update-store = Microsoft Store pitää tämän BeeZip-kopion ajan tasalla.
update-not-built = Tämä BeeZipin koontiversio ei etsi päivityksiä.
update-off = Päivitysten etsiminen on poistettu käytöstä asetuksissa.
update-portable = Kannettava BeeZip-kopio ei asenna päivityksiä: lataa uusi versio ilmoituspalkista.
update-none = Asennettavaa päivitystä ei ole: etsi ensin päivityksiä.
# { $error } is the updater's own message, in English.
update-download-failed = Päivitystä versioon { $version } ei voitu ladata: { $error }
update-install-failed = Päivitystä versioon { $version } ei voitu asentaa: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } t
size-kib = { $n } kt
size-mib = { $n } Mt
size-gib = { $n } Gt
size-tib = { $n } Tt
size-pib = { $n } Pt
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } s
duration-minutes = { $m } min
duration-hours = { $h } h { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Teema: { $theme }
# Beside the theme in use now.
palette-current = nykyinen

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automaattinen: UTF-8, muuten Windowsin koodisivu
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, Yhdysvallat (437)
encoding-cp850 = DOS, Länsi-Eurooppa (850)
encoding-cp852 = DOS, Keski-Eurooppa (852)
encoding-cp866 = DOS, kyrillinen (866)
encoding-cp932 = Japani, Shift-JIS (932)
encoding-euc-jp = Japani, EUC-JP
encoding-cp936 = Kiina (yksinkertaistettu), GBK (936)
encoding-gb18030 = Kiina (yksinkertaistettu), GB18030
encoding-cp950 = Kiina (perinteinen), Big5 (950)
encoding-cp949 = Korea (949)
encoding-cp874 = Thai (874)
encoding-cp1250 = Windows, Keski-Eurooppa (1250)
encoding-cp1251 = Windows, kyrillinen (1251)
encoding-cp1252 = Windows, Länsi-Eurooppa (1252)
encoding-cp1253 = Windows, kreikka (1253)
encoding-cp1254 = Windows, turkki (1254)
encoding-cp1255 = Windows, heprea (1255)
encoding-cp1256 = Windows, arabia (1256)
encoding-cp1257 = Windows, Baltia (1257)
encoding-cp1258 = Windows, vietnam (1258)
encoding-koi8-r = Kyrillinen, KOI8-R
encoding-koi8-u = Kyrillinen, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Kyrillinen (ISO 8859-5)
encoding-iso-8859-7 = Kreikka (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Kohdetta { $name } ei voi lukea: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } tehtävä on käynnissä. Peruutetaanko se ja lopetetaan?
   *[other] { $count } tehtävää on käynnissä. Peruutetaanko ne ja lopetetaan?
}
close-guard-close-question = { $count ->
    [one] { $count } tehtävä on käynnissä. Peruutetaanko se ja suljetaan?
   *[other] { $count } tehtävää on käynnissä. Peruutetaanko ne ja suljetaan?
}
close-guard-quit = Peruuta ja lopeta
close-guard-close = Peruuta ja sulje
close-guard-keep-working = Jatka työskentelyä

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Kohteen { $name } lukeminen
job-adding = Kohteen { $name } lisääminen
job-deleting = Kohteen { $name } poistaminen
job-exporting = Kohteen { $name } vieminen
job-making = Kohteen { $name } luominen

## Buttons many dialogs share.

dialog-done = Valmis
dialog-cancel = Peruuta
dialog-close = Sulje
dialog-browse = Selaa…
dialog-dismiss = Hylkää

## A tab's name encoding.

encoding-as-settings = Kuten asetuksissa
encoding-hint = Nimille, jotka arkisto tallentaa tavuina: zip-arkistot ilman UTF-8-lippua sekä tar-arkistot. Valitse toinen, jos nimet näyttävät vääriltä.
encoding-title = Arkiston { $name } nimien merkistö
encoding-read-as = Lue nimet merkistöllä

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Ei käytössä
recovery-amount-suggested = { $amount } (suositus)
# { $run } is a size: "31.2 MiB".
recovery-mends = voi korjata enintään { $places ->
    [one] { $places } vioittuneen kohdan
   *[other] { $places } vioittunutta kohtaa
} tai { $run } peräkkäin
recovery-mends-each-part = voi korjata enintään { $places ->
    [one] { $places } vioittuneen kohdan
   *[other] { $places } vioittunutta kohtaa
} tai { $run } peräkkäin jokaisessa sen { $parts } osassa
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Palautustiedot eivät kata viimeisintä muokkausta: sen { $size } kirjoitti BeeZip-versio, jossa ei ole palautustietoja.
recovery-no-damage = Palautustietojen kattamalla alueella ei ole vaurioita.
recovery-damaged-own = Vioittunut { $count ->
    [one] { $count } kohdasta
   *[other] { $count } kohdasta
} itse palautustiedoissa
recovery-damaged = Vioittunut { $count ->
    [one] { $count } kohdasta
   *[other] { $count } kohdasta
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; palautustiedoilla se voidaan korjata.
recovery-damage-too-much = { $where }: enemmän kuin palautustiedoilla voidaan korjata (enintään { $places ->
    [one] { $places } kohta
   *[other] { $places } kohtaa
} tai { $run } peräkkäin).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } lohko
   *[other] { $count } lohkoa
} itse palautustiedoista
repair-places = { $count ->
    [one] { $count } vioittunut kohta
   *[other] { $count } vioittunutta kohtaa
} ({ $size })
repair-places-and-own = { $places } ja { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Arkisto { $name } korjattiin paikallaan: palautettiin { $rebuilt }
repair-mended-into = Arkisto { $name } korjattiin tiedostoon { $out }: palautettiin { $rebuilt }
repair-couldnt-mend = Arkistoa { $name } ei voitu korjata
repair-unmendable-parts = { $count ->
    [one] { $count } osa, jossa oli enemmän vaurioita kuin sen palautustiedoilla voidaan korjata, jätettiin ennalleen
   *[other] { $count } osaa, joissa oli enemmän vaurioita kuin niiden palautustiedoilla voidaan korjata, jätettiin ennalleen
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Arkisto { $name } palautettiin versioon { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = arkisto { $name } palautettiin versioon { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Arkisto { $name } ei tarvinnut korjausta: sen palautustiedot eivät löydä vaurioita
repair-not-needed = Arkisto { $name } ei tarvinnut korjausta

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Salasana
slot-recovery-key = Palautusavain
slot-public-key = Julkinen avain
slot-post-quantum-key = Kvanttiturvallinen julkinen avain
slot-rsa-certificate = RSA-varmenne
slot-ec-p256 = EC-varmenne tai Tämä tietokone (P-256)
slot-ec-p384 = EC-varmenne (P-384)
slot-security-key = Suojausavain tai Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Tämä tietokone
way-security-key = Suojausavain
way-ec-p256 = EC-varmenne (P-256)

recipient-empty = Liitä julkinen avain tai kirjoita yhteystiedon nimi.
recipient-private-key = Tämä on yksityinen avain: kuka tahansa, jolla se on, voi avata sen, minkä se avaa. Liitä sen sijaan julkinen avain (age1…).
recipient-signing-key = Tämä on allekirjoitusavain (bzsig1…): sillä tarkistetaan allekirjoituksia, eikä arkistoja voi salata sille.
recipient-unknown = Ei julkinen avain (age1… tai age1pq1…) eikä yhteystiedon nimi.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (oma)

protection-only-here-this-pc = ”Tämä tietokone” avaa sen vain tällä tietokoneella. Lisää myös salasana, palautusavain, suojausavain tai jonkun toisen avain, jotta sen voi avata muuallakin.
protection-only-here-hello = Windows Hello avaa sen vain tällä tietokoneella. Lisää myös salasana, palautusavain, suojausavain tai jonkun toisen avain, jotta sen voi avata muuallakin.
protection-only-here-both = ”Tämä tietokone” ja Windows Hello avaavat sen vain tällä tietokoneella. Lisää myös salasana, palautusavain, suojausavain tai jonkun toisen avain, jotta sen voi avata muuallakin.
protection-others-could-forge = Kuka tahansa, joka voi avata tämän, voisi myös tehdä arkiston, jonka salasanasi avaa.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Kestää kvanttitietokoneiden hyökkäykset: jokainen avaustapa on kvanttiturvallinen.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Ei kestä kvanttitietokoneiden hyökkäyksiä: { $names } käyttää perinteisiä avaimia.
   *[other] Ei kestä kvanttitietokoneiden hyökkäyksiä: { $names } käyttävät perinteisiä avaimia.
}

recovery-key-length = Palautusavaimessa on 48 numeroa, tässä { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Ryhmässä { $group } ({ $digits }) on kirjoitusvirhe.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Noin { $bits } bittiä: erittäin heikko, arvattavissa hetkessä.
strength-weak = Noin { $bits } bittiä: heikko. Vähintään neljä satunnaista sanaa on turvallisempi.
strength-good = Noin { $bits } bittiä: hyvä.
strength-strong = Noin { $bits } bittiä: vahva.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Windows Projected File System -ominaisuuden tarkistaminen
folders-turning-on-projfs = Windows Projected File System -ominaisuuden ottaminen käyttöön
folders-extracting-into = Arkiston { $name } purkaminen kansioon
folders-opening-as = Arkiston { $name } avaaminen kansiona
folders-opening = Kansion { $name } avaaminen
folders-closing = Kansion { $name } sulkeminen
folders-pick-title = Avaa kansiona
folders-left-out-links = { $count ->
    [one] { $count } linkki
   *[other] { $count } linkkiä
}
folders-left-out-names = { $count ->
    [one] { $count } nimi, jota Windows ei voi käyttää
   *[other] { $count } nimeä, joita Windows ei voi käyttää
}
folders-left-out-unsafe = { $count ->
    [one] { $count } vaarallinen polku
   *[other] { $count } vaarallista polkua
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Ei näytetä: { $list }
   *[other] Ei näytetä: { $list }
}
folders-open-already = Se oli jo auki kansiossa { $path }
folders-opened-copy = Kopio, purettu kansioon { $path }; Sulje poistaa sen
folders-opened-in = Kansiossa { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Arkisto { $name } on auki kopiona
folders-open-as-folder = Arkisto { $name } on auki kansiona
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Lisäämäsi tiedosto
        [changed] Muuttamasi tiedosto
       *[both] Lisäämäsi tai muuttamasi tiedosto
    }
   *[other] { $whose ->
        [added] Lisäämäsi { $count } tiedostoa
        [changed] Muuttamasi { $count } tiedostoa
       *[both] Lisäämäsi tai muuttamasi { $count } tiedostoa
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } vietiin arkistoon { $archive }
folders-added-moved = { $subject } siirrettiin kansioon { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } siirrettiin kansioon { $folder } arkiston { $archive } sijaan: { $why }
folders-added-deleted = { $subject } poistettiin
folders-closed = Kansio { $name } suljettiin
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Kansio { $name } suljettiin. { $line }
folders-closed-unchanged = Kansio { $name } suljettiin, mutta arkisto ei muuttunut
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Tässä kansiossa on { $count } lisäämäsi tiedosto. Sulkeminen poistaa kansion.
        [changed] Tässä kansiossa on { $count } muuttamasi tiedosto. Sulkeminen poistaa kansion.
       *[both] Tässä kansiossa on { $count } lisäämäsi tai muuttamasi tiedosto. Sulkeminen poistaa kansion.
    }
   *[other] { $whose ->
        [added] Tässä kansiossa on { $count } lisäämääsi tiedostoa. Sulkeminen poistaa kansion.
        [changed] Tässä kansiossa on { $count } muuttamaasi tiedostoa. Sulkeminen poistaa kansion.
       *[both] Tässä kansiossa on { $count } lisäämääsi tai muuttamaasi tiedostoa. Sulkeminen poistaa kansion.
    }
}
folders-item-changed = { $name } (muutettu)
folders-item-gone = { $name } (poistettu)
folders-close-title = Sulje kansio
folders-none-open = Yhtään arkistoa ei ole auki kansiona.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Kansio { $name } jäi auki, kun BeeZip tai Windows viimeksi sammui, ja se on nyt suljettu. Lisäämäsi tai muuttamasi tiedostot ovat täällä: { $where }.
folders-cleaned-several = { $count } kansiota jäi auki, kun BeeZip tai Windows viimeksi sammui, ja ne on nyt suljettu. Lisäämäsi tai muuttamasi tiedostot ovat täällä: { $where }.
folders-cleaned-one = Kansio jäi auki, kun BeeZip tai Windows viimeksi sammui, ja se on nyt suljettu. Lisäämäsi tai muuttamasi tiedostot ovat täällä: { $where }.
folders-kept-title = Lisäämäsi tai muuttamasi tiedostot säilytettiin

job-extracting = Arkiston { $name } purkaminen
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Kohteen { $what } purkaminen arkistosta { $name }
job-extracting-items-from = { $count ->
    [one] { $count } kohteen purkaminen arkistosta { $name }
   *[other] { $count } kohteen purkaminen arkistosta { $name }
}
job-measuring = Arkiston { $name } mittaaminen

## Dragging files out of an archive into Explorer.

drag-failed = Kohteiden vetäminen ulos
drag-changed-since-signed = Sitä on muutettu allekirjoittamisen jälkeen, joten sen tiedostoja ei vedetä ulos: pura ne täältä, jos haluat ne silti.
drag-too-big = Se on { $size }, enemmän kuin vetämisen enimmäiskoko { $cap }: Resurssienhallinta lakkaisi vastaamasta, kunnes kaikki olisi purettu. Pura se sen sijaan täältä.

## Unlocking an encrypted archive.

unlock-kept = BeeZip pitää tämän arkiston lukituksen avattuna, kunnes suljet sen välilehden, eikä koskaan tallenna kirjoittamaasi.

job-opening = Arkiston { $name } avaaminen
# { $what } is a file in the archive { $name }.
job-updating-in = Kohteen { $what } päivittäminen arkistossa { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZipin allekirjoitusavain (ML-DSA-65 ja Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algoritmi, jota BeeZip ei tunne
# Whom a signature is from, inside the lines below.
signer-you = { $name } (sinä)
signer-expired = { $name }, jonka varmenne on vanhentunut
signer-revoked = { $name }, jonka varmenne on peruutettu
signer-unknown = tuntematon allekirjoittaja
signer-own-key = { $name } (allekirjoitusavaimesi)
signer-certificate = { $subject } (varmenne)
signatures-changed = Muutettu allekirjoittamisen jälkeen
signatures-unchecked = { $count ->
    [one] Allekirjoitettu, mutta allekirjoitusta ei voitu tarkistaa
   *[other] Allekirjoitettu, mutta allekirjoituksia ei voitu tarkistaa
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Allekirjoittanut: { $signers }
signatures-signed-by-unchecked = Allekirjoittanut: { $signers }; { $count } muuta allekirjoitusta ei voitu tarkistaa
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Myös sen allekirjoitus poistetaan. BeeZip tarjoutuu sitten allekirjoittamaan sen uudelleen avaimellasi { $keys }.
   *[other] Myös sen { $count } allekirjoitusta poistetaan. BeeZip tarjoutuu sitten allekirjoittamaan sen uudelleen avaimellasi { $keys }.
}
signatures-dropped = { $count ->
    [one] Myös sen allekirjoitus poistetaan: vain sen allekirjoittaja voi allekirjoittaa sen uudelleen.
   *[other] Myös sen { $count } allekirjoitusta poistetaan: vain sen allekirjoittajat voivat allekirjoittaa sen uudelleen.
}

keys-reading = Avaintesi lukeminen
certificates-reading = Varmenteidesi lukeminen
certificate-expired-warning = sen varmenne on vanhentunut, mikä ei estä sitä avaamasta arkistoa
certificate-untrusted-warning = järjestelmä ei luota sen varmenteeseen, mikä ei estä sitä avaamasta arkistoa

## Changing an archive.

edit-earlier-version = Aiempi versio on vain luku -tilassa.
edit-reading = Luetaan arkistoa…
delete-question-one = Poistetaanko kohde { $name } arkistosta { $archive }?
delete-question = { $count ->
    [one] Poistetaanko { $count } kohde arkistosta { $archive }?
   *[other] Poistetaanko { $count } kohdetta arkistosta { $archive }?
}
rename-empty = Nimi ei voi olla tyhjä.
rename-separator = Nimessä ei voi olla merkkiä / tai \.
rename-dots = Nimi ei voi olla { $name }.

## The Open dialog's file types.

filter-archives = Arkistot
filter-all-files = Kaikki tiedostot

## The main window.

app-not-archive = { $name } ei ole arkisto
app-not-archive-pack = BeeZip voi pakata sen uuteen arkistoon: pudota se ikkunaan.
app-open-title = Avaa arkisto
app-opening = Avaaminen
app-update-title = Päivitä kansiosta
app-recovery-data-title = Lisää palautustiedot
app-recovery-data-not-now = Arkistoon { $name } ei voi lisätä palautustietoja juuri nyt.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Palautustiedot voivat olla vain .bhive-arkistossa; { $name } on { $format }-arkisto.
app-still-reading = Arkistoa { $name } luetaan vielä.
app-protection-title = Kuka voi avata tämän
app-protection-earlier = { $name } on aiempi versio: valitse arkiston omalla välilehdellä, kuka voi avata sen.
app-protection-not-encrypted = { $name } ei ole salattu .bhive-arkisto: siinä ei ole muutettavia avaustapoja.
app-sign-title = Allekirjoita
app-sign-not-now = Arkistoa { $name } ei voi allekirjoittaa juuri nyt.
app-sign-only-bhive = Vain .bhive-arkiston voi allekirjoittaa; { $name } on { $format }-arkisto.
app-drop-cant-edit = Arkistoa { $name } ei voi muokata: pudota pakataksesi tiedostot uuteen arkistoon
app-drop-add = Pudota lisätäksesi arkistoon { $name }
app-drop-open = Pudota arkisto avataksesi sen tai tiedostoja pakataksesi ne

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Avaa arkisto…
palette-open-as-folder = Avaa arkisto kansiona…
palette-new = Uusi arkisto…
palette-extract = Pura { $name }…
palette-test = Testaa { $name }
palette-open-folder = Avaa { $name } kansiona
palette-add-files = Lisää tiedostoja arkistoon { $name }…
palette-add-folder = Lisää kansio arkistoon { $name }…
palette-update = Päivitä { $name } kansiosta…
palette-rename = Nimeä uudelleen arkistossa { $name }
palette-delete = Poista valitut arkistosta { $name }
palette-convert = Muunna { $name }…
palette-info = Arkiston { $name } tiedot
palette-encoding = Arkiston { $name } nimien merkistö…
palette-protection = Kuka voi avata arkiston { $name }…
palette-sign = Allekirjoita { $name }…
palette-recovery-data = Lisää palautustiedot arkistoon { $name }…
palette-repair = Korjaa { $name }…
palette-close = Sulje { $name }
palette-bench = Koodekkien suorituskykytesti…
palette-settings = Asetukset…
palette-about = Tietoja BeeZipistä

job-testing = Arkiston { $name } testaaminen

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Lisää tiedostoja arkistoon { $name }
browser-pick-folder-title = Lisää kansio arkistoon { $name }
browser-test-damaged = Arkisto { $name } on vioittunut
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Kaikki kohteet ovat yhä luettavissa.
browser-test-ok = Arkisto { $name } on kunnossa
browser-test-checked = { $count ->
    [one] { $count } kohde, { $size } tarkistettu.
   *[other] { $count } kohdetta, { $size } tarkistettu.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Polku
browser-up = Yksi kansio ylöspäin
browser-up-title = Yksi kansio ylöspäin (askelpalautin)
browser-listing-cancelled = Luettelointi peruutettiin.
browser-couldnt-open = Arkistoa { $name } ei voitu avata
browser-list-again = Luettele uudelleen
browser-open-left = Avaa se, mitä on jäljellä
browser-open-left-hint = Tämän arkiston loppu puuttuu. BeeZip voi silti näyttää ja purkaa tiedostot siitä, mitä on tallessa.
browser-opening = Avataan arkistoa { $name }…
browser-extract-title = Pura (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Pura { $count } kohde
   *[other] Pura { $count } kohdetta
}
browser-extract-all = Pura kaikki
browser-test-title = Testaa arkiston eheys
browser-test = Testaa
browser-open-folder = Avaa kansiona
browser-open-folder-title = Avaa kansiona: Resurssienhallinta näyttää arkiston tiedostot, ja mikä tahansa ohjelma voi avata ne
browser-info = Arkiston tiedot
browser-add-files = Lisää tiedostoja…
browser-add-folder = Lisää kansio…
browser-update = Päivitä kansiosta…
browser-rename = Nimeä uudelleen
browser-rename-title = Nimeä uudelleen (F2)
browser-delete = Poista
browser-delete-title = Poista (Del)
browser-convert = Muunna…
browser-convert-title = Muunna toiseen muotoon…
browser-sign = Allekirjoita…
browser-sign-title = Allekirjoita tai poista allekirjoituksia…
browser-resize-tree = Muuta kansiopuun kokoa
browser-resize-preview = Muuta esikatselun kokoa
browser-items = { $count ->
    [one] { $count } kohde
   *[other] { $count } kohdetta
}
browser-selected = { $count ->
    [one] { $count } kohde valittu
   *[other] { $count } kohdetta valittu
}
browser-version-of = Versio { $version }/{ $versions }, vain luku
browser-version = Versio { $version }, vain luku
browser-cut-short = Viimeisin muokkaus keskeytyi
browser-missing-volumes = Kaikki osat eivät ole tallessa
browser-short-volumes = Kaikki osat eivät ole ehjiä
browser-incomplete = Vajaa: näytetään se, mitä on jäljellä
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Ei muokattavissa: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, pakattuna { $packed }{ $encrypted ->
    [yes] , salattu
   *[no] { "" }
}{ $solid ->
    [yes] , kiinteä
   *[no] { "" }
}

job-listing = Arkiston { $name } luettelointi
job-compacting = Arkiston { $name } tiivistäminen
job-repairing = Arkiston { $name } korjaaminen
job-reading-versions = Arkiston { $name } versioiden lukeminen

## An archive's info.

info-reading = Luetaan…
info-format = Muoto
info-version = Versio
# After the version: "3 of 5, read-only".
info-read-only = , vain luku
info-levels = Tasot
info-entries = Kohteet
info-entries-value = { $entries }: { $files ->
    [one] { $files } tiedosto
   *[other] { $files } tiedostoa
}, { $dirs ->
    [one] { $dirs } kansio
   *[other] { $dirs } kansiota
}, { $links ->
    [one] { $links } linkki
   *[other] { $links } linkkiä
}
info-size = Koko
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, pakattuna { $packed } ({ $ratio })
info-methods = Menetelmät
info-encryption = Salaus
# { $names } is yes when the names are encrypted too.
info-encryption-none = Ei salausta
info-encryption-some = Osa kohteista{ $names ->
    [yes] , myös nimet
   *[no] { "" }
}
info-encryption-all = Kaikki kohteet{ $names ->
    [yes] , myös nimet
   *[no] { "" }
}
info-solid = Kiinteä
info-solid-blocks = { $solid ->
    [yes] Kyllä
   *[no] Ei
} ({ $count ->
    [one] { $count } lohko
   *[other] { $count } lohkoa
})
info-yes = Kyllä
info-no = Ei
info-sfx = Itsepurkautuva
info-volumes = Osat
info-missing-volumes = Puuttuvat osat
info-missing-volumes-hint = Tiedostoja, joiden tavuista yksikin on niissä, ei voi purkaa. Muut voi.
info-short-volumes = Katkenneet osat
info-short-volumes-hint = Tiedostoja, joiden tavuista yksikin on näiden osien lopun jälkeen, ei voi purkaa. Muut voi.
info-locked = Lukittu
info-locked-value = Kyllä, muutoksilta
info-recovery-record = Palautustietue
info-comment = Kommentti
info-note = Huomautus

## A .bhive's versions, in its info.

versions-of = { $version }/{ $versions }
versions-repair-question = Korjataanko arkisto { $name }?
versions-repair-body = Sen muokkaus keskeytyi. BeeZip palauttaa sen versioon { $version }, viimeiseen valmiiseen, sellaiseksi kuin se oli ennen tuota muokkausta. Se, mitä muokkaus kirjoitti, menetetään.
versions-repair-body-size = Sen muokkaus keskeytyi. BeeZip palauttaa sen versioon { $version }, viimeiseen valmiiseen, sellaiseksi kuin se oli ennen tuota muokkausta. Se, mitä muokkaus kirjoitti ({ $size }), menetetään.
versions-repair = Korjaa
versions-repair-button = Korjaa…
versions-cut-short = Arkiston { $name } muokkaus keskeytyi.
versions-cut-short-shown = BeeZip näyttää version { $version }, viimeisen valmiin. Muokkauksen jälkeensä jättämät tiedot ({ $size }) voidaan poistaa.
versions-cut-short-shown-earlier = BeeZip näyttää version { $version }, viimeisen valmiin. Muokkauksen jälkeensä jättämät tiedot ({ $size }) voidaan poistaa. Avaa arkiston oma välilehti korjataksesi sen.
versions-title = Versiot
versions-description = Jokainen muokkaus lisätään tiedostoon ja sitä edeltävä versio säilytetään, joten sen voi avata vain luku -tilassa, kunnes arkisto tiivistetään.
versions-written = Kirjoitettu
versions-signed = Allekirjoitettu
versions-open = Avaa
versions-current = (nykyinen)
versions-not-recorded = Ei tallennettu
versions-shown-here = Näytetään tässä
versions-open-current = Avaa nykyinen versio
versions-open-version = Avaa versio { $version }
versions-open-version-title = Avaa versio { $version } vain luku -tilassa välilehteen
versions-earlier-use = Aiempien versioiden viemä tila
versions-compact = Tiivistä…
compact-title = Tiivistetäänkö arkisto { $name }?
compact-description = BeeZip kirjoittaa sen uudelleen ilman sitä, mitä vain sen aiemmat versiot käyttävät. Versioita, joita se ei säilytä, ei voi enää avata sen jälkeen.
compact-description-size = BeeZip kirjoittaa sen uudelleen ilman sitä, mitä vain sen aiemmat versiot käyttävät ({ $size }, jos se ei säilytä yhtään). Versioita, joita se ei säilytä, ei voi enää avata sen jälkeen.
compact = Tiivistä
compact-keep = Säilytettävät aiemmat versiot
compact-keep-none = Vain nykyinen versio säilyy.
compact-keep-some = { $count ->
    [one] Nykyinen versio säilyy, samoin sitä edeltävä.
   *[other] Nykyinen versio säilyy, samoin { $count } sitä edeltävää.
}
compact-recovery-own = Säilytä omat: { $amount }
compact-recovery-none = Ei mitään, kuten nyt
compact-recovery-off = Ei käytössä: jätä pois
compact-recovery-off-hint = Tiivistetyssä arkistossa ei ole palautustietoja.
compact-recovery-own-hint = Yksi lohko koko tiivistetylle arkistolle, sen määrän mukaan.

## The tab strip.

tabs-label = Avoimet arkistot
tabs-open = Avaa
tabs-open-title = Avaa arkisto (Ctrl+O)
tabs-new = Uusi arkisto
tabs-new-title = Uusi arkisto (Ctrl+N)
tabs-commands = Komennot
tabs-commands-title = Kaikki komennot (Ctrl+K)

## The entry list's columns.

column-name = Nimi
column-size = Koko
column-packed = Pakattu
column-modified = Muokattu
column-method = Menetelmä
column-crc = CRC
column-encrypted = Salattu
column-name-sort = Lajittele nimen mukaan
column-size-sort = Lajittele koon mukaan
column-packed-sort = Lajittele pakatun koon mukaan
column-modified-sort = Lajittele muokkausajan mukaan
column-method-sort = Lajittele menetelmän mukaan
column-crc-sort = Lajittele CRC:n mukaan
column-encrypted-sort = Lajittele salauksen mukaan
# { $share } is a percentage: "36%".
entries-packed-share = { $share } sen koosta
entries-loading = Ladataan

## The folder tree.

tree-label = Kansiot
tree-open = Laajenna { $name }
tree-close = Kutista { $name }
tree-failed = Tätä kansiota ei voitu luetella.

job-planning = Arkiston { $name } purun suunnittelu
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Kuten asetuksissa: { $value }

## The extract dialog.

extract-title = Pura { $name }
extract = Pura
extract-to-title = Pura kansioon
extract-show-plan = Näytä suunnitelma
extract-changed-since-signed = Arkistoa { $name } on muutettu allekirjoittamisen jälkeen: purkamasi sisältö ei välttämättä ole sitä, minkä allekirjoittaja teki.
extract-anyway = Pura silti
extract-destination = Kohdekansio
extract-smart = Arkiston mukaan nimettyyn kansioon, jos siinä on useampi kuin yksi kohde
extract-all-entries = Kaikki kohteet
extract-selected-none = Valitut kohteet (ei valittuja)
extract-selected = Valitut kohteet ({ $count })
extract-existing = Olemassa olevat tiedostot
extract-overwrite-ask = Kysy joka kerta
extract-overwrite-always = Korvaa
extract-overwrite-newer = Korvaa, jos arkiston kopio on uudempi
extract-overwrite-rename = Säilytä molemmat (nimeä uusi uudelleen)
extract-overwrite-never = Ohita
extract-password-hint = Vain salatuille kohteille.
extract-strip = Poista kansiotasoja
extract-strip-hint = Poistaa näin monta ensimmäistä kansiota jokaisen polun alusta.
extract-links = Luo symboliset linkit, jotka pysyvät kohdekansion sisällä
extract-plan-empty = Mitään ei purettaisi.
extract-plan = { $count ->
    [one] { $count } kohde kirjoitettaisiin:
   *[other] { $count } kohdetta kirjoitettaisiin:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (ohitettu: { $why })

job-converting = Arkiston { $name } muuntaminen tiedostoksi { $output }
job-creating = Arkiston { $name } luominen

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Ei mitään
level-name-fast = Nopea
level-name-balanced = Tasapainoinen
level-name-high = Korkea
level-name-max = Maksimi
level-note-none = Ei pakkausta
level-note-fast = zstd 3: nopein
level-note-balanced = zstd 6: nopea ja pieni
level-note-high = LZMA2: pienempi, paljon hitaampi
level-note-max = LZMA2: pienin, hitain
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } on nopein, { $max } pienin
# { $value } is a level, or a level's name.
create-default = Oletus: { $value }.
create-default-configured = Oletus: { $value }, asetuksista.
create-recovery-hint = Niiden avulla Korjaa voi palauttaa arkiston vioittuneet osat tavu tavulta.
create-recovery-hint-off = Niiden avulla Korjaa voi palauttaa arkiston vioittuneet osat tavu tavulta. Oletuksena ei käytössä.
create-recovery-hint-configured = Niiden avulla Korjaa voi palauttaa arkiston vioittuneet osat tavu tavulta. Oletus: { $amount }, asetuksista.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versio { $version })
convert-keep-ways = Säilytä, kuka voi avata sen
convert-keep-ways-count = { $count ->
    [one] Säilytä, kuka voi avata sen: sen { $count } avaustapa
   *[other] Säilytä, kuka voi avata sen: sen { $count } avaustapaa
}
create-no-inputs = Lisää pakattavia tiedostoja tai kansioita.
create-no-output = Valitse, minne se tallennetaan.
convert-drops-encryption-password = Arkisto { $name } on salattu: anna uudelle arkistolle salasana tai kirjoita sen kohteet ilman salasanaa.
convert-drops-encryption-way = Arkisto { $name } on salattu: anna uudelle arkistolle avaustapa tai kirjoita sen kohteet ilman sitä.
convert-drops-encryption-format = Arkisto { $name } on salattu, eikä muotoa { $format } voi salata: kirjoita sen kohteet ilman salasanaa tai valitse toinen muoto.
create-weaker-zip = Zipin salaus jättää nimet, koot ja päivämäärät luettaviksi, ja sen salasanoja on nopea arvailla. .bhive-arkisto piilottaa kaiken ja tekee jokaisesta arvauksesta hitaan.
create-weaker-7z = 7z:n salaus ei huomaa muuttuneita tavuja, ja sen salasanoja on nopeampi arvailla. .bhive-arkisto piilottaa kaiken ja tekee jokaisesta arvauksesta hitaan.
create-use-bhive = Käytä .bhive-muotoa
inputs-add-files-title = Lisää tiedostoja
inputs-add-folders-title = Lisää kansioita
inputs-label = Tiedostot ja kansiot
inputs-list = Lähdekohteet
inputs-empty = Lisää tiedostoja tai kansioita tai pudota ne tähän.
inputs-remove = Poista { $name }
convert-title = Muunna { $name }
convert = Muunna
create = Luo
create-instead = Tiedostot menevät sen sijaan uuteen arkistoon.
convert-source = Lähde
create-save-as = Tallenna nimellä
create-level = Taso
create-solid = Pakkaa tiedostot yhdessä: pienempi, mutta yksittäisen tiedoston lukeminen on hitaampaa
create-threads-hint = Tyhjä käyttää asetustiedoston asetusta; 0 tarkoittaa yhtä säiettä ydintä kohden.
create-password-hint = Jätä tyhjäksi, jos et halua salausta.
create-zipcrypto = ZipCrypto (heikko, vanhoille työkaluille)
create-encrypt-names = Salaa myös tiedostonimet
convert-who-can-open = Kuka voi avata sen
convert-keeps-ways-hint = Uuden arkiston voi avata samoin kuin arkiston { $name }. Ikkunassa ”Kuka voi avata tämän” voit muuttaa sitä jälkeenpäin.
convert-new-ways = Uudet avaustavat, jotka valitaan alla
convert-decrypt = Kirjoita arkiston { $name } salatut kohteet ilman salasanaa
convert-or-password = Tai anna uudelle arkistolle salasana yllä.
convert-or-way = Tai anna uudelle arkistolle avaustapa yllä.
convert-cant-encrypt = Muotoa { $format } ei voi salata.
create-volumes = Jaa osiin
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Koko, esimerkiksi 100m, 4g tai 700MB. Tyhjä tarkoittaa yhtä tiedostoa.
create-volumes-none = Ei mitään
create-exclude = Jätä pois
create-exclude-hint = Yksi malli riviä kohden, esimerkiksi *.tmp tai node_modules.

job-adding-to = Tiedostojen lisääminen arkistoon { $name }
job-checking = Arkiston { $name } tarkistaminen
job-updating = Arkiston { $name } päivittäminen

## Adding files to an archive.

edit-overwrite-ask = Kysy joka kerta
edit-overwrite-always = Korvaa arkiston kohde
edit-overwrite-newer = Korvaa se, jos tiedosto on uudempi
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Säilytä molemmat ja lisää uusi nimellä ”nimi (1)”
edit-overwrite-never = Ohita tiedosto
add-no-inputs = Lisää tiedostoja tai kansioita, jotka laitetaan siihen.
add-password-names = Kirjoita arkiston salasana: sen nimet on salattu.
add-password-new = Kirjoita salasana uusille tiedostoille tai jätä ne salaamatta.
add-names-encrypted-hint = Arkiston nimet on salattu, joten uudet tiedostot saavat sen salasanan.
add-unencrypted-hint = Uudet tiedostot lisätään salaamattomina salattujen rinnalle.
add-encrypt = Salaa uudet tiedostot
add-title = Lisää arkistoon { $name }
add = Lisää
add-into = Kansioon
add-into-hint = Kansio arkiston sisällä; tyhjä tarkoittaa ylintä tasoa. Se luodaan, jos sitä ei ole.
add-into-top = Arkiston ylin taso
add-already-there = Jo olemassa
add-already-there-hint = Kun arkistossa on kohde, jolla on tiedoston polku.
add-method-hint = Uusille tiedostoille.
add-level-whole = Koko arkisto pakataan uudelleen tällä tasolla.
add-level-own = Arkiston oma taso, { $level }.
add-protection = Suojaus
add-protection-hint = Uudet tiedostot salataan kuten muutkin, ja samat avaustavat avaavat ne. Jos haluat muuttaa, kuka voi avata sen, käytä ikkunaa ”Kuka voi avata tämän”.
add-drops-signatures = { $count ->
    [one] Lisääminen muuttaa sen sisältöä, joten sen allekirjoitus poistetaan. Allekirjoita se uudelleen tässä.
   *[other] Lisääminen muuttaa sen sisältöä, joten sen { $count } allekirjoitusta poistetaan. Allekirjoita se uudelleen tässä.
}
add-sign-hint = Allekirjoita arkisto, kun tiedostot on lisätty.

## Updating an archive from a folder.

update-title = Päivitä arkisto { $name } kansiosta
update-no-folder = Valitse kansio, josta se päivitetään.
update-nothing = Ei päivitettävää: arkisto vastaa kansiota.
update-new = Uusi
update-changed = Muuttunut
update-unchanged = Ennallaan
update-gone = Poistunut
update-description = Uudet tiedostot lisätään ja muuttuneet korvataan. Muuhun arkistoon ei kosketa.
update = Päivitä
update-folder = Kansio
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Sen tiedostot ovat arkistossa polussa { $path }/, kuten Lisää kansio tallentaa ne.
update-folder-placeholder = Levyllä oleva kansio
update-into-hint = Arkiston sisäinen kansio, johon se lisättiin; tyhjä tarkoittaa ylintä tasoa.
update-changes = Muutokset
update-remove = Poista tiedostot, joita ei enää ole
update-content = Vertaa sisältöä (hitaampi)
update-content-hint = Tiedosto, jonka tavut eroavat, on muuttunut.
update-time-hint = Tiedosto, jonka koko tai muokkausaika eroaa, on muuttunut.
update-protection-hint = Uudet tiedostot salataan kuten muutkin, ja samat avaustavat avaavat ne.
update-drops-signatures = { $count ->
    [one] Päivittäminen muuttaa sen sisältöä, joten sen allekirjoitus poistetaan. Allekirjoita se uudelleen tässä.
   *[other] Päivittäminen muuttaa sen sisältöä, joten sen { $count } allekirjoitusta poistetaan. Allekirjoita se uudelleen tässä.
}
update-sign-hint = Allekirjoita arkisto, kun se on päivitetty.
update-plan = Mitä muuttuisi
update-checking = Tarkistetaan arkistoa { $name }…
update-more = { $count ->
    [one] { $count } muutos lisää
   *[other] { $count } muutosta lisää
}

job-deleting-from = Kohteiden poistaminen arkistosta { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Kohteen { $what } nimeäminen uudelleen arkistossa { $name }

sign-again-deleting = Poistaminen poisti sen allekirjoitukset. Allekirjoitetaanko se uudelleen?
sign-again-renaming = Uudelleennimeäminen poisti sen allekirjoitukset. Allekirjoitetaanko se uudelleen?
delete-cant-undo = Tätä ei voi kumota.
rename-question = Muutetaanko kohteen { $from } nimeksi { $to }?
rename-new-name = Kohteen { $name } uusi nimi

## A file opened from an archive and changed in its app.

changed-title = Tiedostoa { $name } muutettiin
changed-question = Päivitetäänkö se arkistossa { $name }?

## A program opened from an archive.

run-title = Suoritetaanko ohjelma { $name } arkistosta { $archive }?
run-description = Arkistoista peräisin olevat ohjelmat voivat vahingoittaa tietokonettasi. Windows tarkistaa sen ensin, kuten ladatun tiedoston.
run = Suorita

folders-list = Avoimet kansiot
folders-heading = Kansioina avatut
folders-copy-of = Kopio arkistosta { $archive }
folders-open-name = Avaa { $name }
folders-open-in-explorer = Avaa { $path } Resurssienhallinnassa
folders-open = Avaa
folders-close-name = Sulje { $name }
folders-close-hint = Sulje: kansio poistuu
folders-closing-busy = Suljetaan…
folders-offer-title = Avaa { $name } kansiona
folders-offer-description = Windows voi näyttää arkistot kansioina Windows Projected File System -ominaisuudella, joka on valinnainen. Otetaanko se käyttöön? (Windows pyytää lupaa.)
folders-extract-instead = Pura sen sijaan
folders-turn-on = Ota käyttöön
folders-offer-note = ”Pura sen sijaan” purkaa arkiston kopion kansioon: kopio vie levytilaa, ja Sulje poistaa sen.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows on käynnistettävä ensin uudelleen
folders-no-projfs-restart = Sen Projected File System -ominaisuus on otettu käyttöön, ja se näyttää arkistot kansioina, kun Windows on käynnistetty uudelleen. BeeZip voi sen sijaan purkaa arkiston { $name } kopion kansioon.
folders-no-projfs-declined-title = Projected File System -ominaisuutta ei otettu käyttöön
folders-no-projfs-declined = Windows ei saanut lupaa ottaa sitä käyttöön. BeeZip voi sen sijaan purkaa arkiston { $name } kopion kansioon.
folders-no-projfs-unsupported-title = Tämä Windows ei voi näyttää arkistoja kansioina
folders-no-projfs-unsupported = Sen Projected File System -ominaisuus ei ole käytettävissä tässä. BeeZip voi sen sijaan purkaa arkiston { $name } kopion kansioon.
folders-no-projfs-failed-title = Projected File System -ominaisuutta ei voitu käyttää
folders-no-projfs-failed = BeeZip voi sen sijaan purkaa arkiston { $name } kopion kansioon.
folders-copy-note = Kopio vie levytilaa, ja Sulje poistaa sen.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = alkuperäinen arkisto
folders-move-title = Valitse, minne kansion { $name } tiedostot siirretään
folders-close-question = Suljetaanko kansio { $name }?
folders-keep = Säilytä
folders-put = Vie arkistoon
folders-move = Siirrä…
folders-your-files = Tiedostosi
folders-more = { $count ->
    [one] ja { $count } muu
   *[other] ja { $count } muuta
}
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] ”Säilytä” siirtää sen kansioon ”{ $folder }” kansion viereen. ”Siirrä…” siirtää sen valitsemaasi kansioon.
   *[other] ”Säilytä” siirtää ne kansioon ”{ $folder }” kansion viereen. ”Siirrä…” siirtää ne valitsemaasi kansioon.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] ”Vie arkistoon” lisää sen arkistoon ({ $archive }) ja poistaa arkistosta sen, mikä on poistettu kansiosta.
       *[other] ”Vie arkistoon” lisää ne arkistoon ({ $archive }) ja poistaa arkistosta sen, mikä on poistettu kansiosta.
    }
   *[no] { $count ->
        [one] ”Vie arkistoon” lisää sen arkistoon ({ $archive }).
       *[other] ”Vie arkistoon” lisää ne arkistoon ({ $archive }).
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Jätä tyhjäksi, jos et halua salasanaa.
password-hide = Piilota salasana
password-show = Näytä salasana
password-suggest = Ehdota salasanaa
password-suggest-hint = Kuusi satunnaista sanaa: noin 77 bittiä
password-cost = Arvaamisen vaikeus
password-cost-standard = Normaali: avaaminen kestää noin 0,3 s ja vaatii 1 Gt muistia
password-cost-strong = Vahva: avaaminen kestää noin 1 s ja vaatii 2 Gt muistia
filter-certificates = Varmenteet
filter-certificates-with-keys = Varmenteet avaimineen
recipients-pick-title = Salaa varmenteille
recipients-label = Henkilöt ja avaimet
recipients-hint = Salaa jonkun julkiselle avaimelle tai varmenteelle: hän avaa sen yksityisellä avaimellaan.
recipients-chips = Salattu vastaanottajille
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… tai age1pq1… tai yhteystiedon nimi
recipients-input = Julkinen avain tai yhteystieto
recipients-add-contact = Lisää yhteystieto
recipients-add-contact-option = Lisää yhteystieto…
recipients-add-certificate = Lisää varmenne
recipients-add-certificate-option = Lisää varmenne…
certificate-file = Varmennetiedosto…
protection-recovery-key = Luo palautusavain: 48 numeroa, jotka avaavat sen, kun mikään muu ei toimi; näytetään kerran
protection-this-pc = Salli tämän tietokoneen avata se avaimella, joka on sen TPM:ssä eikä koskaan poistu sieltä
protection-pin = Tämän tietokoneen PIN-koodi
protection-pin-placeholder = PIN-koodi (valinnainen)
protection-pin-hint = TPM suojaa PIN-koodia arvailulta. Ilman sitä kuka tahansa, joka on kirjautunut tähän tietokoneeseen sinun tililläsi, voi avata sen.
protection-security-key = Salli suojausavaimen avata se: Windows pyytää koskettamaan
protection-windows-hello = Salli Windows Hellon avata se: kasvosi, sormenjälki tai sen PIN-koodi, vain tällä tietokoneella
sign-with-pick-title = Allekirjoita varmennetiedostolla
sign-with = Allekirjoita avaimella
sign-with-hint = Allekirjoitus näyttää, kuka sen teki ja ettei siinä ole muuttunut mikään sen jälkeen.
sign-with-chips = Allekirjoittajat
sign-with-none = Ei allekirjoitusavaimia: luo sellainen asetuksissa
sign-with-dont = Älä allekirjoita
sign-with-add = Lisää allekirjoittaja…

job-reading-who-can-open = Arkiston { $name } avaustapojen lukeminen
job-removing-way = Avaustavan poistaminen arkistosta { $name }
job-adding-ways = Avaustapojen lisääminen arkistoon { $name }
job-new-key = Uuden avaimen luominen arkistolle { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Luo uusi avain
new-key-description = Jokainen tiedosto sinetöidään uudelleen uudella avaimella ja jokainen avaustapa luodaan uudelleen, joten kukaan vanhan avaimen säilyttänyt ei voi avata myöhempiä versioita.
new-key-recipients = Luodaanko näiden henkilöiden avaustavat uudelleen? Arkisto kertoo, keitä he ovat, mutta kuka tahansa sen avaimen haltija on voinut muuttaa sitä: tarkista jokainen avain tai varmenne.
new-key-recipients-list = Vastaanottajat
new-key-recipient-own = { $way }, avaimesi { $name }
new-key-recipient-contact = { $way }, yhteystietosi { $name }
new-key-certificate = Tässä tiedetään vain varmenteen kohde sellaisena kuin arkisto sen kertoo: tarkista asia varmenteen omistajalta ennen kuin luot tämän avaustavan uudelleen.
new-key-password-hint = { $count ->
    [one] Kirjoita sen salasana uudelleen tai uusi salasana: vanhaa ei voi lukea takaisin. Jätä tyhjäksi, jos haluat poistaa salasanan.
   *[other] Kirjoita sen salasana uudelleen tai uusi salasana: vanhaa ei voi lukea takaisin. Siinä on { $count } salasanaa; uudessa avaimessa on yksi. Jätä tyhjäksi, jos haluat poistaa salasanan.
}
new-key-recovery-key = Palautusavain korvataan uudella, joka näytetään kerran: vanha lakkaa toimimasta.
new-key-security-key = Jokainen suojausavain vaatii kosketuksen.
new-key-windows-hello = Windows Hello pyytää kasvojasi, sormenjälkeä tai sen PIN-koodia.
new-key-this-pc = ”Tämä tietokone” saattaa pyytää PIN-koodiaan.
new-key-keep-portable = Säilytä vähintään yksi avaustapa, joka toimii toisella laitteella.
who-remove-question = Poistetaanko avaustapa { $way } arkistosta { $name }?
who-remove-body = Se ei enää avaa arkistoa. Joku, joka avasi sen aiemmin, on voinut säilyttää sen avaimen: uusi avain sulkee hänet pois myöhemmistä versioista.
remove = Poista
who-title = Kuka voi avata arkiston { $name }
who-new-key-hint = Sinetöi kaikki uudella avaimella
who-new-key = Uusi avain…
who-add-to-archive = Lisää arkistoon
who-add-way = Lisää avaustapa…
who-reading = Luetaan…
who-ways = Avaustavat
who-your-key = (avaimesi { $name })
who-contact = (yhteystieto { $name })
who-this-pc-only = Vain tällä tietokoneella.
who-post-quantum = Kvanttiturvallinen.
who-classic = Perinteinen: kvanttitietokone voisi avata sen.
who-last-stays = Viimeinen avaustapa, joka toimii toisella laitteella, säilyy
who-resists-quantum = Kestää kvanttitietokoneiden hyökkäykset: jokainen avaustapa on kvanttiturvallinen.
who-doesnt-resist-quantum = Ei kestä kvanttitietokoneiden hyökkäyksiä: osa avaustavoista käyttää perinteisiä avaimia.
who-removing-note = Avaustavan poistaminen ei peru sitä: joku, joka avasi arkiston aiemmin, on voinut säilyttää sen avaimen. Uusi avain sulkee hänet pois myöhemmistä versioista.
who-add-password = Lisää salasana
who-add-password-hint = Jätä tyhjäksi, jos et halua lisätä salasanaa.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Käytä suojausavainta tai Windows Helloa
unlock-use-this-pc = Käytä tätä tietokonetta tai varmennettasi
unlock-use-certificate = Käytä varmennettasi
unlock-use-key = Käytä avaintasi
unlock-use-password = Käytä salasanaa
unlock-use-recovery-key = Käytä palautusavainta
unlock-note-security-key = Windows pyytää kosketusta, PIN-koodia tai kasvojasi.
unlock-note-pin = Windows saattaa pyytää PIN-koodia.
unlock-with-this-pc = Avaa lukitus tällä tietokoneella
unlock-pin-warning = Windows estää TPM:n käytön muutamaksi tunniksi useiden väärien PIN-koodien jälkeen. Jos et ole varma, avaa se toisella tavalla.
unlock = Avaa lukitus
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arkisto on salattu.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Avaaminen ei onnistunut: { $reason }
unlock-failed = Avaaminen ei onnistunut. Yritä uudelleen tai käytä toista avaustapaa.
unlock-recovery-key-hint = 48 numeroa, 8 kuuden numeron ryhmässä.
unlock-here = Tällä laitteella
unlock-elsewhere = Muut avaustavat
unlock-not-here = { $way }: ei tällä laitteella
unlock-this-job = BeeZip käyttää kirjoittamaasi vain tähän tehtävään eikä koskaan tallenna sitä.

job-signing = Arkiston { $name } allekirjoittaminen
job-removing-signatures = Allekirjoitusten poistaminen arkistosta { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip-palautusavain arkistolle { $name }
recovery-key-sheet-opens = Se avaa tiedoston { $path }, kun mikään muu avaustapa ei toimi.
recovery-key-sheet-keep-away = Kuka tahansa, jolla se on, voi avata arkiston: säilytä se turvallisessa paikassa erillään arkistosta.
recovery-key-sheet-keep = Kuka tahansa, jolla se on, voi avata arkiston: säilytä se turvallisessa paikassa.
recovery-key-copied = Kopioitu. Liitä se turvalliseen paikkaan ennen kuin kopioit mitään muuta.
recovery-key-no-clipboard = Leikepöytää ei voitu käyttää. Valitse avain ja kopioi se.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } palautusavain.txt
recovery-key-saved = Tallennettu: { $path }. Säilytä tiedosto muualla kuin arkiston vieressä.
recovery-key-saving = Palautusavaimen tallentaminen
recovery-key-printed = Lähetetty tulostimeen. Säilytä sivu turvallisessa paikassa.
recovery-key-title = Palautusavaimesi
recovery-key-description = Se avaa arkiston { $name }, kun mikään muu avaustapa ei toimi. BeeZip näyttää sen vain tämän kerran eikä säilytä sitä.
recovery-key-copy = Kopioi
recovery-key-save = Tallenna…
recovery-key-print = Tulosta…
recovery-key-keep-hint = Kuka tahansa, jolla se on, voi avata arkiston. Säilytä se erillään arkistosta: paperilla tai salasanojen hallintaohjelmassa.
recovery-key-noted = Olen kirjoittanut sen muistiin

## Signing a .bhive.

sign-title = Allekirjoita { $name }
sign-description = Allekirjoitus näyttää, kuka teki sen sisällön ja ettei mikään ole muuttunut sen jälkeen. Avaustapojen muuttaminen säilyttää allekirjoitukset; tiedostojen muuttaminen poistaa ne.
sign = Allekirjoita
sign-its-signatures = Sen allekirjoitukset
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Poista allekirjoittajan { $signer } allekirjoitus ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Avaimesi, jotka ovat jo allekirjoittaneet sen: { $names }.

job-adding-contact = Yhteystiedon { $name } lisääminen

## A .bhive's signatures.

signature-status-valid = Kelvollinen
signature-status-changed = Ei täsmää: arkistoa on muutettu allekirjoittamisen jälkeen
signature-status-unknown-algorithm = Ei voitu tarkistaa: algoritmi, jota BeeZip ei tunne
signature-status-not-checked = Ei voitu tarkistaa
contact-added = { $name } on nyt yhteystieto
contact-added-body = Hänen allekirjoituksissaan näkyy tästä lähtien hänen nimensä.
contact-adding = Yhteystiedon lisääminen
contact-name = Yhteystiedon nimi
contact-name-placeholder = Hänen nimensä
contact-add = Lisää yhteystietoihin
signature-check-certificate = Järjestelmä ei luota tähän varmenteeseen. Tarkista sen sormenjälki { $fingerprint } allekirjoittajalta puhelimitse tai kasvokkain ennen kuin lisäät hänet.
signature-check-fingerprint = Tarkista sormenjälki allekirjoittajalta puhelimitse tai kasvokkain ennen kuin lisäät hänet.
signatures-title = Arkiston { $name } allekirjoitukset
signature-signed-by = Allekirjoittaja
signature-certificate-for = Myönnetty kohteelle
signature-as-certificate-says = { $subject }, varmenteen mukaan
signature-status = Tila
signature-known = Tunnettu
signature-not-known = Ei: ei avaimesi, yhteystiedon avain eikä varmenne, johon järjestelmä luottaa
signature-fingerprint = Sormenjälki
signature-certificate-fingerprint = Varmenteen sormenjälki
signature-issued-by = Myöntäjä
signature-algorithm = Algoritmi
signature-algorithm-post-quantum = { $name }, kvanttiturvallinen
signature-signed-at = Allekirjoitusaika
signature-claimed = { $time }, allekirjoittajan ilmoittama: ei todistettu
signature-note = Huomautus
# { $note } comes from the engine, in English.
signature-cant-add = Sitä ei voi lisätä yhteystietoihisi: { $note }.
signature-untrusted = Järjestelmä ei luota tähän varmenteeseen. Tarkista sormenjälki allekirjoittajalta ennen kuin luotat siihen, mitä hän on allekirjoittanut.
signature = Allekirjoitus
signature-line-certificate-for = varmenne kohteelle { $subject }
signature-details = Tiedot…

job-adding-recovery-data = Palautustietojen lisääminen arkistoon { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Arkisto { $name } näyttää vioittuneelta. Sen palautustiedoilla se voidaan ehkä korjata.
damage-looks-because = Arkisto { $name } näyttää vioittuneelta: { $message }. Sen palautustiedoilla se voidaan ehkä korjata.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Se, mitä ei voida korjata, on menetetty: { $message }.
damage-reads-in-full = Kaikki kohteet ovat yhä luettavissa kokonaan.
damage-uncovered = Arkisto { $name } on vioittunut kohdasta, jota sen palautustiedot eivät kata.
damage-uncovered-because = Arkisto { $name } on vioittunut kohdasta, jota sen palautustiedot eivät kata: { $message }.
damage = Vauriot
repair-button = Korjaa…
damage-has-recovery-data = Siinä on palautustiedot, joilla se voidaan ehkä korjata.
recovery-remove-question = Poistetaanko palautustiedot arkistosta { $name }?
recovery-remove-body = BeeZip kirjoittaa arkiston uudelleen ilman niitä, kuten tiivistäminen tekee. Korjaa ei voi sen jälkeen korjata arkiston vaurioita.
recovery-none = Ei mitään
recovery-add-button = Lisää palautustiedot…
recovery-remove-hint = Kirjoita arkisto uudelleen ilman sen palautustietoja
recovery-remove-button = Poista…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Palautustiedoilla { $mends }; { $before } → { $after }.
recovery-added = Palautustiedot lisättiin arkistoon { $name }
recovery-add-title = Lisää palautustiedot arkistoon { $name }
recovery-add-description = Palautustietojen avulla Korjaa voi palauttaa arkiston vioittuneet osat tavu tavulta. Ne lisätään tiedoston loppuun, joten ne eivät tarvitse salasanaa, säilyttävät allekirjoitukset eivätkä lisää versiota.
recovery-adding = Lisätään…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Siinä on jo palautustiedot: { $line }. Lisäämäsi tiedot kattavat koko arkiston; nykyiset säilyvät, kunnes arkisto tiivistetään.
recovery-amount = Määrä
recovery-amount-hint = Osuus arkiston koosta. Suurempi määrä korjaa enemmän vaurioita ja kasvattaa tiedostoa saman verran.

## Repairing a damaged .bhive.

repair-no-file = Valitse kirjoitettava tiedosto.
repair-same-file = Valitse toinen tiedosto tai korjaa se paikallaan.
repair-lost = { $count ->
    [one] { $count } osassa oli enemmän vaurioita kuin palautustiedoilla voidaan korjata, ja se jätettiin ennalleen: tiedostoja, joiden tavuja siinä on, ei voi lukea.
   *[other] { $count } osassa oli enemmän vaurioita kuin palautustiedoilla voidaan korjata, ja ne jätettiin ennalleen: tiedostoja, joiden tavuja niissä on, ei voi lukea.
}
repair-cut-short = Sen muokkaus oli keskeytynyt: korjattu arkisto palautetaan versioon { $version }, viimeiseen valmiiseen ({ $before } → { $after }).
repair-nothing-mended = Arkistosta { $name } ei voitu korjata mitään.
repair-nothing-needed = Arkistossa { $name } ei ollut mitään korjattavaa.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Palautettiin { $rebuilt } tavu tavulta.
repair-mended-where-it-is = Arkisto { $name } on korjattu paikallaan.
repair-title = Korjaa { $name }
repair-showing = Näytetään korjattu arkisto
repair-open-it = Avaa se
repair-mended-archive-label = Korjattu arkisto:
repair-description = BeeZip tarkistaa arkiston sen palautustietoja vasten ja palauttaa vioittuneet kohdat tavu tavulta.
repair-repairing = Korjataan…
repair = Korjaa
repair-mended-archive = Korjattu arkisto
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Sen viereen nimellä { $name }
repair-to-file = Toiseen tiedostoon
repair-the-mended-archive = Korjattu arkisto
repair-in-place = Arkiston { $name } päälle, paikallaan
repair-failing-disk = Vikaantuvalla levyllä uusi tiedosto muualla on turvallisempi.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Peruutettu. Tiedostot, joiden kirjoittamisen se oli aloittanut, poistettiin.
job-cancelled = Peruutettu.
# A line in a job's copied log.
job-log-warning = Varoitus: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Arkistossa { $name } muuttuisi { $count } kohde
   *[other] Arkistossa { $name } muuttuisi { $count } kohdetta
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] lisättiin { $count } tiedosto
   *[other] lisättiin { $count } tiedostoa
}
edit-replaced = { $count ->
    [one] korvattiin { $count } kohde
   *[other] korvattiin { $count } kohdetta
}
edit-removed = { $count ->
    [one] poistettiin { $count } kohde
   *[other] poistettiin { $count } kohdetta
}
edit-renamed = { $count ->
    [one] nimettiin uudelleen { $count } kohde
   *[other] nimettiin uudelleen { $count } kohdetta
}
# The last part was added files.
edit-done-to = { $parts } arkistoon { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } arkistossa { $name }
# The last part was removed entries.
edit-done-from = { $parts } arkistosta { $name }
edit-nothing = Arkistossa { $name } ei muuttunut mitään
edit-unchanged = { $count ->
    [one] { $count } tiedosto ennallaan
   *[other] { $count } tiedostoa ennallaan
}
edit-in-place = tallennettu paikallaan
edit-copied = { $count ->
    [one] { $count } kohde kopioitu sellaisenaan
   *[other] { $count } kohdetta kopioitu sellaisenaan
}
edit-recompressed = { $count ->
    [one] { $count } kohde pakattu uudelleen
   *[other] { $count } kohdetta pakattu uudelleen
}
edit-skipped = { $count ->
    [one] { $count } tiedosto ohitettu
   *[other] { $count } tiedostoa ohitettu
}
edit-unencrypted = { $count ->
    [one] { $count } uusi tiedosto salaamatta
   *[other] { $count } uutta tiedostoa salaamatta
}
summary-volumes = { $count ->
    [one] { $count } osa
   *[other] { $count } osaa
}
summary-extract-would = { $count ->
    [one] Purettaisiin { $count } kohde kansioon { $dest }
   *[other] Purettaisiin { $count } kohdetta kansioon { $dest }
}
summary-skipped = { $count ->
    [one] { $count } ohitettu
   *[other] { $count } ohitettua
}
summary-renamed = { $count ->
    [one] { $count } nimetty uudelleen
   *[other] { $count } nimettyä uudelleen
}
summary-extracted = { $count ->
    [one] Purettiin { $count } tiedosto, { $size }, kansioon { $dest }
   *[other] Purettiin { $count } tiedostoa, { $size }, kansioon { $dest }
}
summary-create-would = { $count ->
    [one] Lisättäisiin { $count } kohde
   *[other] Lisättäisiin { $count } kohdetta
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Kirjoitettiin { $what }: { $count } tiedosto, { $before } pakattiin kokoon { $after } ({ $ratio })
   *[other] Kirjoitettiin { $what }: { $count } tiedostoa, { $before } pakattiin kokoon { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } kohde on kunnossa ({ $size } luettu)
   *[other] Kaikki { $count } kohdetta ovat kunnossa ({ $size } luettu)
}
summary-versions = { $count ->
    [one] { $count } versio
   *[other] { $count } versiota
}
summary-versions-cut-short = { $count ->
    [one] { $count } versio; viimeisin muokkaus keskeytyi
   *[other] { $count } versiota; viimeisin muokkaus keskeytyi
}
summary-compacted = { $count ->
    [one] Arkisto { $name } tiivistettiin, { $count } versio säilytettiin
   *[other] Arkisto { $name } tiivistettiin, { $count } versiota säilytettiin
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Palautustiedot lisättiin arkistoon { $name }: niillä { $mends }
summary-convert-would = { $count ->
    [one] Kirjoitettaisiin { $count } kohde
   *[other] Kirjoitettaisiin { $count } kohdetta
}
summary-converted = { $count ->
    [one] Kirjoitettiin { $what }: { $count } tiedosto, { $before } → { $after }
   *[other] Kirjoitettiin { $what }: { $count } tiedostoa, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } kohde, jota se ei voi sisältää, jätettiin pois
   *[other] { $text }; { $count } kohdetta, joita se ei voi sisältää, jätettiin pois
}
summary-opened = Avattiin { $path }
summary-wrote = Kirjoitettiin { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } avaustapa, kvanttiturvallinen
       *[other] { $count } avaustapaa, kaikki kvanttiturvallisia
    }
    [some] { $count ->
        [one] { $count } avaustapa, perinteinen
       *[other] { $count } avaustapaa, osa niistä perinteisiä
    }
   *[none] { $count ->
        [one] { $count } avaustapa
       *[other] { $count } avaustapaa
    }
}
summary-signatures = { $count ->
    [0] Allekirjoituksia ei nyt ole
    [one] Nyt { $count } allekirjoitus
   *[other] Nyt { $count } allekirjoitusta
}
summary-folders = { $count ->
    [one] { $count } kansio auki
   *[other] { $count } kansiota auki
}
summary-projfs-on = Windows Projected File System: käytössä
summary-projfs-off = Windows Projected File System: ei käytössä
summary-projfs-restart_needed = Windows Projected File System: käytössä, kun Windows on käynnistetty uudelleen
summary-projfs-unsupported = Windows Projected File System: ei käytettävissä tässä
summary-enabled-on = Windows Projected File System -ominaisuus otettiin käyttöön
summary-enabled-restart_needed = Windows Projected File System -ominaisuus otettiin käyttöön: se toimii, kun Windows on käynnistetty uudelleen
summary-enabled-declined = Windows Projected File System -ominaisuutta ei otettu käyttöön: Windows ei saanut lupaa
summary-key-made = Avain { $name } luotiin ({ $fingerprint })
summary-key-added = Avain { $name } lisättiin ({ $fingerprint })
summary-key-deleted = Avain { $name } poistettiin
summary-key-exported = Avain vietiin
summary-keys = { $count ->
    [one] { $count } avain
   *[other] { $count } avainta
}
summary-certificates = { $count ->
    [one] { $count } varmenne
   *[other] { $count } varmennetta
}
job-no-clipboard = Leikepöytää ei voitu käyttää
job-no-clipboard-body = Valitse tehtävän teksti ja kopioi se sen sijaan.
job-copy-hint = Kopioi tehtävän otsikko, tulos ja loki
job-copied = Kopioitu
job-progress-bytes = { $done }/{ $total }
job-progress-entries = { $count ->
    [one] { $done }/{ $count } kohde
   *[other] { $done }/{ $count } kohdetta
}
job-progress-entries-done = { $count ->
    [one] { $count } kohde
   *[other] { $count } kohdetta
}
job-not-done = Ei valmis
job-hide-log = Piilota loki
job-log = Loki ({ $count })
job-show-report = Näytä raportti
job-log-label = { $title }: loki
job-log-more = { $count ->
    [one] Vielä { $count } rivi: ”Kopioi” kopioi koko lokin.
   *[other] Vielä { $count } riviä: ”Kopioi” kopioi koko lokin.
}
jobs-none = Ei tehtäviä
jobs-finished = { $count ->
    [one] { $count } valmis tehtävä
   *[other] { $count } valmista tehtävää
}
jobs-running = { $count ->
    [one] { $count } tehtävä käynnissä
   *[other] { $count } tehtävää käynnissä
}
jobs = Tehtävät
jobs-resize = Muuta tehtäväluettelon kokoa
jobs-clear = Tyhjennä valmiit
jobs-hide = Piilota
jobs-show = Näytä
jobs-list = Tehtäväluettelo

## The report of an extraction that met unsafe entries.

report-title = Kohteet, joita ei purettu sellaisinaan
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Ohitetut ({ $count })
report-renamed = Uudelleennimetyt ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = tallennettiin nimellä
report-empty = Raportti on tyhjä.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Mitään ei kirjoitettu. Se, mitä ei voida korjata, on menetetty; purkaminen tuo silti esiin jokaisen tiedoston, johon vauriot eivät ulotu.
job-window-not-extracted = Ei purettu: sitä on muutettu allekirjoittamisen jälkeen.
job-window-changed-title = Arkistoa { $name } on muutettu allekirjoittamisen jälkeen
job-window-dont-extract = Älä pura
job-window-extract-anyway = Pura silti
job-window-changed-warning = Purkamasi sisältö ei välttämättä ole sitä, minkä allekirjoittaja teki.
job-window-already-there = Kohde { $name } on jo olemassa
job-window-skip = Ohita
job-window-keep-both = Säilytä molemmat
job-window-replace = Korvaa
job-window-add-to-it = Lisää siihen
job-window-add-to-it-hint = ”Lisää siihen” lisää tiedostot siihen ja kysyy niistä, jotka siinä jo ovat.
job-window-keep-both-hint = ”Säilytä molemmat” kirjoittaa kohteen { $name } sen viereen.
# How long a job has left: "2 min left".
job-time-left = { $time } jäljellä
job-window-open-folder = Avaa kansio
job-window-skipped = Ohitettu: arkisto jätettiin ennalleen.
job-window-done = Valmis
job-window-cancelled = Peruutettu
job-window-failed = { $title } epäonnistui
job-window-some-failed = Valmis, mutta { $failed }/{ $count } epäonnistui
# Which step runs: "2 of 3".
job-window-position = { $position }/{ $count }
job-window-results = Tulokset

## Password and overwrite prompts.

password-needed = Salasana tarvitaan
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: ”{ $name }” on salattu.
password-this-job = BeeZip käyttää sitä vain tähän tehtävään eikä koskaan tallenna sitä.
overwrite-Replace = Korvaa
overwrite-ReplaceAll = Korvaa kaikki
overwrite-Skip = Ohita
overwrite-SkipAll = Ohita kaikki
overwrite-Rename = Säilytä molemmat
overwrite-already-in = Kohde { $name } on jo arkistossa { $archive }
overwrite-exists = Tämänniminen tiedosto on jo olemassa
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = ”Korvaa” lisää uuden tiedoston sen tilalle; ”Säilytä molemmat” lisää sen uudella nimellä, esimerkiksi ”nimi (1).txt”.
overwrite-extracting-hint = ”Säilytä molemmat” purkaa sen uudella nimellä, esimerkiksi ”nimi (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = kaikki
bench-cell-all-threads = { $cell }, kaikki säikeet
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } säie
   *[other] { $cell }, { $count } säiettä
}
bench-mbps = { $speed } Mt/s
bench-seconds = { $seconds } s
bench-speed-across = Näytettävä nopeus
bench-compression-speed = Pakkausnopeus
bench-decompression-speed = Purkunopeus
bench-codecs = Koodekit
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 säie · ■ useita säikeitä · ◆ kaikki säikeet
bench-empty = Kukin solu näkyy tässä, kun se valmistuu.
bench-axis-compression = Pakkausnopeus, Mt/s (logaritminen asteikko)
bench-axis-decompression = Purkunopeus, Mt/s (logaritminen asteikko)
bench-axis-size = Koko pakkauksen jälkeen (pienempi on ylempänä)
bench-tip-size = { $percent } koosta ({ $size })
bench-tip-compressing = Pakkaus: { $speed }, { $memory } muistia
bench-tip-decompressing = Purku: { $speed }, { $memory } muistia
bench-results = Suorituskykytestin tulokset
bench-codec = Koodekki
bench-compressing = Pakkaus
bench-decompressing = Purku
bench-memory-compressing = Muisti pakattaessa
bench-memory-decompressing = Muisti purettaessa
bench-time = Aika
# { $error } comes from the engine, in English.
bench-cell-failed = Epäonnistui: { $error }
bench-grid-default = Yleiset koodekit ja tasot (noin 10 sekuntia)
bench-grid-full = Jokainen koodekki jokaisella tasolla (muutama minuutti)
bench-grid-threads = zstd ja xz 1, 4 ja kaikilla säikeillä (64 Mt, noin minuutti)
bench = Suorituskykytesti
bench-pick-title = Suorituskykytesti tiedostolla
bench-description = Kukin koodekki pakkaa ja purkaa näytteen muistissa. Mitään ei kirjoiteta.
bench-sample = Näyte
bench-sample-own = BeeZipin oma: 8 Mt tekstiä, JSONia, koodia, binääritaulukoita ja satunnaisia tavuja
bench-sample-file = Tiedosto, josta luetaan 16 viipaletta eri kohdista
bench-file = Tiedosto
bench-cells-label = Solut
bench-cancelled = { $cells ->
    [one] Peruutettu { $cells } solun jälkeen, { $secs } s.
   *[other] Peruutettu { $cells } solun jälkeen, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } solu, { $secs } s, loogisia suorittimia: { $cpus }.
   *[other] { $cells } solua, { $secs } s, loogisia suorittimia: { $cpus }.
}
bench-failed = Epäonnistuneita: { $count }.
bench-cell-of = Solu { $cell }/{ $count }: { $current }
bench-preparing = Valmistellaan näytettä…

## About BeeZip, and the update banner.

about-notices-failed = Ilmoituksia ei voitu ladata. THIRD_PARTY_NOTICES.md on BeeZip.exe-tiedoston vieressä.
about-loading = Ladataan…
about-checking = Tarkistetaan…
about-up-to-date = BeeZip { $version } on uusin versio.
about-available-download = BeeZip { $version } on saatavilla: välilehtien alla oleva ilmoituspalkki lataa sen.
about-available-install = BeeZip { $version } on saatavilla: välilehtien alla oleva ilmoituspalkki asentaa sen.
about-store = Microsoft Store pitää tämän BeeZip-kopion ajan tasalla.
about-check = Etsi päivityksiä
about-update-check = Päivitysten tarkistus
about-title = Tietoja BeeZipistä
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile }-koontiversio.
about-version-commit = BeeZip { $version }, { $platform }, { $profile }-koontiversio, commit { $commit }.
about-license = Käyttöoikeus: MIT tai Apache-2.0, valintasi mukaan.
about-formats = Muodot
about-read = Luku
about-encrypt = Salaus
about-codecs = Koodekit: { $codecs }. Jokaisen muodon voi jakaa osiin (”a.zip.001”…), ja osiin jaetun arkiston voi avata mistä tahansa sen osasta.
about-notices = Kolmansien osapuolten ilmoitukset
update-downloading-share = Ladataan… { $share }
update-downloading = Ladataan…
update-waiting = { $count ->
    [one] Odotetaan tehtävän valmistumista…
   *[other] Odotetaan { $count } tehtävän valmistumista…
}
update-installing = Asennetaan; BeeZip käynnistyy uudelleen…
update-available = BeeZip { $version } on saatavilla.
update-whats-new = Uutta
update-download = Lataa
update-when-jobs-finish = Päivitä tehtävien päätyttyä
update-and-restart = Päivitä ja käynnistä uudelleen

## Copy as CLI.

cli-no-clipboard = Leikepöytää ei voitu käyttää. Valitse yllä oleva rivi ja kopioi se.
cli-copy-hint = Kopioi beezip-komento, joka tekee saman
cli-copy = Kopioi komentorivinä
cli-password-left-out = Salasana jätetään pois; komento kysyy sitä.

## The preview pane.

preview-too-big = Tämä kuva on yli 16 Mt, liian suuri esikatseltavaksi. Pura se avataksesi sen.
preview-cancelled = Esikatselu peruutettiin.
preview-first-64k = Näytetään ensimmäiset 64 kt.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Osa tavuista ei ollut UTF-8:aa, ja ne näkyvät merkkinä �.
preview-load-more = Lataa lisää
preview-sha256-no-clipboard = Valitse SHA-256 ja kopioi se sen sijaan.
preview-copy-sha256 = Kopioi SHA-256
preview-copy-sha256-hint = Kopioi tiedoston SHA-256
preview-select = Valitse tiedosto esikatsellaksesi sitä.
preview-solid = Tämä arkisto on kiinteä: tiedoston esikatselu purkaa kaiken, mikä on tallennettu ennen sitä sen lohkossa, mikä voi kestää jonkin aikaa.
preview-files = Esikatsele tiedostoja

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Komennot
palette-placeholder = Kirjoita komento tai toiminto…
palette-no-match = Mikään komento ei vastaa hakua.
# The list of what matches what was typed, for screen readers.
palette-matches = Ehdotukset
form-no-arguments = Tällä komennolla ei ole argumentteja.
form-choose = Valitse…
form-default = Oletus
form-one-per-line = Yksi riviä kohden

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (oletusleveys kaksoisnapsauttamalla)
splitter-hint-height = { $label } (oletuskorkeus kaksoisnapsauttamalla)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Avaa arkistoja, kvanttiturvallinen (age1pq1…)
key-kind-classic = Avaa arkistoja, perinteinen (age1…), vanhemmille age-työkaluille
key-kind-signing = Allekirjoittaa arkistoja (bzsig1…)
key-kind-short-post-quantum = Avaa arkistoja, kvanttiturvallinen
key-kind-short-classic = Avaa arkistoja, perinteinen
key-kind-short-signing = Allekirjoittaa arkistoja
key-kind-short-certificate = Varmenne
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, myöntäjä { $issuer }
contact-certificate-self = { $who }, itse allekirjoitettu
contact-certificate-until = { $text }, voimassa { $day } asti
contact-certificate-expired = { $text }, vanhentunut { $day }
keys-sealed-windows = Windows säilyttää yksityiset avaimet sinetöityinä tilillesi, eivätkä ne koskaan poistu tältä tietokoneelta, ellet varmuuskopioi niitä.
keys-sealed-macos = Yksityiset avaimet säilytetään kirjautumisavainnipussasi, eivätkä ne koskaan poistu tältä Macilta, ellet varmuuskopioi niitä.
keys-sealed-other = Yksityiset avaimet säilytetään tiedostoissa, joita vain sinä voit lukea, kuten age ja ssh säilyttävät omansa.
keys-no-clipboard-body = Napsauta ikkunaa ja yritä uudelleen.
keys-backup-title = Varmuuskopioi { $name }
keys-backup-description = Kuka tahansa, jolla tämä on, voi avata sen, minkä avain avaa, tai allekirjoittaa sinun nimissäsi. Säilytä se offline-tilassa turvallisessa paikassa.
keys-private-copied = Yksityinen avain kopioitu
keys-certificate-copied = { $name }: varmenne kopioitu
keys-public-copied = { $name }: julkinen avain kopioitu
keys-show-private-question = Näytetäänkö avaimen { $name } yksityinen avain?
keys-show-private-body = { $signing ->
    [yes] Kuka tahansa, jolla se on, voi avata sen, minkä se avaa, tai allekirjoittaa sinun nimissäsi.
   *[no] Kuka tahansa, jolla se on, voi avata sen, minkä se avaa.
}
keys-show-it = Näytä se
keys-delete-own-signing = Et voi enää allekirjoittaa tällä avaimella.
keys-delete-own = Arkistoja, jotka vain tämä avain avaa, ei voi enää avata.
keys-delete-contact = Kun luot arkistoja, sitä ei enää tarjota.
keys-delete-question = Poistetaanko { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, lisätty { $date }
# { $reason } comes from the system, in English.
keys-refused = Tunnistaa hänen allekirjoituksensa; arkistoja ei voi salata sille: { $reason }
keys-copy-certificate = Kopioi varmenne ({ $name })
keys-copy-public = Kopioi julkinen avain ({ $name })
keys-copy-certificate-hint = Kopioi varmenne (PEM)
keys-copy-public-hint = Kopioi julkinen avain jaettavaksi
keys-backup-hint = Näytä yksityinen avain varmuuskopiota varten
keys-backup = Varmuuskopioi…
keys-delete-name = Poista { $name }
keys-ready = Avain { $name } on valmis
keys-ready-signing = Valitse se kohdassa ”Allekirjoita avaimella”.
keys-ready-share = Jaa sen julkinen avain, jotta muut voivat salata sinulle.
keys-make = Luo avain
keys-name-placeholder = Nimi, esimerkiksi Työ
keys-what-for = Käyttötarkoitus
keys-make-button = Luo
keys-add = Lisää avain tai varmenne
filter-keys-certificates = Avaimet ja varmenteet
keys-one-of-yours = { $name } on yksi avaimistasi
keys-add-hint = Julkisesta avaimesta (age1…, age1pq1…, bzsig1…) tai jonkun varmenteesta (.cer, .crt, .der, .pem) tulee yhteystieto; yksityisestä avaimesta tulee oma avaimesi.
keys-whose = Kenen se on
keys-paste-instead = Liitä sen sijaan
keys-key = Avain
keys-paste-placeholder = Liitä avain tai varmenne tähän
keys-from-file = Tiedostosta…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Voi salata sille ja allekirjoittaa sillä
certificate-can-encrypt = Voi salata sille
certificate-can-sign = Voi allekirjoittaa sillä
certificate-cant = Ei käytettävissä
certificate-key-software = sen yksityinen avain on täällä
certificate-key-smart-card = sen yksityinen avain on älykortilla
certificate-key-tpm = sen yksityinen avain on TPM:ssä
certificate-key-file = sen yksityinen avain on tiedostossa
certificate-no-key = ei yksityistä avainta täällä
certificate-untrusted = järjestelmä ei luota siihen
certificate-expired = vanhentunut
certificates-list-failed = Varmenteita ei voitu luetella: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Säilöissä Henkilökohtainen ja Muut henkilöt ei ole varmenteita, joilla voi salata tai allekirjoittaa.
certificates-none-macos = Avainnipussasi ei ole varmenteita, joilla voi salata tai allekirjoittaa.
certificates-none-other = Linuxissa varmenteet tulevat tiedostoista: valitse sellainen kohdassa Henkilöt ja avaimet.
certificates-title = Varmenteet
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Myöntäjä { $issuer }, { $algorithm }, voimassa { $date } asti
certificate-line-store = Myöntäjä { $issuer }, { $algorithm }, voimassa { $date } asti, säilössä { $store }
certificate-store-other-people = Muut henkilöt
certificate-store-personal = Henkilökohtainen
certificate-cant-encrypt = Ei voi salata: { $reason }
keys-yours = Omat avaimesi
# { $sealed } says where the private keys are kept.
keys-yours-description = Avaimet, joille arkistoja voi salata, ja avaimet, jotka allekirjoittavat niitä. { $sealed }
keys-list-failed = Avaimiasi ei voitu luetella: { $error }
keys-none = Ei vielä avaimia.
keys-contacts = Yhteystiedot
keys-contacts-description = Muiden ihmisten julkiset avaimet ja varmenteet nimen mukaan, jotta voit salata heille ja tunnistaa heidän allekirjoituksensa.
keys-no-contacts = Ei vielä yhteystietoja.
certificates-description = Järjestelmän varmenteet, joilla voi salata tai allekirjoittaa arkistoja.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = polku nousee ylöspäin (..)
skip-reason-outside-dest = johtaa kohdekansion ulkopuolelle
skip-reason-links-disabled = linkit eivät ole käytössä
skip-reason-link-outside = linkki osoittaa kohdekansion ulkopuolelle
skip-reason-link-target-missing = linkin kohdetta ei ole
skip-reason-invalid-path = virheellinen polku
skip-reason-unsupported = ei tuettu
skip-reason-unreadable = ei luettavissa
skip-reason-exists = on jo olemassa
skip-reason-not-newer = ei uudempi
skip-reason-blocked = estetty
skip-reason-link-failed = linkin luominen epäonnistui
