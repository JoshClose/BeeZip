<!--
BeeZip's Microsoft Store listing in Norwegian Bokmål (nb), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Norsk bokmål

## ShortDescription

Åpne, pakk ut og opprett arkiver fra hurtigmenyen i Filutforsker eller en rask skrivebordsapp: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuelle disker og dusinvis av andre, og BeeZips eget format, .bhive, med kryptering, signaturer og gjenopprettingsdata. På 33 språk. Kommandolinjen `beezip` og en MCP-server for KI-assistenter følger med.

## Description

BeeZip er en arkivbehandler for Windows, på PC-er med Intel-, AMD- eller ARM-prosessor. Høyreklikk på filer i Filutforsker for å pakke dem ut eller komprimere dem, eller åpne arkiver i BeeZips eget vindu for å se hva de inneholder, forhåndsvise, pakke ut, redigere og konvertere dem.

Hurtigmenyen i Filutforsker, i Windows 10 og 11

Åpne med BeeZip, Åpne som mappe, Pakk ut her, Pakk ut til «a\», Pakk ut til…, Test arkivet, Legg til i «a.zip», Legg til i «a.bhive», Legg til i «a.7z», Legg til i «a.tar.zst» og Komprimer til…, på filer og mapper, én eller mange, og Lukk på et arkiv du har åpnet som mappe. Pakk ut her er smart: et arkiv som inneholder mer enn ett element, havner i en mappe oppkalt etter arkivet. Hver jobb får et lite vindu med fremdriften, passordet når det trengs, og valget om hva som skal skje med filer som allerede finnes. Velg i Innstillinger hvilke elementer som skal vises. Når forhåndsvisningsruten i Filutforsker er åpen, viser et merket arkiv hva det inneholder.

En skrivebordsapp for store arkiver

Faner, én per arkiv, med et mappetre, elementene og forhåndsvisning av tekst, heksadesimale data eller bilder. En million elementer listes opp uten pause. Pakk ut alt eller det du merker, dra elementer ut til Filutforsker, åpne et element i appen sin og legg endringene tilbake. Rediger zip-, 7z-, tar-, cpio- og ar-arkiver på stedet, og oppdater et arkiv fra en mappe på disken: nye og endrede filer legges inn. Test, Info, Konverter og Ytelsestest. Lyst og mørkt tema. Åpne et arkiv som en mappe alle programmer kan bruke, og legg endringene tilbake i det når du lukker det.

BeeZips eget format: .bhive

Et .bhive-arkiv kan krypteres, også navnene, med så mange tilganger du vil: et passord, en gjenopprettingsnøkkel på 48 sifre, en annens offentlige nøkkel, et sertifikat eller en nøkkel som oppbevares i TPM-en på denne PC-en. Det kan signeres for å vise hvem som laget det. Det kan inneholde gjenopprettingsdata som utbedrer skader. Når du legger til i det, skrives bare det du legger til, og hver redigering beholdes som en versjon. Hver fil har en SHA-256-verdi, og en fil arkivet allerede inneholder, lagres bare én gang.

Formater

Leser og skriver .bhive, zip (med AES-256), 7z (med AES-256 som skjuler navnene), tar, cpio, ar, CAB, ISO 9660, squashfs og DMG, og tar med gzip, bzip2, xz, Zstandard, LZ4, Brotli og flere. Leser RAR 1.5 til 7, Debian-pakker, RPM-er, LHA, UDF og XAR, WIM- og ESD-bilder fra Windows, MSI-installasjonsprogrammer med tilhørende oppdateringer, transformasjoner og flettemoduler, NSIS-installasjonsprogrammer, CHM-hjelpefiler, virtuelle disker (VHD, VHDX, VMDK, QCOW2, VDI) og diskene og filsystemene i dem (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Oppdelte og selvutpakkende arkiver kan åpnes fra hvilken som helst del. BeeZip leser alle disse selv og kjører ingen andre programmer.

Forsiktig som standard

Baner som prøver å komme seg ut av mappen du pakker ut til, avvises, delvis skrevne filer fjernes når en jobb avbrytes, filer du laster ned, beholder nedlastingsmerket fra Windows (Mark of the Web) når de pakkes ut, og grenser du kan endre, stopper arkiver som vokser ut av alle proporsjoner.

På ditt språk

Appen, hurtigmenyen i Filutforsker og forhåndsvisningsruten følger visningsspråket i Windows, eller språket du velger i Innstillinger: engelsk, bulgarsk, kinesisk (forenklet og tradisjonell), kroatisk, tsjekkisk, dansk, nederlandsk, estisk, finsk, fransk, tysk, gresk, ungarsk, italiensk, japansk, koreansk, latvisk, litauisk, norsk, polsk, portugisisk (Brasil og Portugal), rumensk, russisk, serbisk, slovakisk, slovensk, spansk, svensk, thai, tyrkisk og ukrainsk. Kommandolinjen forblir på engelsk.

For kommandolinjen og KI-assistenter

`beezip` virker i alle terminaler: list opp, pakk ut, opprett, test og konverter, med JSON-utdata for skript. `beezip mcp` gjør de samme kommandoene tilgjengelige for KI-assistenter som Claude, og skriver bare under mappene du tillater.

BeeZip er åpen kildekode, under MIT- eller Apache 2.0-lisensen.

## Features

1. Pakk ut og komprimer fra hurtigmenyen i Filutforsker, i Windows 10 og 11
2. Smart Pakk ut her: én mappe per arkiv når det inneholder mer enn ett element
3. Åpner zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuelle disker og dusinvis av andre
4. Oppretter .bhive, zip og 7z med kryptering, og tar med gzip, xz, Zstandard og flere
5. En skrivebordsapp med faner, mappetre, forhåndsvisning og en million elementer uten pause
6. Rediger .bhive-, zip-, 7z- og tar-arkiver: legg til, slett og gi nytt navn til elementer på stedet
7. Dra elementer ut til Filutforsker, eller åpne et i appen sin og legg endringene tilbake
8. Kommandolinjen `beezip` i alle terminaler, med JSON-utdata for skript
9. En MCP-server for KI-assistenter, begrenset til mappene du tillater
10. Trygt som standard: baner ut av målmappen avvises, nedlastingsmerket beholdes, avbrutte jobber ryddes opp
11. Lyst og mørkt tema, en kommandopalett og Kopier som CLI i alle dialogbokser
12. Åpen kildekode, uten reklame, uten kontoer og uten datainnsamling
13. Krypter et .bhive-arkiv med passord, offentlige nøkler, sertifikater eller TPM-en på denne PC-en, og signer det
14. Gjenopprettingsdata som utbedrer et skadet .bhive-arkiv, og en versjon for hver redigering
15. Se hva et arkiv inneholder, i forhåndsvisningsruten i Filutforsker
16. Åpne et arkiv som en mappe alle programmer kan bruke
17. På 33 språk, etter visningsspråket i Windows eller ditt valg i Innstillinger

## SearchTerms

- zip
- 7z
- rar
- arkiv
- pakke ut
- utpakking
- komprimere

## ReleaseNotes

BeeZip 1.0.1. Et delt .bhive-arkiv kan nå åpnes selv om et volum mangler eller er avkortet: BeeZip viser hvilket det er, og pakker ut alle filer som ikke har data i det. Hvis slutten av et .bhive-arkiv mangler, viser «Åpne det som er igjen» filene som fortsatt er der. Kommandoer-knappen har nå et ledetekstikon i stedet for en Mac-tast.

## AdditionalLicenseTerms

BeeZip er åpen kildekode, lisensiert under MIT-lisensen eller Apache License 2.0, etter ditt valg. Kildekode og lisenstekster: https://github.com/JoshClose/BeeZip
