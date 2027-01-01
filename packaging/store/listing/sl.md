<!--
BeeZip's Microsoft Store listing in Slovenian (sl), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Slovenščina

## ShortDescription

Odpirajte, ekstrahirajte in ustvarjajte arhive iz priročnega menija Raziskovalca ali v hitri namizni aplikaciji: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, navidezni diski in več deset drugih ter lastna oblika aplikacije BeeZip, .bhive, s šifriranjem, podpisi in obnovitvenimi podatki. V 33 jezikih. Priložena sta ukazna vrstica `beezip` in strežnik MCP za pomočnike UI.

## Description

BeeZip je upravitelj arhivov za Windows na računalnikih s procesorjem Intel, AMD ali ARM. Z desno tipko miške kliknite datoteke v Raziskovalcu, da jih ekstrahirate ali stisnete, ali pa arhive odprite v lastnem oknu aplikacije BeeZip, kjer si lahko ogledate njihovo vsebino, jo predogledate, ekstrahirate, uredite in pretvorite.

Priročni meni Raziskovalca v sistemih Windows 10 in 11

Odpri z BeeZip, Odpri kot mapo, Ekstrahiraj sem, Ekstrahiraj v »a\«, Ekstrahiraj v …, Preizkusi arhiv, Dodaj v »a.zip«, Dodaj v »a.bhive«, Dodaj v »a.7z«, Dodaj v »a.tar.zst« in Stisni v … za datoteke in mape, eno ali več hkrati, ter Zapri za arhiv, ki ste ga odprli kot mapo. »Ekstrahiraj sem« je pameten: arhiv z več kot enim elementom ekstrahira v mapo, poimenovano po arhivu. Vsako opravilo dobi majhno okno, ki prikazuje napredek, po potrebi vpraša za geslo in ponudi izbiro, kaj storiti z datotekami, ki že obstajajo. V nastavitvah izberite, kateri elementi so prikazani. Ko je v Raziskovalcu odprto podokno za predogled, izbira arhiva prikaže njegovo vsebino.

Namizna aplikacija za velike arhive

Zavihki, po eden za vsak arhiv, z drevesom map, vnosi in predogledom besedila, šestnajstiških podatkov ali slik. Milijon vnosov se izpiše brez zatikanja. Ekstrahirajte vse ali samo izbrano, povlecite vnose v okno Raziskovalca, odprite vnos v njegovi aplikaciji in spremembe vstavite nazaj. Urejajte arhive zip, 7z, tar, cpio in ar na mestu ter posodobite arhiv iz mape na disku: vanj se dodajo nove in spremenjene datoteke. Preizkus, podatki o arhivu, pretvorba in preizkus zmogljivosti. Svetla in temna tema. Odprite arhiv kot mapo, ki jo lahko uporablja vsak program, in ob zapiranju spremembe vstavite nazaj vanj.

Lastna oblika aplikacije BeeZip: .bhive

Arhiv .bhive je lahko šifriran, skupaj z imeni, s poljubnim številom načinov odpiranja: z geslom, 48-mestnim obnovitvenim ključem, javnim ključem druge osebe, potrdilom ali ključem v čipu TPM tega računalnika. Lahko je podpisan, kar pokaže, kdo ga je ustvaril. Lahko vsebuje obnovitvene podatke, ki popravijo poškodbe. Dodajanje vanj zapiše samo to, kar dodate, vsako urejanje pa se ohrani kot različica. Vsaka datoteka ima SHA-256, datoteka, ki jo arhiv že vsebuje, pa se shrani samo enkrat.

Oblike

Bere in piše .bhive, zip (z AES-256), 7z (z AES-256, ki skrije imena), tar, cpio, ar, CAB, ISO 9660, squashfs in DMG ter tar, stisnjen z gzip, bzip2, xz, Zstandard, LZ4, Brotli in drugimi. Bere RAR od 1.5 do 7, pakete Debian, pakete RPM, LHA, UDF in XAR, slike WIM in ESD sistema Windows, namestitvene pakete MSI z njihovimi popravki, preoblikovanji in spojitvenimi moduli, namestitvene programe NSIS, datoteke pomoči CHM, navidezne diske (VHD, VHDX, VMDK, QCOW2, VDI) ter diske in datotečne sisteme v njih (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Razdeljeni in samorazširljivi arhivi se odprejo iz katerega koli dela. BeeZip vse to bere sam in ne zaganja nobenega drugega programa.

Privzeto previden

Poti, ki skušajo pobegniti iz mape, v katero ekstrahirate, so zavrnjene, delno zapisane datoteke se ob preklicu opravila odstranijo, prenesene datoteke ob ekstrahiranju ohranijo oznako prenosa iz spleta (Mark of the Web) sistema Windows, omejitve, ki jih lahko spremenite, pa ustavijo arhive, ki se nesorazmerno povečajo.

V vašem jeziku

Aplikacija, meni Raziskovalca in podokno za predogled sledijo jeziku prikaza sistema Windows ali jeziku, ki ga izberete v nastavitvah: angleščina, bolgarščina, kitajščina (poenostavljena in tradicionalna), hrvaščina, češčina, danščina, nizozemščina, estonščina, finščina, francoščina, nemščina, grščina, madžarščina, italijanščina, japonščina, korejščina, latvijščina, litovščina, norveščina, poljščina, portugalščina (Brazilija in Portugalska), romunščina, ruščina, srbščina, slovaščina, slovenščina, španščina, švedščina, tajščina, turščina in ukrajinščina. Ukazna vrstica ostane v angleščini.

Za ukazno vrstico in pomočnike UI

`beezip` deluje v katerem koli terminalu: izpis, ekstrahiranje, ustvarjanje, preizkušanje in pretvarjanje, z izhodom JSON za skripte. `beezip mcp` iste ukaze ponuja pomočnikom UI, kot je Claude, in piše samo v mape, ki jih dovolite.

BeeZip je odprtokoden, z licenco MIT ali Apache 2.0.

## Features

1. Ekstrahiranje in stiskanje iz priročnega menija Raziskovalca v sistemih Windows 10 in 11
2. Pametni »Ekstrahiraj sem«: ena mapa za vsak arhiv, kadar vsebuje več kot en element
3. Odpre zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, navidezne diske in več deset drugih
4. Ustvari .bhive, zip in 7z s šifriranjem ter tar z gzip, xz, Zstandard in drugimi
5. Namizna aplikacija z zavihki, drevesom map, predogledi in milijonom vnosov brez zatikanja
6. Urejanje arhivov .bhive, zip, 7z in tar: dodajanje, brisanje in preimenovanje vnosov na mestu
7. Vlečenje vnosov v okno Raziskovalca ali odpiranje vnosa v njegovi aplikaciji in vračanje sprememb
8. Ukazna vrstica `beezip` v katerem koli terminalu, z izhodom JSON za skripte
9. Strežnik MCP za pomočnike UI, omejen na mape, ki jih dovolite
10. Privzeto varno: poti, ki pobegnejo, so zavrnjene, oznaka prenosa iz spleta ostane, preklicana opravila so počiščena
11. Svetla in temna tema, paleta ukazov in »Kopiraj kot CLI« v vsakem pogovornem oknu
12. Odprtokodno, brez oglasov, brez računov in brez zbiranja podatkov
13. Šifriranje arhiva .bhive z geslom, javnimi ključi, potrdili ali čipom TPM tega računalnika ter podpisovanje
14. Obnovitveni podatki, ki popravijo poškodovan arhiv .bhive, in različica, ohranjena ob vsakem urejanju
15. Ogled vsebine arhiva v podoknu za predogled v Raziskovalcu
16. Odpiranje arhiva kot mape, ki jo lahko uporablja vsak program
17. V 33 jezikih, po jeziku prikaza sistema Windows ali po vaši izbiri v nastavitvah

## SearchTerms

- zip
- 7z
- rar
- arhiv
- razširi
- stisni
- razpakiraj

## ReleaseNotes

BeeZip 1.0.1. Razdeljen arhiv .bhive se zdaj odpre, tudi če kakšen zvezek manjka ali je nepopoln: BeeZip pokaže, kateri je, in ekstrahira vse datoteke, ki v njem nimajo podatkov. Če manjka konec arhiva .bhive, »Odpri, kar je ostalo« pokaže datoteke, ki so še na voljo. Gumb Ukazi ima zdaj ikono ukazne vrstice namesto tipke z računalnika Mac.

## AdditionalLicenseTerms

BeeZip je odprtokoden in licenciran z licenco MIT ali licenco Apache 2.0, po vaši izbiri. Izvorna koda in besedila licenc: https://github.com/JoshClose/BeeZip
