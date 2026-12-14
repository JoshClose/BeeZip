<!--
BeeZip's Microsoft Store listing in Spanish (es), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Español

## ShortDescription

Abre, extrae y crea archivos comprimidos desde el menú contextual del Explorador de archivos o desde una aplicación de escritorio rápida: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, discos virtuales y decenas más, además del formato propio de BeeZip, .bhive, con cifrado, firmas y datos de recuperación. En 33 idiomas. Incluye la línea de comandos `beezip` y un servidor MCP para asistentes de IA.

## Description

BeeZip es un administrador de archivos comprimidos para Windows, en equipos con procesador Intel, AMD o ARM. Haz clic con el botón derecho en archivos del Explorador de archivos para extraerlos o comprimirlos, o abre archivos comprimidos en la propia ventana de BeeZip para ver su contenido, obtener una vista previa, extraerlos, editarlos y convertirlos.

El menú contextual del Explorador de archivos, en Windows 10 y 11

Abrir con BeeZip, Abrir como carpeta, Extraer aquí, Extraer en "a\", Extraer en…, Probar archivo comprimido, Agregar a "a.zip", Agregar a "a.bhive", Agregar a "a.7z", Agregar a "a.tar.zst" y Comprimir en…, en archivos y carpetas, uno o varios, además de Cerrar en un archivo comprimido que hayas abierto como carpeta. Extraer aquí es inteligente: un archivo comprimido que contiene más de un elemento se extrae en una carpeta con su nombre. Cada tarea tiene una pequeña ventana con su progreso, la contraseña cuando hace falta y qué hacer con los archivos que ya existen. Elige en Configuración qué elementos se muestran. Con el panel de vista previa del Explorador de archivos abierto, al seleccionar un archivo comprimido se ve su contenido.

Una aplicación de escritorio para archivos comprimidos grandes

Pestañas, una por archivo comprimido, con un árbol de carpetas, los elementos y una vista previa de texto, hexadecimal o imágenes. Un millón de elementos se listan sin pausas. Extrae todo o lo que selecciones, arrastra elementos al Explorador de archivos, abre un elemento en su aplicación y guarda tus cambios en el archivo comprimido. Edita directamente archivos zip, 7z, tar, cpio y ar, y actualiza un archivo comprimido desde una carpeta del disco: los archivos nuevos y modificados se incorporan. Probar, Información, Convertir y Prueba de rendimiento. Temas claro y oscuro. Abre un archivo comprimido como una carpeta que cualquier programa puede usar, y guarda tus cambios en él al cerrarla.

El formato propio de BeeZip: .bhive

Un .bhive se puede cifrar, nombres incluidos, con tantas formas de acceso como quieras: una contraseña, una clave de recuperación de 48 dígitos, la clave pública de otra persona, un certificado o una clave guardada en el TPM de este equipo. Se puede firmar, para mostrar quién lo hizo. Puede llevar datos de recuperación que corrigen daños. Al agregarle archivos solo se escribe lo que agregas, y cada edición se conserva como una versión. Cada archivo tiene un SHA-256, y un archivo que el archivo comprimido ya contiene se guarda una sola vez.

Formatos

Lee y escribe .bhive, zip (con AES-256), 7z (con AES-256 que oculta los nombres), tar, cpio, ar, CAB, ISO 9660, squashfs y DMG, y tar con gzip, bzip2, xz, Zstandard, LZ4, Brotli y más. Lee RAR 1.5 a 7, paquetes de Debian, RPM, LHA, UDF y XAR, imágenes WIM y ESD de Windows, instaladores MSI y sus revisiones, transformaciones y módulos de combinación, instaladores NSIS, archivos de ayuda CHM, discos virtuales (VHD, VHDX, VMDK, QCOW2, VDI) y los discos y sistemas de archivos que contienen (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Los archivos comprimidos divididos y autoextraíbles se abren desde cualquiera de sus partes. BeeZip lee todos estos formatos por sí mismo y no ejecuta ningún otro programa.

Prudente de forma predeterminada

Se rechazan las rutas que intentan salir de la carpeta en la que extraes, se quitan los archivos a medio escribir cuando se cancela una tarea, los archivos que descargas conservan la marca de la Web de Windows al extraerlos, y unos límites que puedes cambiar detienen los archivos comprimidos que se expanden de forma desproporcionada.

En tu idioma

La aplicación, el menú del Explorador de archivos y el panel de vista previa siguen el idioma de visualización de Windows, o el que elijas en Configuración: alemán, búlgaro, checo, chino (simplificado y tradicional), coreano, croata, danés, eslovaco, esloveno, español, estonio, finés, francés, griego, húngaro, inglés, italiano, japonés, letón, lituano, neerlandés, noruego, polaco, portugués (Brasil y Portugal), rumano, ruso, serbio, sueco, tailandés, turco y ucraniano. La línea de comandos sigue en inglés.

Para la línea de comandos y los asistentes de IA

`beezip` funciona en cualquier terminal: listar, extraer, crear, probar y convertir, con salida JSON para scripts. `beezip mcp` ofrece los mismos comandos a asistentes de IA como Claude, y solo escribe en las carpetas que permitas.

BeeZip es de código abierto, con la licencia MIT o la licencia Apache 2.0, a tu elección.

## Features

1. Extrae y comprime desde el menú contextual del Explorador de archivos, en Windows 10 y 11
2. Extraer aquí inteligente: una carpeta por archivo comprimido cuando contiene más de un elemento
3. Abre zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, discos virtuales y decenas más
4. Crea .bhive, zip y 7z con cifrado, y tar con gzip, xz, Zstandard y más
5. Una aplicación de escritorio con pestañas, árbol de carpetas, vistas previas y un millón de elementos sin pausas
6. Edita archivos .bhive, zip, 7z y tar: agrega, elimina y cambia el nombre de elementos directamente
7. Arrastra elementos al Explorador de archivos, o abre uno en su aplicación y guarda tus cambios
8. La línea de comandos `beezip` en cualquier terminal, con salida JSON para scripts
9. Un servidor MCP para asistentes de IA, limitado a las carpetas que permitas
10. Seguro de forma predeterminada: rechaza las rutas que escapan, conserva la marca de la Web y limpia las tareas canceladas
11. Temas claro y oscuro, una paleta de comandos y Copiar como comando en cada cuadro de diálogo
12. De código abierto, sin anuncios, sin cuentas y sin recopilar datos
13. Cifra un .bhive con una contraseña, claves públicas, certificados o el TPM de este equipo, y fírmalo
14. Datos de recuperación que corrigen un .bhive dañado, y una versión conservada por cada edición
15. Ve el contenido de un archivo comprimido en el panel de vista previa del Explorador de archivos
16. Abre un archivo comprimido como una carpeta que cualquier programa puede usar
17. En 33 idiomas, según el idioma de visualización de Windows o el que elijas en Configuración

## SearchTerms

- zip
- 7z
- rar
- descomprimir
- comprimir
- extraer
- compresor

## ReleaseNotes

BeeZip 1.0.0, la primera versión estable. Ahora en 33 idiomas y en equipos con procesador ARM. Los archivos comprimidos se abren como carpetas que cualquier programa puede usar, el panel de vista previa del Explorador de archivos muestra el contenido de un archivo comprimido, y un .bhive conserva cada edición como una versión y puede llevar datos de recuperación que corrigen daños.

## AdditionalLicenseTerms

BeeZip es de código abierto, con la licencia MIT o la licencia Apache 2.0, a tu elección. Código fuente y textos de las licencias: https://github.com/JoshClose/BeeZip
