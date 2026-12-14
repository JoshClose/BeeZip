<!--
BeeZip's Microsoft Store listing in Hungarian (hu), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Magyar

## ShortDescription

Archívumok megnyitása, kibontása és létrehozása a Fájlkezelő helyi menüjéből vagy egy gyors asztali alkalmazásban: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuális lemezek és még több tucat formátum, valamint a BeeZip saját .bhive formátuma, titkosítással, aláírásokkal és helyreállítási adatokkal. 33 nyelven. Része a `beezip` parancssori eszköz és egy MCP-kiszolgáló MI-asszisztensekhez.

## Description

A BeeZip archívumkezelő Windowshoz, Intel-, AMD- vagy ARM-processzoros számítógépeken. A Fájlkezelőben a jobb gombbal a fájlokra kattintva kibonthatja vagy tömörítheti őket, vagy megnyithatja az archívumokat a BeeZip saját ablakában, hogy belenézzen, előnézetet lásson, kibontsa, szerkessze és konvertálja őket.

A Fájlkezelő helyi menüje, Windows 10 és 11 rendszeren

Megnyitás a BeeZippel, Megnyitás mappaként, Kibontás ide, Kibontás ide: „a\”, Kibontás…, Archívum tesztelése, Hozzáadás ehhez: „a.zip”, Hozzáadás ehhez: „a.bhive”, Hozzáadás ehhez: „a.7z”, Hozzáadás ehhez: „a.tar.zst” és Tömörítés…, fájlokon és mappákon, egyenként vagy többet egyszerre, valamint Bezárás egy mappaként megnyitott archívumon. A „Kibontás ide” okos: az egynél több elemet tartalmazó archívum a róla elnevezett mappába kerül. Minden feladat kap egy kis ablakot, amely mutatja az előrehaladást, bekéri a jelszót, ha szükség van rá, és megkérdezi, mi legyen a már meglévő fájlokkal. A beállításokban kiválaszthatja, mely elemek jelenjenek meg. Ha a Fájlkezelő betekintő ablaktáblája nyitva van, egy archívumot kijelölve láthatja, mi van benne.

Asztali alkalmazás nagy archívumokhoz

Lapok, archívumonként egy, mappafával, a bejegyzésekkel és szöveg, hexadecimális nézet vagy képek előnézetével. Egymillió bejegyzés is fennakadás nélkül listázható. Bontson ki mindent vagy csak a kijelölteket, húzza a bejegyzéseket a Fájlkezelőbe, nyisson meg egy bejegyzést a hozzá tartozó alkalmazásban, és tegye vissza a módosításait. Szerkessze a zip, 7z, tar, cpio és ar archívumokat helyben, és frissítsen egy archívumot egy lemezen lévő mappából: az új és a módosított fájlok bekerülnek. Tesztelés, Adatok, Konvertálás és Teljesítménymérés. Világos és sötét téma. Nyisson meg egy archívumot mappaként, amelyet bármely program használhat, és bezáráskor tegye vissza bele a módosításait.

A BeeZip saját formátuma: .bhive

A .bhive archívum a nevekkel együtt titkosítható, tetszőleges számú feloldási móddal: jelszóval, 48 jegyű helyreállítási kulccsal, valaki nyilvános kulcsával, tanúsítvánnyal vagy a gép TPM-jében tárolt kulccsal. Aláírható, hogy látsszon, ki készítette. Tartalmazhat helyreállítási adatokat, amelyek kijavítják a sérüléseket. Hozzáadáskor csak az íródik ki, amit hozzáad, és minden szerkesztés külön verzióként megmarad. Minden fájlnak van SHA-256 értéke, és az archívumban már meglévő fájlt csak egyszer tárolja.

Formátumok

Olvassa és írja a .bhive, zip (AES-256 titkosítással), 7z (a neveket is elrejtő AES-256 titkosítással), tar, cpio, ar, CAB, ISO 9660, squashfs és DMG formátumot, valamint a gzip, bzip2, xz, Zstandard, LZ4, Brotli és más eljárással tömörített tar archívumokat. Olvassa a RAR 1.5–7 archívumokat, a Debian-csomagokat, az RPM-eket, az LHA, UDF és XAR archívumokat, a Windows WIM- és ESD-lemezképeit, az MSI-telepítőket és azok javításait, átalakításait és egyesítési moduljait, az NSIS-telepítőket, a CHM-súgófájlokat, a virtuális lemezeket (VHD, VHDX, VMDK, QCOW2, VDI), valamint a bennük lévő lemezeket és fájlrendszereket (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). A darabolt és az önkicsomagoló archívumok bármelyik részükből megnyithatók. A BeeZip mindezeket maga olvassa, más programot nem futtat.

Alapból óvatos

A célmappából kitörni próbáló elérési utakat elutasítja, a félig kiírt fájlokat törli, ha egy feladatot megszakítanak, a letöltött fájlok kibontáskor megőrzik a Windows letöltési jelölését (Mark of the Web), a módosítható korlátok pedig megállítják a minden arányon felül táguló archívumokat.

Az Ön nyelvén

Az alkalmazás, a Fájlkezelő helyi menüje és a betekintő ablaktábla a Windows megjelenítési nyelvét követi, vagy azt, amelyet a beállításokban kiválaszt: angol, bolgár, kínai (egyszerűsített és hagyományos), horvát, cseh, dán, holland, észt, finn, francia, német, görög, magyar, olasz, japán, koreai, lett, litván, norvég, lengyel, portugál (brazíliai és portugáliai), román, orosz, szerb, szlovák, szlovén, spanyol, svéd, thai, török és ukrán. A parancssor angol marad.

Parancssorhoz és MI-asszisztensekhez

A `beezip` bármely terminálban működik: listázás, kibontás, létrehozás, tesztelés és konvertálás, JSON-kimenettel a szkriptekhez. A `beezip mcp` ugyanezeket a parancsokat kínálja az MI-asszisztenseknek, például a Claude-nak, és csak az Ön által engedélyezett mappákba ír.

A BeeZip nyílt forráskódú, az MIT vagy az Apache 2.0 licenc alatt.

## Features

1. Kibontás és tömörítés a Fájlkezelő helyi menüjéből, Windows 10 és 11 rendszeren
2. Okos „Kibontás ide”: archívumonként egy mappa, ha egynél több elemet tartalmaz
3. Megnyitja a zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG formátumot, a virtuális lemezeket és még több tucat formátumot
4. Titkosított .bhive, zip és 7z, valamint gzip, xz, Zstandard és más eljárással tömörített tar archívumokat hoz létre
5. Asztali alkalmazás lapokkal, mappafával és előnézetekkel, amely egymillió bejegyzést is fennakadás nélkül listáz
6. A .bhive, zip, 7z és tar archívumok szerkesztése: bejegyzések hozzáadása, törlése és átnevezése helyben
7. Húzza a bejegyzéseket a Fájlkezelőbe, vagy nyisson meg egyet a hozzá tartozó alkalmazásban, és tegye vissza a módosításait
8. A `beezip` parancssori eszköz bármely terminálban, JSON-kimenettel a szkriptekhez
9. MCP-kiszolgáló MI-asszisztensekhez, az Ön által engedélyezett mappákra korlátozva
10. Alapból biztonságos: a kitörő elérési utakat elutasítja, megőrzi a letöltési jelölést (Mark of the Web), takarít a megszakított feladatok után
11. Világos és sötét téma, parancspaletta és „Másolás parancsként” minden párbeszédpanelen
12. Nyílt forráskódú, hirdetések, fiókok és adatgyűjtés nélkül
13. A .bhive titkosítása jelszóval, nyilvános kulcsokkal, tanúsítványokkal vagy a gép TPM-jével, és aláírása
14. Helyreállítási adatok, amelyek kijavítják a sérült .bhive archívumot; minden szerkesztés külön verzióként megmarad
15. Nézze meg az archívum tartalmát a Fájlkezelő betekintő ablaktáblájában
16. Archívum megnyitása mappaként, amelyet bármely program használhat
17. 33 nyelven, a Windows megjelenítési nyelvét vagy a beállításokban választottat követve

## SearchTerms

- zip
- 7z
- rar
- archívum
- kibontás
- tömörítés
- kicsomagolás

## ReleaseNotes

A BeeZip 1.0.0 az első stabil kiadás. Mostantól 33 nyelven és ARM-processzoros számítógépeken is. Az archívumok mappaként is megnyithatók, amelyeket bármely program használhat, a Fájlkezelő betekintő ablaktáblája megmutatja, mi van egy archívumban, a .bhive pedig minden szerkesztést külön verzióként megőriz, és helyreállítási adatokat is tartalmazhat, amelyek kijavítják a sérüléseket.

## AdditionalLicenseTerms

A BeeZip nyílt forráskódú, az MIT License vagy az Apache License 2.0 alatt licencelve, az Ön választása szerint. Forráskód és licencszövegek: https://github.com/JoshClose/BeeZip
