<!--
BeeZip's Microsoft Store listing in Dutch (nl), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Nederlands

## ShortDescription

Open, pak uit en maak archieven via het snelmenu van Verkenner of een snelle desktop-app: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuele schijven en tientallen andere, en de eigen indeling van BeeZip, .bhive, met versleuteling, handtekeningen en herstelgegevens. In 33 talen. Inclusief de opdrachtregel `beezip` en een MCP-server voor AI-assistenten.

## Description

BeeZip is een archiefbeheerder voor Windows, op pc's met een Intel-, AMD- of ARM-processor. Klik in Verkenner met de rechtermuisknop op bestanden om ze uit te pakken of te comprimeren, of open archieven in het eigen venster van BeeZip om erin te kijken, een voorbeeld te bekijken, en ze uit te pakken, te bewerken en te converteren.

Het snelmenu van Verkenner, in Windows 10 en 11

Openen met BeeZip, Openen als map, Hier uitpakken, Uitpakken naar "a\", Uitpakken naar…, Archief testen, Toevoegen aan "a.zip", Toevoegen aan "a.bhive", Toevoegen aan "a.7z", Toevoegen aan "a.tar.zst" en Comprimeren naar…, voor bestanden en mappen, één of meer tegelijk, evenals Sluiten voor een archief dat je als map hebt geopend. Hier uitpakken denkt mee: een archief met meer dan één item komt in een map met de naam van het archief. Elke taak krijgt een klein venster met de voortgang, het wachtwoord als dat nodig is, en de keuze wat er moet gebeuren met bestanden die er al staan. Kies in Instellingen welke items worden weergegeven. Als het voorbeeldvenster van Verkenner open is, zie je wat er in een archief zit zodra je het selecteert.

Een desktop-app voor grote archieven

Tabbladen, één per archief, met een mappenstructuur, de items en een voorbeeld van tekst, hex of afbeeldingen. Een miljoen items verschijnen zonder haperen. Pak alles uit of alleen wat je selecteert, sleep items naar Verkenner, open een item in de bijbehorende app en zet je wijzigingen terug. Bewerk zip-, 7z-, tar-, cpio- en ar-archieven ter plaatse, en werk een archief bij vanuit een map op schijf: nieuwe en gewijzigde bestanden worden erin opgenomen. Testen, Info, Converteren en Benchmark. Lichte en donkere thema's. Open een archief als een map die elk programma kan gebruiken, en zet je wijzigingen erin terug wanneer je die map sluit.

De eigen indeling van BeeZip: .bhive

Een .bhive kan worden versleuteld, inclusief de namen, met zoveel ontgrendelmethoden als je wilt: een wachtwoord, een herstelsleutel van 48 cijfers, de openbare sleutel van iemand, een certificaat, of een sleutel in de TPM van deze pc. Het kan worden ondertekend, om te laten zien wie het heeft gemaakt. Het kan herstelgegevens bevatten die schade herstellen. Bij toevoegen wordt alleen geschreven wat je toevoegt, en elke bewerking wordt bewaard als versie. Elk bestand heeft een SHA-256, en een bestand dat al in het archief zit, wordt maar één keer opgeslagen.

Indelingen

Leest en schrijft .bhive, zip (met AES-256), 7z (met AES-256 die ook de namen verbergt), tar, cpio, ar, CAB, ISO 9660, squashfs en DMG, en tar met gzip, bzip2, xz, Zstandard, LZ4, Brotli en meer. Leest RAR 1.5 tot en met 7, Debian-pakketten, RPM's, LHA, UDF en XAR, WIM- en ESD-images van Windows, MSI-installatiepakketten en de bijbehorende patches, transformaties en samenvoegmodules, NSIS-installatieprogramma's, CHM-helpbestanden, virtuele schijven (VHD, VHDX, VMDK, QCOW2, VDI) en de schijven en bestandssystemen daarin (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Gesplitste en zelfuitpakkende archieven gaan open vanuit elk deel. BeeZip leest al deze indelingen zelf en voert geen ander programma uit.

Standaard voorzichtig

Paden die proberen te ontsnappen uit de map waarnaar je uitpakt, worden geweigerd, half geschreven bestanden worden verwijderd als een taak wordt geannuleerd, gedownloade bestanden behouden de downloadmarkering (Mark of the Web) van Windows wanneer ze worden uitgepakt, en limieten die je zelf kunt aanpassen, houden archieven tegen die buiten alle proporties uitdijen.

In jouw taal

De app, het menu van Verkenner en het voorbeeldvenster volgen de weergavetaal van Windows, of de taal die je kiest in Instellingen: Engels, Bulgaars, Chinees (vereenvoudigd en traditioneel), Deens, Duits, Estisch, Fins, Frans, Grieks, Hongaars, Italiaans, Japans, Koreaans, Kroatisch, Lets, Litouws, Nederlands, Noors, Oekraïens, Pools, Portugees (Brazilië en Portugal), Roemeens, Russisch, Servisch, Sloveens, Slowaaks, Spaans, Thai, Tsjechisch, Turks en Zweeds. De opdrachtregel blijft in het Engels.

Voor de opdrachtregel en AI-assistenten

`beezip` werkt in elke terminal: weergeven, uitpakken, maken, testen en converteren, met JSON-uitvoer voor scripts. `beezip mcp` biedt dezelfde opdrachten aan AI-assistenten zoals Claude, en schrijft alleen in de mappen die je toestaat.

BeeZip is open source, onder de MIT-licentie of de Apache-licentie 2.0, naar keuze.

## Features

1. Uitpakken en comprimeren via het snelmenu van Verkenner, in Windows 10 en 11
2. Slim Hier uitpakken: één map per archief als het meer dan één item bevat
3. Opent zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuele schijven en tientallen andere
4. Maakt .bhive, zip en 7z met versleuteling, en tar met gzip, xz, Zstandard en meer
5. Een desktop-app met tabbladen, een mappenstructuur, voorbeelden en een miljoen items zonder haperen
6. Bewerk .bhive-, zip-, 7z- en tar-archieven: items ter plaatse toevoegen, verwijderen en hernoemen
7. Sleep items naar Verkenner, of open er een in de bijbehorende app en zet je wijzigingen terug
8. De opdrachtregel `beezip` in elke terminal, met JSON-uitvoer voor scripts
9. Een MCP-server voor AI-assistenten, beperkt tot de mappen die je toestaat
10. Standaard veilig: ontsnappende paden geweigerd, de downloadmarkering behouden, geannuleerde taken opgeruimd
11. Lichte en donkere thema's, een opdrachtpalet, en Kopiëren als CLI in elk dialoogvenster
12. Open source, zonder advertenties, zonder account en zonder gegevensverzameling
13. Versleutel een .bhive met een wachtwoord, openbare sleutels, certificaten of de TPM van deze pc, en onderteken het
14. Herstelgegevens die een beschadigde .bhive herstellen, en een versie voor elke bewerking
15. Zie in het voorbeeldvenster van Verkenner wat er in een archief zit
16. Open een archief als een map die elk programma kan gebruiken
17. In 33 talen, volgens de weergavetaal van Windows of je keuze in Instellingen

## SearchTerms

- zip
- 7z
- rar
- archief
- uitpakken
- comprimeren
- unzip

## ReleaseNotes

BeeZip 1.0.1. Een gesplitste .bhive gaat nu ook open als een volume ontbreekt of niet compleet is: BeeZip laat zien welk volume het is en pakt alle bestanden uit die er geen gegevens in hebben. Als het einde van een .bhive ontbreekt, toont 'Openen wat er nog is' de bestanden die er nog zijn. De knop Opdrachten heeft nu een opdrachtpromptpictogram in plaats van een Mac-toets.

## AdditionalLicenseTerms

BeeZip is open source, gelicentieerd onder de MIT-licentie of de Apache-licentie 2.0, naar keuze. Broncode en licentieteksten: https://github.com/JoshClose/BeeZip
