<!--
BeeZip's Microsoft Store listing in Finnish (fi), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Suomi

## ShortDescription

Avaa, pura ja luo arkistoja Resurssienhallinnan pikavalikosta tai nopeasta työpöytäsovelluksesta: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuaalilevyt ja kymmeniä muita sekä BeeZipin oma .bhive-muoto salauksella, allekirjoituksilla ja palautustiedoilla. 33 kielellä. Mukana tulevat `beezip`-komentorivi ja MCP-palvelin tekoälyavustajille.

## Description

BeeZip on arkistonhallintasovellus Windowsille, ja se toimii tietokoneissa, joissa on Intel-, AMD- tai ARM-suoritin. Napsauta tiedostoja hiiren kakkospainikkeella Resurssienhallinnassa, niin voit purkaa tai pakata ne, tai avaa arkistoja BeeZipin omassa ikkunassa, jossa voit katsoa niiden sisältöä, esikatsella, purkaa, muokata ja muuntaa niitä.

Resurssienhallinnan pikavalikko Windows 10:ssä ja 11:ssä

Avaa BeeZipissä, Avaa kansiona, Pura tähän, Pura kansioon ”a\”, Pura kansioon…, Testaa arkisto, Lisää arkistoon ”a.zip”, Lisää arkistoon ”a.bhive”, Lisää arkistoon ”a.7z”, Lisää arkistoon ”a.tar.zst” ja Pakkaa arkistoon… tiedostoille ja kansioille, yhdelle tai monelle, sekä Sulje arkistolle, jonka avasit kansiona. Pura tähän on älykäs: arkisto, jossa on useampi kuin yksi kohde, puretaan sen mukaan nimettyyn kansioon. Jokainen tehtävä saa pienen ikkunan, jossa näkyvät sen edistyminen, salasana silloin, kun sitä tarvitaan, ja valinta siitä, mitä jo olemassa oleville tiedostoille tehdään. Valitse asetuksissa, mitkä valikon kohteet näkyvät. Kun Resurssienhallinnan esikatseluruutu on auki, arkiston valitseminen näyttää sen sisällön.

Työpöytäsovellus suurille arkistoille

Välilehdet, yksi kutakin arkistoa kohden, kansiopuu, kohteet sekä tekstin, heksadesimaalien tai kuvien esikatselu. Miljoona kohdetta luetellaan ilman viivettä. Pura kaikki tai valitsemasi, vedä kohteita Resurssienhallintaan, avaa kohde sen sovelluksessa ja vie muutoksesi takaisin. Muokkaa zip-, 7z-, tar-, cpio- ja ar-arkistoja paikallaan ja päivitä arkisto levyllä olevasta kansiosta: uudet ja muuttuneet tiedostot viedään arkistoon. Testaa, Tiedot, Muunna ja Suorituskykytesti. Vaalea ja tumma teema. Avaa arkisto kansiona, jota mikä tahansa ohjelma voi käyttää, ja vie muutoksesi takaisin siihen, kun suljet sen.

BeeZipin oma muoto: .bhive

.bhive-arkisto voidaan salata nimiä myöten, ja sillä voi olla kuinka monta avaustapaa tahansa: salasana, 48-numeroinen palautusavain, jonkun julkinen avain, varmenne tai tämän tietokoneen TPM:ssä säilytetty avain. Sen voi allekirjoittaa, jotta näkyy, kuka sen teki. Siinä voi olla palautustiedot, jotka korjaavat vaurioita. Lisääminen kirjoittaa vain sen, mitä lisäät, ja jokainen muokkaus säilytetään versiona. Jokaisella tiedostolla on SHA-256, ja tiedosto, joka arkistossa jo on, tallennetaan vain kerran.

Muodot

Lukee ja kirjoittaa: .bhive, zip (AES-256-salauksella), 7z (AES-256-salauksella, joka piilottaa nimet), tar, cpio, ar, CAB, ISO 9660, squashfs ja DMG sekä tar pakattuna menetelmillä gzip, bzip2, xz, Zstandard, LZ4, Brotli ja muilla. Lukee lisäksi: RAR 1.5–7, Debian- ja RPM-paketit, LHA, UDF ja XAR, Windowsin WIM- ja ESD-levykuvat, MSI-asennusohjelmat ja niiden korjaustiedostot, muunnokset ja yhdistämismoduulit, NSIS-asennusohjelmat, CHM-ohjetiedostot, virtuaalilevyt (VHD, VHDX, VMDK, QCOW2, VDI) sekä niiden sisältämät levyt ja tiedostojärjestelmät (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Osiin jaetut ja itsepurkautuvat arkistot avautuvat mistä tahansa osasta. BeeZip lukee kaikki nämä itse eikä käynnistä muita ohjelmia.

Turvallinen oletuksena

Polut, jotka yrittävät karata purkukansiosta, hylätään, osittain kirjoitetut tiedostot poistetaan, kun tehtävä peruutetaan, lataamasi tiedostot säilyttävät Windowsin latausmerkinnän (Mark of the Web), kun ne puretaan, ja rajoitukset, joita voit muuttaa, pysäyttävät suhteettomasti laajenevat arkistot.

Omalla kielelläsi

Sovellus, Resurssienhallinnan valikko ja esikatseluruutu noudattavat Windowsin näyttökieltä tai asetuksissa valitsemaasi kieltä: englanti, bulgaria, kiina (yksinkertaistettu ja perinteinen), kroatia, tšekki, tanska, hollanti, viro, suomi, ranska, saksa, kreikka, unkari, italia, japani, korea, latvia, liettua, norja, puola, portugali (Brasilia ja Portugali), romania, venäjä, serbia, slovakki, sloveeni, espanja, ruotsi, thai, turkki ja ukraina. Komentorivi pysyy englanninkielisenä.

Komentoriville ja tekoälyavustajille

`beezip` toimii missä tahansa päätteessä: luettelointi, purkaminen, luominen, testaus ja muuntaminen, JSON-tulosteella skripteille. `beezip mcp` tarjoaa samat komennot tekoälyavustajille, kuten Claudelle, ja kirjoittaa vain sallimiisi kansioihin.

BeeZip on avointa lähdekoodia, ja se on lisensoitu MIT- tai Apache 2.0 -lisenssillä.

## Features

1. Pura ja pakkaa Resurssienhallinnan pikavalikosta Windows 10:ssä ja 11:ssä
2. Älykäs Pura tähän: oma kansio jokaiselle arkistolle, jossa on useampi kuin yksi kohde
3. Avaa zip-, 7z-, RAR-, tar-, ISO-, CAB-, MSI-, WIM-, ESD- ja DMG-tiedostot, virtuaalilevyt ja kymmeniä muita
4. Luo salattuja .bhive-, zip- ja 7z-arkistoja sekä tar-arkistoja gzip-, xz-, Zstandard- ja muulla pakkauksella
5. Työpöytäsovellus, jossa on välilehdet, kansiopuu, esikatselu ja miljoona kohdetta ilman viivettä
6. Muokkaa .bhive-, zip-, 7z- ja tar-arkistoja: lisää, poista ja nimeä kohteita uudelleen paikallaan
7. Vedä kohteita Resurssienhallintaan tai avaa kohde sen sovelluksessa ja vie muutokset takaisin
8. `beezip`-komentorivi missä tahansa päätteessä, JSON-tulosteella skripteille
9. MCP-palvelin tekoälyavustajille, rajattuna sallimiisi kansioihin
10. Turvallinen oletuksena: karkaavat polut hylätään, latausmerkintä säilyy, peruutetut tehtävät siivotaan
11. Vaalea ja tumma teema, komentopaletti ja Kopioi komentorivinä jokaisessa valintaikkunassa
12. Avoin lähdekoodi: ei mainoksia, ei tilejä eikä tietojen keräämistä
13. Salaa .bhive salasanalla, julkisilla avaimilla, varmenteilla tai tämän tietokoneen TPM:llä ja allekirjoita se
14. Palautustiedot, jotka korjaavat vioittuneen .bhive-arkiston, ja versio jokaisesta muokkauksesta
15. Näe arkiston sisältö Resurssienhallinnan esikatseluruudussa
16. Avaa arkisto kansiona, jota mikä tahansa ohjelma voi käyttää
17. 33 kielellä, Windowsin näyttökielen tai asetuksissa tekemäsi valinnan mukaan

## SearchTerms

- zip
- 7z
- rar
- arkisto
- pura
- pakkaa
- pakkausohjelma

## ReleaseNotes

BeeZip 1.0.1. Osiin jaettu .bhive-arkisto avautuu nyt, vaikka jokin osa puuttuisi tai olisi vajaa: BeeZip kertoo, mikä osa se on, ja purkaa kaikki tiedostot, joiden tietoja siinä ei ole. Jos .bhive-arkiston loppu puuttuu, ”Avaa se, mitä on jäljellä” näyttää tiedostot, jotka ovat vielä tallessa. Komennot-painikkeessa on nyt komentokehotteen kuvake Mac-näppäimen sijaan.

## AdditionalLicenseTerms

BeeZip on avointa lähdekoodia, ja sen käyttöoikeus on valintasi mukaan MIT-lisenssi tai Apache License 2.0. Lähdekoodi ja lisenssitekstit: https://github.com/JoshClose/BeeZip
