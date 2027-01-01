<!--
BeeZip's Microsoft Store listing in Czech (cs), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Čeština

## ShortDescription

Otevírejte, extrahujte a vytvářejte archivy z místní nabídky Průzkumníka souborů nebo v rychlé desktopové aplikaci: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuální disky a desítky dalších a také vlastní formát BeeZip .bhive se šifrováním, podpisy a daty pro obnovení. Ve 33 jazycích. Součástí je příkazový řádek `beezip` a server MCP pro asistenty AI.

## Description

BeeZip je správce archivů pro Windows na počítačích s procesorem Intel, AMD nebo ARM. Klikněte pravým tlačítkem na soubory v Průzkumníku souborů a extrahujte je nebo je zkomprimujte, nebo otevřete archivy ve vlastním okně aplikace BeeZip, kde je můžete procházet, zobrazit jejich náhled, extrahovat, upravovat a převádět.

Místní nabídka Průzkumníka souborů ve Windows 10 a 11

Otevřít v aplikaci BeeZip, Otevřít jako složku, Extrahovat sem, Extrahovat do „a\“, Extrahovat do…, Otestovat archiv, Přidat do „a.zip“, Přidat do „a.bhive“, Přidat do „a.7z“, Přidat do „a.tar.zst“ a Komprimovat do… pro soubory i složky, jednotlivě i hromadně, a Zavřít u archivu, který jste otevřeli jako složku. „Extrahovat sem“ myslí za vás: archiv s více než jednou položkou se extrahuje do složky pojmenované podle něj. Každá úloha dostane malé okno s průběhem, s dotazem na heslo, když je potřeba, a s volbou, co dělat se soubory, které už existují. V Nastavení zvolíte, které položky se zobrazí. Když je v Průzkumníku souborů otevřené podokno náhledu, po výběru archivu se zobrazí jeho obsah.

Desktopová aplikace pro velké archivy

Karty, jedna pro každý archiv, se stromem složek, položkami a náhledem textu, šestnáctkového zobrazení nebo obrázků. Milion položek se vypíše bez čekání. Extrahujte vše nebo jen vybrané položky, přetáhněte položky do Průzkumníka souborů, otevřete položku v její aplikaci a vložte změny zpět. Upravujte archivy zip, 7z, tar, cpio a ar přímo na místě a aktualizujte archiv ze složky na disku: nové a změněné soubory se do něj přidají. Testování, informace, převod a test výkonu. Světlý a tmavý motiv. Otevřete archiv jako složku, kterou může použít jakýkoli program, a při jejím zavření do něj vložte své změny.

Vlastní formát BeeZip: .bhive

Archiv .bhive může být zašifrovaný včetně názvů a mít libovolný počet způsobů otevření: heslo, 48místný obnovovací klíč, veřejný klíč jiné osoby, certifikát nebo klíč uložený v čipu TPM tohoto počítače. Může být podepsaný, aby bylo vidět, kdo ho vytvořil. Může obsahovat data pro obnovení, která opraví poškození. Přidání do něj zapíše jen to, co přidáváte, a každá úprava se uchová jako verze. Každý soubor má SHA-256 a soubor, který už archiv obsahuje, se uloží jen jednou.

Formáty

Čte i zapisuje .bhive, zip (s AES-256), 7z (s AES-256, které skryje i názvy), tar, cpio, ar, CAB, ISO 9660, squashfs a DMG a také tar s kompresí gzip, bzip2, xz, Zstandard, LZ4, Brotli a dalšími. Čte RAR 1.5 až 7, balíčky Debian, RPM, LHA, UDF a XAR, bitové kopie Windows WIM a ESD, instalační balíčky MSI a jejich opravy, transformace a slučovací moduly, instalační programy NSIS, soubory nápovědy CHM, virtuální disky (VHD, VHDX, VMDK, QCOW2, VDI) a disky a systémy souborů v nich (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Rozdělené a samorozbalovací archivy se otevřou z kterékoli části. BeeZip čte všechny tyto formáty sám a nespouští žádný jiný program.

Bezpečné ve výchozím nastavení

Cesty, které se snaží uniknout ze složky, do které extrahujete, se odmítnou, částečně zapsané soubory se při zrušení úlohy odeberou, stažené soubory si při extrahování ponechají označení stažení z internetu (Mark of the Web) a limity, které můžete změnit, zastaví archivy, které by se rozbalily do nepřiměřené velikosti.

Ve vašem jazyce

Aplikace, nabídka Průzkumníka souborů a podokno náhledu se řídí jazykem zobrazení Windows nebo jazykem, který zvolíte v Nastavení: angličtina, bulharština, čínština (zjednodušená a tradiční), chorvatština, čeština, dánština, nizozemština, estonština, finština, francouzština, němčina, řečtina, maďarština, italština, japonština, korejština, lotyština, litevština, norština, polština, portugalština (Brazílie a Portugalsko), rumunština, ruština, srbština, slovenština, slovinština, španělština, švédština, thajština, turečtina a ukrajinština. Příkazový řádek zůstává v angličtině.

Pro příkazový řádek a asistenty AI

`beezip` funguje v libovolném terminálu: výpis, extrahování, vytváření, testování a převod, s výstupem JSON pro skripty. `beezip mcp` poskytuje stejné příkazy asistentům AI, jako je Claude, a zapisuje jen do složek, které povolíte.

BeeZip je open source, pod licencí MIT nebo Apache 2.0.

## Features

1. Extrahování a komprese z místní nabídky Průzkumníka souborů ve Windows 10 a 11
2. Chytré „Extrahovat sem“: archiv s více než jednou položkou dostane vlastní složku
3. Otevírá zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuální disky a desítky dalších
4. Vytváří .bhive, zip a 7z se šifrováním a tar s kompresí gzip, xz, Zstandard a dalšími
5. Desktopová aplikace s kartami, stromem složek, náhledy a milionem položek bez čekání
6. Úpravy archivů .bhive, zip, 7z a tar: přidávání, odstraňování a přejmenování položek přímo na místě
7. Přetažení položek do Průzkumníka souborů nebo otevření položky v její aplikaci a vložení změn zpět
8. Příkazový řádek `beezip` v libovolném terminálu s výstupem JSON pro skripty
9. Server MCP pro asistenty AI, omezený na složky, které povolíte
10. Bezpečné ve výchozím nastavení: únikové cesty se odmítnou, označení stažení z internetu se zachová, zrušené úlohy se uklidí
11. Světlý a tmavý motiv, paleta příkazů a Kopírovat jako CLI v každém dialogu
12. Open source, bez reklam, bez účtů a bez shromažďování dat
13. Šifrování archivu .bhive heslem, veřejnými klíči, certifikáty nebo čipem TPM tohoto počítače a jeho podepsání
14. Data pro obnovení, která opraví poškozený archiv .bhive, a verze uchovaná pro každou úpravu
15. Obsah archivu přímo v podokně náhledu Průzkumníka souborů
16. Otevření archivu jako složky, kterou může použít jakýkoli program
17. Ve 33 jazycích, podle jazyka zobrazení Windows nebo vaší volby v Nastavení

## SearchTerms

- zip
- 7z
- rar
- archiv
- rozbalit
- extrahovat
- komprimovat

## ReleaseNotes

BeeZip 1.0.1. Rozdělený archiv .bhive se nyní otevře, i když některý svazek chybí nebo je neúplný: BeeZip uvede, který to je, a extrahuje všechny soubory, které v něm nemají žádná data. Pokud chybí konec archivu .bhive, tlačítko „Otevřít, co zbylo“ zobrazí soubory, které v něm zůstaly. Tlačítko Příkazy má nyní ikonu příkazového řádku místo klávesy z Macu.

## AdditionalLicenseTerms

BeeZip je open source a podle vaší volby je licencovaný pod licencí MIT nebo Apache License 2.0. Zdrojový kód a texty licencí: https://github.com/JoshClose/BeeZip
