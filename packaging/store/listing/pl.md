<!--
BeeZip's Microsoft Store listing in Polish (pl), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Polski

## ShortDescription

Otwieraj, wyodrębniaj i twórz archiwa z menu kontekstowego Eksploratora plików lub w szybkiej aplikacji klasycznej: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, dyski wirtualne i dziesiątki innych formatów, a także własny format BeeZip, .bhive, z szyfrowaniem, podpisami i danymi odzyskiwania. W 33 językach. W zestawie wiersz polecenia `beezip` i serwer MCP dla asystentów AI.

## Description

BeeZip to menedżer archiwów dla systemu Windows na komputerach z procesorem Intel, AMD lub ARM. Kliknij pliki prawym przyciskiem myszy w Eksploratorze plików, aby je wyodrębnić lub skompresować, albo otwieraj archiwa we własnym oknie BeeZip, aby przeglądać ich zawartość, wyświetlać podgląd, wyodrębniać, edytować i konwertować.

Menu kontekstowe Eksploratora plików w systemach Windows 10 i 11

Otwórz za pomocą BeeZip, Otwórz jako folder, Wyodrębnij tutaj, Wyodrębnij do „a\”, Wyodrębnij do…, Testuj archiwum, Dodaj do „a.zip”, Dodaj do „a.bhive”, Dodaj do „a.7z”, Dodaj do „a.tar.zst” i Kompresuj do… — dla plików i folderów, jednego lub wielu, a także Zamknij dla archiwum otwartego jako folder. „Wyodrębnij tutaj” działa inteligentnie: archiwum zawierające więcej niż jeden element trafia do folderu nazwanego tak jak ono. Każde zadanie ma małe okno, które pokazuje postęp, pyta o hasło, gdy jest potrzebne, i pozwala zdecydować, co zrobić z plikami, które już istnieją. W Ustawieniach wybierzesz, które pozycje są widoczne. Gdy okienko podglądu Eksploratora plików jest otwarte, zaznaczenie archiwum pokazuje jego zawartość.

Aplikacja klasyczna do dużych archiwów

Karty, po jednej na archiwum, z drzewem folderów, listą elementów i podglądem tekstu, zapisu szesnastkowego lub obrazów. Milion elementów wyświetla się bez zwłoki. Wyodrębniaj wszystko lub zaznaczone elementy, przeciągaj elementy do Eksploratora plików, otwieraj element w jego aplikacji i zapisuj zmiany z powrotem w archiwum. Edytuj archiwa zip, 7z, tar, cpio i ar bez tworzenia ich od nowa oraz aktualizuj archiwum z folderu na dysku: nowe i zmienione pliki trafiają do archiwum. Testowanie, informacje, konwersja i test wydajności. Jasny i ciemny motyw. Otwórz archiwum jako folder, którego może używać każdy program, a przy zamykaniu umieść w nim wprowadzone zmiany.

Własny format BeeZip: .bhive

Archiwum .bhive może być zaszyfrowane razem z nazwami, z dowolną liczbą sposobów otwarcia: hasłem, 48-cyfrowym kluczem odzyskiwania, czyimś kluczem publicznym, certyfikatem lub kluczem przechowywanym w module TPM tego komputera. Może być podpisane, aby pokazać, kto je utworzył. Może zawierać dane odzyskiwania, które naprawiają uszkodzenia. Dodawanie do niego zapisuje tylko to, co dodajesz, a każda edycja jest zachowywana jako wersja. Każdy plik ma sumę SHA-256, a plik, który archiwum już zawiera, jest przechowywany tylko raz.

Formaty

Odczytuje i zapisuje .bhive, zip (z AES-256), 7z (z AES-256, które ukrywa nazwy), tar, cpio, ar, CAB, ISO 9660, squashfs i DMG oraz tar skompresowany za pomocą gzip, bzip2, xz, Zstandard, LZ4, Brotli i innych. Odczytuje RAR od 1.5 do 7, pakiety Debian, RPM, LHA, UDF i XAR, obrazy WIM i ESD systemu Windows, instalatory MSI oraz ich poprawki, transformacje i moduły scalania, instalatory NSIS, pliki pomocy CHM, dyski wirtualne (VHD, VHDX, VMDK, QCOW2, VDI) oraz zawarte w nich dyski i systemy plików (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Archiwa wieloczęściowe i samorozpakowujące otwierają się od dowolnej części. BeeZip odczytuje wszystkie te formaty samodzielnie i nie uruchamia żadnych innych programów.

Domyślnie ostrożny

Ścieżki, które próbują wyjść poza folder docelowy, są odrzucane, częściowo zapisane pliki są usuwane po anulowaniu zadania, pobrane pliki po wyodrębnieniu zachowują znacznik pobrania z internetu (Mark of the Web) systemu Windows, a limity, które możesz zmienić, zatrzymują archiwa rozrastające się ponad wszelką miarę.

W Twoim języku

Aplikacja, menu Eksploratora plików i okienko podglądu są wyświetlane w języku wyświetlania systemu Windows lub w języku wybranym w Ustawieniach: angielskim, bułgarskim, chińskim (uproszczonym i tradycyjnym), chorwackim, czeskim, duńskim, estońskim, fińskim, francuskim, greckim, hiszpańskim, holenderskim, japońskim, koreańskim, litewskim, łotewskim, niemieckim, norweskim, polskim, portugalskim (Brazylia i Portugalia), rosyjskim, rumuńskim, serbskim, słowackim, słoweńskim, szwedzkim, tajskim, tureckim, ukraińskim, węgierskim i włoskim. Wiersz polecenia pozostaje w języku angielskim.

Dla wiersza polecenia i asystentów AI

`beezip` działa w każdym terminalu: wyświetla zawartość, wyodrębnia, tworzy, testuje i konwertuje, z danymi wyjściowymi JSON dla skryptów. `beezip mcp` udostępnia te same polecenia asystentom AI, takim jak Claude, i zapisuje tylko w folderach, na które zezwolisz.

BeeZip jest oprogramowaniem open source, dostępnym na licencji MIT lub Apache 2.0.

## Features

1. Wyodrębnianie i kompresja z menu kontekstowego Eksploratora plików w systemach Windows 10 i 11
2. Inteligentne „Wyodrębnij tutaj”: osobny folder dla każdego archiwum, które zawiera więcej niż jeden element
3. Otwiera zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, dyski wirtualne i dziesiątki innych formatów
4. Tworzy szyfrowane archiwa .bhive, zip i 7z oraz archiwa tar z gzip, xz, Zstandard i innymi
5. Aplikacja klasyczna z kartami, drzewem folderów, podglądem i milionem elementów bez zwłoki
6. Edycja archiwów .bhive, zip, 7z i tar: dodawanie, usuwanie i zmiana nazw elementów bez tworzenia archiwum od nowa
7. Przeciąganie elementów do Eksploratora plików lub otwieranie elementu w jego aplikacji i zapisywanie zmian z powrotem
8. Wiersz polecenia `beezip` w każdym terminalu, z danymi wyjściowymi JSON dla skryptów
9. Serwer MCP dla asystentów AI, ograniczony do folderów, na które zezwolisz
10. Domyślnie bezpieczny: ścieżki wychodzące poza folder odrzucane, znacznik pobrania z internetu zachowany, anulowane zadania posprzątane
11. Jasny i ciemny motyw, paleta poleceń i „Kopiuj jako CLI” w każdym oknie dialogowym
12. Open source, bez reklam, bez kont i bez zbierania danych
13. Szyfrowanie archiwum .bhive hasłem, kluczami publicznymi, certyfikatami lub modułem TPM tego komputera oraz podpisywanie go
14. Dane odzyskiwania, które naprawiają uszkodzone archiwum .bhive, i wersja zachowywana przy każdej edycji
15. Zawartość archiwum widoczna w okienku podglądu Eksploratora plików
16. Otwieranie archiwum jako folderu, którego może używać każdy program
17. 33 języki, zgodnie z językiem wyświetlania systemu Windows lub Twoim wyborem w Ustawieniach

## SearchTerms

- zip
- 7z
- rar
- archiwum
- rozpakuj
- wypakuj
- kompresja

## ReleaseNotes

BeeZip 1.0.1. Podzielone archiwum .bhive otwiera się teraz także wtedy, gdy brakuje woluminu lub jest on niekompletny: BeeZip podaje, który to wolumin, i wyodrębnia wszystkie pliki, które nie mają w nim danych. Jeśli brakuje końca archiwum .bhive, „Otwórz to, co zostało” pokazuje pliki, które nadal tam są. Przycisk Polecenia ma teraz ikonę wiersza polecenia zamiast klawisza z Maca.

## AdditionalLicenseTerms

BeeZip jest oprogramowaniem open source, dostępnym na licencji MIT License lub Apache License 2.0, do wyboru. Kod źródłowy i teksty licencji: https://github.com/JoshClose/BeeZip
