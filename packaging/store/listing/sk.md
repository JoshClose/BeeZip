<!--
BeeZip's Microsoft Store listing in Slovak (sk), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Slovenčina

## ShortDescription

Otvárajte, extrahujte a vytvárajte archívy z kontextovej ponuky Prieskumníka alebo v rýchlej počítačovej aplikácii: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuálne disky a desiatky ďalších, aj vlastný formát BeeZip .bhive so šifrovaním, podpismi a údajmi na obnovenie. V 33 jazykoch. Súčasťou je príkazový riadok `beezip` a server MCP pre asistentov AI.

## Description

BeeZip je správca archívov pre Windows na počítačoch s procesorom Intel, AMD alebo ARM. Kliknutím pravým tlačidlom myši na súbory v Prieskumníkovi ich extrahujete alebo skomprimujete. Archívy môžete otvoriť aj vo vlastnom okne BeeZip, kde si pozriete ich obsah, zobrazíte ukážku a môžete ich extrahovať, upravovať a konvertovať.

Kontextová ponuka Prieskumníka vo Windows 10 a 11

Otvoriť pomocou BeeZip, Otvoriť ako priečinok, Extrahovať sem, Extrahovať do „a\“, Extrahovať do…, Otestovať archív, Pridať do „a.zip“, Pridať do „a.bhive“, Pridať do „a.7z“, Pridať do „a.tar.zst“ a Komprimovať do… pre súbory a priečinky, jeden aj viacero naraz, a Zavrieť pre archív, ktorý ste otvorili ako priečinok. Extrahovať sem je inteligentné: archív s viac ako jednou položkou sa extrahuje do priečinka pomenovaného podľa neho. Každá úloha dostane malé okno s priebehom, s výzvou na heslo, keď je potrebné, a s voľbou, čo urobiť so súbormi, ktoré už existujú. V Nastaveniach si vyberiete, ktoré položky sa zobrazia. Keď je otvorená tabla ukážky Prieskumníka, po výbere archívu sa zobrazí jeho obsah.

Počítačová aplikácia pre veľké archívy

Karty, jedna pre každý archív, so stromom priečinkov, položkami a ukážkou textu, šestnástkového zobrazenia alebo obrázkov. Milión položiek sa zobrazí bez čakania. Extrahujte všetko alebo len vybraté položky, presuňte položky myšou do Prieskumníka, otvorte položku v jej aplikácii a vložte zmeny späť. Upravujte archívy zip, 7z, tar, cpio a ar priamo a aktualizujte archív z priečinka na disku: pridajú sa doň nové a zmenené súbory. Testovanie, informácie, konverzia a test výkonu. Svetlý a tmavý motív. Otvorte archív ako priečinok, ktorý môže používať ľubovoľný program, a pri jeho zatvorení doň vložte svoje zmeny.

Vlastný formát BeeZip: .bhive

Súbor .bhive možno zašifrovať vrátane názvov a s ľubovoľným počtom spôsobov otvorenia: heslom, 48-ciferným kľúčom na obnovenie, niečím verejným kľúčom, certifikátom alebo kľúčom uloženým v čipe TPM tohto počítača. Možno ho podpísať, aby bolo vidieť, kto ho vytvoril. Môže obsahovať údaje na obnovenie, ktoré opravia poškodenie. Pri pridávaní sa zapíše iba to, čo pridáte, a každá úprava sa uchová ako verzia. Každý súbor má SHA-256 a súbor, ktorý už archív obsahuje, sa uloží iba raz.

Formáty

Číta a zapisuje .bhive, zip (s AES-256), 7z (s AES-256, ktoré skryje aj názvy), tar, cpio, ar, CAB, ISO 9660, squashfs a DMG a tar s gzip, bzip2, xz, Zstandard, LZ4, Brotli a ďalšími. Číta RAR 1.5 až 7, balíky Debian, RPM, LHA, UDF a XAR, obrazy WIM a ESD systému Windows, inštalátory MSI a ich opravy, transformácie a zlučovacie moduly, inštalátory NSIS, súbory Pomocníka CHM, virtuálne disky (VHD, VHDX, VMDK, QCOW2, VDI) a disky a systémy súborov v nich (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Rozdelené a samorozbaľovacie archívy sa otvoria z ktorejkoľvek časti. BeeZip číta všetky tieto formáty sám a nespúšťa žiadny iný program.

Bezpečné už v predvolenom nastavení

Cesty, ktoré sa pokúšajú uniknúť z priečinka, do ktorého extrahujete, sa odmietnu, čiastočne zapísané súbory sa po zrušení úlohy odstránia, stiahnuté súbory si pri extrahovaní ponechajú označenie stiahnutia z internetu (Mark of the Web) a limity, ktoré môžete zmeniť, zastavia archívy, ktoré sa neúmerne rozpínajú.

Vo vašom jazyku

Aplikácia, ponuka Prieskumníka a tabla ukážky sa riadia jazykom zobrazenia systému Windows alebo jazykom, ktorý vyberiete v Nastaveniach: angličtina, bulharčina, čeština, čínština (zjednodušená a tradičná), dánčina, estónčina, fínčina, francúzština, gréčtina, holandčina, chorvátčina, japončina, kórejčina, litovčina, lotyština, maďarčina, nemčina, nórčina, poľština, portugalčina (Brazília a Portugalsko), rumunčina, ruština, slovenčina, slovinčina, srbčina, španielčina, švédčina, taliančina, thajčina, turečtina a ukrajinčina. Príkazový riadok zostáva v angličtine.

Pre príkazový riadok a asistentov AI

`beezip` funguje v ľubovoľnom termináli: výpis, extrahovanie, vytváranie, testovanie a konverzia s výstupom JSON pre skripty. `beezip mcp` poskytuje rovnaké príkazy asistentom AI, ako je Claude, a zapisuje iba do priečinkov, ktoré povolíte.

BeeZip je softvér s otvoreným zdrojovým kódom pod licenciou MIT alebo Apache 2.0.

## Features

1. Extrahovanie a komprimovanie z kontextovej ponuky Prieskumníka vo Windows 10 a 11
2. Inteligentné Extrahovať sem: jeden priečinok na archív, ak obsahuje viac ako jednu položku
3. Otvára zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuálne disky a desiatky ďalších
4. Vytvára .bhive, zip a 7z so šifrovaním a tar s gzip, xz, Zstandard a ďalšími
5. Počítačová aplikácia s kartami, stromom priečinkov, ukážkami a miliónom položiek bez čakania
6. Úpravy archívov .bhive, zip, 7z a tar: pridávanie, odstraňovanie a premenovanie položiek priamo v archíve
7. Presúvanie položiek myšou do Prieskumníka alebo otvorenie položky v jej aplikácii a vloženie zmien späť
8. Príkazový riadok `beezip` v ľubovoľnom termináli s výstupom JSON pre skripty
9. Server MCP pre asistentov AI, obmedzený na priečinky, ktoré povolíte
10. Bezpečné už v predvolenom nastavení: odmietnuté cesty mimo cieľa, zachované označenie stiahnutia z internetu, upratané zrušené úlohy
11. Svetlý a tmavý motív, paleta príkazov a Kopírovať ako CLI v každom dialógovom okne
12. Otvorený zdrojový kód, bez reklám, bez kont a bez zhromažďovania údajov
13. Šifrovanie súboru .bhive heslom, verejnými kľúčmi, certifikátmi alebo čipom TPM tohto počítača a jeho podpisovanie
14. Údaje na obnovenie, ktoré opravia poškodený .bhive, a verzia uchovaná pri každej úprave
15. Obsah archívu priamo na table ukážky Prieskumníka
16. Otvorenie archívu ako priečinka, ktorý môže používať ľubovoľný program
17. V 33 jazykoch podľa jazyka zobrazenia systému Windows alebo vášho výberu v Nastaveniach

## SearchTerms

- zip
- 7z
- rar
- archív
- rozbaliť
- extrahovať
- komprimovať

## ReleaseNotes

BeeZip 1.0.1. Rozdelený archív .bhive sa teraz otvorí, aj keď niektorý zväzok chýba alebo je neúplný: BeeZip uvedie, ktorý to je, a extrahuje všetky súbory, ktoré v ňom nemajú žiadne údaje. Ak chýba koniec archívu .bhive, tlačidlo „Otvoriť, čo zostalo“ zobrazí súbory, ktoré v ňom ostali. Tlačidlo Príkazy má teraz ikonu príkazového riadka namiesto klávesu z Macu.

## AdditionalLicenseTerms

BeeZip je softvér s otvoreným zdrojovým kódom licencovaný podľa licencie MIT alebo Apache License 2.0, podľa vášho výberu. Zdrojový kód a texty licencií: https://github.com/JoshClose/BeeZip
