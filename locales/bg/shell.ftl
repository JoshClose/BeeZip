# BeeZip in Explorer, in Bulgarian (bg).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Отваряне с BeeZip
menu-open-folder = { $count ->
    [one] Отваряне като папка
   *[other] Отваряне като папки
}
menu-extract-here = Извличане тук
menu-extract-folder = Извличане в „{ $name }\“
menu-extract-each = Извличане на всеки в отделна папка
menu-extract-to = Извличане в…
menu-test = { $count ->
    [one] Тестване на архива
   *[other] Тестване на архивите
}
menu-close = Затваряне
# { $name } is the new archive's file name: "photos.zip".
menu-add = Добавяне в „{ $name }“
menu-compress-to = Компресиране в…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Отворете файла в BeeZip, за да видите какво съдържа.
preview-online-only = Този файл е само онлайн. Отворете го, за да го изтеглите.
preview-turned-off = Визуализациите са изключени в настройките на BeeZip.
preview-names-encrypted = Имената са шифровани. Отворете файла в BeeZip и въведете паролата, за да видите какво съдържа.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Отварянето отне повече време, отколкото е допустимо за визуализация. Отворете файла в BeeZip, за да видите какво съдържа.
preview-reading = Четене…
preview-empty = В него няма нищо.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip не може да прочете това: { $message }
preview-internal = нещо се обърка при четенето.
preview-stopped = { $seconds ->
    [one] Спряно след { $seconds } секунда четене. Отворете файла в BeeZip, за да видите всичко.
   *[other] Спряно след { $seconds } секунди четене. Отворете файла в BeeZip, за да видите всичко.
}

# The summary's labels, left of their values.
preview-label-contents = Съдържание
preview-label-size = Размер
preview-label-packed = Компресиран
preview-label-method = Метод
preview-label-encrypted = Шифрован
preview-label-versions = Версии
preview-label-signed = Подписан
preview-label-comment = Коментар

# The list's columns.
preview-column-name = Име
preview-column-size = Размер

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Да · проверете подписа в BeeZip
preview-encrypted-all = Да
preview-encrypted-some = Някои файлове

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } файл
   *[other] { $count } файла
}
preview-folders = { $count ->
    [one] { $count } папка
   *[other] { $count } папки
}
preview-links = { $count ->
    [one] { $count } връзка
   *[other] { $count } връзки
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } в { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } досега

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } в { $count } части
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, непрекъснат
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · последна { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } Б
size-kib = { $n } КБ
size-mib = { $n } МБ
size-gib = { $n } ГБ
size-tib = { $n } ТБ
size-pib = { $n } ПБ

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Архив на BeeZip
type-zip = ZIP архив
type-tar = tar архив
type-7z = 7z архив
type-rar = RAR архив
type-cpio = cpio архив
type-ar = ar архив
type-deb = Пакет на Debian
type-rpm = RPM пакет
type-cab = Cabinet файл
type-lzh = LHA архив
type-iso = ISO образ
type-squashfs = squashfs образ
type-dmg = Образ на диск на Apple
type-arj = ARJ архив
type-ace = ACE архив
type-zoo = ZOO архив
type-arc = ARC архив
type-pkg = Пакет за macOS
type-xar = XAR архив
type-wim = WIM образ
type-chm = Помощен файл CHM
type-msi = Пакет на Windows Installer
type-nsis = Инсталатор NSIS
type-vhdx = VHDX образ на диск
type-vhd = VHD образ на диск
type-vmdk = VMDK образ на диск
type-qcow2 = QCOW2 образ на диск
type-vdi = VDI образ на диск
type-fat = FAT образ
type-ntfs = NTFS образ
type-ext = ext2/3/4 образ
type-hfs = HFS+ образ
type-apfs = APFS образ
type-cramfs = CramFS образ
type-gpt = GPT образ на диск
type-mbr = MBR образ на диск
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Компресиран файл
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Файл, компресиран с { $codec }
# The first part of a split archive (.001).
type-split = Разделен архив, първа част
