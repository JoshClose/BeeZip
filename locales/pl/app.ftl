# BeeZip's app, in Polish (pl).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (pl): the words this translation uses throughout.
# archive → archiwum
# entry → element (archiwum)
# item → element (as Windows: „Elementy: 3”); a menu's item → pozycja (menu)
# file → plik
# folder → folder
# extract → wyodrębnij, wyodrębnianie (Windows: „Wyodrębnij wszystkie”)
# compress → kompresuj, kompresja (Windows: „Kompresuj do pliku ZIP”); pack → spakuj
# add → dodaj
# open → otwórz
# test → testuj, testowanie
# convert → konwertuj, konwersja
# repair → napraw, naprawa (the command, „Napraw”)
# mend → naprawić (what recovery data does); rebuild → odbudować
# recovery data → dane odzyskiwania
# recovery key → klucz odzyskiwania
# password → hasło
# key → klucz
# public key → klucz publiczny; private key → klucz prywatny
# contact → kontakt
# certificate → certyfikat
# signature / sign → podpis / podpisz, podpisywanie; signer → podpisujący
# encrypt / encrypted → szyfruj / zaszyfrowany; encrypt to someone → szyfruj dla kogoś
# unlock → odblokuj
# way in → sposób otwarcia
# overwrite → zamień (Windows: „Zamień”)
# skip → pomiń; leave out (a pattern) → wyklucz
# job → zadanie
# version → wersja
# damaged → uszkodzony
# settings → ustawienia (the page: Ustawienia)
# preview → podgląd
# preview pane → okienko podglądu
# right-click menu → menu kontekstowe
# Explorer → Eksplorator plików
# open as a folder → otwórz jako folder
# open with BeeZip → otwórz za pomocą BeeZip (Windows: „Otwórz za pomocą”)
# size units → B, KB, MB, GB, TB, PB (as Explorer shows them)
# mark of the web → znacznik pobrania z internetu
# link → łącze (symbolic link → łącze symboliczne)
# solid → ciągły (archiwum ciągłe)
# volume → wolumin
# codec → kodek
# compact → kompaktuj
# benchmark → test wydajności
# tab → karta
# command line → wiersz polecenia
# This PC → Ten komputer (as a way in: sposób „Ten komputer”)
# security key → klucz zabezpieczeń
# fingerprint → odcisk palca
# post-quantum → postkwantowy
# Projected File System → funkcja Windows Projected File System
# The user is addressed in the second person singular, as Windows 11 does; Twój, Twoje, Ty
# and Ciebie are capitalized (Microsoft's Polish style guide). A { $name } that would need a
# case or a gender gets a noun before it (archiwum { $name }) or a colon.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip nie może tego znaleźć.
error-UnsupportedFormat = BeeZip nie może otworzyć tego typu pliku.
error-UnsupportedOperation = BeeZip nie może wykonać tej operacji na tym archiwum.
error-PasswordRequired = Wymagane jest hasło.
error-WrongPassword = Hasło jest nieprawidłowe.
error-Corrupt = Archiwum jest uszkodzone.
error-OutsideSandbox = To miejsce jest poza folderami, w których BeeZip może tutaj zapisywać.
error-KeyRequired = Archiwum jest zaszyfrowane i nie ma tu niczego, co by je otworzyło.
error-SignatureRequired = Archiwum nie jest podpisane przez wymaganego podpisującego.
error-Conflict = W tym miejscu coś już jest.
error-LimitExceeded = Przekroczono jeden z limitów BeeZip.
error-Cancelled = Anulowano.
error-BackendUnavailable = Coś, czego BeeZip do tego potrzebuje, jest niedostępne.
error-Io = Odczyt lub zapis pliku nie powiódł się.
error-Unsafe = Niektóre elementy pominięto: ich wyodrębnienie nie było bezpieczne.
error-InvalidArgs = BeeZip otrzymał polecenie, którego nie może wykonać.
error-Internal = Coś poszło nie tak w BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } uszkodzony element ({ $what })
    [few] { $count } uszkodzone elementy ({ $what })
    [many] { $count } uszkodzonych elementów ({ $what })
   *[other] { $count } uszkodzonego elementu ({ $what })
}
error-already-exists = `{ $path }` już istnieje
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] Pominięto { $count } niebezpieczny element
    [few] Pominięto { $count } niebezpieczne elementy
    [many] Pominięto { $count } niebezpiecznych elementów
   *[other] Pominięto { $count } niebezpiecznego elementu
}; { $files ->
    [one] wyodrębniono { $files } plik do { $dest }
    [few] wyodrębniono { $files } pliki do { $dest }
    [many] wyodrębniono { $files } plików do { $dest }
   *[other] wyodrębniono { $files } pliku do { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Nie wyodrębniono `{ $entry }`: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Archiwum ma dane odzyskiwania, które mogą je naprawić: { $command }
error-recovery-mends = { $error }. Archiwum jest uszkodzone w { $places ->
    [one] { $places } miejscu
    [few] { $places } miejscach
    [many] { $places } miejscach
   *[other] { $places } miejsca
} ({ $size }), a dane odzyskiwania mogą je naprawić: { $command }
error-recovery-mends-itself = { $error }. Uszkodzone są same dane odzyskiwania, w { $places ->
    [one] { $places } miejscu
    [few] { $places } miejscach
    [many] { $places } miejscach
   *[other] { $places } miejsca
}, a dane odzyskiwania mogą to naprawić: { $command }
error-recovery-too-much = { $error }. Archiwum jest uszkodzone w { $places ->
    [one] { $places } miejscu
    [few] { $places } miejscach
    [many] { $places } miejscach
   *[other] { $places } miejsca
} ({ $size }), a to więcej, niż naprawiają dane odzyskiwania (do { $most ->
    [one] { $most } miejsca
    [few] { $most } miejsc
    [many] { $most } miejsc
   *[other] { $most } miejsca
} lub { $run } z rzędu), więc nie mogą go naprawić
error-recovery-too-much-itself = { $error }. Uszkodzone są same dane odzyskiwania, w { $places ->
    [one] { $places } miejscu
    [few] { $places } miejscach
    [many] { $places } miejscach
   *[other] { $places } miejsca
}, a to więcej, niż naprawiają dane odzyskiwania (do { $most ->
    [one] { $most } miejsca
    [few] { $most } miejsc
    [many] { $most } miejsc
   *[other] { $most } miejsca
} lub { $run } z rzędu), więc nie mogą tego naprawić
error-recovery-no-damage = { $error }. Dane odzyskiwania nie wykrywają uszkodzeń w obszarze, który obejmują, więc nie mogą tego naprawić

## The welcome screen, shown with no archive open.

welcome-drop-here = Upuść pliki tutaj
welcome-drop-to-open = Upuść, aby otworzyć
welcome-intro = Upuść archiwum, aby je przeglądać, albo pliki i foldery, aby spakować je do nowego archiwum. BeeZip odczytuje pliki zip, 7z, RAR, tar i pliki skompresowane, także archiwa wieloczęściowe.
welcome-open = Otwórz archiwum…
welcome-open-as-folder = Otwórz jako folder…
welcome-open-as-folder-title = Pokaż archiwum jako folder, którego może używać każdy program
welcome-new = Nowe archiwum…
welcome-settings = Ustawienia
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K wyświetla wszystkie polecenia.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Otwierać archiwa za pomocą BeeZip?
default-app-choose = Wybierz BeeZip…
default-app-not-now = Nie teraz
default-app-close = Zamknij
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = System Windows pozwala wybrać BeeZip dla każdego używanego typu na stronie BeeZip w Ustawieniach.
default-app-windows-settings = System Windows pozwala wybrać BeeZip dla każdego używanego typu w obszarze Ustawienia → Aplikacje → Aplikacje domyślne.
default-app-other = BeeZip stanie się aplikacją dla plików zip, 7z, tar i innych archiwów, które odczytuje.
default-app-macos = BeeZip stanie się aplikacją dla plików zip, 7z, tar i innych archiwów, które odczytuje. System macOS może poprosić o potwierdzenie.
default-app-choosing = Wybieranie BeeZip
default-app-another = Inna aplikacja

opening-title = Otwieranie archiwów
opening-description = { $platform ->
    [windows] Aplikacja, za pomocą której Eksplorator plików otwiera poszczególne typy archiwów.
    [macos] Aplikacja, za pomocą której Finder otwiera poszczególne typy archiwów.
   *[other] Aplikacja, za pomocą której menedżer plików otwiera poszczególne typy archiwów.
}
opening-now = Teraz
opening-checking = Sprawdzanie…
opening-check-failed = Nie można sprawdzić: { $error }
opening-unknown = System nie podaje, która aplikacja otwiera poszczególne typy.
opening-windows-asks = System Windows pyta
opening-no-app = Brak aplikacji
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip ze sklepu Microsoft Store
opening-copy-in = BeeZip w folderze { $folder }
opening-another-copy = Inna kopia BeeZip
opening-no-types = Na razie brak typów
opening-not-installed = Ta kopia BeeZip nie jest zainstalowana, więc nie zmienia skojarzeń typów plików.
opening-default-apps = Aplikacje domyślne
opening-default-apps-title = Strona BeeZip w Ustawieniach systemu Windows, na której możesz go wybrać dla każdego typu
opening-with-beezip = Otwieraj archiwa za pomocą BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Ustawienia
settings-description = Zmiany są zapisywane na bieżąco.
settings-created-later = (zostanie utworzony po zmianie ustawienia)
settings-open-config = Otwórz config.toml
settings-opening-config = Otwieranie pliku config.toml
settings-show-in-folder = Pokaż w folderze
settings-showing-config = Pokazywanie pliku config.toml
settings-done = Gotowe
settings-load-failed = Nie można odczytać ustawień: { $error }
settings-config-broken = Pliku config.toml nie można użyć, więc BeeZip używa ustawień domyślnych, dopóki plik nie zostanie naprawiony. Zmiana ustawienia tutaj naprawia plik, jeśli nadal zawiera prawidłowy kod TOML.
settings-paths-none = Brak

settings-appearance = Wygląd
settings-theme = Motyw
settings-theme-hint = { $platform ->
    [macos] Systemowy: zgodny z trybem jasnym lub ciemnym systemu macOS.
    [linux] Systemowy: zgodny z trybem jasnym lub ciemnym systemu.
   *[windows] Systemowy: zgodny z trybem jasnym lub ciemnym systemu Windows.
}
theme-system = Systemowy
theme-light = Jasny
theme-dark = Ciemny

settings-language = Język
settings-language-system = { $platform ->
    [macos] Taki sam jak w systemie macOS ({ $name })
    [linux] Taki sam jak w systemie ({ $name })
   *[windows] Taki sam jak w systemie Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Aplikacja, jej okna zadań, menu Eksploratora plików i okienko podglądu. Wiersz polecenia pozostaje w języku angielskim.
   *[other] Aplikacja. Wiersz polecenia pozostaje w języku angielskim.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Przetłumaczone przez Claude (AI).
settings-language-correct = Zaproponuj poprawkę
settings-language-pseudo = Pseudojęzyk do testów

settings-extracting = Wyodrębnianie
settings-extract-overwrite = Plik już istnieje
overwrite-ask = Pytaj
overwrite-always = Zamień go
overwrite-newer = Zamień go, jeśli kopia w archiwum jest nowsza
overwrite-rename = Zachowaj oba, zmieniając nazwę nowego
overwrite-never = Zachowaj istniejący plik
settings-links = Łącza
settings-links-hint = Gdy ta opcja jest wyłączona, łącza symboliczne i twarde z archiwum są pomijane.
settings-links-check = Twórz łącza zapisane w archiwum
settings-motw = Znacznik pobrania
settings-motw-hint = { $platform ->
    [macos] System macOS sprawdza aplikację oznaczoną jako pobrana z internetu przed jej pierwszym otwarciem.
   *[other] System Windows ostrzega przed otwarciem plików oznaczonych jako pobrane z internetu.
}
settings-motw-all = { $platform ->
    [macos] Zachowaj go na wyodrębnionych plikach, tak jak Narzędzie do archiwizacji
   *[other] Zachowaj go na wyodrębnionych plikach, tak jak Eksplorator plików
}
settings-motw-none = Nie dodawaj go
settings-names = Kodowanie nazw
settings-names-hint = Dla nazw, które archiwum przechowuje jako bajty: plików zip bez flagi UTF-8 i plików tar. Każda karta może mieć własne.
settings-threads = Wątki
settings-extract-threads-hint = Dla plików zip i xz. 0 oznacza jeden wątek na rdzeń; 1 oznacza jeden wątek.

settings-editing = Edytowanie
settings-editing-description = Dodawanie plików do archiwum w oknie dodawania lub poleceniem beezip add.
settings-edit-overwrite = Element już istnieje

settings-creating = Tworzenie
settings-create-threads-hint = 0 oznacza jeden wątek na rdzeń.
settings-recovery = Dane odzyskiwania
settings-recovery-hint = Dla nowych archiwów .bhive, tworzonych w oknie Nowe archiwum i w wierszu polecenia: pozwalają funkcji Napraw odbudować uszkodzone części bajt po bajcie.
settings-codec = Kodek pojedynczych plików
settings-codec-hint = Kodek, którego używa beezip compress, gdy żaden nie został podany.

settings-levels = Poziomy kompresji
settings-levels-description = { $platform ->
    [windows] Poziom, na którym BeeZip kompresuje, gdy go nie wybierzesz, na przykład z menu Eksploratora plików lub w wierszu polecenia. Okna Nowe archiwum i Dodaj pliki też zaczynają od niego. Niższy jest szybszy; wyższy daje mniejsze pliki. Dopóki nie przesuniesz suwaka, każdy format zachowuje własny poziom domyślny.
   *[other] Poziom, na którym BeeZip kompresuje, gdy go nie wybierzesz, na przykład w wierszu polecenia. Okna Nowe archiwum i Dodaj pliki też zaczynają od niego. Niższy jest szybszy; wyższy daje mniejsze pliki. Dopóki nie przesuniesz suwaka, każdy format zachowuje własny poziom domyślny.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Dla { $what }.
settings-levels-and = { $first } oraz { $second }
settings-levels-files = plików { $list }
settings-levels-streams = strumieni { $name }
settings-levels-archives = archiwów { $list }
settings-levels-default-of = Domyślny poziom formatu { $name }: { $level }.
level-default = { $level } (domyślny)
level-reset = Przywróć domyślny poziom formatu { $name }
level-reset-all-title = Przywróć domyślne
level-reset-title = Przywróć domyślny, { $level }

settings-limits = Limity
settings-limits-description = Limity powstrzymują bomby zip i niekontrolowany rozrost archiwów. Puste pole przywraca domyślny limit.
settings-expansion = Rozrost
settings-expansion-hint = Największy dozwolony rozrost archiwum: rozmiar po rozpakowaniu podzielony przez rozmiar spakowany.
settings-entries = Elementy
settings-entries-hint = Największa liczba elementów, jaką może zawierać archiwum.
settings-memory = Pamięć dekodera
settings-memory-hint = W MB, dla każdego dekodera.
settings-total = Łączny rozmiar
settings-total-hint = Największa ilość danych, jaką może rozpakować jedno zadanie, w bajtach.
settings-unlimited = Bez limitu

settings-job-windows = Okna zadań
settings-job-windows-description = Menu Eksploratora plików otwiera jedno przy każdym kliknięciu: Wyodrębnij tutaj, Testuj archiwum, Dodaj do…
settings-when-done = Po zakończeniu
settings-close-when-done = Zamykaj okno po powodzeniu, jeśli niczego nie pominięto ani nie zmieniono żadnej nazwy

settings-store = Microsoft Store
settings-store-description = Microsoft Store aktualizuje tę kopię BeeZip.
settings-store-local-cache = Te ustawienia są w folderze pakietu ze sklepu, który system Windows usuwa po odinstalowaniu BeeZip.
settings-updates = Aktualizacje
settings-updates-description = BeeZip sprawdza w serwisie GitHub, jakie jest najnowsze wydanie. Aktualizacja jest pobierana i instalowana tylko wtedy, gdy ją klikniesz.
settings-look-for-updates = Wyszukuj aktualizacje
settings-updates-check = Przy uruchamianiu BeeZip, najwyżej raz dziennie

settings-mcp = Serwer MCP
settings-mcp-description = Dla polecenia beezip mcp, którego używają asystenci AI. Jego flagi --root i --read-only mają pierwszeństwo przed tymi ustawieniami.
settings-mcp-roots = Może zapisywać w
settings-mcp-roots-hint = Jeden folder w wierszu. Bez folderów asystenci mogą odczytywać archiwa, ale niczego nie zapisują.
settings-read-only = Tylko do odczytu
settings-read-only-check = Udostępniaj tylko polecenia, które niczego nie zapisują

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Menu Eksploratora plików
explorer-description = Pozycje BeeZip w menu kontekstowym Eksploratora plików i okienko podglądu BeeZip, dla Twojego konta Windows.
explorer-menu = Menu
explorer-checking = Sprawdzanie…
explorer-only-windows = Menu Eksploratora plików jest dostępne tylko w systemie Windows.
explorer-check-failed = Nie można sprawdzić menu: { $error }
explorer-installed-top = Zainstalowano: pozycje na najwyższym poziomie
explorer-installed-submenu = Zainstalowano: podmenu „BeeZip”
explorer-installed-modern-dev = Zainstalowano: menu systemu Windows 11, jako pakiet deweloperski
explorer-installed-modern = Zainstalowano: menu systemu Windows 11
explorer-from-store = Dostarczane przez pakiet ze sklepu Microsoft Store
explorer-not-installed = Nie zainstalowano
explorer-other-store = Zainstalowano też BeeZip ze sklepu Microsoft Store, więc Eksplorator plików pokazuje dwa menu BeeZip. Odinstaluj jedną z kopii.
explorer-other-installer = BeeZip z instalatora lub kopia przenośna też ma menu, więc Eksplorator plików pokazuje dwa menu BeeZip. Odinstaluj jedną z kopii lub usuń jej menu w jej Ustawieniach.
explorer-install-question = Dodać BeeZip do menu kontekstowego Eksploratora plików?
explorer-install = Zainstaluj
explorer-repair-question = Ponownie zarejestrować menu BeeZip w Eksploratorze plików? To naprawia menu, które przestało działać.
explorer-repair = Napraw
explorer-remove-question = Usunąć BeeZip z menu kontekstowego Eksploratora plików? Te ustawienia zostaną zachowane na wypadek ponownej instalacji.
explorer-remove = Usuń
explorer-cancel = Anuluj
explorer-layout = Układ
explorer-layout-modern-hint = Własne menu systemu Windows 11 zawsze pokazuje podmenu.
explorer-layout-hint = Gdy ta opcja jest wyłączona, każda pozycja jest na najwyższym poziomie menu.
explorer-layout-check = Pokazuj pozycje w podmenu „BeeZip”
explorer-items = Pozycje
explorer-items-hint = Pozycje dotyczące archiwów są widoczne tylko dla archiwów.
explorer-preview = Okienko podglądu
explorer-preview-store-hint = Okienko podglądu Eksploratora plików (Alt+P) wyświetla zawartość zaznaczonego archiwum. Pakiet ze sklepu Microsoft Store zawsze ma podgląd, więc gdy ta opcja jest wyłączona, okienko informuje, że podglądy są wyłączone.
explorer-preview-hint = Okienko podglądu Eksploratora plików (Alt+P) wyświetla zawartość zaznaczonego archiwum, nawet jeśli ten typ otwiera inna aplikacja.
explorer-preview-check = Pokazuj zawartość archiwów w okienku podglądu
explorer-preview-skipped = { $count ->
    [one] { $types } zachowuje podgląd z innej aplikacji.
    [few] { $types } zachowują podgląd z innej aplikacji.
    [many] { $types } zachowują podgląd z innej aplikacji.
   *[other] { $types } zachowują podgląd z innej aplikacji.
}
menu-item-open = Otwórz za pomocą BeeZip
menu-item-open-folder = Otwórz jako folder
menu-item-extract-here = Wyodrębnij tutaj
menu-item-extract-folder = Wyodrębnij do „a\”
menu-item-extract-to = Wyodrębnij do…
menu-item-test = Testuj archiwum
menu-item-close-folder = Zamknij (w otwartym folderze)
menu-item-add-zip = Dodaj do „a.zip”
menu-item-add-bhive = Dodaj do „a.bhive”
menu-item-add-7z = Dodaj do „a.7z”
menu-item-add-tar-zst = Dodaj do „a.tar.zst”
menu-item-compress-to = Kompresuj do…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Otwarcie tego archiwum za pomocą hasła wymaga { $need } GB pamięci, czyli ponad połowy z { $total } GB tego komputera. Inne programy mogą działać wolniej, dopóki to się nie zakończy.
memory-question-ask = Użyć tyle pamięci?
memory-use = Użyj
memory-dont = Nie otwieraj
update-store = Microsoft Store aktualizuje tę kopię BeeZip.
update-not-built = Ta kompilacja BeeZip nie wyszukuje aktualizacji.
update-off = Wyszukiwanie aktualizacji jest wyłączone w Ustawieniach.
update-portable = Kopia przenośna BeeZip nie instaluje aktualizacji: pobierz nową wersję z banera.
update-none = Brak aktualizacji do zainstalowania: najpierw wyszukaj aktualizacje.
# { $error } is the updater's own message, in English.
update-download-failed = Nie można pobrać aktualizacji do wersji { $version }: { $error }
update-install-failed = Nie można zainstalować aktualizacji do wersji { $version }: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } s
duration-minutes = { $m } min
duration-hours = { $h } godz. { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Motyw: { $theme }
# Beside the theme in use now.
palette-current = bieżący

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatycznie: UTF-8, a w przeciwnym razie strona kodowa systemu Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, Europa Zachodnia (850)
encoding-cp852 = DOS, Europa Środkowa (852)
encoding-cp866 = DOS, cyrylica (866)
encoding-cp932 = Japoński, Shift-JIS (932)
encoding-euc-jp = Japoński, EUC-JP
encoding-cp936 = Chiński uproszczony, GBK (936)
encoding-gb18030 = Chiński uproszczony, GB18030
encoding-cp950 = Chiński tradycyjny, Big5 (950)
encoding-cp949 = Koreański (949)
encoding-cp874 = Tajski (874)
encoding-cp1250 = Windows, Europa Środkowa (1250)
encoding-cp1251 = Windows, cyrylica (1251)
encoding-cp1252 = Windows, Europa Zachodnia (1252)
encoding-cp1253 = Windows, grecki (1253)
encoding-cp1254 = Windows, turecki (1254)
encoding-cp1255 = Windows, hebrajski (1255)
encoding-cp1256 = Windows, arabski (1256)
encoding-cp1257 = Windows, bałtycki (1257)
encoding-cp1258 = Windows, wietnamski (1258)
encoding-koi8-r = Cyrylica, KOI8-R
encoding-koi8-u = Cyrylica, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cyrylica (ISO 8859-5)
encoding-iso-8859-7 = Grecki (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Nie można odczytać elementu { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Trwa { $count } zadanie. Anulować je i zakończyć?
    [few] Trwają { $count } zadania. Anulować je i zakończyć?
    [many] Trwa { $count } zadań. Anulować je i zakończyć?
   *[other] Trwa { $count } zadania. Anulować je i zakończyć?
}
close-guard-close-question = { $count ->
    [one] Trwa { $count } zadanie. Anulować je i zamknąć?
    [few] Trwają { $count } zadania. Anulować je i zamknąć?
    [many] Trwa { $count } zadań. Anulować je i zamknąć?
   *[other] Trwa { $count } zadania. Anulować je i zamknąć?
}
close-guard-quit = Anuluj i zakończ
close-guard-close = Anuluj i zamknij
close-guard-keep-working = Kontynuuj pracę

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Odczytywanie { $name }
job-adding = Dodawanie { $name }
job-deleting = Usuwanie { $name }
job-exporting = Eksportowanie { $name }
job-making = Tworzenie { $name }

## Buttons many dialogs share.

dialog-done = Gotowe
dialog-cancel = Anuluj
dialog-close = Zamknij
dialog-browse = Przeglądaj…
dialog-dismiss = Odrzuć

## A tab's name encoding.

encoding-as-settings = Jak w ustawieniach
encoding-hint = Dla nazw, które archiwum przechowuje jako bajty: plików zip bez flagi UTF-8 i plików tar. Wybierz inne, jeśli nazwy wyglądają nieprawidłowo.
encoding-title = Kodowanie nazw: { $name }
encoding-read-as = Odczytuj nazwy jako

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Wyłączone
recovery-amount-suggested = { $amount } (sugerowane)
# { $run } is a size: "31.2 MiB".
recovery-mends = naprawiają do { $places ->
    [one] { $places } uszkodzonego miejsca
    [few] { $places } uszkodzonych miejsc
    [many] { $places } uszkodzonych miejsc
   *[other] { $places } uszkodzonego miejsca
} lub { $run } z rzędu
recovery-mends-each-part = naprawiają do { $places ->
    [one] { $places } uszkodzonego miejsca
    [few] { $places } uszkodzonych miejsc
    [many] { $places } uszkodzonych miejsc
   *[other] { $places } uszkodzonego miejsca
} lub { $run } z rzędu w każdej z { $parts } części
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Ostatnia edycja ({ $size }) nie jest objęta ochroną: zapisała ją wersja BeeZip bez danych odzyskiwania.
recovery-no-damage = Brak uszkodzeń w obszarze objętym danymi odzyskiwania.
recovery-damaged-own = { $count ->
    [one] Uszkodzenie w { $count } miejscu samych danych odzyskiwania
    [few] Uszkodzenia w { $count } miejscach samych danych odzyskiwania
    [many] Uszkodzenia w { $count } miejscach samych danych odzyskiwania
   *[other] Uszkodzenia w { $count } miejsca samych danych odzyskiwania
}
recovery-damaged = { $count ->
    [one] Uszkodzenie w { $count } miejscu
    [few] Uszkodzenia w { $count } miejscach
    [many] Uszkodzenia w { $count } miejscach
   *[other] Uszkodzenia w { $count } miejsca
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; dane odzyskiwania mogą to naprawić.
recovery-damage-too-much = { $where }: więcej, niż naprawiają dane odzyskiwania (do { $places ->
    [one] { $places } miejsca
    [few] { $places } miejsc
    [many] { $places } miejsc
   *[other] { $places } miejsca
} lub { $run } z rzędu).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blok samych danych odzyskiwania
    [few] { $count } bloki samych danych odzyskiwania
    [many] { $count } bloków samych danych odzyskiwania
   *[other] { $count } bloku samych danych odzyskiwania
}
repair-places = { $count ->
    [one] { $count } uszkodzone miejsce
    [few] { $count } uszkodzone miejsca
    [many] { $count } uszkodzonych miejsc
   *[other] { $count } uszkodzonego miejsca
} ({ $size })
repair-places-and-own = { $places } i { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Naprawiono { $name } w tym samym pliku: odbudowano { $rebuilt }
repair-mended-into = Naprawiono { $name } i zapisano jako { $out }: odbudowano { $rebuilt }
repair-couldnt-mend = Nie można naprawić { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } część z większymi uszkodzeniami, niż naprawiają jej dane odzyskiwania, pozostawiono bez zmian
    [few] { $count } części z większymi uszkodzeniami, niż naprawiają ich dane odzyskiwania, pozostawiono bez zmian
    [many] { $count } części z większymi uszkodzeniami, niż naprawiają ich dane odzyskiwania, pozostawiono bez zmian
   *[other] { $count } części z większymi uszkodzeniami, niż naprawiają ich dane odzyskiwania, pozostawiono bez zmian
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Przycięto { $name } do wersji { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = przycięto { $name } do wersji { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Archiwum { $name } nie wymagało naprawy: dane odzyskiwania nie wykrywają uszkodzeń
repair-not-needed = Archiwum { $name } nie wymagało naprawy

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Hasło
slot-recovery-key = Klucz odzyskiwania
slot-public-key = Klucz publiczny
slot-post-quantum-key = Postkwantowy klucz publiczny
slot-rsa-certificate = Certyfikat RSA
slot-ec-p256 = Certyfikat EC lub Ten komputer (P-256)
slot-ec-p384 = Certyfikat EC (P-384)
slot-security-key = Klucz zabezpieczeń lub Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Ten komputer
way-security-key = Klucz zabezpieczeń
way-ec-p256 = Certyfikat EC (P-256)

recipient-empty = Wklej klucz publiczny lub wpisz nazwę kontaktu.
recipient-private-key = To jest klucz prywatny: każdy, kto go ma, może otworzyć to, co ten klucz otwiera. Zamiast niego wklej klucz publiczny (age1…).
recipient-signing-key = To jest klucz podpisywania (bzsig1…): służy do sprawdzania podpisów i nie można szyfrować archiwów dla tego klucza.
recipient-unknown = To nie jest klucz publiczny (age1… lub age1pq1…) ani nazwa kontaktu.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (Twój)

protection-only-here-this-pc = Sposób „Ten komputer” otwiera archiwum tylko na tym komputerze. Dodaj też hasło, klucz odzyskiwania, klucz zabezpieczeń lub czyjś klucz, aby można je było otworzyć gdzie indziej.
protection-only-here-hello = Windows Hello otwiera archiwum tylko na tym komputerze. Dodaj też hasło, klucz odzyskiwania, klucz zabezpieczeń lub czyjś klucz, aby można je było otworzyć gdzie indziej.
protection-only-here-both = Sposób „Ten komputer” i Windows Hello otwierają archiwum tylko na tym komputerze. Dodaj też hasło, klucz odzyskiwania, klucz zabezpieczeń lub czyjś klucz, aby można je było otworzyć gdzie indziej.
protection-others-could-forge = Każdy, kto może je otworzyć, mógłby też utworzyć archiwum, które otwiera Twoje hasło.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Odporne na komputery kwantowe: każdy sposób otwarcia jest postkwantowy.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Nieodporne na komputery kwantowe: { $names } używa klasycznych kluczy.
    [few] Nieodporne na komputery kwantowe: { $names } używają klasycznych kluczy.
    [many] Nieodporne na komputery kwantowe: { $names } używają klasycznych kluczy.
   *[other] Nieodporne na komputery kwantowe: { $names } używają klasycznych kluczy.
}

recovery-key-length = Klucz odzyskiwania ma 48 cyfr; ten ma { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Grupa { $group } ({ $digits }) zawiera literówkę.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Około { $bits } bitów: bardzo słabe, do odgadnięcia w mgnieniu oka.
strength-weak = Około { $bits } bitów: słabe. Cztery losowe słowa lub więcej są bezpieczniejsze.
strength-good = Około { $bits } bitów: dobre.
strength-strong = Około { $bits } bitów: silne.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Sprawdzanie funkcji Windows Projected File System
folders-turning-on-projfs = Włączanie funkcji Windows Projected File System
folders-extracting-into = Wyodrębnianie { $name } do folderu
folders-opening-as = Otwieranie { $name } jako folderu
folders-opening = Otwieranie { $name }
folders-closing = Zamykanie { $name }
folders-pick-title = Otwórz jako folder
folders-left-out-links = { $count ->
    [one] { $count } łącze
    [few] { $count } łącza
    [many] { $count } łączy
   *[other] { $count } łącza
}
folders-left-out-names = { $count ->
    [one] { $count } nazwa, której system Windows nie obsługuje
    [few] { $count } nazwy, których system Windows nie obsługuje
    [many] { $count } nazw, których system Windows nie obsługuje
   *[other] { $count } nazwy, których system Windows nie obsługuje
}
folders-left-out-unsafe = { $count ->
    [one] { $count } niebezpieczna ścieżka
    [few] { $count } niebezpieczne ścieżki
    [many] { $count } niebezpiecznych ścieżek
   *[other] { $count } niebezpiecznej ścieżki
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Niewidoczne: { $list }
    [few] Niewidoczne: { $list }
    [many] Niewidoczne: { $list }
   *[other] Niewidoczne: { $list }
}
folders-open-already = Archiwum było już otwarte w { $path }
folders-opened-copy = Kopia wyodrębniona do { $path }; polecenie Zamknij ją usunie
folders-opened-in = W { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Archiwum { $name } jest otwarte jako kopia
folders-open-as-folder = Archiwum { $name } jest otwarte jako folder
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] dodany plik
        [changed] zmieniony plik
       *[both] dodany lub zmieniony plik
    }
    [few] { $whose ->
        [added] { $count } dodane pliki
        [changed] { $count } zmienione pliki
       *[both] { $count } dodane lub zmienione pliki
    }
    [many] { $whose ->
        [added] { $count } dodanych plików
        [changed] { $count } zmienionych plików
       *[both] { $count } dodanych lub zmienionych plików
    }
   *[other] { $whose ->
        [added] { $count } dodanego pliku
        [changed] { $count } zmienionego pliku
       *[both] { $count } dodanego lub zmienionego pliku
    }
}
# { $subject } is the phrase above.
folders-added-put = Umieszczono { $subject } w { $archive }
folders-added-moved = Przeniesiono { $subject } do { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Przeniesiono { $subject } do { $folder } zamiast do { $archive }: { $why }
folders-added-deleted = Usunięto { $subject }
folders-closed = Zamknięto { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Zamknięto { $name }. { $line }
folders-closed-unchanged = Zamknięto { $name }, ale archiwum się nie zmieniło
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Ten folder zawiera { $count } dodany plik. Zamknięcie usunie folder.
        [changed] Ten folder zawiera { $count } zmieniony plik. Zamknięcie usunie folder.
       *[both] Ten folder zawiera { $count } dodany lub zmieniony plik. Zamknięcie usunie folder.
    }
    [few] { $whose ->
        [added] Ten folder zawiera { $count } dodane pliki. Zamknięcie usunie folder.
        [changed] Ten folder zawiera { $count } zmienione pliki. Zamknięcie usunie folder.
       *[both] Ten folder zawiera { $count } dodane lub zmienione pliki. Zamknięcie usunie folder.
    }
    [many] { $whose ->
        [added] Ten folder zawiera { $count } dodanych plików. Zamknięcie usunie folder.
        [changed] Ten folder zawiera { $count } zmienionych plików. Zamknięcie usunie folder.
       *[both] Ten folder zawiera { $count } dodanych lub zmienionych plików. Zamknięcie usunie folder.
    }
   *[other] { $whose ->
        [added] Ten folder zawiera { $count } dodanego pliku. Zamknięcie usunie folder.
        [changed] Ten folder zawiera { $count } zmienionego pliku. Zamknięcie usunie folder.
       *[both] Ten folder zawiera { $count } dodanego lub zmienionego pliku. Zamknięcie usunie folder.
    }
}
folders-item-changed = { $name } (zmieniono)
folders-item-gone = { $name } (brak)
folders-close-title = Zamknij folder
folders-none-open = Żadne archiwum nie jest otwarte jako folder.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Folder { $name } pozostał otwarty, gdy BeeZip lub system Windows ostatnio zakończył działanie, i jest teraz zamknięty. Dodane lub zmienione pliki znajdują się tutaj: { $where }.
folders-cleaned-several = { $count ->
    [one] { $count } folder pozostał otwarty, gdy BeeZip lub system Windows ostatnio zakończył działanie, i jest teraz zamknięty. Dodane lub zmienione pliki znajdują się tutaj: { $where }.
    [few] { $count } foldery pozostały otwarte, gdy BeeZip lub system Windows ostatnio zakończył działanie, i są teraz zamknięte. Dodane lub zmienione pliki znajdują się tutaj: { $where }.
    [many] { $count } folderów pozostało otwartych, gdy BeeZip lub system Windows ostatnio zakończył działanie, i są one teraz zamknięte. Dodane lub zmienione pliki znajdują się tutaj: { $where }.
   *[other] { $count } folderów pozostało otwartych, gdy BeeZip lub system Windows ostatnio zakończył działanie, i są one teraz zamknięte. Dodane lub zmienione pliki znajdują się tutaj: { $where }.
}
folders-cleaned-one = Folder pozostał otwarty, gdy BeeZip lub system Windows ostatnio zakończył działanie, i jest teraz zamknięty. Dodane lub zmienione pliki znajdują się tutaj: { $where }.
folders-kept-title = Zachowano dodane lub zmienione pliki

job-extracting = Wyodrębnianie { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Wyodrębnianie { $what } z { $name }
job-extracting-items-from = { $count ->
    [one] Wyodrębnianie { $count } elementu z { $name }
    [few] Wyodrębnianie { $count } elementów z { $name }
    [many] Wyodrębnianie { $count } elementów z { $name }
   *[other] Wyodrębnianie { $count } elementu z { $name }
}
job-measuring = Obliczanie rozmiaru { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Przeciąganie poza aplikację
drag-changed-since-signed = Archiwum zmieniło się po podpisaniu, więc jego plików nie można przeciągnąć: jeśli nadal ich potrzebujesz, wyodrębnij je stąd.
drag-too-big = To { $size }, czyli więcej niż limit przeciągania ({ $cap }): Eksplorator plików przestałby odpowiadać do czasu wyodrębnienia całości. Zamiast tego wyodrębnij to stąd.

## Unlocking an encrypted archive.

unlock-kept = BeeZip pozostawia to archiwum odblokowane do czasu zamknięcia jego karty i nigdy nie zapisuje tego, co wpisujesz.

job-opening = Otwieranie { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Aktualizowanie { $what } w { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Klucz podpisywania BeeZip (ML-DSA-65 i Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = algorytm, którego BeeZip nie zna
# Whom a signature is from, inside the lines below.
signer-you = { $name } (Ty)
signer-expired = { $name } (certyfikat wygasł)
signer-revoked = { $name } (certyfikat odwołany)
signer-unknown = nieznany podpisujący
signer-own-key = { $name } (Twój klucz podpisywania)
signer-certificate = { $subject } (certyfikat)
signatures-changed = Zmieniono po podpisaniu
signatures-unchecked = { $count ->
    [one] Podpisane, ale nie można sprawdzić podpisu
    [few] Podpisane, ale nie można sprawdzić podpisów
    [many] Podpisane, ale nie można sprawdzić podpisów
   *[other] Podpisane, ale nie można sprawdzić podpisów
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Podpisane przez: { $signers }
signatures-signed-by-unchecked = { $count ->
    [one] Podpisane przez: { $signers }; nie można sprawdzić jeszcze { $count } podpisu
    [few] Podpisane przez: { $signers }; nie można sprawdzić jeszcze { $count } podpisów
    [many] Podpisane przez: { $signers }; nie można sprawdzić jeszcze { $count } podpisów
   *[other] Podpisane przez: { $signers }; nie można sprawdzić jeszcze { $count } podpisu
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Jego podpis też zostanie usunięty. BeeZip zaproponuje wtedy ponowne podpisanie Twoim kluczem { $keys }.
    [few] Jego podpisy ({ $count }) też zostaną usunięte. BeeZip zaproponuje wtedy ponowne podpisanie Twoim kluczem { $keys }.
    [many] Jego podpisy ({ $count }) też zostaną usunięte. BeeZip zaproponuje wtedy ponowne podpisanie Twoim kluczem { $keys }.
   *[other] Jego podpisy ({ $count }) też zostaną usunięte. BeeZip zaproponuje wtedy ponowne podpisanie Twoim kluczem { $keys }.
}
signatures-dropped = { $count ->
    [one] Jego podpis też zostanie usunięty: tylko podpisujący może podpisać je ponownie.
    [few] Jego podpisy ({ $count }) też zostaną usunięte: tylko podpisujący mogą podpisać je ponownie.
    [many] Jego podpisy ({ $count }) też zostaną usunięte: tylko podpisujący mogą podpisać je ponownie.
   *[other] Jego podpisy ({ $count }) też zostaną usunięte: tylko podpisujący mogą podpisać je ponownie.
}

keys-reading = Odczytywanie Twoich kluczy
certificates-reading = Odczytywanie Twoich certyfikatów
certificate-expired-warning = certyfikat wygasł, co nie przeszkadza w otwarciu archiwum
certificate-untrusted-warning = system nie ufa certyfikatowi, co nie przeszkadza w otwarciu archiwum

## Changing an archive.

edit-earlier-version = Wcześniejsza wersja jest tylko do odczytu.
edit-reading = Odczytywanie archiwum…
delete-question-one = Usunąć { $name } z { $archive }?
delete-question = { $count ->
    [one] Usunąć { $count } element z { $archive }?
    [few] Usunąć { $count } elementy z { $archive }?
    [many] Usunąć { $count } elementów z { $archive }?
   *[other] Usunąć { $count } elementu z { $archive }?
}
rename-empty = Nazwa nie może być pusta.
rename-separator = Nazwa nie może zawierać znaków / ani \.
rename-dots = Nazwa nie może mieć postaci { $name }.

## The Open dialog's file types.

filter-archives = Archiwa
filter-all-files = Wszystkie pliki

## The main window.

app-not-archive = { $name } nie jest archiwum
app-not-archive-pack = BeeZip może go spakować do nowego archiwum: upuść go na okno.
app-open-title = Otwórz archiwum
app-opening = Otwieranie
app-update-title = Aktualizuj z folderu
app-recovery-data-title = Dodaj dane odzyskiwania
app-recovery-data-not-now = Do { $name } nie można teraz dodać danych odzyskiwania.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Dane odzyskiwania może mieć tylko archiwum .bhive; { $name } to archiwum { $format }.
app-still-reading = Archiwum { $name } jest nadal odczytywane.
app-protection-title = Kto może otworzyć archiwum
app-protection-earlier = { $name } to wcześniejsza wersja: zmień, kto może otworzyć archiwum, na jego własnej karcie.
app-protection-not-encrypted = { $name } nie jest zaszyfrowanym archiwum .bhive: nie ma sposobów otwarcia do zmiany.
app-sign-title = Podpisz
app-sign-not-now = Nie można teraz podpisać { $name }.
app-sign-only-bhive = Podpisać można tylko archiwum .bhive; { $name } to archiwum { $format }.
app-drop-cant-edit = Nie można edytować { $name }: upuść, aby spakować pliki do nowego archiwum
app-drop-add = Upuść, aby dodać do { $name }
app-drop-open = Upuść archiwum, aby je otworzyć, lub pliki, aby je spakować

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Otwórz archiwum…
palette-open-as-folder = Otwórz archiwum jako folder…
palette-new = Nowe archiwum…
palette-extract = Wyodrębnij { $name }…
palette-test = Testuj { $name }
palette-open-folder = Otwórz { $name } jako folder
palette-add-files = Dodaj pliki do { $name }…
palette-add-folder = Dodaj folder do { $name }…
palette-update = Aktualizuj { $name } z folderu…
palette-rename = Zmień nazwę w { $name }
palette-delete = Usuń zaznaczone z { $name }
palette-convert = Konwertuj { $name }…
palette-info = Informacje o archiwum { $name }
palette-encoding = Kodowanie nazw: { $name }…
palette-protection = Kto może otworzyć { $name }…
palette-sign = Podpisz { $name }…
palette-recovery-data = Dodaj dane odzyskiwania do { $name }…
palette-repair = Napraw { $name }…
palette-close = Zamknij { $name }
palette-bench = Test wydajności kodeków…
palette-settings = Ustawienia…
palette-about = Informacje o BeeZip

job-testing = Testowanie { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Dodaj pliki do { $name }
browser-pick-folder-title = Dodaj folder do { $name }
browser-test-damaged = Archiwum { $name } jest uszkodzone
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Każdy element nadal daje się odczytać.
browser-test-ok = Archiwum { $name } jest poprawne
browser-test-checked = { $count ->
    [one] Sprawdzono { $count } element, { $size }.
    [few] Sprawdzono { $count } elementy, { $size }.
    [many] Sprawdzono { $count } elementów, { $size }.
   *[other] Sprawdzono { $count } elementu, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Ścieżka
browser-up = Do folderu nadrzędnego
browser-up-title = Do folderu nadrzędnego (Backspace)
browser-listing-cancelled = Wczytywanie listy zostało anulowane.
browser-couldnt-open = Nie można otworzyć { $name }
browser-list-again = Wczytaj listę ponownie
browser-open-left = Otwórz to, co zostało
browser-open-left-hint = Brakuje końca tego archiwum. BeeZip nadal może wyświetlić i wyodrębnić pliki z tego, co jest.
browser-opening = Otwieranie { $name }…
browser-extract-title = Wyodrębnij (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Wyodrębnij { $count } element
    [few] Wyodrębnij { $count } elementy
    [many] Wyodrębnij { $count } elementów
   *[other] Wyodrębnij { $count } elementu
}
browser-extract-all = Wyodrębnij wszystkie
browser-test-title = Testuj integralność archiwum
browser-test = Testuj
browser-open-folder = Otwórz jako folder
browser-open-folder-title = Otwórz jako folder: Eksplorator plików pokazuje pliki archiwum, a każdy program może je otworzyć
browser-info = Informacje o archiwum
browser-add-files = Dodaj pliki…
browser-add-folder = Dodaj folder…
browser-update = Aktualizuj z folderu…
browser-rename = Zmień nazwę
browser-rename-title = Zmień nazwę (F2)
browser-delete = Usuń
browser-delete-title = Usuń (Del)
browser-convert = Konwertuj…
browser-convert-title = Konwertuj na inny format…
browser-sign = Podpisz…
browser-sign-title = Podpisz lub usuń podpisy…
browser-resize-tree = Zmień rozmiar drzewa folderów
browser-resize-preview = Zmień rozmiar podglądu
browser-items = { $count ->
    [one] { $count } element
    [few] { $count } elementy
    [many] { $count } elementów
   *[other] { $count } elementu
}
browser-selected = Zaznaczono: { $count }
browser-version-of = Wersja { $version } z { $versions }, tylko do odczytu
browser-version = Wersja { $version }, tylko do odczytu
browser-cut-short = Ostatnia edycja została przerwana
browser-missing-volumes = Nie ma wszystkich woluminów
browser-short-volumes = Nie wszystkie woluminy są całe
browser-incomplete = Niekompletne: pokazano to, co zostało
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nie można edytować: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } skompresowane do { $packed }{ $encrypted ->
    [yes] , zaszyfrowane
   *[no] { "" }
}{ $solid ->
    [yes] , ciągłe
   *[no] { "" }
}

job-listing = Wczytywanie zawartości { $name }
job-compacting = Kompaktowanie { $name }
job-repairing = Naprawianie { $name }
job-reading-versions = Odczytywanie wersji { $name }

## An archive's info.

info-reading = Odczytywanie…
info-format = Format
info-version = Wersja
# After the version: "3 of 5, read-only".
info-read-only = , tylko do odczytu
info-levels = Poziomy
info-entries = Elementy
info-entries-value = { $entries }: { $files ->
    [one] { $files } plik
    [few] { $files } pliki
    [many] { $files } plików
   *[other] { $files } pliku
}, { $dirs ->
    [one] { $dirs } folder
    [few] { $dirs } foldery
    [many] { $dirs } folderów
   *[other] { $dirs } folderu
}, { $links ->
    [one] { $links } łącze
    [few] { $links } łącza
    [many] { $links } łączy
   *[other] { $links } łącza
}
info-size = Rozmiar
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } skompresowane do { $packed } ({ $ratio })
info-methods = Metody
info-encryption = Szyfrowanie
# { $names } is yes when the names are encrypted too.
info-encryption-none = Brak
info-encryption-some = Niektóre elementy{ $names ->
    [yes] , łącznie z nazwami
   *[no] { "" }
}
info-encryption-all = Wszystkie elementy{ $names ->
    [yes] , łącznie z nazwami
   *[no] { "" }
}
info-solid = Ciągłe
info-solid-blocks = { $solid ->
    [yes] Tak
   *[no] Nie
} ({ $count ->
    [one] { $count } blok
    [few] { $count } bloki
    [many] { $count } bloków
   *[other] { $count } bloku
})
info-yes = Tak
info-no = Nie
info-sfx = Samorozpakowujące
info-volumes = Woluminy
info-missing-volumes = Brakujące woluminy
info-missing-volumes-hint = Plików, których choć część bajtów jest w nich, nie można wyodrębnić. Pozostałe można.
info-short-volumes = Ucięte woluminy
info-short-volumes-hint = Plików, których choć część bajtów jest za końcem tych woluminów, nie można wyodrębnić. Pozostałe można.
info-locked = Zablokowane
info-locked-value = Tak, przed zmianami
info-recovery-record = Rekord odzyskiwania
info-comment = Komentarz
info-note = Uwaga

## A .bhive's versions, in its info.

versions-of = { $version } z { $versions }
versions-repair-question = Naprawić { $name }?
versions-repair-body = Edycja tego archiwum została przerwana. BeeZip przytnie je do wersji { $version }, ostatniej kompletnej, w stanie sprzed tej edycji. To, co zapisała edycja, zostanie utracone.
versions-repair-body-size = Edycja tego archiwum została przerwana. BeeZip przytnie je do wersji { $version }, ostatniej kompletnej, w stanie sprzed tej edycji. To, co zapisała edycja ({ $size }), zostanie utracone.
versions-repair = Napraw
versions-repair-button = Napraw…
versions-cut-short = Edycja archiwum { $name } została przerwana.
versions-cut-short-shown = BeeZip pokazuje wersję { $version }, ostatnią kompletną. Dane, które edycja pozostawiła za nią ({ $size }), można odciąć.
versions-cut-short-shown-earlier = BeeZip pokazuje wersję { $version }, ostatnią kompletną. Dane, które edycja pozostawiła za nią ({ $size }), można odciąć. Otwórz własną kartę archiwum, aby je naprawić.
versions-title = Wersje
versions-description = Każda edycja dopisuje dane do pliku i zachowuje poprzednią wersję, którą można otworzyć tylko do odczytu, dopóki archiwum nie zostanie skompaktowane.
versions-written = Zapisano
versions-signed = Podpisano
versions-open = Otwórz
versions-current = (bieżąca)
versions-not-recorded = Nie zarejestrowano
versions-shown-here = Pokazana tutaj
versions-open-current = Otwórz bieżącą wersję
versions-open-version = Otwórz wersję { $version }
versions-open-version-title = Otwórz wersję { $version } tylko do odczytu, na karcie
versions-earlier-use = Wcześniejsze wersje zajmują
versions-compact = Kompaktuj…
compact-title = Skompaktować { $name }?
compact-description = BeeZip zapisze je ponownie bez danych, których używają tylko wcześniejsze wersje. Wersji, których nie zachowa, nie będzie można potem otworzyć.
compact-description-size = BeeZip zapisze je ponownie bez danych, których używają tylko wcześniejsze wersje ({ $size }, jeśli nie zachowa żadnej). Wersji, których nie zachowa, nie będzie można potem otworzyć.
compact = Kompaktuj
compact-keep = Wcześniejsze wersje do zachowania
compact-keep-none = Zostanie tylko bieżąca wersja.
compact-keep-some = { $count ->
    [one] Zostanie bieżąca wersja i jedna poprzednia.
    [few] Zostanie bieżąca wersja i { $count } poprzednie.
    [many] Zostanie bieżąca wersja i { $count } poprzednich.
   *[other] Zostanie bieżąca wersja i { $count } poprzedniej.
}
compact-recovery-own = Zachowaj własne: { $amount }
compact-recovery-none = Brak, jak teraz
compact-recovery-off = Wyłączone: pomiń je
compact-recovery-off-hint = Skompaktowane archiwum nie będzie ich mieć.
compact-recovery-own-hint = Jeden blok dla całego skompaktowanego archiwum, w tej samej ilości.

## The tab strip.

tabs-label = Otwarte archiwa
tabs-open = Otwórz
tabs-open-title = Otwórz archiwum (Ctrl+O)
tabs-new = Nowe archiwum
tabs-new-title = Nowe archiwum (Ctrl+N)
tabs-commands = Polecenia
tabs-commands-title = Wszystkie polecenia (Ctrl+K)

## The entry list's columns.

column-name = Nazwa
column-size = Rozmiar
column-packed = Po spakowaniu
column-modified = Data modyfikacji
column-method = Metoda
column-crc = CRC
column-encrypted = Zaszyfrowane
column-name-sort = Sortuj według nazwy
column-size-sort = Sortuj według rozmiaru
column-packed-sort = Sortuj według rozmiaru po spakowaniu
column-modified-sort = Sortuj według daty modyfikacji
column-method-sort = Sortuj według metody
column-crc-sort = Sortuj według CRC
column-encrypted-sort = Sortuj według szyfrowania
# { $share } is a percentage: "36%".
entries-packed-share = { $share } rozmiaru
entries-loading = Ładowanie

## The folder tree.

tree-label = Foldery
tree-open = Rozwiń { $name }
tree-close = Zwiń { $name }
tree-failed = Nie można wyświetlić zawartości tego folderu.

job-planning = Planowanie { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Jak w ustawieniach: { $value }

## The extract dialog.

extract-title = Wyodrębnij { $name }
extract = Wyodrębnij
extract-to-title = Wyodrębnij do
extract-show-plan = Pokaż plan
extract-changed-since-signed = Archiwum { $name } zmieniło się po podpisaniu: to, co wyodrębnisz, może nie być tym, co utworzył podpisujący.
extract-anyway = Wyodrębnij mimo to
extract-destination = Miejsce docelowe
extract-smart = Do folderu nazwanego tak jak archiwum, jeśli zawiera ono więcej niż jeden element
extract-all-entries = Wszystkie elementy
extract-selected-none = Zaznaczone elementy (nie zaznaczono żadnych)
extract-selected = Zaznaczone elementy ({ $count })
extract-existing = Istniejące pliki
extract-overwrite-ask = Pytaj za każdym razem
extract-overwrite-always = Zamień
extract-overwrite-newer = Zamień, jeśli kopia w archiwum jest nowsza
extract-overwrite-rename = Zachowaj oba (zmień nazwę nowego)
extract-overwrite-never = Pomiń
extract-password-hint = Tylko dla zaszyfrowanych elementów.
extract-strip = Usuń początkowe foldery
extract-strip-hint = Usuń tyle folderów z początku każdej ścieżki.
extract-links = Twórz łącza symboliczne, które pozostają w miejscu docelowym
extract-plan-empty = Nic nie zostałoby wyodrębnione.
extract-plan = { $count ->
    [one] Zapisano by { $count } element:
    [few] Zapisano by { $count } elementy:
    [many] Zapisano by { $count } elementów:
   *[other] Zapisano by { $count } elementu:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (pominięto: { $why })

job-converting = Konwertowanie { $name } na { $output }
job-creating = Tworzenie { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Brak
level-name-fast = Szybki
level-name-balanced = Zrównoważony
level-name-high = Wysoki
level-name-max = Maksymalny
level-note-none = Bez kompresji
level-note-fast = zstd 3: najszybszy
level-note-balanced = zstd 6: szybki, małe pliki
level-note-high = LZMA2: mniejsze pliki, dużo wolniej
level-note-max = LZMA2: najmniejsze pliki, najwolniej
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min }: najszybciej, { $max }: najmniejsze pliki
# { $value } is a level, or a level's name.
create-default = Domyślnie: { $value }.
create-default-configured = Domyślnie: { $value }, według ustawień.
create-recovery-hint = Pozwala funkcji Napraw odbudować uszkodzone części archiwum bajt po bajcie.
create-recovery-hint-off = Pozwala funkcji Napraw odbudować uszkodzone części archiwum bajt po bajcie. Domyślnie wyłączone.
create-recovery-hint-configured = Pozwala funkcji Napraw odbudować uszkodzone części archiwum bajt po bajcie. Domyślnie { $amount }, według ustawień.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (wersja { $version })
convert-keep-ways = Zachowaj sposoby otwarcia
convert-keep-ways-count = { $count ->
    [one] Zachowaj sposoby otwarcia: { $count } sposób
    [few] Zachowaj sposoby otwarcia: { $count } sposoby
    [many] Zachowaj sposoby otwarcia: { $count } sposobów
   *[other] Zachowaj sposoby otwarcia: { $count } sposobu
}
create-no-inputs = Dodaj pliki lub foldery do spakowania.
create-no-output = Wybierz miejsce zapisu.
convert-drops-encryption-password = Archiwum { $name } jest zaszyfrowane: ustaw hasło dla nowego archiwum lub zapisz jego elementy bez hasła.
convert-drops-encryption-way = Archiwum { $name } jest zaszyfrowane: dodaj sposób otwarcia nowego archiwum lub zapisz jego elementy bez szyfrowania.
convert-drops-encryption-format = Archiwum { $name } jest zaszyfrowane, a format { $format } nie obsługuje szyfrowania: zapisz jego elementy bez hasła lub wybierz inny format.
create-weaker-zip = Szyfrowanie zip pozostawia nazwy, rozmiary i daty jawne, a jego hasła łatwo odgadywać. Archiwum .bhive ukrywa wszystko i spowalnia każdą próbę odgadnięcia.
create-weaker-7z = Szyfrowanie 7z nie wykrywa zmienionych bajtów, a jego hasła łatwiej odgadywać. Archiwum .bhive ukrywa wszystko i spowalnia każdą próbę odgadnięcia.
create-use-bhive = Użyj .bhive
inputs-add-files-title = Dodaj pliki
inputs-add-folders-title = Dodaj foldery
inputs-label = Pliki i foldery
inputs-list = Elementy do spakowania
inputs-empty = Dodaj pliki lub foldery albo upuść je tutaj.
inputs-remove = Usuń { $name }
convert-title = Konwertuj { $name }
convert = Konwertuj
create = Utwórz
create-instead = Zamiast tego pliki trafią do nowego archiwum.
convert-source = Źródło
create-save-as = Zapisz jako
create-level = Poziom
create-solid = Kompresuj pliki razem: mniejszy rozmiar, ale wolniejszy odczyt pojedynczego pliku
create-threads-hint = Puste: według pliku konfiguracji; 0 oznacza jeden wątek na rdzeń.
create-password-hint = Pozostaw puste, aby nie szyfrować.
create-zipcrypto = ZipCrypto (słabe, dla starych narzędzi)
create-encrypt-names = Szyfruj też nazwy plików
convert-who-can-open = Kto może je otworzyć
convert-keeps-ways-hint = Nowe archiwum otwiera się tak samo jak { $name }. Później możesz to zmienić w oknie „Kto może otworzyć archiwum”.
convert-new-ways = Nowe sposoby otwarcia, wybrane poniżej
convert-decrypt = Zapisz zaszyfrowane elementy archiwum { $name } bez hasła
convert-or-password = Albo ustaw hasło dla nowego archiwum powyżej.
convert-or-way = Albo dodaj sposób otwarcia nowego archiwum powyżej.
convert-cant-encrypt = Format { $format } nie obsługuje szyfrowania.
create-volumes = Podziel na woluminy
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Rozmiar, na przykład 100m, 4g lub 700MB. Puste: jeden plik.
create-volumes-none = Brak
create-exclude = Wyklucz
create-exclude-hint = Jeden wzorzec w wierszu, na przykład *.tmp lub node_modules.

job-adding-to = Dodawanie do { $name }
job-checking = Sprawdzanie { $name }
job-updating = Aktualizowanie { $name }

## Adding files to an archive.

edit-overwrite-ask = Pytaj za każdym razem
edit-overwrite-always = Zamień element w archiwum
edit-overwrite-newer = Zamień go, jeśli plik jest nowszy
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Zachowaj oba, dodając nowy jako „nazwa (1)”
edit-overwrite-never = Pomiń plik
add-no-inputs = Dodaj pliki lub foldery, które mają się w nim znaleźć.
add-password-names = Wpisz hasło archiwum: jego nazwy są zaszyfrowane.
add-password-new = Wpisz hasło dla nowych plików lub ich nie szyfruj.
add-names-encrypted-hint = Nazwy w archiwum są zaszyfrowane, więc nowe pliki otrzymują jego hasło.
add-unencrypted-hint = Nowe pliki zostaną dodane bez szyfrowania, obok zaszyfrowanych.
add-encrypt = Szyfruj nowe pliki
add-title = Dodaj do { $name }
add = Dodaj
add-into = Do folderu
add-into-hint = Folder w archiwum; puste oznacza najwyższy poziom. Zostanie utworzony, jeśli nie istnieje.
add-into-top = Najwyższy poziom archiwum
add-already-there = Już istnieje
add-already-there-hint = Gdy w archiwum jest element o tej samej ścieżce co plik.
add-method-hint = Dla nowych plików.
add-level-whole = Całe archiwum zostanie ponownie skompresowane na tym poziomie.
add-level-own = Własny poziom archiwum, { $level }.
add-protection = Ochrona
add-protection-hint = Nowe pliki są szyfrowane tak jak pozostałe i otwierają je te same sposoby otwarcia. Aby zmienić, kto może je otworzyć, użyj okna „Kto może otworzyć archiwum”.
add-drops-signatures = { $count ->
    [one] Dodanie plików zmienia zawartość, więc podpis archiwum zostanie usunięty. Podpisz je ponownie tutaj.
    [few] Dodanie plików zmienia zawartość, więc podpisy archiwum ({ $count }) zostaną usunięte. Podpisz je ponownie tutaj.
    [many] Dodanie plików zmienia zawartość, więc podpisy archiwum ({ $count }) zostaną usunięte. Podpisz je ponownie tutaj.
   *[other] Dodanie plików zmienia zawartość, więc podpisy archiwum ({ $count }) zostaną usunięte. Podpisz je ponownie tutaj.
}
add-sign-hint = Podpisz archiwum po dodaniu plików.

## Updating an archive from a folder.

update-title = Aktualizuj { $name } z folderu
update-no-folder = Wybierz folder, z którego chcesz zaktualizować archiwum.
update-nothing = Nie ma nic do zaktualizowania: archiwum jest zgodne z folderem.
update-new = Nowe
update-changed = Zmienione
update-unchanged = Niezmienione
update-gone = Usunięte
update-description = Nowe pliki zostaną dodane, a zmienione zamienione. Reszta archiwum pozostanie bez zmian.
update = Aktualizuj
update-folder = Folder
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Pliki folderu są w archiwum w ścieżce { $path }/, tak jak zapisuje je polecenie Dodaj folder.
update-folder-placeholder = Folder na dysku
update-into-hint = Folder w archiwum, do którego go dodano; puste oznacza najwyższy poziom.
update-changes = Zmiany
update-remove = Usuń z archiwum pliki, których już nie ma
update-content = Porównaj zawartość (wolniej)
update-content-hint = Plik, którego bajty się różnią, jest uznawany za zmieniony.
update-time-hint = Plik, którego rozmiar lub czas modyfikacji się różni, jest uznawany za zmieniony.
update-protection-hint = Nowe pliki są szyfrowane tak jak pozostałe i otwierają je te same sposoby otwarcia.
update-drops-signatures = { $count ->
    [one] Aktualizacja zmienia zawartość, więc podpis archiwum zostanie usunięty. Podpisz je ponownie tutaj.
    [few] Aktualizacja zmienia zawartość, więc podpisy archiwum ({ $count }) zostaną usunięte. Podpisz je ponownie tutaj.
    [many] Aktualizacja zmienia zawartość, więc podpisy archiwum ({ $count }) zostaną usunięte. Podpisz je ponownie tutaj.
   *[other] Aktualizacja zmienia zawartość, więc podpisy archiwum ({ $count }) zostaną usunięte. Podpisz je ponownie tutaj.
}
update-sign-hint = Podpisz archiwum po aktualizacji.
update-plan = Co by się zmieniło
update-checking = Sprawdzanie { $name }…
update-more = { $count ->
    [one] I jeszcze { $count } zmiana
    [few] I jeszcze { $count } zmiany
    [many] I jeszcze { $count } zmian
   *[other] I jeszcze { $count } zmiany
}

job-deleting-from = Usuwanie z { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Zmienianie nazwy { $what } w { $name }

sign-again-deleting = Usunięcie spowodowało utratę podpisów. Podpisać ponownie?
sign-again-renaming = Zmiana nazwy spowodowała utratę podpisów. Podpisać ponownie?
delete-cant-undo = Tej operacji nie można cofnąć.
rename-question = Zmienić nazwę { $from } na { $to }?
rename-new-name = Nowa nazwa dla { $name }

## A file opened from an archive and changed in its app.

changed-title = Plik { $name } został zmieniony
changed-question = Zaktualizować go w { $name }?

## A program opened from an archive.

run-title = Uruchomić { $name } z { $archive }?
run-description = Programy z archiwów mogą zaszkodzić komputerowi. System Windows najpierw go sprawdzi, tak jak pobrany plik.
run = Uruchom

folders-list = Otwarte foldery
folders-heading = Otwarte jako foldery
folders-copy-of = Kopia archiwum { $archive }
folders-open-name = Otwórz { $name }
folders-open-in-explorer = Otwórz { $path } w Eksploratorze plików
folders-open = Otwórz
folders-close-name = Zamknij { $name }
folders-close-hint = Zamknij: folder zniknie
folders-closing-busy = Zamykanie…
folders-offer-title = Otwórz { $name } jako folder
folders-offer-description = System Windows może pokazywać archiwa jako foldery za pomocą opcjonalnej funkcji Windows Projected File System. Włączyć ją? (System Windows poprosi o zgodę).
folders-extract-instead = Zamiast tego wyodrębnij
folders-turn-on = Włącz
folders-offer-note = „Zamiast tego wyodrębnij” umieszcza w folderze kopię archiwum: zajmuje ona miejsce na dysku, a polecenie Zamknij ją usuwa.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Najpierw trzeba ponownie uruchomić system Windows
folders-no-projfs-restart = Funkcja Windows Projected File System jest włączona i zacznie pokazywać archiwa jako foldery po ponownym uruchomieniu systemu Windows. Zamiast tego BeeZip może wyodrębnić kopię { $name } do folderu.
folders-no-projfs-declined-title = Funkcja Windows Projected File System nie została włączona
folders-no-projfs-declined = System Windows nie otrzymał zgody na jej włączenie. Zamiast tego BeeZip może wyodrębnić kopię { $name } do folderu.
folders-no-projfs-unsupported-title = Ta wersja systemu Windows nie może pokazywać archiwów jako folderów
folders-no-projfs-unsupported = Funkcja Windows Projected File System nie jest tu dostępna. Zamiast tego BeeZip może wyodrębnić kopię { $name } do folderu.
folders-no-projfs-failed-title = Nie można użyć funkcji Windows Projected File System
folders-no-projfs-failed = Zamiast tego BeeZip może wyodrębnić kopię { $name } do folderu.
folders-copy-note = Kopia zajmuje miejsce na dysku, a polecenie Zamknij ją usuwa.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = archiwum
folders-move-title = Przenieś pliki z { $name } do
folders-close-question = Zamknąć { $name }?
folders-keep = Zachowaj
folders-put = Umieść w archiwum
folders-move = Przenieś…
folders-your-files = Twoje pliki
folders-more = i jeszcze { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] „Zachowaj” umieszcza go w folderze „{ $folder }” obok tego folderu. „Przenieś…” umieszcza go w wybranym folderze.
    [few] „Zachowaj” umieszcza je w folderze „{ $folder }” obok tego folderu. „Przenieś…” umieszcza je w wybranym folderze.
    [many] „Zachowaj” umieszcza je w folderze „{ $folder }” obok tego folderu. „Przenieś…” umieszcza je w wybranym folderze.
   *[other] „Zachowaj” umieszcza je w folderze „{ $folder }” obok tego folderu. „Przenieś…” umieszcza je w wybranym folderze.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] „Umieść w archiwum” umieszcza go w { $archive } i usuwa z niego to, czego nie ma już w folderze.
        [few] „Umieść w archiwum” umieszcza je w { $archive } i usuwa z niego to, czego nie ma już w folderze.
        [many] „Umieść w archiwum” umieszcza je w { $archive } i usuwa z niego to, czego nie ma już w folderze.
       *[other] „Umieść w archiwum” umieszcza je w { $archive } i usuwa z niego to, czego nie ma już w folderze.
    }
   *[no] { $count ->
        [one] „Umieść w archiwum” umieszcza go w { $archive }.
        [few] „Umieść w archiwum” umieszcza je w { $archive }.
        [many] „Umieść w archiwum” umieszcza je w { $archive }.
       *[other] „Umieść w archiwum” umieszcza je w { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Pozostaw puste, aby nie ustawiać hasła.
password-hide = Ukryj hasło
password-show = Pokaż hasło
password-suggest = Zaproponuj hasło
password-suggest-hint = Sześć losowych słów: około 77 bitów
password-cost = Koszt odgadywania
password-cost-standard = Standardowy: otwieranie trwa około 0,3 s i wymaga 1 GB pamięci
password-cost-strong = Wysoki: otwieranie trwa około 1 s i wymaga 2 GB pamięci
filter-certificates = Certyfikaty
filter-certificates-with-keys = Certyfikaty z kluczami
recipients-pick-title = Szyfruj za pomocą certyfikatów
recipients-label = Osoby i klucze
recipients-hint = Szyfruj kluczem publicznym lub certyfikatem innej osoby: otworzy ona archiwum swoim kluczem prywatnym.
recipients-chips = Zaszyfrowane dla
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… lub age1pq1… albo nazwa kontaktu
recipients-input = Klucz publiczny lub kontakt
recipients-add-contact = Dodaj kontakt
recipients-add-contact-option = Dodaj kontakt…
recipients-add-certificate = Dodaj certyfikat
recipients-add-certificate-option = Dodaj certyfikat…
certificate-file = Plik certyfikatu…
protection-recovery-key = Utwórz klucz odzyskiwania: 48 cyfr, które otworzą archiwum, gdy wszystko inne zawiedzie (wyświetlany tylko raz)
protection-this-pc = Pozwól temu komputerowi otwierać archiwum za pomocą klucza w module TPM, który nigdy go nie opuszcza
protection-pin = PIN dla sposobu „Ten komputer”
protection-pin-placeholder = PIN (opcjonalnie)
protection-pin-hint = Moduł TPM chroni PIN przed odgadywaniem. Bez PIN-u każdy, kto zaloguje się na tym komputerze jako Ty, może otworzyć archiwum.
protection-security-key = Pozwól otwierać archiwum kluczem zabezpieczeń: system Windows poprosi o dotknięcie
protection-windows-hello = Pozwól otwierać archiwum za pomocą Windows Hello: twarz, odcisk palca lub PIN, tylko na tym komputerze
sign-with-pick-title = Podpisz za pomocą pliku certyfikatu
sign-with = Podpisz za pomocą
sign-with-hint = Podpis pokazuje, kto utworzył archiwum i że nic się w nim od tego czasu nie zmieniło.
sign-with-chips = Podpisane za pomocą
sign-with-none = Brak kluczy podpisywania: utwórz klucz w Ustawieniach
sign-with-dont = Nie podpisuj
sign-with-add = Dodaj podpisującego…

job-reading-who-can-open = Odczytywanie sposobów otwarcia { $name }
job-removing-way = Usuwanie sposobu otwarcia z { $name }
job-adding-ways = Dodawanie sposobów otwarcia do { $name }
job-new-key = Tworzenie nowego klucza dla { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Utwórz nowy klucz
new-key-description = Każdy plik zostanie ponownie zabezpieczony nowym kluczem, a każdy sposób otwarcia zostanie odbudowany, więc nikt, kto zachował stary klucz, nie otworzy późniejszych wersji.
new-key-recipients = Odbudować sposoby otwarcia tych osób? Archiwum podaje, kim one są, ale każdy, kto miał jego klucz, mógł to zmienić: sprawdź każdy klucz i certyfikat.
new-key-recipients-list = Odbiorcy
new-key-recipient-own = { $way }, Twój klucz { $name }
new-key-recipient-contact = { $way }, Twój kontakt { $name }
new-key-certificate = Znany jest tu tylko podmiot certyfikatu, tak jak podaje go archiwum: zanim odbudujesz ten sposób otwarcia, sprawdź to u właściciela certyfikatu.
new-key-password-hint = { $count ->
    [one] Wpisz ponownie hasło archiwum lub nowe hasło: starego nie można odczytać. Pozostaw puste, aby usunąć hasło.
    [few] Wpisz ponownie hasło archiwum lub nowe hasło: starego nie można odczytać. Archiwum ma { $count } hasła; nowy klucz będzie miał jedno. Pozostaw puste, aby usunąć hasło.
    [many] Wpisz ponownie hasło archiwum lub nowe hasło: starego nie można odczytać. Archiwum ma { $count } haseł; nowy klucz będzie miał jedno. Pozostaw puste, aby usunąć hasło.
   *[other] Wpisz ponownie hasło archiwum lub nowe hasło: starego nie można odczytać. Archiwum ma { $count } hasła; nowy klucz będzie miał jedno. Pozostaw puste, aby usunąć hasło.
}
new-key-recovery-key = Klucz odzyskiwania zostanie zastąpiony nowym, wyświetlonym jeden raz: stary przestanie działać.
new-key-security-key = Każdy klucz zabezpieczeń wymaga dotknięcia.
new-key-windows-hello = Windows Hello poprosi o twarz, odcisk palca lub PIN.
new-key-this-pc = Sposób „Ten komputer” może poprosić o PIN.
new-key-keep-portable = Zachowaj co najmniej jeden sposób otwarcia, który działa na innym komputerze.
who-remove-question = Usunąć „{ $way }” z { $name }?
who-remove-body = Ten sposób nie będzie już otwierał archiwum. Ktoś, kto otworzył je wcześniej, mógł zachować jego klucz: nowy klucz odetnie mu dostęp do późniejszych wersji.
remove = Usuń
who-title = Kto może otworzyć { $name }
who-new-key-hint = Zabezpiecz wszystko nowym kluczem
who-new-key = Nowy klucz…
who-add-to-archive = Dodaj do archiwum
who-add-way = Dodaj sposób otwarcia…
who-reading = Odczytywanie…
who-ways = Sposoby otwarcia
who-your-key = (Twój klucz { $name })
who-contact = (kontakt { $name })
who-this-pc-only = Tylko na tym komputerze.
who-post-quantum = Postkwantowy.
who-classic = Klasyczny: komputer kwantowy mógłby go złamać.
who-last-stays = Ostatni sposób otwarcia działający na innym komputerze musi zostać
who-resists-quantum = Odporne na komputery kwantowe: każdy sposób otwarcia jest postkwantowy.
who-doesnt-resist-quantum = Nieodporne na komputery kwantowe: niektóre sposoby otwarcia używają klasycznych kluczy.
who-removing-note = Usunięcie sposobu otwarcia nie cofa dostępu: ktoś, kto otworzył archiwum wcześniej, mógł zachować jego klucz. Nowy klucz odetnie mu dostęp do późniejszych wersji.
who-add-password = Dodaj hasło
who-add-password-hint = Pozostaw puste, aby nie dodawać hasła.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Użyj klucza zabezpieczeń lub Windows Hello
unlock-use-this-pc = Użyj sposobu „Ten komputer” lub swojego certyfikatu
unlock-use-certificate = Użyj swojego certyfikatu
unlock-use-key = Użyj swojego klucza
unlock-use-password = Użyj hasła
unlock-use-recovery-key = Użyj klucza odzyskiwania
unlock-note-security-key = System Windows poprosi o dotknięcie, PIN lub twarz.
unlock-note-pin = System Windows może poprosić o PIN.
unlock-with-this-pc = Odblokuj sposobem „Ten komputer”
unlock-pin-warning = Po kilku błędnych kodach PIN system Windows blokuje moduł TPM na kilka godzin. Jeśli nie masz pewności, otwórz archiwum w inny sposób.
unlock = Odblokuj
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: archiwum jest zaszyfrowane.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Nie udało się otworzyć archiwum: { $reason }
unlock-failed = Nie udało się otworzyć archiwum. Spróbuj ponownie lub użyj innego sposobu otwarcia.
unlock-recovery-key-hint = 48 cyfr w 8 grupach po 6.
unlock-here = Na tym komputerze
unlock-elsewhere = Inne sposoby otwarcia
unlock-not-here = { $way }: nie na tym komputerze
unlock-this-job = BeeZip używa tego, co wpiszesz, tylko do tego zadania i nigdy tego nie zapisuje.

job-signing = Podpisywanie { $name }
job-removing-signatures = Usuwanie podpisów z { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Klucz odzyskiwania BeeZip dla { $name }
recovery-key-sheet-opens = Otwiera { $path }, gdy zawiodą wszystkie inne sposoby otwarcia.
recovery-key-sheet-keep-away = Każdy, kto go ma, może otworzyć archiwum: przechowuj go w bezpiecznym miejscu, z dala od archiwum.
recovery-key-sheet-keep = Każdy, kto go ma, może otworzyć archiwum: przechowuj go w bezpiecznym miejscu.
recovery-key-copied = Skopiowano. Wklej go w bezpieczne miejsce, zanim skopiujesz coś innego.
recovery-key-no-clipboard = Nie można uzyskać dostępu do schowka. Zaznacz klucz i skopiuj go.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = Klucz odzyskiwania { $name }.txt
recovery-key-saved = Zapisano w { $path }. Przechowuj ten plik w innym miejscu niż archiwum.
recovery-key-saving = Zapisywanie klucza odzyskiwania
recovery-key-printed = Wysłano do drukarki. Przechowuj wydruk w bezpiecznym miejscu.
recovery-key-title = Twój klucz odzyskiwania
recovery-key-description = Otwiera { $name }, gdy zawiodą wszystkie inne sposoby otwarcia. BeeZip pokazuje go tylko ten jeden raz i go nie przechowuje.
recovery-key-copy = Kopiuj
recovery-key-save = Zapisz…
recovery-key-print = Drukuj…
recovery-key-keep-hint = Każdy, kto go ma, może otworzyć archiwum. Przechowuj go z dala od archiwum: na papierze lub w menedżerze haseł.
recovery-key-noted = Klucz jest zapisany

## Signing a .bhive.

sign-title = Podpisz { $name }
sign-description = Podpis pokazuje, kto utworzył zawartość i że nic się od tego czasu nie zmieniło. Zmiana tego, kto może otworzyć archiwum, zachowuje podpisy; zmiana jego plików je usuwa.
sign = Podpisz
sign-its-signatures = Podpisy archiwum
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Usuń podpis: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Twoje klucze, które już je podpisały: { $names }.

job-adding-contact = Dodawanie { $name } do kontaktów

## A .bhive's signatures.

signature-status-valid = Prawidłowy
signature-status-changed = Niezgodny: archiwum zmieniło się po podpisaniu
signature-status-unknown-algorithm = Nie można sprawdzić: algorytm, którego BeeZip nie zna
signature-status-not-checked = Nie można sprawdzić
contact-added = Dodano kontakt { $name }
contact-added-body = Od teraz podpisy tej osoby pokazują jej nazwę.
contact-adding = Dodawanie kontaktu
contact-name = Nazwa kontaktu
contact-name-placeholder = Imię i nazwisko lub nazwa
contact-add = Dodaj do kontaktów
signature-check-certificate = System nie ufa temu certyfikatowi. Zanim dodasz tę osobę, sprawdź z nią odcisk palca certyfikatu, { $fingerprint }, telefonicznie lub osobiście.
signature-check-fingerprint = Zanim dodasz tę osobę, sprawdź z nią odcisk palca, telefonicznie lub osobiście.
signatures-title = Podpisy archiwum { $name }
signature-signed-by = Podpisane przez
signature-certificate-for = Certyfikat dla
signature-as-certificate-says = { $subject }, według certyfikatu
signature-status = Stan
signature-known = Znany
signature-not-known = Nie: to nie jest Twój klucz, klucz kontaktu ani certyfikat zaufany przez system
signature-fingerprint = Odcisk palca
signature-certificate-fingerprint = Odcisk palca certyfikatu
signature-issued-by = Wystawiony przez
signature-algorithm = Algorytm
signature-algorithm-post-quantum = { $name }, postkwantowy
signature-signed-at = Data podpisania
signature-claimed = { $time }, według podpisującego: niepotwierdzone
signature-note = Uwaga
# { $note } comes from the engine, in English.
signature-cant-add = Nie można dodać go do kontaktów: { $note }.
signature-untrusted = System nie ufa temu certyfikatowi. Sprawdź odcisk palca z podpisującym, zanim zaufasz podpisanej zawartości.
signature = Podpis
signature-line-certificate-for = certyfikat dla { $subject }
signature-details = Szczegóły…

job-adding-recovery-data = Dodawanie danych odzyskiwania do { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Archiwum { $name } wygląda na uszkodzone. Dane odzyskiwania mogą je naprawić.
damage-looks-because = Archiwum { $name } wygląda na uszkodzone: { $message }. Dane odzyskiwania mogą je naprawić.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = To, czego nie można naprawić, zostanie utracone: { $message }.
damage-reads-in-full = Każdy element nadal daje się odczytać w całości.
damage-uncovered = Archiwum { $name } jest uszkodzone w miejscu, którego nie obejmują dane odzyskiwania.
damage-uncovered-because = Archiwum { $name } jest uszkodzone w miejscu, którego nie obejmują dane odzyskiwania: { $message }.
damage = Uszkodzenia
repair-button = Napraw…
damage-has-recovery-data = Archiwum ma dane odzyskiwania, które mogą je naprawić.
recovery-remove-question = Usunąć dane odzyskiwania z { $name }?
recovery-remove-body = BeeZip zapisze archiwum ponownie bez nich, tak jak podczas kompaktowania. Funkcja Napraw nie będzie potem mogła naprawiać jego uszkodzeń.
recovery-none = Brak
recovery-add-button = Dodaj dane odzyskiwania…
recovery-remove-hint = Zapisz archiwum ponownie bez danych odzyskiwania
recovery-remove-button = Usuń…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Dane odzyskiwania { $mends }; { $before } → { $after }.
recovery-added = Dodano dane odzyskiwania do { $name }
recovery-add-title = Dodaj dane odzyskiwania do { $name }
recovery-add-description = Dane odzyskiwania pozwalają funkcji Napraw odbudować uszkodzone części archiwum bajt po bajcie. Są dodawane na końcu pliku, więc nie wymagają hasła, zachowują podpisy i nie tworzą nowej wersji.
recovery-adding = Dodawanie…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Archiwum ma już dane odzyskiwania: { $line }. Nowe dane obejmą całe archiwum; obecne pozostaną do czasu skompaktowania archiwum.
recovery-amount = Ilość
recovery-amount-hint = Część rozmiaru archiwum. Większa ilość naprawia więcej uszkodzeń i tyle samo dodaje do pliku.

## Repairing a damaged .bhive.

repair-no-file = Wybierz plik do zapisania.
repair-same-file = Wybierz inny plik lub napraw archiwum w tym samym pliku.
repair-lost = { $count ->
    [one] { $count } część miała więcej uszkodzeń, niż naprawiają dane odzyskiwania, i pozostała bez zmian: plików, których bajty tam leżą, nie można odczytać.
    [few] { $count } części miały więcej uszkodzeń, niż naprawiają dane odzyskiwania, i pozostały bez zmian: plików, których bajty tam leżą, nie można odczytać.
    [many] { $count } części miało więcej uszkodzeń, niż naprawiają dane odzyskiwania, i pozostało bez zmian: plików, których bajty tam leżą, nie można odczytać.
   *[other] { $count } części miało więcej uszkodzeń, niż naprawiają dane odzyskiwania, i pozostało bez zmian: plików, których bajty tam leżą, nie można odczytać.
}
repair-cut-short = Edycja archiwum została wcześniej przerwana: naprawione archiwum przycięto do wersji { $version }, ostatniej kompletnej ({ $before } → { $after }).
repair-nothing-mended = Niczego w { $name } nie dało się naprawić.
repair-nothing-needed = Nic w { $name } nie wymagało naprawy.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Odbudowano { $rebuilt }, bajt po bajcie.
repair-mended-where-it-is = Archiwum { $name } zostało naprawione w tym samym pliku.
repair-title = Napraw { $name }
repair-showing = Wyświetlanie naprawionego archiwum
repair-open-it = Otwórz je
repair-mended-archive-label = Naprawione archiwum:
repair-description = BeeZip sprawdza archiwum na podstawie danych odzyskiwania i odbudowuje uszkodzone części bajt po bajcie.
repair-repairing = Naprawianie…
repair = Napraw
repair-mended-archive = Naprawione archiwum
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Obok, jako { $name }
repair-to-file = Do innego pliku
repair-the-mended-archive = Naprawione archiwum
repair-in-place = Zastępując { $name }, w tym samym pliku
repair-failing-disk = Na dysku, który ulega awarii, bezpieczniej jest zapisać nowy plik w innym miejscu.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Anulowano. Pliki, których zapisywanie się rozpoczęło, zostały usunięte.
job-cancelled = Anulowano.
# A line in a job's copied log.
job-log-warning = Ostrzeżenie: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Zmieniono by { $count } element w { $name }
    [few] Zmieniono by { $count } elementy w { $name }
    [many] Zmieniono by { $count } elementów w { $name }
   *[other] Zmieniono by { $count } elementu w { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] dodano { $count } plik
    [few] dodano { $count } pliki
    [many] dodano { $count } plików
   *[other] dodano { $count } pliku
}
edit-replaced = { $count ->
    [one] zamieniono { $count } element
    [few] zamieniono { $count } elementy
    [many] zamieniono { $count } elementów
   *[other] zamieniono { $count } elementu
}
edit-removed = { $count ->
    [one] usunięto { $count } element
    [few] usunięto { $count } elementy
    [many] usunięto { $count } elementów
   *[other] usunięto { $count } elementu
}
edit-renamed = { $count ->
    [one] zmieniono nazwę { $count } elementu
    [few] zmieniono nazwy { $count } elementów
    [many] zmieniono nazwy { $count } elementów
   *[other] zmieniono nazwy { $count } elementu
}
# The last part was added files.
edit-done-to = { $parts } do { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } w { $name }
# The last part was removed entries.
edit-done-from = { $parts } z { $name }
edit-nothing = Bez zmian w { $name }
edit-unchanged = { $count ->
    [one] { $count } plik bez zmian
    [few] { $count } pliki bez zmian
    [many] { $count } plików bez zmian
   *[other] { $count } pliku bez zmian
}
edit-in-place = zapisano w tym samym pliku
edit-copied = { $count ->
    [one] { $count } element skopiowany bez zmian
    [few] { $count } elementy skopiowane bez zmian
    [many] { $count } elementów skopiowanych bez zmian
   *[other] { $count } elementu skopiowanego bez zmian
}
edit-recompressed = { $count ->
    [one] { $count } element skompresowany ponownie
    [few] { $count } elementy skompresowane ponownie
    [many] { $count } elementów skompresowanych ponownie
   *[other] { $count } elementu skompresowanego ponownie
}
edit-skipped = { $count ->
    [one] { $count } plik pominięty
    [few] { $count } pliki pominięte
    [many] { $count } plików pominiętych
   *[other] { $count } pliku pominiętego
}
edit-unencrypted = { $count ->
    [one] { $count } nowy plik bez szyfrowania
    [few] { $count } nowe pliki bez szyfrowania
    [many] { $count } nowych plików bez szyfrowania
   *[other] { $count } nowego pliku bez szyfrowania
}
summary-volumes = { $count ->
    [one] { $count } wolumin
    [few] { $count } woluminy
    [many] { $count } woluminów
   *[other] { $count } woluminu
}
summary-extract-would = { $count ->
    [one] Wyodrębniono by { $count } element do { $dest }
    [few] Wyodrębniono by { $count } elementy do { $dest }
    [many] Wyodrębniono by { $count } elementów do { $dest }
   *[other] Wyodrębniono by { $count } elementu do { $dest }
}
summary-skipped = pominięto: { $count }
summary-renamed = zmieniono nazwę: { $count }
summary-extracted = { $count ->
    [one] Wyodrębniono { $count } plik, { $size }, do { $dest }
    [few] Wyodrębniono { $count } pliki, { $size }, do { $dest }
    [many] Wyodrębniono { $count } plików, { $size }, do { $dest }
   *[other] Wyodrębniono { $count } pliku, { $size }, do { $dest }
}
summary-create-would = { $count ->
    [one] Dodano by { $count } element
    [few] Dodano by { $count } elementy
    [many] Dodano by { $count } elementów
   *[other] Dodano by { $count } elementu
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Zapisano { $what }: { $count } plik, { $before } skompresowano do { $after } ({ $ratio })
    [few] Zapisano { $what }: { $count } pliki, { $before } skompresowano do { $after } ({ $ratio })
    [many] Zapisano { $what }: { $count } plików, { $before } skompresowano do { $after } ({ $ratio })
   *[other] Zapisano { $what }: { $count } pliku, { $before } skompresowano do { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } element jest poprawny (odczytano { $size })
    [few] Wszystkie { $count } elementy są poprawne (odczytano { $size })
    [many] Wszystkie elementy ({ $count }) są poprawne (odczytano { $size })
   *[other] Wszystkie elementy ({ $count }) są poprawne (odczytano { $size })
}
summary-versions = { $count ->
    [one] { $count } wersja
    [few] { $count } wersje
    [many] { $count } wersji
   *[other] { $count } wersji
}
summary-versions-cut-short = { $count ->
    [one] { $count } wersja; ostatnia edycja została przerwana
    [few] { $count } wersje; ostatnia edycja została przerwana
    [many] { $count } wersji; ostatnia edycja została przerwana
   *[other] { $count } wersji; ostatnia edycja została przerwana
}
summary-compacted = { $count ->
    [one] Skompaktowano { $name }, zachowując { $count } wersję
    [few] Skompaktowano { $name }, zachowując { $count } wersje
    [many] Skompaktowano { $name }, zachowując { $count } wersji
   *[other] Skompaktowano { $name }, zachowując { $count } wersji
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Dodano do { $name } dane odzyskiwania, które { $mends }
summary-convert-would = { $count ->
    [one] Zapisano by { $count } element
    [few] Zapisano by { $count } elementy
    [many] Zapisano by { $count } elementów
   *[other] Zapisano by { $count } elementu
}
summary-converted = { $count ->
    [one] Zapisano { $what }: { $count } plik, { $before } → { $after }
    [few] Zapisano { $what }: { $count } pliki, { $before } → { $after }
    [many] Zapisano { $what }: { $count } plików, { $before } → { $after }
   *[other] Zapisano { $what }: { $count } pliku, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; pominięto { $count } element, którego nowy format nie obsługuje
    [few] { $text }; pominięto { $count } elementy, których nowy format nie obsługuje
    [many] { $text }; pominięto { $count } elementów, których nowy format nie obsługuje
   *[other] { $text }; pominięto { $count } elementu, którego nowy format nie obsługuje
}
summary-opened = Otwarto { $path }
summary-wrote = Zapisano { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } sposób otwarcia, postkwantowy
        [few] { $count } sposoby otwarcia, wszystkie postkwantowe
        [many] { $count } sposobów otwarcia, wszystkie postkwantowe
       *[other] { $count } sposobu otwarcia, wszystkie postkwantowe
    }
    [some] { $count ->
        [one] { $count } sposób otwarcia, klasyczny
        [few] { $count } sposoby otwarcia, niektóre klasyczne
        [many] { $count } sposobów otwarcia, niektóre klasyczne
       *[other] { $count } sposobu otwarcia, niektóre klasyczne
    }
   *[none] { $count ->
        [one] { $count } sposób otwarcia
        [few] { $count } sposoby otwarcia
        [many] { $count } sposobów otwarcia
       *[other] { $count } sposobu otwarcia
    }
}
summary-signatures = { $count ->
    [0] Teraz brak podpisów
    [one] Teraz { $count } podpis
    [few] Teraz { $count } podpisy
    [many] Teraz { $count } podpisów
   *[other] Teraz { $count } podpisu
}
summary-folders = { $count ->
    [one] { $count } otwarty folder
    [few] { $count } otwarte foldery
    [many] { $count } otwartych folderów
   *[other] { $count } otwartego folderu
}
summary-projfs-on = Funkcja Windows Projected File System: włączona
summary-projfs-off = Funkcja Windows Projected File System: wyłączona
summary-projfs-restart_needed = Funkcja Windows Projected File System: włączona po ponownym uruchomieniu systemu Windows
summary-projfs-unsupported = Funkcja Windows Projected File System: niedostępna na tym komputerze
summary-enabled-on = Włączono funkcję Windows Projected File System
summary-enabled-restart_needed = Włączono funkcję Windows Projected File System: zacznie działać po ponownym uruchomieniu systemu Windows
summary-enabled-declined = Funkcja Windows Projected File System nie została włączona: system Windows nie otrzymał zgody
summary-key-made = Utworzono { $name } ({ $fingerprint })
summary-key-added = Dodano { $name } ({ $fingerprint })
summary-key-deleted = Usunięto { $name }
summary-key-exported = Wyeksportowano klucz
summary-keys = { $count ->
    [one] { $count } klucz
    [few] { $count } klucze
    [many] { $count } kluczy
   *[other] { $count } klucza
}
summary-certificates = { $count ->
    [one] { $count } certyfikat
    [few] { $count } certyfikaty
    [many] { $count } certyfikatów
   *[other] { $count } certyfikatu
}
job-no-clipboard = Nie można uzyskać dostępu do schowka
job-no-clipboard-body = Zamiast tego zaznacz tekst zadania i skopiuj go.
job-copy-hint = Kopiuj tytuł, wynik i dziennik zadania
job-copied = Skopiowano
job-progress-bytes = { $done } z { $total }
job-progress-entries = { $count ->
    [one] { $done } z { $count } elementu
    [few] { $done } z { $count } elementów
    [many] { $done } z { $count } elementów
   *[other] { $done } z { $count } elementu
}
job-progress-entries-done = { $count ->
    [one] { $count } element
    [few] { $count } elementy
    [many] { $count } elementów
   *[other] { $count } elementu
}
job-not-done = Nie wykonano
job-hide-log = Ukryj dziennik
job-log = Dziennik ({ $count })
job-show-report = Pokaż raport
job-log-label = { $title }: dziennik
job-log-more = { $count ->
    [one] Jeszcze { $count } wiersz: polecenie Kopiuj kopiuje cały dziennik.
    [few] Jeszcze { $count } wiersze: polecenie Kopiuj kopiuje cały dziennik.
    [many] Jeszcze { $count } wierszy: polecenie Kopiuj kopiuje cały dziennik.
   *[other] Jeszcze { $count } wiersza: polecenie Kopiuj kopiuje cały dziennik.
}
jobs-none = Brak zadań
jobs-finished = { $count ->
    [one] { $count } zakończone zadanie
    [few] { $count } zakończone zadania
    [many] { $count } zakończonych zadań
   *[other] { $count } zakończonego zadania
}
jobs-running = { $count ->
    [one] { $count } trwające zadanie
    [few] { $count } trwające zadania
    [many] { $count } trwających zadań
   *[other] { $count } trwającego zadania
}
jobs = Zadania
jobs-resize = Zmień rozmiar panelu zadań
jobs-clear = Wyczyść zakończone
jobs-hide = Ukryj
jobs-show = Pokaż
jobs-list = Lista zadań

## The report of an extraction that met unsafe entries.

report-title = Elementy, których nie wyodrębniono w zapisanej postaci
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Pominięte ({ $count })
report-renamed = Ze zmienioną nazwą ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = zapisano jako
report-empty = Raport jest pusty.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Niczego nie zapisano. To, czego nie da się naprawić, jest utracone; wyodrębnianie nadal wydobywa każdy plik, do którego nie sięgają uszkodzenia.
job-window-not-extracted = Nie wyodrębniono: archiwum zmieniło się po podpisaniu.
job-window-changed-title = Archiwum { $name } zmieniło się po podpisaniu
job-window-dont-extract = Nie wyodrębniaj
job-window-extract-anyway = Wyodrębnij mimo to
job-window-changed-warning = To, co wyodrębnisz, może nie być tym, co utworzył podpisujący.
job-window-already-there = { $name } już istnieje
job-window-skip = Pomiń
job-window-keep-both = Zachowaj oba
job-window-replace = Zamień
job-window-add-to-it = Dodaj do niego
job-window-add-to-it-hint = „Dodaj do niego” dodaje pliki do istniejącego archiwum i pyta o te, które już w nim są.
job-window-keep-both-hint = „Zachowaj oba” zapisuje { $name } obok niego.
# How long a job has left: "2 min left".
job-time-left = Pozostało: { $time }
job-window-open-folder = Otwórz folder
job-window-skipped = Pominięto: archiwum pozostało bez zmian.
job-window-done = Gotowe
job-window-cancelled = Anulowano
job-window-failed = { $title }: niepowodzenie
job-window-some-failed = Gotowe, niepowodzenia: { $failed } z { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } z { $count }
job-window-results = Wyniki

## Password and overwrite prompts.

password-needed = Wymagane hasło
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: element „{ $name }” jest zaszyfrowany.
password-this-job = BeeZip używa go tylko do tego zadania i nigdy go nie zapisuje.
overwrite-Replace = Zamień
overwrite-ReplaceAll = Zamień wszystkie
overwrite-Skip = Pomiń
overwrite-SkipAll = Pomiń wszystkie
overwrite-Rename = Zachowaj oba
overwrite-already-in = Element { $name } już jest w { $archive }
overwrite-exists = Plik o tej nazwie już istnieje
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Zamień” umieszcza nowy plik w miejscu starego; „Zachowaj oba” dodaje go pod nową nazwą, na przykład „nazwa (1).txt”.
overwrite-extracting-hint = „Zachowaj oba” wyodrębnia go pod nową nazwą, na przykład „nazwa (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = wszystkie
bench-cell-all-threads = { $cell }, wszystkie wątki
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } wątek
    [few] { $cell }, { $count } wątki
    [many] { $cell }, { $count } wątków
   *[other] { $cell }, { $count } wątku
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Pokazywana szybkość
bench-compression-speed = Szybkość kompresji
bench-decompression-speed = Szybkość dekompresji
bench-codecs = Kodeki
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 wątek · ■ kilka wątków · ◆ wszystkie wątki
bench-empty = Każda komórka pojawi się tutaj po zakończeniu.
bench-axis-compression = Szybkość kompresji, MB/s (skala logarytmiczna)
bench-axis-decompression = Szybkość dekompresji, MB/s (skala logarytmiczna)
bench-axis-size = Rozmiar po kompresji (mniejszy jest wyżej)
bench-tip-size = { $percent } rozmiaru ({ $size })
bench-tip-compressing = Kompresja: { $speed }, { $memory } pamięci
bench-tip-decompressing = Dekompresja: { $speed }, { $memory } pamięci
bench-results = Wyniki testu wydajności
bench-codec = Kodek
bench-compressing = Kompresja
bench-decompressing = Dekompresja
bench-memory-compressing = Pamięć przy kompresji
bench-memory-decompressing = Pamięć przy dekompresji
bench-time = Czas
# { $error } comes from the engine, in English.
bench-cell-failed = Niepowodzenie: { $error }
bench-grid-default = Popularne kodeki i poziomy (około 10 sekund)
bench-grid-full = Każdy kodek na każdym poziomie (kilka minut)
bench-grid-threads = zstd i xz na 1, 4 i wszystkich wątkach (64 MB, około minuty)
bench = Test wydajności
bench-pick-title = Test wydajności na pliku
bench-description = Każdy kodek kompresuje i dekompresuje próbkę w pamięci. Nic nie jest zapisywane.
bench-sample = Próbka
bench-sample-own = Własna próbka BeeZip: 8 MB tekstu, JSON, kodu, tabel binarnych i losowych bajtów
bench-sample-file = Plik, odczytany jako 16 fragmentów z całej jego długości
bench-file = Plik
bench-cells-label = Komórki
bench-cancelled = { $cells ->
    [one] Anulowano po { $cells } komórce, { $secs } s.
    [few] Anulowano po { $cells } komórkach, { $secs } s.
    [many] Anulowano po { $cells } komórkach, { $secs } s.
   *[other] Anulowano po { $cells } komórki, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } komórka w { $secs } s; procesory logiczne: { $cpus }.
    [few] { $cells } komórki w { $secs } s; procesory logiczne: { $cpus }.
    [many] { $cells } komórek w { $secs } s; procesory logiczne: { $cpus }.
   *[other] { $cells } komórki w { $secs } s; procesory logiczne: { $cpus }.
}
bench-failed = Niepowodzenia: { $count }.
bench-cell-of = Komórka { $cell } z { $count }: { $current }
bench-preparing = Przygotowywanie próbki…

## About BeeZip, and the update banner.

about-notices-failed = Nie można załadować informacji o licencjach. Plik THIRD_PARTY_NOTICES.md znajduje się obok BeeZip.exe.
about-loading = Ładowanie…
about-checking = Sprawdzanie…
about-up-to-date = BeeZip { $version } to najnowsza wersja.
about-available-download = Dostępna jest wersja BeeZip { $version }: baner pod kartami pozwala ją pobrać.
about-available-install = Dostępna jest wersja BeeZip { $version }: baner pod kartami pozwala ją zainstalować.
about-store = Microsoft Store aktualizuje tę kopię BeeZip.
about-check = Sprawdź aktualizacje
about-update-check = Sprawdzanie aktualizacji
about-title = Informacje o BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, kompilacja { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, kompilacja { $profile }, commit { $commit }.
about-license = Licencja MIT lub Apache-2.0, do wyboru.
about-formats = Formaty
about-read = Odczyt
about-encrypt = Szyfrowanie
about-codecs = Kodeki: { $codecs }. Każdy format można podzielić na woluminy („a.zip.001”…), a archiwum wieloczęściowe otwiera się od dowolnej części.
about-notices = Informacje o oprogramowaniu innych firm
update-downloading-share = Pobieranie… { $share }
update-downloading = Pobieranie…
update-waiting = { $count ->
    [one] Oczekiwanie na zakończenie zadania…
    [few] Oczekiwanie na zakończenie { $count } zadań…
    [many] Oczekiwanie na zakończenie { $count } zadań…
   *[other] Oczekiwanie na zakończenie { $count } zadania…
}
update-installing = Instalowanie; BeeZip uruchomi się ponownie…
update-available = Dostępna jest wersja BeeZip { $version }.
update-whats-new = Co nowego
update-download = Pobierz
update-when-jobs-finish = Aktualizuj po zakończeniu zadań
update-and-restart = Aktualizuj i uruchom ponownie

## Copy as CLI.

cli-no-clipboard = Nie można uzyskać dostępu do schowka. Zaznacz powyższy wiersz i skopiuj go.
cli-copy-hint = Kopiuj polecenie beezip, które robi to samo
cli-copy = Kopiuj jako CLI
cli-password-left-out = Hasło jest pominięte; polecenie o nie zapyta.

## The preview pane.

preview-too-big = Ten obraz ma ponad 16 MB, więc jest za duży na podgląd. Wyodrębnij go, aby go otworzyć.
preview-cancelled = Podgląd został anulowany.
preview-first-64k = Wyświetlane są pierwsze 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Niektóre bajty nie są w UTF-8 i są wyświetlane jako �.
preview-load-more = Załaduj więcej
preview-sha256-no-clipboard = Zamiast tego zaznacz SHA-256 i skopiuj go.
preview-copy-sha256 = Kopiuj SHA-256
preview-copy-sha256-hint = Kopiuj SHA-256 pliku
preview-select = Zaznacz plik, aby wyświetlić jego podgląd.
preview-solid = To archiwum jest ciągłe: podgląd pliku wymaga zdekodowania wszystkiego, co jest zapisane przed nim w jego bloku, a to może chwilę potrwać.
preview-files = Podgląd plików

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Polecenia
palette-placeholder = Wpisz polecenie lub akcję…
palette-no-match = Żadne polecenie nie pasuje.
# The list of what matches what was typed, for screen readers.
palette-matches = Sugestie
form-no-arguments = To polecenie nie przyjmuje argumentów.
form-choose = Wybierz…
form-default = Domyślne
form-one-per-line = Jeden w wierszu

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (kliknij dwukrotnie, aby przywrócić domyślną szerokość)
splitter-hint-height = { $label } (kliknij dwukrotnie, aby przywrócić domyślną wysokość)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Otwiera archiwa, postkwantowy (age1pq1…)
key-kind-classic = Otwiera archiwa, klasyczny (age1…), dla starszych narzędzi age
key-kind-signing = Podpisuje archiwa (bzsig1…)
key-kind-short-post-quantum = Otwiera archiwa, postkwantowy
key-kind-short-classic = Otwiera archiwa, klasyczny
key-kind-short-signing = Podpisuje archiwa
key-kind-short-certificate = Certyfikat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, wystawca: { $issuer }
contact-certificate-self = { $who }, z podpisem własnym
contact-certificate-until = { $text }, ważny do { $day }
contact-certificate-expired = { $text }, wygasł { $day }
keys-sealed-windows = Klucze prywatne są przechowywane w postaci zabezpieczonej przez system Windows dla Twojego konta i nigdy nie opuszczają tego komputera, chyba że utworzysz ich kopię zapasową.
keys-sealed-macos = Klucze prywatne są przechowywane w pęku kluczy logowania i nigdy nie opuszczają tego Maca, chyba że utworzysz ich kopię zapasową.
keys-sealed-other = Klucze prywatne są przechowywane w plikach, które możesz odczytać tylko Ty, tak jak robią to age i ssh.
keys-no-clipboard-body = Kliknij okno i spróbuj ponownie.
keys-backup-title = Kopia zapasowa: { $name }
keys-backup-description = Każdy, kto ma ten klucz, może otworzyć to, co on otwiera, lub podpisywać się jako Ty. Przechowuj go offline, w bezpiecznym miejscu.
keys-private-copied = Skopiowano klucz prywatny
keys-certificate-copied = Skopiowano certyfikat: { $name }
keys-public-copied = Skopiowano klucz publiczny: { $name }
keys-show-private-question = Pokazać klucz prywatny: { $name }?
keys-show-private-body = { $signing ->
    [yes] Każdy, kto go ma, może otworzyć to, co ten klucz otwiera, lub podpisywać się jako Ty.
   *[no] Każdy, kto go ma, może otworzyć to, co ten klucz otwiera.
}
keys-show-it = Pokaż go
keys-delete-own-signing = Nie będzie już można podpisywać się tym kluczem.
keys-delete-own = Archiwów, które otwiera tylko ten klucz, nie będzie już można otworzyć.
keys-delete-contact = Nie będzie proponowany przy tworzeniu archiwów.
keys-delete-question = Usunąć { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, dodano { $date }
# { $reason } comes from the system, in English.
keys-refused = Rozpoznaje podpisy tej osoby; nie można szyfrować dla niej archiwów: { $reason }
keys-copy-certificate = Kopiuj certyfikat: { $name }
keys-copy-public = Kopiuj klucz publiczny: { $name }
keys-copy-certificate-hint = Kopiuj certyfikat (PEM)
keys-copy-public-hint = Kopiuj klucz publiczny, aby go udostępnić
keys-backup-hint = Pokaż klucz prywatny, aby utworzyć kopię zapasową
keys-backup = Kopia zapasowa…
keys-delete-name = Usuń { $name }
keys-ready = Klucz { $name } jest gotowy
keys-ready-signing = Wybierz go w polu „Podpisz za pomocą”.
keys-ready-share = Udostępnij jego klucz publiczny, aby inni mogli szyfrować dla Ciebie.
keys-make = Utwórz klucz
keys-name-placeholder = Nazwa, na przykład Praca
keys-what-for = Do czego służy
keys-make-button = Utwórz
keys-add = Dodaj klucz lub certyfikat
filter-keys-certificates = Klucze i certyfikaty
keys-one-of-yours = { $name } to jeden z Twoich kluczy
keys-add-hint = Klucz publiczny (age1…, age1pq1…, bzsig1…) lub czyjś certyfikat (.cer, .crt, .der, .pem) staje się kontaktem; klucz prywatny staje się Twoim kluczem.
keys-whose = Czyj to klucz
keys-paste-instead = Zamiast tego wklej
keys-key = Klucz
keys-paste-placeholder = Wklej tutaj klucz lub certyfikat
keys-from-file = Z pliku…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Umożliwia szyfrowanie i podpisywanie
certificate-can-encrypt = Umożliwia szyfrowanie
certificate-can-sign = Umożliwia podpisywanie
certificate-cant = Nie można go użyć
certificate-key-software = klucz prywatny jest na tym komputerze
certificate-key-smart-card = klucz prywatny jest na karcie inteligentnej
certificate-key-tpm = klucz prywatny jest w module TPM
certificate-key-file = klucz prywatny jest w pliku
certificate-no-key = brak klucza prywatnego na tym komputerze
certificate-untrusted = niezaufany przez system
certificate-expired = wygasł
certificates-list-failed = Nie można wyświetlić listy certyfikatów: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Żaden certyfikat w magazynach Osobisty i Inne osoby nie umożliwia szyfrowania ani podpisywania.
certificates-none-macos = Żaden certyfikat w pęku kluczy nie umożliwia szyfrowania ani podpisywania.
certificates-none-other = W systemie Linux certyfikaty pochodzą z plików: wybierz plik w polu „Osoby i klucze”.
certificates-title = Certyfikaty
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Wystawca: { $issuer }, { $algorithm }, ważny do { $date }
certificate-line-store = Wystawca: { $issuer }, { $algorithm }, ważny do { $date }, magazyn: { $store }
certificate-store-other-people = Inne osoby
certificate-store-personal = Osobisty
certificate-cant-encrypt = Nie umożliwia szyfrowania: { $reason }
keys-yours = Twoje klucze
# { $sealed } says where the private keys are kept.
keys-yours-description = Klucze, dla których można szyfrować archiwa, i klucze, które je podpisują. { $sealed }
keys-list-failed = Nie można wyświetlić listy Twoich kluczy: { $error }
keys-none = Brak kluczy.
keys-contacts = Kontakty
keys-contacts-description = Klucze publiczne i certyfikaty innych osób, według nazwy, do szyfrowania dla nich i rozpoznawania ich podpisów.
keys-no-contacts = Brak kontaktów.
certificates-description = Certyfikaty w systemie, które umożliwiają szyfrowanie lub podpisywanie archiwów.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = ścieżka wychodzi poza folder (..)
skip-reason-outside-dest = ścieżka prowadzi poza miejsce docelowe
skip-reason-links-disabled = łącza są wyłączone
skip-reason-link-outside = łącze prowadzi poza miejsce docelowe
skip-reason-link-target-missing = brak celu łącza
skip-reason-invalid-path = nieprawidłowa ścieżka
skip-reason-unsupported = nieobsługiwany typ elementu
skip-reason-unreadable = nie można odczytać
skip-reason-exists = już istnieje
skip-reason-not-newer = istniejący plik jest równie nowy
skip-reason-blocked = w tym miejscu jest już element innego typu
skip-reason-link-failed = nie można utworzyć łącza
