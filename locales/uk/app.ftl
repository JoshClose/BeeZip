# BeeZip's app, in Ukrainian (uk).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (uk): the words this translation uses throughout.
# archive → архів
# entry → елемент (архіву)
# item → елемент (as Windows: «Елементів: 5»)
# file → файл
# folder → папка
# extract → видобути, видобування (Windows: «Видобути всі»)
# compress → стиснути, стиснення (Windows: «Стиснути до ZIP-файлу»)
# decompress → розпакувати, розпакування
# pack → запакувати
# add → додати
# open → відкрити
# test → перевірити, перевірка
# convert → перетворити (на)
# repair → виправити, виправлення (the Repair command: «Виправити»)
# mend → виправити (what the recovery data does)
# rebuild → відновити (побайтно)
# recovery data → дані відновлення
# recovery key → ключ відновлення (as BitLocker's)
# password → пароль
# key → ключ
# public key → відкритий ключ
# private key → закритий ключ
# signing key → ключ підпису
# contact → контакт
# certificate → сертифікат
# signature / sign → підпис / підписати
# signer → підписувач
# encrypt / encrypted → шифрувати, зашифрувати / зашифрований
# encrypt to (someone) → шифрувати для (когось)
# recipient → одержувач
# unlock → розблокувати
# way in → спосіб відкриття
# overwrite → замінити (Windows: «Замінити», «Пропустити», «Зберегти обидва»)
# skip → пропустити
# job → завдання
# job window → вікно завдання
# version → версія
# damaged → пошкоджений; damage → пошкодження
# settings → параметри; a setting → параметр (Windows 11's Settings: «Параметри»)
# default → за замовчуванням (Windows: «Програми за замовчуванням»)
# preview → попередній перегляд
# preview pane → область попереднього перегляду
# right-click menu → контекстне меню
# Explorer → Провідник
# open as a folder → відкрити як папку
# mark of the web → позначка завантаження з Інтернету
# solid → суцільний
# volume → том
# split archive → багатотомний архів
# compact → ущільнити
# compression level → рівень стиснення
# thread → потік
# tab → вкладка
# log → журнал
# install / uninstall → інсталювати / видалити
# This PC → Цей ПК
# security key → ключ безпеки
# PIN → ПІН-код
# fingerprint → відбиток (of a key); відбиток пальця (a finger)
# post-quantum / classic → постквантовий / класичний
# benchmark → тест швидкодії
# cut short → перервати; cut back → обрізати (до версії)

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip не вдалося це знайти.
error-UnsupportedFormat = BeeZip не може відкрити файл такого типу.
error-UnsupportedOperation = BeeZip не може виконати цю дію з цим архівом.
error-PasswordRequired = Потрібен пароль.
error-WrongPassword = Неправильний пароль.
error-Corrupt = Архів пошкоджено.
error-OutsideSandbox = Це поза папками, у які BeeZip тут дозволено записувати.
error-KeyRequired = Його зашифровано, і тут немає нічого, що могло б його відкрити.
error-SignatureRequired = Немає підпису від потрібного підписувача.
error-Conflict = Там уже щось є.
error-LimitExceeded = Перевищено одне з обмежень BeeZip.
error-Cancelled = Скасовано.
error-BackendUnavailable = Недоступне те, що потрібно BeeZip для цієї дії.
error-Io = Не вдалося прочитати або записати файл.
error-Unsafe = Деякі елементи пропущено: видобувати їх було небезпечно.
error-InvalidArgs = BeeZip отримав запит, який не може виконати.
error-Internal = У BeeZip сталася помилка.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } пошкоджений елемент ({ $what })
    [few] { $count } пошкоджені елементи ({ $what })
    [many] { $count } пошкоджених елементів ({ $what })
   *[other] { $count } пошкодженого елемента ({ $what })
}
error-already-exists = `{ $path }` уже існує
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] Пропущено { $count } небезпечний елемент
    [few] Пропущено { $count } небезпечні елементи
    [many] Пропущено { $count } небезпечних елементів
   *[other] Пропущено { $count } небезпечного елемента
}; { $files ->
    [one] { $files } файл видобуто до { $dest }
    [few] { $files } файли видобуто до { $dest }
    [many] { $files } файлів видобуто до { $dest }
   *[other] { $files } файлу видобуто до { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` не видобуто: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Архів має дані відновлення, які можуть його виправити: { $command }
error-recovery-mends = { $error }. Його пошкоджено в { $places ->
    [one] { $places } місці
    [few] { $places } місцях
    [many] { $places } місцях
   *[other] { $places } місцях
} ({ $size }), і дані відновлення можуть його виправити: { $command }
error-recovery-mends-itself = { $error }. Самі дані відновлення пошкоджено в { $places ->
    [one] { $places } місці
    [few] { $places } місцях
    [many] { $places } місцях
   *[other] { $places } місцях
}, і вони можуть це виправити: { $command }
error-recovery-too-much = { $error }. Його пошкоджено в { $places ->
    [one] { $places } місці
    [few] { $places } місцях
    [many] { $places } місцях
   *[other] { $places } місцях
} ({ $size }), а це більше, ніж виправляють дані відновлення (до { $most ->
    [one] { $most } місця
    [few] { $most } місць
    [many] { $most } місць
   *[other] { $most } місця
} або { $run } поспіль), тож виправити його не вдасться
error-recovery-too-much-itself = { $error }. Самі дані відновлення пошкоджено в { $places ->
    [one] { $places } місці
    [few] { $places } місцях
    [many] { $places } місцях
   *[other] { $places } місцях
}, а це більше, ніж вони виправляють (до { $most ->
    [one] { $most } місця
    [few] { $most } місць
    [many] { $most } місць
   *[other] { $most } місця
} або { $run } поспіль), тож виправити це не вдасться
error-recovery-no-damage = { $error }. Його дані відновлення не знаходять пошкоджень у тому, що охоплюють, тож виправити це не можуть

## The welcome screen, shown with no archive open.

welcome-drop-here = Перетягніть файли сюди
welcome-drop-to-open = Відпустіть, щоб відкрити
welcome-intro = Перетягніть архів, щоб переглянути його, або файли й папки, щоб запакувати їх у новий. BeeZip читає zip, 7z, RAR, tar і стиснуті файли, зокрема багатотомні архіви.
welcome-open = Відкрити архів…
welcome-open-as-folder = Відкрити як папку…
welcome-open-as-folder-title = Показати архів як папку, з якою може працювати будь-яка програма
welcome-new = Новий архів…
welcome-settings = Параметри
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K — список усіх команд.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Відкривати архіви за допомогою BeeZip?
default-app-choose = Вибрати BeeZip…
default-app-not-now = Не зараз
default-app-close = Закрити
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows дає змогу вибрати BeeZip для кожного потрібного вам типу на сторінці BeeZip у Параметрах.
default-app-windows-settings = Windows дає змогу вибрати BeeZip для кожного потрібного вам типу в Параметрах → Програми → Програми за замовчуванням.
default-app-other = BeeZip стане програмою для zip, 7z, tar та інших архівів, які він читає.
default-app-macos = BeeZip стане програмою для zip, 7z, tar та інших архівів, які він читає. macOS може попросити вас підтвердити це.
default-app-choosing = Вибір BeeZip
default-app-another = Інша програма

opening-title = Відкриття архівів
opening-description = { $platform ->
    [windows] Програма, якою Провідник відкриває кожен тип архівів.
    [macos] Програма, якою Finder відкриває кожен тип архівів.
   *[other] Програма, якою ваш файловий менеджер відкриває кожен тип архівів.
}
opening-now = Зараз
opening-checking = Перевірка…
opening-check-failed = Не вдалося перевірити: { $error }
opening-unknown = Система не повідомляє, яка програма відкриває кожен тип.
opening-windows-asks = Windows запитує
opening-no-app = Немає програми
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip із Microsoft Store
opening-copy-in = BeeZip у папці { $folder }
opening-another-copy = Інша копія BeeZip
opening-no-types = Типів ще немає
opening-not-installed = Цю копію BeeZip не інстальовано, тому вона не змінює асоціації типів файлів.
opening-default-apps = Програми за замовчуванням
opening-default-apps-title = Сторінка BeeZip у Параметрах Windows, де його можна вибрати для кожного типу
opening-with-beezip = Відкривати архіви за допомогою BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Параметри
settings-description = Зміни зберігаються одразу.
settings-created-later = (буде створено, коли ви зміните параметр)
settings-open-config = Відкрити config.toml
settings-opening-config = Відкриття config.toml
settings-show-in-folder = Показати в папці
settings-showing-config = Показ config.toml
settings-done = Готово
settings-load-failed = Не вдалося прочитати параметри: { $error }
settings-config-broken = Файл config.toml не можна використати, тому BeeZip застосовує значення за замовчуванням, доки його не виправлять. Якщо файл досі є правильним TOML, зміна будь-якого параметра тут виправить його.
settings-paths-none = Немає

settings-appearance = Вигляд
settings-theme = Тема
settings-theme-hint = { $platform ->
    [macos] «Системна» відповідає світлому чи темному режиму macOS.
    [linux] «Системна» відповідає світлому чи темному режиму системи.
   *[windows] «Системна» відповідає світлому чи темному режиму Windows.
}
theme-system = Системна
theme-light = Світла
theme-dark = Темна

settings-language = Мова
settings-language-system = { $platform ->
    [macos] Як у macOS ({ $name })
    [linux] Як у системі ({ $name })
   *[windows] Як у Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Програма, її вікна завдань, контекстне меню Провідника й область попереднього перегляду. Командний рядок лишається англійською.
   *[other] Програма. Командний рядок лишається англійською.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Переклав Claude (ШІ).
settings-language-correct = Запропонувати виправлення
settings-language-pseudo = Псевдомова, для тестування

settings-extracting = Видобування
settings-extract-overwrite = Файл уже існує
overwrite-ask = Запитувати
overwrite-always = Замінити його
overwrite-newer = Замінити, якщо копія в архіві новіша
overwrite-rename = Зберегти обидва, перейменувавши новий
overwrite-never = Залишити наявний файл
settings-links = Посилання
settings-links-hint = Якщо вимкнено, символьні та жорсткі посилання з архіву пропускаються.
settings-links-check = Створювати посилання, що є в архіві
settings-motw = Позначка завантаження
settings-motw-hint = { $platform ->
    [macos] macOS перевіряє програму, позначену як завантажена з Інтернету, перед її першим запуском.
   *[other] Windows попереджає перед відкриттям файлів, позначених як завантажені з Інтернету.
}
settings-motw-all = { $platform ->
    [macos] Зберігати її на видобутих файлах, як це робить Утиліта архівування
   *[other] Зберігати її на видобутих файлах, як це робить Провідник
}
settings-motw-none = Не зберігати її
settings-names = Кодування імен
settings-names-hint = Для імен, які архів зберігає як байти: zip без прапорця UTF-8 і tar. Кожна вкладка може вибрати своє.
settings-threads = Потоки
settings-extract-threads-hint = Для zip і xz. 0 — по одному на ядро; 1 — один потік.

settings-editing = Редагування
settings-editing-description = Додавання файлів до архіву з діалогового вікна додавання або командою beezip add.
settings-edit-overwrite = Елемент уже існує

settings-creating = Створення
settings-create-threads-hint = 0 — по одному на ядро.
settings-recovery = Дані відновлення
settings-recovery-hint = Для нових архівів .bhive, створених через «Новий архів» і з командного рядка: дає змогу команді «Виправити» побайтно відновити пошкоджені частини.
settings-codec = Кодек для окремих файлів
settings-codec-hint = Що використовує beezip compress, коли кодек не вказано.

settings-levels = Рівні стиснення
settings-levels-description = { $platform ->
    [windows] Рівень, з яким BeeZip стискає, коли ви його не вибираєте, як-от з контекстного меню Провідника чи з командного рядка. З нього ж починають «Новий архів» і «Додати файли». Нижчий рівень працює швидше; вищий дає менші файли. Доки ви не пересунете повзунок, кожен формат зберігає власний рівень за замовчуванням.
   *[other] Рівень, з яким BeeZip стискає, коли ви його не вибираєте, як-от з командного рядка. З нього ж починають «Новий архів» і «Додати файли». Нижчий рівень працює швидше; вищий дає менші файли. Доки ви не пересунете повзунок, кожен формат зберігає власний рівень за замовчуванням.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Для { $what }.
settings-levels-and = { $first }, а також { $second }
settings-levels-files = файлів { $list }
settings-levels-streams = потоків { $name }
settings-levels-archives = архівів { $list }
settings-levels-default-of = Рівень за замовчуванням для { $name }: { $level }.
level-default = { $level } (за замовчуванням)
level-reset = Повернути рівень за замовчуванням для { $name }
level-reset-all-title = Повернути значення за замовчуванням
level-reset-title = Повернути рівень за замовчуванням, { $level }

settings-limits = Обмеження
settings-limits-description = Те, що зупиняє zip-бомби та архіви, які розростаються без міри. Порожнє поле повертає обмеженню значення за замовчуванням.
settings-expansion = Зростання
settings-expansion-hint = У скільки разів найбільше може зрости архів: розпакований розмір до стиснутого.
settings-entries = Елементи
settings-entries-hint = Найбільша кількість елементів в одному архіві.
settings-memory = Пам’ять декодера
settings-memory-hint = У МБ, для кожного декодера.
settings-total = Загальний розмір
settings-total-hint = Найбільший обсяг, який може розпакувати одне завдання, у байтах.
settings-unlimited = Без обмежень

settings-job-windows = Вікна завдань
settings-job-windows-description = Меню Провідника відкриває окреме вікно на кожне клацання: «Видобути сюди», «Перевірити архів», «Додати до…»
settings-when-done = Після завершення
settings-close-when-done = Закривати вікно після успішного завершення, якщо нічого не пропущено й не перейменовано

settings-store = Microsoft Store
settings-store-description = Microsoft Store оновлює цю копію BeeZip.
settings-store-local-cache = Ці параметри зберігаються у власній папці пакета з Microsoft Store, яку Windows видаляє разом із BeeZip.
settings-updates = Оновлення
settings-updates-description = BeeZip запитує в GitHub найновіший випуск. Оновлення завантажується й інсталюється, лише коли ви його клацнете.
settings-look-for-updates = Шукати оновлення
settings-updates-check = Під час запуску BeeZip, не частіше ніж раз на день

settings-mcp = Сервер MCP
settings-mcp-description = Для beezip mcp, яким користуються помічники зі ШІ. Його прапорці --root і --read-only мають пріоритет над цими параметрами.
settings-mcp-roots = Може записувати в
settings-mcp-roots-hint = Одна папка на рядок. Якщо їх немає, помічники можуть читати архіви, але нічого не записують.
settings-read-only = Лише читання
settings-read-only-check = Пропонувати тільки команди, які нічого не записують

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Меню Провідника
explorer-description = Пункти BeeZip у контекстному меню Провідника та його область попереднього перегляду для вашого облікового запису Windows.
explorer-menu = Меню
explorer-checking = Перевірка…
explorer-only-windows = Меню Провідника є лише у Windows.
explorer-check-failed = Не вдалося перевірити меню: { $error }
explorer-installed-top = Інстальовано: пункти на верхньому рівні
explorer-installed-submenu = Інстальовано: підменю «BeeZip»
explorer-installed-modern-dev = Інстальовано: меню Windows 11, як пакет для розробки
explorer-installed-modern = Інстальовано: меню Windows 11
explorer-from-store = Надається пакетом із Microsoft Store
explorer-not-installed = Не інстальовано
explorer-other-store = Також інстальовано BeeZip із Microsoft Store, тому Провідник показує два меню BeeZip. Видаліть один із них.
explorer-other-installer = BeeZip з інсталятора або портативна копія теж має меню, тому Провідник показує два меню BeeZip. Видаліть одну з копій або приберіть її меню в її параметрах.
explorer-install-question = Додати BeeZip до контекстного меню Провідника?
explorer-install = Інсталювати
explorer-repair-question = Зареєструвати меню BeeZip у Провіднику ще раз? Це виправляє меню, яке перестало працювати.
explorer-repair = Виправити
explorer-remove-question = Прибрати BeeZip із контекстного меню Провідника? Ці параметри збережуться на випадок повторної інсталяції.
explorer-remove = Видалити
explorer-cancel = Скасувати
explorer-layout = Макет
explorer-layout-modern-hint = Власне меню Windows 11 завжди показує підменю.
explorer-layout-hint = Якщо вимкнено, кожен пункт розташовано на верхньому рівні меню.
explorer-layout-check = Показувати пункти в підменю «BeeZip»
explorer-items = Пункти
explorer-items-hint = Пункти для архівів показуються лише для архівів.
explorer-preview = Область попереднього перегляду
explorer-preview-store-hint = Область попереднього перегляду Провідника (Alt+P) показує вміст вибраного архіву. Пакет із Microsoft Store завжди має свій попередній перегляд, тому якщо цей параметр вимкнено, область повідомляє, що попередній перегляд вимкнено.
explorer-preview-hint = Область попереднього перегляду Провідника (Alt+P) показує вміст вибраного архіву, навіть якщо цей тип відкриває інша програма.
explorer-preview-check = Показувати вміст архівів в області попереднього перегляду
explorer-preview-skipped = { $count ->
    [1] { $types } зберігає попередній перегляд від іншої програми.
    [one] { $types } зберігають попередній перегляд від іншої програми.
    [few] { $types } зберігають попередній перегляд від іншої програми.
    [many] { $types } зберігають попередній перегляд від іншої програми.
   *[other] { $types } зберігають попередній перегляд від іншої програми.
}
menu-item-open = Відкрити за допомогою BeeZip
menu-item-open-folder = Відкрити як папку
menu-item-extract-here = Видобути сюди
menu-item-extract-folder = Видобути до «a\»
menu-item-extract-to = Видобути до…
menu-item-test = Перевірити архів
menu-item-close-folder = Закрити (для відкритої папки)
menu-item-add-zip = Додати до «a.zip»
menu-item-add-bhive = Додати до «a.bhive»
menu-item-add-7z = Додати до «a.7z»
menu-item-add-tar-zst = Додати до «a.tar.zst»
menu-item-compress-to = Стиснути до…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Щоб відкрити цей архів за допомогою пароля, потрібно { $need } ГБ пам’яті — більше ніж половина з { $total } ГБ цього комп’ютера. Інші програми можуть сповільнитися, доки це не завершиться.
memory-question-ask = Використати стільки пам’яті?
memory-use = Використати
memory-dont = Не відкривати
update-store = Microsoft Store оновлює цю копію BeeZip.
update-not-built = Ця збірка BeeZip не шукає оновлень.
update-off = Пошук оновлень вимкнено в параметрах.
update-portable = Портативна копія BeeZip не інсталює оновлень: завантажте нову версію з банера.
update-none = Немає оновлення для інсталяції: спочатку перевірте наявність оновлень.
# { $error } is the updater's own message, in English.
update-download-failed = Не вдалося завантажити оновлення до версії { $version }: { $error }
update-install-failed = Не вдалося інсталювати оновлення до версії { $version }: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } Б
size-kib = { $n } КБ
size-mib = { $n } МБ
size-gib = { $n } ГБ
size-tib = { $n } ТБ
size-pib = { $n } ПБ
# A speed: "36.4 MiB/s".
rate = { $size }/с
# How long a job has left, roughly.
duration-seconds = { $s } с
duration-minutes = { $m } хв
duration-hours = { $h } год { $m } хв

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Тема: { $theme }
# Beside the theme in use now.
palette-current = поточна

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Авто: UTF-8, інакше кодова сторінка Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, США (437)
encoding-cp850 = DOS, Західна Європа (850)
encoding-cp852 = DOS, Центральна Європа (852)
encoding-cp866 = DOS, кирилиця (866)
encoding-cp932 = Японська, Shift-JIS (932)
encoding-euc-jp = Японська, EUC-JP
encoding-cp936 = Китайська (спрощене письмо), GBK (936)
encoding-gb18030 = Китайська (спрощене письмо), GB18030
encoding-cp950 = Китайська (традиційне письмо), Big5 (950)
encoding-cp949 = Корейська (949)
encoding-cp874 = Тайська (874)
encoding-cp1250 = Windows, Центральна Європа (1250)
encoding-cp1251 = Windows, кирилиця (1251)
encoding-cp1252 = Windows, Західна Європа (1252)
encoding-cp1253 = Windows, грецька (1253)
encoding-cp1254 = Windows, турецька (1254)
encoding-cp1255 = Windows, іврит (1255)
encoding-cp1256 = Windows, арабська (1256)
encoding-cp1257 = Windows, балтійська (1257)
encoding-cp1258 = Windows, в’єтнамська (1258)
encoding-koi8-r = Кирилиця, KOI8-R
encoding-koi8-u = Кирилиця, KOI8-U
encoding-iso-8859-1 = Латиниця-1 (ISO 8859-1)
encoding-iso-8859-2 = Латиниця-2 (ISO 8859-2)
encoding-iso-8859-5 = Кирилиця (ISO 8859-5)
encoding-iso-8859-7 = Грецька (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Не вдалося прочитати { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [1] Виконується { $count } завдання. Скасувати його й вийти?
    [one] Виконується { $count } завдання. Скасувати їх і вийти?
    [few] Виконуються { $count } завдання. Скасувати їх і вийти?
    [many] Виконується { $count } завдань. Скасувати їх і вийти?
   *[other] Виконується { $count } завдання. Скасувати їх і вийти?
}
close-guard-close-question = { $count ->
    [1] Виконується { $count } завдання. Скасувати його й закрити?
    [one] Виконується { $count } завдання. Скасувати їх і закрити?
    [few] Виконуються { $count } завдання. Скасувати їх і закрити?
    [many] Виконується { $count } завдань. Скасувати їх і закрити?
   *[other] Виконується { $count } завдання. Скасувати їх і закрити?
}
close-guard-quit = Скасувати й вийти
close-guard-close = Скасувати й закрити
close-guard-keep-working = Продовжити роботу

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Читання { $name }
job-adding = Додавання { $name }
job-deleting = Видалення { $name }
job-exporting = Експорт { $name }
job-making = Створення { $name }

## Buttons many dialogs share.

dialog-done = Готово
dialog-cancel = Скасувати
dialog-close = Закрити
dialog-browse = Огляд…
dialog-dismiss = Приховати

## A tab's name encoding.

encoding-as-settings = Як у параметрах
encoding-hint = Для імен, які архів зберігає як байти: zip без прапорця UTF-8 і tar. Виберіть інше, якщо імена відображаються неправильно.
encoding-title = Кодування імен для { $name }
encoding-read-as = Читати імена як

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Вимкнено
recovery-amount-suggested = { $amount } (рекомендовано)
# { $run } is a size: "31.2 MiB".
recovery-mends = виправляють до { $places ->
    [one] { $places } пошкодженого місця
    [few] { $places } пошкоджених місць
    [many] { $places } пошкоджених місць
   *[other] { $places } пошкодженого місця
} або до { $run } поспіль
recovery-mends-each-part = виправляють до { $places ->
    [one] { $places } пошкодженого місця
    [few] { $places } пошкоджених місць
    [many] { $places } пошкоджених місць
   *[other] { $places } пошкодженого місця
} або до { $run } поспіль у кожній із { $parts ->
    [one] { $parts } частини
    [few] { $parts } частин
    [many] { $parts } частин
   *[other] { $parts } частини
}
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Останнє редагування не захищено: { $size } записано версією BeeZip без даних відновлення.
recovery-no-damage = У тому, що охоплюють дані відновлення, пошкоджень немає.
recovery-damaged-own = Самі дані відновлення пошкоджено в { $count ->
    [one] { $count } місці
    [few] { $count } місцях
    [many] { $count } місцях
   *[other] { $count } місцях
}
recovery-damaged = Пошкоджено в { $count ->
    [one] { $count } місці
    [few] { $count } місцях
    [many] { $count } місцях
   *[other] { $count } місцях
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; дані відновлення можуть це виправити.
recovery-damage-too-much = { $where }: це більше, ніж виправляють дані відновлення (до { $places ->
    [one] { $places } місця
    [few] { $places } місць
    [many] { $places } місць
   *[other] { $places } місця
} або { $run } поспіль).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } блок самих даних відновлення
    [few] { $count } блоки самих даних відновлення
    [many] { $count } блоків самих даних відновлення
   *[other] { $count } блока самих даних відновлення
}
repair-places = { $count ->
    [one] { $count } пошкоджене місце
    [few] { $count } пошкоджені місця
    [many] { $count } пошкоджених місць
   *[other] { $count } пошкодженого місця
} ({ $size })
repair-places-and-own = { $places } і { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } виправлено на місці: відновлено { $rebuilt }
repair-mended-into = Виправлену копію { $name } записано в { $out }: відновлено { $rebuilt }
repair-couldnt-mend = Не вдалося виправити { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } частину, пошкоджену більше, ніж виправляють її дані відновлення, залишено як є
    [few] { $count } частини, пошкоджені більше, ніж виправляють їхні дані відновлення, залишено як є
    [many] { $count } частин, пошкоджених більше, ніж виправляють їхні дані відновлення, залишено як є
   *[other] { $count } частини, пошкодженої більше, ніж виправляють її дані відновлення, залишено як є
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } обрізано до версії { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } обрізано до версії { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Архів { $name } не потребує виправлення: його дані відновлення не знаходять пошкоджень
repair-not-needed = Архів { $name } не потребує виправлення

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Пароль
slot-recovery-key = Ключ відновлення
slot-public-key = Відкритий ключ
slot-post-quantum-key = Постквантовий відкритий ключ
slot-rsa-certificate = Сертифікат RSA
slot-ec-p256 = Сертифікат EC або Цей ПК (P-256)
slot-ec-p384 = Сертифікат EC (P-384)
slot-security-key = Ключ безпеки або Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Цей ПК
way-security-key = Ключ безпеки
way-ec-p256 = Сертифікат EC (P-256)

recipient-empty = Вставте відкритий ключ або введіть ім’я контакту.
recipient-private-key = Це закритий ключ: будь-хто, хто його має, може відкрити те, що він відкриває. Натомість вставте відкритий ключ (age1…).
recipient-signing-key = Це ключ підпису (bzsig1…): він перевіряє підписи, і шифрувати архіви для нього не можна.
recipient-unknown = Це не відкритий ключ (age1… або age1pq1…) і не ім’я контакту.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (ваш)

protection-only-here-this-pc = Цей ПК відкриває його лише на цьому комп’ютері. Додайте також пароль, ключ відновлення, ключ безпеки або чийсь ключ, щоб його можна було відкрити деінде.
protection-only-here-hello = Windows Hello відкриває його лише на цьому комп’ютері. Додайте також пароль, ключ відновлення, ключ безпеки або чийсь ключ, щоб його можна було відкрити деінде.
protection-only-here-both = Цей ПК і Windows Hello відкривають його лише на цьому комп’ютері. Додайте також пароль, ключ відновлення, ключ безпеки або чийсь ключ, щоб його можна було відкрити деінде.
protection-others-could-forge = Будь-хто, хто може це відкрити, міг би також створити архів, який відкривається вашим паролем.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Стійкий до квантових комп’ютерів: усі способи відкриття постквантові.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [1] Не стійкий до квантових комп’ютерів: { $names } використовує класичні ключі.
    [one] Не стійкий до квантових комп’ютерів: { $names } використовують класичні ключі.
    [few] Не стійкий до квантових комп’ютерів: { $names } використовують класичні ключі.
    [many] Не стійкий до квантових комп’ютерів: { $names } використовують класичні ключі.
   *[other] Не стійкий до квантових комп’ютерів: { $names } використовують класичні ключі.
}

recovery-key-length = Ключ відновлення має 48 цифр; тут їх { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = У групі { $group } ({ $digits }) є помилка.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Близько { $bits } біт: дуже слабкий, його вгадають миттєво.
strength-weak = Близько { $bits } біт: слабкий. Чотири чи більше випадкових слів надійніші.
strength-good = Близько { $bits } біт: добрий.
strength-strong = Близько { $bits } біт: надійний.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Перевірка Windows Projected File System
folders-turning-on-projfs = Увімкнення Windows Projected File System
folders-extracting-into = Видобування { $name } у папку
folders-opening-as = Відкриття { $name } як папки
folders-opening = Відкриття { $name }
folders-closing = Закриття { $name }
folders-pick-title = Відкрити як папку
folders-left-out-links = { $count ->
    [one] { $count } посилання
    [few] { $count } посилання
    [many] { $count } посилань
   *[other] { $count } посилання
}
folders-left-out-names = { $count ->
    [one] { $count } ім’я, неприпустиме у Windows
    [few] { $count } імені, неприпустимі у Windows
    [many] { $count } імен, неприпустимих у Windows
   *[other] { $count } імені, неприпустимого у Windows
}
folders-left-out-unsafe = { $count ->
    [one] { $count } небезпечний шлях
    [few] { $count } небезпечні шляхи
    [many] { $count } небезпечних шляхів
   *[other] { $count } небезпечного шляху
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Не показано { $list }
    [few] Не показано { $list }
    [many] Не показано { $list }
   *[other] Не показано { $list }
}
folders-open-already = Уже відкрито в { $path }
folders-opened-copy = Копія, видобута в { $path }; «Закрити» її видаляє
folders-opened-in = У { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } відкрито як копію
folders-open-as-folder = { $name } відкрито як папку
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [1] { $whose ->
        [added] файл, який ви додали
        [changed] файл, який ви змінили
       *[both] файл, який ви додали або змінили
    }
    [one] { $whose ->
        [added] { $count } файл, який ви додали
        [changed] { $count } файл, який ви змінили
       *[both] { $count } файл, який ви додали або змінили
    }
    [few] { $whose ->
        [added] { $count } файли, які ви додали
        [changed] { $count } файли, які ви змінили
       *[both] { $count } файли, які ви додали або змінили
    }
    [many] { $whose ->
        [added] { $count } файлів, які ви додали
        [changed] { $count } файлів, які ви змінили
       *[both] { $count } файлів, які ви додали або змінили
    }
   *[other] { $whose ->
        [added] { $count } файлу, які ви додали
        [changed] { $count } файлу, які ви змінили
       *[both] { $count } файлу, які ви додали або змінили
    }
}
# { $subject } is the phrase above.
folders-added-put = До архіву { $archive } поміщено { $subject }
folders-added-moved = До папки { $folder } переміщено { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Не вдалося помістити в архів { $archive } ({ $why }), тому до папки { $folder } переміщено { $subject }
folders-added-deleted = Видалено { $subject }
folders-closed = Закрито { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Закрито { $name }. { $line }
folders-closed-unchanged = Закрито { $name }, але архів не змінився
folders-added-question = { $count ->
    [one] { $whose ->
        [added] У цій папці є { $count } файл, який ви додали. Під час закриття папку буде видалено.
        [changed] У цій папці є { $count } файл, який ви змінили. Під час закриття папку буде видалено.
       *[both] У цій папці є { $count } файл, який ви додали або змінили. Під час закриття папку буде видалено.
    }
    [few] { $whose ->
        [added] У цій папці є { $count } файли, які ви додали. Під час закриття папку буде видалено.
        [changed] У цій папці є { $count } файли, які ви змінили. Під час закриття папку буде видалено.
       *[both] У цій папці є { $count } файли, які ви додали або змінили. Під час закриття папку буде видалено.
    }
    [many] { $whose ->
        [added] У цій папці є { $count } файлів, які ви додали. Під час закриття папку буде видалено.
        [changed] У цій папці є { $count } файлів, які ви змінили. Під час закриття папку буде видалено.
       *[both] У цій папці є { $count } файлів, які ви додали або змінили. Під час закриття папку буде видалено.
    }
   *[other] { $whose ->
        [added] У цій папці є { $count } файлу, які ви додали. Під час закриття папку буде видалено.
        [changed] У цій папці є { $count } файлу, які ви змінили. Під час закриття папку буде видалено.
       *[both] У цій папці є { $count } файлу, які ви додали або змінили. Під час закриття папку буде видалено.
    }
}
folders-item-changed = { $name } (змінено)
folders-item-gone = { $name } (видалено)
folders-close-title = Закрити папку
folders-none-open = Жоден архів не відкрито як папку.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Папка { $name } залишалася відкритою після останньої зупинки BeeZip або Windows, і тепер її закрито. Файли, які ви додали або змінили, збережено в { $where }.
folders-cleaned-several = Після останньої зупинки BeeZip або Windows відкритими залишалися папки ({ $count }); тепер їх закрито. Файли, які ви додали або змінили, збережено в { $where }.
folders-cleaned-one = Після останньої зупинки BeeZip або Windows одна папка залишалася відкритою; тепер її закрито. Файли, які ви додали або змінили, збережено в { $where }.
folders-kept-title = Файли, які ви додали або змінили, збережено

job-extracting = Видобування { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Видобування { $what } з { $name }
job-extracting-items-from = { $count ->
    [one] Видобування { $count } елемента з { $name }
    [few] Видобування { $count } елементів з { $name }
    [many] Видобування { $count } елементів з { $name }
   *[other] Видобування { $count } елемента з { $name }
}
job-measuring = Вимірювання { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Перетягування назовні
drag-changed-since-signed = Його змінено після підписання, тому його файли не перетягуються: видобудьте їх звідси, якщо вони вам усе ж потрібні.
drag-too-big = Це { $size } — більше, ніж { $cap }, які можна перетягнути: Провідник не відповідав би, доки все не буде видобуто. Натомість видобудьте це звідси.

## Unlocking an encrypted archive.

unlock-kept = BeeZip тримає цей архів розблокованим, доки ви не закриєте його вкладку, і ніколи не зберігає того, що ви вводите.

job-opening = Відкриття { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Оновлення { $what } в { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Ключ підпису BeeZip (ML-DSA-65 і Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = алгоритм, невідомий BeeZip
# Whom a signature is from, inside the lines below.
signer-you = { $name } (ви)
signer-expired = { $name } (термін дії сертифіката минув)
signer-revoked = { $name } (сертифікат відкликано)
signer-unknown = невідомий підписувач
signer-own-key = { $name } (ваш ключ підпису)
signer-certificate = { $subject } (сертифікат)
signatures-changed = Змінено після підписання
signatures-unchecked = { $count ->
    [1] Підписано, але підпис не вдалося перевірити
    [one] Підписано, але підписи не вдалося перевірити
    [few] Підписано, але підписи не вдалося перевірити
    [many] Підписано, але підписи не вдалося перевірити
   *[other] Підписано, але підписи не вдалося перевірити
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Підписано: { $signers }
signatures-signed-by-unchecked = Підписано: { $signers }; ще { $count } не вдалося перевірити
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] Його підпис теж буде видалено. Потім BeeZip запропонує підписати його знову вашим ключем { $keys }.
    [one] Його підписи ({ $count }) теж буде видалено. Потім BeeZip запропонує підписати його знову вашим ключем { $keys }.
    [few] Його підписи ({ $count }) теж буде видалено. Потім BeeZip запропонує підписати його знову вашим ключем { $keys }.
    [many] Його підписи ({ $count }) теж буде видалено. Потім BeeZip запропонує підписати його знову вашим ключем { $keys }.
   *[other] Його підписи ({ $count }) теж буде видалено. Потім BeeZip запропонує підписати його знову вашим ключем { $keys }.
}
signatures-dropped = { $count ->
    [1] Його підпис теж буде видалено: підписати його знову може лише той, хто підписав.
    [one] Його підписи ({ $count }) теж буде видалено: підписати його знову можуть лише ті, хто підписав.
    [few] Його підписи ({ $count }) теж буде видалено: підписати його знову можуть лише ті, хто підписав.
    [many] Його підписи ({ $count }) теж буде видалено: підписати його знову можуть лише ті, хто підписав.
   *[other] Його підписи ({ $count }) теж буде видалено: підписати його знову можуть лише ті, хто підписав.
}

keys-reading = Читання ваших ключів
certificates-reading = Читання ваших сертифікатів
certificate-expired-warning = термін дії його сертифіката минув, але це не заважає йому відкривати архів
certificate-untrusted-warning = система не довіряє його сертифікату, але це не заважає йому відкривати архів

## Changing an archive.

edit-earlier-version = Попередня версія доступна лише для читання.
edit-reading = Читання архіву…
delete-question-one = Видалити { $name } з { $archive }?
delete-question = { $count ->
    [one] Видалити { $count } елемент з { $archive }?
    [few] Видалити { $count } елементи з { $archive }?
    [many] Видалити { $count } елементів з { $archive }?
   *[other] Видалити { $count } елемента з { $archive }?
}
rename-empty = Ім’я не може бути порожнім.
rename-separator = Ім’я не може містити / або \.
rename-dots = Ім’я не може бути «{ $name }».

## The Open dialog's file types.

filter-archives = Архіви
filter-all-files = Усі файли

## The main window.

app-not-archive = { $name } — не архів
app-not-archive-pack = BeeZip може запакувати його в новий архів: перетягніть його у вікно.
app-open-title = Відкрити архів
app-opening = Відкриття
app-update-title = Оновити з папки
app-recovery-data-title = Додати дані відновлення
app-recovery-data-not-now = Зараз не можна додати дані відновлення до { $name }.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Дані відновлення можуть бути лише в .bhive; { $name } має формат { $format }.
app-still-reading = { $name } ще читається.
app-protection-title = Хто може це відкрити
app-protection-earlier = { $name } — попередня версія: змінюйте, хто може відкривати архів, на його власній вкладці.
app-protection-not-encrypted = { $name } не є зашифрованим .bhive: у нього немає способів відкриття, які можна змінити.
app-sign-title = Підписати
app-sign-not-now = Зараз не можна підписати { $name }.
app-sign-only-bhive = Підписати можна лише .bhive; { $name } має формат { $format }.
app-drop-cant-edit = { $name } не можна редагувати: відпустіть, щоб запакувати файли в новий архів
app-drop-add = Відпустіть, щоб додати до { $name }
app-drop-open = Перетягніть архів, щоб відкрити його, або файли, щоб запакувати їх

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Відкрити архів…
palette-open-as-folder = Відкрити архів як папку…
palette-new = Новий архів…
palette-extract = Видобути { $name }…
palette-test = Перевірити { $name }
palette-open-folder = Відкрити { $name } як папку
palette-add-files = Додати файли до { $name }…
palette-add-folder = Додати папку до { $name }…
palette-update = Оновити { $name } з папки…
palette-rename = Перейменувати в архіві { $name }
palette-delete = Видалити вибране з { $name }
palette-convert = Перетворити { $name }…
palette-info = Відомості про { $name }
palette-encoding = Кодування імен для { $name }…
palette-protection = Хто може відкрити { $name }…
palette-sign = Підписати { $name }…
palette-recovery-data = Додати дані відновлення до { $name }…
palette-repair = Виправити { $name }…
palette-close = Закрити { $name }
palette-bench = Тест швидкодії кодеків…
palette-settings = Параметри…
palette-about = Про BeeZip

job-testing = Перевірка { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Додати файли до { $name }
browser-pick-folder-title = Додати папку до { $name }
browser-test-damaged = Архів { $name } пошкоджено
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Усі елементи досі читаються.
browser-test-ok = { $name }: помилок не виявлено
browser-test-checked = { $count ->
    [one] Перевірено { $count } елемент, { $size }.
    [few] Перевірено { $count } елементи, { $size }.
    [many] Перевірено { $count } елементів, { $size }.
   *[other] Перевірено { $count } елемента, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Шлях
browser-up = На рівень вище
browser-up-title = На рівень вище (Backspace)
browser-listing-cancelled = Отримання списку скасовано.
browser-couldnt-open = Не вдалося відкрити { $name }
browser-list-again = Оновити список
browser-open-left = Відкрити те, що залишилося
browser-open-left-hint = Кінця цього архіву немає. BeeZip однаково може показати й видобути файли з того, що є.
browser-opening = Відкриття { $name }…
browser-extract-title = Видобути (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Видобути { $count } елемент
    [few] Видобути { $count } елементи
    [many] Видобути { $count } елементів
   *[other] Видобути { $count } елемента
}
browser-extract-all = Видобути всі
browser-test-title = Перевірити цілісність архіву
browser-test = Перевірити
browser-open-folder = Відкрити як папку
browser-open-folder-title = Відкрити як папку: Провідник показує файли архіву, і будь-яка програма може їх відкрити
browser-info = Відомості про архів
browser-add-files = Додати файли…
browser-add-folder = Додати папку…
browser-update = Оновити з папки…
browser-rename = Перейменувати
browser-rename-title = Перейменувати (F2)
browser-delete = Видалити
browser-delete-title = Видалити (Del)
browser-convert = Перетворити…
browser-convert-title = Перетворити на інший формат…
browser-sign = Підписати…
browser-sign-title = Підписати або видалити підписи…
browser-resize-tree = Змінити розмір дерева папок
browser-resize-preview = Змінити розмір області перегляду
browser-items = { $count ->
    [one] { $count } елемент
    [few] { $count } елементи
    [many] { $count } елементів
   *[other] { $count } елемента
}
browser-selected = Вибрано: { $count }
browser-version-of = Версія { $version } з { $versions }, лише для читання
browser-version = Версія { $version }, лише для читання
browser-cut-short = Останнє редагування перервано
browser-missing-volumes = Не всі томи на місці
browser-short-volumes = Не всі томи цілі
browser-incomplete = Неповний: показано те, що залишилося
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Не можна редагувати: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, стиснуто до { $packed }{ $encrypted ->
    [yes] , зашифрований
   *[no] { "" }
}{ $solid ->
    [yes] , суцільний
   *[no] { "" }
}

job-listing = Читання вмісту { $name }
job-compacting = Ущільнення { $name }
job-repairing = Виправлення { $name }
job-reading-versions = Читання версій { $name }

## An archive's info.

info-reading = Читання…
info-format = Формат
info-version = Версія
# After the version: "3 of 5, read-only".
info-read-only = , лише для читання
info-levels = Рівні
info-entries = Елементи
info-entries-value = { $entries }: { $files ->
    [one] { $files } файл
    [few] { $files } файли
    [many] { $files } файлів
   *[other] { $files } файлу
}, { $dirs ->
    [one] { $dirs } папка
    [few] { $dirs } папки
    [many] { $dirs } папок
   *[other] { $dirs } папки
}, { $links ->
    [one] { $links } посилання
    [few] { $links } посилання
    [many] { $links } посилань
   *[other] { $links } посилання
}
info-size = Розмір
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, стиснуто до { $packed } ({ $ratio })
info-methods = Методи
info-encryption = Шифрування
# { $names } is yes when the names are encrypted too.
info-encryption-none = Немає
info-encryption-some = Деякі елементи{ $names ->
    [yes] , разом з іменами
   *[no] { "" }
}
info-encryption-all = Усі елементи{ $names ->
    [yes] , разом з іменами
   *[no] { "" }
}
info-solid = Суцільний
info-solid-blocks = { $solid ->
    [yes] Так
   *[no] Ні
} ({ $count ->
    [one] { $count } блок
    [few] { $count } блоки
    [many] { $count } блоків
   *[other] { $count } блока
})
info-yes = Так
info-no = Ні
info-sfx = Саморозпакувальний
info-volumes = Томи
info-missing-volumes = Відсутні томи
info-missing-volumes-hint = Файли, хоча б частина байтів яких у них, видобути не можна. Решту можна.
info-short-volumes = Обрізані томи
info-short-volumes-hint = Файли, хоча б частина байтів яких після кінця цих томів, видобути не можна. Решту можна.
info-locked = Заблоковано
info-locked-value = Так, від змін
info-recovery-record = Запис відновлення
info-comment = Коментар
info-note = Примітка

## A .bhive's versions, in its info.

versions-of = { $version } з { $versions }
versions-repair-question = Виправити { $name }?
versions-repair-body = Його редагування було перервано. BeeZip обріже його до версії { $version } — останньої повної, такої, яким архів був до того редагування. Те, що записало редагування, буде втрачено.
versions-repair-body-size = Його редагування було перервано. BeeZip обріже його до версії { $version } — останньої повної, такої, яким архів був до того редагування. Те, що записало редагування ({ $size }), буде втрачено.
versions-repair = Виправити
versions-repair-button = Виправити…
versions-cut-short = Редагування { $name } було перервано.
versions-cut-short-shown = BeeZip показує версію { $version } — останню повну. Дані ({ $size }), які редагування залишило після неї, можна обрізати.
versions-cut-short-shown-earlier = BeeZip показує версію { $version } — останню повну. Дані ({ $size }), які редагування залишило після неї, можна обрізати. Щоб виправити архів, відкрийте його власну вкладку.
versions-title = Версії
versions-description = Кожне редагування дописує файл і зберігає попередню версію, яку можна відкрити лише для читання, доки архів не буде ущільнено.
versions-written = Записано
versions-signed = Підписано
versions-open = Відкрити
versions-current = (поточна)
versions-not-recorded = Не зафіксовано
versions-shown-here = Показано тут
versions-open-current = Відкрити поточну версію
versions-open-version = Відкрити версію { $version }
versions-open-version-title = Відкрити версію { $version } лише для читання на вкладці
versions-earlier-use = Попередні версії займають
versions-compact = Ущільнити…
compact-title = Ущільнити { $name }?
compact-description = BeeZip перезапише його без того, що використовують лише попередні версії. Версії, яких він не збереже, потім не можна буде відкрити.
compact-description-size = BeeZip перезапише його без того, що використовують лише попередні версії ({ $size }, якщо не зберігати жодної). Версії, яких він не збереже, потім не можна буде відкрити.
compact = Ущільнити
compact-keep = Скільки попередніх версій зберегти
compact-keep-none = Залишиться лише поточна версія.
compact-keep-some = { $count ->
    [1] Залишиться поточна версія й одна попередня.
    [one] Залишиться поточна версія й { $count } попередня.
    [few] Залишиться поточна версія й { $count } попередні.
    [many] Залишиться поточна версія й { $count } попередніх.
   *[other] Залишиться поточна версія й { $count } попередньої.
}
compact-recovery-own = Зберегти власні: { $amount }
compact-recovery-none = Немає, як і зараз
compact-recovery-off = Вимкнено: не додавати
compact-recovery-off-hint = Ущільнений архів не матиме даних відновлення.
compact-recovery-own-hint = Один блок на весь ущільнений архів, у тому самому обсязі.

## The tab strip.

tabs-label = Відкриті архіви
tabs-open = Відкрити
tabs-open-title = Відкрити архів (Ctrl+O)
tabs-new = Новий архів
tabs-new-title = Новий архів (Ctrl+N)
tabs-commands = Команди
tabs-commands-title = Усі команди (Ctrl+K)

## The entry list's columns.

column-name = Ім’я
column-size = Розмір
column-packed = Стиснуто
column-modified = Змінено
column-method = Метод
column-crc = CRC
column-encrypted = Зашифровано
column-name-sort = Сортувати за іменем
column-size-sort = Сортувати за розміром
column-packed-sort = Сортувати за стиснутим розміром
column-modified-sort = Сортувати за датою змінення
column-method-sort = Сортувати за методом
column-crc-sort = Сортувати за CRC
column-encrypted-sort = Сортувати за шифруванням
# { $share } is a percentage: "36%".
entries-packed-share = { $share } від розміру
entries-loading = Завантаження

## The folder tree.

tree-label = Папки
tree-open = Розгорнути { $name }
tree-close = Згорнути { $name }
tree-failed = Не вдалося отримати вміст цієї папки.

job-planning = Планування { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Як у параметрах: { $value }

## The extract dialog.

extract-title = Видобути { $name }
extract = Видобути
extract-to-title = Видобути до
extract-show-plan = Показати план
extract-changed-since-signed = { $name } змінено після підписання: те, що ви видобудете, може відрізнятися від того, що створив підписувач.
extract-anyway = Усе одно видобути
extract-destination = Папка призначення
extract-smart = У папку з іменем архіву, якщо в ньому більше одного елемента
extract-all-entries = Усі елементи
extract-selected-none = Вибрані елементи (нічого не вибрано)
extract-selected = Вибрані елементи ({ $count })
extract-existing = Наявні файли
extract-overwrite-ask = Запитувати щоразу
extract-overwrite-always = Замінювати
extract-overwrite-newer = Замінювати, якщо копія в архіві новіша
extract-overwrite-rename = Зберігати обидва (перейменовувати новий)
extract-overwrite-never = Пропускати
extract-password-hint = Лише для зашифрованих елементів.
extract-strip = Відкинути папки
extract-strip-hint = Відкинути стільки початкових папок з кожного шляху.
extract-links = Створювати символьні посилання, які не виходять за межі папки призначення
extract-plan-empty = Нічого не буде видобуто.
extract-plan = { $count ->
    [one] Буде записано { $count } елемент:
    [few] Буде записано { $count } елементи:
    [many] Буде записано { $count } елементів:
   *[other] Буде записано { $count } елемента:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (пропущено: { $why })

job-converting = Перетворення { $name } на { $output }
job-creating = Створення { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Немає
level-name-fast = Швидкий
level-name-balanced = Збалансований
level-name-high = Високий
level-name-max = Максимальний
level-note-none = Без стиснення
level-note-fast = zstd 3: найшвидший
level-note-balanced = zstd 6: швидкий і компактний
level-note-high = LZMA2: менший розмір, набагато повільніше
level-note-max = LZMA2: найменший розмір, найповільніше
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } — найшвидший, { $max } — найменший розмір
# { $value } is a level, or a level's name.
create-default = За замовчуванням: { $value }.
create-default-configured = За замовчуванням: { $value }, з параметрів.
create-recovery-hint = Дає змогу команді «Виправити» побайтно відновити пошкоджені частини архіву.
create-recovery-hint-off = Дає змогу команді «Виправити» побайтно відновити пошкоджені частини архіву. За замовчуванням вимкнено.
create-recovery-hint-configured = Дає змогу команді «Виправити» побайтно відновити пошкоджені частини архіву. За замовчуванням: { $amount }, з параметрів.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (версія { $version })
convert-keep-ways = Зберегти, хто може його відкрити
convert-keep-ways-count = { $count ->
    [one] Зберегти, хто може його відкрити: { $count } спосіб відкриття
    [few] Зберегти, хто може його відкрити: { $count } способи відкриття
    [many] Зберегти, хто може його відкрити: { $count } способів відкриття
   *[other] Зберегти, хто може його відкрити: { $count } способу відкриття
}
create-no-inputs = Додайте файли або папки для пакування.
create-no-output = Виберіть, куди зберегти.
convert-drops-encryption-password = { $name } зашифровано: задайте пароль для нового архіву або запишіть його елементи без пароля.
convert-drops-encryption-way = { $name } зашифровано: задайте спосіб відкриття для нового архіву або запишіть його елементи незашифрованими.
convert-drops-encryption-format = { $name } зашифровано, а { $format } не підтримує шифрування: запишіть його елементи без пароля або виберіть інший формат.
create-weaker-zip = Шифрування zip залишає імена, розміри й дати відкритими, а його паролі швидко підбираються. .bhive приховує все й робить кожну спробу підбору повільною.
create-weaker-7z = Шифрування 7z не помічає змінених байтів, а його паролі швидше підбираються. .bhive приховує все й робить кожну спробу підбору повільною.
create-use-bhive = Використати .bhive
inputs-add-files-title = Додати файли
inputs-add-folders-title = Додати папки
inputs-label = Файли й папки
inputs-list = Вхідні файли
inputs-empty = Додайте файли або папки чи перетягніть їх сюди.
inputs-remove = Прибрати { $name }
convert-title = Перетворити { $name }
convert = Перетворити
create = Створити
create-instead = Натомість файли буде поміщено в новий архів.
convert-source = Джерело
create-save-as = Зберегти як
create-level = Рівень
create-solid = Стискати файли разом: менший розмір, але читання окремого файлу повільніше
create-threads-hint = Порожнє поле — значення з файлу конфігурації; 0 — по одному на ядро.
create-password-hint = Залиште порожнім, щоб не шифрувати.
create-zipcrypto = ZipCrypto (слабке, для старих програм)
create-encrypt-names = Шифрувати також імена файлів
convert-who-can-open = Хто може відкрити
convert-keeps-ways-hint = Новий архів відкривається так само, як { $name }. Згодом це можна змінити в розділі «Хто може це відкрити».
convert-new-ways = Нові способи відкриття, вибрані нижче
convert-decrypt = Записати зашифровані елементи { $name } без пароля
convert-or-password = Або задайте пароль для нового архіву вище.
convert-or-way = Або задайте спосіб відкриття для нового архіву вище.
convert-cant-encrypt = { $format } не підтримує шифрування.
create-volumes = Розділити на томи
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Розмір, наприклад 100m, 4g або 700MB. Порожнє поле — один файл.
create-volumes-none = Немає
create-exclude = Виключити
create-exclude-hint = Один шаблон на рядок, наприклад *.tmp або node_modules.

job-adding-to = Додавання до { $name }
job-checking = Перевірка { $name }
job-updating = Оновлення { $name }

## Adding files to an archive.

edit-overwrite-ask = Запитувати щоразу
edit-overwrite-always = Замінювати елемент архіву
edit-overwrite-newer = Замінювати, якщо файл новіший
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Зберігати обидва, додаючи новий як «ім’я (1)»
edit-overwrite-never = Пропускати файл
add-no-inputs = Додайте файли або папки, які треба помістити в архів.
add-password-names = Введіть пароль архіву: його імена зашифровано.
add-password-new = Введіть пароль для нових файлів або не шифруйте їх.
add-names-encrypted-hint = Імена в архіві зашифровано, тому нові файли отримують його пароль.
add-unencrypted-hint = Нові файли буде додано незашифрованими поруч із зашифрованими.
add-encrypt = Шифрувати нові файли
add-title = Додати до { $name }
add = Додати
add-into = До папки
add-into-hint = Папка всередині архіву; порожнє поле — верхній рівень. Якщо її немає, її буде створено.
add-into-top = Верхній рівень архіву
add-already-there = Уже є
add-already-there-hint = Коли в архіві є елемент із тим самим шляхом, що й файл.
add-method-hint = Для нових файлів.
add-level-whole = Увесь архів буде знову стиснуто з цим рівнем.
add-level-own = Власний рівень архіву, { $level }.
add-protection = Захист
add-protection-hint = Нові файли шифруються так само, як решта, і відкриваються тими самими способами. Щоб змінити, хто може відкрити архів, скористайтеся розділом «Хто може це відкрити».
add-drops-signatures = { $count ->
    [1] Додавання змінює вміст, тому його підпис буде видалено. Підпишіть його знову тут.
    [one] Додавання змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
    [few] Додавання змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
    [many] Додавання змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
   *[other] Додавання змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
}
add-sign-hint = Підписати архів, щойно файли буде додано.

## Updating an archive from a folder.

update-title = Оновити { $name } з папки
update-no-folder = Виберіть папку, з якої оновлювати.
update-nothing = Нічого оновлювати: архів відповідає папці.
update-new = Нові
update-changed = Змінені
update-unchanged = Без змін
update-gone = Зниклі
update-description = Нові файли додаються, а змінені замінюються. Решта архіву лишається без змін.
update = Оновити
update-folder = Папка
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Її файли зберігаються в архіві за шляхом { $path }/, як їх зберігає «Додати папку».
update-folder-placeholder = Папка на диску
update-into-hint = Папка в архіві, до якої її було додано; порожнє поле — верхній рівень.
update-changes = Зміни
update-remove = Вилучати файли, яких більше немає
update-content = Порівнювати вміст (повільніше)
update-content-hint = Файл, байти якого відрізняються, вважається зміненим.
update-time-hint = Файл, розмір або час змінення якого відрізняється, вважається зміненим.
update-protection-hint = Нові файли шифруються так само, як решта, і відкриваються тими самими способами.
update-drops-signatures = { $count ->
    [1] Оновлення змінює вміст, тому його підпис буде видалено. Підпишіть його знову тут.
    [one] Оновлення змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
    [few] Оновлення змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
    [many] Оновлення змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
   *[other] Оновлення змінює вміст, тому його підписи ({ $count }) буде видалено. Підпишіть його знову тут.
}
update-sign-hint = Підписати архів після оновлення.
update-plan = Що зміниться
update-checking = Перевірка { $name }…
update-more = { $count ->
    [one] Ще { $count } зміна
    [few] Ще { $count } зміни
    [many] Ще { $count } змін
   *[other] Ще { $count } зміни
}

job-deleting-from = Видалення з { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Перейменування { $what } в { $name }

sign-again-deleting = Видалення прибрало його підписи. Підписати його знову?
sign-again-renaming = Перейменування прибрало його підписи. Підписати його знову?
delete-cant-undo = Цю дію не можна скасувати.
rename-question = Перейменувати { $from } на { $to }?
rename-new-name = Нове ім’я для { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } змінено
changed-question = Оновити його в { $name }?

## A program opened from an archive.

run-title = Запустити { $name } з { $archive }?
run-description = Програми з архівів можуть зашкодити комп’ютеру. Windows спершу перевіряє програму, як і завантажений файл.
run = Запустити

folders-list = Відкриті папки
folders-heading = Відкриті як папки
folders-copy-of = Копія { $archive }
folders-open-name = Відкрити { $name }
folders-open-in-explorer = Відкрити { $path } у Провіднику
folders-open = Відкрити
folders-close-name = Закрити { $name }
folders-close-hint = Закрити: папку буде прибрано
folders-closing-busy = Закриття…
folders-offer-title = Відкрити { $name } як папку
folders-offer-description = Windows може показувати архіви як папки за допомогою Projected File System — додаткового компонента. Увімкнути його? (Windows попросить дозволу.)
folders-extract-instead = Натомість видобути
folders-turn-on = Увімкнути
folders-offer-note = «Натомість видобути» поміщає копію архіву в папку: вона займає місце на диску, а «Закрити» її видаляє.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Спочатку потрібно перезапустити Windows
folders-no-projfs-restart = Projected File System увімкнено, і вона показуватиме архіви як папки після перезапуску Windows. Натомість BeeZip може видобути копію { $name } у папку.
folders-no-projfs-declined-title = Projected File System не ввімкнено
folders-no-projfs-declined = Windows не отримала дозволу на її ввімкнення. Натомість BeeZip може видобути копію { $name } у папку.
folders-no-projfs-unsupported-title = Ця версія Windows не може показувати архіви як папки
folders-no-projfs-unsupported = Projected File System тут недоступна. Натомість BeeZip може видобути копію { $name } у папку.
folders-no-projfs-failed-title = Не вдалося використати Projected File System
folders-no-projfs-failed = Натомість BeeZip може видобути копію { $name } у папку.
folders-copy-note = Копія займає місце на диску, а «Закрити» її видаляє.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = архіву
folders-move-title = Перемістити файли з { $name } до
folders-close-question = Закрити { $name }?
folders-keep = Залишити
folders-put = Помістити в архів
folders-move = Перемістити…
folders-your-files = Ваші файли
folders-more = і ще { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [1] «Залишити» поміщає його в «{ $folder }» поруч із папкою. «Перемістити…» поміщає його в папку, яку ви виберете.
    [one] «Залишити» поміщає їх у «{ $folder }» поруч із папкою. «Перемістити…» поміщає їх у папку, яку ви виберете.
    [few] «Залишити» поміщає їх у «{ $folder }» поруч із папкою. «Перемістити…» поміщає їх у папку, яку ви виберете.
    [many] «Залишити» поміщає їх у «{ $folder }» поруч із папкою. «Перемістити…» поміщає їх у папку, яку ви виберете.
   *[other] «Залишити» поміщає їх у «{ $folder }» поруч із папкою. «Перемістити…» поміщає їх у папку, яку ви виберете.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [1] «Помістити в архів» додає його до { $archive } і вилучає з архіву те, що зникло з папки.
        [one] «Помістити в архів» додає їх до { $archive } і вилучає з архіву те, що зникло з папки.
        [few] «Помістити в архів» додає їх до { $archive } і вилучає з архіву те, що зникло з папки.
        [many] «Помістити в архів» додає їх до { $archive } і вилучає з архіву те, що зникло з папки.
       *[other] «Помістити в архів» додає їх до { $archive } і вилучає з архіву те, що зникло з папки.
    }
   *[no] { $count ->
        [1] «Помістити в архів» додає його до { $archive }.
        [one] «Помістити в архів» додає їх до { $archive }.
        [few] «Помістити в архів» додає їх до { $archive }.
        [many] «Помістити в архів» додає їх до { $archive }.
       *[other] «Помістити в архів» додає їх до { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Залиште порожнім, щоб не задавати пароль.
password-hide = Приховати пароль
password-show = Показати пароль
password-suggest = Запропонувати
password-suggest-hint = Шість випадкових слів: близько 77 біт
password-cost = Складність підбору
password-cost-standard = Стандартна: близько 0,3 с на відкриття, потрібно 1 ГБ пам’яті
password-cost-strong = Висока: близько 1 с на відкриття, потрібно 2 ГБ пам’яті
filter-certificates = Сертифікати
filter-certificates-with-keys = Сертифікати з ключами
recipients-pick-title = Шифрувати для сертифікатів
recipients-label = Люди й ключі
recipients-hint = Шифрування для чийогось відкритого ключа чи сертифіката: людина відкриває архів своїм закритим ключем.
recipients-chips = Зашифровано для
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… або age1pq1…, або ім’я контакту
recipients-input = Відкритий ключ або контакт
recipients-add-contact = Додати контакт
recipients-add-contact-option = Додати контакт…
recipients-add-certificate = Додати сертифікат
recipients-add-certificate-option = Додати сертифікат…
certificate-file = Файл сертифіката…
protection-recovery-key = Створити ключ відновлення: 48 цифр, які відкривають архів, коли все інше не спрацьовує; показується один раз
protection-this-pc = Дозволити цьому ПК відкривати його за допомогою ключа в TPM, який ніколи не залишає цей ПК
protection-pin = ПІН-код для «Цей ПК»
protection-pin-placeholder = ПІН-код (необов’язково)
protection-pin-hint = TPM захищає ПІН-код від підбору. Без нього будь-хто, хто ввійшов на цей ПК під вашим обліковим записом, може відкрити архів.
protection-security-key = Дозволити відкривати його ключем безпеки: Windows попросить торкнутися ключа
protection-windows-hello = Дозволити відкривати його через Windows Hello: обличчя, відбиток пальця або ПІН-код, лише на цьому ПК
sign-with-pick-title = Підписати файлом сертифіката
sign-with = Чим підписати
sign-with-hint = Підпис показує, хто створив архів і що відтоді в ньому нічого не змінилося.
sign-with-chips = Підписати за допомогою
sign-with-none = Немає ключів підпису: створіть ключ у параметрах
sign-with-dont = Не підписувати
sign-with-add = Додати підписувача…

job-reading-who-can-open = Читання способів відкриття { $name }
job-removing-way = Видалення способу відкриття з { $name }
job-adding-ways = Додавання способів відкриття до { $name }
job-new-key = Створення нового ключа для { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Створити новий ключ
new-key-description = Кожен файл буде повторно зашифровано новим ключем, а кожен спосіб відкриття — перебудовано, тож той, хто зберіг старий ключ, не зможе відкрити наступні версії.
new-key-recipients = Перебудувати способи відкриття для цих людей? Архів повідомляє, хто вони, але будь-хто, хто мав його ключ, міг це змінити: перевірте кожен ключ або сертифікат.
new-key-recipients-list = Одержувачі
new-key-recipient-own = { $way }, ваш ключ { $name }
new-key-recipient-contact = { $way }, ваш контакт { $name }
new-key-certificate = Тут відомий лише суб’єкт сертифіката, як його вказує архів: перш ніж перебудовувати, уточніть у власника.
new-key-password-hint = { $count ->
    [1] Введіть його пароль ще раз або новий: старий не можна прочитати назад. Залиште порожнім, щоб видалити пароль.
    [one] Введіть його пароль ще раз або новий: старий не можна прочитати назад. Архів має { $count } пароль; новий ключ матиме один. Залиште порожнім, щоб видалити пароль.
    [few] Введіть його пароль ще раз або новий: старий не можна прочитати назад. Архів має { $count } паролі; новий ключ матиме один. Залиште порожнім, щоб видалити пароль.
    [many] Введіть його пароль ще раз або новий: старий не можна прочитати назад. Архів має { $count } паролів; новий ключ матиме один. Залиште порожнім, щоб видалити пароль.
   *[other] Введіть його пароль ще раз або новий: старий не можна прочитати назад. Архів має { $count } пароля; новий ключ матиме один. Залиште порожнім, щоб видалити пароль.
}
new-key-recovery-key = Ключ відновлення буде замінено новим, який буде показано один раз: старий перестане працювати.
new-key-security-key = Кожен ключ безпеки потребує дотику.
new-key-windows-hello = Windows Hello попросить ваше обличчя, відбиток пальця або ПІН-код.
new-key-this-pc = Цей ПК може запитати свій ПІН-код.
new-key-keep-portable = Залиште принаймні один спосіб відкриття, який працює на іншому комп’ютері.
who-remove-question = Видалити { $way } з { $name }?
who-remove-body = Він більше не відкриватиме архів. Той, хто відкривав архів раніше, міг зберегти його ключ: новий ключ закриє йому доступ до наступних версій.
remove = Видалити
who-title = Хто може відкрити { $name }
who-new-key-hint = Повторно зашифрувати все новим ключем
who-new-key = Новий ключ…
who-add-to-archive = Додати до архіву
who-add-way = Додати спосіб відкриття…
who-reading = Читання…
who-ways = Способи відкриття
who-your-key = (ваш ключ { $name })
who-contact = (контакт { $name })
who-this-pc-only = Лише на цьому ПК.
who-post-quantum = Постквантовий.
who-classic = Класичний: квантовий комп’ютер міг би його відкрити.
who-last-stays = Останній спосіб відкриття, що працює на іншому комп’ютері, залишається
who-resists-quantum = Стійкий до квантових комп’ютерів: усі способи відкриття постквантові.
who-doesnt-resist-quantum = Не стійкий до квантових комп’ютерів: деякі способи відкриття використовують класичні ключі.
who-removing-note = Видалити спосіб відкриття не означає забрати доступ: той, хто відкривав архів раніше, міг зберегти його ключ. Новий ключ закриває йому доступ до наступних версій.
who-add-password = Додати пароль
who-add-password-hint = Залиште порожнім, щоб не додавати пароль.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Використати ключ безпеки або Windows Hello
unlock-use-this-pc = Використати Цей ПК або ваш сертифікат
unlock-use-certificate = Використати ваш сертифікат
unlock-use-key = Використати ваш ключ
unlock-use-password = Використати пароль
unlock-use-recovery-key = Використати ключ відновлення
unlock-note-security-key = Windows попросить торкнутися ключа, ввести ПІН-код або показати обличчя.
unlock-note-pin = Windows може запитати ПІН-код.
unlock-with-this-pc = Розблокувати через Цей ПК
unlock-pin-warning = Після кількох неправильних ПІН-кодів Windows блокує TPM на кілька годин. Якщо ви не впевнені, відкрийте архів іншим способом.
unlock = Розблокувати
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: архів зашифровано.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Не вдалося відкрити: { $reason }
unlock-failed = Не вдалося відкрити. Спробуйте ще раз або іншим способом.
unlock-recovery-key-hint = 48 цифр, 8 груп по 6.
unlock-here = На цьому комп’ютері
unlock-elsewhere = Інші способи відкриття
unlock-not-here = { $way }: не на цьому комп’ютері
unlock-this-job = BeeZip використовує введене лише для цього завдання й ніколи його не зберігає.

job-signing = Підписування { $name }
job-removing-signatures = Видалення підписів з { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Ключ відновлення BeeZip для { $name }
recovery-key-sheet-opens = Він відкриває { $path }, коли всі інші способи відкриття не спрацьовують.
recovery-key-sheet-keep-away = Будь-хто, хто має цей ключ, може відкрити архів: зберігайте його в безпечному місці, окремо від архіву.
recovery-key-sheet-keep = Будь-хто, хто має цей ключ, може відкрити архів: зберігайте його в безпечному місці.
recovery-key-copied = Скопійовано. Вставте його в безпечне місце, перш ніж копіювати щось інше.
recovery-key-no-clipboard = Немає доступу до буфера обміну. Виділіть ключ і скопіюйте його.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } ключ відновлення.txt
recovery-key-saved = Збережено в { $path }. Зберігайте файл деінде, не поруч з архівом.
recovery-key-saving = Збереження ключа відновлення
recovery-key-printed = Надіслано на принтер. Зберігайте сторінку в безпечному місці.
recovery-key-title = Ваш ключ відновлення
recovery-key-description = Він відкриває { $name }, коли всі інші способи відкриття не спрацьовують. BeeZip показує його лише цей раз і не зберігає.
recovery-key-copy = Копіювати
recovery-key-save = Зберегти…
recovery-key-print = Друк…
recovery-key-keep-hint = Будь-хто, хто має його, може відкрити архів. Зберігайте його окремо від архіву: на папері або в менеджері паролів.
recovery-key-noted = Ключ записано

## Signing a .bhive.

sign-title = Підписати { $name }
sign-description = Підпис показує, хто створив вміст і що відтоді нічого не змінилося. Зміна того, хто може відкрити архів, зберігає підписи; зміна його файлів їх видаляє.
sign = Підписати
sign-its-signatures = Його підписи
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Видалити підпис: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Ваші ключі, якими його вже підписано: { $names }.

job-adding-contact = Додавання { $name } до ваших контактів

## A .bhive's signatures.

signature-status-valid = Дійсний
signature-status-changed = Не збігається: архів змінено після підписання
signature-status-unknown-algorithm = Не вдалося перевірити: алгоритм, невідомий BeeZip
signature-status-not-checked = Не вдалося перевірити
contact-added = { $name } тепер у контактах
contact-added-body = Відтепер їхні підписи показуватимуть це ім’я.
contact-adding = Додавання контакту
contact-name = Ім’я контакту
contact-name-placeholder = Ім’я
contact-add = Додати до контактів
signature-check-certificate = Система не довіряє цьому сертифікату. Перш ніж додавати підписувача, звірте з ним відбиток сертифіката, { $fingerprint }, — телефоном або особисто.
signature-check-fingerprint = Перш ніж додавати підписувача, звірте з ним відбиток — телефоном або особисто.
signatures-title = Підписи архіву { $name }
signature-signed-by = Підписувач
signature-certificate-for = Сертифікат для
signature-as-certificate-says = { $subject }, як зазначено в сертифікаті
signature-status = Стан
signature-known = Відомий
signature-not-known = Ні: це не ваш ключ, не ключ контакту й не сертифікат, якому довіряє система
signature-fingerprint = Відбиток
signature-certificate-fingerprint = Відбиток сертифіката
signature-issued-by = Ким видано
signature-algorithm = Алгоритм
signature-algorithm-post-quantum = { $name }, постквантовий
signature-signed-at = Час підписання
signature-claimed = { $time }, за словами підписувача: не доведено
signature-note = Примітка
# { $note } comes from the engine, in English.
signature-cant-add = Не вдалося додати до ваших контактів: { $note }.
signature-untrusted = Система не довіряє цьому сертифікату. Перш ніж довіряти тому, що підписано, звірте відбиток із підписувачем.
signature = Підпис
signature-line-certificate-for = сертифікат для { $subject }
signature-details = Докладно…

job-adding-recovery-data = Додавання даних відновлення до { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Схоже, { $name } пошкоджено. Його дані відновлення можуть це виправити.
damage-looks-because = Схоже, { $name } пошкоджено: { $message }. Його дані відновлення можуть це виправити.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Те, чого не вдасться виправити, втрачено: { $message }.
damage-reads-in-full = Усі елементи досі повністю читаються.
damage-uncovered = { $name } пошкоджено там, де його не охоплюють дані відновлення.
damage-uncovered-because = { $name } пошкоджено там, де його не охоплюють дані відновлення: { $message }.
damage = Пошкодження
repair-button = Виправити…
damage-has-recovery-data = Архів має дані відновлення, які можуть це виправити.
recovery-remove-question = Видалити дані відновлення з { $name }?
recovery-remove-body = BeeZip перезапише архів без них, як під час ущільнення. Після цього «Виправити» не зможе усунути його пошкодження.
recovery-none = Немає
recovery-add-button = Додати дані відновлення…
recovery-remove-hint = Перезаписати архів без даних відновлення
recovery-remove-button = Видалити…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Вони { $mends }; { $before } → { $after }.
recovery-added = До { $name } додано дані відновлення
recovery-add-title = Додати дані відновлення до { $name }
recovery-add-description = Дані відновлення дають змогу команді «Виправити» побайтно відновлювати пошкоджені частини архіву. Їх додають у кінець файлу, тому вони не потребують пароля, зберігають підписи й не додають нової версії.
recovery-adding = Додавання…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Архів уже має дані відновлення: { $line }. Те, що ви додасте, охопить увесь архів; наявні дані залишаться, доки архів не буде ущільнено.
recovery-amount = Обсяг
recovery-amount-hint = Частка від розміру архіву. Більший обсяг виправляє більше пошкоджень і стільки ж додає до файлу.

## Repairing a damaged .bhive.

repair-no-file = Виберіть файл для запису.
repair-same-file = Виберіть інший файл або виправте архів на місці.
repair-lost = { $count ->
    [one] { $count } частина мала більше пошкоджень, ніж виправляють дані відновлення, і залишилася як була: файли з байтами в ній не можна прочитати.
    [few] { $count } частини мали більше пошкоджень, ніж виправляють дані відновлення, і залишилися як були: файли з байтами в них не можна прочитати.
    [many] { $count } частин мали більше пошкоджень, ніж виправляють дані відновлення, і залишилися як були: файли з байтами в них не можна прочитати.
   *[other] { $count } частини мали більше пошкоджень, ніж виправляють дані відновлення, і залишилися як були: файли з байтами в них не можна прочитати.
}
repair-cut-short = Редагування архіву було перервано: виправлений архів обрізано до версії { $version } — останньої повної ({ $before } → { $after }).
repair-nothing-mended = У { $name } нічого не вдалося виправити.
repair-nothing-needed = У { $name } нічого не потрібно було виправляти.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Побайтно відновлено { $rebuilt }.
repair-mended-where-it-is = { $name } виправлено на місці.
repair-title = Виправити { $name }
repair-showing = Показ виправленого архіву
repair-open-it = Відкрити його
repair-mended-archive-label = Виправлений архів:
repair-description = BeeZip перевіряє архів за його даними відновлення й побайтно відновлює пошкоджене.
repair-repairing = Виправлення…
repair = Виправити
repair-mended-archive = Виправлений архів
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Поруч, під іменем { $name }
repair-to-file = В інший файл
repair-the-mended-archive = Виправлений архів
repair-in-place = Поверх { $name }, на місці
repair-failing-disk = Якщо диск виходить з ладу, безпечніше записати новий файл в інше місце.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Скасовано. Файли, які завдання почало записувати, видалено.
job-cancelled = Скасовано.
# A line in a job's copied log.
job-log-warning = Попередження: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Буде змінено { $count } елемент у { $name }
    [few] Буде змінено { $count } елементи в { $name }
    [many] Буде змінено { $count } елементів у { $name }
   *[other] Буде змінено { $count } елемента в { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] додано { $count } файл
    [few] додано { $count } файли
    [many] додано { $count } файлів
   *[other] додано { $count } файлу
}
edit-replaced = { $count ->
    [one] замінено { $count } елемент
    [few] замінено { $count } елементи
    [many] замінено { $count } елементів
   *[other] замінено { $count } елемента
}
edit-removed = { $count ->
    [one] видалено { $count } елемент
    [few] видалено { $count } елементи
    [many] видалено { $count } елементів
   *[other] видалено { $count } елемента
}
edit-renamed = { $count ->
    [one] перейменовано { $count } елемент
    [few] перейменовано { $count } елементи
    [many] перейменовано { $count } елементів
   *[other] перейменовано { $count } елемента
}
# The last part was added files.
edit-done-to = { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name }: { $parts }
# The last part was removed entries.
edit-done-from = { $name }: { $parts }
edit-nothing = У { $name } нічого не змінено
edit-unchanged = { $count ->
    [one] { $count } файл без змін
    [few] { $count } файли без змін
    [many] { $count } файлів без змін
   *[other] { $count } файлу без змін
}
edit-in-place = збережено на місці
edit-copied = { $count ->
    [one] { $count } елемент скопійовано як є
    [few] { $count } елементи скопійовано як є
    [many] { $count } елементів скопійовано як є
   *[other] { $count } елемента скопійовано як є
}
edit-recompressed = { $count ->
    [one] { $count } елемент стиснуто повторно
    [few] { $count } елементи стиснуто повторно
    [many] { $count } елементів стиснуто повторно
   *[other] { $count } елемента стиснуто повторно
}
edit-skipped = { $count ->
    [one] { $count } файл пропущено
    [few] { $count } файли пропущено
    [many] { $count } файлів пропущено
   *[other] { $count } файлу пропущено
}
edit-unencrypted = { $count ->
    [one] { $count } новий файл не зашифровано
    [few] { $count } нові файли не зашифровано
    [many] { $count } нових файлів не зашифровано
   *[other] { $count } нового файлу не зашифровано
}
summary-volumes = { $count ->
    [one] { $count } том
    [few] { $count } томи
    [many] { $count } томів
   *[other] { $count } тому
}
summary-extract-would = { $count ->
    [one] Буде видобуто { $count } елемент до { $dest }
    [few] Буде видобуто { $count } елементи до { $dest }
    [many] Буде видобуто { $count } елементів до { $dest }
   *[other] Буде видобуто { $count } елемента до { $dest }
}
summary-skipped = пропущено: { $count }
summary-renamed = перейменовано: { $count }
summary-extracted = { $count ->
    [one] Видобуто { $count } файл, { $size }, до { $dest }
    [few] Видобуто { $count } файли, { $size }, до { $dest }
    [many] Видобуто { $count } файлів, { $size }, до { $dest }
   *[other] Видобуто { $count } файлу, { $size }, до { $dest }
}
summary-create-would = { $count ->
    [one] Буде додано { $count } елемент
    [few] Буде додано { $count } елементи
    [many] Буде додано { $count } елементів
   *[other] Буде додано { $count } елемента
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Записано { $what }: { $count } файл, { $before } стиснуто до { $after } ({ $ratio })
    [few] Записано { $what }: { $count } файли, { $before } стиснуто до { $after } ({ $ratio })
    [many] Записано { $what }: { $count } файлів, { $before } стиснуто до { $after } ({ $ratio })
   *[other] Записано { $what }: { $count } файлу, { $before } стиснуто до { $after } ({ $ratio })
}
summary-tested = { $count ->
    [1] { $count } елемент у порядку (прочитано { $size })
    [one] Усі { $count } елемент у порядку (прочитано { $size })
    [few] Усі { $count } елементи в порядку (прочитано { $size })
    [many] Усі { $count } елементів у порядку (прочитано { $size })
   *[other] Усі { $count } елемента в порядку (прочитано { $size })
}
summary-versions = { $count ->
    [one] { $count } версія
    [few] { $count } версії
    [many] { $count } версій
   *[other] { $count } версії
}
summary-versions-cut-short = { $count ->
    [one] { $count } версія; останнє редагування перервано
    [few] { $count } версії; останнє редагування перервано
    [many] { $count } версій; останнє редагування перервано
   *[other] { $count } версії; останнє редагування перервано
}
summary-compacted = { $count ->
    [one] { $name } ущільнено, збережено { $count } версію
    [few] { $name } ущільнено, збережено { $count } версії
    [many] { $name } ущільнено, збережено { $count } версій
   *[other] { $name } ущільнено, збережено { $count } версії
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = До { $name } додано дані відновлення: вони { $mends }
summary-convert-would = { $count ->
    [one] Буде записано { $count } елемент
    [few] Буде записано { $count } елементи
    [many] Буде записано { $count } елементів
   *[other] Буде записано { $count } елемента
}
summary-converted = { $count ->
    [one] Записано { $what }: { $count } файл, { $before } → { $after }
    [few] Записано { $what }: { $count } файли, { $before } → { $after }
    [many] Записано { $what }: { $count } файлів, { $before } → { $after }
   *[other] Записано { $what }: { $count } файлу, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } елемент, який формат не підтримує, пропущено
    [few] { $text }; { $count } елементи, які формат не підтримує, пропущено
    [many] { $text }; { $count } елементів, які формат не підтримує, пропущено
   *[other] { $text }; { $count } елемента, які формат не підтримує, пропущено
}
summary-opened = Відкрито { $path }
summary-wrote = Записано { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [1] { $count } спосіб відкриття, постквантовий
        [one] { $count } спосіб відкриття, усі постквантові
        [few] { $count } способи відкриття, усі постквантові
        [many] { $count } способів відкриття, усі постквантові
       *[other] { $count } способу відкриття, усі постквантові
    }
    [some] { $count ->
        [1] { $count } спосіб відкриття, класичний
        [one] { $count } спосіб відкриття, деякі з них класичні
        [few] { $count } способи відкриття, деякі з них класичні
        [many] { $count } способів відкриття, деякі з них класичні
       *[other] { $count } способу відкриття, деякі з них класичні
    }
   *[none] { $count ->
        [one] { $count } спосіб відкриття
        [few] { $count } способи відкриття
        [many] { $count } способів відкриття
       *[other] { $count } способу відкриття
    }
}
summary-signatures = { $count ->
    [0] Тепер підписів немає
    [one] Тепер { $count } підпис
    [few] Тепер { $count } підписи
    [many] Тепер { $count } підписів
   *[other] Тепер { $count } підпису
}
summary-folders = { $count ->
    [one] { $count } відкрита папка
    [few] { $count } відкриті папки
    [many] { $count } відкритих папок
   *[other] { $count } відкритої папки
}
summary-projfs-on = Windows Projected File System: увімкнено
summary-projfs-off = Windows Projected File System: вимкнено
summary-projfs-restart_needed = Windows Projected File System: запрацює після перезапуску Windows
summary-projfs-unsupported = Windows Projected File System: тут недоступна
summary-enabled-on = Windows Projected File System увімкнено
summary-enabled-restart_needed = Windows Projected File System увімкнено: вона запрацює після перезапуску Windows
summary-enabled-declined = Windows Projected File System не ввімкнено: Windows не отримала дозволу
summary-key-made = Створено { $name } ({ $fingerprint })
summary-key-added = Додано { $name } ({ $fingerprint })
summary-key-deleted = Видалено { $name }
summary-key-exported = Ключ експортовано
summary-keys = { $count ->
    [one] { $count } ключ
    [few] { $count } ключі
    [many] { $count } ключів
   *[other] { $count } ключа
}
summary-certificates = { $count ->
    [one] { $count } сертифікат
    [few] { $count } сертифікати
    [many] { $count } сертифікатів
   *[other] { $count } сертифіката
}
job-no-clipboard = Немає доступу до буфера обміну
job-no-clipboard-body = Натомість виділіть текст завдання й скопіюйте його.
job-copy-hint = Копіювати назву, результат і журнал завдання
job-copied = Скопійовано
job-progress-bytes = { $done } з { $total }
job-progress-entries = { $count ->
    [one] { $done } з { $count } елемента
    [few] { $done } з { $count } елементів
    [many] { $done } з { $count } елементів
   *[other] { $done } з { $count } елемента
}
job-progress-entries-done = { $count ->
    [one] { $count } елемент
    [few] { $count } елементи
    [many] { $count } елементів
   *[other] { $count } елемента
}
job-not-done = Не виконано
job-hide-log = Сховати журнал
job-log = Журнал ({ $count })
job-show-report = Показати звіт
job-log-label = { $title }: журнал
job-log-more = { $count ->
    [one] Ще { $count } рядок: «Копіювати» копіює весь журнал.
    [few] Ще { $count } рядки: «Копіювати» копіює весь журнал.
    [many] Ще { $count } рядків: «Копіювати» копіює весь журнал.
   *[other] Ще { $count } рядка: «Копіювати» копіює весь журнал.
}
jobs-none = Немає завдань
jobs-finished = { $count ->
    [one] { $count } завершене завдання
    [few] { $count } завершені завдання
    [many] { $count } завершених завдань
   *[other] { $count } завершеного завдання
}
jobs-running = { $count ->
    [one] { $count } завдання виконується
    [few] { $count } завдання виконуються
    [many] { $count } завдань виконується
   *[other] { $count } завдання виконується
}
jobs = Завдання
jobs-resize = Змінити розмір списку завдань
jobs-clear = Очистити завершені
jobs-hide = Сховати
jobs-show = Показати
jobs-list = Список завдань

## The report of an extraction that met unsafe entries.

report-title = Елементи, видобуті не так, як їх збережено
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Пропущено ({ $count })
report-renamed = Перейменовано ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = записано як
report-empty = Звіт порожній.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Нічого не записано. Те, чого не вдасться виправити, втрачено; видобування все одно дістане всі файли, яких не торкнулося пошкодження.
job-window-not-extracted = Не видобуто: архів змінено після підписання.
job-window-changed-title = { $name } змінено після підписання
job-window-dont-extract = Не видобувати
job-window-extract-anyway = Усе одно видобути
job-window-changed-warning = Те, що ви видобудете, може відрізнятися від того, що створив підписувач.
job-window-already-there = { $name } уже існує
job-window-skip = Пропустити
job-window-keep-both = Зберегти обидва
job-window-replace = Замінити
job-window-add-to-it = Додати до нього
job-window-add-to-it-hint = «Додати до нього» додає файли до наявного архіву й запитує про ті, що в ньому вже є.
job-window-keep-both-hint = «Зберегти обидва» записує { $name } поруч.
# How long a job has left: "2 min left".
job-time-left = Залишилося { $time }
job-window-open-folder = Відкрити папку
job-window-skipped = Пропущено: архів залишено без змін.
job-window-done = Готово
job-window-cancelled = Скасовано
job-window-failed = { $title }: помилка
job-window-some-failed = Готово, з помилками: { $failed } з { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } з { $count }
job-window-results = Результати

## Password and overwrite prompts.

password-needed = Потрібен пароль
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: «{ $name }» зашифровано.
password-this-job = BeeZip використовує його лише для цього завдання й ніколи не зберігає.
overwrite-Replace = Замінити
overwrite-ReplaceAll = Замінити все
overwrite-Skip = Пропустити
overwrite-SkipAll = Пропустити все
overwrite-Rename = Зберегти обидва
overwrite-already-in = { $name } уже є в { $archive }
overwrite-exists = Файл із таким ім’ям уже існує
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = «Замінити» ставить новий файл на його місце; «Зберегти обидва» додає його під новим ім’ям, наприклад «ім’я (1).txt».
overwrite-extracting-hint = «Зберегти обидва» видобуває його під новим ім’ям, наприклад «ім’я (1).txt».

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = усі
bench-cell-all-threads = { $cell }, усі потоки
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } потік
    [few] { $cell }, { $count } потоки
    [many] { $cell }, { $count } потоків
   *[other] { $cell }, { $count } потоку
}
bench-mbps = { $speed } МБ/с
bench-seconds = { $seconds } с
bench-speed-across = Показана швидкість
bench-compression-speed = Швидкість стиснення
bench-decompression-speed = Швидкість розпакування
bench-codecs = Кодеки
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 потік · ■ кілька потоків · ◆ усі потоки
bench-empty = Кожна комірка з’явиться тут, щойно її буде завершено.
bench-axis-compression = Швидкість стиснення, МБ/с (логарифмічна шкала)
bench-axis-decompression = Швидкість розпакування, МБ/с (логарифмічна шкала)
bench-axis-size = Розмір після стиснення (менший — вище)
bench-tip-size = { $percent } розміру ({ $size })
bench-tip-compressing = Стиснення: { $speed }, { $memory } пам’яті
bench-tip-decompressing = Розпакування: { $speed }, { $memory } пам’яті
bench-results = Результати тесту швидкодії
bench-codec = Кодек
bench-compressing = Стиснення
bench-decompressing = Розпакування
bench-memory-compressing = Пам’ять під час стиснення
bench-memory-decompressing = Пам’ять під час розпакування
bench-time = Час
# { $error } comes from the engine, in English.
bench-cell-failed = Помилка: { $error }
bench-grid-default = Поширені кодеки й рівні (близько 10 секунд)
bench-grid-full = Усі кодеки на всіх рівнях (кілька хвилин)
bench-grid-threads = zstd і xz на 1, 4 і всіх потоках (64 МБ, близько хвилини)
bench = Тест швидкодії
bench-pick-title = Тест швидкодії на файлі
bench-description = Кожен кодек стискає й розпаковує зразок у пам’яті. Нічого не записується.
bench-sample = Зразок
bench-sample-own = Власний зразок BeeZip: 8 МБ тексту, JSON, коду, двійкових таблиць і випадкових байтів
bench-sample-file = Файл, прочитаний 16 фрагментами по всій довжині
bench-file = Файл
bench-cells-label = Комірки
bench-cancelled = { $cells ->
    [one] Скасовано після { $cells } комірки, { $secs } с.
    [few] Скасовано після { $cells } комірок, { $secs } с.
    [many] Скасовано після { $cells } комірок, { $secs } с.
   *[other] Скасовано після { $cells } комірки, { $secs } с.
}
bench-done = { $cells ->
    [one] { $cells } комірка за { $secs } с; логічних процесорів: { $cpus }.
    [few] { $cells } комірки за { $secs } с; логічних процесорів: { $cpus }.
    [many] { $cells } комірок за { $secs } с; логічних процесорів: { $cpus }.
   *[other] { $cells } комірки за { $secs } с; логічних процесорів: { $cpus }.
}
bench-failed = Не вдалося: { $count }.
bench-cell-of = Комірка { $cell } з { $count }: { $current }
bench-preparing = Підготовка зразка…

## About BeeZip, and the update banner.

about-notices-failed = Не вдалося завантажити повідомлення. THIRD_PARTY_NOTICES.md лежить поруч із BeeZip.exe.
about-loading = Завантаження…
about-checking = Перевірка…
about-up-to-date = BeeZip { $version } — найновіша версія.
about-available-download = Доступна версія BeeZip { $version }: її можна завантажити з банера під вкладками.
about-available-install = Доступна версія BeeZip { $version }: її можна інсталювати з банера під вкладками.
about-store = Microsoft Store оновлює цю копію BeeZip.
about-check = Перевірити наявність оновлень
about-update-check = Перевірка оновлень
about-title = Про BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, збірка { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, збірка { $profile }, коміт { $commit }.
about-license = Ліцензія MIT або Apache-2.0 на ваш вибір.
about-formats = Формати
about-read = Читання
about-encrypt = Шифрування
about-codecs = Кодеки: { $codecs }. Будь-який формат можна розділити на томи («a.zip.001»…), а багатотомний архів відкривається з будь-якої його частини.
about-notices = Повідомлення сторонніх розробників
update-downloading-share = Завантаження… { $share }
update-downloading = Завантаження…
update-waiting = { $count ->
    [1] Очікування завершення завдання…
    [one] Очікування завершення { $count } завдання…
    [few] Очікування завершення { $count } завдань…
    [many] Очікування завершення { $count } завдань…
   *[other] Очікування завершення { $count } завдання…
}
update-installing = Інсталяція; BeeZip перезапуститься…
update-available = Доступна версія BeeZip { $version }.
update-whats-new = Що нового
update-download = Завантажити
update-when-jobs-finish = Оновити після завершення завдань
update-and-restart = Оновити й перезапустити

## Copy as CLI.

cli-no-clipboard = Немає доступу до буфера обміну. Виділіть рядок вище й скопіюйте його.
cli-copy-hint = Копіювати команду beezip, яка робить те саме
cli-copy = Копіювати як команду
cli-password-left-out = Пароль не включено; команда запитає його.

## The preview pane.

preview-too-big = Розмір цього зображення перевищує 16 МБ — це забагато для попереднього перегляду. Видобудьте його, щоб відкрити.
preview-cancelled = Попередній перегляд скасовано.
preview-first-64k = Показано перші 64 КБ.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Деякі байти не є UTF-8 і показані як �.
preview-load-more = Завантажити більше
preview-sha256-no-clipboard = Натомість виділіть SHA-256 і скопіюйте його.
preview-copy-sha256 = Копіювати SHA-256
preview-copy-sha256-hint = Копіювати SHA-256 файлу
preview-select = Виберіть файл для попереднього перегляду.
preview-solid = Це суцільний архів: попередній перегляд файлу декодує все, що збережено перед ним у його блоці, а це може тривати певний час.
preview-files = Попередній перегляд файлів

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Команди
palette-placeholder = Введіть команду або дію…
palette-no-match = Немає відповідних команд.
# The list of what matches what was typed, for screen readers.
palette-matches = Пропозиції
form-no-arguments = Ця команда не має аргументів.
form-choose = Вибрати…
form-default = За замовчуванням
form-one-per-line = По одному на рядок

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (двічі клацніть, щоб повернути ширину за замовчуванням)
splitter-hint-height = { $label } (двічі клацніть, щоб повернути висоту за замовчуванням)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Відкриває архіви, постквантовий (age1pq1…)
key-kind-classic = Відкриває архіви, класичний (age1…), для старіших інструментів age
key-kind-signing = Підписує архіви (bzsig1…)
key-kind-short-post-quantum = Відкриває архіви, постквантовий
key-kind-short-classic = Відкриває архіви, класичний
key-kind-short-signing = Підписує архіви
key-kind-short-certificate = Сертифікат
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, видавець: { $issuer }
contact-certificate-self = { $who }, самопідписаний
contact-certificate-until = { $text }, дійсний до { $day }
contact-certificate-expired = { $text }, термін дії минув { $day }
keys-sealed-windows = Закриті ключі зберігаються захищеними Windows для вашого облікового запису й ніколи не залишають цей ПК, якщо ви не створите їх резервну копію.
keys-sealed-macos = Закриті ключі зберігаються у вашій в’язці ключів входу й ніколи не залишають цей Mac, якщо ви не створите їх резервну копію.
keys-sealed-other = Закриті ключі зберігаються у файлах, які можете читати лише ви, як це роблять age і ssh.
keys-no-clipboard-body = Клацніть вікно й спробуйте ще раз.
keys-backup-title = Резервна копія { $name }
keys-backup-description = Будь-хто, хто має це, може відкрити те, що відкриває ключ, або підписувати від вашого імені. Зберігайте це офлайн, у безпечному місці.
keys-private-copied = Закритий ключ скопійовано
keys-certificate-copied = Сертифікат { $name } скопійовано
keys-public-copied = Відкритий ключ { $name } скопійовано
keys-show-private-question = Показати закритий ключ { $name }?
keys-show-private-body = { $signing ->
    [yes] Будь-хто, хто його має, може відкрити те, що він відкриває, або підписувати від вашого імені.
   *[no] Будь-хто, хто його має, може відкрити те, що він відкриває.
}
keys-show-it = Показати
keys-delete-own-signing = Ви більше не зможете підписувати цим ключем.
keys-delete-own = Архіви, які відкриває лише цей ключ, більше не можна буде відкрити.
keys-delete-contact = Під час створення архівів його більше не буде запропоновано.
keys-delete-question = Видалити { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, додано { $date }
# { $reason } comes from the system, in English.
keys-refused = Розпізнає їхні підписи; шифрувати архіви для нього не можна: { $reason }
keys-copy-certificate = Копіювати сертифікат { $name }
keys-copy-public = Копіювати відкритий ключ { $name }
keys-copy-certificate-hint = Копіювати сертифікат (PEM)
keys-copy-public-hint = Копіювати відкритий ключ, щоб поділитися ним
keys-backup-hint = Показати закритий ключ для резервної копії
keys-backup = Резервна копія…
keys-delete-name = Видалити { $name }
keys-ready = Ключ { $name } готовий
keys-ready-signing = Виберіть його в полі «Чим підписати».
keys-ready-share = Поділіться його відкритим ключем, щоб інші могли шифрувати для вас.
keys-make = Створити ключ
keys-name-placeholder = Назва, наприклад Робота
keys-what-for = Призначення
keys-make-button = Створити
keys-add = Додати ключ або сертифікат
filter-keys-certificates = Ключі й сертифікати
keys-one-of-yours = { $name } — один із ваших ключів
keys-add-hint = Відкритий ключ (age1…, age1pq1…, bzsig1…) або чийсь сертифікат (.cer, .crt, .der, .pem) стає контактом; закритий ключ стає вашим.
keys-whose = Чий він
keys-paste-instead = Натомість вставити
keys-key = Ключ
keys-paste-placeholder = Вставте сюди ключ або сертифікат
keys-from-file = З файлу…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Можна шифрувати для нього й підписувати ним
certificate-can-encrypt = Можна шифрувати для нього
certificate-can-sign = Можна підписувати ним
certificate-cant = Не можна використати
certificate-key-software = закритий ключ тут
certificate-key-smart-card = закритий ключ на смарт-картці
certificate-key-tpm = закритий ключ у TPM
certificate-key-file = закритий ключ у файлі
certificate-no-key = закритого ключа тут немає
certificate-untrusted = система йому не довіряє
certificate-expired = термін дії минув
certificates-list-failed = Не вдалося отримати список сертифікатів: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Жоден сертифікат у сховищах «Особисті» та «Інші користувачі» не може шифрувати чи підписувати.
certificates-none-macos = Жоден сертифікат у вашій в’язці ключів не може шифрувати чи підписувати.
certificates-none-other = У Linux сертифікати беруться з файлів: виберіть файл у полі «Люди й ключі».
certificates-title = Сертифікати
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Ким видано: { $issuer }, { $algorithm }, дійсний до { $date }
certificate-line-store = Ким видано: { $issuer }, { $algorithm }, дійсний до { $date }, сховище «{ $store }»
certificate-store-other-people = Інші користувачі
certificate-store-personal = Особисті
certificate-cant-encrypt = Не можна шифрувати: { $reason }
keys-yours = Ваші ключі
# { $sealed } says where the private keys are kept.
keys-yours-description = Ключі, для яких можна шифрувати архіви, і ключі, якими їх підписують. { $sealed }
keys-list-failed = Не вдалося отримати список ваших ключів: { $error }
keys-none = Ключів ще немає.
keys-contacts = Контакти
keys-contacts-description = Відкриті ключі й сертифікати інших людей, за іменами: щоб шифрувати для них і розпізнавати їхні підписи.
keys-no-contacts = Контактів ще немає.
certificates-description = Наявні в системі сертифікати, якими можна шифрувати або підписувати архіви.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = шлях виходить назовні через ..
skip-reason-outside-dest = поза папкою призначення
skip-reason-links-disabled = посилання вимкнено
skip-reason-link-outside = посилання веде назовні
skip-reason-link-target-missing = ціль посилання відсутня
skip-reason-invalid-path = неприпустимий шлях
skip-reason-unsupported = не підтримується
skip-reason-unreadable = не читається
skip-reason-exists = уже існує
skip-reason-not-newer = не новіший
skip-reason-blocked = заблоковано
skip-reason-link-failed = не вдалося створити посилання
