<!--
BeeZip's Microsoft Store listing in Danish (da), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Dansk

## ShortDescription

Åbn, udpak og opret arkiver fra Stifinders genvejsmenu eller en hurtig skrivebordsapp: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuelle diske og snesevis af andre samt BeeZips eget format, .bhive, med kryptering, signaturer og genoprettelsesdata. På 33 sprog. Kommandolinjen `beezip` og en MCP-server til AI-assistenter følger med.

## Description

BeeZip er en arkivhåndtering til Windows på pc'er med Intel-, AMD- eller ARM-processor. Højreklik på filer i Stifinder for at udpakke eller komprimere dem, eller åbn arkiver i BeeZips eget vindue for at se, hvad de indeholder, se eksempler og udpakke, redigere og konvertere dem.

Stifinders genvejsmenu i Windows 10 og 11

Åbn med BeeZip, Åbn som mappe, Udpak her, Udpak til ”a\”, Udpak til…, Test arkiv, Føj til ”a.zip”, Føj til ”a.bhive”, Føj til ”a.7z”, Føj til ”a.tar.zst” og Komprimer til… på filer og mapper, én eller mange, og Luk på et arkiv, du har åbnet som mappe. ”Udpak her” er smart: et arkiv med mere end ét element havner i en mappe opkaldt efter arkivet. Hver opgave får et lille vindue, der viser, hvor langt den er, beder om adgangskoden, når der skal bruges en, og spørger, hvad der skal ske med filer, der allerede findes. Vælg i Indstillinger, hvilke elementer der vises. Når Stifinders eksempelrude er åben, viser et markeret arkiv, hvad det indeholder.

En skrivebordsapp til store arkiver

Faner, én pr. arkiv, med et mappetræ, elementerne og et eksempel på tekst, hex eller billeder. En million elementer vises uden forsinkelse. Udpak alt eller det, du markerer, træk elementer ud i Stifinder, åbn et element i dets app, og læg dine ændringer tilbage. Rediger zip-, 7z-, tar-, cpio- og ar-arkiver på stedet, og opdater et arkiv fra en mappe på disken: nye og ændrede filer lægges ind. Test, Oplysninger, Konverter og Benchmark. Lyst og mørkt tema. Åbn et arkiv som en mappe, som alle programmer kan bruge, og læg dine ændringer tilbage i arkivet, når du lukker mappen.

BeeZips eget format: .bhive

Et .bhive-arkiv kan krypteres, også navnene, med et vilkårligt antal adgange: en adgangskode, en genoprettelsesnøgle på 48 cifre, en persons offentlige nøgle, et certifikat eller en nøgle i denne pc's TPM. Det kan signeres for at vise, hvem der har lavet det. Det kan indeholde genoprettelsesdata, der udbedrer skader. Når du tilføjer til det, skrives kun det, du tilføjer, og hver redigering bevares som en version. Hver fil har en SHA-256, og en fil, som arkivet allerede indeholder, gemmes kun én gang.

Formater

Læser og skriver .bhive, zip (med AES-256), 7z (med AES-256, der skjuler navnene), tar, cpio, ar, CAB, ISO 9660, squashfs og DMG samt tar med gzip, bzip2, xz, Zstandard, LZ4, Brotli med flere. Læser RAR 1.5 til 7, Debian-pakker, RPM'er, LHA, UDF og XAR, WIM- og ESD-billeder fra Windows, MSI-installationsprogrammer og deres programrettelser, transformationer og fletningsmoduler, NSIS-installationsprogrammer, CHM-hjælpefiler, virtuelle diske (VHD, VHDX, VMDK, QCOW2, VDI) og diskene og filsystemerne i dem (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Opdelte og selvudpakkende arkiver kan åbnes fra en hvilken som helst del. BeeZip læser alle disse formater selv og kører ingen andre programmer.

Forsigtig som standard

Stier, der forsøger at slippe ud af den mappe, du udpakker til, afvises, delvist skrevne filer fjernes, når en opgave annulleres, filer, du downloader, beholder Windows-downloadmærket (Mark of the Web), når de udpakkes, og grænser, som du kan ændre, stopper arkiver, der vokser helt ud af proportioner.

På dit sprog

Appen, Stifinders menu og eksempelruden følger visningssproget i Windows eller det sprog, du vælger i Indstillinger: engelsk, bulgarsk, kinesisk (forenklet og traditionelt), kroatisk, tjekkisk, dansk, nederlandsk, estisk, finsk, fransk, tysk, græsk, ungarsk, italiensk, japansk, koreansk, lettisk, litauisk, norsk, polsk, portugisisk (Brasilien og Portugal), rumænsk, russisk, serbisk, slovakisk, slovensk, spansk, svensk, thai, tyrkisk og ukrainsk. Kommandolinjen forbliver på engelsk.

Til kommandolinjen og AI-assistenter

`beezip` virker i alle terminaler: vis indhold, udpak, opret, test og konverter, med JSON-output til scripts. `beezip mcp` stiller de samme kommandoer til rådighed for AI-assistenter som Claude og skriver kun i de mapper, du tillader.

BeeZip er open source under MIT- eller Apache 2.0-licensen.

## Features

1. Udpak og komprimer fra Stifinders genvejsmenu i Windows 10 og 11
2. Smart ”Udpak her”: én mappe pr. arkiv, når det indeholder mere end ét element
3. Åbner zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuelle diske og snesevis af andre
4. Opretter .bhive, zip og 7z med kryptering samt tar med gzip, xz, Zstandard med flere
5. En skrivebordsapp med faner, et mappetræ, eksempler og en million elementer uden forsinkelse
6. Rediger .bhive-, zip-, 7z- og tar-arkiver: tilføj, slet og omdøb elementer på stedet
7. Træk elementer ud i Stifinder, eller åbn et i dets app, og læg dine ændringer tilbage
8. Kommandolinjen `beezip` i alle terminaler, med JSON-output til scripts
9. En MCP-server til AI-assistenter, begrænset til de mapper, du tillader
10. Sikker som standard: stier, der vil slippe ud, afvises, downloadmærket bevares, og annullerede opgaver ryddes op
11. Lyst og mørkt tema, en kommandopalet og ”Kopiér som CLI” i alle dialogbokse
12. Open source uden reklamer, uden konti og uden indsamling af data
13. Krypter et .bhive-arkiv med en adgangskode, offentlige nøgler, certifikater eller denne pc's TPM, og signer det
14. Genoprettelsesdata, der udbedrer et beskadiget .bhive-arkiv, og en version for hver redigering
15. Se, hvad et arkiv indeholder, i Stifinders eksempelrude
16. Åbn et arkiv som en mappe, som alle programmer kan bruge
17. På 33 sprog, efter visningssproget i Windows eller dit valg i Indstillinger

## SearchTerms

- zip
- 7z
- rar
- arkiv
- udpak
- komprimer
- pak ud

## ReleaseNotes

BeeZip 1.0.1. Et opdelt .bhive-arkiv kan nu åbnes, selvom en del mangler eller er afkortet: BeeZip viser, hvilken del det er, og udpakker alle filer, der ikke har data i den. Hvis slutningen af et .bhive-arkiv mangler, viser "Åbn det, der er tilbage" de filer, der stadig er der. Knappen Kommandoer har nu et kommandoprompt-ikon i stedet for en Mac-tast.

## AdditionalLicenseTerms

BeeZip er open source og licenseret under MIT-licensen eller Apache License 2.0 efter dit valg. Kildekode og licenstekster: https://github.com/JoshClose/BeeZip
