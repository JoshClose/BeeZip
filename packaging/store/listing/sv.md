<!--
BeeZip's Microsoft Store listing in Swedish (sv), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Svenska

## ShortDescription

Öppna, extrahera och skapa arkiv från Utforskarens snabbmeny eller en snabb skrivbordsapp: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuella diskar och dussintals andra, och BeeZips eget format, .bhive, med kryptering, signaturer och återställningsdata. På 33 språk. Kommandoraden `beezip` och en MCP-server för AI-assistenter ingår.

## Description

BeeZip är en arkivhanterare för Windows, på datorer med Intel-, AMD- eller ARM-processor. Högerklicka på filer i Utforskaren för att extrahera eller komprimera dem, eller öppna arkiv i BeeZips eget fönster för att se vad de innehåller, förhandsgranska, extrahera, redigera och konvertera dem.

Utforskarens snabbmeny, i Windows 10 och 11

Öppna med BeeZip, Öppna som mapp, Extrahera här, Extrahera till ”a\”, Extrahera till…, Testa arkivet, Lägg till i ”a.zip”, Lägg till i ”a.bhive”, Lägg till i ”a.7z”, Lägg till i ”a.tar.zst” och Komprimera till…, för filer och mappar, en eller flera, och Stäng för ett arkiv som du har öppnat som mapp. Extrahera här är smart: ett arkiv som innehåller mer än ett objekt hamnar i en mapp med arkivets namn. Varje jobb får ett litet fönster som visar förloppet, frågar efter lösenordet när det behövs och vad som ska hända med filer som redan finns. Välj i Inställningar vilka objekt som visas. När Utforskarens förhandsgranskningsfönster är öppet visar ett markerat arkiv vad det innehåller.

En skrivbordsapp för stora arkiv

Flikar, en per arkiv, med ett mappträd, posterna och förhandsgranskning av text, hex eller bilder. En miljon poster listas utan paus. Extrahera allt eller det du markerar, dra ut poster till Utforskaren, öppna en post i dess app och lägg tillbaka dina ändringar. Redigera zip-, 7z-, tar-, cpio- och ar-arkiv på plats, och uppdatera ett arkiv från en mapp på disken: nya och ändrade filer läggs in. Testa, Information, Konvertera och Prestandatest. Ljust och mörkt tema. Öppna ett arkiv som en mapp som alla program kan använda, och lägg tillbaka dina ändringar i arkivet när du stänger den.

BeeZips eget format: .bhive

Ett .bhive-arkiv kan krypteras, även namnen, med valfritt antal åtkomstvägar: ett lösenord, en 48-siffrig återställningsnyckel, någons offentliga nyckel, ett certifikat eller en nyckel i den här datorns TPM. Det kan signeras, för att visa vem som skapade det. Det kan innehålla återställningsdata som lagar skador. När du lägger till i det skrivs bara det du lägger till, och varje redigering sparas som en version. Varje fil har en SHA-256, och en fil som arkivet redan innehåller lagras bara en gång.

Format

Läser och skriver .bhive, zip (med AES-256), 7z (med AES-256 som döljer namnen), tar, cpio, ar, CAB, ISO 9660, squashfs och DMG, och tar med gzip, bzip2, xz, Zstandard, LZ4, Brotli med flera. Läser RAR 1.5 till 7, Debian-paket, RPM-paket, LHA, UDF och XAR, WIM- och ESD-avbildningar för Windows, MSI-installationspaket och deras korrigeringsfiler, transformeringar och sammanslagningsmoduler, NSIS-installationsprogram, CHM-hjälpfiler, virtuella diskar (VHD, VHDX, VMDK, QCOW2, VDI) och diskarna och filsystemen i dem (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Uppdelade och självextraherande arkiv öppnas från vilken del som helst. BeeZip läser alla dessa format själv och kör inga andra program.

Försiktig som standard

Sökvägar som försöker ta sig ut ur mappen som du extraherar till nekas, delvis skrivna filer tas bort när ett jobb avbryts, filer som du laddar ned behåller nedladdningsmarkeringen från Windows (Mark of the Web) när de extraheras, och gränser som du kan ändra stoppar arkiv som växer orimligt mycket.

På ditt språk

Appen, Utforskarens meny och förhandsgranskningsfönstret följer visningsspråket i Windows, eller det språk som du väljer i Inställningar: engelska, bulgariska, kinesiska (förenklad och traditionell), kroatiska, tjeckiska, danska, nederländska, estniska, finska, franska, tyska, grekiska, ungerska, italienska, japanska, koreanska, lettiska, litauiska, norska, polska, portugisiska (Brasilien och Portugal), rumänska, ryska, serbiska, slovakiska, slovenska, spanska, svenska, thailändska, turkiska och ukrainska. Kommandoraden förblir på engelska.

För kommandoraden och AI-assistenter

`beezip` fungerar i alla terminaler: lista, extrahera, skapa, testa och konvertera, med JSON-utdata för skript. `beezip mcp` erbjuder samma kommandon till AI-assistenter som Claude, och skriver bara i de mappar som du tillåter.

BeeZip är öppen källkod, under MIT- eller Apache 2.0-licensen.

## Features

1. Extrahera och komprimera från Utforskarens snabbmeny, i Windows 10 och 11
2. Smart Extrahera här: en mapp per arkiv när det innehåller mer än ett objekt
3. Öppnar zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuella diskar och dussintals andra
4. Skapar .bhive, zip och 7z med kryptering, och tar med gzip, xz, Zstandard med flera
5. En skrivbordsapp med flikar, mappträd, förhandsgranskning och en miljon poster utan paus
6. Redigera .bhive-, zip-, 7z- och tar-arkiv: lägg till, ta bort och byt namn på poster på plats
7. Dra ut poster till Utforskaren, eller öppna en i dess app och lägg tillbaka dina ändringar
8. Kommandoraden `beezip` i alla terminaler, med JSON-utdata för skript
9. En MCP-server för AI-assistenter, begränsad till de mappar som du tillåter
10. Säker som standard: sökvägar som försöker ta sig ut nekas, nedladdningsmarkeringen behålls, avbrutna jobb städas upp
11. Ljust och mörkt tema, en kommandopalett och Kopiera som CLI i varje dialogruta
12. Öppen källkod, utan annonser, utan konton och utan datainsamling
13. Kryptera ett .bhive-arkiv med lösenord, offentliga nycklar, certifikat eller den här datorns TPM, och signera det
14. Återställningsdata som lagar ett skadat .bhive-arkiv, och en version sparad för varje redigering
15. Se vad ett arkiv innehåller i Utforskarens förhandsgranskningsfönster
16. Öppna ett arkiv som en mapp som alla program kan använda
17. På 33 språk, efter visningsspråket i Windows eller ditt val i Inställningar

## SearchTerms

- zip
- 7z
- rar
- arkiv
- packa upp
- extrahera
- komprimera

## ReleaseNotes

BeeZip 1.0.1. Ett delat .bhive-arkiv kan nu öppnas även om en volym saknas eller är ofullständig: BeeZip visar vilken det är och extraherar alla filer som inte har data i den. Om slutet av ett .bhive-arkiv saknas visar ”Öppna det som finns kvar” filerna som fortfarande finns. Knappen Kommandon har nu en kommandotolksikon i stället för en Mac-tangent.

## AdditionalLicenseTerms

BeeZip är öppen källkod, licensierad under MIT-licensen eller Apache License 2.0, efter ditt val. Källkod och licenstexter: https://github.com/JoshClose/BeeZip
