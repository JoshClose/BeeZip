<!--
BeeZip's Microsoft Store listing in Latvian (lv), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Latviešu

## ShortDescription

Atveriet, izvelciet un izveidojiet arhīvus Failu pārlūka kontekstizvēlnē vai ātrā darbvirsmas programmā: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuālie diski un vēl desmitiem citu formātu, kā arī BeeZip formāts .bhive ar šifrēšanu, parakstiem un atkopšanas datiem. 33 valodās. Komplektā ir arī komandrinda `beezip` un MCP serveris MI asistentiem.

## Description

BeeZip ir arhīvu pārvaldnieks operētājsistēmai Windows datoros ar Intel, AMD vai ARM procesoru. Failu pārlūkā ar peles labo pogu noklikšķiniet uz failiem, lai tos izvilktu vai saspiestu, vai atveriet arhīvus BeeZip logā, lai apskatītu to saturu, priekšskatītu, izvilktu, rediģētu un konvertētu tos.

Failu pārlūka kontekstizvēlne operētājsistēmā Windows 10 un 11

Atvērt ar BeeZip, Atvērt kā mapi, Izvilkt šeit, Izvilkt uz “a\”, Izvilkt uz…, Pārbaudīt arhīvu, Pievienot arhīvam “a.zip”, Pievienot arhīvam “a.bhive”, Pievienot arhīvam “a.7z”, Pievienot arhīvam “a.tar.zst” un Saspiest uz… — failiem un mapēm, vienam vai daudziem, kā arī Aizvērt arhīvam, ko atvērāt kā mapi. “Izvilkt šeit” ir gudrs: arhīvs, kurā ir vairāk nekā viens vienums, tiek izvilkts mapē ar tā nosaukumu. Katram uzdevumam ir neliels logs ar tā norisi, paroli, ja tā vajadzīga, un izvēli, ko darīt ar jau esošiem failiem. Iestatījumos izvēlieties, kurus vienumus rādīt. Ja Failu pārlūka priekšskatījuma rūts ir atvērta, atlasot arhīvu, tiek parādīts tā saturs.

Darbvirsmas programma lieliem arhīviem

Cilnes — pa vienai katram arhīvam — ar mapju koku, ierakstiem un teksta, heksadecimālo datu vai attēlu priekšskatījumu. Miljons ierakstu tiek parādīts bez aiztures. Izvelciet visu vai tikai atlasīto, velciet ierakstus uz Failu pārlūku, atveriet ierakstu tā programmā un ievietojiet izmaiņas atpakaļ. Rediģējiet zip, 7z, tar, cpio un ar arhīvus uz vietas un atjauniniet arhīvu no mapes diskā: jaunie un mainītie faili tiek ievietoti arhīvā. Pārbaude, informācija, konvertēšana un veiktspējas tests. Gaišais un tumšais motīvs. Atveriet arhīvu kā mapi, ko var izmantot jebkura programma, un, aizverot to, ievietojiet izmaiņas atpakaļ arhīvā.

BeeZip formāts: .bhive

.bhive var šifrēt kopā ar nosaukumiem, un tam var būt jebkāds skaits piekļuves veidu: parole, 48 ciparu atkopšanas atslēga, kādas personas publiskā atslēga, sertifikāts vai atslēga, kas glabājas šī datora TPM modulī. To var parakstīt, lai parādītu, kas to izveidoja. Tajā var būt atkopšanas dati, kas salabo bojājumus. Pievienojot tam failus, tiek ierakstīts tikai tas, ko pievienojat, un katra rediģēšana tiek saglabāta kā versija. Katram failam ir SHA-256, un fails, kas arhīvā jau ir, tiek saglabāts tikai vienreiz.

Formāti

Lasa un raksta .bhive, zip (ar AES-256), 7z (ar AES-256, kas paslēpj nosaukumus), tar, cpio, ar, CAB, ISO 9660, squashfs un DMG, kā arī tar ar gzip, bzip2, xz, Zstandard, LZ4, Brotli un citiem. Lasa RAR no 1.5 līdz 7, Debian pakotnes, RPM, LHA, UDF un XAR, Windows WIM un ESD attēlus, MSI instalēšanas programmas un to ielāpus, transformācijas un sapludināšanas moduļus, NSIS instalēšanas programmas, CHM palīdzības failus, virtuālos diskus (VHD, VHDX, VMDK, QCOW2, VDI) un tajos esošos diskus un failu sistēmas (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Sadalītus un pašizvelkošus arhīvus var atvērt no jebkuras daļas. BeeZip visus šos formātus lasa pats un nepalaiž nevienu citu programmu.

Piesardzīgs pēc noklusējuma

Ceļi, kas mēģina izkļūt ārpus mapes, kurā izvelkat, tiek noraidīti, daļēji ierakstīti faili tiek noņemti, ja uzdevums tiek atcelts, lejupielādētajiem failiem izvelkot tiek saglabāta Windows lejupielādes atzīme (Mark of the Web), un maināmi ierobežojumi aptur arhīvus, kas izplešas nesamērīgi.

Jūsu valodā

Programma, Failu pārlūka izvēlne un priekšskatījuma rūts seko Windows displeja valodai vai valodai, ko izvēlaties iestatījumos: angļu, bulgāru, ķīniešu (vienkāršotā un tradicionālā), horvātu, čehu, dāņu, nīderlandiešu, igauņu, somu, franču, vācu, grieķu, ungāru, itāļu, japāņu, korejiešu, latviešu, lietuviešu, norvēģu, poļu, portugāļu (Brazīlijas un Portugāles), rumāņu, krievu, serbu, slovāku, slovēņu, spāņu, zviedru, taju, turku un ukraiņu valoda. Komandrinda paliek angļu valodā.

Komandrindai un MI asistentiem

`beezip` darbojas jebkurā terminālī: saraksta veidošana, izvilkšana, izveide, pārbaude un konvertēšana ar JSON izvadi skriptiem. `beezip mcp` piedāvā tās pašas komandas MI asistentiem, piemēram, Claude, un raksta tikai jūsu atļautajās mapēs.

BeeZip ir atvērtā pirmkoda programma, kas licencēta saskaņā ar MIT vai Apache 2.0 licenci.

## Features

1. Izvilkšana un saspiešana Failu pārlūka kontekstizvēlnē operētājsistēmā Windows 10 un 11
2. Gudrs “Izvilkt šeit”: pa mapei katram arhīvam, ja tajā ir vairāk nekā viens vienums
3. Atver zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuālos diskus un vēl desmitiem citu formātu
4. Izveido .bhive, zip un 7z ar šifrēšanu, kā arī tar ar gzip, xz, Zstandard un citiem
5. Darbvirsmas programma ar cilnēm, mapju koku, priekšskatījumiem un miljonu ierakstu bez aiztures
6. Rediģējiet .bhive, zip, 7z un tar arhīvus: pievienojiet, dzēsiet un pārdēvējiet ierakstus uz vietas
7. Velciet ierakstus uz Failu pārlūku vai atveriet ierakstu tā programmā un ievietojiet izmaiņas atpakaļ
8. Komandrinda `beezip` jebkurā terminālī ar JSON izvadi skriptiem
9. MCP serveris MI asistentiem, ierobežots ar jūsu atļautajām mapēm
10. Drošs pēc noklusējuma: izkļūstoši ceļi tiek noraidīti, lejupielādes atzīme saglabāta, atceltie uzdevumi notīrīti
11. Gaišais un tumšais motīvs, komandu palete un “Kopēt kā komandrindu” katrā dialoglodziņā
12. Atvērtais pirmkods bez reklāmām, bez kontiem un bez datu vākšanas
13. Šifrējiet .bhive ar paroli, publiskajām atslēgām, sertifikātiem vai šī datora TPM un parakstiet to
14. Atkopšanas dati, kas salabo bojātu .bhive, un versija katrai rediģēšanai
15. Skatiet arhīva saturu Failu pārlūka priekšskatījuma rūtī
16. Atveriet arhīvu kā mapi, ko var izmantot jebkura programma
17. 33 valodās atbilstoši Windows displeja valodai vai jūsu izvēlei iestatījumos

## SearchTerms

- zip
- 7z
- rar
- arhīvs
- izvilkt
- saspiest
- atarhivēt

## ReleaseNotes

BeeZip 1.0.1. Sadalīts .bhive arhīvs tagad atveras arī tad, ja kāda sējuma trūkst vai tas ir nepilnīgs: BeeZip norāda, kurš tas ir, un izvelk visus failus, kuru datu tajā nav. Ja .bhive arhīvam trūkst beigu, “Atvērt to, kas palicis” parāda failus, kas vēl ir pieejami. Pogai “Komandas” tagad ir komandrindas ikona Mac taustiņa vietā.

## AdditionalLicenseTerms

BeeZip ir atvērtā pirmkoda programma, kas licencēta saskaņā ar MIT licenci vai Apache License 2.0 pēc jūsu izvēles. Pirmkods un licenču teksti: https://github.com/JoshClose/BeeZip
