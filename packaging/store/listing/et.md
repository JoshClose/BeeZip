<!--
BeeZip's Microsoft Store listing in Estonian (et), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Eesti

## ShortDescription

Avage, ekstraktige ja looge arhiive Failihalduri kontekstimenüüst või kiirest töölauarakendusest: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuaalkettad ja kümned muud vormingud ning BeeZipi enda .bhive koos krüptimise, allkirjade ja taasteandmetega. 33 keeles. Kaasas on käsurida `beezip` ja MCP-server AI-assistentidele.

## Description

BeeZip on Windowsi arhiivihaldur Inteli-, AMD- või ARM-protsessoriga arvutitele. Paremklõpsake Failihalduris failidel, et neid ekstraktida või tihendada, või avage arhiivid BeeZipi enda aknas, et nende sisu vaadata, eelvaadet kuvada ning neid ekstraktida, redigeerida ja teisendada.

Failihalduri kontekstimenüü Windows 10-s ja 11-s

Ava rakendusega BeeZip, Ava kaustana, Ekstrakti siia, Ekstrakti kausta „a\“, Ekstrakti asukohta…, Testi arhiivi, Lisa arhiivi „a.zip“, Lisa arhiivi „a.bhive“, Lisa arhiivi „a.7z“, Lisa arhiivi „a.tar.zst“ ja Tihenda arhiiviks… failidel ja kaustadel, ühel või mitmel korraga, ning Sule arhiivil, mille avasite kaustana. „Ekstrakti siia“ on nutikas: arhiiv, milles on rohkem kui üks üksus, läheb selle järgi nimetatud kausta. Iga töö saab väikese akna, kus on näha selle edenemine, vajaduse korral parool ja valik, mida teha juba olemasolevate failidega. Sätetes saate valida, millised üksused kuvatakse. Kui Failihalduri eelvaatepaan on avatud, kuvatakse arhiivi valimisel selle sisu.

Töölauarakendus suurte arhiivide jaoks

Vahekaardid, üks iga arhiivi jaoks, kus on kaustapuu, kirjed ning teksti, kuueteistkümnendkoodi või piltide eelvaade. Miljon kirjet loetletakse viivituseta. Ekstraktige kõik või ainult valitud kirjed, lohistage kirjeid Failihaldurisse, avage kirje selle rakenduses ja pange muudatused arhiivi tagasi. Redigeerige zip-, 7z-, tar-, cpio- ja ar-arhiive kohapeal ning värskendage arhiivi kettal olevast kaustast: uued ja muudetud failid lähevad arhiivi. Testimine, teave, teisendamine ja jõudlustest. Hele ja tume kujundus. Avage arhiiv kaustana, mida saab kasutada iga programm, ja pange muudatused selle sulgemisel arhiivi tagasi.

BeeZipi enda vorming: .bhive

.bhive-arhiivi saab krüptida koos nimedega ja sellel võib olla ükskõik kui palju avamisviise: parool, 48-kohaline taastevõti, kellegi avalik võti, sertifikaat või selle arvuti TPM-is hoitav võti. Selle saab allkirjastada, et näidata, kes selle tegi. Sellel võivad olla taasteandmed, mis parandavad kahjustusi. Lisamisel kirjutatakse ainult see, mida lisate, ja iga muudatus säilib versioonina. Igal failil on SHA-256 ja faili, mis on arhiivis juba olemas, salvestatakse ainult üks kord.

Vormingud

Lugemine ja kirjutamine: .bhive, zip (AES-256-ga), 7z (AES-256-ga, mis peidab ka nimed), tar, cpio, ar, CAB, ISO 9660, squashfs ja DMG ning tar tihendusega gzip, bzip2, xz, Zstandard, LZ4, Brotli jt. Ainult lugemine: RAR 1.5 kuni 7, Debiani paketid, RPM-paketid, LHA, UDF ja XAR, Windowsi WIM- ja ESD-tõmmised, MSI-installipaketid koos nende paikade, teisenduste ja liitmismoodulitega, NSIS-i installiprogrammid, CHM-spikrifailid, virtuaalkettad (VHD, VHDX, VMDK, QCOW2, VDI) ning nendes olevad kettad ja failisüsteemid (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Tükeldatud ja iselahtipakkivad arhiivid avanevad mis tahes osast. BeeZip loeb neid kõiki ise ega käivita ühtegi muud programmi.

Vaikimisi ettevaatlik

Teed, mis üritavad sihtkaustast välja pääseda, lükatakse tagasi, töö tühistamisel eemaldatakse osaliselt kirjutatud failid, allalaaditud failidel säilib ekstraktimisel Windowsi allalaadimismärge (Mark of the Web) ja muudetavad piirangud peatavad arhiivid, mis paisuvad üle igasuguse mõistliku piiri.

Teie keeles

Rakendus, Failihalduri menüü ja eelvaatepaan järgivad Windowsi kuvakeelt või sätetes valitud keelt: inglise, bulgaaria, hiina (lihtsustatud ja traditsiooniline), horvaadi, tšehhi, taani, hollandi, eesti, soome, prantsuse, saksa, kreeka, ungari, itaalia, jaapani, korea, läti, leedu, norra, poola, portugali (Brasiilia ja Portugal), rumeenia, vene, serbia, slovaki, sloveeni, hispaania, rootsi, tai, türgi ja ukraina keel. Käsurida jääb ingliskeelseks.

Käsurea ja AI-assistentide jaoks

`beezip` töötab igas terminalis: loetlemine, ekstraktimine, loomine, testimine ja teisendamine, skriptide jaoks JSON-väljundiga. `beezip mcp` pakub samu käske AI-assistentidele, näiteks Claude'ile, ja kirjutab ainult teie lubatud kaustadesse.

BeeZip on avatud lähtekoodiga, MIT või Apache 2.0 litsentsi all.

## Features

1. Ekstraktimine ja tihendamine Failihalduri kontekstimenüüst, Windows 10-s ja 11-s
2. Nutikas „Ekstrakti siia“: iga arhiiv oma kausta, kui selles on rohkem kui üks üksus
3. Avab zip-, 7z-, RAR-, tar-, ISO-, CAB-, MSI-, WIM-, ESD- ja DMG-faile, virtuaalkettaid ja kümneid muid vorminguid
4. Loob krüptitud .bhive-, zip- ja 7z-arhiive ning tar-arhiive tihendusega gzip, xz, Zstandard jt
5. Töölauarakendus vahekaartide, kaustapuu ja eelvaadetega, mis loetleb miljon kirjet viivituseta
6. .bhive-, zip-, 7z- ja tar-arhiivide redigeerimine: kirjete lisamine, kustutamine ja ümbernimetamine kohapeal
7. Kirjete lohistamine Failihaldurisse või kirje avamine selle rakenduses ja muudatuste arhiivi tagasipanek
8. Käsurida `beezip` igas terminalis, skriptide jaoks JSON-väljundiga
9. MCP-server AI-assistentidele, piiratud teie lubatud kaustadega
10. Vaikimisi turvaline: väljapääsevad teed lükatakse tagasi, allalaadimismärge säilib, tühistatud tööde järelt koristatakse
11. Hele ja tume kujundus, käsupalett ja „Kopeeri CLI-käsuna“ igas dialoogis
12. Avatud lähtekoodiga, ilma reklaamide, kontode ja andmekogumiseta
13. .bhive-arhiivi krüptimine parooli, avalike võtmete, sertifikaatide või selle arvuti TPM-iga ning allkirjastamine
14. Taasteandmed, mis parandavad kahjustatud .bhive-arhiivi, ja iga muudatuse kohta säilitatav versioon
15. Arhiivi sisu vaatamine Failihalduri eelvaatepaanil
16. Arhiivi avamine kaustana, mida saab kasutada iga programm
17. 33 keeles, Windowsi kuvakeele või sätetes tehtud valiku järgi

## SearchTerms

- zip
- 7z
- rar
- arhiiv
- pakkimine
- lahtipakkimine
- tihendamine

## ReleaseNotes

BeeZip 1.0.1. Tükeldatud .bhive-arhiiv avaneb nüüd ka siis, kui mõni köide puudub või on poolik: BeeZip näitab, milline see on, ja ekstraktib kõik failid, mille andmeid selles pole. Kui .bhive-arhiivi lõpp puudub, näitab „Ava see, mis on alles“ faile, mis on veel olemas. Nupul Käsud on nüüd Maci klahvi asemel käsuviiba ikoon.

## AdditionalLicenseTerms

BeeZip on avatud lähtekoodiga ja teie valikul litsentsitud MIT-litsentsi või Apache License 2.0 alusel. Lähtekood ja litsentside tekstid: https://github.com/JoshClose/BeeZip
