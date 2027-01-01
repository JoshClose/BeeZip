<!--
BeeZip's Microsoft Store listing in Romanian (ro), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Română

## ShortDescription

Deschideți, extrageți și creați arhive din meniul contextual din Explorer de fișiere sau dintr-o aplicație desktop rapidă: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, discuri virtuale și zeci de alte formate, plus formatul propriu al BeeZip, .bhive, cu criptare, semnături și date de recuperare. În 33 de limbi. Include linia de comandă `beezip` și un server MCP pentru asistenții IA.

## Description

BeeZip este un manager de arhive pentru Windows, pe PC-urile cu procesor Intel, AMD sau ARM. Faceți clic dreapta pe fișiere în Explorer de fișiere pentru a le extrage sau a le comprima ori deschideți arhivele în fereastra proprie a BeeZip pentru a vedea ce conțin, a le previzualiza, extrage, edita și converti.

Meniul contextual din Explorer de fișiere, în Windows 10 și 11

Deschidere cu BeeZip, Deschidere ca folder, Extragere aici, Extragere în „a\”, Extragere în…, Testare arhivă, Adăugare la „a.zip”, Adăugare la „a.bhive”, Adăugare la „a.7z”, Adăugare la „a.tar.zst” și Comprimare în…, pentru fișiere și foldere, unul sau mai multe, precum și Închidere pentru o arhivă pe care ați deschis-o ca folder. Extragere aici este inteligentă: o arhivă care conține mai multe elemente ajunge într-un folder cu numele ei. Fiecare operațiune are o fereastră mică, cu progresul, parola atunci când este necesară și opțiunile pentru fișierele care există deja. Alegeți în Setări ce elemente apar. Cu panoul de examinare din Explorer de fișiere deschis, selectarea unei arhive arată ce conține.

O aplicație desktop pentru arhive mari

File, câte una pentru fiecare arhivă, cu un arbore de foldere, intrările și o previzualizare de text, hex sau imagini. Un milion de intrări se listează fără întârziere. Extrageți totul sau doar ce selectați, glisați intrări în Explorer de fișiere, deschideți o intrare în aplicația ei și puneți modificările înapoi în arhivă. Editați pe loc arhive zip, 7z, tar, cpio și ar. Actualizați o arhivă dintr-un folder de pe disc: fișierele noi și cele modificate sunt incluse în ea. Testare, Informații, Conversie și Test de performanță. Teme luminoasă și întunecată. Deschideți o arhivă ca folder pe care îl poate utiliza orice program și includeți modificările în ea când o închideți.

Formatul propriu al BeeZip: .bhive

O arhivă .bhive poate fi criptată, inclusiv numele, cu oricâte căi de acces: o parolă, o cheie de recuperare de 48 de cifre, cheia publică a cuiva, un certificat sau o cheie păstrată în TPM-ul acestui PC. Poate fi semnată, pentru a arăta cine a creat-o. Poate conține date de recuperare care remediază deteriorările. Adăugarea scrie doar ce adăugați, iar fiecare editare este păstrată ca versiune. Fiecare fișier are un SHA-256, iar un fișier pe care arhiva îl conține deja este stocat o singură dată.

Formate

Citește și scrie .bhive, zip (cu AES-256), 7z (cu AES-256, care ascunde și numele), tar, cpio, ar, CAB, ISO 9660, squashfs și DMG, precum și tar comprimat cu gzip, bzip2, xz, Zstandard, LZ4, Brotli și altele. Citește RAR de la 1.5 la 7, pachete Debian, RPM-uri, LHA, UDF și XAR, imaginile WIM și ESD ale Windows, programe de instalare MSI împreună cu patch-urile, transformările și modulele lor de îmbinare, programe de instalare NSIS, fișiere de ajutor CHM, discuri virtuale (VHD, VHDX, VMDK, QCOW2, VDI) și discurile și sistemele de fișiere din ele (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Arhivele divizate și cele autoextractibile se deschid din oricare dintre părțile lor. BeeZip le citește singur pe toate și nu rulează niciun alt program.

Prudent în mod implicit

Căile care încearcă să iasă din folderul în care extrageți sunt refuzate, fișierele scrise parțial sunt eliminate când o operațiune este anulată, fișierele descărcate păstrează la extragere marcajul de descărcare al Windows (Mark of the Web), iar limite pe care le puteți modifica opresc arhivele care se extind peste orice măsură.

În limba dvs.

Aplicația, meniul din Explorer de fișiere și panoul de examinare urmează limba de afișare a Windows sau limba pe care o alegeți în Setări: engleză, bulgară, chineză (simplificată și tradițională), croată, cehă, daneză, neerlandeză, estonă, finlandeză, franceză, germană, greacă, maghiară, italiană, japoneză, coreeană, letonă, lituaniană, norvegiană, poloneză, portugheză (Brazilia și Portugalia), română, rusă, sârbă, slovacă, slovenă, spaniolă, suedeză, thailandeză, turcă și ucraineană. Linia de comandă rămâne în engleză.

Pentru linia de comandă și asistenții IA

`beezip` funcționează în orice terminal: listare, extragere, creare, testare și conversie, cu ieșire JSON pentru scripturi. `beezip mcp` oferă aceleași comenzi asistenților IA precum Claude și scrie doar în folderele pe care le permiteți.

BeeZip este software cu sursă deschisă, sub licența MIT sau Apache 2.0, la alegerea dvs.

## Features

1. Extragere și comprimare din meniul contextual din Explorer de fișiere, în Windows 10 și 11
2. Extragere aici inteligentă: câte un folder pentru fiecare arhivă care conține mai multe elemente
3. Deschide zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, discuri virtuale și zeci de alte formate
4. Creează .bhive, zip și 7z cu criptare, precum și tar cu gzip, xz, Zstandard și altele
5. O aplicație desktop cu file, arbore de foldere, previzualizări și un milion de intrări fără întârziere
6. Editați arhive .bhive, zip, 7z și tar: adăugați, ștergeți și redenumiți intrări pe loc
7. Glisați intrări în Explorer de fișiere sau deschideți una în aplicația ei și puneți modificările înapoi
8. Linia de comandă `beezip` în orice terminal, cu ieșire JSON pentru scripturi
9. Un server MCP pentru asistenții IA, limitat la folderele pe care le permiteți
10. Sigur în mod implicit: căile care ies din destinație sunt refuzate, marcajul de descărcare este păstrat, operațiunile anulate sunt curățate
11. Teme luminoasă și întunecată, o paletă de comenzi și Copiere ca CLI în fiecare dialog
12. Cu sursă deschisă, fără reclame, fără conturi și fără colectare de date
13. Criptați o arhivă .bhive cu o parolă, chei publice, certificate sau TPM-ul acestui PC și semnați-o
14. Date de recuperare care remediază o arhivă .bhive deteriorată și o versiune păstrată pentru fiecare editare
15. Vedeți ce conține o arhivă în panoul de examinare din Explorer de fișiere
16. Deschideți o arhivă ca folder pe care îl poate utiliza orice program
17. În 33 de limbi, după limba de afișare a Windows sau alegerea dvs. din Setări

## SearchTerms

- zip
- 7z
- rar
- arhivă
- arhivare
- dezarhivare
- extragere

## ReleaseNotes

BeeZip 1.0.1. O arhivă .bhive împărțită se deschide acum chiar dacă un volum lipsește sau este incomplet: BeeZip arată care este și extrage toate fișierele care nu au date în el. Dacă lipsește finalul unei arhive .bhive, „Deschide ce a rămas” afișează fișierele care mai există. Butonul Comenzi are acum o pictogramă de linie de comandă în locul unei taste de Mac.

## AdditionalLicenseTerms

BeeZip este software cu sursă deschisă, licențiat sub MIT License sau Apache License 2.0, la alegerea dvs. Codul sursă și textele licențelor: https://github.com/JoshClose/BeeZip
