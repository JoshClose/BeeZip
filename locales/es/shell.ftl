# BeeZip in Explorer, in Spanish (es).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Abrir con BeeZip
menu-open-folder = { $count ->
    [one] Abrir como carpeta
   *[other] Abrir como carpetas
}
menu-extract-here = Extraer aquí
menu-extract-folder = Extraer en "{ $name }\"
menu-extract-each = Extraer cada uno en su propia carpeta
menu-extract-to = Extraer en…
menu-test = { $count ->
    [one] Probar archivo comprimido
   *[other] Probar archivos comprimidos
}
menu-close = Cerrar
# { $name } is the new archive's file name: "photos.zip".
menu-add = Agregar a "{ $name }"
menu-compress-to = Comprimir en…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Ábrelo en BeeZip para ver lo que contiene.
preview-online-only = Este archivo solo está disponible en línea. Ábrelo para descargarlo.
preview-turned-off = Las vistas previas están desactivadas en la configuración de BeeZip.
preview-names-encrypted = Los nombres están cifrados. Ábrelo en BeeZip y escribe la contraseña para ver lo que contiene.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Abrirlo tardó más de lo que puede tardar una vista previa. Ábrelo en BeeZip para ver lo que contiene.
preview-reading = Leyendo…
preview-empty = No contiene nada.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip no puede leer esto: { $message }
preview-internal = algo salió mal al leerlo.
preview-stopped = { $seconds ->
    [one] Se detuvo tras { $seconds } segundo de lectura. Ábrelo en BeeZip para verlo todo.
   *[other] Se detuvo tras { $seconds } segundos de lectura. Ábrelo en BeeZip para verlo todo.
}

# The summary's labels, left of their values.
preview-label-contents = Contenido
preview-label-size = Tamaño
preview-label-packed = Comprimido
preview-label-method = Método
preview-label-encrypted = Cifrado
preview-label-versions = Versiones
preview-label-signed = Firmado
preview-label-comment = Comentario

# The list's columns.
preview-column-name = Nombre
preview-column-size = Tamaño

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Sí · compruébalo en BeeZip
preview-encrypted-all = Sí
preview-encrypted-some = Algunos archivos

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } archivo
   *[other] { $count } archivos
}
preview-folders = { $count ->
    [one] { $count } carpeta
   *[other] { $count } carpetas
}
preview-links = { $count ->
    [one] { $count } vínculo
   *[other] { $count } vínculos
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } en { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } hasta ahora

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent } %)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } en { $count } partes
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, sólido
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · última: { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KiB
size-mib = { $n } MiB
size-gib = { $n } GiB
size-tib = { $n } TiB
size-pib = { $n } PiB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Archivo comprimido de BeeZip
type-zip = Archivo comprimido ZIP
type-tar = Archivo comprimido tar
type-7z = Archivo comprimido 7z
type-rar = Archivo comprimido RAR
type-cpio = Archivo comprimido cpio
type-ar = Archivo comprimido ar
type-deb = Paquete de Debian
type-rpm = Paquete RPM
type-cab = Archivo Cabinet
type-lzh = Archivo comprimido LHA
type-iso = Imagen ISO
type-squashfs = Imagen squashfs
type-dmg = Imagen de disco de Apple
type-arj = Archivo comprimido ARJ
type-ace = Archivo comprimido ACE
type-zoo = Archivo comprimido ZOO
type-arc = Archivo comprimido ARC
type-pkg = Paquete de macOS
type-xar = Archivo comprimido XAR
type-wim = Imagen WIM
type-chm = Archivo de ayuda CHM
type-msi = Paquete de Windows Installer
type-nsis = Instalador NSIS
type-vhdx = Imagen de disco VHDX
type-vhd = Imagen de disco VHD
type-vmdk = Imagen de disco VMDK
type-qcow2 = Imagen de disco QCOW2
type-vdi = Imagen de disco VDI
type-fat = Imagen FAT
type-ntfs = Imagen NTFS
type-ext = Imagen ext2/3/4
type-hfs = Imagen HFS+
type-apfs = Imagen APFS
type-cramfs = Imagen CramFS
type-gpt = Imagen de disco GPT
type-mbr = Imagen de disco MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Archivo comprimido
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Archivo comprimido con { $codec }
# The first part of a split archive (.001).
type-split = Archivo comprimido dividido, primera parte
