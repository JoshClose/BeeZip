# BeeZip in Explorer, in Russian (ru).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Открыть с помощью BeeZip
menu-open-folder = { $count ->
    [1] Открыть как папку
    [one] Открыть как папки
    [few] Открыть как папки
    [many] Открыть как папки
   *[other] Открыть как папки
}
menu-extract-here = Извлечь сюда
menu-extract-folder = Извлечь в «{ $name }\»
menu-extract-each = Извлечь каждый в свою папку
menu-extract-to = Извлечь в…
menu-test = { $count ->
    [1] Проверить архив
    [one] Проверить архивы
    [few] Проверить архивы
    [many] Проверить архивы
   *[other] Проверить архивы
}
menu-close = Закрыть
# { $name } is the new archive's file name: "photos.zip".
menu-add = Добавить в «{ $name }»
menu-compress-to = Сжать в…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Откройте его в BeeZip, чтобы увидеть содержимое.
preview-online-only = Этот файл доступен только в сети. Откройте его, чтобы скачать.
preview-turned-off = Предварительный просмотр отключен в параметрах BeeZip.
preview-names-encrypted = Имена зашифрованы. Откройте архив в BeeZip и введите пароль, чтобы увидеть содержимое.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Открытие заняло больше времени, чем отведено на предварительный просмотр. Откройте архив в BeeZip, чтобы увидеть содержимое.
preview-reading = Чтение…
preview-empty = Здесь ничего нет.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip не может прочитать этот файл: { $message }
preview-internal = при чтении произошла ошибка.
preview-stopped = { $seconds ->
    [one] Чтение остановлено через { $seconds } секунду. Откройте архив в BeeZip, чтобы увидеть все содержимое.
    [few] Чтение остановлено через { $seconds } секунды. Откройте архив в BeeZip, чтобы увидеть все содержимое.
    [many] Чтение остановлено через { $seconds } секунд. Откройте архив в BeeZip, чтобы увидеть все содержимое.
   *[other] Чтение остановлено через { $seconds } секунды. Откройте архив в BeeZip, чтобы увидеть все содержимое.
}

# The summary's labels, left of their values.
preview-label-contents = Содержимое
preview-label-size = Размер
preview-label-packed = Сжато
preview-label-method = Метод
preview-label-encrypted = Зашифровано
preview-label-versions = Версии
preview-label-signed = Подписано
preview-label-comment = Комментарий

# The list's columns.
preview-column-name = Имя
preview-column-size = Размер

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Да · проверьте в BeeZip
preview-encrypted-all = Да
preview-encrypted-some = Некоторые файлы

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } файл
    [few] { $count } файла
    [many] { $count } файлов
   *[other] { $count } файла
}
preview-folders = { $count ->
    [one] { $count } папка
    [few] { $count } папки
    [many] { $count } папок
   *[other] { $count } папки
}
preview-links = { $count ->
    [one] { $count } ссылка
    [few] { $count } ссылки
    [many] { $count } ссылок
   *[other] { $count } ссылки
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = Пока прочитано: { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }, частей: { $count }
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, непрерывный
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · последняя от { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } Б
size-kib = { $n } КБ
size-mib = { $n } МБ
size-gib = { $n } ГБ
size-tib = { $n } ТБ
size-pib = { $n } ПБ

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Архив BeeZip
type-zip = Архив ZIP
type-tar = Архив tar
type-7z = Архив 7z
type-rar = Архив RAR
type-cpio = Архив cpio
type-ar = Архив ar
type-deb = Пакет Debian
type-rpm = Пакет RPM
type-cab = Файл Cabinet
type-lzh = Архив LHA
type-iso = Образ ISO
type-squashfs = Образ squashfs
type-dmg = Образ диска Apple
type-arj = Архив ARJ
type-ace = Архив ACE
type-zoo = Архив ZOO
type-arc = Архив ARC
type-pkg = Пакет macOS
type-xar = Архив XAR
type-wim = Образ WIM
type-chm = Файл справки CHM
type-msi = Пакет установщика Windows
type-nsis = Установщик NSIS
type-vhdx = Образ диска VHDX
type-vhd = Образ диска VHD
type-vmdk = Образ диска VMDK
type-qcow2 = Образ диска QCOW2
type-vdi = Образ диска VDI
type-fat = Образ FAT
type-ntfs = Образ NTFS
type-ext = Образ ext2/3/4
type-hfs = Образ HFS+
type-apfs = Образ APFS
type-cramfs = Образ CramFS
type-gpt = Образ диска GPT
type-mbr = Образ диска MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Сжатый файл
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Сжатый файл { $codec }
# The first part of a split archive (.001).
type-split = Многотомный архив, первая часть
