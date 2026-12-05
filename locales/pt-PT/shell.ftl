# BeeZip in Explorer, in European Portuguese (pt-PT).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = Abrir com o BeeZip
menu-open-folder = { $count ->
    [one] Abrir como pasta
   *[other] Abrir como pastas
}
menu-extract-here = Extrair aqui
menu-extract-folder = Extrair para "{ $name }\"
menu-extract-each = Extrair cada um para a sua pasta
menu-extract-to = Extrair para…
menu-test = { $count ->
    [one] Testar arquivo
   *[other] Testar arquivos
}
menu-close = Fechar
# { $name } is the new archive's file name: "photos.zip".
menu-add = Adicionar a "{ $name }"
menu-compress-to = Comprimir para…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = Abra-o no BeeZip para ver o que contém.
preview-online-only = Este ficheiro está disponível apenas online. Abra-o para o transferir.
preview-turned-off = As pré-visualizações estão desativadas nas definições do BeeZip.
preview-names-encrypted = Os nomes estão encriptados. Abra-o no BeeZip e introduza a palavra-passe para ver o que contém.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Abri-lo demorou mais do que uma pré-visualização pode demorar. Abra-o no BeeZip para ver o que contém.
preview-reading = A ler…
preview-empty = Não contém nada.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = O BeeZip não consegue ler isto: { $message }
preview-internal = ocorreu um erro durante a leitura.
preview-stopped = { $seconds ->
    [one] A leitura parou ao fim de { $seconds } segundo. Abra-o no BeeZip para ver tudo.
   *[other] A leitura parou ao fim de { $seconds } segundos. Abra-o no BeeZip para ver tudo.
}

# The summary's labels, left of their values.
preview-label-contents = Conteúdo
preview-label-size = Tamanho
preview-label-packed = Comprimido
preview-label-method = Método
preview-label-encrypted = Encriptado
preview-label-versions = Versões
preview-label-signed = Assinado
preview-label-comment = Comentário

# The list's columns.
preview-column-name = Nome
preview-column-size = Tamanho

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Sim · verifique no BeeZip
preview-encrypted-all = Sim
preview-encrypted-some = Alguns ficheiros

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } ficheiro
   *[other] { $count } ficheiros
}
preview-folders = { $count ->
    [one] { $count } pasta
   *[other] { $count } pastas
}
preview-links = { $count ->
    [one] { $count } ligação
   *[other] { $count } ligações
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } em { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } até agora

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } em { $count } partes
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, sólido
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · última: { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = Arquivo BeeZip
type-zip = Arquivo ZIP
type-tar = Arquivo tar
type-7z = Arquivo 7z
type-rar = Arquivo RAR
type-cpio = Arquivo cpio
type-ar = Arquivo ar
type-deb = Pacote Debian
type-rpm = Pacote RPM
type-cab = Ficheiro Cabinet
type-lzh = Arquivo LHA
type-iso = Imagem ISO
type-squashfs = Imagem squashfs
type-dmg = Imagem de disco Apple
type-arj = Arquivo ARJ
type-ace = Arquivo ACE
type-zoo = Arquivo ZOO
type-arc = Arquivo ARC
type-pkg = Pacote macOS
type-xar = Arquivo XAR
type-wim = Imagem WIM
type-chm = Ficheiro de ajuda CHM
type-msi = Pacote do Windows Installer
type-nsis = Instalador NSIS
type-vhdx = Imagem de disco VHDX
type-vhd = Imagem de disco VHD
type-vmdk = Imagem de disco VMDK
type-qcow2 = Imagem de disco QCOW2
type-vdi = Imagem de disco VDI
type-fat = Imagem FAT
type-ntfs = Imagem NTFS
type-ext = Imagem ext2/3/4
type-hfs = Imagem HFS+
type-apfs = Imagem APFS
type-cramfs = Imagem CramFS
type-gpt = Imagem de disco GPT
type-mbr = Imagem de disco MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Ficheiro comprimido
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = Ficheiro comprimido { $codec }
# The first part of a split archive (.001).
type-split = Arquivo dividido, primeira parte
