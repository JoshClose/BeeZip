# BeeZip's app, in Bulgarian (bg).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (bg): the words this translation uses throughout.
# archive → архив
# entry → елемент (на архива)
# item (a file or folder, as Explorer counts them) → елемент („5 елемента“)
# file → файл
# folder → папка
# extract → извличане, извличам (Explorer's own item is „Извлечи всички…“; BeeZip's commands keep the verbal noun)
# compress → компресиране, компресирам
# add → добавяне, добавям
# open → отваряне, отварям
# test → тестване, тествам; check → проверка
# convert → преобразуване, преобразувам
# repair → поправка, поправям
# mend → поправям (what the recovery data does: „поправят повреди“; the recovery data is plural)
# rebuild (damaged parts) → възстановявам (байт по байт)
# recovery data → данни за възстановяване
# recovery key → ключ за възстановяване
# password → парола
# key → ключ
# public key → публичен ключ
# private key → частен ключ
# signing key → ключ за подписване
# contact → контакт
# certificate → сертификат
# certificate's subject → субект
# fingerprint → отпечатък
# signature / sign → подпис / подписване, подписвам
# signer → подписващ (подписващият)
# encrypt / encrypted → шифроване, шифровам / шифрован
# unlock → отключване, отключвам
# way in → начин за достъп (plural: начини за достъп)
# post-quantum / classic → постквантов / класически
# overwrite, replace → замяна, заменям
# skip → пропускане, пропускам
# keep both → запазване и на двата
# job → задача (job window → прозорец на задачата)
# version → версия
# edit (a change to an archive) → редакция
# compact → уплътняване, уплътнявам
# cut short (an edit) → прекъсната
# cut back (to a version) → връщам (към версия)
# in place → на място
# damaged / damage → повреден / повреда
# settings → настройки (Windows: „Настройки“)
# preview → визуализация
# preview pane → екран за визуализация (as Explorer names it)
# right-click menu → контекстно меню
# Explorer → Файлов мениджър (Файловият мениджър, Файловия мениджър)
# open as a folder → отваряне като папка
# put in archive → поставяне в архива
# mark of the web → маркер за изтегляне (from the internet)
# volume (of a split archive) → том; split archive → разделен архив
# solid → непрекъснат
# compression level → ниво на компресиране
# thread → нишка
# tab → раздел
# log → журнал
# report → отчет
# benchmark → тест за производителност
# name encoding → кодиране на имената
# link → връзка (symbolic link → символна връзка, hard link → твърда връзка)
# This PC → Този компютър (in „…“ where it names the way in)
# security key → ключ за защита
# PIN → ПИН
# AI → ИИ
# Projected File System → Windows Projected File System (Windows' own name); компонентът Projected File System
# KiB, MiB, GiB, TiB, PiB → КБ, МБ, ГБ, ТБ, ПБ (as Explorer shows sizes); B → Б
# Ctrl, Del, Backspace → as they are (Bulgarian keyboards label them so)
# Commands, menu items and most buttons: verbal nouns, as Windows writes them („Извличане“, „Отваряне“);
# Cancel → Отказ, Close → Затвори, Done → Готово, Browse → Преглед.
# Address: "вие" (lowercase, as Microsoft writes it). Quotation marks: „…“.
# A name BeeZip fills in follows a noun where an article or gender is needed: „Архивът { $name } е повреден“.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip не можа да го намери.
error-UnsupportedFormat = BeeZip не може да отваря файлове от този тип.
error-UnsupportedOperation = BeeZip не може да направи това с този архив.
error-PasswordRequired = Необходима е парола.
error-WrongPassword = Паролата е грешна.
error-Corrupt = Архивът е повреден.
error-OutsideSandbox = Това е извън папките, в които BeeZip може да записва тук.
error-KeyRequired = Шифровано е и нищо тук не може да го отвори.
error-SignatureRequired = Не е подписано от изисквания подписващ.
error-Conflict = На това място вече има нещо.
error-LimitExceeded = Надхвърля едно от ограниченията на BeeZip.
error-Cancelled = Отменено.
error-BackendUnavailable = Нещо, от което BeeZip се нуждае за това, не е налично.
error-Io = Четенето или записването на файл не бе успешно.
error-Unsafe = Някои елементи бяха пропуснати: извличането им не беше безопасно.
error-InvalidArgs = BeeZip получи заявка за нещо, което не може да направи.
error-Internal = Нещо се обърка в BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } повреден елемент ({ $what })
   *[other] { $count } повредени елемента ({ $what })
}
error-already-exists = `{ $path }` вече съществува
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } небезопасен елемент беше пропуснат
   *[other] { $count } небезопасни елемента бяха пропуснати
}; { $files ->
    [one] { $files } файл е извлечен в { $dest }
   *[other] { $files } файла са извлечени в { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Елементът `{ $entry }` не беше извлечен: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Архивът има данни за възстановяване, които може да го поправят: { $command }
error-recovery-mends = { $error }. Повреден е на { $places ->
    [one] { $places } място
   *[other] { $places } места
} ({ $size }) и данните за възстановяване могат да го поправят: { $command }
error-recovery-mends-itself = { $error }. Самите данни за възстановяване са повредени на { $places ->
    [one] { $places } място
   *[other] { $places } места
} и могат да поправят това: { $command }
error-recovery-too-much = { $error }. Повреден е на { $places ->
    [one] { $places } място
   *[other] { $places } места
} ({ $size }), а това е повече, отколкото поправят данните за възстановяване (до { $most } места или { $run } последователно), така че не могат да го поправят
error-recovery-too-much-itself = { $error }. Самите данни за възстановяване са повредени на { $places ->
    [one] { $places } място
   *[other] { $places } места
}, а това е повече, отколкото те поправят (до { $most } места или { $run } последователно), така че не могат да го поправят
error-recovery-no-damage = { $error }. Данните за възстановяване не откриват повреда в това, което покриват, така че не могат да поправят това

## The welcome screen, shown with no archive open.

welcome-drop-here = Пуснете файлове тук
welcome-drop-to-open = Пуснете, за да отворите
welcome-intro = Пуснете архив, за да го разгледате, или файлове и папки, за да ги пакетирате в нов архив. BeeZip чете zip, 7z, RAR, tar и компресирани файлове, включително разделени архиви.
welcome-open = Отваряне на архив…
welcome-open-as-folder = Отваряне като папка…
welcome-open-as-folder-title = Показване на архив като папка, която всяка програма може да използва
welcome-new = Нов архив…
welcome-settings = Настройки
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K показва всички команди.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Да се отварят ли архивите с BeeZip?
default-app-choose = Избиране на BeeZip…
default-app-not-now = Не сега
default-app-close = Затвори
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows ви позволява да изберете BeeZip за всеки тип, който използвате, на страницата на BeeZip в „Настройки“.
default-app-windows-settings = Windows ви позволява да изберете BeeZip за всеки тип, който използвате, в „Настройки“ → „Приложения“ → „Приложения по подразбиране“.
default-app-other = BeeZip става приложението за zip, 7z, tar и другите архиви, които чете.
default-app-macos = BeeZip става приложението за zip, 7z, tar и другите архиви, които чете. macOS може да ви помоли да потвърдите.
default-app-choosing = Избиране на BeeZip
default-app-another = Друго приложение

opening-title = Отваряне на архиви
opening-description = { $platform ->
    [windows] Приложението, с което Файловият мениджър отваря всеки тип архив.
    [macos] Приложението, с което Finder отваря всеки тип архив.
   *[other] Приложението, с което вашият файлов мениджър отваря всеки тип архив.
}
opening-now = Сега
opening-checking = Проверка…
opening-check-failed = Проверката не бе успешна: { $error }
opening-unknown = Системата не съобщава кое приложение отваря всеки тип.
opening-windows-asks = Windows пита
opening-no-app = Няма приложение
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip от Microsoft Store
opening-copy-in = BeeZip в { $folder }
opening-another-copy = Друго копие на BeeZip
opening-no-types = Все още няма типове
opening-not-installed = Това копие на BeeZip не е инсталирано, затова не променя файловите типове.
opening-default-apps = Приложения по подразбиране
opening-default-apps-title = Страницата на BeeZip в „Настройки“ на Windows, където го избирате за всеки тип
opening-with-beezip = Отваряне на архиви с BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Настройки
settings-description = Промените се запазват веднага.
settings-created-later = (създава се, когато промените настройка)
settings-open-config = Отваряне на config.toml
settings-opening-config = Отваряне на config.toml
settings-show-in-folder = Показване в папката
settings-showing-config = Показване на config.toml
settings-done = Готово
settings-load-failed = Настройките не можаха да бъдат прочетени: { $error }
settings-config-broken = config.toml не може да се използва, затова BeeZip използва стойностите по подразбиране, докато файлът не бъде поправен. Промяната на настройка тук поправя файла, ако той все още е валиден TOML.
settings-paths-none = Няма

settings-appearance = Облик
settings-theme = Тема
settings-theme-hint = { $platform ->
    [macos] „Системна“ следва светлия или тъмния режим на macOS.
    [linux] „Системна“ следва светлия или тъмния режим на системата.
   *[windows] „Системна“ следва светлия или тъмния режим на Windows.
}
theme-system = Системна
theme-light = Светла
theme-dark = Тъмна

settings-language = Език
settings-language-system = { $platform ->
    [macos] Като в macOS ({ $name })
    [linux] Като в системата ({ $name })
   *[windows] Като в Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Приложението, прозорците на задачите му, контекстното меню на Файловия мениджър и екранът за визуализация. Командният ред остава на английски.
   *[other] Приложението. Командният ред остава на английски.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Преведено от Claude (ИИ).
settings-language-correct = Предлагане на корекция
settings-language-pseudo = Псевдоезик, за тестване

settings-extracting = Извличане
settings-extract-overwrite = Когато файлът вече съществува
overwrite-ask = Питане
overwrite-always = Замяна
overwrite-newer = Замяна, ако копието в архива е по-ново
overwrite-rename = Запазване и на двата, с преименуване на новия
overwrite-never = Запазване на съществуващия файл
settings-links = Връзки
settings-links-hint = Когато е изключено, символните и твърдите връзки в архива се пропускат.
settings-links-check = Създаване на връзките, които архивът съдържа
settings-motw = Маркер за изтегляне
settings-motw-hint = { $platform ->
    [macos] macOS проверява приложение, маркирано като изтеглено от интернет, преди първото му отваряне.
   *[other] Windows предупреждава, преди да отвори файлове, маркирани като изтеглени от интернет.
}
settings-motw-all = { $platform ->
    [macos] Запазване на маркера върху извлечените файлове, както прави Archive Utility
   *[other] Запазване на маркера върху извлечените файлове, както прави Файловият мениджър
}
settings-motw-none = Без маркер
settings-names = Кодиране на имената
settings-names-hint = За имена, които архивът съхранява като байтове: zip файлове без флага UTF-8 и tar файлове. Всеки раздел може да избере свое.
settings-threads = Нишки
settings-extract-threads-hint = За zip и xz. 0 означава по една на ядро; 1 използва една.

settings-editing = Редактиране
settings-editing-description = Добавяне на файлове в архив от диалоговия прозорец за добавяне или с beezip add.
settings-edit-overwrite = Когато елементът вече съществува

settings-creating = Създаване
settings-create-threads-hint = 0 означава по една на ядро.
settings-recovery = Данни за възстановяване
settings-recovery-hint = За нови архиви .bhive, от „Нов архив“ и командния ред: позволяват на „Поправка“ да възстанови повредените части байт по байт.
settings-codec = Кодек за единични файлове
settings-codec-hint = Какво използва beezip compress, когато не е зададен кодек.

settings-levels = Нива на компресиране
settings-levels-description = { $platform ->
    [windows] Нивото, на което BeeZip компресира, когато не изберете друго, например от контекстното меню на Файловия мениджър или от командния ред. „Нов архив“ и „Добавяне на файлове“ също започват от него. По-ниското е по-бързо; по-високото прави по-малки файлове. Докато не преместите плъзгача, всеки формат запазва своето ниво по подразбиране.
   *[other] Нивото, на което BeeZip компресира, когато не изберете друго, например от командния ред. „Нов архив“ и „Добавяне на файлове“ също започват от него. По-ниското е по-бързо; по-високото прави по-малки файлове. Докато не преместите плъзгача, всеки формат запазва своето ниво по подразбиране.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = За { $what }.
settings-levels-and = { $first }, както и { $second }
settings-levels-files = файлове { $list }
settings-levels-streams = потоци { $name }
settings-levels-archives = архиви { $list }
settings-levels-default-of = За { $name } нивото по подразбиране е { $level }.
level-default = { $level } (по подразбиране)
level-reset = Връщане на { $name } към стойността по подразбиране
level-reset-all-title = Връщане към стойностите по подразбиране
level-reset-title = Връщане към стойността по подразбиране, { $level }

settings-limits = Ограничения
settings-limits-description = Какво спира zip бомбите и неконтролируемо растящите архиви. Празно поле връща ограничението към стойността по подразбиране.
settings-expansion = Нарастване
settings-expansion-hint = Най-много колко може да нарасне архивът: размерът след разархивиране спрямо компресирания размер.
settings-entries = Елементи
settings-entries-hint = Най-много колко елемента може да съдържа един архив.
settings-memory = Памет на декодер
settings-memory-hint = В МБ, за всеки декодер.
settings-total = Общ размер
settings-total-hint = Най-много колко може да разархивира една задача, в байтове.
settings-unlimited = Без ограничение

settings-job-windows = Прозорци на задачи
settings-job-windows-description = Контекстното меню на Файловия мениджър отваря по един за всяко щракване: „Извличане тук“, „Тестване на архива“, „Добавяне в…“
settings-when-done = При завършване
settings-close-when-done = Затваряне на прозореца след успех, при който нищо не е пропуснато или преименувано

settings-store = Microsoft Store
settings-store-description = Microsoft Store поддържа това копие на BeeZip актуално.
settings-store-local-cache = Тези настройки са в собствената папка на пакета от Store, която Windows премахва, когато BeeZip бъде деинсталиран.
settings-updates = Актуализации
settings-updates-description = BeeZip пита GitHub за най-новата си версия. Актуализацията се изтегля и инсталира само когато щракнете върху нея.
settings-look-for-updates = Търсене на актуализации
settings-updates-check = При стартиране на BeeZip, най-много веднъж на ден

settings-mcp = MCP сървър
settings-mcp-description = За beezip mcp, който се използва от асистенти с ИИ. Флаговете му --root и --read-only имат предимство пред тези настройки.
settings-mcp-roots = Може да записва в
settings-mcp-roots-hint = По една папка на ред. Ако няма нито една, асистентите могат да четат архиви, но не записват нищо.
settings-read-only = Само за четене
settings-read-only-check = Предлагане само на командите, които не записват

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Меню на Файловия мениджър
explorer-description = Елементите на BeeZip в контекстното меню на Файловия мениджър и визуализацията му в екрана за визуализация, за вашия акаунт в Windows.
explorer-menu = Меню
explorer-checking = Проверка…
explorer-only-windows = Менюто на Файловия мениджър е налично само в Windows.
explorer-check-failed = Менюто не можа да бъде проверено: { $error }
explorer-installed-top = Инсталирано: елементи на най-горното ниво
explorer-installed-submenu = Инсталирано: подменю „BeeZip“
explorer-installed-modern-dev = Инсталирано: менюто на Windows 11, като пакет за разработка
explorer-installed-modern = Инсталирано: менюто на Windows 11
explorer-from-store = Предоставено от пакета от Microsoft Store
explorer-not-installed = Не е инсталирано
explorer-other-store = BeeZip от Microsoft Store също е инсталиран, затова Файловият мениджър показва две менюта на BeeZip. Деинсталирайте едното от тях.
explorer-other-installer = BeeZip от инсталатора или преносимо копие също има меню, затова Файловият мениджър показва две менюта на BeeZip. Деинсталирайте едното от тях или премахнете менюто му в неговите настройки.
explorer-install-question = Да се добави ли BeeZip в контекстното меню на Файловия мениджър?
explorer-install = Инсталиране
explorer-repair-question = Да се регистрира ли отново менюто на BeeZip във Файловия мениджър? Това поправя меню, което е спряло да работи.
explorer-repair = Поправка
explorer-remove-question = Да се премахне ли BeeZip от контекстното меню на Файловия мениджър? Тези настройки остават за случая, когато го инсталирате отново.
explorer-remove = Премахване
explorer-cancel = Отказ
explorer-layout = Оформление
explorer-layout-modern-hint = Собственото меню на Windows 11 винаги показва подменю.
explorer-layout-hint = Когато е изключено, всеки елемент е на най-горното ниво на менюто.
explorer-layout-check = Показване на елементите в подменю „BeeZip“
explorer-items = Елементи
explorer-items-hint = Елементите за архиви се показват само за архиви.
explorer-preview = Екран за визуализация
explorer-preview-store-hint = Екранът за визуализация на Файловия мениджър (Alt+P) показва съдържанието на избрания архив. Пакетът от Microsoft Store винаги има своята визуализация, затова, когато това е изключено, екранът показва, че визуализациите са изключени.
explorer-preview-hint = Екранът за визуализация на Файловия мениджър (Alt+P) показва съдържанието на избрания архив, дори когато друго приложение отваря този тип.
explorer-preview-check = Показване на съдържанието на архивите в екрана за визуализация
explorer-preview-skipped = { $count ->
    [one] { $types } запазва визуализацията си от друго приложение.
   *[other] { $types } запазват визуализацията си от друго приложение.
}
menu-item-open = Отваряне с BeeZip
menu-item-open-folder = Отваряне като папка
menu-item-extract-here = Извличане тук
menu-item-extract-folder = Извличане в „a\“
menu-item-extract-to = Извличане в…
menu-item-test = Тестване на архива
menu-item-close-folder = Затваряне (на отворена папка)
menu-item-add-zip = Добавяне в „a.zip“
menu-item-add-bhive = Добавяне в „a.bhive“
menu-item-add-7z = Добавяне в „a.7z“
menu-item-add-tar-zst = Добавяне в „a.tar.zst“
menu-item-compress-to = Компресиране в…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Отварянето на този архив с паролата му изисква { $need } ГБ памет – повече от половината от { $total } ГБ на този компютър. Другите програми може да се забавят, докато това приключи.
memory-question-ask = Да се използва ли толкова памет?
memory-use = Използване
memory-dont = Без отваряне
update-store = Microsoft Store поддържа това копие на BeeZip актуално.
update-not-built = Тази компилация на BeeZip не търси актуализации.
update-off = Търсенето на актуализации е изключено в настройките.
update-portable = Преносимото копие на BeeZip не инсталира актуализации: изтеглете новата версия от банера.
update-none = Няма актуализация за инсталиране: първо проверете за актуализации.
# { $error } is the updater's own message, in English.
update-download-failed = Актуализацията до { $version } не можа да бъде изтеглена: { $error }
update-install-failed = Актуализацията до { $version } не можа да бъде инсталирана: { $error }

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
duration-minutes = { $m } мин
duration-hours = { $h } ч { $m } мин

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Тема: { $theme }
# Beside the theme in use now.
palette-current = текуща

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Автоматично: UTF-8, иначе кодовата страница на Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, САЩ (437)
encoding-cp850 = DOS, Западна Европа (850)
encoding-cp852 = DOS, Централна Европа (852)
encoding-cp866 = DOS, кирилица (866)
encoding-cp932 = Японски, Shift-JIS (932)
encoding-euc-jp = Японски, EUC-JP
encoding-cp936 = Китайски (опростен), GBK (936)
encoding-gb18030 = Китайски (опростен), GB18030
encoding-cp950 = Китайски (традиционен), Big5 (950)
encoding-cp949 = Корейски (949)
encoding-cp874 = Тайландски (874)
encoding-cp1250 = Windows, Централна Европа (1250)
encoding-cp1251 = Windows, кирилица (1251)
encoding-cp1252 = Windows, Западна Европа (1252)
encoding-cp1253 = Windows, гръцки (1253)
encoding-cp1254 = Windows, турски (1254)
encoding-cp1255 = Windows, иврит (1255)
encoding-cp1256 = Windows, арабски (1256)
encoding-cp1257 = Windows, балтийски (1257)
encoding-cp1258 = Windows, виетнамски (1258)
encoding-koi8-r = Кирилица, KOI8-R
encoding-koi8-u = Кирилица, KOI8-U
encoding-iso-8859-1 = Латиница-1 (ISO 8859-1)
encoding-iso-8859-2 = Латиница-2 (ISO 8859-2)
encoding-iso-8859-5 = Кирилица (ISO 8859-5)
encoding-iso-8859-7 = Гръцки (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } не може да се прочете: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Изпълнява се { $count } задача. Да се отмени ли и да се излезе?
   *[other] Изпълняват се { $count } задачи. Да се отменят ли и да се излезе?
}
close-guard-close-question = { $count ->
    [one] Изпълнява се { $count } задача. Да се отмени ли и да се затвори?
   *[other] Изпълняват се { $count } задачи. Да се отменят ли и да се затвори?
}
close-guard-quit = Отмяна и изход
close-guard-close = Отмяна и затваряне
close-guard-keep-working = Продължаване на работата

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Четене на { $name }
job-adding = Добавяне на { $name }
job-deleting = Изтриване на { $name }
job-exporting = Експортиране на { $name }
job-making = Създаване на { $name }

## Buttons many dialogs share.

dialog-done = Готово
dialog-cancel = Отказ
dialog-close = Затвори
dialog-browse = Преглед…
dialog-dismiss = Отхвърляне

## A tab's name encoding.

encoding-as-settings = Като в настройките
encoding-hint = За имена, които архивът съхранява като байтове: zip файлове без флага UTF-8 и tar файлове. Изберете друго, ако имената изглеждат грешно.
encoding-title = Кодиране на имената за { $name }
encoding-read-as = Четене на имената като

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Изключено
recovery-amount-suggested = { $amount } (препоръчително)
# { $run } is a size: "31.2 MiB".
recovery-mends = поправят до { $places ->
    [one] { $places } повредено място
   *[other] { $places } повредени места
} или { $run } последователно
recovery-mends-each-part = поправят до { $places ->
    [one] { $places } повредено място
   *[other] { $places } повредени места
} или { $run } последователно във всяка от своите { $parts } части
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Последната редакция не е покрита: { $size }, записани от BeeZip без данни за възстановяване.
recovery-no-damage = Няма повреда в това, което покриват данните за възстановяване.
recovery-damaged-own = Повреда на { $count ->
    [one] { $count } място
   *[other] { $count } места
} в самите данни за възстановяване
recovery-damaged = Повреда на { $count ->
    [one] { $count } място
   *[other] { $count } места
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; данните за възстановяване могат да я поправят.
recovery-damage-too-much = { $where }: повече, отколкото поправят данните за възстановяване (до { $places ->
    [one] { $places } място
   *[other] { $places } места
} или { $run } последователно).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } блок
   *[other] { $count } блока
} от самите данни за възстановяване
repair-places = { $count ->
    [one] { $count } повредено място
   *[other] { $count } повредени места
} ({ $size })
repair-places-and-own = { $places } и { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = BeeZip поправи { $name } на място и възстанови { $rebuilt }
repair-mended-into = BeeZip поправи { $name } в { $out } и възстанови { $rebuilt }
repair-couldnt-mend = BeeZip не можа да поправи { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } част с повече повреди, отколкото поправят данните ѝ за възстановяване, остана непроменена
   *[other] { $count } части с повече повреди, отколкото поправят данните им за възстановяване, останаха непроменени
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = BeeZip върна { $name } към версия { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = BeeZip върна { $name } към версия { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Архивът { $name } не се нуждаеше от поправка: данните му за възстановяване не откриват повреда
repair-not-needed = Архивът { $name } не се нуждаеше от поправка

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Парола
slot-recovery-key = Ключ за възстановяване
slot-public-key = Публичен ключ
slot-post-quantum-key = Постквантов публичен ключ
slot-rsa-certificate = RSA сертификат
slot-ec-p256 = EC сертификат или Този компютър (P-256)
slot-ec-p384 = EC сертификат (P-384)
slot-security-key = Ключ за защита или Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Този компютър
way-security-key = Ключ за защита
way-ec-p256 = EC сертификат (P-256)

recipient-empty = Поставете публичен ключ или въведете името на контакт.
recipient-private-key = Това е частен ключ: всеки, който го има, може да отвори това, което той отваря. Вместо него поставете публичния ключ (age1…).
recipient-signing-key = Това е ключ за подписване (bzsig1…): той проверява подписи и архивите не могат да бъдат шифровани за него.
recipient-unknown = Това не е публичен ключ (age1… или age1pq1…), нито име на контакт.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (ваш)

protection-only-here-this-pc = „Този компютър“ го отваря само на този компютър. Добавете и парола, ключ за възстановяване, ключ за защита или нечий ключ, за да може да бъде отворен и другаде.
protection-only-here-hello = Windows Hello го отваря само на този компютър. Добавете и парола, ключ за възстановяване, ключ за защита или нечий ключ, за да може да бъде отворен и другаде.
protection-only-here-both = „Този компютър“ и Windows Hello го отварят само на този компютър. Добавете и парола, ключ за възстановяване, ключ за защита или нечий ключ, за да може да бъде отворен и другаде.
protection-others-could-forge = Всеки, който може да отвори това, може също да създаде архив, който вашата парола отваря.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Устойчив на квантови компютри: всеки начин за достъп е постквантов.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Не е устойчив на квантови компютри: { $names } използва класически ключове.
   *[other] Не е устойчив на квантови компютри: { $names } използват класически ключове.
}

recovery-key-length = Ключът за възстановяване има 48 цифри; този има { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Група { $group } ({ $digits }) съдържа печатна грешка.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Около { $bits } бита: много слаба, отгатва се за мигове.
strength-weak = Около { $bits } бита: слаба. Четири или повече случайни думи са по-безопасни.
strength-good = Около { $bits } бита: добра.
strength-strong = Около { $bits } бита: силна.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Проверка на Windows Projected File System
folders-turning-on-projfs = Включване на Windows Projected File System
folders-extracting-into = Извличане на { $name } в папка
folders-opening-as = Отваряне на { $name } като папка
folders-opening = Отваряне на { $name }
folders-closing = Затваряне на { $name }
folders-pick-title = Отваряне като папка
folders-left-out-links = { $count ->
    [one] { $count } връзка
   *[other] { $count } връзки
}
folders-left-out-names = { $count ->
    [one] { $count } име, което Windows не допуска
   *[other] { $count } имена, които Windows не допуска
}
folders-left-out-unsafe = { $count ->
    [one] { $count } небезопасен път
   *[other] { $count } небезопасни пътя
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } не се показва
   *[other] { $list } не се показват
}
folders-open-already = Архивът вече беше отворен в { $path }
folders-opened-copy = Копие, извлечено в { $path }; „Затвори“ го премахва
folders-opened-in = В { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Архивът { $name } е отворен като копие
folders-open-as-folder = Архивът { $name } е отворен като папка
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] добавения от вас файл
        [changed] променения от вас файл
       *[both] добавения или променения от вас файл
    }
   *[other] { $whose ->
        [added] { $count } добавени от вас файла
        [changed] { $count } променени от вас файла
       *[both] { $count } добавени или променени от вас файла
    }
}
# { $subject } is the phrase above.
folders-added-put = BeeZip постави { $subject } в { $archive }
folders-added-moved = BeeZip премести { $subject } в { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = BeeZip премести { $subject } в { $folder } вместо в { $archive }: { $why }
folders-added-deleted = BeeZip изтри { $subject }
folders-closed = Папката { $name } е затворена
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Папката { $name } е затворена. { $line }
folders-closed-unchanged = Папката { $name } е затворена, но архивът не се промени
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Тази папка съдържа { $count } файл, който сте добавили. Затварянето премахва папката.
        [changed] Тази папка съдържа { $count } файл, който сте променили. Затварянето премахва папката.
       *[both] Тази папка съдържа { $count } файл, който сте добавили или променили. Затварянето премахва папката.
    }
   *[other] { $whose ->
        [added] Тази папка съдържа { $count } файла, които сте добавили. Затварянето премахва папката.
        [changed] Тази папка съдържа { $count } файла, които сте променили. Затварянето премахва папката.
       *[both] Тази папка съдържа { $count } файла, които сте добавили или променили. Затварянето премахва папката.
    }
}
folders-item-changed = { $name } (променен)
folders-item-gone = { $name } (липсва)
folders-close-title = Затваряне на папка
folders-none-open = Няма архив, отворен като папка.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Папката { $name } беше оставена отворена, когато BeeZip или Windows спря за последен път, и вече е затворена. Добавените или променените от вас файлове са в { $where }.
folders-cleaned-several = { $count } папки бяха оставени отворени, когато BeeZip или Windows спря за последен път, и вече са затворени. Добавените или променените от вас файлове са в { $where }.
folders-cleaned-one = Една папка беше оставена отворена, когато BeeZip или Windows спря за последен път, и вече е затворена. Добавените или променените от вас файлове са в { $where }.
folders-kept-title = Добавените или променените от вас файлове са запазени

job-extracting = Извличане на { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Извличане на { $what } от { $name }
job-extracting-items-from = { $count ->
    [one] Извличане на { $count } елемент от { $name }
   *[other] Извличане на { $count } елемента от { $name }
}
job-measuring = Измерване на { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Плъзгане навън
drag-changed-since-signed = Архивът е променен след подписването, затова файловете му не се плъзгат навън: извлечете ги оттук, ако все още ги искате.
drag-too-big = Това е { $size } – повече от { $cap }, колкото позволява едно плъзгане: Файловият мениджър щеше да спре да отговаря, докато всичко не бъде извлечено. Вместо това го извлечете оттук.

## Unlocking an encrypted archive.

unlock-kept = BeeZip държи този архив отключен, докато не затворите раздела му, и никога не запазва това, което въвеждате.

job-opening = Отваряне на { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Актуализиране на { $what } в { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Ключ за подписване на BeeZip (ML-DSA-65 и Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = алгоритъм, който BeeZip не познава
# Whom a signature is from, inside the lines below.
signer-you = { $name } (вие)
signer-expired = { $name }, чийто сертификат е изтекъл
signer-revoked = { $name }, чийто сертификат е отменен
signer-unknown = неизвестен подписващ
signer-own-key = { $name } (вашият ключ за подписване)
signer-certificate = { $subject } (сертификат)
signatures-changed = Променен след подписването
signatures-unchecked = { $count ->
    [one] Подписан, но подписът не можа да бъде проверен
   *[other] Подписан, но подписите не можаха да бъдат проверени
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Подписан от { $signers }
signatures-signed-by-unchecked = { $count ->
    [one] Подписан от { $signers }; още { $count } подпис не можа да бъде проверен
   *[other] Подписан от { $signers }; още { $count } подписа не можаха да бъдат проверени
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Подписът му също се премахва. След това BeeZip предлага да го подпише отново с вашия ключ { $keys }.
   *[other] Неговите { $count } подписа също се премахват. След това BeeZip предлага да го подпише отново с вашия ключ { $keys }.
}
signatures-dropped = { $count ->
    [one] Подписът му също се премахва: само подписващият може да го подпише отново.
   *[other] Неговите { $count } подписа също се премахват: само подписващите могат да го подпишат отново.
}

keys-reading = Четене на вашите ключове
certificates-reading = Четене на вашите сертификати
certificate-expired-warning = сертификатът му е изтекъл, което не му пречи да отвори архива
certificate-untrusted-warning = системата не се доверява на сертификата му, което не му пречи да отвори архива

## Changing an archive.

edit-earlier-version = По-ранната версия е само за четене.
edit-reading = Четене на архива…
delete-question-one = Да се изтрие ли { $name } от { $archive }?
delete-question = { $count ->
    [one] Да се изтрие ли { $count } елемент от { $archive }?
   *[other] Да се изтрият ли { $count } елемента от { $archive }?
}
rename-empty = Името не може да бъде празно.
rename-separator = Името не може да съдържа / или \.
rename-dots = Името не може да бъде { $name }.

## The Open dialog's file types.

filter-archives = Архиви
filter-all-files = Всички файлове

## The main window.

app-not-archive = { $name } не е архив
app-not-archive-pack = BeeZip може да го пакетира в нов архив: пуснете го в прозореца.
app-open-title = Отваряне на архив
app-opening = Отваряне
app-update-title = Актуализиране от папка
app-recovery-data-title = Добавяне на данни за възстановяване
app-recovery-data-not-now = Към { $name } не могат да се добавят данни за възстановяване в момента.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Само .bhive има данни за възстановяване; { $name } е във формат { $format }.
app-still-reading = { $name } все още се чете.
app-protection-title = Кой може да отваря архива
app-protection-earlier = { $name } е по-ранна версия: променете кой може да отваря архива от неговия собствен раздел.
app-protection-not-encrypted = { $name } не е шифрован .bhive: няма начини за достъп, които да се променят.
app-sign-title = Подписване
app-sign-not-now = Архивът { $name } не може да бъде подписан в момента.
app-sign-only-bhive = Само .bhive може да бъде подписан; { $name } е във формат { $format }.
app-drop-cant-edit = { $name } не може да се редактира: пуснете, за да пакетирате файловете в нов архив
app-drop-add = Пуснете, за да добавите в { $name }
app-drop-open = Пуснете архив, за да го отворите, или файлове, за да ги пакетирате

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Отваряне на архив…
palette-open-as-folder = Отваряне на архив като папка…
palette-new = Нов архив…
palette-extract = Извличане на { $name }…
palette-test = Тестване на { $name }
palette-open-folder = Отваряне на { $name } като папка
palette-add-files = Добавяне на файлове в { $name }…
palette-add-folder = Добавяне на папка в { $name }…
palette-update = Актуализиране на { $name } от папка…
palette-rename = Преименуване в { $name }
palette-delete = Изтриване на избраното от { $name }
palette-convert = Преобразуване на { $name }…
palette-info = Информация за { $name }
palette-encoding = Кодиране на имената за { $name }…
palette-protection = Кой може да отваря { $name }…
palette-sign = Подписване на { $name }…
palette-recovery-data = Добавяне на данни за възстановяване към { $name }…
palette-repair = Поправка на { $name }…
palette-close = Затваряне на { $name }
palette-bench = Тест за производителност на кодеците…
palette-settings = Настройки…
palette-about = За BeeZip

job-testing = Тестване на { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Добавяне на файлове в { $name }
browser-pick-folder-title = Добавяне на папка в { $name }
browser-test-damaged = Архивът { $name } е повреден
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Всички елементи все още се четат.
browser-test-ok = Архивът { $name } е наред
browser-test-checked = { $count ->
    [one] Проверен { $count } елемент, { $size }.
   *[other] Проверени { $count } елемента, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Път
browser-up = Една папка нагоре
browser-up-title = Една папка нагоре (Backspace)
browser-listing-cancelled = Изброяването на съдържанието беше отменено.
browser-couldnt-open = Архивът { $name } не можа да бъде отворен
browser-list-again = Повторно изброяване
browser-open-left = Отвори останалото
browser-open-left-hint = Краят на този архив липсва. BeeZip все пак може да изброи и извлече файловете в наличната част.
browser-opening = Отваряне на { $name }…
browser-extract-title = Извличане (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Извличане на { $count } елемент
   *[other] Извличане на { $count } елемента
}
browser-extract-all = Извличане на всички
browser-test-title = Тестване на целостта на архива
browser-test = Тестване
browser-open-folder = Отваряне като папка
browser-open-folder-title = Отваряне като папка: Файловият мениджър показва файловете на архива и всяка програма може да ги отваря
browser-info = Информация за архива
browser-add-files = Добавяне на файлове…
browser-add-folder = Добавяне на папка…
browser-update = Актуализиране от папка…
browser-rename = Преименуване
browser-rename-title = Преименуване (F2)
browser-delete = Изтриване
browser-delete-title = Изтриване (Del)
browser-convert = Преобразуване…
browser-convert-title = Преобразуване в друг формат…
browser-sign = Подписване…
browser-sign-title = Подписване или премахване на подписи…
browser-resize-tree = Преоразмеряване на дървото на папките
browser-resize-preview = Преоразмеряване на визуализацията
browser-items = { $count ->
    [one] { $count } елемент
   *[other] { $count } елемента
}
browser-selected = Избрани: { $count }
browser-version-of = Версия { $version } от { $versions }, само за четене
browser-version = Версия { $version }, само за четене
browser-cut-short = Последната редакция беше прекъсната
browser-missing-volumes = Не всички томове са налице
browser-short-volumes = Не всички томове са цели
browser-incomplete = Непълен архив: показано е това, което е останало
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Не може да се редактира: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, компресиран до { $packed }{ $encrypted ->
    [yes] , шифрован
   *[no] { "" }
}{ $solid ->
    [yes] , непрекъснат
   *[no] { "" }
}

job-listing = Изброяване на съдържанието на { $name }
job-compacting = Уплътняване на { $name }
job-repairing = Поправка на { $name }
job-reading-versions = Четене на версиите на { $name }

## An archive's info.

info-reading = Четене…
info-format = Формат
info-version = Версия
# After the version: "3 of 5, read-only".
info-read-only = , само за четене
info-levels = Нива
info-entries = Елементи
info-entries-value = { $entries }: { $files ->
    [one] { $files } файл
   *[other] { $files } файла
}, { $dirs ->
    [one] { $dirs } папка
   *[other] { $dirs } папки
}, { $links ->
    [one] { $links } връзка
   *[other] { $links } връзки
}
info-size = Размер
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, компресиран до { $packed } ({ $ratio })
info-methods = Методи
info-encryption = Шифроване
# { $names } is yes when the names are encrypted too.
info-encryption-none = Няма
info-encryption-some = Някои елементи{ $names ->
    [yes] , включително имената
   *[no] { "" }
}
info-encryption-all = Всички елементи{ $names ->
    [yes] , включително имената
   *[no] { "" }
}
info-solid = Непрекъснат
info-solid-blocks = { $solid ->
    [yes] Да
   *[no] Не
} ({ $count ->
    [one] { $count } блок
   *[other] { $count } блока
})
info-yes = Да
info-no = Не
info-sfx = Саморазархивиращ се
info-volumes = Томове
info-missing-volumes = Липсващи томове
info-missing-volumes-hint = Файловете, които имат байтове в тях, не могат да бъдат извлечени. Останалите могат.
info-short-volumes = Непълни томове
info-short-volumes-hint = Файловете, които имат байтове след края на тези томове, не могат да бъдат извлечени. Останалите могат.
info-locked = Заключен
info-locked-value = Да, срещу промени
info-recovery-record = Запис за възстановяване
info-comment = Коментар
info-note = Бележка

## A .bhive's versions, in its info.

versions-of = { $version } от { $versions }
versions-repair-question = Да се поправи ли { $name }?
versions-repair-body = Една редакция на архива е прекъсната. BeeZip го връща към версия { $version }, последната завършена, т.е. към състоянието преди тази редакция. Това, което редакцията е записала, се губи.
versions-repair-body-size = Една редакция на архива е прекъсната. BeeZip го връща към версия { $version }, последната завършена, т.е. към състоянието преди тази редакция. Това, което редакцията е записала ({ $size }), се губи.
versions-repair = Поправка
versions-repair-button = Поправка…
versions-cut-short = Редакция на { $name } беше прекъсната.
versions-cut-short-shown = BeeZip показва версия { $version }, последната завършена. Оставените от редакцията след нея { $size } могат да бъдат отрязани.
versions-cut-short-shown-earlier = BeeZip показва версия { $version }, последната завършена. Оставените от редакцията след нея { $size } могат да бъдат отрязани. Отворете собствения раздел на архива, за да го поправите.
versions-title = Версии
versions-description = Всяка редакция добавя към файла и запазва предишната версия, която може да се отваря само за четене, докато архивът не бъде уплътнен.
versions-written = Записана
versions-signed = Подписана
versions-open = Отваряне
versions-current = (текуща)
versions-not-recorded = Не е записано
versions-shown-here = Показана тук
versions-open-current = Отваряне на текущата версия
versions-open-version = Отваряне на версия { $version }
versions-open-version-title = Отваряне на версия { $version } само за четене в раздел
versions-earlier-use = Използвано от по-ранните версии
versions-compact = Уплътняване…
compact-title = Да се уплътни ли { $name }?
compact-description = BeeZip го записва отново без това, което използват само по-ранните му версии. Версиите, които не запазва, не могат да бъдат отваряни след това.
compact-description-size = BeeZip го записва отново без това, което използват само по-ранните му версии ({ $size }, ако не запази нито една). Версиите, които не запазва, не могат да бъдат отваряни след това.
compact = Уплътняване
compact-keep = По-ранни версии за запазване
compact-keep-none = Остава само текущата версия.
compact-keep-some = { $count ->
    [one] Остава текущата версия заедно с предишната.
   *[other] Остава текущата версия заедно с предишните { $count }.
}
compact-recovery-own = Запазване на сегашните: { $amount }
compact-recovery-none = Няма, както сега
compact-recovery-off = Изключено: без данни за възстановяване
compact-recovery-off-hint = Уплътненият архив няма да има такива.
compact-recovery-own-hint = Един блок за целия уплътнен архив, в същото количество.

## The tab strip.

tabs-label = Отворени архиви
tabs-open = Отваряне
tabs-open-title = Отваряне на архив (Ctrl+O)
tabs-new = Нов архив
tabs-new-title = Нов архив (Ctrl+N)
tabs-commands = Команди
tabs-commands-title = Всички команди (Ctrl+K)

## The entry list's columns.

column-name = Име
column-size = Размер
column-packed = Компресиран
column-modified = Променен
column-method = Метод
column-crc = CRC
column-encrypted = Шифрован
column-name-sort = Сортиране по име
column-size-sort = Сортиране по размер
column-packed-sort = Сортиране по компресиран размер
column-modified-sort = Сортиране по дата на промяна
column-method-sort = Сортиране по метод
column-crc-sort = Сортиране по CRC
column-encrypted-sort = Сортиране по шифроване
# { $share } is a percentage: "36%".
entries-packed-share = { $share } от размера му
entries-loading = Зареждане

## The folder tree.

tree-label = Папки
tree-open = Разгъване на { $name }
tree-close = Свиване на { $name }
tree-failed = Съдържанието на тази папка не можа да бъде изброено.

job-planning = Планиране на { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Като в настройките: { $value }

## The extract dialog.

extract-title = Извличане на { $name }
extract = Извличане
extract-to-title = Извличане в
extract-show-plan = Показване на плана
extract-changed-since-signed = Архивът { $name } е променен след подписването: това, което извличате, може да не е това, което е създал подписващият.
extract-anyway = Извличане въпреки това
extract-destination = Местоназначение
extract-smart = В папка с името на архива, ако той съдържа повече от един елемент
extract-all-entries = Всички елементи
extract-selected-none = Избраните елементи (няма избрани)
extract-selected = Избраните елементи ({ $count })
extract-existing = Съществуващи файлове
extract-overwrite-ask = Питане всеки път
extract-overwrite-always = Замяна
extract-overwrite-newer = Замяна, ако копието в архива е по-ново
extract-overwrite-rename = Запазване и на двата (с преименуване на новия)
extract-overwrite-never = Пропускане
extract-password-hint = Само за шифрованите елементи.
extract-strip = Премахване на папки
extract-strip-hint = Толкова начални папки се премахват от всеки път.
extract-links = Създаване на символни връзки, които остават в местоназначението
extract-plan-empty = Нищо няма да бъде извлечено.
extract-plan = { $count ->
    [one] Ще бъде записан { $count } елемент:
   *[other] Ще бъдат записани { $count } елемента:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (пропуснат: { $why })

job-converting = Преобразуване на { $name } в { $output }
job-creating = Създаване на { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Без
level-name-fast = Бързо
level-name-balanced = Балансирано
level-name-high = Високо
level-name-max = Максимално
level-note-none = Без компресиране
level-note-fast = zstd 3: най-бързото
level-note-balanced = zstd 6: бързо и малко
level-note-high = LZMA2: по-малко, много по-бавно
level-note-max = LZMA2: най-малкото, най-бавното
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } е най-бързо, { $max } – най-малко
# { $value } is a level, or a level's name.
create-default = По подразбиране: { $value }.
create-default-configured = По подразбиране: { $value }, от настройките.
create-recovery-hint = Позволява на „Поправка“ да възстанови повредените части на архива байт по байт.
create-recovery-hint-off = Позволява на „Поправка“ да възстанови повредените части на архива байт по байт. По подразбиране е изключено.
create-recovery-hint-configured = Позволява на „Поправка“ да възстанови повредените части на архива байт по байт. По подразбиране: { $amount }, от настройките.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (версия { $version })
convert-keep-ways = Запазване на това кой може да го отваря
convert-keep-ways-count = { $count ->
    [one] Запазване на това кой може да го отваря: { $count } начин за достъп
   *[other] Запазване на това кой може да го отваря: { $count } начина за достъп
}
create-no-inputs = Добавете файлове или папки за пакетиране.
create-no-output = Изберете къде да бъде записан.
convert-drops-encryption-password = Архивът { $name } е шифрован: задайте парола на новия архив или запишете елементите му без парола.
convert-drops-encryption-way = Архивът { $name } е шифрован: задайте начин за достъп на новия архив или запишете елементите му без такъв.
convert-drops-encryption-format = Архивът { $name } е шифрован, а форматът { $format } не поддържа шифроване: запишете елементите му без парола или изберете друг формат.
create-weaker-zip = Шифроването на zip оставя имената, размерите и датите четими, а паролите му се отгатват бързо. .bhive скрива всичко и прави всеки опит за отгатване бавен.
create-weaker-7z = Шифроването на 7z не забелязва променени байтове, а паролите му се отгатват по-бързо. .bhive скрива всичко и прави всеки опит за отгатване бавен.
create-use-bhive = Използване на .bhive
inputs-add-files-title = Добавяне на файлове
inputs-add-folders-title = Добавяне на папки
inputs-label = Файлове и папки
inputs-list = Входни данни
inputs-empty = Добавете файлове или папки или ги пуснете тук.
inputs-remove = Премахване на { $name }
convert-title = Преобразуване на { $name }
convert = Преобразуване
create = Създаване
create-instead = Вместо това файловете отиват в нов архив.
convert-source = Източник
create-save-as = Записване като
create-level = Ниво
create-solid = Компресиране на файловете заедно: по-малък размер, но по-бавно четене на отделен файл
create-threads-hint = Празно означава настройката от конфигурацията; 0 означава по една на ядро.
create-password-hint = Оставете празно, за да няма шифроване.
create-zipcrypto = ZipCrypto (слабо, за стари инструменти)
create-encrypt-names = Шифроване и на имената на файловете
convert-who-can-open = Кой може да го отваря
convert-keeps-ways-hint = Новият архив се отваря по същите начини като { $name }. „Кой може да отваря архива“ променя това след това.
convert-new-ways = Нови начини за достъп, избрани по-долу
convert-decrypt = Записване на шифрованите елементи на { $name } без парола
convert-or-password = Или задайте парола на новия архив по-горе.
convert-or-way = Или задайте начин за достъп на новия архив по-горе.
convert-cant-encrypt = Форматът { $format } не поддържа шифроване.
create-volumes = Разделяне на томове
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Размер като 100m, 4g или 700MB. Празно за един файл.
create-volumes-none = Без
create-exclude = Изключване
create-exclude-hint = По един шаблон на ред, например *.tmp или node_modules.

job-adding-to = Добавяне в { $name }
job-checking = Проверка на { $name }
job-updating = Актуализиране на { $name }

## Adding files to an archive.

edit-overwrite-ask = Питане всеки път
edit-overwrite-always = Замяна на елемента в архива
edit-overwrite-newer = Замяна, ако файлът е по-нов
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Запазване и на двата, с добавяне на новия като „име (1)“
edit-overwrite-never = Пропускане на файла
add-no-inputs = Добавете файлове или папки, които да поставите в него.
add-password-names = Въведете паролата на архива: имената му са шифровани.
add-password-new = Въведете парола за новите файлове или не ги шифровайте.
add-names-encrypted-hint = Имената в архива са шифровани, затова новите файлове получават неговата парола.
add-unencrypted-hint = Новите файлове се добавят нешифровани до шифрованите.
add-encrypt = Шифроване на новите файлове
add-title = Добавяне в { $name }
add = Добавяне
add-into = В папката
add-into-hint = Папка в архива; празно за най-горното ниво. Създава се, ако я няма.
add-into-top = Най-горното ниво на архива
add-already-there = Вече съществува
add-already-there-hint = Когато архивът има елемент с пътя на даден файл.
add-method-hint = За новите файлове.
add-level-whole = Целият архив се компресира отново на това ниво.
add-level-own = Собственото ниво на архива, { $level }.
add-protection = Защита
add-protection-hint = Новите файлове се шифроват като останалите и се отварят по същите начини за достъп. За да промените кой може да го отваря, използвайте „Кой може да отваря архива“.
add-drops-signatures = { $count ->
    [one] Добавянето променя съдържанието, затова подписът му се премахва. Подпишете го отново тук.
   *[other] Добавянето променя съдържанието, затова неговите { $count } подписа се премахват. Подпишете го отново тук.
}
add-sign-hint = Подписване на архива, след като файловете бъдат добавени.

## Updating an archive from a folder.

update-title = Актуализиране на { $name } от папка
update-no-folder = Изберете папката, от която да бъде актуализиран.
update-nothing = Няма нищо за актуализиране: архивът съответства на папката.
update-new = Нов
update-changed = Променен
update-unchanged = Непроменен
update-gone = Липсва
update-description = Новите файлове се добавят, а променените се заменят. Останалата част от архива не се засяга.
update = Актуализиране
update-folder = Папка
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Файловете ѝ са в архива под { $path }/, както ги съхранява „Добавяне на папка“.
update-folder-placeholder = Папката на диска
update-into-hint = Папката в архива, в която е била добавена; празно за най-горното ниво.
update-changes = Промени
update-remove = Премахване на файловете, които липсват
update-content = Сравняване на съдържанието (по-бавно)
update-content-hint = Файл, чиито байтове се различават, е променен.
update-time-hint = Файл, чийто размер или час на промяна се различава, е променен.
update-protection-hint = Новите файлове се шифроват като останалите и се отварят по същите начини за достъп.
update-drops-signatures = { $count ->
    [one] Актуализирането променя съдържанието, затова подписът му се премахва. Подпишете го отново тук.
   *[other] Актуализирането променя съдържанието, затова неговите { $count } подписа се премахват. Подпишете го отново тук.
}
update-sign-hint = Подписване на архива, след като бъде актуализиран.
update-plan = Какво ще се промени
update-checking = Проверка на { $name }…
update-more = { $count ->
    [one] още { $count } промяна
   *[other] още { $count } промени
}

job-deleting-from = Изтриване от { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Преименуване на { $what } в { $name }

sign-again-deleting = Изтриването премахна подписите му. Да се подпише ли отново?
sign-again-renaming = Преименуването премахна подписите му. Да се подпише ли отново?
delete-cant-undo = Това не може да бъде отменено.
rename-question = Да се преименува ли { $from } на { $to }?
rename-new-name = Ново име за { $name }

## A file opened from an archive and changed in its app.

changed-title = Файлът { $name } е променен
changed-question = Да се актуализира ли в { $name }?

## A program opened from an archive.

run-title = Да се стартира ли { $name } от { $archive }?
run-description = Програмите от архиви могат да навредят на компютъра ви. Windows първо я проверява, както прави с изтеглените файлове.
run = Стартиране

folders-list = Отворени папки
folders-heading = Отворени като папки
folders-copy-of = Копие на { $archive }
folders-open-name = Отваряне на { $name }
folders-open-in-explorer = Отваряне на { $path } във Файловия мениджър
folders-open = Отваряне
folders-close-name = Затваряне на { $name }
folders-close-hint = Затваряне: папката изчезва
folders-closing-busy = Затваряне…
folders-offer-title = Отваряне на { $name } като папка
folders-offer-description = Windows може да показва архиви като папки чрез Projected File System – незадължителен компонент на Windows. Да се включи ли? (Windows ще поиска разрешение.)
folders-extract-instead = Извличане вместо това
folders-turn-on = Включване
folders-offer-note = „Извличане вместо това“ поставя копие на архива в папката: то заема място на диска, а „Затвори“ го премахва.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows трябва първо да се рестартира
folders-no-projfs-restart = Компонентът Projected File System е включен и ще показва архивите като папки след рестартиране на Windows. Вместо това BeeZip може да извлече копие на { $name } в папката.
folders-no-projfs-declined-title = Компонентът Projected File System не беше включен
folders-no-projfs-declined = Windows не получи разрешение да го включи. Вместо това BeeZip може да извлече копие на { $name } в папката.
folders-no-projfs-unsupported-title = Тази версия на Windows не може да показва архиви като папки
folders-no-projfs-unsupported = Компонентът Projected File System не е наличен тук. Вместо това BeeZip може да извлече копие на { $name } в папката.
folders-no-projfs-failed-title = Компонентът Projected File System не може да бъде използван
folders-no-projfs-failed = Вместо това BeeZip може да извлече копие на { $name } в папката.
folders-copy-note = Копието заема място на диска, а „Затвори“ го премахва.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = архива
folders-move-title = Преместване на файловете от { $name } в
folders-close-question = Да се затвори ли { $name }?
folders-keep = Запазване
folders-put = Поставяне в архива
folders-move = Преместване…
folders-your-files = Вашите файлове
folders-more = и още { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] „Запазване“ го поставя в „{ $folder }“, до папката. „Преместване…“ го поставя в папка по ваш избор.
   *[other] „Запазване“ ги поставя в „{ $folder }“, до папката. „Преместване…“ ги поставя в папка по ваш избор.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] „Поставяне в архива“ го поставя в { $archive } и премахва от него това, което липсва в папката.
       *[other] „Поставяне в архива“ ги поставя в { $archive } и премахва от него това, което липсва в папката.
    }
   *[no] { $count ->
        [one] „Поставяне в архива“ го поставя в { $archive }.
       *[other] „Поставяне в архива“ ги поставя в { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Оставете празно, за да няма парола.
password-hide = Скриване на паролата
password-show = Показване на паролата
password-suggest = Предлагане на парола
password-suggest-hint = Шест случайни думи: около 77 бита
password-cost = Цена на отгатването
password-cost-standard = Стандартна: около 0,3 с за отваряне, изисква 1 ГБ памет
password-cost-strong = Висока: около 1 с за отваряне, изисква 2 ГБ памет
filter-certificates = Сертификати
filter-certificates-with-keys = Сертификати с ключове
recipients-pick-title = Шифроване за сертификати
recipients-label = Хора и ключове
recipients-hint = Шифроване за публичния ключ или сертификата на някого: той го отваря с частния си ключ.
recipients-chips = Шифрован за
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… или age1pq1…, или име на контакт
recipients-input = Публичен ключ или контакт
recipients-add-contact = Добавяне на контакт
recipients-add-contact-option = Добавяне на контакт…
recipients-add-certificate = Добавяне на сертификат
recipients-add-certificate-option = Добавяне на сертификат…
certificate-file = Файл на сертификат…
protection-recovery-key = Създаване на ключ за възстановяване: 48 цифри, които го отварят, когато всичко друго не успее, показани веднъж
protection-this-pc = Разрешаване на този компютър да го отваря с ключ, който се пази в неговия TPM и никога не го напуска
protection-pin = ПИН за „Този компютър“
protection-pin-placeholder = ПИН (по избор)
protection-pin-hint = TPM защитава ПИН кода от отгатване. Без ПИН всеки, който е влязъл в този компютър с вашия акаунт, може да го отвори.
protection-security-key = Разрешаване на ключ за защита да го отваря: Windows иска докосване
protection-windows-hello = Разрешаване на Windows Hello да го отваря: лицето ви, пръстов отпечатък или ПИН кода ви, само на този компютър
sign-with-pick-title = Подписване с файл на сертификат
sign-with = Подписване с
sign-with-hint = Подписът показва кой го е създал и че нищо в него не е променено оттогава.
sign-with-chips = Подписан с
sign-with-none = Няма ключове за подписване: създайте такъв в настройките
sign-with-dont = Без подписване
sign-with-add = Добавяне на подписващ…

job-reading-who-can-open = Четене на това кой може да отваря { $name }
job-removing-way = Премахване на начин за достъп до { $name }
job-adding-ways = Добавяне на начини за достъп до { $name }
job-new-key = Създаване на нов ключ за { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Създаване на нов ключ
new-key-description = Всеки файл се запечатва отново с нов ключ и всеки начин за достъп се изгражда наново, така че никой, запазил стария ключ, не може да отваря по-късните версии.
new-key-recipients = Да се изградят ли наново начините за достъп на тези хора? Архивът посочва кои са те, но всеки, който е имал ключа му, би могъл да промени това: проверете всеки ключ или сертификат.
new-key-recipients-list = Получатели
new-key-recipient-own = { $way }, вашият ключ { $name }
new-key-recipient-contact = { $way }, вашият контакт { $name }
new-key-certificate = Тук е известен само субектът на сертификата, според архива: проверете с притежателя му, преди да го изградите наново.
new-key-password-hint = { $count ->
    [one] Въведете паролата отново или нова: старата не може да бъде прочетена обратно. Оставете празно, за да премахнете паролата.
   *[other] Въведете паролата отново или нова: старата не може да бъде прочетена обратно. Архивът има { $count } пароли; новият ключ има една. Оставете празно, за да премахнете паролата.
}
new-key-recovery-key = Ключът за възстановяване се заменя с нов, показан веднъж: старият спира да работи.
new-key-security-key = Всеки ключ за защита изисква докосване.
new-key-windows-hello = Windows Hello ще поиска лицето ви, пръстов отпечатък или ПИН кода ви.
new-key-this-pc = „Този компютър“ може да поиска своя ПИН.
new-key-keep-portable = Запазете поне един начин за достъп, който работи на друг компютър.
who-remove-question = Да се премахне ли { $way } от { $name }?
who-remove-body = Този начин за достъп вече няма да отваря архива. Някой, който го е отварял преди, може да е запазил ключа му: новият ключ го лишава от достъп до по-късните версии.
remove = Премахване
who-title = Кой може да отваря { $name }
who-new-key-hint = Запечатване на всичко с нов ключ
who-new-key = Нов ключ…
who-add-to-archive = Добавяне към архива
who-add-way = Добавяне на начин за достъп…
who-reading = Четене…
who-ways = Начини за достъп
who-your-key = (вашият ключ { $name })
who-contact = (контакт { $name })
who-this-pc-only = Само на този компютър.
who-post-quantum = Постквантов.
who-classic = Класически: квантов компютър би могъл да го отвори.
who-last-stays = Последният начин за достъп, който работи на друг компютър, остава
who-resists-quantum = Устойчив на квантови компютри: всеки начин за достъп е постквантов.
who-doesnt-resist-quantum = Не е устойчив на квантови компютри: някои начини за достъп използват класически ключове.
who-removing-note = Премахването на начин за достъп не отнема вече дадения достъп: някой, който е отварял архива преди, може да е запазил ключа му. Новият ключ го лишава от достъп до по-късните версии.
who-add-password = Добавяне на парола
who-add-password-hint = Оставете празно, за да не добавяте парола.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Използване на ключ за защита или Windows Hello
unlock-use-this-pc = Използване на „Този компютър“ или вашия сертификат
unlock-use-certificate = Използване на вашия сертификат
unlock-use-key = Използване на вашия ключ
unlock-use-password = Използване на паролата
unlock-use-recovery-key = Използване на ключа за възстановяване
unlock-note-security-key = Windows ще поиска докосване, ПИН или лицето ви.
unlock-note-pin = Windows може да поиска ПИН.
unlock-with-this-pc = Отключване с „Този компютър“
unlock-pin-warning = Windows блокира TPM за няколко часа след няколко грешни ПИН кода. Ако не сте сигурни, отворете го по друг начин.
unlock = Отключване
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: архивът е шифрован.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Това не го отвори: { $reason }
unlock-failed = Това не го отвори. Опитайте отново или с друг начин за достъп.
unlock-recovery-key-hint = 48 цифри в 8 групи по 6.
unlock-here = На този компютър
unlock-elsewhere = Други начини за достъп
unlock-not-here = { $way }: не на този компютър
unlock-this-job = BeeZip използва това, което въвеждате, само за тази задача и никога не го запазва.

job-signing = Подписване на { $name }
job-removing-signatures = Премахване на подписите от { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Ключ за възстановяване на BeeZip за { $name }
recovery-key-sheet-opens = Той отваря { $path }, когато всеки друг начин за достъп не успее.
recovery-key-sheet-keep-away = Всеки, който го има, може да отвори архива: пазете го на сигурно място, далеч от архива.
recovery-key-sheet-keep = Всеки, който го има, може да отвори архива: пазете го на сигурно място.
recovery-key-copied = Копирано. Поставете го на сигурно място, преди да копирате нещо друго.
recovery-key-no-clipboard = Няма достъп до клипборда. Изберете ключа и го копирайте.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } ключ за възстановяване.txt
recovery-key-saved = Записано в { $path }. Пазете файла другаде, не до архива.
recovery-key-saving = Записване на ключа за възстановяване
recovery-key-printed = Изпратено към принтера. Пазете страницата на сигурно място.
recovery-key-title = Вашият ключ за възстановяване
recovery-key-description = Той отваря { $name }, когато всеки друг начин за достъп не успее. BeeZip го показва само този път и не го пази.
recovery-key-copy = Копиране
recovery-key-save = Записване…
recovery-key-print = Печат…
recovery-key-keep-hint = Всеки, който го има, може да отвори архива. Пазете го далеч от архива: на хартия или в диспечер на пароли.
recovery-key-noted = Записах го

## Signing a .bhive.

sign-title = Подписване на { $name }
sign-description = Подписът показва кой е създал съдържанието и че нищо не е променено оттогава. Промяната на това кой може да го отваря запазва подписите; промяната на файловете му ги премахва.
sign = Подписване
sign-its-signatures = Подписите му
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Премахване на подписа на { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Вашите ключове, които вече са го подписали: { $names }.

job-adding-contact = Добавяне на { $name } към вашите контакти

## A .bhive's signatures.

signature-status-valid = Валиден
signature-status-changed = Не съвпада: архивът е променен след подписването
signature-status-unknown-algorithm = Не можа да бъде проверен: алгоритъм, който BeeZip не познава
signature-status-not-checked = Не можа да бъде проверен
contact-added = { $name } вече е контакт
contact-added-body = Отсега нататък подписите на този контакт показват името му.
contact-adding = Добавяне на контакта
contact-name = Име на контакта
contact-name-placeholder = Име
contact-add = Добавяне към контактите
signature-check-certificate = Системата не се доверява на този сертификат. Проверете отпечатъка му, { $fingerprint }, с подписващия по телефона или лично, преди да го добавите.
signature-check-fingerprint = Проверете отпечатъка с подписващия по телефона или лично, преди да го добавите.
signatures-title = Подписи на { $name }
signature-signed-by = Подписал
signature-certificate-for = Сертификат за
signature-as-certificate-says = { $subject }, според сертификата
signature-status = Състояние
signature-known = Известен
signature-not-known = Не: не е ваш ключ, ключ на контакт или сертификат, на който системата се доверява
signature-fingerprint = Отпечатък
signature-certificate-fingerprint = Отпечатък на сертификата
signature-issued-by = Издаден от
signature-algorithm = Алгоритъм
signature-algorithm-post-quantum = { $name }, постквантов
signature-signed-at = Подписан на
signature-claimed = { $time }, според подписващия: не е доказано
signature-note = Бележка
# { $note } comes from the engine, in English.
signature-cant-add = Не може да бъде добавен към контактите ви: { $note }.
signature-untrusted = Системата не се доверява на този сертификат. Проверете отпечатъка с подписващия, преди да се доверите на това, което е подписал.
signature = Подпис
signature-line-certificate-for = сертификат за { $subject }
signature-details = Подробности…

job-adding-recovery-data = Добавяне на данни за възстановяване към { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Архивът { $name } изглежда повреден. Данните му за възстановяване може да го поправят.
damage-looks-because = Архивът { $name } изглежда повреден: { $message }. Данните му за възстановяване може да го поправят.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Това, което не могат да поправят, е загубено: { $message }.
damage-reads-in-full = Всички елементи все още се четат изцяло.
damage-uncovered = Архивът { $name } е повреден там, където данните му за възстановяване не го покриват.
damage-uncovered-because = Архивът { $name } е повреден там, където данните му за възстановяване не го покриват: { $message }.
damage = Повреда
repair-button = Поправка…
damage-has-recovery-data = Архивът има данни за възстановяване, които може да го поправят.
recovery-remove-question = Да се премахнат ли данните за възстановяване от { $name }?
recovery-remove-body = BeeZip записва архива отново без тях, както при уплътняване. След това „Поправка“ няма да може да поправя повреди в него.
recovery-none = Няма
recovery-add-button = Добавяне на данни за възстановяване…
recovery-remove-hint = Записване на архива отново без данните му за възстановяване
recovery-remove-button = Премахване…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Те { $mends }; { $before } → { $after }.
recovery-added = Добавени са данни за възстановяване към { $name }
recovery-add-title = Добавяне на данни за възстановяване към { $name }
recovery-add-description = Данните за възстановяване позволяват на „Поправка“ да възстанови повредените части на архива байт по байт. Те се добавят в края на файла, затова не изискват парола, запазват подписите и не добавят версия.
recovery-adding = Добавяне…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Архивът вече има данни за възстановяване: { $line }. Това, което добавите, покрива целия архив; сегашните остават, докато архивът не бъде уплътнен.
recovery-amount = Количество
recovery-amount-hint = Дял от размера на архива. Повече поправя повече повреди и добавя толкова към файла.

## Repairing a damaged .bhive.

repair-no-file = Изберете файла, в който да се запише.
repair-same-file = Изберете друг файл или го поправете на място.
repair-lost = { $count ->
    [one] { $count } част имаше повече повреди, отколкото поправят данните за възстановяване, и беше оставена непроменена: файловете с байтове в нея не могат да бъдат прочетени.
   *[other] { $count } части имаха повече повреди, отколкото поправят данните за възстановяване, и бяха оставени непроменени: файловете с байтове в тях не могат да бъдат прочетени.
}
repair-cut-short = Една редакция на архива е била прекъсната: поправеният архив е върнат към версия { $version }, последната завършена ({ $before } → { $after }).
repair-nothing-mended = Нищо в { $name } не можа да бъде поправено.
repair-nothing-needed = Нищо в { $name } не се нуждаеше от поправка.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = BeeZip възстанови { $rebuilt } байт по байт.
repair-mended-where-it-is = Архивът { $name } е поправен на място.
repair-title = Поправка на { $name }
repair-showing = Показване на поправения архив
repair-open-it = Отваряне
repair-mended-archive-label = Поправеният архив:
repair-description = BeeZip проверява архива спрямо данните му за възстановяване и възстановява повреденото байт по байт.
repair-repairing = Поправяне…
repair = Поправка
repair-mended-archive = Поправен архив
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = До него, като { $name }
repair-to-file = В друг файл
repair-the-mended-archive = Поправеният архив
repair-in-place = Върху { $name }, на място
repair-failing-disk = При диск, който отказва, нов файл на друго място е по-безопасен.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Отменено. Файловете, чието записване беше започнало, са премахнати.
job-cancelled = Отменено.
# A line in a job's copied log.
job-log-warning = Предупреждение: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Ще бъде променен { $count } елемент в { $name }
   *[other] Ще бъдат променени { $count } елемента в { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] добавен { $count } файл
   *[other] добавени { $count } файла
}
edit-replaced = { $count ->
    [one] заменен { $count } елемент
   *[other] заменени { $count } елемента
}
edit-removed = { $count ->
    [one] премахнат { $count } елемент
   *[other] премахнати { $count } елемента
}
edit-renamed = { $count ->
    [one] преименуван { $count } елемент
   *[other] преименувани { $count } елемента
}
# The last part was added files.
edit-done-to = { $parts } в { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } в { $name }
# The last part was removed entries.
edit-done-from = { $parts } от { $name }
edit-nothing = Нищо не е променено в { $name }
edit-unchanged = { $count ->
    [one] { $count } файл без промяна
   *[other] { $count } файла без промяна
}
edit-in-place = записано на място
edit-copied = { $count ->
    [one] { $count } елемент, копиран без промяна
   *[other] { $count } елемента, копирани без промяна
}
edit-recompressed = { $count ->
    [one] { $count } елемент, компресиран отново
   *[other] { $count } елемента, компресирани отново
}
edit-skipped = { $count ->
    [one] { $count } пропуснат файл
   *[other] { $count } пропуснати файла
}
edit-unencrypted = { $count ->
    [one] { $count } нов файл без шифроване
   *[other] { $count } нови файла без шифроване
}
summary-volumes = { $count ->
    [one] { $count } том
   *[other] { $count } тома
}
summary-extract-would = { $count ->
    [one] Ще бъде извлечен { $count } елемент в { $dest }
   *[other] Ще бъдат извлечени { $count } елемента в { $dest }
}
summary-skipped = { $count ->
    [one] { $count } пропуснат
   *[other] { $count } пропуснати
}
summary-renamed = { $count ->
    [one] { $count } преименуван
   *[other] { $count } преименувани
}
summary-extracted = { $count ->
    [one] Извлечен { $count } файл, { $size }, в { $dest }
   *[other] Извлечени { $count } файла, { $size }, в { $dest }
}
summary-create-would = { $count ->
    [one] Ще бъде добавен { $count } елемент
   *[other] Ще бъдат добавени { $count } елемента
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Записано в { $what }: { $count } файл, { $before }, компресиран до { $after } ({ $ratio })
   *[other] Записано в { $what }: { $count } файла, { $before }, компресирани до { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] Единственият елемент е наред (прочетени { $size })
   *[other] Всички { $count } елемента са наред (прочетени { $size })
}
summary-versions = { $count ->
    [one] { $count } версия
   *[other] { $count } версии
}
summary-versions-cut-short = { $count ->
    [one] { $count } версия; последната редакция е прекъсната
   *[other] { $count } версии; последната редакция е прекъсната
}
summary-compacted = { $count ->
    [one] Архивът { $name } е уплътнен, запазена е { $count } версия
   *[other] Архивът { $name } е уплътнен, запазени са { $count } версии
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Добавени са данни за възстановяване към { $name }: те { $mends }
summary-convert-would = { $count ->
    [one] Ще бъде записан { $count } елемент
   *[other] Ще бъдат записани { $count } елемента
}
summary-converted = { $count ->
    [one] Записано в { $what }: { $count } файл, { $before } → { $after }
   *[other] Записано в { $what }: { $count } файла, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } елемент, който форматът не поддържа, е пропуснат
   *[other] { $text }; { $count } елемента, които форматът не поддържа, са пропуснати
}
summary-opened = Отворено: { $path }
summary-wrote = Записано: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } начин за достъп, постквантов
       *[other] { $count } начина за достъп, всички постквантови
    }
    [some] { $count ->
        [one] { $count } начин за достъп, класически
       *[other] { $count } начина за достъп, някои от тях класически
    }
   *[none] { $count ->
        [one] { $count } начин за достъп
       *[other] { $count } начина за достъп
    }
}
summary-signatures = { $count ->
    [0] Сега няма подписи
    [one] Сега има { $count } подпис
   *[other] Сега има { $count } подписа
}
summary-folders = { $count ->
    [one] { $count } отворена папка
   *[other] { $count } отворени папки
}
summary-projfs-on = Windows Projected File System: включен
summary-projfs-off = Windows Projected File System: изключен
summary-projfs-restart_needed = Windows Projected File System: включва се след рестартиране на Windows
summary-projfs-unsupported = Windows Projected File System: не е наличен тук
summary-enabled-on = Компонентът Windows Projected File System е включен
summary-enabled-restart_needed = Компонентът Windows Projected File System е включен: работи след рестартиране на Windows
summary-enabled-declined = Компонентът Windows Projected File System не беше включен: Windows не получи разрешение
summary-key-made = Създаден ключ: { $name } ({ $fingerprint })
summary-key-added = Добавено: { $name } ({ $fingerprint })
summary-key-deleted = Изтрито: { $name }
summary-key-exported = Ключът е експортиран
summary-keys = { $count ->
    [one] { $count } ключ
   *[other] { $count } ключа
}
summary-certificates = { $count ->
    [one] { $count } сертификат
   *[other] { $count } сертификата
}
job-no-clipboard = Няма достъп до клипборда
job-no-clipboard-body = Вместо това изберете текста на задачата и го копирайте.
job-copy-hint = Копиране на заглавието, резултата и журнала на задачата
job-copied = Копирано
job-progress-bytes = { $done } от { $total }
job-progress-entries = { $count ->
    [one] { $done } от { $count } елемент
   *[other] { $done } от { $count } елемента
}
job-progress-entries-done = { $count ->
    [one] { $count } елемент
   *[other] { $count } елемента
}
job-not-done = Не е завършена
job-hide-log = Скриване на журнала
job-log = Журнал ({ $count })
job-show-report = Показване на отчета
job-log-label = { $title }: журнал
job-log-more = { $count ->
    [one] Още { $count } ред: „Копиране“ копира целия журнал.
   *[other] Още { $count } реда: „Копиране“ копира целия журнал.
}
jobs-none = Няма задачи
jobs-finished = { $count ->
    [one] { $count } завършена задача
   *[other] { $count } завършени задачи
}
jobs-running = { $count ->
    [one] { $count } задача се изпълнява
   *[other] { $count } задачи се изпълняват
}
jobs = Задачи
jobs-resize = Преоразмеряване на панела със задачи
jobs-clear = Изчистване на завършените
jobs-hide = Скриване
jobs-show = Показване
jobs-list = Списък със задачи

## The report of an extraction that met unsafe entries.

report-title = Елементи, които не са извлечени така, както са съхранени
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Пропуснати ({ $count })
report-renamed = Преименувани ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = стана
report-empty = Отчетът е празен.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Нищо не е записано. Това, което не може да бъде поправено, е загубено; извличането пак изважда всеки файл, до който повредата не достига.
job-window-not-extracted = Не е извлечено: архивът е променен след подписването.
job-window-changed-title = Архивът { $name } е променен след подписването
job-window-dont-extract = Без извличане
job-window-extract-anyway = Извличане въпреки това
job-window-changed-warning = Това, което извличате, може да не е това, което е създал подписващият.
job-window-already-there = { $name } вече съществува
job-window-skip = Пропускане
job-window-keep-both = Запазване и на двата
job-window-replace = Замяна
job-window-add-to-it = Добавяне към него
job-window-add-to-it-hint = „Добавяне към него“ добавя файловете към него, като пита за тези, които вече има.
job-window-keep-both-hint = „Запазване и на двата“ записва { $name } до него.
# How long a job has left: "2 min left".
job-time-left = Остават { $time }
job-window-open-folder = Отваряне на папката
job-window-skipped = Пропуснато: архивът е оставен непроменен.
job-window-done = Готово
job-window-cancelled = Отменено
job-window-failed = { $title }: неуспешно
job-window-some-failed = Готово, неуспешни: { $failed } от { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } от { $count }
job-window-results = Резултати

## Password and overwrite prompts.

password-needed = Необходима е парола
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: елементът „{ $name }“ е шифрован.
password-this-job = BeeZip я използва само за тази задача и никога не я запазва.
overwrite-Replace = Замяна
overwrite-ReplaceAll = Замяна на всички
overwrite-Skip = Пропускане
overwrite-SkipAll = Пропускане на всички
overwrite-Rename = Запазване и на двата
overwrite-already-in = { $name } вече е в { $archive }
overwrite-exists = Вече има файл с това име
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Замяна“ поставя новия файл на мястото на стария; „Запазване и на двата“ го добавя с ново име, например „име (1).txt“.
overwrite-extracting-hint = „Запазване и на двата“ го извлича с ново име, например „име (1).txt“.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = всички
bench-cell-all-threads = { $cell }, всички нишки
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } нишка
   *[other] { $cell }, { $count } нишки
}
bench-mbps = { $speed } МБ/с
bench-seconds = { $seconds } с
bench-speed-across = Показвана скорост
bench-compression-speed = Скорост на компресиране
bench-decompression-speed = Скорост на декомпресиране
bench-codecs = Кодеци
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 нишка · ■ няколко нишки · ◆ всички нишки
bench-empty = Всяка клетка се показва тук, когато завърши.
bench-axis-compression = Скорост на компресиране, МБ/с (логаритмична скала)
bench-axis-decompression = Скорост на декомпресиране, МБ/с (логаритмична скала)
bench-axis-size = Размер след компресиране (по-малкият е по-горе)
bench-tip-size = { $percent } от размера ({ $size })
bench-tip-compressing = Компресиране: { $speed }, { $memory } памет
bench-tip-decompressing = Декомпресиране: { $speed }, { $memory } памет
bench-results = Резултати от теста за производителност
bench-codec = Кодек
bench-compressing = Компресиране
bench-decompressing = Декомпресиране
bench-memory-compressing = Памет при компресиране
bench-memory-decompressing = Памет при декомпресиране
bench-time = Време
# { $error } comes from the engine, in English.
bench-cell-failed = Неуспешно: { $error }
bench-grid-default = Обичайните кодеци и нива (около 10 секунди)
bench-grid-full = Всички кодеци на всички нива (няколко минути)
bench-grid-threads = zstd и xz на 1, 4 и всички нишки (64 МБ, около минута)
bench = Тест за производителност
bench-pick-title = Тест за производителност с файл
bench-description = Всеки кодек компресира и декомпресира проба в паметта. Нищо не се записва.
bench-sample = Проба
bench-sample-own = Собствената на BeeZip: 8 МБ текст, JSON, код, двоични таблици и случайни байтове
bench-sample-file = Файл, прочетен като 16 участъка по цялата му дължина
bench-file = Файл
bench-cells-label = Клетки
bench-cancelled = { $cells ->
    [one] Отменено след { $cells } клетка, { $secs } с.
   *[other] Отменено след { $cells } клетки, { $secs } с.
}
bench-done = { $cells ->
    [one] { $cells } клетка за { $secs } с, на { $cpus } логически процесора.
   *[other] { $cells } клетки за { $secs } с, на { $cpus } логически процесора.
}
bench-failed = Неуспешни клетки: { $count }.
bench-cell-of = Клетка { $cell } от { $count }: { $current }
bench-preparing = Подготовка на пробата…

## About BeeZip, and the update banner.

about-notices-failed = Бележките не можаха да бъдат заредени. THIRD_PARTY_NOTICES.md се намира до BeeZip.exe.
about-loading = Зареждане…
about-checking = Проверка…
about-up-to-date = BeeZip { $version } е най-новата версия.
about-available-download = Налична е версия BeeZip { $version }: банерът под разделите я изтегля.
about-available-install = Налична е версия BeeZip { $version }: банерът под разделите я инсталира.
about-store = Microsoft Store поддържа това копие на BeeZip актуално.
about-check = Проверка за актуализации
about-update-check = Проверка за актуализация
about-title = За BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, компилация { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, компилация { $profile }, къмит { $commit }.
about-license = Лицензиран под MIT или Apache-2.0, по ваш избор.
about-formats = Формати
about-read = Четене
about-encrypt = Шифроване
about-codecs = Кодеци: { $codecs }. Всеки формат може да бъде разделен на томове („a.zip.001“…), а разделеният архив се отваря от всяка своя част.
about-notices = Бележки за трети страни
update-downloading-share = Изтегляне… { $share }
update-downloading = Изтегляне…
update-waiting = { $count ->
    [one] Изчакване на една задача да завърши…
   *[other] Изчакване на { $count } задачи да завършат…
}
update-installing = Инсталиране; BeeZip ще се рестартира…
update-available = Налична е версия BeeZip { $version }.
update-whats-new = Какво ново
update-download = Изтегляне
update-when-jobs-finish = Актуализиране, когато задачите завършат
update-and-restart = Актуализиране и рестартиране

## Copy as CLI.

cli-no-clipboard = Няма достъп до клипборда. Изберете реда по-горе и го копирайте.
cli-copy-hint = Копиране на командата beezip, която прави същото
cli-copy = Копиране като CLI
cli-password-left-out = Паролата е пропусната; командата ще я поиска.

## The preview pane.

preview-too-big = Това изображение е над 16 МБ – твърде голямо за визуализация. Извлечете го, за да го отворите.
preview-cancelled = Визуализацията беше отменена.
preview-first-64k = Показани са първите 64 КБ.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Някои байтове не са UTF-8 и се показват като �.
preview-load-more = Зареждане на още
preview-sha256-no-clipboard = Вместо това изберете SHA-256 и го копирайте.
preview-copy-sha256 = Копиране на SHA-256
preview-copy-sha256-hint = Копиране на SHA-256 на файла
preview-select = Изберете файл, за да го визуализирате.
preview-solid = Този архив е непрекъснат: визуализирането на файл декодира всичко, съхранено преди него в блока му, което може да отнеме известно време.
preview-files = Визуализация на файлове

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Команди
palette-placeholder = Въведете команда или действие…
palette-no-match = Няма съвпадащи команди.
# The list of what matches what was typed, for screen readers.
palette-matches = Предложения
form-no-arguments = Тази команда няма аргументи.
form-choose = Избиране…
form-default = По подразбиране
form-one-per-line = По един на ред

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (щракнете двукратно за ширината по подразбиране)
splitter-hint-height = { $label } (щракнете двукратно за височината по подразбиране)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Отваря архиви, постквантов (age1pq1…)
key-kind-classic = Отваря архиви, класически (age1…), за по-стари инструменти на age
key-kind-signing = Подписва архиви (bzsig1…)
key-kind-short-post-quantum = Отваря архиви, постквантов
key-kind-short-classic = Отваря архиви, класически
key-kind-short-signing = Подписва архиви
key-kind-short-certificate = Сертификат
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, издаден от { $issuer }
contact-certificate-self = { $who }, самоподписан
contact-certificate-until = { $text }, до { $day }
contact-certificate-expired = { $text }, изтекъл на { $day }
keys-sealed-windows = Частните ключове се пазят запечатани от Windows за вашия акаунт и никога не напускат този компютър, освен ако не направите резервно копие.
keys-sealed-macos = Частните ключове се пазят във вашия ключодържател за вход и никога не напускат този Mac, освен ако не направите резервно копие.
keys-sealed-other = Частните ключове се пазят във файлове, които само вие можете да четете, както age и ssh пазят своите.
keys-no-clipboard-body = Щракнете върху прозореца и опитайте отново.
keys-backup-title = Резервно копие на { $name }
keys-backup-description = Всеки, който има това, може да отвори това, което ключът отваря, или да подписва от ваше име. Пазете го офлайн, на сигурно място.
keys-private-copied = Частният ключ е копиран
keys-certificate-copied = Сертификатът на { $name } е копиран
keys-public-copied = Публичният ключ на { $name } е копиран
keys-show-private-question = Да се покаже ли частният ключ на { $name }?
keys-show-private-body = { $signing ->
    [yes] Всеки, който го има, може да отвори това, което той отваря, или да подписва от ваше име.
   *[no] Всеки, който го има, може да отвори това, което той отваря.
}
keys-show-it = Показване
keys-delete-own-signing = Няма да можете да подписвате отново с този ключ.
keys-delete-own = Архивите, които отваря само този ключ, вече няма да могат да бъдат отворени.
keys-delete-contact = Архивите, които създавате, няма да го предлагат.
keys-delete-question = Да се изтрие ли { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, добавен на { $date }
# { $reason } comes from the system, in English.
keys-refused = Подписите му се разпознават; архивите не могат да бъдат шифровани за него: { $reason }
keys-copy-certificate = Копиране на сертификата на { $name }
keys-copy-public = Копиране на публичния ключ на { $name }
keys-copy-certificate-hint = Копиране на сертификата (PEM)
keys-copy-public-hint = Копиране на публичния ключ за споделяне
keys-backup-hint = Показване на частния ключ за резервно копие
keys-backup = Резервно копие…
keys-delete-name = Изтриване на { $name }
keys-ready = Ключът { $name } е готов
keys-ready-signing = Изберете го в „Подписване с“.
keys-ready-share = Споделете публичния му ключ, за да могат другите да шифроват за вас.
keys-make = Създаване на ключ
keys-name-placeholder = Име, например Работа
keys-what-for = За какво е
keys-make-button = Създаване
keys-add = Добавяне на ключ или сертификат
filter-keys-certificates = Ключове и сертификати
keys-one-of-yours = { $name } е един от вашите ключове
keys-add-hint = Публичен ключ (age1…, age1pq1…, bzsig1…) или нечий сертификат (.cer, .crt, .der, .pem) става контакт; частен ключ става ваш.
keys-whose = Чий е
keys-paste-instead = Поставяне вместо това
keys-key = Ключ
keys-paste-placeholder = Поставете ключа или сертификата тук
keys-from-file = От файл…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Може да се шифрова за него и да се подписва с него
certificate-can-encrypt = Може да се шифрова за него
certificate-can-sign = Може да се подписва с него
certificate-cant = Не може да се използва
certificate-key-software = частният му ключ е тук
certificate-key-smart-card = частният му ключ е на смарт карта
certificate-key-tpm = частният му ключ е в TPM
certificate-key-file = частният му ключ е във файл
certificate-no-key = няма частен ключ тук
certificate-untrusted = системата не му се доверява
certificate-expired = изтекъл
certificates-list-failed = Сертификатите не можаха да бъдат изброени: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Няма сертификати в „Лични“ или „Други хора“, които да могат да шифроват или подписват.
certificates-none-macos = Няма сертификати във вашия ключодържател, които да могат да шифроват или подписват.
certificates-none-other = В Linux сертификатите идват от файлове: изберете такъв в „Хора и ключове“.
certificates-title = Сертификати
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Издаден от { $issuer }, { $algorithm }, до { $date }
certificate-line-store = Издаден от { $issuer }, { $algorithm }, до { $date }, в { $store }
certificate-store-other-people = Други хора
certificate-store-personal = Лични
certificate-cant-encrypt = Не може да се шифрова: { $reason }
keys-yours = Вашите ключове
# { $sealed } says where the private keys are kept.
keys-yours-description = Ключове, за които може да се шифроват архиви, и ключове, които ги подписват. { $sealed }
keys-list-failed = Вашите ключове не можаха да бъдат изброени: { $error }
keys-none = Все още няма ключове.
keys-contacts = Контакти
keys-contacts-description = Публичните ключове и сертификатите на други хора, по име, за шифроване за тях и за разпознаване на подписите им.
keys-no-contacts = Все още няма контакти.
certificates-description = Сертификатите в системата, които могат да шифроват архиви или да ги подписват.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = пътят излиза навън чрез „..“
skip-reason-outside-dest = извън местоназначението
skip-reason-links-disabled = връзките са изключени
skip-reason-link-outside = връзка извън местоназначението
skip-reason-link-target-missing = целта на връзката липсва
skip-reason-invalid-path = невалиден път
skip-reason-unsupported = не се поддържа
skip-reason-unreadable = не може да бъде прочетен
skip-reason-exists = вече съществува
skip-reason-not-newer = не е по-нов
skip-reason-blocked = блокиран
skip-reason-link-failed = връзката не можа да бъде създадена
