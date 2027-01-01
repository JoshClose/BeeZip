<!--
BeeZip's Microsoft Store listing in Latin-script Serbian (sr-Latn), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Srpski (latinica)

## ShortDescription

Otvarajte, izdvajajte i pravite arhive iz priručnog menija Istraživača datoteka ili u brzoj aplikaciji za radnu površinu: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuelni diskovi i desetine drugih, kao i sopstveni format aplikacije BeeZip, .bhive, sa šifrovanjem, potpisima i podacima za oporavak. Na 33 jezika. Uz nju dolaze komandna linija `beezip` i MCP server za AI asistente.

## Description

BeeZip je upravljač arhivama za Windows na računarima sa procesorom Intel, AMD ili ARM. Kliknite desnim tasterom miša na datoteke u Istraživaču datoteka da biste ih izdvojili ili komprimovali, ili otvorite arhive u prozoru aplikacije BeeZip da biste videli šta sadrže, pregledali ih, izdvojili, uredili i konvertovali.

Priručni meni Istraživača datoteka, u sistemima Windows 10 i 11

Otvori pomoću aplikacije BeeZip, Otvori kao fasciklu, Izdvoj ovde, Izdvoj u „a\“, Izdvoj u…, Testiraj arhivu, Dodaj u „a.zip“, Dodaj u „a.bhive“, Dodaj u „a.7z“, Dodaj u „a.tar.zst“ i Komprimuj u…, za datoteke i fascikle, jednu ili više njih, kao i Zatvori za arhivu koju ste otvorili kao fasciklu. Komanda Izdvoj ovde je pametna: arhiva koja sadrži više od jedne stavke ide u fasciklu nazvanu po njoj. Svaki zadatak dobija mali prozor sa napretkom, lozinkom kada je potrebna i izborom šta da se uradi sa datotekama koje već postoje. U Postavkama birate koje se stavke prikazuju. Kada je okno za pregled Istraživača datoteka otvoreno, izbor arhive prikazuje šta se u njoj nalazi.

Aplikacija za radnu površinu za velike arhive

Kartice, po jedna za svaku arhivu, sa stablom fascikli, stavkama i pregledom teksta, heksadecimalnog sadržaja ili slika. Milion stavki se prikazuje bez zastoja. Izdvojite sve ili ono što izaberete, prevucite stavke u Istraživač datoteka, otvorite stavku u njenoj aplikaciji i vratite izmene u arhivu. Uređujte zip, 7z, tar, cpio i ar arhive na istom mestu i ažurirajte arhivu iz fascikle na disku: u nju se dodaju nove i izmenjene datoteke. Testiranje, Informacije, Konvertovanje i Merenje performansi. Svetla i tamna tema. Otvorite arhivu kao fasciklu koju može da koristi bilo koji program i vratite izmene u nju kada je zatvorite.

Sopstveni format aplikacije BeeZip: .bhive

.bhive arhiva može da se šifruje, zajedno sa imenima, uz bilo koji broj načina otvaranja: lozinku, ključ za oporavak od 48 cifara, nečiji javni ključ, certifikat ili ključ koji se čuva u TPM-u ovog računara. Može da se potpiše, da bi se videlo ko ju je napravio. Može da sadrži podatke za oporavak koji popravljaju oštećenja. Dodavanje u nju zapisuje samo ono što dodate, a svaka izmena se čuva kao verzija. Svaka datoteka ima SHA-256, a datoteka koju arhiva već sadrži čuva se samo jednom.

Formati

Čita i zapisuje .bhive, zip (sa AES-256), 7z (sa AES-256 koji skriva i imena), tar, cpio, ar, CAB, ISO 9660, squashfs i DMG, kao i tar sa gzip, bzip2, xz, Zstandard, LZ4, Brotli i drugim kompresijama. Čita RAR od verzije 1.5 do 7, Debian pakete, RPM pakete, LHA, UDF i XAR, Windows WIM i ESD slike, MSI instalacione pakete i njihove zakrpe, transformacije i module za spajanje, NSIS instalacione programe, CHM datoteke pomoći, virtuelne diskove (VHD, VHDX, VMDK, QCOW2, VDI) i diskove i sisteme datoteka u njima (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Podeljene i samoraspakujuće arhive otvaraju se iz bilo kog dela. BeeZip sam čita sve ove formate i ne pokreće nijedan drugi program.

Podrazumevano oprezan

Putanje koje pokušavaju da izađu iz fascikle u koju izdvajate se odbijaju, delimično zapisane datoteke se uklanjaju kada se zadatak otkaže, preuzete datoteke pri izdvajanju zadržavaju Windows oznaku preuzimanja sa interneta (Mark of the Web), a ograničenja koja možete da promenite zaustavljaju arhive koje se nesrazmerno šire.

Na vašem jeziku

Aplikacija, meni Istraživača datoteka i okno za pregled prate jezik prikaza sistema Windows ili jezik koji izaberete u Postavkama: engleski, bugarski, kineski (pojednostavljeni i tradicionalni), hrvatski, češki, danski, holandski, estonski, finski, francuski, nemački, grčki, mađarski, italijanski, japanski, korejski, letonski, litvanski, norveški, poljski, portugalski (Brazil i Portugalija), rumunski, ruski, srpski, slovački, slovenački, španski, švedski, tajlandski, turski i ukrajinski. Komandna linija ostaje na engleskom.

Za komandnu liniju i AI asistente

`beezip` radi u bilo kom terminalu: prikazuje sadržaj, izdvaja, pravi, testira i konvertuje, uz JSON izlaz za skripte. `beezip mcp` pruža iste komande AI asistentima kao što je Claude i zapisuje samo u fascikle koje dozvolite.

BeeZip je otvorenog koda, pod licencom MIT ili Apache 2.0.

## Features

1. Izdvajanje i komprimovanje iz priručnog menija Istraživača datoteka, u sistemima Windows 10 i 11
2. Pametna komanda Izdvoj ovde: po jedna fascikla za svaku arhivu koja sadrži više od jedne stavke
3. Otvara zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuelne diskove i desetine drugih formata
4. Pravi .bhive, zip i 7z sa šifrovanjem, kao i tar sa gzip, xz, Zstandard i drugim kompresijama
5. Aplikacija za radnu površinu sa karticama, stablom fascikli, pregledima i milion stavki bez zastoja
6. Uređivanje .bhive, zip, 7z i tar arhiva: dodavanje, brisanje i preimenovanje stavki na istom mestu
7. Prevlačenje stavki u Istraživač datoteka ili otvaranje stavke u njenoj aplikaciji i vraćanje izmena u arhivu
8. Komandna linija `beezip` u bilo kom terminalu, sa JSON izlazom za skripte
9. MCP server za AI asistente, ograničen na fascikle koje dozvolite
10. Podrazumevano bezbedno: putanje koje beže iz fascikle se odbijaju, oznaka preuzimanja se zadržava, otkazani zadaci se počiste
11. Svetla i tamna tema, paleta komandi i opcija Kopiraj kao CLI u svakom dijalogu
12. Otvoren kod, bez reklama, bez naloga i bez prikupljanja podataka
13. Šifrovanje .bhive arhive lozinkom, javnim ključevima, certifikatima ili TPM-om ovog računara, i njeno potpisivanje
14. Podaci za oporavak koji popravljaju oštećenu .bhive arhivu i verzija sačuvana za svaku izmenu
15. Pregled sadržaja arhive u oknu za pregled Istraživača datoteka
16. Otvaranje arhive kao fascikle koju može da koristi bilo koji program
17. Na 33 jezika, prema jeziku prikaza sistema Windows ili vašem izboru u Postavkama

## SearchTerms

- zip
- 7z
- rar
- arhiva
- arhiver
- raspakivanje
- kompresija

## ReleaseNotes

BeeZip 1.0.1. Podeljena .bhive arhiva se sada otvara i kada neki volumen nedostaje ili je nepotpun: BeeZip navodi koji je to i izdvaja sve datoteke koje u njemu nemaju podatke. Ako nedostaje kraj .bhive arhive, „Otvori ono što je ostalo“ prikazuje datoteke koje su još tu. Dugme Komande sada ima ikonu komandne linije umesto tastera sa Mac računara.

## AdditionalLicenseTerms

BeeZip je otvorenog koda, licenciran pod licencom MIT ili licencom Apache 2.0, po vašem izboru. Izvorni kod i tekstovi licenci: https://github.com/JoshClose/BeeZip
