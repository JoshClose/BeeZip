# BeeZip's app, in Spanish (es).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (es): the words this translation uses throughout.
# archive → archivo comprimido (the button "Put in archive" alone: Guardar en el archivo, to stay short)
# entry → elemento
# item → elemento
# file → archivo
# folder → carpeta
# extract → extraer (extract to → extraer en)
# compress → comprimir
# add → agregar
# open → abrir
# test → probar (a test → una prueba)
# check → comprobar
# convert → convertir
# repair → reparar
# mend → corregir
# recovery data → datos de recuperación
# recovery key → clave de recuperación
# password → contraseña
# key → clave (security key → llave de seguridad)
# public key → clave pública (private key → clave privada; signing key → clave de firma)
# contact → contacto
# certificate → certificado
# signature / sign → firma / firmar (signer → firmante)
# encrypt / encrypted → cifrar / cifrado
# unlock → desbloquear
# way in → forma de acceso
# overwrite → sobrescribir
# replace → reemplazar
# skip → omitir
# delete → eliminar
# remove → quitar
# rename → cambiar el nombre
# job → tarea
# version → versión
# damaged → dañado
# damaged place → zona dañada
# settings → configuración (Windows' Settings → Configuración)
# preview → vista previa
# preview pane → panel de vista previa
# right-click menu → menú contextual
# Explorer → Explorador de archivos
# open as a folder → abrir como carpeta
# mark of the web → marca de la Web (the setting: Marca de descarga)
# This PC → Este equipo
# compact → compactar
# solid → sólido
# link → vínculo
# volume → volumen
# level → nivel
# codec → códec
# threads → subprocesos
# tab → pestaña
# fingerprint → huella digital
# post-quantum / classic → poscuántico / clásico
# benchmark → prueba de rendimiento
# name encoding → codificación de nombres
# Projected File System → Sistema de archivos proyectado (Windows Features may show it in English, "Windows Projected File System")
# change (a file you changed) → modificar
# cut short (an edit) → interrumpirse
# in place → en el mismo archivo
# drop (signatures) → perderse
# update (an archive) → actualizar
# Copy as CLI → Copiar como comando

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip no lo encontró.
error-UnsupportedFormat = BeeZip no puede abrir este tipo de archivo.
error-UnsupportedOperation = BeeZip no puede hacer eso con este archivo comprimido.
error-PasswordRequired = Necesita una contraseña.
error-WrongPassword = La contraseña no es correcta.
error-Corrupt = El archivo comprimido está dañado.
error-OutsideSandbox = Eso está fuera de las carpetas en las que BeeZip puede escribir aquí.
error-KeyRequired = Está cifrado y nada de lo que hay aquí lo abre.
error-SignatureRequired = No lo firmó el firmante que debe firmarlo.
error-Conflict = Ya hay algo ahí.
error-LimitExceeded = Supera uno de los límites de BeeZip.
error-Cancelled = Cancelado.
error-BackendUnavailable = Algo que BeeZip necesita para esto no está disponible.
error-Io = No se pudo leer o escribir un archivo.
error-Unsafe = Se omitieron algunos elementos: no era seguro extraerlos.
error-InvalidArgs = Se le pidió a BeeZip algo que no puede hacer.
error-Internal = Algo salió mal en BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } elemento dañado ({ $what })
   *[other] { $count } elementos dañados ({ $what })
}
error-already-exists = `{ $path }` ya existe
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] Se omitió { $count } elemento no seguro
   *[other] Se omitieron { $count } elementos no seguros
}; { $files ->
    [one] { $files } archivo extraído en { $dest }
   *[other] { $files } archivos extraídos en { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` no se extrajo: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. El archivo comprimido tiene datos de recuperación, que pueden corregirlo: { $command }
error-recovery-mends = { $error }. Está dañado en { $places ->
    [one] { $places } zona
   *[other] { $places } zonas
} ({ $size }), y los datos de recuperación pueden corregirlo: { $command }
error-recovery-mends-itself = { $error }. Está dañado en { $places ->
    [one] { $places } zona
   *[other] { $places } zonas
} de los propios datos de recuperación, y estos pueden corregirlo: { $command }
error-recovery-too-much = { $error }. Está dañado en { $places ->
    [one] { $places } zona
   *[other] { $places } zonas
} ({ $size }), y eso es más de lo que corrigen los datos de recuperación (hasta { $most } zonas, o { $run } consecutivos), así que no pueden corregirlo
error-recovery-too-much-itself = { $error }. Está dañado en { $places ->
    [one] { $places } zona
   *[other] { $places } zonas
} de los propios datos de recuperación, y eso es más de lo que corrigen (hasta { $most } zonas, o { $run } consecutivos), así que no pueden corregirlo
error-recovery-no-damage = { $error }. Sus datos de recuperación no encuentran daños en lo que cubren, así que no pueden corregir esto

## The welcome screen, shown with no archive open.

welcome-drop-here = Suelta los archivos aquí
welcome-drop-to-open = Suelta para abrir
welcome-intro = Suelta un archivo comprimido para explorarlo, o archivos y carpetas para empaquetarlos en uno nuevo. BeeZip lee zip, 7z, RAR, tar y archivos comprimidos, incluidos los divididos.
welcome-open = Abrir archivo comprimido…
welcome-open-as-folder = Abrir como carpeta…
welcome-open-as-folder-title = Mostrar un archivo comprimido como una carpeta que cualquier programa puede usar
welcome-new = Nuevo archivo comprimido…
welcome-settings = Configuración
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K muestra todos los comandos.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = ¿Abrir los archivos comprimidos con BeeZip?
default-app-choose = Elegir BeeZip…
default-app-not-now = Ahora no
default-app-close = Cerrar
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows te permite elegir BeeZip para cada tipo que uses, en la página de BeeZip en Configuración.
default-app-windows-settings = Windows te permite elegir BeeZip para cada tipo que uses, en Configuración → Aplicaciones → Aplicaciones predeterminadas.
default-app-other = BeeZip pasa a ser la aplicación para zip, 7z, tar y los demás archivos comprimidos que lee.
default-app-macos = BeeZip pasa a ser la aplicación para zip, 7z, tar y los demás archivos comprimidos que lee. Puede que macOS te pida que lo confirmes.
default-app-choosing = Eligiendo BeeZip
default-app-another = Otra aplicación

opening-title = Apertura de archivos comprimidos
opening-description = { $platform ->
    [windows] La aplicación con la que el Explorador de archivos abre cada tipo de archivo comprimido.
    [macos] La aplicación con la que Finder abre cada tipo de archivo comprimido.
   *[other] La aplicación con la que tu administrador de archivos abre cada tipo de archivo comprimido.
}
opening-now = Ahora
opening-checking = Comprobando…
opening-check-failed = No se pudo comprobar: { $error }
opening-unknown = El sistema no indica qué aplicación abre cada tipo.
opening-windows-asks = Windows pregunta
opening-no-app = Ninguna aplicación
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip de Microsoft Store
opening-copy-in = BeeZip en { $folder }
opening-another-copy = Otra copia de BeeZip
opening-no-types = Aún no hay tipos
opening-not-installed = Esta copia de BeeZip no está instalada, así que no cambia los tipos de archivo.
opening-default-apps = Aplicaciones predeterminadas
opening-default-apps-title = La página de BeeZip en Configuración de Windows, donde lo eliges para cada tipo
opening-with-beezip = Abrir archivos comprimidos con BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Configuración
settings-description = Los cambios se guardan a medida que los haces.
settings-created-later = (se crea cuando cambias una opción)
settings-open-config = Abrir config.toml
settings-opening-config = Abriendo config.toml
settings-show-in-folder = Mostrar en la carpeta
settings-showing-config = Mostrando config.toml
settings-done = Listo
settings-load-failed = No se pudo leer la configuración: { $error }
settings-config-broken = No se puede usar config.toml, así que BeeZip usa los valores predeterminados hasta que se corrija. Cambiar una opción aquí corrige el archivo si sigue siendo TOML válido.
settings-paths-none = Ninguna

settings-appearance = Apariencia
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] La opción Sistema sigue el modo claro u oscuro de macOS.
    [linux] La opción Sistema sigue el modo claro u oscuro del sistema.
   *[windows] La opción Sistema sigue el modo claro u oscuro de Windows.
}
theme-system = Sistema
theme-light = Claro
theme-dark = Oscuro

settings-language = Idioma
settings-language-system = { $platform ->
    [macos] Igual que macOS ({ $name })
    [linux] Igual que el sistema ({ $name })
   *[windows] Igual que Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] La aplicación, sus ventanas de tareas, el menú del Explorador de archivos y el panel de vista previa. La línea de comandos sigue en inglés.
   *[other] La aplicación. La línea de comandos sigue en inglés.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Traducido por Claude (IA).
settings-language-correct = Sugerir una corrección
settings-language-pseudo = Pseudoidioma, para pruebas

settings-extracting = Extracción
settings-extract-overwrite = Si ya hay un archivo
overwrite-ask = Preguntar
overwrite-always = Reemplazarlo
overwrite-newer = Reemplazarlo si la copia del archivo comprimido es más reciente
overwrite-rename = Conservar ambos y cambiar el nombre del nuevo
overwrite-never = Conservar el archivo existente
settings-links = Vínculos
settings-links-hint = Si se desactiva, se omiten los vínculos simbólicos y físicos de un archivo comprimido.
settings-links-check = Crear los vínculos que contiene un archivo comprimido
settings-motw = Marca de descarga
settings-motw-hint = { $platform ->
    [macos] macOS comprueba una aplicación marcada como descargada de Internet antes de abrirla por primera vez.
   *[other] Windows avisa antes de abrir archivos marcados como descargados de Internet.
}
settings-motw-all = { $platform ->
    [macos] Mantenerla en los archivos extraídos, como hace Utilidad de Archivo
   *[other] Mantenerla en los archivos extraídos, como hace el Explorador de archivos
}
settings-motw-none = No ponerla
settings-names = Codificación de nombres
settings-names-hint = Para los nombres que un archivo comprimido guarda como bytes: archivos zip sin el indicador UTF-8 y archivos tar. Cada pestaña puede elegir la suya.
settings-threads = Subprocesos
settings-extract-threads-hint = Para zip y xz. 0 es uno por núcleo; 1 usa uno solo.

settings-editing = Edición
settings-editing-description = Agregar archivos a un archivo comprimido, desde el cuadro de diálogo Agregar o con beezip add.
settings-edit-overwrite = Si ya hay un elemento

settings-creating = Creación
settings-create-threads-hint = 0 es uno por núcleo.
settings-recovery = Datos de recuperación
settings-recovery-hint = Para los nuevos archivos comprimidos .bhive, desde Nuevo archivo comprimido y la línea de comandos: permite que Reparar reconstruya las partes dañadas byte a byte.
settings-codec = Códec para un solo archivo
settings-codec-hint = Lo que usa beezip compress cuando no se indica un códec.

settings-levels = Niveles de compresión
settings-levels-description = { $platform ->
    [windows] El nivel con el que BeeZip comprime cuando no eliges uno, como desde el menú del Explorador de archivos o la línea de comandos. Nuevo archivo comprimido y Agregar archivos también empiezan en él. Más bajo es más rápido; más alto da archivos más pequeños. Hasta que muevas un control deslizante, cada formato mantiene su propio valor predeterminado.
   *[other] El nivel con el que BeeZip comprime cuando no eliges uno, como desde la línea de comandos. Nuevo archivo comprimido y Agregar archivos también empiezan en él. Más bajo es más rápido; más alto da archivos más pequeños. Hasta que muevas un control deslizante, cada formato mantiene su propio valor predeterminado.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Para { $what }.
settings-levels-and = { $first } y { $second }
settings-levels-files = archivos { $list }
settings-levels-streams = flujos { $name }
settings-levels-archives = archivos comprimidos { $list }
settings-levels-default-of = El valor predeterminado de { $name } es { $level }.
level-default = { $level } (predeterminado)
level-reset = Restablecer { $name } a su valor predeterminado
level-reset-all-title = Restablecer los valores predeterminados
level-reset-title = Restablecer el valor predeterminado, { $level }

settings-limits = Límites
settings-limits-description = Lo que detiene las bombas zip y los archivos comprimidos que crecen sin control. Si lo dejas vacío, el límite vuelve a su valor predeterminado.
settings-expansion = Expansión
settings-expansion-hint = Lo máximo que puede crecer un archivo comprimido: tamaño descomprimido entre tamaño comprimido.
settings-entries = Elementos
settings-entries-hint = El máximo de elementos que puede contener un archivo comprimido.
settings-memory = Memoria del descodificador
settings-memory-hint = En MiB, para cada descodificador.
settings-total = Tamaño total
settings-total-hint = Lo máximo que puede descomprimir una tarea, en bytes.
settings-unlimited = Sin límite

settings-job-windows = Ventanas de tareas
settings-job-windows-description = El menú del Explorador de archivos abre una por cada clic: Extraer aquí, Probar archivo comprimido, Agregar a…
settings-when-done = Al terminar
settings-close-when-done = Cerrar la ventana tras completarse correctamente sin omitir ni cambiar el nombre de nada

settings-store = Microsoft Store
settings-store-description = Microsoft Store mantiene actualizada esta copia de BeeZip.
settings-store-local-cache = Esta configuración está en la propia carpeta del paquete de Microsoft Store, que Windows quita cuando se desinstala BeeZip.
settings-updates = Actualizaciones
settings-updates-description = BeeZip consulta en GitHub su versión más reciente. Una actualización solo se descarga e instala cuando haces clic en ella.
settings-look-for-updates = Buscar actualizaciones
settings-updates-check = Al iniciar BeeZip, como mucho una vez al día

settings-mcp = Servidor MCP
settings-mcp-description = Para beezip mcp, que usan los asistentes de IA. Sus opciones --root y --read-only prevalecen sobre estas.
settings-mcp-roots = Puede escribir en
settings-mcp-roots-hint = Una carpeta por línea. Sin ninguna, los asistentes pueden leer archivos comprimidos, pero no escribir nada.
settings-read-only = Solo lectura
settings-read-only-check = Ofrecer solo los comandos que no escriben

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Menú del Explorador de archivos
explorer-description = Los elementos de BeeZip en el menú contextual del Explorador de archivos, y su panel de vista previa, para tu cuenta de Windows.
explorer-menu = Menú
explorer-checking = Comprobando…
explorer-only-windows = El menú del Explorador de archivos solo existe en Windows.
explorer-check-failed = No se pudo comprobar el menú: { $error }
explorer-installed-top = Instalado: elementos en el nivel superior
explorer-installed-submenu = Instalado: un submenú "BeeZip"
explorer-installed-modern-dev = Instalado: el menú de Windows 11, como paquete de desarrollo
explorer-installed-modern = Instalado: el menú de Windows 11
explorer-from-store = Lo proporciona el paquete de Microsoft Store
explorer-not-installed = No instalado
explorer-other-store = BeeZip de Microsoft Store también está instalado, así que el Explorador de archivos muestra dos menús de BeeZip. Desinstala uno de ellos.
explorer-other-installer = BeeZip del instalador o una copia portátil también tiene un menú, así que el Explorador de archivos muestra dos menús de BeeZip. Desinstala uno de ellos o quita su menú en su configuración.
explorer-install-question = ¿Agregar BeeZip al menú contextual del Explorador de archivos?
explorer-install = Instalar
explorer-repair-question = ¿Volver a registrar el menú de BeeZip en el Explorador de archivos? Esto arregla un menú que ha dejado de funcionar.
explorer-repair = Reparar
explorer-remove-question = ¿Quitar BeeZip del menú contextual del Explorador de archivos? Esta configuración se conserva para cuando vuelvas a instalarlo.
explorer-remove = Quitar
explorer-cancel = Cancelar
explorer-layout = Diseño
explorer-layout-modern-hint = El propio menú de Windows 11 siempre muestra un submenú.
explorer-layout-hint = Si se desactiva, cada elemento está en el nivel superior del menú.
explorer-layout-check = Mostrar los elementos en un submenú "BeeZip"
explorer-items = Elementos
explorer-items-hint = Los elementos para archivos comprimidos solo aparecen en archivos comprimidos.
explorer-preview = Panel de vista previa
explorer-preview-store-hint = El panel de vista previa del Explorador de archivos (Alt+P) muestra el contenido del archivo comprimido que selecciones. El paquete de Microsoft Store siempre incluye su vista previa, así que, con esto desactivado, el panel indica que las vistas previas están desactivadas.
explorer-preview-hint = El panel de vista previa del Explorador de archivos (Alt+P) muestra el contenido del archivo comprimido que selecciones, aunque otra aplicación abra ese tipo.
explorer-preview-check = Mostrar el contenido de los archivos comprimidos en el panel de vista previa
explorer-preview-skipped = { $count ->
    [one] { $types } mantiene la vista previa de otra aplicación.
   *[other] { $types } mantienen la vista previa de otra aplicación.
}
menu-item-open = Abrir con BeeZip
menu-item-open-folder = Abrir como carpeta
menu-item-extract-here = Extraer aquí
menu-item-extract-folder = Extraer en "a\"
menu-item-extract-to = Extraer en…
menu-item-test = Probar archivo comprimido
menu-item-close-folder = Cerrar (en una carpeta abierta)
menu-item-add-zip = Agregar a "a.zip"
menu-item-add-bhive = Agregar a "a.bhive"
menu-item-add-7z = Agregar a "a.7z"
menu-item-add-tar-zst = Agregar a "a.tar.zst"
menu-item-compress-to = Comprimir en…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Abrir este archivo comprimido con su contraseña requiere { $need } GiB de memoria, más de la mitad de los { $total } GiB de este equipo. Puede que otros programas vayan más lentos hasta que termine.
memory-question-ask = ¿Usar tanta memoria?
memory-use = Usarla
memory-dont = No abrirlo
update-store = Microsoft Store mantiene actualizada esta copia de BeeZip.
update-not-built = Esta compilación de BeeZip no busca actualizaciones.
update-off = La búsqueda de actualizaciones está desactivada en Configuración.
update-portable = Una copia portátil de BeeZip no instala actualizaciones: descarga la nueva versión desde el aviso.
update-none = No hay ninguna actualización que instalar: primero busca actualizaciones.
# { $error } is the updater's own message, in English.
update-download-failed = No se pudo descargar la actualización a { $version }: { $error }
update-install-failed = No se pudo instalar la actualización a { $version }: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } B
size-kib = { $n } KiB
size-mib = { $n } MiB
size-gib = { $n } GiB
size-tib = { $n } TiB
size-pib = { $n } PiB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } s
duration-minutes = { $m } min
duration-hours = { $h } h { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Tema: { $theme }
# Beside the theme in use now.
palette-current = actual

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automática: UTF-8 o, si no, la página de códigos de Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, EE. UU. (437)
encoding-cp850 = DOS, Europa occidental (850)
encoding-cp852 = DOS, Europa central (852)
encoding-cp866 = DOS, cirílico (866)
encoding-cp932 = Japonés, Shift-JIS (932)
encoding-euc-jp = Japonés, EUC-JP
encoding-cp936 = Chino simplificado, GBK (936)
encoding-gb18030 = Chino simplificado, GB18030
encoding-cp950 = Chino tradicional, Big5 (950)
encoding-cp949 = Coreano (949)
encoding-cp874 = Tailandés (874)
encoding-cp1250 = Windows, Europa central (1250)
encoding-cp1251 = Windows, cirílico (1251)
encoding-cp1252 = Windows, Europa occidental (1252)
encoding-cp1253 = Windows, griego (1253)
encoding-cp1254 = Windows, turco (1254)
encoding-cp1255 = Windows, hebreo (1255)
encoding-cp1256 = Windows, árabe (1256)
encoding-cp1257 = Windows, báltico (1257)
encoding-cp1258 = Windows, vietnamita (1258)
encoding-koi8-r = Cirílico, KOI8-R
encoding-koi8-u = Cirílico, KOI8-U
encoding-iso-8859-1 = Latín-1 (ISO 8859-1)
encoding-iso-8859-2 = Latín-2 (ISO 8859-2)
encoding-iso-8859-5 = Cirílico (ISO 8859-5)
encoding-iso-8859-7 = Griego (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = No se puede leer { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Hay { $count } tarea en curso. ¿Cancelarla y salir?
   *[other] Hay { $count } tareas en curso. ¿Cancelarlas y salir?
}
close-guard-close-question = { $count ->
    [one] Hay { $count } tarea en curso. ¿Cancelarla y cerrar?
   *[other] Hay { $count } tareas en curso. ¿Cancelarlas y cerrar?
}
close-guard-quit = Cancelar y salir
close-guard-close = Cancelar y cerrar
close-guard-keep-working = Seguir trabajando

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Leyendo { $name }
job-adding = Agregando { $name }
job-deleting = Eliminando { $name }
job-exporting = Exportando { $name }
job-making = Creando { $name }

## Buttons many dialogs share.

dialog-done = Listo
dialog-cancel = Cancelar
dialog-close = Cerrar
dialog-browse = Examinar…
dialog-dismiss = Descartar

## A tab's name encoding.

encoding-as-settings = Según la configuración
encoding-hint = Para los nombres que un archivo comprimido guarda como bytes: archivos zip sin el indicador UTF-8 y archivos tar. Elige otra si los nombres se ven mal.
encoding-title = Codificación de nombres de { $name }
encoding-read-as = Leer los nombres como

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Desactivados
recovery-amount-suggested = { $amount } (sugerido)
# { $run } is a size: "31.2 MiB".
recovery-mends = corrige hasta { $places ->
    [one] { $places } zona dañada
   *[other] { $places } zonas dañadas
}, o { $run } consecutivos
recovery-mends-each-part = corrige hasta { $places ->
    [one] { $places } zona dañada
   *[other] { $places } zonas dañadas
}, o { $run } consecutivos, en cada una de sus { $parts } partes
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = La última edición no está cubierta: { $size } escritos por una versión de BeeZip sin datos de recuperación.
recovery-no-damage = No hay daños en lo que cubren los datos de recuperación.
recovery-damaged-own = Dañado en { $count ->
    [one] { $count } zona
   *[other] { $count } zonas
} de los propios datos de recuperación
recovery-damaged = Dañado en { $count ->
    [one] { $count } zona
   *[other] { $count } zonas
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; los datos de recuperación pueden corregirlo.
recovery-damage-too-much = { $where }: más de lo que corrigen los datos de recuperación (hasta { $places ->
    [one] { $places } zona
   *[other] { $places } zonas
}, o { $run } consecutivos).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } bloque
   *[other] { $count } bloques
} de los propios datos de recuperación
repair-places = { $count ->
    [one] { $count } zona dañada
   *[other] { $count } zonas dañadas
} ({ $size })
repair-places-and-own = { $places } y { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Se corrigió { $name } en el mismo archivo al reconstruir { $rebuilt }
repair-mended-into = Se guardó { $name } corregido como { $out } al reconstruir { $rebuilt }
repair-couldnt-mend = No se pudo corregir { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } parte con más daños de los que corrigen sus datos de recuperación se dejó como estaba
   *[other] { $count } partes con más daños de los que corrigen sus datos de recuperación se dejaron como estaban
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Se recortó { $name } a la versión { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = se recortó { $name } a la versión { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } no necesitaba reparación: sus datos de recuperación no encuentran daños
repair-not-needed = { $name } no necesitaba reparación

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Contraseña
slot-recovery-key = Clave de recuperación
slot-public-key = Clave pública
slot-post-quantum-key = Clave pública poscuántica
slot-rsa-certificate = Certificado RSA
slot-ec-p256 = Certificado EC o Este equipo (P-256)
slot-ec-p384 = Certificado EC (P-384)
slot-security-key = Llave de seguridad o Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Este equipo
way-security-key = Llave de seguridad
way-ec-p256 = Certificado EC (P-256)

recipient-empty = Pega una clave pública o escribe el nombre de un contacto.
recipient-private-key = Esa es una clave privada: cualquiera que la tenga puede abrir lo que esa clave abre. Pega en su lugar la clave pública (age1…).
recipient-signing-key = Esa es una clave de firma (bzsig1…): sirve para comprobar firmas y no se pueden cifrar archivos comprimidos para ella.
recipient-unknown = No es una clave pública (age1… o age1pq1…) ni el nombre de un contacto.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (tuya)

protection-only-here-this-pc = "Este equipo" solo lo abre en este equipo. Agrega también una contraseña, una clave de recuperación, una llave de seguridad o la clave de otra persona para poder abrirlo en otros equipos.
protection-only-here-hello = Windows Hello solo lo abre en este equipo. Agrega también una contraseña, una clave de recuperación, una llave de seguridad o la clave de otra persona para poder abrirlo en otros equipos.
protection-only-here-both = "Este equipo" y Windows Hello solo lo abren en este equipo. Agrega también una contraseña, una clave de recuperación, una llave de seguridad o la clave de otra persona para poder abrirlo en otros equipos.
protection-others-could-forge = Cualquiera que pueda abrir esto también podría crear un archivo comprimido que tu contraseña abra.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Resiste la computación cuántica: todas las formas de acceso son poscuánticas.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] No resiste la computación cuántica: { $names } usa claves clásicas.
   *[other] No resiste la computación cuántica: { $names } usan claves clásicas.
}

recovery-key-length = Una clave de recuperación tiene 48 dígitos; esta tiene { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = El grupo { $group } ({ $digits }) tiene un error de escritura.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Unos { $bits } bits: muy débil, se adivina en un momento.
strength-weak = Unos { $bits } bits: débil. Cuatro palabras aleatorias o más son más seguras.
strength-good = Unos { $bits } bits: buena.
strength-strong = Unos { $bits } bits: fuerte.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Comprobando el Sistema de archivos proyectado de Windows
folders-turning-on-projfs = Activando el Sistema de archivos proyectado de Windows
folders-extracting-into = Extrayendo { $name } en una carpeta
folders-opening-as = Abriendo { $name } como carpeta
folders-opening = Abriendo { $name }
folders-closing = Cerrando { $name }
folders-pick-title = Abrir como carpeta
folders-left-out-links = { $count ->
    [one] { $count } vínculo
   *[other] { $count } vínculos
}
folders-left-out-names = { $count ->
    [one] { $count } nombre que Windows no admite
   *[other] { $count } nombres que Windows no admite
}
folders-left-out-unsafe = { $count ->
    [one] { $count } ruta no segura
   *[other] { $count } rutas no seguras
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] No se muestra { $list }
   *[other] No se muestran { $list }
}
folders-open-already = Ya estaba abierto, en { $path }
folders-opened-copy = Una copia, extraída en { $path }; Cerrar la quita
folders-opened-in = En { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } está abierto como copia
folders-open-as-folder = { $name } está abierto como carpeta
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] el archivo que agregaste
        [changed] el archivo que modificaste
       *[both] el archivo que agregaste o modificaste
    }
   *[other] { $whose ->
        [added] los { $count } archivos que agregaste
        [changed] los { $count } archivos que modificaste
       *[both] los { $count } archivos que agregaste o modificaste
    }
}
# { $subject } is the phrase above.
folders-added-put = BeeZip guardó en { $archive } { $subject }
folders-added-moved = BeeZip movió a { $folder } { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = BeeZip movió a { $folder } { $subject }, ya que no pudo actualizar { $archive }: { $why }
folders-added-deleted = BeeZip eliminó { $subject }
folders-closed = Se cerró { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Se cerró { $name }. { $line }
folders-closed-unchanged = Se cerró { $name }, pero el archivo comprimido no cambió
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Esta carpeta tiene { $count } archivo que agregaste. Al cerrar, se quita la carpeta.
        [changed] Esta carpeta tiene { $count } archivo que modificaste. Al cerrar, se quita la carpeta.
       *[both] Esta carpeta tiene { $count } archivo que agregaste o modificaste. Al cerrar, se quita la carpeta.
    }
   *[other] { $whose ->
        [added] Esta carpeta tiene { $count } archivos que agregaste. Al cerrar, se quita la carpeta.
        [changed] Esta carpeta tiene { $count } archivos que modificaste. Al cerrar, se quita la carpeta.
       *[both] Esta carpeta tiene { $count } archivos que agregaste o modificaste. Al cerrar, se quita la carpeta.
    }
}
folders-item-changed = { $name } (modificado)
folders-item-gone = { $name } (eliminado)
folders-close-title = Cerrar una carpeta
folders-none-open = No hay ningún archivo comprimido abierto como carpeta.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } se quedó abierto la última vez que BeeZip o Windows se detuvieron, y ahora está cerrado. Los archivos que agregaste o modificaste están en { $where }.
folders-cleaned-several = { $count } carpetas se quedaron abiertas la última vez que BeeZip o Windows se detuvieron, y ahora están cerradas. Los archivos que agregaste o modificaste están en { $where }.
folders-cleaned-one = Una carpeta se quedó abierta la última vez que BeeZip o Windows se detuvieron, y ahora está cerrada. Los archivos que agregaste o modificaste están en { $where }.
folders-kept-title = Se conservaron los archivos que agregaste o modificaste

job-extracting = Extrayendo { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extrayendo { $what } de { $name }
job-extracting-items-from = { $count ->
    [one] Extrayendo { $count } elemento de { $name }
   *[other] Extrayendo { $count } elementos de { $name }
}
job-measuring = Midiendo { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Arrastrar fuera
drag-changed-since-signed = Cambió después de firmarse, así que sus archivos no se arrastran: extráelos desde aquí si aún los quieres.
drag-too-big = Son { $size }, más de los { $cap } que admite un arrastre: el Explorador de archivos dejaría de responder hasta extraerlo todo. Extráelo desde aquí.

## Unlocking an encrypted archive.

unlock-kept = BeeZip mantiene este archivo comprimido desbloqueado hasta que cierres su pestaña, y nunca guarda lo que escribes.

job-opening = Abriendo { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Actualizando { $what } en { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Clave de firma de BeeZip (ML-DSA-65 y Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = un algoritmo que BeeZip no conoce
# Whom a signature is from, inside the lines below.
signer-you = { $name } (tú)
signer-expired = { $name }, cuyo certificado ha expirado
signer-revoked = { $name }, cuyo certificado se revocó
signer-unknown = un firmante desconocido
signer-own-key = { $name } (tu clave de firma)
signer-certificate = { $subject } (certificado)
signatures-changed = Cambió después de firmarse
signatures-unchecked = { $count ->
    [one] Firmado, pero no se pudo comprobar la firma
   *[other] Firmado, pero no se pudieron comprobar las firmas
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Firmado por { $signers }
signatures-signed-by-unchecked = Firmado por { $signers }; { $count } más sin comprobar
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] También se pierde su firma. Después, BeeZip te ofrece volver a firmarlo con tu clave { $keys }.
   *[other] También se pierden sus { $count } firmas. Después, BeeZip te ofrece volver a firmarlo con tu clave { $keys }.
}
signatures-dropped = { $count ->
    [one] También se pierde su firma: solo su firmante puede volver a firmarlo.
   *[other] También se pierden sus { $count } firmas: solo sus firmantes pueden volver a firmarlo.
}

keys-reading = Leyendo tus claves
certificates-reading = Leyendo tus certificados
certificate-expired-warning = su certificado ha expirado, lo que no le impide abrir el archivo comprimido
certificate-untrusted-warning = el sistema no confía en su certificado, lo que no le impide abrir el archivo comprimido

## Changing an archive.

edit-earlier-version = Una versión anterior es de solo lectura.
edit-reading = Leyendo el archivo comprimido…
delete-question-one = ¿Eliminar { $name } de { $archive }?
delete-question = { $count ->
    [one] ¿Eliminar { $count } elemento de { $archive }?
   *[other] ¿Eliminar { $count } elementos de { $archive }?
}
rename-empty = Un nombre no puede estar vacío.
rename-separator = Un nombre no puede contener / ni \.
rename-dots = Un nombre no puede ser { $name }.

## The Open dialog's file types.

filter-archives = Archivos comprimidos
filter-all-files = Todos los archivos

## The main window.

app-not-archive = { $name } no es un archivo comprimido
app-not-archive-pack = BeeZip puede empaquetarlo en uno nuevo: suéltalo en la ventana.
app-open-title = Abrir archivo comprimido
app-opening = Abriendo
app-update-title = Actualizar desde una carpeta
app-recovery-data-title = Agregar datos de recuperación
app-recovery-data-not-now = Ahora no se pueden agregar datos de recuperación a { $name }.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Solo un .bhive tiene datos de recuperación; { $name } es un { $format }.
app-still-reading = Aún se está leyendo { $name }.
app-protection-title = Quién puede abrirlo
app-protection-earlier = { $name } es una versión anterior: cambia quién puede abrir el archivo comprimido desde su propia pestaña.
app-protection-not-encrypted = { $name } no es un .bhive cifrado: no tiene formas de acceso que cambiar.
app-sign-title = Firmar
app-sign-not-now = Ahora no se puede firmar { $name }.
app-sign-only-bhive = Solo se puede firmar un .bhive; { $name } es un { $format }.
app-drop-cant-edit = { $name } no se puede editar: suelta para empaquetar los archivos en un nuevo archivo comprimido
app-drop-add = Suelta para agregar a { $name }
app-drop-open = Suelta un archivo comprimido para abrirlo, o archivos para empaquetarlos

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Supr

## The command palette's actions. { $name } is the open archive's name.

palette-open = Abrir archivo comprimido…
palette-open-as-folder = Abrir un archivo comprimido como carpeta…
palette-new = Nuevo archivo comprimido…
palette-extract = Extraer { $name }…
palette-test = Probar { $name }
palette-open-folder = Abrir { $name } como carpeta
palette-add-files = Agregar archivos a { $name }…
palette-add-folder = Agregar una carpeta a { $name }…
palette-update = Actualizar { $name } desde una carpeta…
palette-rename = Cambiar nombre en { $name }
palette-delete = Eliminar la selección de { $name }
palette-convert = Convertir { $name }…
palette-info = Información de { $name }
palette-encoding = Codificación de nombres de { $name }…
palette-protection = Quién puede abrir { $name }…
palette-sign = Firmar { $name }…
palette-recovery-data = Agregar datos de recuperación a { $name }…
palette-repair = Reparar { $name }…
palette-close = Cerrar { $name }
palette-bench = Prueba de rendimiento de los códecs…
palette-settings = Configuración…
palette-about = Acerca de BeeZip

job-testing = Probando { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Agregar archivos a { $name }
browser-pick-folder-title = Agregar una carpeta a { $name }
browser-test-damaged = { $name } está dañado
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Todos los elementos se siguen pudiendo leer.
browser-test-ok = { $name } está bien
browser-test-checked = { $count ->
    [one] Se comprobó { $count } elemento ({ $size }).
   *[other] Se comprobaron { $count } elementos ({ $size }).
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Ruta
browser-up = Subir un nivel
browser-up-title = Subir un nivel (Retroceso)
browser-listing-cancelled = Se canceló el listado.
browser-couldnt-open = No se pudo abrir { $name }
browser-list-again = Volver a listar
browser-open-left = Abrir lo que queda
browser-open-left-hint = Falta el final de este archivo. BeeZip aún puede listar y extraer los archivos de lo que hay.
browser-opening = Abriendo { $name }…
browser-extract-title = Extraer (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extraer { $count } elemento
   *[other] Extraer { $count } elementos
}
browser-extract-all = Extraer todo
browser-test-title = Probar la integridad del archivo comprimido
browser-test = Probar
browser-open-folder = Abrir como carpeta
browser-open-folder-title = Abrir como carpeta: el Explorador de archivos muestra los archivos del archivo comprimido y cualquier programa puede abrirlos
browser-info = Información del archivo comprimido
browser-add-files = Agregar archivos…
browser-add-folder = Agregar carpeta…
browser-update = Actualizar desde carpeta…
browser-rename = Cambiar nombre
browser-rename-title = Cambiar nombre (F2)
browser-delete = Eliminar
browser-delete-title = Eliminar (Supr)
browser-convert = Convertir…
browser-convert-title = Convertir a otro formato…
browser-sign = Firmar…
browser-sign-title = Firmar o quitar firmas…
browser-resize-tree = Cambiar el tamaño del árbol de carpetas
browser-resize-preview = Cambiar el tamaño de la vista previa
browser-items = { $count ->
    [one] { $count } elemento
   *[other] { $count } elementos
}
browser-selected = { $count ->
    [one] { $count } seleccionado
   *[other] { $count } seleccionados
}
browser-version-of = Versión { $version } de { $versions }, solo lectura
browser-version = Versión { $version }, solo lectura
browser-cut-short = La última edición se interrumpió
browser-missing-volumes = No están todos los volúmenes
browser-short-volumes = No todos los volúmenes están completos
browser-incomplete = Incompleto: se muestra lo que queda
# { $reason } is BeeZip's reason, in English.
browser-not-editable = No se puede editar: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } en { $packed }{ $encrypted ->
    [yes] , cifrado
   *[no] { "" }
}{ $solid ->
    [yes] , sólido
   *[no] { "" }
}

job-listing = Listando { $name }
job-compacting = Compactando { $name }
job-repairing = Reparando { $name }
job-reading-versions = Leyendo las versiones de { $name }

## An archive's info.

info-reading = Leyendo…
info-format = Formato
info-version = Versión
# After the version: "3 of 5, read-only".
info-read-only = , solo lectura
info-levels = Niveles
info-entries = Elementos
info-entries-value = { $entries }: { $files ->
    [one] { $files } archivo
   *[other] { $files } archivos
}, { $dirs ->
    [one] { $dirs } carpeta
   *[other] { $dirs } carpetas
}, { $links ->
    [one] { $links } vínculo
   *[other] { $links } vínculos
}
info-size = Tamaño
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } en { $packed } ({ $ratio })
info-methods = Métodos
info-encryption = Cifrado
# { $names } is yes when the names are encrypted too.
info-encryption-none = Ninguno
info-encryption-some = Algunos elementos{ $names ->
    [yes] , incluidos los nombres
   *[no] { "" }
}
info-encryption-all = Todos los elementos{ $names ->
    [yes] , incluidos los nombres
   *[no] { "" }
}
info-solid = Sólido
info-solid-blocks = { $solid ->
    [yes] Sí
   *[no] No
} ({ $count ->
    [one] { $count } bloque
   *[other] { $count } bloques
})
info-yes = Sí
info-no = No
info-sfx = Autoextraíble
info-volumes = Volúmenes
info-missing-volumes = Volúmenes que faltan
info-missing-volumes-hint = Los archivos con alguno de sus bytes en ellos no se pueden extraer. El resto sí.
info-short-volumes = Volúmenes cortados
info-short-volumes-hint = Los archivos con alguno de sus bytes después del final de estos volúmenes no se pueden extraer. El resto sí.
info-locked = Bloqueado
info-locked-value = Sí, contra cambios
info-recovery-record = Registro de recuperación
info-comment = Comentario
info-note = Nota

## A .bhive's versions, in its info.

versions-of = { $version } de { $versions }
versions-repair-question = ¿Reparar { $name }?
versions-repair-body = Una edición se interrumpió. BeeZip lo recorta a la versión { $version }, la última completa, tal como estaba antes de esa edición. Lo que escribió la edición se pierde.
versions-repair-body-size = Una edición se interrumpió. BeeZip lo recorta a la versión { $version }, la última completa, tal como estaba antes de esa edición. Lo que escribió la edición ({ $size }) se pierde.
versions-repair = Reparar
versions-repair-button = Reparar…
versions-cut-short = Una edición de { $name } se interrumpió.
versions-cut-short-shown = BeeZip muestra la versión { $version }, la última completa. Los { $size } que dejó la edición después de ella se pueden recortar.
versions-cut-short-shown-earlier = BeeZip muestra la versión { $version }, la última completa. Los { $size } que dejó la edición después de ella se pueden recortar. Abre la pestaña del propio archivo comprimido para repararlo.
versions-title = Versiones
versions-description = Cada edición se agrega al final del archivo y conserva la versión anterior, que se puede abrir en solo lectura hasta que se compacte el archivo comprimido.
versions-written = Escrita
versions-signed = Firmada
versions-open = Abrir
versions-current = (actual)
versions-not-recorded = Sin registrar
versions-shown-here = Mostrada aquí
versions-open-current = Abrir la versión actual
versions-open-version = Abrir la versión { $version }
versions-open-version-title = Abrir la versión { $version }, en solo lectura, en una pestaña
versions-earlier-use = Las versiones anteriores usan
versions-compact = Compactar…
compact-title = ¿Compactar { $name }?
compact-description = BeeZip lo vuelve a escribir sin lo que solo usan sus versiones anteriores. Las versiones que no conserve no se podrán abrir después.
compact-description-size = BeeZip lo vuelve a escribir sin lo que solo usan sus versiones anteriores ({ $size } si no conserva ninguna). Las versiones que no conserve no se podrán abrir después.
compact = Compactar
compact-keep = Versiones anteriores que conservar
compact-keep-none = Solo se conserva la versión actual.
compact-keep-some = { $count ->
    [one] Se conservan la versión actual y la anterior.
   *[other] Se conservan la versión actual y las { $count } anteriores.
}
compact-recovery-own = Conservar los suyos: { $amount }
compact-recovery-none = Ninguno, como ahora
compact-recovery-off = Desactivados: no incluirlos
compact-recovery-off-hint = El archivo comprimido compactado no tiene datos de recuperación.
compact-recovery-own-hint = Un bloque para todo el archivo comprimido compactado, con su cantidad.

## The tab strip.

tabs-label = Archivos comprimidos abiertos
tabs-open = Abrir
tabs-open-title = Abrir un archivo comprimido (Ctrl+O)
tabs-new = Nuevo archivo comprimido
tabs-new-title = Nuevo archivo comprimido (Ctrl+N)
tabs-commands = Comandos
tabs-commands-title = Todos los comandos (Ctrl+K)

## The entry list's columns.

column-name = Nombre
column-size = Tamaño
column-packed = Comprimido
column-modified = Modificado
column-method = Método
column-crc = CRC
column-encrypted = Cifrado
column-name-sort = Ordenar por nombre
column-size-sort = Ordenar por tamaño
column-packed-sort = Ordenar por tamaño comprimido
column-modified-sort = Ordenar por fecha de modificación
column-method-sort = Ordenar por método
column-crc-sort = Ordenar por CRC
column-encrypted-sort = Ordenar por cifrado
# { $share } is a percentage: "36%".
entries-packed-share = { $share } de su tamaño
entries-loading = Cargando

## The folder tree.

tree-label = Carpetas
tree-open = Expandir { $name }
tree-close = Contraer { $name }
tree-failed = No se pudo listar esta carpeta.

job-planning = Planificando { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Según la configuración: { $value }

## The extract dialog.

extract-title = Extraer { $name }
extract = Extraer
extract-to-title = Extraer en
extract-show-plan = Mostrar el plan
extract-changed-since-signed = { $name } cambió después de firmarse: puede que lo que extraigas no sea lo que hizo el firmante.
extract-anyway = Extraerlo de todos modos
extract-destination = Destino
extract-smart = En una carpeta con el nombre del archivo comprimido, si contiene más de un elemento
extract-all-entries = Todos los elementos
extract-selected-none = Elementos seleccionados (ninguno seleccionado)
extract-selected = Elementos seleccionados ({ $count })
extract-existing = Archivos existentes
extract-overwrite-ask = Preguntar cada vez
extract-overwrite-always = Reemplazar
extract-overwrite-newer = Reemplazar si la copia del archivo comprimido es más reciente
extract-overwrite-rename = Conservar ambos (cambiar el nombre del nuevo)
extract-overwrite-never = Omitir
extract-password-hint = Solo para elementos cifrados.
extract-strip = Quitar carpetas
extract-strip-hint = Quita este número de carpetas iniciales de cada ruta.
extract-links = Crear vínculos simbólicos que permanezcan dentro del destino
extract-plan-empty = No se extraería nada.
extract-plan = { $count ->
    [one] Se escribiría { $count } elemento:
   *[other] Se escribirían { $count } elementos:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (omitido: { $why })

job-converting = Convirtiendo { $name } a { $output }
job-creating = Creando { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Ninguno
level-name-fast = Rápido
level-name-balanced = Equilibrado
level-name-high = Alto
level-name-max = Máximo
level-note-none = Sin compresión
level-note-fast = zstd 3: el más rápido
level-note-balanced = zstd 6: rápido y pequeño
level-note-high = LZMA2: más pequeño, mucho más lento
level-note-max = LZMA2: el más pequeño, el más lento
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } es lo más rápido; { $max }, lo más pequeño
# { $value } is a level, or a level's name.
create-default = Predeterminado: { $value }.
create-default-configured = Predeterminado: { $value }, según la configuración.
create-recovery-hint = Permite que Reparar reconstruya byte a byte las partes dañadas del archivo comprimido.
create-recovery-hint-off = Permite que Reparar reconstruya byte a byte las partes dañadas del archivo comprimido. Desactivado de forma predeterminada.
create-recovery-hint-configured = Permite que Reparar reconstruya byte a byte las partes dañadas del archivo comprimido. Predeterminado: { $amount }, según la configuración.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versión { $version })
convert-keep-ways = Conservar quién puede abrirlo
convert-keep-ways-count = { $count ->
    [one] Conservar quién puede abrirlo: su { $count } forma de acceso
   *[other] Conservar quién puede abrirlo: sus { $count } formas de acceso
}
create-no-inputs = Agrega archivos o carpetas para empaquetar.
create-no-output = Elige dónde guardarlo.
convert-drops-encryption-password = { $name } está cifrado: ponle una contraseña al nuevo archivo comprimido o escribe sus elementos sin ella.
convert-drops-encryption-way = { $name } está cifrado: dale una forma de acceso al nuevo archivo comprimido o escribe sus elementos sin cifrar.
convert-drops-encryption-format = { $name } está cifrado y { $format } no puede estarlo: escribe sus elementos sin contraseña o elige otro formato.
create-weaker-zip = El cifrado de zip deja legibles los nombres, tamaños y fechas, y sus contraseñas se pueden adivinar rápido. Un .bhive lo oculta todo y hace que cada intento sea lento.
create-weaker-7z = El cifrado de 7z no detecta bytes modificados, y sus contraseñas se adivinan más rápido. Un .bhive lo oculta todo y hace que cada intento sea lento.
create-use-bhive = Usar .bhive
inputs-add-files-title = Agregar archivos
inputs-add-folders-title = Agregar carpetas
inputs-label = Archivos y carpetas
inputs-list = Archivos de entrada
inputs-empty = Agrega archivos o carpetas, o suéltalos aquí.
inputs-remove = Quitar { $name }
convert-title = Convertir { $name }
convert = Convertir
create = Crear
create-instead = En su lugar, los archivos van a un nuevo archivo comprimido.
convert-source = Origen
create-save-as = Guardar como
create-level = Nivel
create-solid = Comprimir los archivos juntos: más pequeño, pero más lento para leer un solo archivo
create-threads-hint = Vacío usa la opción de la configuración; 0 es uno por núcleo.
create-password-hint = Déjala vacía para no cifrar.
create-zipcrypto = ZipCrypto (débil, para herramientas antiguas)
create-encrypt-names = Cifrar también los nombres de archivo
convert-who-can-open = Quién puede abrirlo
convert-keeps-ways-hint = El nuevo archivo comprimido se abre igual que { $name }. Puedes cambiarlo después en Quién puede abrirlo.
convert-new-ways = Nuevas formas de acceso, elegidas abajo
convert-decrypt = Escribir los elementos cifrados de { $name } sin contraseña
convert-or-password = O ponle una contraseña al nuevo archivo comprimido arriba.
convert-or-way = O dale una forma de acceso al nuevo archivo comprimido arriba.
convert-cant-encrypt = { $format } no se puede cifrar.
create-volumes = Dividir en volúmenes
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Un tamaño como 100m, 4g o 700MB. Vacío para un solo archivo.
create-volumes-none = Ninguno
create-exclude = Excluir
create-exclude-hint = Un patrón por línea, como *.tmp o node_modules.

job-adding-to = Agregando a { $name }
job-checking = Comprobando { $name }
job-updating = Actualizando { $name }

## Adding files to an archive.

edit-overwrite-ask = Preguntar cada vez
edit-overwrite-always = Reemplazar el elemento del archivo comprimido
edit-overwrite-newer = Reemplazarlo si el archivo es más reciente
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Conservar ambos y agregar el nuevo como “nombre (1)”
edit-overwrite-never = Omitir el archivo
add-no-inputs = Agrega archivos o carpetas para incluirlos.
add-password-names = Escribe la contraseña del archivo comprimido: sus nombres están cifrados.
add-password-new = Escribe una contraseña para los archivos nuevos o no los cifres.
add-names-encrypted-hint = Los nombres del archivo comprimido están cifrados, así que los archivos nuevos usan su contraseña.
add-unencrypted-hint = Los archivos nuevos se agregan sin cifrar, junto a los cifrados.
add-encrypt = Cifrar los archivos nuevos
add-title = Agregar a { $name }
add = Agregar
add-into = En la carpeta
add-into-hint = Una carpeta dentro del archivo comprimido; vacío para el nivel superior. Se crea si no existe.
add-into-top = El nivel superior del archivo comprimido
add-already-there = Si ya existe
add-already-there-hint = Cuando el archivo comprimido tiene un elemento con la ruta de un archivo.
add-method-hint = Para los archivos nuevos.
add-level-whole = Todo el archivo comprimido se vuelve a comprimir con este nivel.
add-level-own = El nivel del propio archivo comprimido, { $level }.
add-protection = Protección
add-protection-hint = Los archivos nuevos se cifran como el resto, y las mismas formas de acceso los abren. Para cambiar quién puede abrirlo, usa Quién puede abrirlo.
add-drops-signatures = { $count ->
    [one] Agregar cambia su contenido, así que se pierde su firma. Vuelve a firmarlo aquí.
   *[other] Agregar cambia su contenido, así que se pierden sus { $count } firmas. Vuelve a firmarlo aquí.
}
add-sign-hint = Firmar el archivo comprimido una vez agregados los archivos.

## Updating an archive from a folder.

update-title = Actualizar { $name } desde una carpeta
update-no-folder = Elige la carpeta desde la que actualizarlo.
update-nothing = No hay nada que actualizar: el archivo comprimido coincide con la carpeta.
update-new = Nuevo
update-changed = Modificado
update-unchanged = Sin cambios
update-gone = Eliminado
update-description = Los archivos nuevos se agregan y los modificados se reemplazan. El resto del archivo comprimido no se toca.
update = Actualizar
update-folder = Carpeta
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Sus archivos están en el archivo comprimido bajo { $path }/, como los guarda Agregar carpeta.
update-folder-placeholder = La carpeta en el disco
update-into-hint = La carpeta dentro del archivo comprimido a la que se agregó; vacío para el nivel superior.
update-changes = Cambios
update-remove = Quitar los archivos que ya no existen
update-content = Comparar el contenido (más lento)
update-content-hint = Un archivo cuyos bytes difieren se considera modificado.
update-time-hint = Un archivo cuyo tamaño o fecha de modificación difiere se considera modificado.
update-protection-hint = Los archivos nuevos se cifran como el resto, y las mismas formas de acceso los abren.
update-drops-signatures = { $count ->
    [one] Actualizar cambia su contenido, así que se pierde su firma. Vuelve a firmarlo aquí.
   *[other] Actualizar cambia su contenido, así que se pierden sus { $count } firmas. Vuelve a firmarlo aquí.
}
update-sign-hint = Firmar el archivo comprimido una vez actualizado.
update-plan = Qué cambiaría
update-checking = Comprobando { $name }…
update-more = { $count ->
    [one] { $count } cambio más
   *[other] { $count } cambios más
}

job-deleting-from = Eliminando de { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Cambiando el nombre de { $what } en { $name }

sign-again-deleting = Al eliminar se perdieron sus firmas. ¿Volver a firmarlo?
sign-again-renaming = Al cambiar el nombre se perdieron sus firmas. ¿Volver a firmarlo?
delete-cant-undo = Esta acción no se puede deshacer.
rename-question = ¿Cambiar el nombre de { $from } a { $to }?
rename-new-name = Nuevo nombre para { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } se modificó
changed-question = ¿Actualizarlo en { $name }?

## A program opened from an archive.

run-title = ¿Ejecutar { $name } desde { $archive }?
run-description = Los programas de archivos comprimidos pueden dañar tu equipo. Windows lo comprueba primero, como hace con una descarga.
run = Ejecutar

folders-list = Carpetas abiertas
folders-heading = Abiertos como carpetas
folders-copy-of = Una copia de { $archive }
folders-open-name = Abrir { $name }
folders-open-in-explorer = Abrir { $path } en el Explorador de archivos
folders-open = Abrir
folders-close-name = Cerrar { $name }
folders-close-hint = Cerrar: la carpeta desaparece
folders-closing-busy = Cerrando…
folders-offer-title = Abrir { $name } como carpeta
folders-offer-description = Windows puede mostrar archivos comprimidos como carpetas con su Sistema de archivos proyectado (Windows Projected File System), una característica opcional. ¿Quieres activarla? (Windows pide permiso).
folders-extract-instead = Extraer en su lugar
folders-turn-on = Activar
folders-offer-note = Extraer en su lugar pone una copia del archivo comprimido en la carpeta: ocupa espacio en disco, y Cerrar la quita.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Primero hay que reiniciar Windows
folders-no-projfs-restart = Su Sistema de archivos proyectado está activado y mostrará archivos comprimidos como carpetas cuando Windows se reinicie. En su lugar, BeeZip puede extraer una copia de { $name } en la carpeta.
folders-no-projfs-declined-title = No se activó el Sistema de archivos proyectado
folders-no-projfs-declined = Windows no obtuvo permiso para activarlo. En su lugar, BeeZip puede extraer una copia de { $name } en la carpeta.
folders-no-projfs-unsupported-title = Este Windows no puede mostrar archivos comprimidos como carpetas
folders-no-projfs-unsupported = Su Sistema de archivos proyectado no está disponible aquí. En su lugar, BeeZip puede extraer una copia de { $name } en la carpeta.
folders-no-projfs-failed-title = No se pudo usar el Sistema de archivos proyectado
folders-no-projfs-failed = En su lugar, BeeZip puede extraer una copia de { $name } en la carpeta.
folders-copy-note = La copia ocupa espacio en disco, y Cerrar la quita.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = el archivo comprimido
folders-move-title = Mover los archivos de { $name } a
folders-close-question = ¿Cerrar { $name }?
folders-keep = Conservar
folders-put = Guardar en el archivo
folders-move = Mover…
folders-your-files = Tus archivos
folders-more = y { $count } más
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Conservar lo guarda en “{ $folder }”, junto a la carpeta. Mover… lo guarda en la carpeta que elijas.
   *[other] Conservar los guarda en “{ $folder }”, junto a la carpeta. Mover… los guarda en la carpeta que elijas.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Guardar en el archivo lo guarda en { $archive } y quita de él lo que ya no está en la carpeta.
       *[other] Guardar en el archivo los guarda en { $archive } y quita de él lo que ya no está en la carpeta.
    }
   *[no] { $count ->
        [one] Guardar en el archivo lo guarda en { $archive }.
       *[other] Guardar en el archivo los guarda en { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Déjala vacía para no usar contraseña.
password-hide = Ocultar contraseña
password-show = Mostrar contraseña
password-suggest = Sugerir una
password-suggest-hint = Seis palabras aleatorias: unos 77 bits
password-cost = Dificultad para adivinarla
password-cost-standard = Estándar: alrededor de 0,3 s para abrirlo; necesita 1 GiB de memoria
password-cost-strong = Alta: alrededor de 1 s para abrirlo; necesita 2 GiB de memoria
filter-certificates = Certificados
filter-certificates-with-keys = Certificados con claves
recipients-pick-title = Cifrar para certificados
recipients-label = Personas y claves
recipients-hint = Cifra para la clave pública o el certificado de alguien: esa persona lo abre con su clave privada.
recipients-chips = Cifrado para
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… o age1pq1…, o el nombre de un contacto
recipients-input = Clave pública o contacto
recipients-add-contact = Agregar un contacto
recipients-add-contact-option = Agregar un contacto…
recipients-add-certificate = Agregar un certificado
recipients-add-certificate-option = Agregar un certificado…
certificate-file = Archivo de certificado…
protection-recovery-key = Crear una clave de recuperación: 48 dígitos que lo abren cuando todo lo demás falla, y que se muestran una sola vez
protection-this-pc = Permitir que este equipo lo abra, con una clave en su TPM que nunca sale de él
protection-pin = PIN para Este equipo
protection-pin-placeholder = Un PIN (opcional)
protection-pin-hint = El TPM protege el PIN contra intentos de adivinarlo. Sin PIN, cualquiera que inicie sesión en este equipo con tu cuenta puede abrirlo.
protection-security-key = Permitir que una llave de seguridad lo abra: Windows pide que la toques
protection-windows-hello = Permitir que Windows Hello lo abra: tu rostro, una huella digital o su PIN, solo en este equipo
sign-with-pick-title = Firmar con un archivo de certificado
sign-with = Firmar con
sign-with-hint = Una firma muestra quién lo hizo y que nada ha cambiado desde entonces.
sign-with-chips = Firmado con
sign-with-none = No hay claves de firma: crea una en Configuración
sign-with-dont = No firmar
sign-with-add = Agregar un firmante…

job-reading-who-can-open = Leyendo quién puede abrir { $name }
job-removing-way = Quitando una forma de acceso a { $name }
job-adding-ways = Agregando formas de acceso a { $name }
job-new-key = Creando una nueva clave para { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Crear una nueva clave
new-key-description = Todos los archivos se vuelven a cifrar con una nueva clave y se reconstruyen todas las formas de acceso, así que quien haya conservado la clave anterior no podrá abrir las versiones posteriores.
new-key-recipients = ¿Reconstruir las formas de acceso de estas personas? El archivo comprimido indica quiénes son, pero cualquiera que tuviera su clave podría haberlo cambiado: comprueba cada clave o certificado.
new-key-recipients-list = Destinatarios
new-key-recipient-own = { $way }, tu clave { $name }
new-key-recipient-contact = { $way }, tu contacto { $name }
new-key-certificate = Aquí solo se conoce el sujeto del certificado, tal como lo indica el archivo comprimido: compruébalo con su propietario antes de reconstruirlo.
new-key-password-hint = { $count ->
    [one] Vuelve a escribir su contraseña, o una nueva: la anterior no se puede recuperar. Déjala vacía para quitar la contraseña.
   *[other] Vuelve a escribir su contraseña, o una nueva: las anteriores no se pueden recuperar. Tiene { $count } contraseñas; la nueva clave tiene una. Déjala vacía para quitar la contraseña.
}
new-key-recovery-key = La clave de recuperación se reemplaza por una nueva, que se muestra una sola vez: la anterior deja de funcionar.
new-key-security-key = Cada llave de seguridad necesita que la toques.
new-key-windows-hello = Windows Hello te pide tu rostro, una huella digital o su PIN.
new-key-this-pc = Puede que Este equipo te pida su PIN.
new-key-keep-portable = Conserva al menos una forma de acceso que funcione en otro equipo.
who-remove-question = ¿Quitar { $way } de { $name }?
who-remove-body = Ya no abrirá el archivo comprimido. Alguien que lo abrió antes podría haber guardado su clave: una nueva clave le impide abrir las versiones posteriores.
remove = Quitar
who-title = Quién puede abrir { $name }
who-new-key-hint = Volver a cifrar todo con una nueva clave
who-new-key = Nueva clave…
who-add-to-archive = Agregar al archivo comprimido
who-add-way = Agregar una forma de acceso…
who-reading = Leyendo…
who-ways = Formas de acceso
who-your-key = (tu clave { $name })
who-contact = (contacto { $name })
who-this-pc-only = Solo en este equipo.
who-post-quantum = Poscuántica.
who-classic = Clásica: la computación cuántica podría abrirlo.
who-last-stays = Se conserva la última forma de acceso que funciona en otro equipo
who-resists-quantum = Resiste la computación cuántica: todas las formas de acceso son poscuánticas.
who-doesnt-resist-quantum = No resiste la computación cuántica: algunas formas de acceso usan claves clásicas.
who-removing-note = Quitar una forma de acceso no anula el acceso que ya dio: alguien que abrió el archivo comprimido antes podría haber guardado su clave. Una nueva clave le impide abrir las versiones posteriores.
who-add-password = Agregar una contraseña
who-add-password-hint = Déjala vacía para no agregar ninguna contraseña.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Usar una llave de seguridad o Windows Hello
unlock-use-this-pc = Usar Este equipo o tu certificado
unlock-use-certificate = Usar tu certificado
unlock-use-key = Usar tu clave
unlock-use-password = Usar la contraseña
unlock-use-recovery-key = Usar la clave de recuperación
unlock-note-security-key = Windows te pide que toques la llave, escribas un PIN o uses tu rostro.
unlock-note-pin = Puede que Windows te pida un PIN.
unlock-with-this-pc = Desbloquear con Este equipo
unlock-pin-warning = Windows bloquea el TPM durante unas horas tras varios PIN incorrectos. Si tienes dudas, ábrelo de otra forma.
unlock = Desbloquear
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: el archivo comprimido está cifrado.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Eso no lo abrió: { $reason }
unlock-failed = Eso no lo abrió. Vuelve a intentarlo o usa otra forma de acceso.
unlock-recovery-key-hint = 48 dígitos, en 8 grupos de 6.
unlock-here = En este equipo
unlock-elsewhere = Otras formas de acceso
unlock-not-here = { $way }: no disponible en este equipo
unlock-this-job = BeeZip usa lo que escribes solo para esta tarea y nunca lo guarda.

job-signing = Firmando { $name }
job-removing-signatures = Quitando las firmas de { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Clave de recuperación de BeeZip para { $name }
recovery-key-sheet-opens = Abre { $path } cuando fallan todas las demás formas de acceso.
recovery-key-sheet-keep-away = Cualquiera que la tenga puede abrir el archivo comprimido: guárdala en un lugar seguro, lejos del archivo comprimido.
recovery-key-sheet-keep = Cualquiera que la tenga puede abrir el archivo comprimido: guárdala en un lugar seguro.
recovery-key-copied = Copiada. Pégala en un lugar seguro antes de copiar otra cosa.
recovery-key-no-clipboard = No se pudo acceder al Portapapeles. Selecciona la clave y cópiala.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = Clave de recuperación de { $name }.txt
recovery-key-saved = Se guardó en { $path }. Guarda el archivo en otro lugar que no sea junto al archivo comprimido.
recovery-key-saving = Guardando la clave de recuperación
recovery-key-printed = Se envió a la impresora. Guarda la página en un lugar seguro.
recovery-key-title = Tu clave de recuperación
recovery-key-description = Abre { $name } cuando fallan todas las demás formas de acceso. BeeZip la muestra esta única vez y no la conserva.
recovery-key-copy = Copiar
recovery-key-save = Guardar…
recovery-key-print = Imprimir…
recovery-key-keep-hint = Cualquiera que la tenga puede abrir el archivo comprimido. Guárdala lejos del archivo comprimido: en papel o en un administrador de contraseñas.
recovery-key-noted = Ya la tengo anotada

## Signing a .bhive.

sign-title = Firmar { $name }
sign-description = Una firma muestra quién hizo su contenido y que nada ha cambiado desde entonces. Cambiar quién puede abrirlo conserva las firmas; cambiar sus archivos hace que se pierdan.
sign = Firmar
sign-its-signatures = Sus firmas
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Quitar la firma de { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Tus claves que ya lo firmaron: { $names }.

job-adding-contact = Agregando a { $name } a tus contactos

## A .bhive's signatures.

signature-status-valid = Válida
signature-status-changed = No coincide: el archivo comprimido cambió después de firmarse
signature-status-unknown-algorithm = No se pudo comprobar: un algoritmo que BeeZip no conoce
signature-status-not-checked = No se pudo comprobar
contact-added = { $name } es un contacto
contact-added-body = A partir de ahora, sus firmas muestran su nombre.
contact-adding = Agregando el contacto
contact-name = Nombre del contacto
contact-name-placeholder = Su nombre
contact-add = Agregar a contactos
signature-check-certificate = El sistema no confía en este certificado. Comprueba su huella digital, { $fingerprint }, con el firmante, por teléfono o en persona, antes de agregarlo.
signature-check-fingerprint = Comprueba la huella digital con el firmante, por teléfono o en persona, antes de agregarlo.
signatures-title = Firmas de { $name }
signature-signed-by = Firmado por
signature-certificate-for = Certificado para
signature-as-certificate-says = { $subject }, según el certificado
signature-status = Estado
signature-known = Conocido
signature-not-known = No: no es tu clave, ni la de un contacto, ni un certificado en el que confíe el sistema
signature-fingerprint = Huella digital
signature-certificate-fingerprint = Huella digital del certificado
signature-issued-by = Emitido por
signature-algorithm = Algoritmo
signature-algorithm-post-quantum = { $name }, poscuántico
signature-signed-at = Fecha de la firma
signature-claimed = { $time }, según el firmante: no demostrado
signature-note = Nota
# { $note } comes from the engine, in English.
signature-cant-add = No se puede agregar a tus contactos: { $note }.
signature-untrusted = El sistema no confía en este certificado. Comprueba la huella digital con el firmante antes de confiar en lo que firmó.
signature = Firma
signature-line-certificate-for = certificado para { $subject }
signature-details = Detalles…

job-adding-recovery-data = Agregando datos de recuperación a { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } parece dañado. Sus datos de recuperación pueden corregirlo.
damage-looks-because = { $name } parece dañado: { $message }. Sus datos de recuperación pueden corregirlo.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Lo que no pueden corregir se pierde: { $message }.
damage-reads-in-full = Todos los elementos se siguen pudiendo leer completos.
damage-uncovered = { $name } está dañado donde sus datos de recuperación no lo cubren.
damage-uncovered-because = { $name } está dañado donde sus datos de recuperación no lo cubren: { $message }.
damage = Daños
repair-button = Reparar…
damage-has-recovery-data = Tiene datos de recuperación, que pueden corregirlo.
recovery-remove-question = ¿Quitar los datos de recuperación de { $name }?
recovery-remove-body = BeeZip vuelve a escribir el archivo comprimido sin ellos, como al compactar. Después, Reparar no podrá corregir sus daños.
recovery-none = Ninguno
recovery-add-button = Agregar datos de recuperación…
recovery-remove-hint = Volver a escribir el archivo comprimido sin sus datos de recuperación
recovery-remove-button = Quitar…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Ahora { $mends }; { $before } → { $after }.
recovery-added = Se agregaron datos de recuperación a { $name }
recovery-add-title = Agregar datos de recuperación a { $name }
recovery-add-description = Los datos de recuperación permiten que Reparar reconstruya byte a byte las partes dañadas del archivo comprimido. Se agregan al final del archivo, así que no necesitan contraseña, conservan las firmas y no agregan ninguna versión.
recovery-adding = Agregando…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Ya tiene datos de recuperación: { $line }. Lo que agregues cubre todo el archivo comprimido; los que tiene se conservan hasta que se compacte.
recovery-amount = Cantidad
recovery-amount-hint = Una parte del tamaño del archivo comprimido. Más cantidad corrige más daños y aumenta el archivo en la misma medida.

## Repairing a damaged .bhive.

repair-no-file = Elige el archivo que escribir.
repair-same-file = Elige otro archivo o corrígelo en el mismo archivo.
repair-lost = { $count ->
    [one] { $count } parte tenía más daños de los que corrigen los datos de recuperación y se dejó como estaba: los archivos con bytes ahí no se pueden leer.
   *[other] { $count } partes tenían más daños de los que corrigen los datos de recuperación y se dejaron como estaban: los archivos con bytes ahí no se pueden leer.
}
repair-cut-short = Una edición se había interrumpido: el archivo comprimido corregido se recorta a la versión { $version }, la última completa ({ $before } → { $after }).
repair-nothing-mended = No se pudo corregir nada en { $name }.
repair-nothing-needed = Nada en { $name } necesitaba corrección.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Reconstrucción byte a byte: { $rebuilt }.
repair-mended-where-it-is = { $name } se corrigió en su ubicación.
repair-title = Reparar { $name }
repair-showing = Mostrando el archivo comprimido corregido
repair-open-it = Abrirlo
repair-mended-archive-label = El archivo comprimido corregido:
repair-description = BeeZip compara el archivo comprimido con sus datos de recuperación y reconstruye byte a byte lo que está dañado.
repair-repairing = Reparando…
repair = Reparar
repair-mended-archive = Archivo comprimido corregido
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Junto a él, como { $name }
repair-to-file = En otro archivo
repair-the-mended-archive = El archivo comprimido corregido
repair-in-place = Sobre { $name }, en el mismo archivo
repair-failing-disk = En un disco que falla, es más seguro un archivo nuevo en otro lugar.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Cancelado. Se quitaron los archivos que había empezado a escribir.
job-cancelled = Cancelado.
# A line in a job's copied log.
job-log-warning = Advertencia: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Se cambiaría { $count } elemento de { $name }
   *[other] Se cambiarían { $count } elementos de { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } archivo agregado
   *[other] { $count } archivos agregados
}
edit-replaced = { $count ->
    [one] { $count } elemento reemplazado
   *[other] { $count } elementos reemplazados
}
edit-removed = { $count ->
    [one] { $count } elemento quitado
   *[other] { $count } elementos quitados
}
edit-renamed = { $count ->
    [one] { $count } elemento con el nombre cambiado
   *[other] { $count } elementos con el nombre cambiado
}
# The last part was added files.
edit-done-to = { $parts } a { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } en { $name }
# The last part was removed entries.
edit-done-from = { $parts } de { $name }
edit-nothing = No cambió nada en { $name }
edit-unchanged = { $count ->
    [one] { $count } archivo sin cambios
   *[other] { $count } archivos sin cambios
}
edit-in-place = guardado en el mismo archivo
edit-copied = { $count ->
    [one] { $count } elemento copiado tal cual
   *[other] { $count } elementos copiados tal cual
}
edit-recompressed = { $count ->
    [one] { $count } elemento recomprimido
   *[other] { $count } elementos recomprimidos
}
edit-skipped = { $count ->
    [one] { $count } archivo omitido
   *[other] { $count } archivos omitidos
}
edit-unencrypted = { $count ->
    [one] { $count } archivo nuevo sin cifrar
   *[other] { $count } archivos nuevos sin cifrar
}
summary-volumes = { $count ->
    [one] { $count } volumen
   *[other] { $count } volúmenes
}
summary-extract-would = { $count ->
    [one] Se extraería { $count } elemento en { $dest }
   *[other] Se extraerían { $count } elementos en { $dest }
}
summary-skipped = { $count ->
    [one] { $count } omitido
   *[other] { $count } omitidos
}
summary-renamed = { $count } con el nombre cambiado
summary-extracted = { $count ->
    [one] Se extrajo { $count } archivo, { $size }, en { $dest }
   *[other] Se extrajeron { $count } archivos, { $size }, en { $dest }
}
summary-create-would = { $count ->
    [one] Se agregaría { $count } elemento
   *[other] Se agregarían { $count } elementos
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Se escribió { $what }: { $count } archivo, { $before } comprimidos a { $after } ({ $ratio })
   *[other] Se escribió { $what }: { $count } archivos, { $before } comprimidos a { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } elemento correcto ({ $size } leídos)
   *[other] Los { $count } elementos son correctos ({ $size } leídos)
}
summary-versions = { $count ->
    [one] { $count } versión
   *[other] { $count } versiones
}
summary-versions-cut-short = { $count ->
    [one] { $count } versión; la última edición se interrumpió
   *[other] { $count } versiones; la última edición se interrumpió
}
summary-compacted = { $count ->
    [one] Se compactó { $name } y se conservó { $count } versión
   *[other] Se compactó { $name } y se conservaron { $count } versiones
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Se agregaron datos de recuperación a { $name }: { $mends }
summary-convert-would = { $count ->
    [one] Se escribiría { $count } elemento
   *[other] Se escribirían { $count } elementos
}
summary-converted = { $count ->
    [one] Se escribió { $what }: { $count } archivo, { $before } a { $after }
   *[other] Se escribió { $what }: { $count } archivos, { $before } a { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; se omitió { $count } elemento que el formato no admite
   *[other] { $text }; se omitieron { $count } elementos que el formato no admite
}
summary-opened = Se abrió { $path }
summary-wrote = Se escribió { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } forma de acceso, poscuántica
       *[other] { $count } formas de acceso, todas poscuánticas
    }
    [some] { $count ->
        [one] { $count } forma de acceso, clásica
       *[other] { $count } formas de acceso, algunas clásicas
    }
   *[none] { $count ->
        [one] { $count } forma de acceso
       *[other] { $count } formas de acceso
    }
}
summary-signatures = { $count ->
    [0] Ahora no hay firmas
    [one] Ahora hay { $count } firma
   *[other] Ahora hay { $count } firmas
}
summary-folders = { $count ->
    [one] { $count } carpeta abierta
   *[other] { $count } carpetas abiertas
}
summary-projfs-on = Sistema de archivos proyectado de Windows: activado
summary-projfs-off = Sistema de archivos proyectado de Windows: desactivado
summary-projfs-restart_needed = Sistema de archivos proyectado de Windows: se activará cuando Windows se reinicie
summary-projfs-unsupported = Sistema de archivos proyectado de Windows: no disponible aquí
summary-enabled-on = Se activó el Sistema de archivos proyectado de Windows
summary-enabled-restart_needed = Se activó el Sistema de archivos proyectado de Windows: funcionará cuando Windows se reinicie
summary-enabled-declined = No se activó el Sistema de archivos proyectado de Windows: Windows no obtuvo permiso
summary-key-made = Se creó { $name } ({ $fingerprint })
summary-key-added = Se agregó { $name } ({ $fingerprint })
summary-key-deleted = Se eliminó { $name }
summary-key-exported = Se exportó la clave
summary-keys = { $count ->
    [one] { $count } clave
   *[other] { $count } claves
}
summary-certificates = { $count ->
    [one] { $count } certificado
   *[other] { $count } certificados
}
job-no-clipboard = No se pudo acceder al Portapapeles
job-no-clipboard-body = Selecciona el texto de la tarea y cópialo.
job-copy-hint = Copiar el título, el resultado y el registro de la tarea
job-copied = Copiado
job-progress-bytes = { $done } de { $total }
job-progress-entries = { $count ->
    [one] { $done } de { $count } elemento
   *[other] { $done } de { $count } elementos
}
job-progress-entries-done = { $count ->
    [one] { $count } elemento
   *[other] { $count } elementos
}
job-not-done = Sin terminar
job-hide-log = Ocultar el registro
job-log = Registro ({ $count })
job-show-report = Mostrar el informe
job-log-label = { $title }: registro
job-log-more = { $count ->
    [one] { $count } línea más: Copiar incluye todo el registro.
   *[other] { $count } líneas más: Copiar incluye todo el registro.
}
jobs-none = No hay tareas
jobs-finished = { $count ->
    [one] { $count } tarea terminada
   *[other] { $count } tareas terminadas
}
jobs-running = { $count ->
    [one] { $count } tarea en curso
   *[other] { $count } tareas en curso
}
jobs = Tareas
jobs-resize = Cambiar el tamaño del panel de tareas
jobs-clear = Borrar las terminadas
jobs-hide = Ocultar
jobs-show = Mostrar
jobs-list = Lista de tareas

## The report of an extraction that met unsafe entries.

report-title = Elementos que no se extrajeron tal como estaban guardados
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Omitidos ({ $count })
report-renamed = Con el nombre cambiado ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = pasó a ser
report-empty = El informe está vacío.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } No se escribió nada. Lo que no se puede corregir se pierde; al extraer se siguen obteniendo todos los archivos a los que no llegan los daños.
job-window-not-extracted = No se extrajo: cambió después de firmarse.
job-window-changed-title = { $name } cambió después de firmarse
job-window-dont-extract = No extraer
job-window-extract-anyway = Extraerlo de todos modos
job-window-changed-warning = Puede que lo que extraigas no sea lo que hizo el firmante.
job-window-already-there = { $name } ya existe
job-window-skip = Omitir
job-window-keep-both = Conservar ambos
job-window-replace = Reemplazar
job-window-add-to-it = Agregar al existente
job-window-add-to-it-hint = “Agregar al existente” agrega los archivos a él y pregunta por los que ya contiene.
job-window-keep-both-hint = “Conservar ambos” escribe { $name } junto a él.
# How long a job has left: "2 min left".
job-time-left = Tiempo restante: { $time }
job-window-open-folder = Abrir carpeta
job-window-skipped = Omitido: el archivo comprimido se dejó como estaba.
job-window-done = Listo
job-window-cancelled = Cancelado
job-window-failed = No se pudo completar: { $title }
job-window-some-failed = Listo, con errores en { $failed } de { $count }
# Which step runs: "2 of 3".
job-window-position = { $position } de { $count }
job-window-results = Resultados

## Password and overwrite prompts.

password-needed = Se necesita una contraseña
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” está cifrado.
password-this-job = BeeZip la usa solo para esta tarea y nunca la guarda.
overwrite-Replace = Reemplazar
overwrite-ReplaceAll = Reemplazar todo
overwrite-Skip = Omitir
overwrite-SkipAll = Omitir todo
overwrite-Rename = Conservar ambos
overwrite-already-in = { $name } ya está en { $archive }
overwrite-exists = Ya existe un archivo con este nombre
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “Reemplazar” pone el archivo nuevo en su lugar; “Conservar ambos” lo agrega con otro nombre, como “nombre (1).txt”.
overwrite-extracting-hint = “Conservar ambos” lo extrae con otro nombre, como “nombre (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = todos
bench-cell-all-threads = { $cell }, todos los subprocesos
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } subproceso
   *[other] { $cell }, { $count } subprocesos
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Velocidad mostrada
bench-compression-speed = Velocidad de compresión
bench-decompression-speed = Velocidad de descompresión
bench-codecs = Códecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 subproceso · ■ varios subprocesos · ◆ todos los subprocesos
bench-empty = Cada celda aparece aquí al terminar.
bench-axis-compression = Velocidad de compresión, MB/s (escala logarítmica)
bench-axis-decompression = Velocidad de descompresión, MB/s (escala logarítmica)
bench-axis-size = Tamaño tras la compresión (más pequeño, más arriba)
bench-tip-size = { $percent } del tamaño ({ $size })
bench-tip-compressing = Compresión: { $speed }, { $memory } de memoria
bench-tip-decompressing = Descompresión: { $speed }, { $memory } de memoria
bench-results = Resultados de la prueba de rendimiento
bench-codec = Códec
bench-compressing = Compresión
bench-decompressing = Descompresión
bench-memory-compressing = Memoria al comprimir
bench-memory-decompressing = Memoria al descomprimir
bench-time = Tiempo
# { $error } comes from the engine, in English.
bench-cell-failed = Error: { $error }
bench-grid-default = Los códecs y niveles habituales (unos 10 segundos)
bench-grid-full = Todos los códecs en todos los niveles (unos minutos)
bench-grid-threads = zstd y xz con 1, 4 y todos los subprocesos (64 MiB, alrededor de un minuto)
bench = Prueba de rendimiento
bench-pick-title = Prueba de rendimiento con un archivo
bench-description = Cada códec comprime y descomprime una muestra en memoria. No se escribe nada.
bench-sample = Muestra
bench-sample-own = La propia de BeeZip: 8 MiB de texto, JSON, código, tablas binarias y bytes aleatorios
bench-sample-file = Un archivo, leído en 16 fragmentos repartidos por todo él
bench-file = Archivo
bench-cells-label = Celdas
bench-cancelled = { $cells ->
    [one] Cancelada tras { $cells } celda, { $secs } s.
   *[other] Cancelada tras { $cells } celdas, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } celda en { $secs } s, con { $cpus } CPU lógicas.
   *[other] { $cells } celdas en { $secs } s, con { $cpus } CPU lógicas.
}
bench-failed = { $count ->
    [one] Falló { $count }.
   *[other] Fallaron { $count }.
}
bench-cell-of = Celda { $cell } de { $count }: { $current }
bench-preparing = Preparando la muestra…

## About BeeZip, and the update banner.

about-notices-failed = No se pudieron cargar los avisos. THIRD_PARTY_NOTICES.md está junto a BeeZip.exe.
about-loading = Cargando…
about-checking = Comprobando…
about-up-to-date = BeeZip { $version } es la versión más reciente.
about-available-download = BeeZip { $version } está disponible: el aviso bajo las pestañas lo descarga.
about-available-install = BeeZip { $version } está disponible: el aviso bajo las pestañas lo instala.
about-store = Microsoft Store mantiene actualizada esta copia de BeeZip.
about-check = Buscar actualizaciones
about-update-check = Búsqueda de actualizaciones
about-title = Acerca de BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, compilación { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, compilación { $profile }, commit { $commit }.
about-license = Con licencia MIT o Apache-2.0, a tu elección.
about-formats = Formatos
about-read = Lectura
about-encrypt = Cifrado
about-codecs = Códecs: { $codecs }. Todos los formatos se pueden dividir en volúmenes (“a.zip.001”…), y un archivo comprimido dividido se abre desde cualquiera de sus partes.
about-notices = Avisos de terceros
update-downloading-share = Descargando… { $share }
update-downloading = Descargando…
update-waiting = { $count ->
    [one] Esperando a que termine una tarea…
   *[other] Esperando a que terminen { $count } tareas…
}
update-installing = Instalando; BeeZip se reiniciará…
update-available = BeeZip { $version } está disponible.
update-whats-new = Novedades
update-download = Descargar
update-when-jobs-finish = Actualizar cuando terminen las tareas
update-and-restart = Actualizar y reiniciar

## Copy as CLI.

cli-no-clipboard = No se pudo acceder al Portapapeles. Selecciona la línea de arriba y cópiala.
cli-copy-hint = Copiar el comando beezip que hace lo mismo
cli-copy = Copiar como comando
cli-password-left-out = La contraseña no se incluye; el comando la pide.

## The preview pane.

preview-too-big = Esta imagen supera los 16 MiB y es demasiado grande para la vista previa. Extráela para abrirla.
preview-cancelled = Se canceló la vista previa.
preview-first-64k = Se muestran los primeros 64 KiB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Algunos bytes no eran UTF-8 y se muestran como �.
preview-load-more = Cargar más
preview-sha256-no-clipboard = Selecciona el SHA-256 y cópialo.
preview-copy-sha256 = Copiar el SHA-256
preview-copy-sha256-hint = Copiar el SHA-256 del archivo
preview-select = Selecciona un archivo para ver su vista previa.
preview-solid = Este archivo comprimido es sólido: la vista previa de un archivo descodifica todo lo guardado antes que él en su bloque, lo que puede tardar un rato.
preview-files = Vista previa de archivos

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Comandos
palette-placeholder = Escribe un comando o una acción…
palette-no-match = Ningún comando coincide.
# The list of what matches what was typed, for screen readers.
palette-matches = Sugerencias
form-no-arguments = Este comando no tiene argumentos.
form-choose = Elegir…
form-default = Predeterminado
form-one-per-line = Uno por línea

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (doble clic para el ancho predeterminado)
splitter-hint-height = { $label } (doble clic para el alto predeterminado)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Abre archivos comprimidos, poscuántica (age1pq1…)
key-kind-classic = Abre archivos comprimidos, clásica (age1…), para herramientas age antiguas
key-kind-signing = Firma archivos comprimidos (bzsig1…)
key-kind-short-post-quantum = Abre archivos comprimidos, poscuántica
key-kind-short-classic = Abre archivos comprimidos, clásica
key-kind-short-signing = Firma archivos comprimidos
key-kind-short-certificate = Certificado
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, emitido por { $issuer }
contact-certificate-self = { $who }, autofirmado
contact-certificate-until = { $text }, hasta { $day }
contact-certificate-expired = { $text }, expiró el { $day }
keys-sealed-windows = Windows guarda las claves privadas protegidas para tu cuenta, y nunca salen de este equipo a menos que hagas una copia de seguridad.
keys-sealed-macos = Las claves privadas se guardan en tu llavero de inicio de sesión y nunca salen de este Mac a menos que hagas una copia de seguridad.
keys-sealed-other = Las claves privadas se guardan en archivos que solo tú puedes leer, como hacen age y ssh con las suyas.
keys-no-clipboard-body = Haz clic en la ventana y vuelve a intentarlo.
keys-backup-title = Copia de seguridad de { $name }
keys-backup-description = Cualquiera que tenga esto puede abrir lo que abre la clave, o firmar como tú. Guárdalo sin conexión, en un lugar seguro.
keys-private-copied = Clave privada copiada
keys-certificate-copied = Certificado de { $name } copiado
keys-public-copied = Clave pública de { $name } copiada
keys-show-private-question = ¿Mostrar la clave privada de { $name }?
keys-show-private-body = { $signing ->
    [yes] Cualquiera que la tenga puede abrir lo que esta clave abre, o firmar como tú.
   *[no] Cualquiera que la tenga puede abrir lo que esta clave abre.
}
keys-show-it = Mostrarla
keys-delete-own-signing = Ya no podrás firmar con esta clave.
keys-delete-own = Los archivos comprimidos que solo abre esta clave ya no se podrán abrir.
keys-delete-contact = Los archivos comprimidos que crees ya no la ofrecerán.
keys-delete-question = ¿Eliminar { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }; se agregó el { $date }
# { $reason } comes from the system, in English.
keys-refused = Reconoce sus firmas, pero no se puede usar para cifrar archivos comprimidos: { $reason }
keys-copy-certificate = Copiar el certificado de { $name }
keys-copy-public = Copiar la clave pública de { $name }
keys-copy-certificate-hint = Copiar el certificado (PEM)
keys-copy-public-hint = Copiar la clave pública, para compartirla
keys-backup-hint = Mostrar la clave privada, para hacer una copia de seguridad
keys-backup = Copia de seguridad…
keys-delete-name = Eliminar { $name }
keys-ready = { $name } está lista
keys-ready-signing = Elígela en Firmar con.
keys-ready-share = Comparte su clave pública para que otros puedan cifrar para ti.
keys-make = Crear una clave
keys-name-placeholder = Un nombre, como Trabajo
keys-what-for = Para qué sirve
keys-make-button = Crear
keys-add = Agregar una clave o un certificado
filter-keys-certificates = Claves y certificados
keys-one-of-yours = { $name } es una de tus claves
keys-add-hint = Una clave pública (age1…, age1pq1…, bzsig1…) o el certificado de alguien (.cer, .crt, .der, .pem) pasa a ser un contacto; una clave privada pasa a ser tuya.
keys-whose = De quién es
keys-paste-instead = Pegar en su lugar
keys-key = Clave
keys-paste-placeholder = Pega aquí la clave o el certificado
keys-from-file = Desde un archivo…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Sirve para cifrar y para firmar
certificate-can-encrypt = Sirve para cifrar
certificate-can-sign = Sirve para firmar
certificate-cant = No se puede usar
certificate-key-software = su clave privada está aquí
certificate-key-smart-card = su clave privada está en una tarjeta inteligente
certificate-key-tpm = su clave privada está en el TPM
certificate-key-file = su clave privada está en un archivo
certificate-no-key = sin clave privada aquí
certificate-untrusted = el sistema no confía en él
certificate-expired = expirado
certificates-list-failed = No se pudieron listar los certificados: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Ningún certificado de Personal u Otras personas puede cifrar ni firmar.
certificates-none-macos = Ningún certificado de tu llavero puede cifrar ni firmar.
certificates-none-other = En Linux, los certificados vienen de archivos: elige uno en Personas y claves.
certificates-title = Certificados
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Emitido por { $issuer }, { $algorithm }, hasta { $date }
certificate-line-store = Emitido por { $issuer }, { $algorithm }, hasta { $date }, en { $store }
certificate-store-other-people = Otras personas
certificate-store-personal = Personal
certificate-cant-encrypt = No puede cifrar: { $reason }
keys-yours = Tus claves
# { $sealed } says where the private keys are kept.
keys-yours-description = Claves para las que se pueden cifrar archivos comprimidos y claves que los firman. { $sealed }
keys-list-failed = No se pudieron listar tus claves: { $error }
keys-none = Aún no hay claves.
keys-contacts = Contactos
keys-contacts-description = Las claves públicas y los certificados de otras personas, por nombre, para cifrar para ellas y reconocer sus firmas.
keys-no-contacts = Aún no hay contactos.
certificates-description = Los certificados del sistema que pueden cifrar o firmar archivos comprimidos.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = la ruta sale del destino con ..
skip-reason-outside-dest = fuera del destino
skip-reason-links-disabled = vínculos desactivados
skip-reason-link-outside = vínculo hacia fuera
skip-reason-link-target-missing = falta el destino del vínculo
skip-reason-invalid-path = ruta no válida
skip-reason-unsupported = no compatible
skip-reason-unreadable = ilegible
skip-reason-exists = ya existe
skip-reason-not-newer = no es más reciente
skip-reason-blocked = bloqueado
skip-reason-link-failed = no se pudo crear el vínculo
