<!--
BeeZip's Microsoft Store listing in Croatian (hr), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Hrvatski

## ShortDescription

Otvarajte, izdvajajte i stvarajte arhive iz kontekstnog izbornika Eksplorera za datoteke ili u brzoj aplikaciji za stolna računala: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtualni diskovi i deseci drugih formata te vlastiti format aplikacije BeeZip, .bhive, sa šifriranjem, potpisima i podacima za oporavak. Na 33 jezika. Uz nju dolaze naredbeni redak `beezip` i MCP poslužitelj za AI pomoćnike.

## Description

BeeZip je upravitelj arhiva za Windows na računalima s procesorom Intel, AMD ili ARM. Desnom tipkom miša kliknite datoteke u Eksploreru za datoteke da biste ih izdvojili ili komprimirali ili otvorite arhive u vlastitom prozoru aplikacije BeeZip da biste vidjeli što sadrže te ih pretpregledali, izdvojili, uredili i pretvorili.

Kontekstni izbornik Eksplorera za datoteke, u sustavima Windows 10 i 11

Otvori pomoću aplikacije BeeZip, Otvori kao mapu, Izdvoji ovdje, Izdvoji u „a\“, Izdvoji u…, Testiraj arhivu, Dodaj u „a.zip“, Dodaj u „a.bhive“, Dodaj u „a.7z“, Dodaj u „a.tar.zst“ i Komprimiraj u…, za datoteke i mape, jednu ili više njih, te Zatvori za arhivu koju ste otvorili kao mapu. „Izdvoji ovdje“ je pametno: arhiva s više od jedne stavke ide u mapu nazvanu po njoj. Svaki zadatak dobiva mali prozor s napretkom, lozinkom kada je potrebna i izborom što učiniti s datotekama koje već postoje. U Postavkama odaberite koje se stavke prikazuju. Kada je otvoreno okno za pretpregled Eksplorera za datoteke, odabir arhive prikazuje što ona sadrži.

Aplikacija za stolna računala za velike arhive

Kartice, jedna po arhivi, sa stablom mapa, stavkama i pretpregledom teksta, heksadecimalnog sadržaja ili slika. Milijun stavki prikazuje se bez zastoja. Izdvojite sve ili ono što odaberete, povucite stavke u Eksplorer za datoteke, otvorite stavku u njezinoj aplikaciji i vratite promjene u arhivu. Uređujte zip, 7z, tar, cpio i ar arhive na mjestu i ažurirajte arhivu iz mape na disku: u nju se dodaju nove i promijenjene datoteke. Testiranje, informacije, pretvorba i mjerenje brzine. Svijetla i tamna tema. Otvorite arhivu kao mapu koju može koristiti bilo koji program i vratite promjene u nju kada je zatvorite.

Vlastiti format aplikacije BeeZip: .bhive

.bhive arhiva može se šifrirati, zajedno s nazivima, s bilo kojim brojem načina otvaranja: lozinkom, ključem za oporavak od 48 znamenki, nečijim javnim ključem, certifikatom ili ključem pohranjenim u TPM-u ovog računala. Može se potpisati kako bi se pokazalo tko ju je izradio. Može sadržavati podatke za oporavak koji popravljaju oštećenja. Dodavanje u nju zapisuje samo ono što dodate, a svaka se izmjena čuva kao verzija. Svaka datoteka ima SHA-256, a datoteka koju arhiva već sadrži sprema se samo jednom.

Formati

Čita i zapisuje .bhive, zip (s AES-256), 7z (s AES-256 koji skriva nazive), tar, cpio, ar, CAB, ISO 9660, squashfs i DMG te tar komprimiran kodecima gzip, bzip2, xz, Zstandard, LZ4, Brotli i drugima. Čita RAR od verzije 1.5 do 7, Debian pakete, RPM pakete, LHA, UDF i XAR, slike WIM i ESD sustava Windows, MSI instalacijske pakete i njihove zakrpe, transformacije i module za spajanje, NSIS instalacijske programe, CHM datoteke pomoći, virtualne diskove (VHD, VHDX, VMDK, QCOW2, VDI) te diskove i datotečne sustave u njima (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Podijeljene i samoraspakiravajuće arhive otvaraju se iz bilo kojeg dijela. BeeZip sve to čita sam i ne pokreće nijedan drugi program.

Oprezan prema zadanim postavkama

Putovi koji pokušavaju izaći iz mape u koju izdvajate odbijaju se, djelomično zapisane datoteke uklanjaju se kada se zadatak otkaže, preuzete datoteke pri izdvajanju zadržavaju oznaku weba sustava Windows, a ograničenja koja možete mijenjati zaustavljaju arhive koje se šire preko svake mjere.

Na vašem jeziku

Aplikacija, izbornik Eksplorera za datoteke i okno za pretpregled prate jezik prikaza sustava Windows ili jezik koji odaberete u Postavkama: engleski, bugarski, kineski (pojednostavljeni i tradicionalni), hrvatski, češki, danski, nizozemski, estonski, finski, francuski, njemački, grčki, mađarski, talijanski, japanski, korejski, latvijski, litavski, norveški, poljski, portugalski (Brazil i Portugal), rumunjski, ruski, srpski, slovački, slovenski, španjolski, švedski, tajlandski, turski i ukrajinski. Naredbeni redak ostaje na engleskom.

Za naredbeni redak i AI pomoćnike

`beezip` radi u bilo kojem terminalu: popisivanje, izdvajanje, stvaranje, testiranje i pretvorba, uz JSON izlaz za skripte. `beezip mcp` nudi iste naredbe AI pomoćnicima kao što je Claude i zapisuje samo u mape koje dopustite.

BeeZip je otvorenog koda, pod licencom MIT ili Apache 2.0.

## Features

1. Izdvajanje i komprimiranje iz kontekstnog izbornika Eksplorera za datoteke, u sustavima Windows 10 i 11
2. Pametno „Izdvoji ovdje“: jedna mapa po arhivi kada sadrži više od jedne stavke
3. Otvara zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtualne diskove i desetke drugih formata
4. Stvara .bhive, zip i 7z sa šifriranjem te tar s kodecima gzip, xz, Zstandard i drugima
5. Aplikacija za stolna računala s karticama, stablom mapa, pretpregledima i milijunom stavki bez zastoja
6. Uređivanje .bhive, zip, 7z i tar arhiva: dodavanje, brisanje i preimenovanje stavki na mjestu
7. Povucite stavke u Eksplorer za datoteke ili otvorite stavku u njezinoj aplikaciji i vratite promjene u arhivu
8. Naredbeni redak `beezip` u bilo kojem terminalu, uz JSON izlaz za skripte
9. MCP poslužitelj za AI pomoćnike, ograničen na mape koje dopustite
10. Siguran prema zadanim postavkama: putovi koji pokušavaju izaći odbijaju se, oznaka weba se zadržava, otkazani zadaci se čiste
11. Svijetla i tamna tema, paleta naredbi i „Kopiraj kao naredbu“ u svakom dijaloškom okviru
12. Otvoreni kod, bez oglasa, bez računa i bez prikupljanja podataka
13. Šifrirajte .bhive arhivu lozinkom, javnim ključevima, certifikatima ili TPM-om ovog računala i potpišite je
14. Podaci za oporavak koji popravljaju oštećenu .bhive arhivu i verzija zadržana za svaku izmjenu
15. Pogledajte što arhiva sadrži u oknu za pretpregled Eksplorera za datoteke
16. Otvorite arhivu kao mapu koju može koristiti bilo koji program
17. Na 33 jezika, prema jeziku prikaza sustava Windows ili vašem izboru u Postavkama

## SearchTerms

- zip
- 7z
- rar
- arhiva
- raspakiravanje
- izdvajanje
- komprimiranje

## ReleaseNotes

BeeZip 1.0.1. Podijeljena .bhive arhiva sada se otvara i kad neki volumen nedostaje ili je nepotpun: BeeZip navodi koji je to i izdvaja sve datoteke koje u njemu nemaju podataka. Ako nedostaje kraj .bhive arhive, „Otvori ono što je ostalo” prikazuje datoteke koje su još tu. Gumb Naredbe sada ima ikonu naredbenog retka umjesto tipke s Maca.

## AdditionalLicenseTerms

BeeZip je otvorenog koda i licenciran pod licencom MIT ili licencom Apache 2.0, po vašem izboru. Izvorni kod i tekstovi licenci: https://github.com/JoshClose/BeeZip
