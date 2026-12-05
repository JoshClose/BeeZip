# BeeZip in Explorer, in Ukrainian (uk).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Відкрити за допомогою BeeZip
menu-open-folder = { $count ->
    [1] Відкрити як папку
    [one] Відкрити як папки
    [few] Відкрити як папки
    [many] Відкрити як папки
   *[other] Відкрити як папки
}
menu-extract-here = Видобути сюди
menu-extract-folder = Видобути до «{ $name }\»
menu-extract-each = Видобути кожен в окрему папку
menu-extract-to = Видобути до…
menu-test = { $count ->
    [1] Перевірити архів
    [one] Перевірити архіви
    [few] Перевірити архіви
    [many] Перевірити архіви
   *[other] Перевірити архіви
}
menu-close = Закрити
# { $name } is the new archive's file name: "photos.zip".
menu-add = Додати до «{ $name }»
menu-compress-to = Стиснути до…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Відкрийте його в BeeZip, щоб побачити вміст.
preview-online-only = Цей файл доступний лише в Інтернеті. Відкрийте його, щоб завантажити.
preview-turned-off = Попередній перегляд вимкнено в параметрах BeeZip.
preview-names-encrypted = Імена зашифровано. Відкрийте архів у BeeZip і введіть пароль, щоб побачити вміст.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Відкриття тривало довше, ніж дозволено для попереднього перегляду. Відкрийте архів у BeeZip, щоб побачити вміст.
preview-reading = Читання…
preview-empty = Тут нічого немає.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip не може прочитати цей файл: { $message }
preview-internal = під час читання сталася помилка.
preview-stopped = { $seconds ->
    [one] Читання зупинено через { $seconds } секунду. Відкрийте архів у BeeZip, щоб побачити все.
    [few] Читання зупинено через { $seconds } секунди. Відкрийте архів у BeeZip, щоб побачити все.
    [many] Читання зупинено через { $seconds } секунд. Відкрийте архів у BeeZip, щоб побачити все.
   *[other] Читання зупинено через { $seconds } секунди. Відкрийте архів у BeeZip, щоб побачити все.
}

# The summary's labels, left of their values.
preview-label-contents = Вміст
preview-label-size = Розмір
preview-label-packed = Стиснуто
preview-label-method = Метод
preview-label-encrypted = Зашифровано
preview-label-versions = Версії
preview-label-signed = Підписано
preview-label-comment = Коментар

# The list's columns.
preview-column-name = Ім’я
preview-column-size = Розмір

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Так · перевірте в BeeZip
preview-encrypted-all = Так
preview-encrypted-some = Деякі файли

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } файл
    [few] { $count } файли
    [many] { $count } файлів
   *[other] { $count } файлу
}
preview-folders = { $count ->
    [one] { $count } папка
    [few] { $count } папки
    [many] { $count } папок
   *[other] { $count } папки
}
preview-links = { $count ->
    [one] { $count } посилання
    [few] { $count } посилання
    [many] { $count } посилань
   *[other] { $count } посилання
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files }, { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = Прочитано поки що: { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $count ->
    [one] { $size } у { $count } частині
    [few] { $size } у { $count } частинах
    [many] { $size } у { $count } частинах
   *[other] { $size } у { $count } частинах
}
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, суцільний
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · остання: { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } Б
size-kib = { $n } КБ
size-mib = { $n } МБ
size-gib = { $n } ГБ
size-tib = { $n } ТБ
size-pib = { $n } ПБ

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Архів BeeZip
type-zip = Архів ZIP
type-tar = Архів tar
type-7z = Архів 7z
type-rar = Архів RAR
type-cpio = Архів cpio
type-ar = Архів ar
type-deb = Пакет Debian
type-rpm = Пакет RPM
type-cab = Файл Cabinet
type-lzh = Архів LHA
type-iso = Образ ISO
type-squashfs = Образ squashfs
type-dmg = Образ диска Apple
type-arj = Архів ARJ
type-ace = Архів ACE
type-zoo = Архів ZOO
type-arc = Архів ARC
type-pkg = Пакет macOS
type-xar = Архів XAR
type-wim = Образ WIM
type-chm = Файл довідки CHM
type-msi = Пакет інсталятора Windows
type-nsis = Інсталятор NSIS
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
type-stream = Стиснутий файл
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Стиснутий файл { $codec }
# The first part of a split archive (.001).
type-split = Багатотомний архів, перша частина
