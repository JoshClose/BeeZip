# BeeZip's app, in Russian (ru).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (ru): the words this translation uses throughout.
# archive → архив
# entry → элемент (архива)
# item → элемент (as Windows: «Элементов: 5»)
# file → файл
# folder → папка
# extract → извлечь (Windows: «Извлечь все»)
# compress → сжать (Windows: «Сжать в ZIP-файл»)
# add → добавить
# open → открыть
# test → проверить, проверка
# convert → преобразовать
# repair → исправить, исправление (Windows' Settings: «Исправить»)
# mend → исправить (what the recovery data does)
# rebuild → восстановить (побайтно)
# recovery data → данные для восстановления
# recovery key → ключ восстановления
# password → пароль
# key → ключ
# public key → открытый ключ
# private key → закрытый ключ
# signing key → ключ подписи
# contact → контакт
# certificate → сертификат
# signature / sign → подпись / подписать
# signer → автор подписи
# encrypt / encrypted → зашифровать / зашифрованный
# unlock → разблокировать
# way in → способ открытия
# overwrite → заменить (Windows: «Заменить», «Пропустить», «Сохранить оба»)
# skip → пропустить
# job → задание
# job window → окно задания
# version → версия
# damaged → поврежденный
# settings → параметры (Windows: «Параметры»)
# preview → предварительный просмотр
# preview pane → область просмотра
# right-click menu → контекстное меню
# Explorer → Проводник
# open as a folder → открыть как папку
# mark of the web → отметка «из Интернета»
# solid → непрерывный
# volume → том
# split archive → многотомный архив
# compact → уплотнить
# compression level → уровень сжатия
# thread → поток
# tab → вкладка
# log → журнал
# This PC → Этот компьютер
# security key → ключ безопасности
# PIN → ПИН-код (as Windows names it)
# KiB, MiB, GiB → КБ, МБ, ГБ (as Explorer shows sizes)
# you → вы (lowercase, as Microsoft writes it)
# Internet → Интернет (capitalized, as Microsoft writes it)
# post-quantum → постквантовый
# classic → классический
# fingerprint → отпечаток
# benchmark → тест производительности
# name encoding → кодировка имен
# link → ссылка (symbolic link → символическая ссылка)
# Projected File System → Windows Projected File System (Windows' own name), «компонент» where a case is needed
# Names of keys and contacts go in «» after a noun where Russian needs a case: ключ «Работа».

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip не удалось найти этот объект.
error-UnsupportedFormat = BeeZip не может открыть файл этого типа.
error-UnsupportedOperation = BeeZip не может выполнить это действие с этим архивом.
error-PasswordRequired = Требуется пароль.
error-WrongPassword = Неверный пароль.
error-Corrupt = Архив поврежден.
error-OutsideSandbox = Это место находится вне папок, в которые BeeZip разрешено записывать здесь.
error-KeyRequired = Архив зашифрован, и здесь нечем его открыть.
error-SignatureRequired = Архив не подписан тем, кем он должен быть подписан.
error-Conflict = Там уже есть объект с таким именем.
error-LimitExceeded = Превышено одно из ограничений BeeZip.
error-Cancelled = Отменено.
error-BackendUnavailable = Недоступно то, что нужно BeeZip для этого действия.
error-Io = Ошибка чтения или записи файла.
error-Unsafe = Некоторые элементы пропущены: извлекать их небезопасно.
error-InvalidArgs = BeeZip получил запрос, который не может выполнить.
error-Internal = В BeeZip произошла ошибка.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } поврежденный элемент ({ $what })
    [few] { $count } поврежденных элемента ({ $what })
    [many] { $count } поврежденных элементов ({ $what })
   *[other] { $count } поврежденного элемента ({ $what })
}
error-already-exists = `{ $path }` уже существует
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } небезопасный элемент пропущен
    [few] { $count } небезопасных элемента пропущено
    [many] { $count } небезопасных элементов пропущено
   *[other] { $count } небезопасного элемента пропущено
}; { $files ->
    [one] { $files } файл извлечен в { $dest }
    [few] { $files } файла извлечено в { $dest }
    [many] { $files } файлов извлечено в { $dest }
   *[other] { $files } файла извлечено в { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Элемент `{ $entry }` не извлечен: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. В архиве есть данные для восстановления, которые могут его исправить: { $command }
error-recovery-mends = { $error }. Архив поврежден в { $places ->
    [one] { $places } месте
    [few] { $places } местах
    [many] { $places } местах
   *[other] { $places } места
} ({ $size }), и данные для восстановления могут это исправить: { $command }
error-recovery-mends-itself = { $error }. Повреждены сами данные для восстановления, в { $places ->
    [one] { $places } месте
    [few] { $places } местах
    [many] { $places } местах
   *[other] { $places } места
}, и они могут это исправить: { $command }
error-recovery-too-much = { $error }. Архив поврежден в { $places ->
    [one] { $places } месте
    [few] { $places } местах
    [many] { $places } местах
   *[other] { $places } места
} ({ $size }), а это больше, чем могут исправить данные для восстановления (до { $most ->
    [one] { $most } места
    [few] { $most } мест
    [many] { $most } мест
   *[other] { $most } места
} или { $run } подряд), поэтому исправить его нельзя
error-recovery-too-much-itself = { $error }. Повреждены сами данные для восстановления, в { $places ->
    [one] { $places } месте
    [few] { $places } местах
    [many] { $places } местах
   *[other] { $places } места
}, а это больше, чем они могут исправить (до { $most ->
    [one] { $most } места
    [few] { $most } мест
    [many] { $most } мест
   *[other] { $most } места
} или { $run } подряд), поэтому исправить архив нельзя
error-recovery-no-damage = { $error }. Данные для восстановления не находят повреждений в той части, которую они охватывают, поэтому исправить это они не могут

## The welcome screen, shown with no archive open.

welcome-drop-here = Перетащите файлы сюда
welcome-drop-to-open = Отпустите, чтобы открыть
welcome-intro = Перетащите сюда архив, чтобы просмотреть его, или файлы и папки, чтобы упаковать их в новый архив. BeeZip читает zip, 7z, RAR, tar и сжатые файлы, включая многотомные архивы.
welcome-open = Открыть архив…
welcome-open-as-folder = Открыть как папку…
welcome-open-as-folder-title = Показать архив как папку, с которой может работать любая программа
welcome-new = Новый архив…
welcome-settings = Параметры
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K — список всех команд.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Открывать архивы с помощью BeeZip?
default-app-choose = Выбрать BeeZip…
default-app-not-now = Не сейчас
default-app-close = Закрыть
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows позволяет выбрать BeeZip для каждого используемого вами типа на странице BeeZip в приложении «Параметры».
default-app-windows-settings = Windows позволяет выбрать BeeZip для каждого используемого вами типа в разделе «Параметры» → «Приложения» → «Приложения по умолчанию».
default-app-other = BeeZip станет приложением для zip, 7z, tar и других архивов, которые он читает.
default-app-macos = BeeZip станет приложением для zip, 7z, tar и других архивов, которые он читает. macOS может попросить вас подтвердить это.
default-app-choosing = Выбор BeeZip
default-app-another = Другое приложение

opening-title = Открытие архивов
opening-description = { $platform ->
    [windows] Приложение, с помощью которого Проводник открывает архивы каждого типа.
    [macos] Приложение, с помощью которого Finder открывает архивы каждого типа.
   *[other] Приложение, с помощью которого ваш файловый менеджер открывает архивы каждого типа.
}
opening-now = Сейчас
opening-checking = Проверка…
opening-check-failed = Не удалось проверить: { $error }
opening-unknown = Система не сообщает, какое приложение открывает каждый тип.
opening-windows-asks = Windows спрашивает
opening-no-app = Нет приложения
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip из Microsoft Store
opening-copy-in = BeeZip в папке { $folder }
opening-another-copy = Другая копия BeeZip
opening-no-types = Типов пока нет
opening-not-installed = Эта копия BeeZip не установлена, поэтому не меняет сопоставления типов файлов.
opening-default-apps = Приложения по умолчанию
opening-default-apps-title = Страница BeeZip в параметрах Windows, где его можно выбрать для каждого типа
opening-with-beezip = Открывать архивы с помощью BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Параметры
settings-description = Изменения сохраняются сразу.
settings-created-later = (создается, когда вы измените параметр)
settings-open-config = Открыть config.toml
settings-opening-config = Открытие config.toml
settings-show-in-folder = Показать в папке
settings-showing-config = Показ config.toml в папке
settings-done = Готово
settings-load-failed = Не удалось прочитать параметры: { $error }
settings-config-broken = Файл config.toml нельзя использовать, поэтому BeeZip применяет значения по умолчанию, пока файл не будет исправлен. Изменение параметра здесь исправит файл, если он все еще является допустимым TOML.
settings-paths-none = Нет

settings-appearance = Внешний вид
settings-theme = Тема
settings-theme-hint = { $platform ->
    [macos] Тема «Системная» следует светлому или темному режиму macOS.
    [linux] Тема «Системная» следует светлому или темному режиму системы.
   *[windows] Тема «Системная» следует светлому или темному режиму Windows.
}
theme-system = Системная
theme-light = Светлая
theme-dark = Темная

settings-language = Язык
settings-language-system = { $platform ->
    [macos] Как в macOS ({ $name })
    [linux] Как в системе ({ $name })
   *[windows] Как в Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Приложение, его окна заданий, контекстное меню Проводника и область просмотра. Командная строка остается на английском языке.
   *[other] Приложение. Командная строка остается на английском языке.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Переведено Claude (ИИ).
settings-language-correct = Предложить исправление
settings-language-pseudo = Псевдоязык для тестирования

settings-extracting = Извлечение
settings-extract-overwrite = Файл уже существует
overwrite-ask = Спрашивать
overwrite-always = Заменять его
overwrite-newer = Заменять, если копия в архиве новее
overwrite-rename = Сохранять оба, переименовывая новый
overwrite-never = Оставлять существующий файл
settings-links = Ссылки
settings-links-hint = Если выключено, символические и жесткие ссылки из архива пропускаются.
settings-links-check = Создавать ссылки, которые содержит архив
settings-motw = Отметка «из Интернета»
settings-motw-hint = { $platform ->
    [macos] macOS проверяет приложение, отмеченное как загруженное из Интернета, перед его первым запуском.
   *[other] Windows предупреждает перед открытием файлов, отмеченных как загруженные из Интернета.
}
settings-motw-all = { $platform ->
    [macos] Сохранять отметку на извлеченных файлах, как это делает «Утилита архивов»
   *[other] Сохранять отметку на извлеченных файлах, как это делает Проводник
}
settings-motw-none = Не сохранять отметку
settings-names = Кодировка имен
settings-names-hint = Для имен, которые архив хранит в виде байтов: zip без флага UTF-8 и tar. Для каждой вкладки можно выбрать свою.
settings-threads = Потоки
settings-extract-threads-hint = Для zip и xz. 0 — по одному на ядро; 1 — один поток.

settings-editing = Изменение
settings-editing-description = Добавление файлов в архив из окна добавления или командой beezip add.
settings-edit-overwrite = Элемент уже существует

settings-creating = Создание
settings-create-threads-hint = 0 — по одному на ядро.
settings-recovery = Данные для восстановления
settings-recovery-hint = Для новых архивов .bhive, созданных в окне «Новый архив» и из командной строки: позволяют команде «Исправить» побайтно восстановить поврежденные части.
settings-codec = Кодек для отдельных файлов
settings-codec-hint = Кодек, который использует beezip compress, если кодек не указан.

settings-levels = Уровни сжатия
settings-levels-description = { $platform ->
    [windows] Уровень, с которым BeeZip сжимает, когда вы его не выбираете, например из контекстного меню Проводника или командной строки. С него же начинают окна «Новый архив» и «Добавить файлы». Чем ниже, тем быстрее; чем выше, тем меньше файлы. Пока вы не сдвинете ползунок, у каждого формата остается свое значение по умолчанию.
   *[other] Уровень, с которым BeeZip сжимает, когда вы его не выбираете, например из командной строки. С него же начинают окна «Новый архив» и «Добавить файлы». Чем ниже, тем быстрее; чем выше, тем меньше файлы. Пока вы не сдвинете ползунок, у каждого формата остается свое значение по умолчанию.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Для { $what }.
settings-levels-and = { $first }, а также { $second }
settings-levels-files = файлов { $list }
settings-levels-streams = потоков данных { $name }
settings-levels-archives = архивов { $list }
settings-levels-default-of = По умолчанию для { $name }: { $level }.
level-default = { $level } (по умолчанию)
level-reset = Вернуть значение по умолчанию для { $name }
level-reset-all-title = Вернуть значения по умолчанию
level-reset-title = Вернуть значение по умолчанию: { $level }

settings-limits = Ограничения
settings-limits-description = Защита от zip-бомб и архивов, которые разрастаются без меры. Пустое поле возвращает ограничению значение по умолчанию.
settings-expansion = Коэффициент расширения
settings-expansion-hint = Насколько может вырасти архив: отношение распакованного размера к сжатому.
settings-entries = Элементы
settings-entries-hint = Наибольшее число элементов в архиве.
settings-memory = Память декодера
settings-memory-hint = В МБ, для каждого декодера.
settings-total = Общий размер
settings-total-hint = Наибольший объем, который может распаковать одно задание, в байтах.
settings-unlimited = Без ограничений

settings-job-windows = Окна заданий
settings-job-windows-description = Контекстное меню Проводника открывает такое окно при каждом выборе команды: «Извлечь сюда», «Проверить архив», «Добавить в…»
settings-when-done = По завершении
settings-close-when-done = Закрывать окно после успешного выполнения, если ничего не было пропущено или переименовано

settings-store = Microsoft Store
settings-store-description = Microsoft Store обновляет эту копию BeeZip.
settings-store-local-cache = Эти параметры хранятся в собственной папке пакета из Store, которую Windows удаляет при удалении BeeZip.
settings-updates = Обновления
settings-updates-description = BeeZip запрашивает у GitHub последний выпуск. Обновление скачивается и устанавливается, только когда вы нажмете на него.
settings-look-for-updates = Проверять наличие обновлений
settings-updates-check = При запуске BeeZip, не чаще раза в день

settings-mcp = MCP-сервер
settings-mcp-description = Для beezip mcp, который используют ИИ-помощники. Его флаги --root и --read-only имеют приоритет над этими параметрами.
settings-mcp-roots = Может записывать в
settings-mcp-roots-hint = По одной папке в строке. Если папок нет, помощники могут читать архивы, но ничего не записывают.
settings-read-only = Только чтение
settings-read-only-check = Предлагать только команды, которые ничего не записывают

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Меню Проводника
explorer-description = Команды BeeZip в контекстном меню Проводника и его область просмотра для вашей учетной записи Windows.
explorer-menu = Меню
explorer-checking = Проверка…
explorer-only-windows = Меню Проводника есть только в Windows.
explorer-check-failed = Не удалось проверить меню: { $error }
explorer-installed-top = Установлено: команды на верхнем уровне
explorer-installed-submenu = Установлено: подменю «BeeZip»
explorer-installed-modern-dev = Установлено: меню Windows 11, как пакет для разработки
explorer-installed-modern = Установлено: меню Windows 11
explorer-from-store = Предоставлено пакетом из Microsoft Store
explorer-not-installed = Не установлено
explorer-other-store = BeeZip из Microsoft Store тоже установлен, поэтому Проводник показывает два меню BeeZip. Удалите одну из копий.
explorer-other-installer = У BeeZip, установленного установщиком, или у переносной копии тоже есть меню, поэтому Проводник показывает два меню BeeZip. Удалите одну из копий или уберите ее меню в ее параметрах.
explorer-install-question = Добавить BeeZip в контекстное меню Проводника?
explorer-install = Установить
explorer-repair-question = Зарегистрировать меню BeeZip в Проводнике заново? Это исправляет меню, которое перестало работать.
explorer-repair = Исправить
explorer-remove-question = Убрать BeeZip из контекстного меню Проводника? Эти параметры сохранятся на случай повторной установки.
explorer-remove = Удалить
explorer-cancel = Отмена
explorer-layout = Расположение
explorer-layout-modern-hint = Собственное меню Windows 11 всегда показывает подменю.
explorer-layout-hint = Если выключено, каждая команда находится на верхнем уровне меню.
explorer-layout-check = Показывать команды в подменю «BeeZip»
explorer-items = Команды
explorer-items-hint = Команды для архивов показываются только для архивов.
explorer-preview = Область просмотра
explorer-preview-store-hint = Область просмотра Проводника (Alt+P) показывает содержимое выбранного архива. В пакете из Microsoft Store предварительный просмотр есть всегда, поэтому, если этот параметр выключен, область сообщает, что предварительный просмотр отключен.
explorer-preview-hint = Область просмотра Проводника (Alt+P) показывает содержимое выбранного архива, даже если этот тип открывает другое приложение.
explorer-preview-check = Показывать содержимое архивов в области просмотра
explorer-preview-skipped = { $count ->
    [one] { $types }: используется предварительный просмотр другого приложения.
    [few] { $types }: используется предварительный просмотр другого приложения.
    [many] { $types }: используется предварительный просмотр другого приложения.
   *[other] { $types }: используется предварительный просмотр другого приложения.
}
menu-item-open = Открыть с помощью BeeZip
menu-item-open-folder = Открыть как папку
menu-item-extract-here = Извлечь сюда
menu-item-extract-folder = Извлечь в «a\»
menu-item-extract-to = Извлечь в…
menu-item-test = Проверить архив
menu-item-close-folder = Закрыть (для открытой папки)
menu-item-add-zip = Добавить в «a.zip»
menu-item-add-bhive = Добавить в «a.bhive»
menu-item-add-7z = Добавить в «a.7z»
menu-item-add-tar-zst = Добавить в «a.tar.zst»
menu-item-compress-to = Сжать в…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Чтобы открыть этот архив с его паролем, нужно { $need } ГБ памяти — больше половины из { $total } ГБ на этом компьютере. Другие программы могут работать медленнее, пока открытие не завершится.
memory-question-ask = Использовать столько памяти?
memory-use = Использовать
memory-dont = Не открывать
update-store = Microsoft Store обновляет эту копию BeeZip.
update-not-built = Эта сборка BeeZip не проверяет наличие обновлений.
update-off = Проверка обновлений отключена в параметрах.
update-portable = Переносная копия BeeZip не устанавливает обновления: скачайте новую версию с помощью баннера.
update-none = Нет обновления для установки: сначала проверьте наличие обновлений.
# { $error } is the updater's own message, in English.
update-download-failed = Не удалось скачать обновление до версии { $version }: { $error }
update-install-failed = Не удалось установить обновление до версии { $version }: { $error }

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
palette-current = текущая

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Авто: UTF-8, иначе кодовая страница Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, США (437)
encoding-cp850 = DOS, Западная Европа (850)
encoding-cp852 = DOS, Центральная Европа (852)
encoding-cp866 = DOS, кириллица (866)
encoding-cp932 = Японская, Shift-JIS (932)
encoding-euc-jp = Японская, EUC-JP
encoding-cp936 = Китайская упрощенная, GBK (936)
encoding-gb18030 = Китайская упрощенная, GB18030
encoding-cp950 = Китайская традиционная, Big5 (950)
encoding-cp949 = Корейская (949)
encoding-cp874 = Тайская (874)
encoding-cp1250 = Windows, Центральная Европа (1250)
encoding-cp1251 = Windows, кириллица (1251)
encoding-cp1252 = Windows, Западная Европа (1252)
encoding-cp1253 = Windows, греческая (1253)
encoding-cp1254 = Windows, турецкая (1254)
encoding-cp1255 = Windows, иврит (1255)
encoding-cp1256 = Windows, арабская (1256)
encoding-cp1257 = Windows, балтийская (1257)
encoding-cp1258 = Windows, вьетнамская (1258)
encoding-koi8-r = Кириллица, KOI8-R
encoding-koi8-u = Кириллица, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Кириллица (ISO 8859-5)
encoding-iso-8859-7 = Греческая (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Не удается прочитать { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Выполняется { $count } задание. Отменить и выйти?
    [few] Выполняется { $count } задания. Отменить их и выйти?
    [many] Выполняется { $count } заданий. Отменить их и выйти?
   *[other] Выполняется { $count } задания. Отменить их и выйти?
}
close-guard-close-question = { $count ->
    [one] Выполняется { $count } задание. Отменить и закрыть?
    [few] Выполняется { $count } задания. Отменить их и закрыть?
    [many] Выполняется { $count } заданий. Отменить их и закрыть?
   *[other] Выполняется { $count } задания. Отменить их и закрыть?
}
close-guard-quit = Отменить и выйти
close-guard-close = Отменить и закрыть
close-guard-keep-working = Продолжить работу

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Чтение { $name }
job-adding = Добавление { $name }
job-deleting = Удаление { $name }
job-exporting = Экспорт { $name }
job-making = Создание { $name }

## Buttons many dialogs share.

dialog-done = Готово
dialog-cancel = Отмена
dialog-close = Закрыть
dialog-browse = Обзор…
dialog-dismiss = Скрыть

## A tab's name encoding.

encoding-as-settings = Как в параметрах
encoding-hint = Для имен, которые архив хранит в виде байтов: zip без флага UTF-8 и tar. Выберите другую, если имена выглядят неправильно.
encoding-title = Кодировка имен для { $name }
encoding-read-as = Читать имена как

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Откл.
recovery-amount-suggested = { $amount } (рекомендуется)
# { $run } is a size: "31.2 MiB".
recovery-mends = исправляют до { $places ->
    [one] { $places } поврежденного места
    [few] { $places } поврежденных мест
    [many] { $places } поврежденных мест
   *[other] { $places } поврежденного места
} или до { $run } подряд
recovery-mends-each-part = исправляют до { $places ->
    [one] { $places } поврежденного места
    [few] { $places } поврежденных мест
    [many] { $places } поврежденных мест
   *[other] { $places } поврежденного места
} или до { $run } подряд в каждой из { $parts ->
    [one] { $parts } части
    [few] { $parts } частей
    [many] { $parts } частей
   *[other] { $parts } части
} архива
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Последнее изменение не защищено: { $size } записано версией BeeZip без данных для восстановления.
recovery-no-damage = В части, которую охватывают данные для восстановления, повреждений нет.
recovery-damaged-own = Повреждены сами данные для восстановления, в { $count ->
    [one] { $count } месте
    [few] { $count } местах
    [many] { $count } местах
   *[other] { $count } места
}
recovery-damaged = Повреждения в { $count ->
    [one] { $count } месте
    [few] { $count } местах
    [many] { $count } местах
   *[other] { $count } места
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; данные для восстановления могут это исправить.
recovery-damage-too-much = { $where }: больше, чем могут исправить данные для восстановления (до { $places ->
    [one] { $places } места
    [few] { $places } мест
    [many] { $places } мест
   *[other] { $places } места
} или до { $run } подряд).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } блок
    [few] { $count } блока
    [many] { $count } блоков
   *[other] { $count } блока
} самих данных для восстановления
repair-places = { $count ->
    [one] { $count } поврежденное место
    [few] { $count } поврежденных места
    [many] { $count } поврежденных мест
   *[other] { $count } поврежденного места
} ({ $size })
repair-places-and-own = { $places } и { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Архив { $name } исправлен на месте, восстановлено: { $rebuilt }
repair-mended-into = Архив { $name } исправлен и записан в { $out }, восстановлено: { $rebuilt }
repair-couldnt-mend = Не удалось исправить { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } часть, повреждения в которой превышают возможности ее данных для восстановления, оставлена как есть
    [few] { $count } части, повреждения в которых превышают возможности их данных для восстановления, оставлены как есть
    [many] { $count } частей, повреждения в которых превышают возможности их данных для восстановления, оставлены как есть
   *[other] { $count } части, повреждения в которых превышают возможности их данных для восстановления, оставлены как есть
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Архив { $name } возвращен к версии { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = архив { $name } возвращен к версии { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = Архив { $name } не нуждался в исправлении: данные для восстановления не находят повреждений
repair-not-needed = Архив { $name } не нуждался в исправлении

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Пароль
slot-recovery-key = Ключ восстановления
slot-public-key = Открытый ключ
slot-post-quantum-key = Постквантовый открытый ключ
slot-rsa-certificate = Сертификат RSA
slot-ec-p256 = Сертификат EC или «Этот компьютер» (P-256)
slot-ec-p384 = Сертификат EC (P-384)
slot-security-key = Ключ безопасности или Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Этот компьютер
way-security-key = Ключ безопасности
way-ec-p256 = Сертификат EC (P-256)

recipient-empty = Вставьте открытый ключ или введите имя контакта.
recipient-private-key = Это закрытый ключ: любой, у кого он есть, может открыть то, что он открывает. Вставьте вместо него открытый ключ (age1…).
recipient-signing-key = Это ключ подписи (bzsig1…): он проверяет подписи, и для него нельзя зашифровать архив.
recipient-unknown = Это не открытый ключ (age1… или age1pq1…) и не имя контакта.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (ваш ключ)

protection-only-here-this-pc = «Этот компьютер» открывает архив только на этом компьютере. Добавьте также пароль, ключ восстановления, ключ безопасности или чей-либо ключ, чтобы архив можно было открыть и в другом месте.
protection-only-here-hello = Windows Hello открывает архив только на этом компьютере. Добавьте также пароль, ключ восстановления, ключ безопасности или чей-либо ключ, чтобы архив можно было открыть и в другом месте.
protection-only-here-both = «Этот компьютер» и Windows Hello открывают архив только на этом компьютере. Добавьте также пароль, ключ восстановления, ключ безопасности или чей-либо ключ, чтобы архив можно было открыть и в другом месте.
protection-others-could-forge = Любой, кто может открыть этот архив, сможет также создать архив, который открывается вашим паролем.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Устойчиво к квантовым компьютерам: все способы открытия постквантовые.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [1] Не устойчиво к квантовым компьютерам: { $names } использует классический ключ.
    [one] Не устойчиво к квантовым компьютерам: { $names } используют классические ключи.
    [few] Не устойчиво к квантовым компьютерам: { $names } используют классические ключи.
    [many] Не устойчиво к квантовым компьютерам: { $names } используют классические ключи.
   *[other] Не устойчиво к квантовым компьютерам: { $names } используют классические ключи.
}

recovery-key-length = Ключ восстановления состоит из 48 цифр, а здесь их { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = В группе { $group } ({ $digits }) опечатка.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Около { $bits ->
    [one] { $bits } бита
    [few] { $bits } бит
    [many] { $bits } бит
   *[other] { $bits } бита
}: очень слабый, подбирается мгновенно.
strength-weak = Около { $bits ->
    [one] { $bits } бита
    [few] { $bits } бит
    [many] { $bits } бит
   *[other] { $bits } бита
}: слабый. Надежнее четыре случайных слова или больше.
strength-good = Около { $bits ->
    [one] { $bits } бита
    [few] { $bits } бит
    [many] { $bits } бит
   *[other] { $bits } бита
}: хороший.
strength-strong = Около { $bits ->
    [one] { $bits } бита
    [few] { $bits } бит
    [many] { $bits } бит
   *[other] { $bits } бита
}: надежный.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Проверка компонента Windows Projected File System
folders-turning-on-projfs = Включение компонента Windows Projected File System
folders-extracting-into = Извлечение { $name } в папку
folders-opening-as = Открытие { $name } как папки
folders-opening = Открытие { $name }
folders-closing = Закрытие { $name }
folders-pick-title = Открыть как папку
folders-left-out-links = { $count ->
    [one] { $count } ссылка
    [few] { $count } ссылки
    [many] { $count } ссылок
   *[other] { $count } ссылки
}
folders-left-out-names = { $count ->
    [one] { $count } имя, недопустимое в Windows
    [few] { $count } имени, недопустимых в Windows
    [many] { $count } имен, недопустимых в Windows
   *[other] { $count } имени, недопустимого в Windows
}
folders-left-out-unsafe = { $count ->
    [one] { $count } небезопасный путь
    [few] { $count } небезопасных пути
    [many] { $count } небезопасных путей
   *[other] { $count } небезопасного пути
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] Не показано: { $list }
    [few] Не показано: { $list }
    [many] Не показано: { $list }
   *[other] Не показано: { $list }
}
folders-open-already = Архив уже был открыт в { $path }
folders-opened-copy = Копия, извлеченная в { $path }; «Закрыть» удаляет ее
folders-opened-in = В { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = Архив { $name } открыт как копия
folders-open-as-folder = Архив { $name } открыт как папка
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [1] { $whose ->
        [added] добавленный вами файл
        [changed] измененный вами файл
       *[both] добавленный или измененный вами файл
    }
    [one] { $whose ->
        [added] { $count } добавленный вами файл
        [changed] { $count } измененный вами файл
       *[both] { $count } добавленный или измененный вами файл
    }
    [few] { $whose ->
        [added] { $count } добавленных вами файла
        [changed] { $count } измененных вами файла
       *[both] { $count } добавленных или измененных вами файла
    }
    [many] { $whose ->
        [added] { $count } добавленных вами файлов
        [changed] { $count } измененных вами файлов
       *[both] { $count } добавленных или измененных вами файлов
    }
   *[other] { $whose ->
        [added] { $count } добавленного вами файла
        [changed] { $count } измененного вами файла
       *[both] { $count } добавленного или измененного вами файла
    }
}
# { $subject } is the phrase above.
folders-added-put = Помещено в { $archive }: { $subject }
folders-added-moved = Перемещено в { $folder }: { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = Перемещено в { $folder }: { $subject }; поместить в { $archive } не удалось: { $why }
folders-added-deleted = Удалено: { $subject }
folders-closed = Закрыто: { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Закрыто: { $name }. { $line }
folders-closed-unchanged = Закрыто: { $name }, но архив не изменился
folders-added-question = { $count ->
    [one] { $whose ->
        [added] В этой папке { $count } добавленный вами файл. При закрытии папка удаляется.
        [changed] В этой папке { $count } измененный вами файл. При закрытии папка удаляется.
       *[both] В этой папке { $count } добавленный или измененный вами файл. При закрытии папка удаляется.
    }
    [few] { $whose ->
        [added] В этой папке { $count } добавленных вами файла. При закрытии папка удаляется.
        [changed] В этой папке { $count } измененных вами файла. При закрытии папка удаляется.
       *[both] В этой папке { $count } добавленных или измененных вами файла. При закрытии папка удаляется.
    }
    [many] { $whose ->
        [added] В этой папке { $count } добавленных вами файлов. При закрытии папка удаляется.
        [changed] В этой папке { $count } измененных вами файлов. При закрытии папка удаляется.
       *[both] В этой папке { $count } добавленных или измененных вами файлов. При закрытии папка удаляется.
    }
   *[other] { $whose ->
        [added] В этой папке { $count } добавленного вами файла. При закрытии папка удаляется.
        [changed] В этой папке { $count } измененного вами файла. При закрытии папка удаляется.
       *[both] В этой папке { $count } добавленного или измененного вами файла. При закрытии папка удаляется.
    }
}
folders-item-changed = { $name } (изменен)
folders-item-gone = { $name } (удален)
folders-close-title = Закрыть папку
folders-none-open = Нет архивов, открытых как папки.
# { $where } is a folder, or a list of them.
folders-cleaned-named = Архив { $name } оставался открытым как папка, когда BeeZip или Windows в последний раз завершили работу, и теперь закрыт. Добавленные или измененные вами файлы находятся здесь: { $where }.
folders-cleaned-several = Папок, остававшихся открытыми, когда BeeZip или Windows в последний раз завершили работу: { $count }. Теперь они закрыты. Добавленные или измененные вами файлы находятся здесь: { $where }.
folders-cleaned-one = Одна папка оставалась открытой, когда BeeZip или Windows в последний раз завершили работу, и теперь закрыта. Добавленные или измененные вами файлы находятся здесь: { $where }.
folders-kept-title = Добавленные или измененные вами файлы сохранены

job-extracting = Извлечение { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Извлечение { $what } из { $name }
job-extracting-items-from = { $count ->
    [one] Извлечение { $count } элемента из { $name }
    [few] Извлечение { $count } элементов из { $name }
    [many] Извлечение { $count } элементов из { $name }
   *[other] Извлечение { $count } элемента из { $name }
}
job-measuring = Подсчет размера { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Перетаскивание из архива
drag-changed-since-signed = Архив изменился после подписания, поэтому его файлы не перетаскиваются: если они все же нужны, извлеките их отсюда.
drag-too-big = Это { $size } — больше { $cap }, которые допускает перетаскивание: Проводник перестал бы отвечать, пока все не будет извлечено. Извлеките это отсюда.

## Unlocking an encrypted archive.

unlock-kept = BeeZip оставляет этот архив разблокированным, пока вы не закроете его вкладку, и никогда не сохраняет то, что вы вводите.

job-opening = Открытие { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Обновление { $what } в { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Ключ подписи BeeZip (ML-DSA-65 и Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = алгоритм, неизвестный BeeZip
# Whom a signature is from, inside the lines below.
signer-you = { $name } (вы)
signer-expired = { $name } (срок действия сертификата истек)
signer-revoked = { $name } (сертификат отозван)
signer-unknown = неизвестный автор подписи
signer-own-key = { $name } (ваш ключ подписи)
signer-certificate = { $subject } (сертификат)
signatures-changed = Изменено после подписания
signatures-unchecked = { $count ->
    [1] Подписано, но подпись не удалось проверить
    [one] Подписано, но подписи не удалось проверить
    [few] Подписано, но подписи не удалось проверить
    [many] Подписано, но подписи не удалось проверить
   *[other] Подписано, но подписи не удалось проверить
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Подписано: { $signers }
signatures-signed-by-unchecked = Подписано: { $signers }; еще { $count ->
    [one] { $count } подпись
    [few] { $count } подписи
    [many] { $count } подписей
   *[other] { $count } подписи
} не удалось проверить
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] Его подпись тоже удаляется. Затем BeeZip предложит снова подписать его вашим ключом: { $keys }.
    [one] Его { $count } подпись тоже удаляется. Затем BeeZip предложит снова подписать его вашим ключом: { $keys }.
    [few] Его { $count } подписи тоже удаляются. Затем BeeZip предложит снова подписать его вашим ключом: { $keys }.
    [many] Его { $count } подписей тоже удаляются. Затем BeeZip предложит снова подписать его вашим ключом: { $keys }.
   *[other] Его { $count } подписи тоже удаляются. Затем BeeZip предложит снова подписать его вашим ключом: { $keys }.
}
signatures-dropped = { $count ->
    [1] Его подпись тоже удаляется: снова подписать его может только автор подписи.
    [one] Его { $count } подпись тоже удаляется: снова подписать его могут только авторы подписей.
    [few] Его { $count } подписи тоже удаляются: снова подписать его могут только авторы подписей.
    [many] Его { $count } подписей тоже удаляются: снова подписать его могут только авторы подписей.
   *[other] Его { $count } подписи тоже удаляются: снова подписать его могут только авторы подписей.
}

keys-reading = Чтение ваших ключей
certificates-reading = Чтение ваших сертификатов
certificate-expired-warning = срок действия его сертификата истек, но это не мешает ему открыть архив
certificate-untrusted-warning = система не доверяет его сертификату, но это не мешает ему открыть архив

## Changing an archive.

edit-earlier-version = Предыдущая версия доступна только для чтения.
edit-reading = Чтение архива…
delete-question-one = Удалить { $name } из { $archive }?
delete-question = { $count ->
    [one] Удалить { $count } элемент из { $archive }?
    [few] Удалить { $count } элемента из { $archive }?
    [many] Удалить { $count } элементов из { $archive }?
   *[other] Удалить { $count } элемента из { $archive }?
}
rename-empty = Имя не может быть пустым.
rename-separator = Имя не может содержать / или \.
rename-dots = Имя не может быть «{ $name }».

## The Open dialog's file types.

filter-archives = Архивы
filter-all-files = Все файлы

## The main window.

app-not-archive = { $name } — не архив
app-not-archive-pack = BeeZip может упаковать его в новый архив: перетащите его в окно.
app-open-title = Открыть архив
app-opening = Открытие
app-update-title = Обновить из папки
app-recovery-data-title = Добавить данные для восстановления
app-recovery-data-not-now = Сейчас нельзя добавить данные для восстановления в { $name }.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Данные для восстановления есть только у .bhive, а { $name } — это { $format }.
app-still-reading = { $name } еще читается.
app-protection-title = Кто может открыть архив
app-protection-earlier = { $name } — предыдущая версия: изменить, кто может открыть архив, можно на собственной вкладке архива.
app-protection-not-encrypted = { $name } — не зашифрованный .bhive: у него нет способов открытия, которые можно изменить.
app-sign-title = Подписать
app-sign-not-now = Сейчас нельзя подписать { $name }.
app-sign-only-bhive = Подписать можно только .bhive, а { $name } — это { $format }.
app-drop-cant-edit = { $name } нельзя изменить: отпустите, чтобы упаковать файлы в новый архив
app-drop-add = Отпустите, чтобы добавить в { $name }
app-drop-open = Перетащите архив, чтобы открыть его, или файлы, чтобы упаковать их

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Открыть архив…
palette-open-as-folder = Открыть архив как папку…
palette-new = Новый архив…
palette-extract = Извлечь { $name }…
palette-test = Проверить { $name }
palette-open-folder = Открыть { $name } как папку
palette-add-files = Добавить файлы в { $name }…
palette-add-folder = Добавить папку в { $name }…
palette-update = Обновить { $name } из папки…
palette-rename = Переименовать в архиве { $name }
palette-delete = Удалить выбранное из { $name }
palette-convert = Преобразовать { $name }…
palette-info = Сведения об архиве { $name }
palette-encoding = Кодировка имен для { $name }…
palette-protection = Кто может открыть { $name }…
palette-sign = Подписать { $name }…
palette-recovery-data = Добавить данные для восстановления в { $name }…
palette-repair = Исправить { $name }…
palette-close = Закрыть { $name }
palette-bench = Тест производительности кодеков…
palette-settings = Параметры…
palette-about = О программе BeeZip

job-testing = Проверка { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Добавить файлы в { $name }
browser-pick-folder-title = Добавить папку в { $name }
browser-test-damaged = Архив { $name } поврежден
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Все элементы по-прежнему читаются.
browser-test-ok = Архив { $name } в порядке
browser-test-checked = { $count ->
    [one] Проверено: { $count } элемент, { $size }.
    [few] Проверено: { $count } элемента, { $size }.
    [many] Проверено: { $count } элементов, { $size }.
   *[other] Проверено: { $count } элемента, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Путь
browser-up = На один уровень вверх
browser-up-title = На один уровень вверх (Backspace)
browser-listing-cancelled = Получение списка отменено.
browser-couldnt-open = Не удалось открыть { $name }
browser-list-again = Получить список снова
browser-open-left = Открыть то, что осталось
browser-open-left-hint = Конец этого архива отсутствует. BeeZip всё равно может показать и извлечь файлы из того, что есть.
browser-opening = Открытие { $name }…
browser-extract-title = Извлечь (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Извлечь { $count } элемент
    [few] Извлечь { $count } элемента
    [many] Извлечь { $count } элементов
   *[other] Извлечь { $count } элемента
}
browser-extract-all = Извлечь все
browser-test-title = Проверить целостность архива
browser-test = Проверить
browser-open-folder = Открыть как папку
browser-open-folder-title = Открыть как папку: Проводник показывает файлы архива, и их может открыть любая программа
browser-info = Сведения об архиве
browser-add-files = Добавить файлы…
browser-add-folder = Добавить папку…
browser-update = Обновить из папки…
browser-rename = Переименовать
browser-rename-title = Переименовать (F2)
browser-delete = Удалить
browser-delete-title = Удалить (Del)
browser-convert = Преобразовать…
browser-convert-title = Преобразовать в другой формат…
browser-sign = Подписать…
browser-sign-title = Подписать или удалить подписи…
browser-resize-tree = Изменить ширину дерева папок
browser-resize-preview = Изменить размер области предварительного просмотра
browser-items = { $count ->
    [one] { $count } элемент
    [few] { $count } элемента
    [many] { $count } элементов
   *[other] { $count } элемента
}
browser-selected = Выбрано: { $count }
browser-version-of = Версия { $version } из { $versions }, только для чтения
browser-version = Версия { $version }, только для чтения
browser-cut-short = Последнее изменение было прервано
browser-missing-volumes = Не все тома на месте
browser-short-volumes = Не все тома целы
browser-incomplete = Неполный: показано то, что осталось
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Нельзя изменить: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, сжато до { $packed }{ $encrypted ->
    [yes] , зашифрованный
   *[no] { "" }
}{ $solid ->
    [yes] , непрерывный
   *[no] { "" }
}

job-listing = Получение списка { $name }
job-compacting = Уплотнение { $name }
job-repairing = Исправление { $name }
job-reading-versions = Чтение версий { $name }

## An archive's info.

info-reading = Чтение…
info-format = Формат
info-version = Версия
# After the version: "3 of 5, read-only".
info-read-only = , только для чтения
info-levels = Уровни
info-entries = Элементы
info-entries-value = { $entries }: { $files ->
    [one] { $files } файл
    [few] { $files } файла
    [many] { $files } файлов
   *[other] { $files } файла
}, { $dirs ->
    [one] { $dirs } папка
    [few] { $dirs } папки
    [many] { $dirs } папок
   *[other] { $dirs } папки
}, { $links ->
    [one] { $links } ссылка
    [few] { $links } ссылки
    [many] { $links } ссылок
   *[other] { $links } ссылки
}
info-size = Размер
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, сжато до { $packed } ({ $ratio })
info-methods = Методы
info-encryption = Шифрование
# { $names } is yes when the names are encrypted too.
info-encryption-none = Нет
info-encryption-some = Некоторые элементы{ $names ->
    [yes] , включая имена
   *[no] { "" }
}
info-encryption-all = Все элементы{ $names ->
    [yes] , включая имена
   *[no] { "" }
}
info-solid = Непрерывный
info-solid-blocks = { $solid ->
    [yes] Да
   *[no] Нет
} ({ $count ->
    [one] { $count } блок
    [few] { $count } блока
    [many] { $count } блоков
   *[other] { $count } блока
})
info-yes = Да
info-no = Нет
info-sfx = Самораспаковывающийся
info-volumes = Тома
info-missing-volumes = Отсутствующие тома
info-missing-volumes-hint = Файлы, у которых хотя бы часть байтов в них, извлечь нельзя. Остальные можно.
info-short-volumes = Обрезанные тома
info-short-volumes-hint = Файлы, у которых хотя бы часть байтов после конца этих томов, извлечь нельзя. Остальные можно.
info-locked = Заблокирован
info-locked-value = Да, от изменений
info-recovery-record = Информация для восстановления
info-comment = Комментарий
info-note = Примечание

## A .bhive's versions, in its info.

versions-of = { $version } из { $versions }
versions-repair-question = Исправить { $name }?
versions-repair-body = Изменение архива было прервано. BeeZip вернет его к версии { $version }, последней полной, — таким, каким он был до этого изменения. То, что успело записать изменение, будет потеряно.
versions-repair-body-size = Изменение архива было прервано. BeeZip вернет его к версии { $version }, последней полной, — таким, каким он был до этого изменения. То, что успело записать изменение ({ $size }), будет потеряно.
versions-repair = Исправить
versions-repair-button = Исправить…
versions-cut-short = Изменение архива { $name } было прервано.
versions-cut-short-shown = BeeZip показывает версию { $version }, последнюю полную. Данные, оставленные изменением после нее ({ $size }), можно отрезать.
versions-cut-short-shown-earlier = BeeZip показывает версию { $version }, последнюю полную. Данные, оставленные изменением после нее ({ $size }), можно отрезать. Чтобы исправить архив, откройте его собственную вкладку.
versions-title = Версии
versions-description = Каждое изменение дописывается в файл и сохраняет предыдущую версию, которую можно открыть только для чтения, пока архив не будет уплотнен.
versions-written = Записана
versions-signed = Подписана
versions-open = Открыть
versions-current = (текущая)
versions-not-recorded = Не записано
versions-shown-here = Показана здесь
versions-open-current = Открыть текущую версию
versions-open-version = Открыть версию { $version }
versions-open-version-title = Открыть версию { $version } только для чтения на вкладке
versions-earlier-use = Предыдущие версии занимают
versions-compact = Уплотнить…
compact-title = Уплотнить { $name }?
compact-description = BeeZip перезапишет архив без того, что используют только его предыдущие версии. Версии, которые не будут сохранены, после этого открыть нельзя.
compact-description-size = BeeZip перезапишет архив без того, что используют только его предыдущие версии ({ $size }, если не сохранять ни одной). Версии, которые не будут сохранены, после этого открыть нельзя.
compact = Уплотнить
compact-keep = Сколько предыдущих версий оставить
compact-keep-none = Останется только текущая версия.
compact-keep-some = { $count ->
    [1] Останутся текущая версия и одна предыдущая.
    [one] Останутся текущая версия и { $count } предыдущая.
    [few] Останутся текущая версия и { $count } предыдущие.
    [many] Останутся текущая версия и { $count } предыдущих.
   *[other] Останутся текущая версия и { $count } предыдущих.
}
compact-recovery-own = Сохранить имеющиеся: { $amount }
compact-recovery-none = Нет, как сейчас
compact-recovery-off = Откл.: не добавлять
compact-recovery-off-hint = В уплотненном архиве их не будет.
compact-recovery-own-hint = Один блок для всего уплотненного архива, в том же объеме.

## The tab strip.

tabs-label = Открытые архивы
tabs-open = Открыть
tabs-open-title = Открыть архив (Ctrl+O)
tabs-new = Новый архив
tabs-new-title = Новый архив (Ctrl+N)
tabs-commands = Команды
tabs-commands-title = Все команды (Ctrl+K)

## The entry list's columns.

column-name = Имя
column-size = Размер
column-packed = Сжатый
column-modified = Изменен
column-method = Метод
column-crc = CRC
column-encrypted = Зашифрован
column-name-sort = Сортировать по имени
column-size-sort = Сортировать по размеру
column-packed-sort = Сортировать по сжатому размеру
column-modified-sort = Сортировать по дате изменения
column-method-sort = Сортировать по методу
column-crc-sort = Сортировать по CRC
column-encrypted-sort = Сортировать по шифрованию
# { $share } is a percentage: "36%".
entries-packed-share = { $share } от размера
entries-loading = Загрузка

## The folder tree.

tree-label = Папки
tree-open = Развернуть { $name }
tree-close = Свернуть { $name }
tree-failed = Не удалось прочитать содержимое этой папки.

job-planning = Планирование извлечения { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Как в параметрах: { $value }

## The extract dialog.

extract-title = Извлечь { $name }
extract = Извлечь
extract-to-title = Извлечь в
extract-show-plan = Показать план
extract-changed-since-signed = Архив { $name } изменился после подписания: извлеченное может не совпадать с тем, что создал автор подписи.
extract-anyway = Все равно извлечь
extract-destination = Папка назначения
extract-smart = В папку с именем архива, если в нем больше одного элемента
extract-all-entries = Все элементы
extract-selected-none = Выбранные элементы (ничего не выбрано)
extract-selected = Выбранные элементы ({ $count })
extract-existing = Существующие файлы
extract-overwrite-ask = Спрашивать каждый раз
extract-overwrite-always = Заменять
extract-overwrite-newer = Заменять, если копия в архиве новее
extract-overwrite-rename = Сохранять оба (переименовывать новый)
extract-overwrite-never = Пропускать
extract-password-hint = Только для зашифрованных элементов.
extract-strip = Отбросить начальные папки
extract-strip-hint = Сколько начальных папок убрать из каждого пути.
extract-links = Создавать символические ссылки, которые остаются внутри папки назначения
extract-plan-empty = Ничего не будет извлечено.
extract-plan = { $count ->
    [one] Будет записан { $count } элемент:
    [few] Будут записаны { $count } элемента:
    [many] Будет записано { $count } элементов:
   *[other] Будет записано { $count } элемента:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (пропущен: { $why })

job-converting = Преобразование { $name } в { $output }
job-creating = Создание { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Нет
level-name-fast = Быстрый
level-name-balanced = Сбалансированный
level-name-high = Высокий
level-name-max = Максимальный
level-note-none = Без сжатия
level-note-fast = zstd 3: самый быстрый
level-note-balanced = zstd 6: быстрый и компактный
level-note-high = LZMA2: меньше, но намного медленнее
level-note-max = LZMA2: самый маленький размер, самый медленный
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } — быстрее всего, { $max } — меньше всего
# { $value } is a level, or a level's name.
create-default = По умолчанию: { $value }.
create-default-configured = По умолчанию: { $value }, из параметров.
create-recovery-hint = Позволяют команде «Исправить» побайтно восстановить поврежденные части архива.
create-recovery-hint-off = Позволяют команде «Исправить» побайтно восстановить поврежденные части архива. По умолчанию выключено.
create-recovery-hint-configured = Позволяют команде «Исправить» побайтно восстановить поврежденные части архива. По умолчанию: { $amount }, из параметров.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (версия { $version })
convert-keep-ways = Сохранить способы открытия
convert-keep-ways-count = { $count ->
    [one] Сохранить способы открытия: { $count } способ
    [few] Сохранить способы открытия: { $count } способа
    [many] Сохранить способы открытия: { $count } способов
   *[other] Сохранить способы открытия: { $count } способа
}
create-no-inputs = Добавьте файлы или папки для упаковки.
create-no-output = Выберите, куда сохранить архив.
convert-drops-encryption-password = Архив { $name } зашифрован: задайте пароль для нового архива или запишите его элементы без пароля.
convert-drops-encryption-way = Архив { $name } зашифрован: задайте способ открытия для нового архива или запишите его элементы без шифрования.
convert-drops-encryption-format = Архив { $name } зашифрован, а формат { $format } не поддерживает шифрование: запишите его элементы без пароля или выберите другой формат.
create-weaker-zip = Шифрование zip оставляет имена, размеры и даты читаемыми, а его пароли быстро подбираются. В .bhive скрыто все, и каждая попытка подбора занимает много времени.
create-weaker-7z = Шифрование 7z не замечает измененных байтов, а его пароли подбираются быстрее. В .bhive скрыто все, и каждая попытка подбора занимает много времени.
create-use-bhive = Использовать .bhive
inputs-add-files-title = Добавить файлы
inputs-add-folders-title = Добавить папки
inputs-label = Файлы и папки
inputs-list = Список файлов и папок
inputs-empty = Добавьте файлы или папки или перетащите их сюда.
inputs-remove = Убрать { $name }
convert-title = Преобразовать { $name }
convert = Преобразовать
create = Создать
create-instead = Вместо этого файлы будут помещены в новый архив.
convert-source = Источник
create-save-as = Сохранить как
create-level = Уровень
create-solid = Сжимать файлы вместе: размер меньше, но чтение одного файла медленнее
create-threads-hint = Пустое поле — значение из конфигурации; 0 — по одному на ядро.
create-password-hint = Оставьте пустым, чтобы не шифровать.
create-zipcrypto = ZipCrypto (слабое, для старых программ)
create-encrypt-names = Шифровать также имена файлов
convert-who-can-open = Кто может открыть архив
convert-keeps-ways-hint = Новый архив открывается так же, как { $name }. Изменить это потом можно в окне «Кто может открыть архив».
convert-new-ways = Новые способы открытия, выбранные ниже
convert-decrypt = Записать зашифрованные элементы архива { $name } без пароля
convert-or-password = Или задайте пароль для нового архива выше.
convert-or-way = Или задайте способ открытия для нового архива выше.
convert-cant-encrypt = Формат { $format } не поддерживает шифрование.
create-volumes = Разбить на тома
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Размер, например 100m, 4g или 700MB. Пустое поле — один файл.
create-volumes-none = Нет
create-exclude = Исключить
create-exclude-hint = По одному шаблону в строке, например *.tmp или node_modules.

job-adding-to = Добавление в { $name }
job-checking = Поиск изменений для { $name }
job-updating = Обновление { $name }

## Adding files to an archive.

edit-overwrite-ask = Спрашивать каждый раз
edit-overwrite-always = Заменять элемент архива
edit-overwrite-newer = Заменять, если файл новее
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Сохранять оба, добавляя новый как «имя (1)»
edit-overwrite-never = Пропускать файл
add-no-inputs = Добавьте файлы или папки, которые нужно поместить в архив.
add-password-names = Введите пароль архива: его имена зашифрованы.
add-password-new = Введите пароль для новых файлов или не шифруйте их.
add-names-encrypted-hint = Имена в архиве зашифрованы, поэтому новые файлы получают его пароль.
add-unencrypted-hint = Новые файлы добавляются незашифрованными, рядом с зашифрованными.
add-encrypt = Шифровать новые файлы
add-title = Добавить в { $name }
add = Добавить
add-into = В папку
add-into-hint = Папка внутри архива; пустое поле — верхний уровень. Если папки нет, она будет создана.
add-into-top = Верхний уровень архива
add-already-there = Уже есть
add-already-there-hint = Когда в архиве есть элемент с тем же путем, что у файла.
add-method-hint = Для новых файлов.
add-level-whole = Весь архив будет заново сжат с этим уровнем.
add-level-own = Собственный уровень архива: { $level }.
add-protection = Защита
add-protection-hint = Новые файлы шифруются так же, как остальные, и открываются теми же способами. Изменить способы открытия можно в окне «Кто может открыть архив».
add-drops-signatures = { $count ->
    [1] Добавление меняет содержимое архива, поэтому его подпись удаляется. Подпишите его снова здесь.
    [one] Добавление меняет содержимое архива, поэтому его { $count } подпись удаляется. Подпишите его снова здесь.
    [few] Добавление меняет содержимое архива, поэтому его { $count } подписи удаляются. Подпишите его снова здесь.
    [many] Добавление меняет содержимое архива, поэтому его { $count } подписей удаляются. Подпишите его снова здесь.
   *[other] Добавление меняет содержимое архива, поэтому его { $count } подписи удаляются. Подпишите его снова здесь.
}
add-sign-hint = Подписать архив после добавления файлов.

## Updating an archive from a folder.

update-title = Обновить { $name } из папки
update-no-folder = Выберите папку, из которой нужно обновить архив.
update-nothing = Нечего обновлять: архив совпадает с папкой.
update-new = Добавлено
update-changed = Изменено
update-unchanged = Без изменений
update-gone = Удалено
update-description = Новые файлы добавляются, а измененные заменяются. Остальная часть архива не затрагивается.
update = Обновить
update-folder = Папка
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Файлы папки находятся в архиве в { $path }/ — так их сохраняет команда «Добавить папку».
update-folder-placeholder = Папка на диске
update-into-hint = Папка внутри архива, в которую она была добавлена; пустое поле — верхний уровень.
update-changes = Изменения
update-remove = Убрать файлы, которых больше нет
update-content = Сравнивать содержимое (медленнее)
update-content-hint = Файл, байты которого отличаются, считается измененным.
update-time-hint = Файл, у которого отличается размер или время изменения, считается измененным.
update-protection-hint = Новые файлы шифруются так же, как остальные, и открываются теми же способами.
update-drops-signatures = { $count ->
    [1] Обновление меняет содержимое архива, поэтому его подпись удаляется. Подпишите его снова здесь.
    [one] Обновление меняет содержимое архива, поэтому его { $count } подпись удаляется. Подпишите его снова здесь.
    [few] Обновление меняет содержимое архива, поэтому его { $count } подписи удаляются. Подпишите его снова здесь.
    [many] Обновление меняет содержимое архива, поэтому его { $count } подписей удаляются. Подпишите его снова здесь.
   *[other] Обновление меняет содержимое архива, поэтому его { $count } подписи удаляются. Подпишите его снова здесь.
}
update-sign-hint = Подписать архив после обновления.
update-plan = Что изменится
update-checking = Проверка { $name }…
update-more = { $count ->
    [one] Еще { $count } изменение
    [few] Еще { $count } изменения
    [many] Еще { $count } изменений
   *[other] Еще { $count } изменения
}

job-deleting-from = Удаление из { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Переименование { $what } в архиве { $name }

sign-again-deleting = При удалении подписи архива были сняты. Подписать его снова?
sign-again-renaming = При переименовании подписи архива были сняты. Подписать его снова?
delete-cant-undo = Это действие нельзя отменить.
rename-question = Переименовать { $from } в { $to }?
rename-new-name = Новое имя для { $name }

## A file opened from an archive and changed in its app.

changed-title = Файл { $name } изменен
changed-question = Обновить его в { $name }?

## A program opened from an archive.

run-title = Запустить { $name } из { $archive }?
run-description = Программы из архивов могут навредить компьютеру. Windows сначала проверит программу, как проверяет скачанные файлы.
run = Запустить

folders-list = Открытые папки
folders-heading = Открыты как папки
folders-copy-of = Копия архива { $archive }
folders-open-name = Открыть { $name }
folders-open-in-explorer = Открыть { $path } в Проводнике
folders-open = Открыть
folders-close-name = Закрыть { $name }
folders-close-hint = Закрыть: папка будет удалена
folders-closing-busy = Закрытие…
folders-offer-title = Открыть { $name } как папку
folders-offer-description = Windows может показывать архивы как папки с помощью компонента Windows Projected File System — это дополнительный компонент Windows. Включить его? (Windows запросит разрешение.)
folders-extract-instead = Извлечь вместо этого
folders-turn-on = Включить
folders-offer-note = «Извлечь вместо этого» помещает в папку копию архива: она занимает место на диске, и «Закрыть» удаляет ее.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Сначала нужно перезапустить Windows
folders-no-projfs-restart = Компонент Windows Projected File System включен и начнет показывать архивы как папки после перезапуска Windows. Вместо этого BeeZip может извлечь копию { $name } в папку.
folders-no-projfs-declined-title = Компонент Windows Projected File System не был включен
folders-no-projfs-declined = Разрешение на его включение не было получено. Вместо этого BeeZip может извлечь копию { $name } в папку.
folders-no-projfs-unsupported-title = Эта версия Windows не может показывать архивы как папки
folders-no-projfs-unsupported = Компонент Windows Projected File System здесь недоступен. Вместо этого BeeZip может извлечь копию { $name } в папку.
folders-no-projfs-failed-title = Не удалось использовать Windows Projected File System
folders-no-projfs-failed = Вместо этого BeeZip может извлечь копию { $name } в папку.
folders-copy-note = Копия занимает место на диске, и «Закрыть» удаляет ее.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = архив
folders-move-title = Переместить файлы из { $name } в
folders-close-question = Закрыть { $name }?
folders-keep = Сохранить
folders-put = Поместить в архив
folders-move = Переместить…
folders-your-files = Ваши файлы
folders-more = и еще { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [1] «Сохранить» помещает его в «{ $folder }» рядом с папкой. «Переместить…» помещает его в выбранную вами папку.
    [one] «Сохранить» помещает их в «{ $folder }» рядом с папкой. «Переместить…» помещает их в выбранную вами папку.
    [few] «Сохранить» помещает их в «{ $folder }» рядом с папкой. «Переместить…» помещает их в выбранную вами папку.
    [many] «Сохранить» помещает их в «{ $folder }» рядом с папкой. «Переместить…» помещает их в выбранную вами папку.
   *[other] «Сохранить» помещает их в «{ $folder }» рядом с папкой. «Переместить…» помещает их в выбранную вами папку.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [1] «Поместить в архив» помещает его в { $archive } и удаляет из архива то, чего больше нет в папке.
        [one] «Поместить в архив» помещает их в { $archive } и удаляет из архива то, чего больше нет в папке.
        [few] «Поместить в архив» помещает их в { $archive } и удаляет из архива то, чего больше нет в папке.
        [many] «Поместить в архив» помещает их в { $archive } и удаляет из архива то, чего больше нет в папке.
       *[other] «Поместить в архив» помещает их в { $archive } и удаляет из архива то, чего больше нет в папке.
    }
   *[no] { $count ->
        [1] «Поместить в архив» помещает его в { $archive }.
        [one] «Поместить в архив» помещает их в { $archive }.
        [few] «Поместить в архив» помещает их в { $archive }.
        [many] «Поместить в архив» помещает их в { $archive }.
       *[other] «Поместить в архив» помещает их в { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Оставьте пустым, чтобы не задавать пароль.
password-hide = Скрыть пароль
password-show = Показать пароль
password-suggest = Предложить пароль
password-suggest-hint = Шесть случайных слов: около 77 бит
password-cost = Сложность подбора
password-cost-standard = Стандартная: открытие около 0,3 с, нужно 1 ГБ памяти
password-cost-strong = Высокая: открытие около 1 с, нужно 2 ГБ памяти
filter-certificates = Сертификаты
filter-certificates-with-keys = Сертификаты с ключами
recipients-pick-title = Зашифровать для сертификатов
recipients-label = Люди и ключи
recipients-hint = Зашифруйте архив для чужого открытого ключа или сертификата: получатель откроет его своим закрытым ключом.
recipients-chips = Зашифровано для
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… или age1pq1…, или имя контакта
recipients-input = Открытый ключ или контакт
recipients-add-contact = Добавить контакт
recipients-add-contact-option = Добавить контакт…
recipients-add-certificate = Добавить сертификат
recipients-add-certificate-option = Добавить сертификат…
certificate-file = Файл сертификата…
protection-recovery-key = Создать ключ восстановления: 48 цифр, которые откроют архив, когда ничто другое не поможет; показывается один раз
protection-this-pc = Разрешить этому компьютеру открывать архив с помощью ключа в его TPM, который никогда не покидает компьютер
protection-pin = ПИН-код для этого компьютера
protection-pin-placeholder = ПИН-код (необязательно)
protection-pin-hint = TPM защищает ПИН-код от подбора. Без него любой, кто вошел на этот компьютер под вашей учетной записью, сможет открыть архив.
protection-security-key = Разрешить открывать архив ключом безопасности: Windows попросит прикоснуться к нему
protection-windows-hello = Разрешить открывать архив с помощью Windows Hello: по лицу, отпечатку пальца или ПИН-коду, только на этом компьютере
sign-with-pick-title = Подписать с помощью файла сертификата
sign-with = Подписать с помощью
sign-with-hint = Подпись показывает, кто создал архив и что с тех пор в нем ничего не изменилось.
sign-with-chips = Будет подписано
sign-with-none = Нет ключей подписи: создайте ключ в параметрах
sign-with-dont = Не подписывать
sign-with-add = Добавить автора подписи…

job-reading-who-can-open = Чтение способов открытия { $name }
job-removing-way = Удаление способа открытия из { $name }
job-adding-ways = Добавление способов открытия в { $name }
job-new-key = Создание нового ключа для { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Создать новый ключ
new-key-description = Каждый файл заново запечатывается новым ключом, а все способы открытия создаются заново, поэтому тот, кто сохранил старый ключ, не сможет открыть следующие версии.
new-key-recipients = Пересоздать способы открытия для этих людей? Архив сообщает, кто они, но любой, у кого был его ключ, мог это изменить: проверьте каждый ключ или сертификат.
new-key-recipients-list = Получатели
new-key-recipient-own = { $way }, ваш ключ «{ $name }»
new-key-recipient-contact = { $way }, ваш контакт «{ $name }»
new-key-certificate = Здесь известен только субъект сертификата, как его указывает архив: прежде чем пересоздавать этот способ открытия, уточните у владельца.
new-key-password-hint = { $count ->
    [1] Введите пароль еще раз или новый: старый нельзя прочитать обратно. Оставьте поле пустым, чтобы удалить пароль.
    [one] Введите пароль еще раз или новый: старые нельзя прочитать обратно. У архива { $count } пароль; у нового ключа будет один. Оставьте поле пустым, чтобы удалить пароль.
    [few] Введите пароль еще раз или новый: старые нельзя прочитать обратно. У архива { $count } пароля; у нового ключа будет один. Оставьте поле пустым, чтобы удалить пароль.
    [many] Введите пароль еще раз или новый: старые нельзя прочитать обратно. У архива { $count } паролей; у нового ключа будет один. Оставьте поле пустым, чтобы удалить пароль.
   *[other] Введите пароль еще раз или новый: старые нельзя прочитать обратно. У архива { $count } пароля; у нового ключа будет один. Оставьте поле пустым, чтобы удалить пароль.
}
new-key-recovery-key = Ключ восстановления будет заменен новым, который будет показан один раз: старый перестанет работать.
new-key-security-key = Для каждого ключа безопасности потребуется прикосновение.
new-key-windows-hello = Windows Hello запросит ваше лицо, отпечаток пальца или ПИН-код.
new-key-this-pc = «Этот компьютер» может запросить свой ПИН-код.
new-key-keep-portable = Оставьте хотя бы один способ открытия, который работает на другом компьютере.
who-remove-question = Удалить способ открытия «{ $way }» из { $name }?
who-remove-body = Он больше не будет открывать архив. Тот, кто открывал архив раньше, мог сохранить его ключ: новый ключ закроет ему доступ к следующим версиям.
remove = Удалить
who-title = Кто может открыть { $name }
who-new-key-hint = Запечатать все новым ключом
who-new-key = Новый ключ…
who-add-to-archive = Добавить в архив
who-add-way = Добавить способ открытия…
who-reading = Чтение…
who-ways = Способы открытия
who-your-key = (ваш ключ «{ $name }»)
who-contact = (контакт «{ $name }»)
who-this-pc-only = Только на этом компьютере.
who-post-quantum = Постквантовый.
who-classic = Классический: квантовый компьютер мог бы его открыть.
who-last-stays = Последний способ открытия, который работает на другом компьютере, остается
who-resists-quantum = Устойчиво к квантовым компьютерам: все способы открытия постквантовые.
who-doesnt-resist-quantum = Не устойчиво к квантовым компьютерам: некоторые способы открытия используют классические ключи.
who-removing-note = Удаление способа открытия не отзывает доступ: тот, кто открывал архив раньше, мог сохранить его ключ. Новый ключ закроет им доступ к следующим версиям.
who-add-password = Добавить пароль
who-add-password-hint = Оставьте пустым, чтобы не добавлять пароль.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Использовать ключ безопасности или Windows Hello
unlock-use-this-pc = Использовать «Этот компьютер» или ваш сертификат
unlock-use-certificate = Использовать ваш сертификат
unlock-use-key = Использовать ваш ключ
unlock-use-password = Использовать пароль
unlock-use-recovery-key = Использовать ключ восстановления
unlock-note-security-key = Windows попросит прикоснуться к ключу, ввести ПИН-код или показать лицо.
unlock-note-pin = Windows может запросить ПИН-код.
unlock-with-this-pc = Разблокировать с помощью этого компьютера
unlock-pin-warning = После нескольких неверных ПИН-кодов Windows блокирует TPM на несколько часов. Если вы не уверены, откройте архив другим способом.
unlock = Разблокировать
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: архив зашифрован.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Открыть не удалось: { $reason }
unlock-failed = Открыть не удалось. Повторите попытку или выберите другой способ открытия.
unlock-recovery-key-hint = 48 цифр, 8 групп по 6.
unlock-here = На этом компьютере
unlock-elsewhere = Другие способы открытия
unlock-not-here = { $way }: не на этом компьютере
unlock-this-job = BeeZip использует введенные данные только для этого задания и никогда их не сохраняет.

job-signing = Подписание { $name }
job-removing-signatures = Удаление подписей из { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Ключ восстановления BeeZip для { $name }
recovery-key-sheet-opens = Он открывает { $path }, когда все остальные способы открытия не работают.
recovery-key-sheet-keep-away = Любой, у кого он есть, может открыть архив: храните его в надежном месте, отдельно от архива.
recovery-key-sheet-keep = Любой, у кого он есть, может открыть архив: храните его в надежном месте.
recovery-key-copied = Скопировано. Вставьте ключ в надежное место, прежде чем копировать что-то еще.
recovery-key-no-clipboard = Нет доступа к буферу обмена. Выделите ключ и скопируйте его.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } (ключ восстановления).txt
recovery-key-saved = Сохранено в { $path }. Храните файл отдельно от архива.
recovery-key-saving = Сохранение ключа восстановления
recovery-key-printed = Отправлено на принтер. Храните страницу в надежном месте.
recovery-key-title = Ваш ключ восстановления
recovery-key-description = Он открывает { $name }, когда все остальные способы открытия не работают. BeeZip показывает его только сейчас и не хранит.
recovery-key-copy = Копировать
recovery-key-save = Сохранить…
recovery-key-print = Печать…
recovery-key-keep-hint = Любой, у кого он есть, может открыть архив. Храните его отдельно от архива: на бумаге или в диспетчере паролей.
recovery-key-noted = Ключ записан

## Signing a .bhive.

sign-title = Подписать { $name }
sign-description = Подпись показывает, кто создал содержимое архива и что с тех пор ничего не изменилось. Изменение того, кто может открыть архив, сохраняет подписи; изменение его файлов удаляет их.
sign = Подписать
sign-its-signatures = Его подписи
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Удалить подпись: { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Ваши ключи, которыми архив уже подписан: { $names }.

job-adding-contact = Добавление контакта «{ $name }»

## A .bhive's signatures.

signature-status-valid = Действительна
signature-status-changed = Не совпадает: архив изменился после подписания
signature-status-unknown-algorithm = Не удалось проверить: алгоритм, неизвестный BeeZip
signature-status-not-checked = Не удалось проверить
contact-added = «{ $name }» теперь в ваших контактах
contact-added-body = Подписи этого контакта теперь будут показываться с его именем.
contact-adding = Добавление контакта
contact-name = Имя контакта
contact-name-placeholder = Имя
contact-add = Добавить в контакты
signature-check-certificate = Система не доверяет этому сертификату. Прежде чем добавлять контакт, сверьте его отпечаток { $fingerprint } с автором подписи по телефону или лично.
signature-check-fingerprint = Прежде чем добавлять контакт, сверьте отпечаток с автором подписи по телефону или лично.
signatures-title = Подписи архива { $name }
signature-signed-by = Автор подписи
signature-certificate-for = Владелец сертификата
signature-as-certificate-says = { $subject }, согласно сертификату
signature-status = Состояние
signature-known = Известен
signature-not-known = Нет: это не ваш ключ, не ключ контакта и не сертификат, которому доверяет система
signature-fingerprint = Отпечаток
signature-certificate-fingerprint = Отпечаток сертификата
signature-issued-by = Кем выдан
signature-algorithm = Алгоритм
signature-algorithm-post-quantum = { $name }, постквантовый
signature-signed-at = Время подписания
signature-claimed = { $time }, по словам автора подписи: не доказано
signature-note = Примечание
# { $note } comes from the engine, in English.
signature-cant-add = Его нельзя добавить в контакты: { $note }.
signature-untrusted = Система не доверяет этому сертификату. Сверьте отпечаток с автором подписи, прежде чем доверять тому, что он подписал.
signature = Подпись
signature-line-certificate-for = сертификат для { $subject }
signature-details = Подробности…

job-adding-recovery-data = Добавление данных для восстановления в { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = Архив { $name }, похоже, поврежден. Данные для восстановления могут его исправить.
damage-looks-because = Архив { $name }, похоже, поврежден: { $message }. Данные для восстановления могут его исправить.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = То, что нельзя исправить, потеряно: { $message }.
damage-reads-in-full = Все элементы по-прежнему читаются полностью.
damage-uncovered = Архив { $name } поврежден там, где его не охватывают данные для восстановления.
damage-uncovered-because = Архив { $name } поврежден там, где его не охватывают данные для восстановления: { $message }.
damage = Повреждения
repair-button = Исправить…
damage-has-recovery-data = В нем есть данные для восстановления, которые могут его исправить.
recovery-remove-question = Удалить данные для восстановления из { $name }?
recovery-remove-body = BeeZip перезапишет архив без них, как при уплотнении. После этого «Исправить» не сможет исправлять его повреждения.
recovery-none = Нет
recovery-add-button = Добавить данные для восстановления…
recovery-remove-hint = Перезаписать архив без данных для восстановления
recovery-remove-button = Удалить…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Они { $mends }; { $before } → { $after }.
recovery-added = Данные для восстановления добавлены в { $name }
recovery-add-title = Добавить данные для восстановления в { $name }
recovery-add-description = Данные для восстановления позволяют команде «Исправить» побайтно восстановить поврежденные части архива. Они добавляются в конец файла, поэтому не требуют пароля, сохраняют подписи и не создают новую версию.
recovery-adding = Добавление…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = В архиве уже есть данные для восстановления: { $line }. Добавляемые данные охватывают весь архив; имеющиеся остаются до уплотнения архива.
recovery-amount = Объем
recovery-amount-hint = Доля от размера архива. Чем больше объем, тем больше повреждений можно исправить и тем сильнее увеличивается файл.

## Repairing a damaged .bhive.

repair-no-file = Выберите файл для записи.
repair-same-file = Выберите другой файл или исправьте архив на месте.
repair-lost = { $count ->
    [one] { $count } часть была повреждена сильнее, чем могут исправить данные для восстановления, и оставлена как есть: файлы, байты которых находятся в ней, прочитать нельзя.
    [few] { $count } части были повреждены сильнее, чем могут исправить данные для восстановления, и оставлены как есть: файлы, байты которых находятся в них, прочитать нельзя.
    [many] { $count } частей были повреждены сильнее, чем могут исправить данные для восстановления, и оставлены как есть: файлы, байты которых находятся в них, прочитать нельзя.
   *[other] { $count } части были повреждены сильнее, чем могут исправить данные для восстановления, и оставлены как есть: файлы, байты которых находятся в них, прочитать нельзя.
}
repair-cut-short = Изменение архива было прервано: исправленный архив возвращен к версии { $version }, последней полной ({ $before } → { $after }).
repair-nothing-mended = В { $name } ничего не удалось исправить.
repair-nothing-needed = В { $name } ничего не нужно было исправлять.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Побайтно восстановлено: { $rebuilt }.
repair-mended-where-it-is = Архив { $name } исправлен на месте.
repair-title = Исправить { $name }
repair-showing = Показан исправленный архив
repair-open-it = Открыть его
repair-mended-archive-label = Исправленный архив:
repair-description = BeeZip сверяет архив с его данными для восстановления и побайтно восстанавливает поврежденное.
repair-repairing = Исправление…
repair = Исправить
repair-mended-archive = Исправленный архив
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Рядом с ним, как { $name }
repair-to-file = В другой файл
repair-the-mended-archive = Исправленный архив
repair-in-place = Поверх { $name }, на месте
repair-failing-disk = На неисправном диске безопаснее записать новый файл в другое место.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Отменено. Файлы, запись которых была начата, удалены.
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
    [one] Будет изменен { $count } элемент в { $name }
    [few] Будут изменены { $count } элемента в { $name }
    [many] Будет изменено { $count } элементов в { $name }
   *[other] Будет изменено { $count } элемента в { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] добавлен { $count } файл
    [few] добавлено { $count } файла
    [many] добавлено { $count } файлов
   *[other] добавлено { $count } файла
}
edit-replaced = { $count ->
    [one] заменен { $count } элемент
    [few] заменено { $count } элемента
    [many] заменено { $count } элементов
   *[other] заменено { $count } элемента
}
edit-removed = { $count ->
    [one] удален { $count } элемент
    [few] удалено { $count } элемента
    [many] удалено { $count } элементов
   *[other] удалено { $count } элемента
}
edit-renamed = { $count ->
    [one] переименован { $count } элемент
    [few] переименовано { $count } элемента
    [many] переименовано { $count } элементов
   *[other] переименовано { $count } элемента
}
# The last part was added files.
edit-done-to = { $parts } в { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } в { $name }
# The last part was removed entries.
edit-done-from = { $parts } из { $name }
edit-nothing = В { $name } ничего не изменилось
edit-unchanged = { $count ->
    [one] { $count } файл без изменений
    [few] { $count } файла без изменений
    [many] { $count } файлов без изменений
   *[other] { $count } файла без изменений
}
edit-in-place = сохранено на месте
edit-copied = { $count ->
    [one] { $count } элемент скопирован без изменений
    [few] { $count } элемента скопированы без изменений
    [many] { $count } элементов скопировано без изменений
   *[other] { $count } элемента скопировано без изменений
}
edit-recompressed = { $count ->
    [one] { $count } элемент сжат заново
    [few] { $count } элемента сжаты заново
    [many] { $count } элементов сжато заново
   *[other] { $count } элемента сжато заново
}
edit-skipped = { $count ->
    [one] { $count } файл пропущен
    [few] { $count } файла пропущены
    [many] { $count } файлов пропущено
   *[other] { $count } файла пропущено
}
edit-unencrypted = { $count ->
    [one] { $count } новый файл не зашифрован
    [few] { $count } новых файла не зашифрованы
    [many] { $count } новых файлов не зашифровано
   *[other] { $count } нового файла не зашифровано
}
summary-volumes = { $count ->
    [one] { $count } том
    [few] { $count } тома
    [many] { $count } томов
   *[other] { $count } тома
}
summary-extract-would = { $count ->
    [one] Будет извлечен { $count } элемент в { $dest }
    [few] Будут извлечены { $count } элемента в { $dest }
    [many] Будет извлечено { $count } элементов в { $dest }
   *[other] Будет извлечено { $count } элемента в { $dest }
}
summary-skipped = пропущено: { $count }
summary-renamed = переименовано: { $count }
summary-extracted = { $count ->
    [one] Извлечен { $count } файл, { $size }, в { $dest }
    [few] Извлечено { $count } файла, { $size }, в { $dest }
    [many] Извлечено { $count } файлов, { $size }, в { $dest }
   *[other] Извлечено { $count } файла, { $size }, в { $dest }
}
summary-create-would = { $count ->
    [one] Будет добавлен { $count } элемент
    [few] Будут добавлены { $count } элемента
    [many] Будет добавлено { $count } элементов
   *[other] Будет добавлено { $count } элемента
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Записано: { $what }; { $count } файл, { $before } сжато до { $after } ({ $ratio })
    [few] Записано: { $what }; { $count } файла, { $before } сжато до { $after } ({ $ratio })
    [many] Записано: { $what }; { $count } файлов, { $before } сжато до { $after } ({ $ratio })
   *[other] Записано: { $what }; { $count } файла, { $before } сжато до { $after } ({ $ratio })
}
summary-tested = { $count ->
    [1] Элемент в порядке (прочитано { $size })
    [one] Все элементы в порядке ({ $count }, прочитано { $size })
    [few] Все элементы в порядке ({ $count }, прочитано { $size })
    [many] Все элементы в порядке ({ $count }, прочитано { $size })
   *[other] Все элементы в порядке ({ $count }, прочитано { $size })
}
summary-versions = { $count ->
    [one] { $count } версия
    [few] { $count } версии
    [many] { $count } версий
   *[other] { $count } версии
}
summary-versions-cut-short = { $count ->
    [one] { $count } версия; последнее изменение было прервано
    [few] { $count } версии; последнее изменение было прервано
    [many] { $count } версий; последнее изменение было прервано
   *[other] { $count } версии; последнее изменение было прервано
}
summary-compacted = { $count ->
    [one] Архив { $name } уплотнен, сохранена { $count } версия
    [few] Архив { $name } уплотнен, сохранены { $count } версии
    [many] Архив { $name } уплотнен, сохранено { $count } версий
   *[other] Архив { $name } уплотнен, сохранено { $count } версии
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = В { $name } добавлены данные для восстановления: они { $mends }
summary-convert-would = { $count ->
    [one] Будет записан { $count } элемент
    [few] Будут записаны { $count } элемента
    [many] Будет записано { $count } элементов
   *[other] Будет записано { $count } элемента
}
summary-converted = { $count ->
    [one] Записано: { $what }; { $count } файл, { $before } → { $after }
    [few] Записано: { $what }; { $count } файла, { $before } → { $after }
    [many] Записано: { $what }; { $count } файлов, { $before } → { $after }
   *[other] Записано: { $what }; { $count } файла, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; пропущен { $count } элемент, который этот формат не может хранить
    [few] { $text }; пропущено { $count } элемента, которые этот формат не может хранить
    [many] { $text }; пропущено { $count } элементов, которые этот формат не может хранить
   *[other] { $text }; пропущено { $count } элемента, которые этот формат не может хранить
}
summary-opened = Открыто: { $path }
summary-wrote = Записано: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [1] { $count } способ открытия, постквантовый
        [one] { $count } способ открытия, все постквантовые
        [few] { $count } способа открытия, все постквантовые
        [many] { $count } способов открытия, все постквантовые
       *[other] { $count } способа открытия, все постквантовые
    }
    [some] { $count ->
        [one] { $count } способ открытия, некоторые из них классические
        [few] { $count } способа открытия, некоторые из них классические
        [many] { $count } способов открытия, некоторые из них классические
       *[other] { $count } способа открытия, некоторые из них классические
    }
   *[none] { $count ->
        [one] { $count } способ открытия
        [few] { $count } способа открытия
        [many] { $count } способов открытия
       *[other] { $count } способа открытия
    }
}
summary-signatures = { $count ->
    [0] Теперь подписей нет
    [one] Теперь { $count } подпись
    [few] Теперь { $count } подписи
    [many] Теперь { $count } подписей
   *[other] Теперь { $count } подписи
}
summary-folders = { $count ->
    [one] { $count } папка открыта
    [few] { $count } папки открыты
    [many] { $count } папок открыто
   *[other] { $count } папки открыто
}
summary-projfs-on = Компонент Windows Projected File System: включен
summary-projfs-off = Компонент Windows Projected File System: отключен
summary-projfs-restart_needed = Компонент Windows Projected File System: включится после перезапуска Windows
summary-projfs-unsupported = Компонент Windows Projected File System: здесь недоступен
summary-enabled-on = Компонент Windows Projected File System включен
summary-enabled-restart_needed = Компонент Windows Projected File System включен: он заработает после перезапуска Windows
summary-enabled-declined = Компонент Windows Projected File System не включен: разрешение не было получено
summary-key-made = Создан ключ «{ $name }» ({ $fingerprint })
summary-key-added = Добавлено: «{ $name }» ({ $fingerprint })
summary-key-deleted = Удалено: «{ $name }»
summary-key-exported = Ключ экспортирован
summary-keys = { $count ->
    [one] { $count } ключ
    [few] { $count } ключа
    [many] { $count } ключей
   *[other] { $count } ключа
}
summary-certificates = { $count ->
    [one] { $count } сертификат
    [few] { $count } сертификата
    [many] { $count } сертификатов
   *[other] { $count } сертификата
}
job-no-clipboard = Нет доступа к буферу обмена
job-no-clipboard-body = Выделите текст задания и скопируйте его вручную.
job-copy-hint = Скопировать заголовок, результат и журнал задания
job-copied = Скопировано
job-progress-bytes = { $done } из { $total }
job-progress-entries = { $count ->
    [one] { $done } из { $count } элемента
    [few] { $done } из { $count } элементов
    [many] { $done } из { $count } элементов
   *[other] { $done } из { $count } элемента
}
job-progress-entries-done = { $count ->
    [one] { $count } элемент
    [few] { $count } элемента
    [many] { $count } элементов
   *[other] { $count } элемента
}
job-not-done = Не выполнено
job-hide-log = Скрыть журнал
job-log = Журнал ({ $count })
job-show-report = Показать отчет
job-log-label = { $title }: журнал
job-log-more = { $count ->
    [one] Еще { $count } строка: кнопка «Копировать» копирует весь журнал.
    [few] Еще { $count } строки: кнопка «Копировать» копирует весь журнал.
    [many] Еще { $count } строк: кнопка «Копировать» копирует весь журнал.
   *[other] Еще { $count } строки: кнопка «Копировать» копирует весь журнал.
}
jobs-none = Нет заданий
jobs-finished = { $count ->
    [one] { $count } завершенное задание
    [few] { $count } завершенных задания
    [many] { $count } завершенных заданий
   *[other] { $count } завершенного задания
}
jobs-running = { $count ->
    [one] Выполняется { $count } задание
    [few] Выполняется { $count } задания
    [many] Выполняется { $count } заданий
   *[other] Выполняется { $count } задания
}
jobs = Задания
jobs-resize = Изменить размер списка заданий
jobs-clear = Очистить завершенные
jobs-hide = Скрыть
jobs-show = Показать
jobs-list = Список заданий

## The report of an extraction that met unsafe entries.

report-title = Элементы, которые не были извлечены в исходном виде
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Пропущено ({ $count })
report-renamed = Переименовано ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = записан как
report-empty = Отчет пуст.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Ничего не записано. То, что нельзя исправить, потеряно; при извлечении по-прежнему можно получить все файлы, которых не коснулись повреждения.
job-window-not-extracted = Не извлечено: архив изменился после подписания.
job-window-changed-title = Архив { $name } изменился после подписания
job-window-dont-extract = Не извлекать
job-window-extract-anyway = Все равно извлечь
job-window-changed-warning = Извлеченное может не совпадать с тем, что создал автор подписи.
job-window-already-there = { $name } уже существует
job-window-skip = Пропустить
job-window-keep-both = Сохранить оба
job-window-replace = Заменить
job-window-add-to-it = Добавить в него
job-window-add-to-it-hint = «Добавить в него» добавляет файлы в существующий архив и спрашивает о тех, которые в нем уже есть.
job-window-keep-both-hint = «Сохранить оба» записывает { $name } рядом с ним.
# How long a job has left: "2 min left".
job-time-left = Осталось { $time }
job-window-open-folder = Открыть папку
job-window-skipped = Пропущено: архив остался без изменений.
job-window-done = Готово
job-window-cancelled = Отменено
job-window-failed = { $title }: ошибка
job-window-some-failed = Готово, с ошибками: { $failed } из { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } из { $count }
job-window-results = Результаты

## Password and overwrite prompts.

password-needed = Требуется пароль
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: элемент «{ $name }» зашифрован.
password-this-job = BeeZip использует его только для этого задания и никогда не сохраняет.
overwrite-Replace = Заменить
overwrite-ReplaceAll = Заменить все
overwrite-Skip = Пропустить
overwrite-SkipAll = Пропустить все
overwrite-Rename = Сохранить оба
overwrite-already-in = { $name } уже есть в { $archive }
overwrite-exists = Файл с таким именем уже существует
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = «Заменить» помещает новый файл на место старого; «Сохранить оба» добавляет его под новым именем, например «имя (1).txt».
overwrite-extracting-hint = «Сохранить оба» извлекает его под новым именем, например «имя (1).txt».

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = все
bench-cell-all-threads = { $cell }, все потоки
bench-cell-threads = { $cell }, { $count ->
    [one] { $count } поток
    [few] { $count } потока
    [many] { $count } потоков
   *[other] { $count } потока
}
bench-mbps = { $speed } МБ/с
bench-seconds = { $seconds } с
bench-speed-across = Отображаемая скорость
bench-compression-speed = Скорость сжатия
bench-decompression-speed = Скорость распаковки
bench-codecs = Кодеки
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 поток · ■ несколько потоков · ◆ все потоки
bench-empty = Каждая ячейка появится здесь по завершении.
bench-axis-compression = Скорость сжатия, МБ/с (логарифмическая шкала)
bench-axis-decompression = Скорость распаковки, МБ/с (логарифмическая шкала)
bench-axis-size = Размер после сжатия (чем меньше, тем выше)
bench-tip-size = { $percent } от размера ({ $size })
bench-tip-compressing = Сжатие: { $speed }, памяти: { $memory }
bench-tip-decompressing = Распаковка: { $speed }, памяти: { $memory }
bench-results = Результаты теста производительности
bench-codec = Кодек
bench-compressing = Сжатие
bench-decompressing = Распаковка
bench-memory-compressing = Память при сжатии
bench-memory-decompressing = Память при распаковке
bench-time = Время
# { $error } comes from the engine, in English.
bench-cell-failed = Ошибка: { $error }
bench-grid-default = Распространенные кодеки и уровни (около 10 секунд)
bench-grid-full = Все кодеки на всех уровнях (несколько минут)
bench-grid-threads = zstd и xz на 1, 4 и всех потоках (64 МБ, около минуты)
bench = Тест производительности
bench-pick-title = Тест производительности на файле
bench-description = Каждый кодек сжимает и распаковывает образец в памяти. Ничего не записывается.
bench-sample = Образец
bench-sample-own = Встроенный в BeeZip: 8 МБ текста, JSON, кода, двоичных таблиц и случайных байтов
bench-sample-file = Файл, прочитанный 16 фрагментами по всей длине
bench-file = Файл
bench-cells-label = Ячейки
bench-cancelled = { $cells ->
    [one] Отменено после { $cells } ячейки, { $secs } с.
    [few] Отменено после { $cells } ячеек, { $secs } с.
    [many] Отменено после { $cells } ячеек, { $secs } с.
   *[other] Отменено после { $cells } ячейки, { $secs } с.
}
bench-done = { $cells ->
    [one] { $cells } ячейка за { $secs } с; логических процессоров: { $cpus }.
    [few] { $cells } ячейки за { $secs } с; логических процессоров: { $cpus }.
    [many] { $cells } ячеек за { $secs } с; логических процессоров: { $cpus }.
   *[other] { $cells } ячейки за { $secs } с; логических процессоров: { $cpus }.
}
bench-failed = С ошибкой: { $count }.
bench-cell-of = Ячейка { $cell } из { $count }: { $current }
bench-preparing = Подготовка образца…

## About BeeZip, and the update banner.

about-notices-failed = Не удалось загрузить уведомления. Файл THIRD_PARTY_NOTICES.md находится рядом с BeeZip.exe.
about-loading = Загрузка…
about-checking = Проверка…
about-up-to-date = BeeZip { $version } — последняя версия.
about-available-download = Доступна версия BeeZip { $version }: скачать ее можно с помощью баннера под вкладками.
about-available-install = Доступна версия BeeZip { $version }: установить ее можно с помощью баннера под вкладками.
about-store = Microsoft Store обновляет эту копию BeeZip.
about-check = Проверить наличие обновлений
about-update-check = Проверка обновлений
about-title = О программе BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, сборка { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, сборка { $profile }, коммит { $commit }.
about-license = Лицензия MIT или Apache-2.0 на ваш выбор.
about-formats = Форматы
about-read = Чтение
about-encrypt = Шифрование
about-codecs = Кодеки: { $codecs }. Любой формат можно разбить на тома («a.zip.001»…), а многотомный архив открывается с любой его части.
about-notices = Уведомления третьих сторон
update-downloading-share = Скачивание… { $share }
update-downloading = Скачивание…
update-waiting = { $count ->
    [1] Ожидание завершения задания…
    [one] Ожидание завершения { $count } задания…
    [few] Ожидание завершения { $count } заданий…
    [many] Ожидание завершения { $count } заданий…
   *[other] Ожидание завершения { $count } задания…
}
update-installing = Установка; BeeZip перезапустится…
update-available = Доступна версия BeeZip { $version }.
update-whats-new = Что нового
update-download = Скачать
update-when-jobs-finish = Обновить, когда задания завершатся
update-and-restart = Обновить и перезапустить

## Copy as CLI.

cli-no-clipboard = Нет доступа к буферу обмена. Выделите строку выше и скопируйте ее.
cli-copy-hint = Скопировать команду beezip, которая делает то же самое
cli-copy = Копировать как команду
cli-password-left-out = Пароль не включен: команда запросит его.

## The preview pane.

preview-too-big = Это изображение больше 16 МБ — слишком большое для предварительного просмотра. Извлеките его, чтобы открыть.
preview-cancelled = Предварительный просмотр отменен.
preview-first-64k = Показаны первые 64 КБ.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Некоторые байты не являются текстом UTF-8 и показаны как �.
preview-load-more = Загрузить еще
preview-sha256-no-clipboard = Выделите SHA-256 и скопируйте его вручную.
preview-copy-sha256 = Копировать SHA-256
preview-copy-sha256-hint = Копировать SHA-256 файла
preview-select = Выберите файл для предварительного просмотра.
preview-solid = Это непрерывный архив: для просмотра файла нужно распаковать все, что хранится перед ним в его блоке, а это может занять время.
preview-files = Просматривать файлы

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Команды
palette-placeholder = Введите команду или действие…
palette-no-match = Нет подходящих команд.
# The list of what matches what was typed, for screen readers.
palette-matches = Предложения
form-no-arguments = У этой команды нет аргументов.
form-choose = Выбрать…
form-default = По умолчанию
form-one-per-line = По одному в строке

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (дважды щелкните, чтобы вернуть ширину по умолчанию)
splitter-hint-height = { $label } (дважды щелкните, чтобы вернуть высоту по умолчанию)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Открывает архивы, постквантовый (age1pq1…)
key-kind-classic = Открывает архивы, классический (age1…), для старых версий age
key-kind-signing = Подписывает архивы (bzsig1…)
key-kind-short-post-quantum = Открывает архивы, постквантовый
key-kind-short-classic = Открывает архивы, классический
key-kind-short-signing = Подписывает архивы
key-kind-short-certificate = Сертификат
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, издатель: { $issuer }
contact-certificate-self = { $who }, самозаверяющий
contact-certificate-until = { $text }, действителен до { $day }
contact-certificate-expired = { $text }, срок действия истек { $day }
keys-sealed-windows = Windows хранит закрытые ключи в защищенном виде для вашей учетной записи, и они не покидают этот компьютер, если вы не создадите их резервную копию.
keys-sealed-macos = Закрытые ключи хранятся в вашей связке ключей «Вход» и не покидают этот Mac, если вы не создадите их резервную копию.
keys-sealed-other = Закрытые ключи хранятся в файлах, которые можете прочитать только вы, — так же, как свои ключи хранят age и ssh.
keys-no-clipboard-body = Щелкните окно и повторите попытку.
keys-backup-title = Резервная копия ключа «{ $name }»
keys-backup-description = Любой, у кого есть эти данные, может открыть то, что открывает ключ, или подписывать от вашего имени. Храните их вне сети, в надежном месте.
keys-private-copied = Закрытый ключ скопирован
keys-certificate-copied = Сертификат «{ $name }» скопирован
keys-public-copied = Открытый ключ «{ $name }» скопирован
keys-show-private-question = Показать закрытый ключ «{ $name }»?
keys-show-private-body = { $signing ->
    [yes] Любой, у кого он есть, может открыть то, что он открывает, или подписывать от вашего имени.
   *[no] Любой, у кого он есть, может открыть то, что он открывает.
}
keys-show-it = Показать
keys-delete-own-signing = Вы больше не сможете подписывать этим ключом.
keys-delete-own = Архивы, которые открывает только этот ключ, больше нельзя будет открыть.
keys-delete-contact = При создании архивов он больше не будет предлагаться.
keys-delete-question = Удалить «{ $name }»?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, добавлен { $date }
# { $reason } comes from the system, in English.
keys-refused = Подписи распознаются, но шифровать архивы для него нельзя: { $reason }
keys-copy-certificate = Копировать сертификат «{ $name }»
keys-copy-public = Копировать открытый ключ «{ $name }»
keys-copy-certificate-hint = Копировать сертификат (PEM)
keys-copy-public-hint = Копировать открытый ключ, чтобы поделиться им
keys-backup-hint = Показать закрытый ключ для резервной копии
keys-backup = Резервная копия…
keys-delete-name = Удалить «{ $name }»
keys-ready = Ключ «{ $name }» готов
keys-ready-signing = Выберите его в поле «Подписать с помощью».
keys-ready-share = Поделитесь его открытым ключом, чтобы другие могли шифровать для вас.
keys-make = Создать ключ
keys-name-placeholder = Имя, например «Работа»
keys-what-for = Назначение
keys-make-button = Создать
keys-add = Добавить ключ или сертификат
filter-keys-certificates = Ключи и сертификаты
keys-one-of-yours = «{ $name }» — один из ваших ключей
keys-add-hint = Открытый ключ (age1…, age1pq1…, bzsig1…) или чужой сертификат (.cer, .crt, .der, .pem) становится контактом; закрытый ключ становится вашим.
keys-whose = Чей он
keys-paste-instead = Вставить текст
keys-key = Ключ
keys-paste-placeholder = Вставьте сюда ключ или сертификат
keys-from-file = Из файла…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Можно шифровать для него и подписывать им
certificate-can-encrypt = Можно шифровать для него
certificate-can-sign = Можно подписывать им
certificate-cant = Нельзя использовать
certificate-key-software = его закрытый ключ находится здесь
certificate-key-smart-card = его закрытый ключ на смарт-карте
certificate-key-tpm = его закрытый ключ в TPM
certificate-key-file = его закрытый ключ в файле
certificate-no-key = закрытого ключа здесь нет
certificate-untrusted = система ему не доверяет
certificate-expired = срок действия истек
certificates-list-failed = Не удалось получить список сертификатов: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = В хранилищах «Личное» и «Другие пользователи» нет сертификатов, которые могут шифровать или подписывать.
certificates-none-macos = В вашей связке ключей нет сертификатов, которые могут шифровать или подписывать.
certificates-none-other = В Linux сертификаты берутся из файлов: выберите сертификат в поле «Люди и ключи».
certificates-title = Сертификаты
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Издатель: { $issuer }, { $algorithm }, действителен до { $date }
certificate-line-store = Издатель: { $issuer }, { $algorithm }, действителен до { $date }, хранилище «{ $store }»
certificate-store-other-people = Другие пользователи
certificate-store-personal = Личное
certificate-cant-encrypt = Шифрование невозможно: { $reason }
keys-yours = Ваши ключи
# { $sealed } says where the private keys are kept.
keys-yours-description = Ключи, для которых можно шифровать архивы, и ключи, которыми их можно подписывать. { $sealed }
keys-list-failed = Не удалось получить список ваших ключей: { $error }
keys-none = Ключей пока нет.
keys-contacts = Контакты
keys-contacts-description = Открытые ключи и сертификаты других людей, с именами: чтобы шифровать для них и узнавать их подписи.
keys-no-contacts = Контактов пока нет.
certificates-description = Сертификаты в системе, с помощью которых можно шифровать или подписывать архивы.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = путь выходит наружу через «..»
skip-reason-outside-dest = путь ведет за пределы папки назначения
skip-reason-links-disabled = ссылки отключены
skip-reason-link-outside = ссылка ведет за пределы папки назначения
skip-reason-link-target-missing = цель ссылки не найдена
skip-reason-invalid-path = недопустимый путь
skip-reason-unsupported = не поддерживается
skip-reason-unreadable = не удается прочитать
skip-reason-exists = уже существует
skip-reason-not-newer = существующий файл не старше
skip-reason-blocked = заблокировано
skip-reason-link-failed = не удалось создать ссылку
