# BeeZip's app, in European Portuguese (pt-PT).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (pt-PT): the words this translation uses throughout.
# archive → arquivo
# entry → entrada
# item (a file or folder, as Explorer counts them) → item (plural: itens)
# file → ficheiro
# folder → pasta
# extract → extrair (as Explorer's "Extrair tudo")
# compress → comprimir
# add → adicionar
# open → abrir
# test → testar
# convert → converter
# repair → reparar
# mend → corrigir (damage: "corrigir danos"); a mended archive is "corrigido"
# rebuild (damaged parts) → reconstruir
# damaged place → local danificado
# recovery data → dados de recuperação
# recovery key → chave de recuperação
# password → palavra-passe
# key → chave
# public key → chave pública
# private key → chave privada
# signing key → chave de assinatura
# contact → contacto
# certificate → certificado
# certificate's subject → requerente
# fingerprint → impressão digital
# signature / sign → assinatura / assinar
# signer → signatário
# encrypt / encrypted → encriptar / encriptado
# unlock → desbloquear
# way in → forma de acesso (plural: formas de acesso)
# post-quantum / classic → pós-quântico / clássico
# overwrite → substituir; replace → substituir
# skip → ignorar
# job → tarefa (job window → janela da tarefa)
# version → versão
# compact → compactar
# cut short (an edit) → interrompido
# cut back (to a version) → reverter
# in place → no próprio ficheiro
# damaged / damage → danificado / danos
# settings → definições (the window: Definições)
# preview → pré-visualização
# preview pane → painel de pré-visualização
# right-click menu → menu de contexto
# Explorer → Explorador de Ficheiros
# open as a folder → abrir como pasta
# put in archive → colocar no arquivo
# mark of the web → marca da Web
# volume (of a split archive) → volume
# split (archive) → dividido
# compression level → nível de compressão, nível
# solid → sólido
# tab → separador
# This PC → Este PC
# security key → chave de segurança
# Projected File System → Windows Projected File System (as Windows Features lists it)
# link → ligação (symbolic link → ligação simbólica; hard link → ligação fixa)
# delete → eliminar; rename → mudar o nome; save → guardar; download → transferir
# default → predefinição, predefinido
# command line → linha de comandos
# benchmark → teste de desempenho
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# Ctrl, Del, Backspace → Ctrl, Delete, Backspace (as Microsoft's pt-PT shortcuts write them)
# Address: the third person without "você" ("Abra", "Escolha", "o seu", "pedir-lhe"), as
# Windows in Portugal writes it. Progressive: "A extrair…", not the gerund.
# Spelling: the 1990 agreement, as Windows in Portugal follows it (atualizar, selecionar,
# ativar; contacto). Quotation marks: straight double "…" everywhere, as Microsoft's pt-PT
# style guide has them (the English's “…” too).

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = O BeeZip não o encontrou.
error-UnsupportedFormat = O BeeZip não consegue abrir este tipo de ficheiro.
error-UnsupportedOperation = O BeeZip não consegue fazer isso com este arquivo.
error-PasswordRequired = É necessária uma palavra-passe.
error-WrongPassword = A palavra-passe está incorreta.
error-Corrupt = O arquivo está danificado.
error-OutsideSandbox = Isso fica fora das pastas onde o BeeZip pode escrever aqui.
error-KeyRequired = Está encriptado e nada aqui o consegue abrir.
error-SignatureRequired = Não está assinado pelo signatário exigido.
error-Conflict = Já existe algo nesse local.
error-LimitExceeded = Ultrapassa um dos limites do BeeZip.
error-Cancelled = Cancelado.
error-BackendUnavailable = Algo de que o BeeZip precisa para isto não está disponível.
error-Io = Falha ao ler ou escrever um ficheiro.
error-Unsafe = Algumas entradas foram deixadas de fora: não era seguro extraí-las.
error-InvalidArgs = Foi pedido ao BeeZip algo que ele não consegue fazer.
error-Internal = Ocorreu um erro no BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } entrada danificada ({ $what })
   *[other] { $count } entradas danificadas ({ $what })
}
error-already-exists = `{ $path }` já existe
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } entrada insegura foi ignorada
   *[other] { $count } entradas inseguras foram ignoradas
}; { $files ->
    [one] { $files } ficheiro extraído para { $dest }
   *[other] { $files } ficheiros extraídos para { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = A entrada `{ $entry }` não foi extraída: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. O arquivo tem dados de recuperação, que podem corrigi-lo: { $command }
error-recovery-mends = { $error }. Está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} ({ $size }), e os dados de recuperação podem corrigi-lo: { $command }
error-recovery-mends-itself = { $error }. Está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} dos próprios dados de recuperação, e os dados de recuperação podem corrigi-lo: { $command }
error-recovery-too-much = { $error }. Está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} ({ $size }), o que é mais do que os dados de recuperação corrigem (até { $most } locais, ou { $run } seguidos), pelo que não o podem corrigir
error-recovery-too-much-itself = { $error }. Está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} dos próprios dados de recuperação, o que é mais do que os dados de recuperação corrigem (até { $most } locais, ou { $run } seguidos), pelo que não o podem corrigir
error-recovery-no-damage = { $error }. Os seus dados de recuperação não encontram danos no que abrangem, pelo que não podem corrigir isto

## The welcome screen, shown with no archive open.

welcome-drop-here = Largue ficheiros aqui
welcome-drop-to-open = Largue para abrir
welcome-intro = Largue um arquivo para ver o que contém, ou ficheiros e pastas para os comprimir num arquivo novo. O BeeZip lê zip, 7z, RAR, tar e ficheiros comprimidos, incluindo arquivos divididos.
welcome-open = Abrir arquivo…
welcome-open-as-folder = Abrir como pasta…
welcome-open-as-folder-title = Mostrar um arquivo como uma pasta que qualquer programa pode utilizar
welcome-new = Novo arquivo…
welcome-settings = Definições
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K lista todos os comandos.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Abrir arquivos com o BeeZip?
default-app-choose = Escolher o BeeZip…
default-app-not-now = Agora não
default-app-close = Fechar
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = O Windows permite escolher o BeeZip para cada tipo que utiliza, na página do BeeZip nas Definições.
default-app-windows-settings = O Windows permite escolher o BeeZip para cada tipo que utiliza, em Definições → Aplicações → Aplicações predefinidas.
default-app-other = O BeeZip passa a ser a aplicação para zip, 7z, tar e os outros arquivos que lê.
default-app-macos = O BeeZip passa a ser a aplicação para zip, 7z, tar e os outros arquivos que lê. O macOS pode pedir-lhe que confirme.
default-app-choosing = A escolher o BeeZip
default-app-another = Outra aplicação

opening-title = Abrir arquivos
opening-description = { $platform ->
    [windows] A aplicação com que o Explorador de Ficheiros abre cada tipo de arquivo.
    [macos] A aplicação com que o Finder abre cada tipo de arquivo.
   *[other] A aplicação com que o seu gestor de ficheiros abre cada tipo de arquivo.
}
opening-now = Atualmente
opening-checking = A verificar…
opening-check-failed = Não foi possível verificar: { $error }
opening-unknown = O sistema não indica que aplicação abre cada tipo.
opening-windows-asks = O Windows pergunta
opening-no-app = Nenhuma aplicação
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip da Microsoft Store
opening-copy-in = BeeZip em { $folder }
opening-another-copy = Outra cópia do BeeZip
opening-no-types = Ainda sem tipos
opening-not-installed = Esta cópia do BeeZip não está instalada, por isso não altera os tipos de ficheiro.
opening-default-apps = Aplicações predefinidas
opening-default-apps-title = A página do BeeZip nas Definições do Windows, onde o escolhe para cada tipo
opening-with-beezip = Abrir arquivos com o BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Definições
settings-description = As alterações são guardadas à medida que as faz.
settings-created-later = (criado quando alterar uma definição)
settings-open-config = Abrir config.toml
settings-opening-config = A abrir config.toml
settings-show-in-folder = Mostrar na pasta
settings-showing-config = A mostrar config.toml
settings-done = Concluído
settings-load-failed = Não foi possível ler as definições: { $error }
settings-config-broken = Não é possível utilizar o config.toml, por isso o BeeZip utiliza as predefinições até que seja corrigido. Alterar uma definição aqui corrige o ficheiro, se ainda for TOML válido.
settings-paths-none = Nenhuma

settings-appearance = Aspeto
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] Sistema segue o modo claro ou escuro do macOS.
    [linux] Sistema segue o modo claro ou escuro do sistema.
   *[windows] Sistema segue o modo claro ou escuro do Windows.
}
theme-system = Sistema
theme-light = Claro
theme-dark = Escuro

settings-language = Idioma
settings-language-system = { $platform ->
    [macos] Igual ao macOS ({ $name })
    [linux] Igual ao sistema ({ $name })
   *[windows] Igual ao Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] A aplicação, as janelas das tarefas, o menu do Explorador de Ficheiros e o painel de pré-visualização. A linha de comandos fica em inglês.
   *[other] A aplicação. A linha de comandos fica em inglês.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Traduzido pelo Claude (IA).
settings-language-correct = Sugerir uma correção
settings-language-pseudo = Pseudoidioma, para testes

settings-extracting = Extração
settings-extract-overwrite = Já existe um ficheiro
overwrite-ask = Perguntar
overwrite-always = Substituí-lo
overwrite-newer = Substituí-lo se a cópia do arquivo for mais recente
overwrite-rename = Manter ambos, mudando o nome do novo
overwrite-never = Manter o ficheiro existente
settings-links = Ligações
settings-links-hint = Se estiver desativado, as ligações simbólicas e fixas de um arquivo são ignoradas.
settings-links-check = Criar as ligações que um arquivo contém
settings-motw = Marca da Web
settings-motw-hint = { $platform ->
    [macos] O macOS verifica uma aplicação marcada como transferida da Internet antes de a abrir pela primeira vez.
   *[other] O Windows avisa antes de abrir ficheiros marcados como transferidos da Internet.
}
settings-motw-all = { $platform ->
    [macos] Mantê-la nos ficheiros extraídos, como faz o Utilitário de Arquivo
   *[other] Mantê-la nos ficheiros extraídos, como faz o Explorador de Ficheiros
}
settings-motw-none = Não a colocar
settings-names = Codificação dos nomes
settings-names-hint = Para nomes que um arquivo guarda como bytes: zips sem o sinalizador UTF-8 e tars. Cada separador pode escolher a sua.
settings-threads = Threads
settings-extract-threads-hint = Para zips e xz. 0 é um por núcleo; 1 utiliza um.

settings-editing = Edição
settings-editing-description = Adicionar ficheiros a um arquivo, a partir da caixa de diálogo Adicionar ou de beezip add.
settings-edit-overwrite = Já existe uma entrada

settings-creating = Criação
settings-create-threads-hint = 0 é um por núcleo.
settings-recovery = Dados de recuperação
settings-recovery-hint = Para novos arquivos .bhive, a partir de Novo arquivo e da linha de comandos: permite que Reparar reconstrua as partes danificadas byte a byte.
settings-codec = Codec de ficheiro único
settings-codec-hint = O que o beezip compress utiliza quando não é indicado nenhum codec.

settings-levels = Níveis de compressão
settings-levels-description = { $platform ->
    [windows] O nível com que o BeeZip comprime quando não é escolhido nenhum, como a partir do menu do Explorador de Ficheiros ou da linha de comandos. Novo arquivo e Adicionar ficheiros também começam nele. Mais baixo é mais rápido; mais alto cria ficheiros mais pequenos. Até mover um controlo de deslize, cada formato mantém a sua própria predefinição.
   *[other] O nível com que o BeeZip comprime quando não é escolhido nenhum, como a partir da linha de comandos. Novo arquivo e Adicionar ficheiros também começam nele. Mais baixo é mais rápido; mais alto cria ficheiros mais pequenos. Até mover um controlo de deslize, cada formato mantém a sua própria predefinição.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Para { $what }.
settings-levels-and = { $first }, e { $second }
settings-levels-files = ficheiros { $list }
settings-levels-streams = fluxos { $name }
settings-levels-archives = arquivos { $list }
settings-levels-default-of = A predefinição de { $name } é { $level }.
level-default = { $level } (predefinição)
level-reset = Repor a predefinição de { $name }
level-reset-all-title = Repor as predefinições
level-reset-title = Repor a predefinição, { $level }

settings-limits = Limites
settings-limits-description = O que trava bombas zip e arquivos descontrolados. Deixar um limite vazio repõe a sua predefinição.
settings-expansion = Expansão
settings-expansion-hint = O máximo que um arquivo pode crescer: o tamanho descomprimido a dividir pelo tamanho comprimido.
settings-entries = Entradas
settings-entries-hint = O número máximo de entradas que um arquivo pode conter.
settings-memory = Memória do descodificador
settings-memory-hint = Em MB, para cada descodificador.
settings-total = Tamanho total
settings-total-hint = O máximo que uma tarefa pode descomprimir, em bytes.
settings-unlimited = Ilimitado

settings-job-windows = Janelas das tarefas
settings-job-windows-description = O menu do Explorador de Ficheiros abre uma por cada clique: Extrair aqui, Testar arquivo, Adicionar a…
settings-when-done = Quando terminar
settings-close-when-done = Fechar a janela após um êxito em que nada foi ignorado nem mudou de nome

settings-store = Microsoft Store
settings-store-description = A Microsoft Store mantém esta cópia do BeeZip atualizada.
settings-store-local-cache = Estas definições estão na pasta do próprio pacote da Store, que o Windows remove quando o BeeZip é desinstalado.
settings-updates = Atualizações
settings-updates-description = O BeeZip pergunta ao GitHub qual é a versão mais recente. Uma atualização só é transferida e instalada quando clica nela.
settings-look-for-updates = Procurar atualizações
settings-updates-check = Quando o BeeZip é iniciado, no máximo uma vez por dia

settings-mcp = Servidor MCP
settings-mcp-description = Para o beezip mcp, que os assistentes de IA utilizam. As opções --root e --read-only têm prioridade sobre estas.
settings-mcp-roots = Pode escrever em
settings-mcp-roots-hint = Uma pasta por linha. Sem nenhuma, os assistentes podem ler arquivos, mas não escrevem nada.
settings-read-only = Só de leitura
settings-read-only-check = Oferecer apenas os comandos que não escrevem

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Menu do Explorador de Ficheiros
explorer-description = Os itens do BeeZip no menu de contexto do Explorador de Ficheiros, e o seu painel de pré-visualização, para a sua conta do Windows.
explorer-menu = Menu
explorer-checking = A verificar…
explorer-only-windows = O menu do Explorador de Ficheiros só existe no Windows.
explorer-check-failed = Não foi possível verificar o menu: { $error }
explorer-installed-top = Instalado: itens no nível superior
explorer-installed-submenu = Instalado: um submenu "BeeZip"
explorer-installed-modern-dev = Instalado: menu do Windows 11, como pacote de desenvolvimento
explorer-installed-modern = Instalado: menu do Windows 11
explorer-from-store = Fornecido pelo pacote da Microsoft Store
explorer-not-installed = Não instalado
explorer-other-store = O BeeZip da Microsoft Store também está instalado, por isso o Explorador de Ficheiros mostra dois menus do BeeZip. Desinstale um deles.
explorer-other-installer = O BeeZip do instalador ou uma cópia portátil também tem um menu, por isso o Explorador de Ficheiros mostra dois menus do BeeZip. Desinstale um deles ou remova o menu nas Definições dessa cópia.
explorer-install-question = Adicionar o BeeZip ao menu de contexto do Explorador de Ficheiros?
explorer-install = Instalar
explorer-repair-question = Registar novamente o menu do BeeZip no Explorador de Ficheiros? Isto corrige um menu que deixou de funcionar.
explorer-repair = Reparar
explorer-remove-question = Remover o BeeZip do menu de contexto do Explorador de Ficheiros? Estas definições ficam guardadas para quando o voltar a instalar.
explorer-remove = Remover
explorer-cancel = Cancelar
explorer-layout = Esquema
explorer-layout-modern-hint = O menu do próprio Windows 11 mostra sempre um submenu.
explorer-layout-hint = Se estiver desativado, cada item fica no nível superior do menu.
explorer-layout-check = Mostrar os itens num submenu "BeeZip"
explorer-items = Itens
explorer-items-hint = Os itens de arquivo só aparecem para arquivos.
explorer-preview = Painel de pré-visualização
explorer-preview-store-hint = O painel de pré-visualização do Explorador de Ficheiros (Alt+P) lista o conteúdo de um arquivo que selecione. O pacote da Microsoft Store tem sempre a sua pré-visualização, por isso, com esta opção desativada, o painel indica que as pré-visualizações estão desativadas.
explorer-preview-hint = O painel de pré-visualização do Explorador de Ficheiros (Alt+P) lista o conteúdo de um arquivo que selecione, mesmo quando outra aplicação abre esse tipo.
explorer-preview-check = Mostrar o conteúdo dos arquivos no painel de pré-visualização
explorer-preview-skipped = { $count ->
    [one] { $types } mantém a pré-visualização de outra aplicação.
   *[other] { $types } mantêm a pré-visualização de outra aplicação.
}
menu-item-open = Abrir com o BeeZip
menu-item-open-folder = Abrir como pasta
menu-item-extract-here = Extrair aqui
menu-item-extract-folder = Extrair para "a\"
menu-item-extract-to = Extrair para…
menu-item-test = Testar arquivo
menu-item-close-folder = Fechar (numa pasta aberta)
menu-item-add-zip = Adicionar a "a.zip"
menu-item-add-bhive = Adicionar a "a.bhive"
menu-item-add-7z = Adicionar a "a.7z"
menu-item-add-tar-zst = Adicionar a "a.tar.zst"
menu-item-compress-to = Comprimir para…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Abrir este arquivo com a palavra-passe precisa de { $need } GB de memória, mais de metade dos { $total } GB deste computador. Outros programas podem ficar mais lentos até terminar.
memory-question-ask = Utilizar tanta memória?
memory-use = Utilizar
memory-dont = Não abrir
update-store = A Microsoft Store mantém esta cópia do BeeZip atualizada.
update-not-built = Esta compilação do BeeZip não procura atualizações.
update-off = A procura de atualizações está desativada nas Definições.
update-portable = Uma cópia portátil do BeeZip não instala atualizações: transfira a nova versão a partir da faixa.
update-none = Não há nenhuma atualização para instalar: procure atualizações primeiro.
# { $error } is the updater's own message, in English.
update-download-failed = Não foi possível transferir a atualização para a versão { $version }: { $error }
update-install-failed = Não foi possível instalar a atualização para a versão { $version }: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } B
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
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
palette-current = atual

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automática: UTF-8 ou, se não for, a página de códigos do Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, EUA (437)
encoding-cp850 = DOS, Europa Ocidental (850)
encoding-cp852 = DOS, Europa Central (852)
encoding-cp866 = DOS, Cirílico (866)
encoding-cp932 = Japonês, Shift-JIS (932)
encoding-euc-jp = Japonês, EUC-JP
encoding-cp936 = Chinês Simplificado, GBK (936)
encoding-gb18030 = Chinês Simplificado, GB18030
encoding-cp950 = Chinês Tradicional, Big5 (950)
encoding-cp949 = Coreano (949)
encoding-cp874 = Tailandês (874)
encoding-cp1250 = Windows, Europa Central (1250)
encoding-cp1251 = Windows, Cirílico (1251)
encoding-cp1252 = Windows, Europa Ocidental (1252)
encoding-cp1253 = Windows, Grego (1253)
encoding-cp1254 = Windows, Turco (1254)
encoding-cp1255 = Windows, Hebraico (1255)
encoding-cp1256 = Windows, Árabe (1256)
encoding-cp1257 = Windows, Báltico (1257)
encoding-cp1258 = Windows, Vietnamita (1258)
encoding-koi8-r = Cirílico, KOI8-R
encoding-koi8-u = Cirílico, KOI8-U
encoding-iso-8859-1 = Latim-1 (ISO 8859-1)
encoding-iso-8859-2 = Latim-2 (ISO 8859-2)
encoding-iso-8859-5 = Cirílico (ISO 8859-5)
encoding-iso-8859-7 = Grego (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Não é possível ler { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] Há { $count } tarefa em curso. Cancelá-la e sair?
   *[other] Há { $count } tarefas em curso. Cancelá-las e sair?
}
close-guard-close-question = { $count ->
    [one] Há { $count } tarefa em curso. Cancelá-la e fechar?
   *[other] Há { $count } tarefas em curso. Cancelá-las e fechar?
}
close-guard-quit = Cancelar e sair
close-guard-close = Cancelar e fechar
close-guard-keep-working = Continuar a trabalhar

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = A ler { $name }
job-adding = A adicionar { $name }
job-deleting = A eliminar { $name }
job-exporting = A exportar { $name }
job-making = A criar { $name }

## Buttons many dialogs share.

dialog-done = Concluído
dialog-cancel = Cancelar
dialog-close = Fechar
dialog-browse = Procurar…
dialog-dismiss = Dispensar

## A tab's name encoding.

encoding-as-settings = Como nas definições
encoding-hint = Para nomes que um arquivo guarda como bytes: zips sem o sinalizador UTF-8 e tars. Escolha outra se os nomes parecerem errados.
encoding-title = Codificação dos nomes de { $name }
encoding-read-as = Ler os nomes como

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Desativado
recovery-amount-suggested = { $amount } (sugerido)
# { $run } is a size: "31.2 MiB".
recovery-mends = correção de até { $places ->
    [one] { $places } local danificado
   *[other] { $places } locais danificados
}, ou de { $run } seguidos
recovery-mends-each-part = correção de até { $places ->
    [one] { $places } local danificado
   *[other] { $places } locais danificados
}, ou de { $run } seguidos, em cada uma das suas { $parts } partes
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = A última edição não está abrangida: { $size } escritos por um BeeZip sem dados de recuperação.
recovery-no-damage = Nenhum dano no que os dados de recuperação abrangem.
recovery-damaged-own = Danificado em { $count ->
    [one] { $count } local
   *[other] { $count } locais
} dos próprios dados de recuperação
recovery-damaged = Danificado em { $count ->
    [one] { $count } local
   *[other] { $count } locais
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; os dados de recuperação podem corrigi-lo.
recovery-damage-too-much = { $where }: mais do que os dados de recuperação corrigem (até { $places ->
    [one] { $places } local
   *[other] { $places } locais
}, ou { $run } seguidos).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } bloco
   *[other] { $count } blocos
} dos próprios dados de recuperação
repair-places = { $count ->
    [one] { $count } local danificado
   *[other] { $count } locais danificados
} ({ $size })
repair-places-and-own = { $places } e { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } corrigido no próprio ficheiro: reconstrução de { $rebuilt }
repair-mended-into = { $name } corrigido para { $out }: reconstrução de { $rebuilt }
repair-couldnt-mend = Não foi possível corrigir { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } parte com mais danos do que os seus dados de recuperação corrigem ficou como estava
   *[other] { $count } partes com mais danos do que os seus dados de recuperação corrigem ficaram como estavam
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } revertido para a versão { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } revertido para a versão { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } não precisou de reparação: os seus dados de recuperação não encontram danos
repair-not-needed = { $name } não precisou de reparação

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Palavra-passe
slot-recovery-key = Chave de recuperação
slot-public-key = Chave pública
slot-post-quantum-key = Chave pública pós-quântica
slot-rsa-certificate = Certificado RSA
slot-ec-p256 = Certificado EC ou Este PC (P-256)
slot-ec-p384 = Certificado EC (P-384)
slot-security-key = Chave de segurança ou Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Este PC
way-security-key = Chave de segurança
way-ec-p256 = Certificado EC (P-256)

recipient-empty = Cole uma chave pública ou escreva o nome de um contacto.
recipient-private-key = Isso é uma chave privada: quem a tiver pode abrir o que ela abre. Cole antes a chave pública (age1…).
recipient-signing-key = Isso é uma chave de assinatura (bzsig1…): verifica assinaturas, e não é possível encriptar arquivos para ela.
recipient-unknown = Não é uma chave pública (age1… ou age1pq1…) nem o nome de um contacto.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (sua)

protection-only-here-this-pc = Este PC só o abre neste computador. Adicione também uma palavra-passe, uma chave de recuperação, uma chave de segurança ou a chave de alguém, para que possa ser aberto noutro local.
protection-only-here-hello = O Windows Hello só o abre neste computador. Adicione também uma palavra-passe, uma chave de recuperação, uma chave de segurança ou a chave de alguém, para que possa ser aberto noutro local.
protection-only-here-both = Este PC e o Windows Hello só o abrem neste computador. Adicione também uma palavra-passe, uma chave de recuperação, uma chave de segurança ou a chave de alguém, para que possa ser aberto noutro local.
protection-others-could-forge = Quem conseguir abrir isto também pode criar um arquivo que a sua palavra-passe abre.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Resiste a computadores quânticos: todas as formas de acesso são pós-quânticas.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Não resiste a computadores quânticos: { $names } utiliza chaves clássicas.
   *[other] Não resiste a computadores quânticos: { $names } utilizam chaves clássicas.
}

recovery-key-length = Uma chave de recuperação tem 48 dígitos; esta tem { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = O grupo { $group } ({ $digits }) tem um erro.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Cerca de { $bits } bits: muito fraca, adivinha-se num instante.
strength-weak = Cerca de { $bits } bits: fraca. Quatro ou mais palavras aleatórias são mais seguras.
strength-good = Cerca de { $bits } bits: boa.
strength-strong = Cerca de { $bits } bits: forte.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = A verificar o Windows Projected File System
folders-turning-on-projfs = A ativar o Windows Projected File System
folders-extracting-into = A extrair { $name } para uma pasta
folders-opening-as = A abrir { $name } como pasta
folders-opening = A abrir { $name }
folders-closing = A fechar { $name }
folders-pick-title = Abrir como pasta
folders-left-out-links = { $count ->
    [one] { $count } ligação
   *[other] { $count } ligações
}
folders-left-out-names = { $count ->
    [one] { $count } nome que o Windows não suporta
   *[other] { $count } nomes que o Windows não suporta
}
folders-left-out-unsafe = { $count ->
    [one] { $count } caminho inseguro
   *[other] { $count } caminhos inseguros
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } não aparece
   *[other] { $list } não aparecem
}
folders-open-already = Já estava aberto, em { $path }
folders-opened-copy = Uma cópia, extraída para { $path }; Fechar remove-a
folders-opened-in = Em { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } está aberto como cópia
folders-open-as-folder = { $name } está aberto como pasta
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] o ficheiro que adicionou
        [changed] o ficheiro que alterou
       *[both] o ficheiro que adicionou ou alterou
    }
   *[other] { $whose ->
        [added] os { $count } ficheiros que adicionou
        [changed] os { $count } ficheiros que alterou
       *[both] os { $count } ficheiros que adicionou ou alterou
    }
}
# { $subject } is the phrase above.
folders-added-put = O BeeZip colocou em { $archive } { $subject }
folders-added-moved = O BeeZip moveu para { $folder } { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = O BeeZip moveu para { $folder }, e não para { $archive }, { $subject }: { $why }
folders-added-deleted = O BeeZip eliminou { $subject }
folders-closed = Pasta { $name } fechada
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Pasta { $name } fechada. { $line }
folders-closed-unchanged = Pasta { $name } fechada, mas o arquivo não foi alterado
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Esta pasta tem { $count } ficheiro que adicionou. Fechar remove a pasta.
        [changed] Esta pasta tem { $count } ficheiro que alterou. Fechar remove a pasta.
       *[both] Esta pasta tem { $count } ficheiro que adicionou ou alterou. Fechar remove a pasta.
    }
   *[other] { $whose ->
        [added] Esta pasta tem { $count } ficheiros que adicionou. Fechar remove a pasta.
        [changed] Esta pasta tem { $count } ficheiros que alterou. Fechar remove a pasta.
       *[both] Esta pasta tem { $count } ficheiros que adicionou ou alterou. Fechar remove a pasta.
    }
}
folders-item-changed = { $name } (alterado)
folders-item-gone = { $name } (eliminado)
folders-close-title = Fechar uma pasta
folders-none-open = Nenhum arquivo está aberto como pasta.
# { $where } is a folder, or a list of them.
folders-cleaned-named = A pasta { $name } ficou aberta quando o BeeZip ou o Windows pararam pela última vez, e agora está fechada. Os ficheiros que adicionou ou alterou estão em { $where }.
folders-cleaned-several = { $count } pastas ficaram abertas quando o BeeZip ou o Windows pararam pela última vez, e agora estão fechadas. Os ficheiros que adicionou ou alterou estão em { $where }.
folders-cleaned-one = Uma pasta ficou aberta quando o BeeZip ou o Windows pararam pela última vez, e agora está fechada. Os ficheiros que adicionou ou alterou estão em { $where }.
folders-kept-title = Os ficheiros que adicionou ou alterou foram mantidos

job-extracting = A extrair { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = A extrair { $what } de { $name }
job-extracting-items-from = { $count ->
    [one] A extrair { $count } item de { $name }
   *[other] A extrair { $count } itens de { $name }
}
job-measuring = A medir { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Arrastar para fora
drag-changed-since-signed = Foi alterado depois de ser assinado, por isso os seus ficheiros não são arrastados: extraia-os daqui se ainda os quiser.
drag-too-big = Isso são { $size }, mais do que os { $cap } que um arrasto aceita: o Explorador de Ficheiros deixaria de responder até tudo estar extraído. Em vez disso, extraia-o daqui.

## Unlocking an encrypted archive.

unlock-kept = O BeeZip mantém este arquivo desbloqueado até que feche o separador e nunca guarda o que escrever.

job-opening = A abrir { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = A atualizar { $what } em { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Chave de assinatura do BeeZip (ML-DSA-65 e Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = um algoritmo que o BeeZip não conhece
# Whom a signature is from, inside the lines below.
signer-you = { $name } (a sua chave)
signer-expired = { $name }, cujo certificado expirou
signer-revoked = { $name }, cujo certificado foi revogado
signer-unknown = um signatário desconhecido
signer-own-key = { $name } (a sua chave de assinatura)
signer-certificate = { $subject } (certificado)
signatures-changed = Alterado depois de ser assinado
signatures-unchecked = { $count ->
    [one] Assinado, mas não foi possível verificar a assinatura
   *[other] Assinado, mas não foi possível verificar as assinaturas
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Assinado por { $signers }
signatures-signed-by-unchecked = Assinado por { $signers }; não foi possível verificar mais { $count }
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] A assinatura do arquivo também é removida. Depois, o BeeZip oferece-se para o assinar novamente com a sua chave { $keys }.
   *[other] As { $count } assinaturas do arquivo também são removidas. Depois, o BeeZip oferece-se para o assinar novamente com a sua chave { $keys }.
}
signatures-dropped = { $count ->
    [one] A assinatura do arquivo também é removida: só o signatário o pode voltar a assinar.
   *[other] As { $count } assinaturas do arquivo também são removidas: só os signatários o podem voltar a assinar.
}

keys-reading = A ler as suas chaves
certificates-reading = A ler os seus certificados
certificate-expired-warning = o certificado expirou, o que não o impede de abrir o arquivo
certificate-untrusted-warning = o sistema não confia no certificado, o que não o impede de abrir o arquivo

## Changing an archive.

edit-earlier-version = Uma versão anterior é só de leitura.
edit-reading = A ler o arquivo…
delete-question-one = Eliminar { $name } de { $archive }?
delete-question = { $count ->
    [one] Eliminar { $count } item de { $archive }?
   *[other] Eliminar { $count } itens de { $archive }?
}
rename-empty = Um nome não pode estar vazio.
rename-separator = Um nome não pode conter / nem \.
rename-dots = Um nome não pode ser { $name }.

## The Open dialog's file types.

filter-archives = Arquivos
filter-all-files = Todos os ficheiros

## The main window.

app-not-archive = { $name } não é um arquivo
app-not-archive-pack = O BeeZip pode comprimi-lo num arquivo novo: largue-o na janela.
app-open-title = Abrir arquivo
app-opening = A abrir
app-update-title = Atualizar a partir de uma pasta
app-recovery-data-title = Adicionar dados de recuperação
app-recovery-data-not-now = Não é possível adicionar dados de recuperação a { $name } agora.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Só um .bhive tem dados de recuperação; { $name } é um { $format }.
app-still-reading = { $name } ainda está a ser lido.
app-protection-title = Quem pode abrir isto
app-protection-earlier = { $name } é uma versão anterior: altere quem pode abrir o arquivo no separador do próprio arquivo.
app-protection-not-encrypted = { $name } não é um .bhive encriptado: não tem formas de acesso para alterar.
app-sign-title = Assinar
app-sign-not-now = Não é possível assinar { $name } agora.
app-sign-only-bhive = Só um .bhive pode ser assinado; { $name } é um { $format }.
app-drop-cant-edit = Não é possível editar { $name }: largue para comprimir os ficheiros num arquivo novo
app-drop-add = Largue para adicionar a { $name }
app-drop-open = Largue um arquivo para o abrir, ou ficheiros para os comprimir

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Delete

## The command palette's actions. { $name } is the open archive's name.

palette-open = Abrir arquivo…
palette-open-as-folder = Abrir um arquivo como pasta…
palette-new = Novo arquivo…
palette-extract = Extrair { $name }…
palette-test = Testar { $name }
palette-open-folder = Abrir { $name } como pasta
palette-add-files = Adicionar ficheiros a { $name }…
palette-add-folder = Adicionar uma pasta a { $name }…
palette-update = Atualizar { $name } a partir de uma pasta…
palette-rename = Mudar o nome em { $name }
palette-delete = Eliminar a seleção de { $name }
palette-convert = Converter { $name }…
palette-info = Informações sobre { $name }
palette-encoding = Codificação dos nomes de { $name }…
palette-protection = Quem pode abrir { $name }…
palette-sign = Assinar { $name }…
palette-recovery-data = Adicionar dados de recuperação a { $name }…
palette-repair = Reparar { $name }…
palette-close = Fechar { $name }
palette-bench = Testar o desempenho dos codecs…
palette-settings = Definições…
palette-about = Acerca do BeeZip

job-testing = A testar { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Adicionar ficheiros a { $name }
browser-pick-folder-title = Adicionar uma pasta a { $name }
browser-test-damaged = { $name } está danificado
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Todas as entradas continuam legíveis.
browser-test-ok = { $name } passou no teste
browser-test-checked = { $count ->
    [one] Verificada { $count } entrada, { $size }.
   *[other] Verificadas { $count } entradas, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Caminho
browser-up = Subir um nível
browser-up-title = Subir um nível (Backspace)
browser-listing-cancelled = A listagem foi cancelada.
browser-couldnt-open = Não foi possível abrir { $name }
browser-list-again = Listar novamente
browser-open-left = Abrir o que resta
browser-open-left-hint = Falta o final deste arquivo. O BeeZip ainda pode listar e extrair os ficheiros do que existe.
browser-opening = A abrir { $name }…
browser-extract-title = Extrair (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extrair { $count } item
   *[other] Extrair { $count } itens
}
browser-extract-all = Extrair tudo
browser-test-title = Testar a integridade do arquivo
browser-test = Testar
browser-open-folder = Abrir como pasta
browser-open-folder-title = Abrir como pasta: o Explorador de Ficheiros mostra os ficheiros do arquivo e qualquer programa os pode abrir
browser-info = Informações do arquivo
browser-add-files = Adicionar ficheiros…
browser-add-folder = Adicionar pasta…
browser-update = Atualizar a partir de pasta…
browser-rename = Mudar o nome
browser-rename-title = Mudar o nome (F2)
browser-delete = Eliminar
browser-delete-title = Eliminar (Delete)
browser-convert = Converter…
browser-convert-title = Converter para outro formato…
browser-sign = Assinar…
browser-sign-title = Assinar ou remover assinaturas…
browser-resize-tree = Redimensionar a árvore de pastas
browser-resize-preview = Redimensionar a pré-visualização
browser-items = { $count ->
    [one] { $count } item
   *[other] { $count } itens
}
browser-selected = { $count ->
    [one] { $count } selecionado
   *[other] { $count } selecionados
}
browser-version-of = Versão { $version } de { $versions }, só de leitura
browser-version = Versão { $version }, só de leitura
browser-cut-short = A última edição foi interrompida
browser-missing-volumes = Nem todos os volumes estão aqui
browser-short-volumes = Nem todos os volumes estão completos
browser-incomplete = Incompleto: a mostrar o que resta
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Não é possível editar: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, comprimido para { $packed }{ $encrypted ->
    [yes] , encriptado
   *[no] { "" }
}{ $solid ->
    [yes] , sólido
   *[no] { "" }
}

job-listing = A listar { $name }
job-compacting = A compactar { $name }
job-repairing = A reparar { $name }
job-reading-versions = A ler as versões de { $name }

## An archive's info.

info-reading = A ler…
info-format = Formato
info-version = Versão
# After the version: "3 of 5, read-only".
info-read-only = , só de leitura
info-levels = Níveis
info-entries = Entradas
info-entries-value = { $entries }: { $files ->
    [one] { $files } ficheiro
   *[other] { $files } ficheiros
}, { $dirs ->
    [one] { $dirs } pasta
   *[other] { $dirs } pastas
}, { $links ->
    [one] { $links } ligação
   *[other] { $links } ligações
}
info-size = Tamanho
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, comprimido para { $packed } ({ $ratio })
info-methods = Métodos
info-encryption = Encriptação
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nenhuma
info-encryption-some = Algumas entradas{ $names ->
    [yes] , incluindo os nomes
   *[no] { "" }
}
info-encryption-all = Todas as entradas{ $names ->
    [yes] , incluindo os nomes
   *[no] { "" }
}
info-solid = Sólido
info-solid-blocks = { $solid ->
    [yes] Sim
   *[no] Não
} ({ $count ->
    [one] { $count } bloco
   *[other] { $count } blocos
})
info-yes = Sim
info-no = Não
info-sfx = Autoextraível
info-volumes = Volumes
info-missing-volumes = Volumes em falta
info-missing-volumes-hint = Os ficheiros com alguns dos seus bytes nestes volumes não podem ser extraídos. Os restantes podem.
info-short-volumes = Volumes cortados
info-short-volumes-hint = Os ficheiros com alguns dos seus bytes depois do fim destes volumes não podem ser extraídos. Os restantes podem.
info-locked = Bloqueado
info-locked-value = Sim, contra alterações
info-recovery-record = Registo de recuperação
info-comment = Comentário
info-note = Nota

## A .bhive's versions, in its info.

versions-of = { $version } de { $versions }
versions-repair-question = Reparar { $name }?
versions-repair-body = Uma edição deste arquivo foi interrompida. O BeeZip reverte-o para a versão { $version }, a última completa, tal como estava antes dessa edição. O que a edição escreveu perde-se.
versions-repair-body-size = Uma edição deste arquivo foi interrompida. O BeeZip reverte-o para a versão { $version }, a última completa, tal como estava antes dessa edição. O que a edição escreveu ({ $size }) perde-se.
versions-repair = Reparar
versions-repair-button = Reparar…
versions-cut-short = Uma edição de { $name } foi interrompida.
versions-cut-short-shown = O BeeZip mostra a versão { $version }, a última completa. Os { $size } que a edição deixou depois dela podem ser removidos.
versions-cut-short-shown-earlier = O BeeZip mostra a versão { $version }, a última completa. Os { $size } que a edição deixou depois dela podem ser removidos. Abra o separador do próprio arquivo para o reparar.
versions-title = Versões
versions-description = Cada edição é acrescentada ao ficheiro e mantém a versão anterior, que pode ser aberta só de leitura até o arquivo ser compactado.
versions-written = Escrita em
versions-signed = Assinada
versions-open = Abrir
versions-current = (atual)
versions-not-recorded = Não registado
versions-shown-here = Mostrada aqui
versions-open-current = Abrir a versão atual
versions-open-version = Abrir a versão { $version }
versions-open-version-title = Abrir a versão { $version }, só de leitura, num separador
versions-earlier-use = As versões anteriores utilizam
versions-compact = Compactar…
compact-title = Compactar { $name }?
compact-description = O BeeZip volta a escrevê-lo sem o que só as versões anteriores utilizam. As versões que não mantiver deixam de poder ser abertas.
compact-description-size = O BeeZip volta a escrevê-lo sem o que só as versões anteriores utilizam ({ $size } se não mantiver nenhuma). As versões que não mantiver deixam de poder ser abertas.
compact = Compactar
compact-keep = Versões anteriores a manter
compact-keep-none = Fica apenas a versão atual.
compact-keep-some = { $count ->
    [one] Fica a versão atual, com a anterior.
   *[other] Fica a versão atual, com as { $count } anteriores.
}
compact-recovery-own = Manter os atuais: { $amount }
compact-recovery-none = Nenhuns, como agora
compact-recovery-off = Desativado: não incluir
compact-recovery-off-hint = O arquivo compactado fica sem dados de recuperação.
compact-recovery-own-hint = Um bloco para todo o arquivo compactado, com a mesma quantidade.

## The tab strip.

tabs-label = Arquivos abertos
tabs-open = Abrir
tabs-open-title = Abrir um arquivo (Ctrl+O)
tabs-new = Novo arquivo
tabs-new-title = Novo arquivo (Ctrl+N)
tabs-commands = Comandos
tabs-commands-title = Todos os comandos (Ctrl+K)

## The entry list's columns.

column-name = Nome
column-size = Tamanho
column-packed = Comprimido
column-modified = Modificado
column-method = Método
column-crc = CRC
column-encrypted = Encriptado
column-name-sort = Ordenar por nome
column-size-sort = Ordenar por tamanho
column-packed-sort = Ordenar por tamanho comprimido
column-modified-sort = Ordenar por data de modificação
column-method-sort = Ordenar por método
column-crc-sort = Ordenar por CRC
column-encrypted-sort = Ordenar por encriptação
# { $share } is a percentage: "36%".
entries-packed-share = { $share } do tamanho
entries-loading = A carregar

## The folder tree.

tree-label = Pastas
tree-open = Expandir { $name }
tree-close = Recolher { $name }
tree-failed = Não foi possível listar esta pasta.

job-planning = A planear { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Como nas definições: { $value }

## The extract dialog.

extract-title = Extrair { $name }
extract = Extrair
extract-to-title = Extrair para
extract-show-plan = Mostrar plano
extract-changed-since-signed = { $name } foi alterado depois de ser assinado: o que extrair pode não ser o que o signatário criou.
extract-anyway = Extrair mesmo assim
extract-destination = Destino
extract-smart = Para uma pasta com o nome do arquivo, se este contiver mais de um item
extract-all-entries = Todas as entradas
extract-selected-none = Entradas selecionadas (nenhuma selecionada)
extract-selected = Entradas selecionadas ({ $count })
extract-existing = Ficheiros existentes
extract-overwrite-ask = Perguntar sempre
extract-overwrite-always = Substituir
extract-overwrite-newer = Substituir se a cópia do arquivo for mais recente
extract-overwrite-rename = Manter ambos (mudar o nome do novo)
extract-overwrite-never = Ignorar
extract-password-hint = Apenas para entradas encriptadas.
extract-strip = Remover pastas
extract-strip-hint = Retirar este número de pastas iniciais de cada caminho.
extract-links = Criar ligações simbólicas que ficam dentro do destino
extract-plan-empty = Não seria extraído nada.
extract-plan = { $count ->
    [one] Seria escrita { $count } entrada:
   *[other] Seriam escritas { $count } entradas:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (ignorado: { $why })

job-converting = A converter { $name } para { $output }
job-creating = A criar { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Nenhum
level-name-fast = Rápido
level-name-balanced = Equilibrado
level-name-high = Alto
level-name-max = Máximo
level-note-none = Sem compressão
level-note-fast = zstd 3: o mais rápido
level-note-balanced = zstd 6: rápido e pequeno
level-note-high = LZMA2: mais pequeno, muito mais lento
level-note-max = LZMA2: o mais pequeno, o mais lento
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } é o mais rápido, { $max } o mais pequeno
# { $value } is a level, or a level's name.
create-default = Predefinição: { $value }.
create-default-configured = Predefinição: { $value }, das definições.
create-recovery-hint = Permite que Reparar reconstrua as partes danificadas do arquivo byte a byte.
create-recovery-hint-off = Permite que Reparar reconstrua as partes danificadas do arquivo byte a byte. Desativado por predefinição.
create-recovery-hint-configured = Permite que Reparar reconstrua as partes danificadas do arquivo byte a byte. Predefinição: { $amount }, das definições.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versão { $version })
convert-keep-ways = Manter quem o pode abrir
convert-keep-ways-count = { $count ->
    [one] Manter quem o pode abrir: { $count } forma de acesso
   *[other] Manter quem o pode abrir: as { $count } formas de acesso
}
create-no-inputs = Adicione ficheiros ou pastas para comprimir.
create-no-output = Escolha onde o guardar.
convert-drops-encryption-password = { $name } está encriptado: dê uma palavra-passe ao novo arquivo, ou escreva as entradas sem palavra-passe.
convert-drops-encryption-way = { $name } está encriptado: dê uma forma de acesso ao novo arquivo, ou escreva as entradas sem encriptação.
convert-drops-encryption-format = { $name } está encriptado e o formato { $format } não suporta encriptação: escreva as entradas sem palavra-passe ou escolha outro formato.
create-weaker-zip = A encriptação do zip deixa legíveis os nomes, tamanhos e datas, e as suas palavras-passe são rápidas de adivinhar. Um .bhive oculta tudo e torna cada tentativa lenta.
create-weaker-7z = A encriptação do 7z não deteta bytes alterados, e as suas palavras-passe são mais rápidas de adivinhar. Um .bhive oculta tudo e torna cada tentativa lenta.
create-use-bhive = Utilizar .bhive
inputs-add-files-title = Adicionar ficheiros
inputs-add-folders-title = Adicionar pastas
inputs-label = Ficheiros e pastas
inputs-list = Itens a incluir
inputs-empty = Adicione ficheiros ou pastas, ou largue-os aqui.
inputs-remove = Remover { $name }
convert-title = Converter { $name }
convert = Converter
create = Criar
create-instead = Em vez disso, os ficheiros vão para um arquivo novo.
convert-source = Origem
create-save-as = Guardar como
create-level = Nível
create-solid = Comprimir os ficheiros em conjunto: mais pequeno, mas mais lento a ler um ficheiro
create-threads-hint = Vazio utiliza a definição do ficheiro de configuração; 0 é um por núcleo.
create-password-hint = Deixe vazio para não encriptar.
create-zipcrypto = ZipCrypto (fraco, para ferramentas antigas)
create-encrypt-names = Encriptar também os nomes dos ficheiros
convert-who-can-open = Quem o pode abrir
convert-keeps-ways-hint = O novo arquivo abre-se da mesma forma que { $name }. Depois, pode alterar isso em Quem pode abrir isto.
convert-new-ways = Novas formas de acesso, escolhidas abaixo
convert-decrypt = Escrever as entradas encriptadas de { $name } sem palavra-passe
convert-or-password = Ou dê uma palavra-passe ao novo arquivo, acima.
convert-or-way = Ou dê uma forma de acesso ao novo arquivo, acima.
convert-cant-encrypt = O formato { $format } não suporta encriptação.
create-volumes = Dividir em volumes
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Um tamanho como 100m, 4g ou 700MB. Vazio para um só ficheiro.
create-volumes-none = Nenhum
create-exclude = Deixar de fora
create-exclude-hint = Um padrão por linha, como *.tmp ou node_modules.

job-adding-to = A adicionar a { $name }
job-checking = A verificar { $name }
job-updating = A atualizar { $name }

## Adding files to an archive.

edit-overwrite-ask = Perguntar sempre
edit-overwrite-always = Substituir a entrada do arquivo
edit-overwrite-newer = Substituí-la se o ficheiro for mais recente
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Manter ambos, adicionando o novo como "nome (1)"
edit-overwrite-never = Ignorar o ficheiro
add-no-inputs = Adicione ficheiros ou pastas para colocar nele.
add-password-names = Introduza a palavra-passe do arquivo: os nomes estão encriptados.
add-password-new = Introduza uma palavra-passe para os novos ficheiros, ou não os encripte.
add-names-encrypted-hint = Os nomes do arquivo estão encriptados, por isso os novos ficheiros recebem a palavra-passe dele.
add-unencrypted-hint = Os novos ficheiros entram sem encriptação, ao lado dos encriptados.
add-encrypt = Encriptar os novos ficheiros
add-title = Adicionar a { $name }
add = Adicionar
add-into = Na pasta
add-into-hint = Uma pasta dentro do arquivo; vazio para o nível superior. É criada se não existir.
add-into-top = O nível superior do arquivo
add-already-there = Já existe
add-already-there-hint = Quando o arquivo tem uma entrada com o caminho de um ficheiro.
add-method-hint = Para os novos ficheiros.
add-level-whole = Todo o arquivo é comprimido novamente com este nível.
add-level-own = O nível do próprio arquivo, { $level }.
add-protection = Proteção
add-protection-hint = Os novos ficheiros são encriptados como os restantes, e as mesmas formas de acesso abrem-nos. Para alterar quem o pode abrir, utilize Quem pode abrir isto.
add-drops-signatures = { $count ->
    [one] Adicionar altera o conteúdo, por isso a assinatura é removida. Volte a assiná-lo aqui.
   *[other] Adicionar altera o conteúdo, por isso as { $count } assinaturas são removidas. Volte a assiná-lo aqui.
}
add-sign-hint = Assinar o arquivo depois de os ficheiros entrarem.

## Updating an archive from a folder.

update-title = Atualizar { $name } a partir de uma pasta
update-no-folder = Escolha a pasta a partir da qual o atualizar.
update-nothing = Nada a atualizar: o arquivo corresponde à pasta.
update-new = Novo
update-changed = Alterado
update-unchanged = Inalterado
update-gone = Removido
update-description = Os ficheiros novos entram e os alterados são substituídos. O resto do arquivo não é tocado.
update = Atualizar
update-folder = Pasta
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Os ficheiros dela estão no arquivo em { $path }/, tal como Adicionar pasta os guarda.
update-folder-placeholder = A pasta no disco
update-into-hint = A pasta dentro do arquivo à qual foi adicionada; vazio para o nível superior.
update-changes = Alterações
update-remove = Retirar os ficheiros que foram removidos
update-content = Comparar conteúdos (mais lento)
update-content-hint = Um ficheiro cujos bytes diferem conta como alterado.
update-time-hint = Um ficheiro cujo tamanho ou data de modificação difere conta como alterado.
update-protection-hint = Os novos ficheiros são encriptados como os restantes, e as mesmas formas de acesso abrem-nos.
update-drops-signatures = { $count ->
    [one] Atualizar altera o conteúdo, por isso a assinatura é removida. Volte a assiná-lo aqui.
   *[other] Atualizar altera o conteúdo, por isso as { $count } assinaturas são removidas. Volte a assiná-lo aqui.
}
update-sign-hint = Assinar o arquivo depois de atualizado.
update-plan = O que mudaria
update-checking = A verificar { $name }…
update-more = { $count ->
    [one] mais { $count } alteração
   *[other] mais { $count } alterações
}

job-deleting-from = A eliminar de { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = A mudar o nome de { $what } em { $name }

sign-again-deleting = Eliminar removeu as assinaturas. Voltar a assiná-lo?
sign-again-renaming = Mudar o nome removeu as assinaturas. Voltar a assiná-lo?
delete-cant-undo = Esta ação não pode ser anulada.
rename-question = Mudar o nome de { $from } para { $to }?
rename-new-name = Novo nome para { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } foi alterado
changed-question = Atualizá-lo em { $name }?

## A program opened from an archive.

run-title = Executar { $name } a partir de { $archive }?
run-description = Os programas que vêm de arquivos podem danificar o computador. O Windows verifica-o primeiro, como faz com uma transferência.
run = Executar

folders-list = Pastas abertas
folders-heading = Abertos como pastas
folders-copy-of = Uma cópia de { $archive }
folders-open-name = Abrir { $name }
folders-open-in-explorer = Abrir { $path } no Explorador de Ficheiros
folders-open = Abrir
folders-close-name = Fechar { $name }
folders-close-hint = Fechar: a pasta desaparece
folders-closing-busy = A fechar…
folders-offer-title = Abrir { $name } como pasta
folders-offer-description = O Windows pode mostrar arquivos como pastas com o Windows Projected File System, uma funcionalidade opcional. Ativá-lo? (O Windows pede permissão.)
folders-extract-instead = Extrair em vez disso
folders-turn-on = Ativar
folders-offer-note = Extrair em vez disso coloca uma cópia do arquivo na pasta: ocupa espaço em disco, e Fechar remove-a.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = O Windows tem de reiniciar primeiro
folders-no-projfs-restart = O Windows Projected File System está ativado e mostra arquivos como pastas depois de o Windows reiniciar. Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-no-projfs-declined-title = O Windows Projected File System não foi ativado
folders-no-projfs-declined = O Windows não obteve permissão para o ativar. Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-no-projfs-unsupported-title = Este Windows não consegue mostrar arquivos como pastas
folders-no-projfs-unsupported = O Windows Projected File System não está disponível aqui. Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-no-projfs-failed-title = Não foi possível utilizar o Windows Projected File System
folders-no-projfs-failed = Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-copy-note = A cópia ocupa espaço em disco, e Fechar remove-a.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = o arquivo
folders-move-title = Mover os ficheiros de { $name } para
folders-close-question = Fechar { $name }?
folders-keep = Manter
folders-put = Colocar no arquivo
folders-move = Mover…
folders-your-files = Os seus ficheiros
folders-more = e mais { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Manter coloca-o em "{ $folder }", ao lado da pasta. Mover… coloca-o numa pasta à sua escolha.
   *[other] Manter coloca-os em "{ $folder }", ao lado da pasta. Mover… coloca-os numa pasta à sua escolha.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Colocar no arquivo atualiza { $archive } com o ficheiro e retira-lhe o que desapareceu da pasta.
       *[other] Colocar no arquivo atualiza { $archive } com os ficheiros e retira-lhe o que desapareceu da pasta.
    }
   *[no] { $count ->
        [one] Colocar no arquivo atualiza { $archive } com o ficheiro.
       *[other] Colocar no arquivo atualiza { $archive } com os ficheiros.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Deixe vazio para não ter palavra-passe.
password-hide = Ocultar palavra-passe
password-show = Mostrar palavra-passe
password-suggest = Sugerir uma
password-suggest-hint = Seis palavras aleatórias: cerca de 77 bits
password-cost = Custo das tentativas
password-cost-standard = Normal: cerca de 0,3 s para abrir, precisa de 1 GB de memória
password-cost-strong = Forte: cerca de 1 s para abrir, precisa de 2 GB de memória
filter-certificates = Certificados
filter-certificates-with-keys = Certificados com chaves
recipients-pick-title = Encriptar para certificados
recipients-label = Pessoas e chaves
recipients-hint = Encripte para a chave pública ou o certificado de alguém: essa pessoa abre-o com a chave privada dela.
recipients-chips = Encriptado para
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… ou age1pq1…, ou o nome de um contacto
recipients-input = Chave pública ou contacto
recipients-add-contact = Adicionar um contacto
recipients-add-contact-option = Adicionar um contacto…
recipients-add-certificate = Adicionar um certificado
recipients-add-certificate-option = Adicionar um certificado…
certificate-file = Ficheiro de certificado…
protection-recovery-key = Criar uma chave de recuperação: 48 dígitos que o abrem quando tudo o resto falha, mostrados uma única vez
protection-this-pc = Permitir que este PC o abra, com uma chave no TPM que nunca sai dele
protection-pin = PIN para Este PC
protection-pin-placeholder = Um PIN (opcional)
protection-pin-hint = O TPM protege um PIN contra tentativas de adivinhar. Sem PIN, qualquer pessoa com sessão iniciada neste PC na sua conta pode abri-lo.
protection-security-key = Permitir que uma chave de segurança o abra: o Windows pede um toque
protection-windows-hello = Permitir que o Windows Hello o abra: o seu rosto, uma impressão digital ou o PIN, apenas neste PC
sign-with-pick-title = Assinar com um ficheiro de certificado
sign-with = Assinar com
sign-with-hint = Uma assinatura mostra quem o criou e que nada nele mudou desde então.
sign-with-chips = Assinado com
sign-with-none = Sem chaves de assinatura: crie uma nas Definições
sign-with-dont = Não assinar
sign-with-add = Adicionar um signatário…

job-reading-who-can-open = A ler quem pode abrir { $name }
job-removing-way = A remover uma forma de acesso a { $name }
job-adding-ways = A adicionar formas de acesso a { $name }
job-new-key = A criar uma nova chave para { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Criar uma nova chave
new-key-description = Todos os ficheiros são selados novamente com uma nova chave e todas as formas de acesso são reconstruídas, para que quem tenha guardado a chave antiga não consiga abrir as versões posteriores.
new-key-recipients = Reconstruir as formas de acesso destas pessoas? O arquivo indica quem são, mas quem tinha a chave dele pode ter alterado isso: verifique cada chave ou certificado.
new-key-recipients-list = Destinatários
new-key-recipient-own = { $way }, a sua chave { $name }
new-key-recipient-contact = { $way }, o seu contacto { $name }
new-key-certificate = Aqui só se conhece o requerente do certificado, tal como o arquivo o indica: confirme com o titular antes de reconstruir esta forma de acesso.
new-key-password-hint = { $count ->
    [one] Introduza novamente a palavra-passe, ou uma nova: a antiga não pode ser lida. Deixe vazio para remover a palavra-passe.
   *[other] Introduza novamente a palavra-passe, ou uma nova: a antiga não pode ser lida. O arquivo tem { $count } palavras-passe; a nova chave tem uma. Deixe vazio para remover a palavra-passe.
}
new-key-recovery-key = A chave de recuperação é substituída por uma nova, mostrada uma única vez: a antiga deixa de funcionar.
new-key-security-key = Cada chave de segurança precisa de um toque.
new-key-windows-hello = O Windows Hello pede o seu rosto, uma impressão digital ou o PIN.
new-key-this-pc = Este PC pode pedir o PIN.
new-key-keep-portable = Mantenha pelo menos uma forma de acesso que funcione noutro computador.
who-remove-question = Remover { $way } de { $name }?
who-remove-body = Deixará de abrir o arquivo. Quem o abriu antes pode ter guardado a chave dele: uma nova chave exclui essas pessoas das versões posteriores.
remove = Remover
who-title = Quem pode abrir { $name }
who-new-key-hint = Selar tudo com uma nova chave
who-new-key = Nova chave…
who-add-to-archive = Adicionar ao arquivo
who-add-way = Adicionar uma forma de acesso…
who-reading = A ler…
who-ways = Formas de acesso
who-your-key = (a sua chave { $name })
who-contact = (contacto { $name })
who-this-pc-only = Só neste PC.
who-post-quantum = Pós-quântica.
who-classic = Clássica: um computador quântico poderia abri-lo.
who-last-stays = A última forma de acesso que funciona noutro computador tem de ficar
who-resists-quantum = Resiste a computadores quânticos: todas as formas de acesso são pós-quânticas.
who-doesnt-resist-quantum = Não resiste a computadores quânticos: algumas formas de acesso utilizam chaves clássicas.
who-removing-note = Remover uma forma de acesso não é revogá-la: quem abriu o arquivo antes pode ter guardado a chave dele. Uma nova chave exclui essas pessoas das versões posteriores.
who-add-password = Adicionar uma palavra-passe
who-add-password-hint = Deixe vazio para não adicionar nenhuma palavra-passe.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Utilizar uma chave de segurança ou o Windows Hello
unlock-use-this-pc = Utilizar Este PC ou o seu certificado
unlock-use-certificate = Utilizar o seu certificado
unlock-use-key = Utilizar a sua chave
unlock-use-password = Utilizar a palavra-passe
unlock-use-recovery-key = Utilizar a chave de recuperação
unlock-note-security-key = O Windows pede um toque, um PIN ou o seu rosto.
unlock-note-pin = O Windows pode pedir um PIN.
unlock-with-this-pc = Desbloquear com Este PC
unlock-pin-warning = O Windows bloqueia o TPM durante algumas horas depois de vários PINs errados. Se não tiver a certeza, abra-o de outra forma.
unlock = Desbloquear
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: o arquivo está encriptado.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Isso não o abriu: { $reason }
unlock-failed = Isso não o abriu. Tente novamente, ou com outra forma de acesso.
unlock-recovery-key-hint = 48 dígitos, em 8 grupos de 6.
unlock-here = Neste computador
unlock-elsewhere = Outras formas de acesso
unlock-not-here = { $way }: não está neste computador
unlock-this-job = O BeeZip utiliza o que escrever apenas para esta tarefa e nunca o guarda.

job-signing = A assinar { $name }
job-removing-signatures = A remover as assinaturas de { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Chave de recuperação do BeeZip para { $name }
recovery-key-sheet-opens = Abre { $path } quando todas as outras formas de acesso falham.
recovery-key-sheet-keep-away = Quem a tiver pode abrir o arquivo: guarde-a num local seguro, longe do arquivo.
recovery-key-sheet-keep = Quem a tiver pode abrir o arquivo: guarde-a num local seguro.
recovery-key-copied = Copiada. Cole-a num local seguro antes de copiar outra coisa.
recovery-key-no-clipboard = Não foi possível aceder à área de transferência. Selecione a chave e copie-a.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = Chave de recuperação de { $name }.txt
recovery-key-saved = Guardada em { $path }. Mantenha o ficheiro num local que não seja ao lado do arquivo.
recovery-key-saving = A guardar a chave de recuperação
recovery-key-printed = Enviada para a impressora. Guarde a página num local seguro.
recovery-key-title = A sua chave de recuperação
recovery-key-description = Abre { $name } quando todas as outras formas de acesso falham. O BeeZip mostra-a só desta vez e não a guarda.
recovery-key-copy = Copiar
recovery-key-save = Guardar…
recovery-key-print = Imprimir…
recovery-key-keep-hint = Quem a tiver pode abrir o arquivo. Guarde-a longe do arquivo: em papel ou num gestor de palavras-passe.
recovery-key-noted = Já a anotei

## Signing a .bhive.

sign-title = Assinar { $name }
sign-description = Uma assinatura mostra quem criou o conteúdo e que nada mudou desde então. Alterar quem o pode abrir mantém as assinaturas; alterar os ficheiros remove-as.
sign = Assinar
sign-its-signatures = Assinaturas do arquivo
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Remover a assinatura de { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = As suas chaves que já o assinaram: { $names }.

job-adding-contact = A adicionar { $name } aos seus contactos

## A .bhive's signatures.

signature-status-valid = Válida
signature-status-changed = Não corresponde: o arquivo foi alterado depois de ser assinado
signature-status-unknown-algorithm = Não foi possível verificar: um algoritmo que o BeeZip não conhece
signature-status-not-checked = Não foi possível verificar
contact-added = { $name } é um contacto
contact-added-body = As assinaturas desta pessoa mostram o nome dela a partir de agora.
contact-adding = A adicionar o contacto
contact-name = Nome do contacto
contact-name-placeholder = O nome da pessoa
contact-add = Adicionar aos contactos
signature-check-certificate = O sistema não confia neste certificado. Confirme a impressão digital, { $fingerprint }, com o signatário, por telefone ou pessoalmente, antes de o adicionar.
signature-check-fingerprint = Confirme a impressão digital com o signatário, por telefone ou pessoalmente, antes de o adicionar.
signatures-title = Assinaturas de { $name }
signature-signed-by = Assinado por
signature-certificate-for = Certificado para
signature-as-certificate-says = { $subject }, segundo o certificado
signature-status = Estado
signature-known = Conhecido
signature-not-known = Não: não é uma chave sua, de um contacto, nem um certificado em que o sistema confie
signature-fingerprint = Impressão digital
signature-certificate-fingerprint = Impressão digital do certificado
signature-issued-by = Emitido por
signature-algorithm = Algoritmo
signature-algorithm-post-quantum = { $name }, pós-quântico
signature-signed-at = Assinado em
signature-claimed = { $time }, segundo o signatário: não comprovado
signature-note = Nota
# { $note } comes from the engine, in English.
signature-cant-add = Não pode ser adicionado aos seus contactos: { $note }.
signature-untrusted = O sistema não confia neste certificado. Confirme a impressão digital com o signatário antes de confiar no que o signatário assinou.
signature = Assinatura
signature-line-certificate-for = certificado para { $subject }
signature-details = Detalhes…

job-adding-recovery-data = A adicionar dados de recuperação a { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } parece danificado. Os dados de recuperação podem corrigi-lo.
damage-looks-because = { $name } parece danificado: { $message }. Os dados de recuperação podem corrigi-lo.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = O que não for possível corrigir perde-se: { $message }.
damage-reads-in-full = Todas as entradas continuam legíveis por completo.
damage-uncovered = { $name } está danificado onde os dados de recuperação não o abrangem.
damage-uncovered-because = { $name } está danificado onde os dados de recuperação não o abrangem: { $message }.
damage = Danos
repair-button = Reparar…
damage-has-recovery-data = Tem dados de recuperação, que podem corrigi-lo.
recovery-remove-question = Remover os dados de recuperação de { $name }?
recovery-remove-body = O BeeZip volta a escrever o arquivo sem eles, como faz ao compactar. Depois, Reparar não pode corrigir danos no arquivo.
recovery-none = Nenhuns
recovery-add-button = Adicionar dados de recuperação…
recovery-remove-hint = Voltar a escrever o arquivo sem os dados de recuperação
recovery-remove-button = Remover…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Permite a { $mends }; { $before } → { $after }.
recovery-added = Dados de recuperação adicionados a { $name }
recovery-add-title = Adicionar dados de recuperação a { $name }
recovery-add-description = Os dados de recuperação permitem que Reparar reconstrua as partes danificadas do arquivo byte a byte. São adicionados no fim do ficheiro, por isso não precisam de palavra-passe, mantêm as assinaturas e não acrescentam nenhuma versão.
recovery-adding = A adicionar…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Já tem dados de recuperação: { $line }. O que adicionar abrange todo o arquivo; os que já tem ficam até o arquivo ser compactado.
recovery-amount = Quantidade
recovery-amount-hint = Uma parte do tamanho do arquivo. Uma quantidade maior corrige mais danos e acrescenta o mesmo ao ficheiro.

## Repairing a damaged .bhive.

repair-no-file = Escolha o ficheiro a escrever.
repair-same-file = Escolha outro ficheiro, ou corrija-o no próprio ficheiro.
repair-lost = { $count ->
    [one] { $count } parte tinha mais danos do que os dados de recuperação corrigem e ficou como estava: os ficheiros com bytes nela não podem ser lidos.
   *[other] { $count } partes tinham mais danos do que os dados de recuperação corrigem e ficaram como estavam: os ficheiros com bytes nelas não podem ser lidos.
}
repair-cut-short = Uma edição do arquivo tinha sido interrompida: o arquivo corrigido é revertido para a versão { $version }, a última completa ({ $before } → { $after }).
repair-nothing-mended = Não foi possível corrigir nada em { $name }.
repair-nothing-needed = Nada em { $name } precisava de correção.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = O BeeZip reconstruiu { $rebuilt }, byte a byte.
repair-mended-where-it-is = { $name } foi corrigido no próprio ficheiro.
repair-title = Reparar { $name }
repair-showing = A mostrar o arquivo corrigido
repair-open-it = Abri-lo
repair-mended-archive-label = O arquivo corrigido:
repair-description = O BeeZip verifica o arquivo com os dados de recuperação e reconstrói o que está danificado, byte a byte.
repair-repairing = A reparar…
repair = Reparar
repair-mended-archive = Arquivo corrigido
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Ao lado dele, como { $name }
repair-to-file = Noutro ficheiro
repair-the-mended-archive = O arquivo corrigido
repair-in-place = Sobre { $name }, no próprio ficheiro
repair-failing-disk = Num disco com falhas, um ficheiro novo noutro local é mais seguro.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Cancelado. Os ficheiros que tinha começado a escrever foram removidos.
job-cancelled = Cancelado.
# A line in a job's copied log.
job-log-warning = Aviso: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Alteraria { $count } entrada em { $name }
   *[other] Alteraria { $count } entradas em { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } ficheiro adicionado
   *[other] { $count } ficheiros adicionados
}
edit-replaced = { $count ->
    [one] { $count } entrada substituída
   *[other] { $count } entradas substituídas
}
edit-removed = { $count ->
    [one] { $count } entrada removida
   *[other] { $count } entradas removidas
}
edit-renamed = { $count ->
    [one] { $count } entrada com o nome mudado
   *[other] { $count } entradas com o nome mudado
}
# The last part was added files.
edit-done-to = { $parts } a { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } em { $name }
# The last part was removed entries.
edit-done-from = { $parts } de { $name }
edit-nothing = Nada foi alterado em { $name }
edit-unchanged = { $count ->
    [one] { $count } ficheiro inalterado
   *[other] { $count } ficheiros inalterados
}
edit-in-place = guardado no próprio ficheiro
edit-copied = { $count ->
    [one] { $count } entrada copiada tal como estava
   *[other] { $count } entradas copiadas tal como estavam
}
edit-recompressed = { $count ->
    [one] { $count } entrada comprimida novamente
   *[other] { $count } entradas comprimidas novamente
}
edit-skipped = { $count ->
    [one] { $count } ficheiro ignorado
   *[other] { $count } ficheiros ignorados
}
edit-unencrypted = { $count ->
    [one] { $count } ficheiro novo não encriptado
   *[other] { $count } ficheiros novos não encriptados
}
summary-volumes = { $count ->
    [one] { $count } volume
   *[other] { $count } volumes
}
summary-extract-would = { $count ->
    [one] Extrairia { $count } entrada para { $dest }
   *[other] Extrairia { $count } entradas para { $dest }
}
summary-skipped = { $count ->
    [one] { $count } ignorado
   *[other] { $count } ignorados
}
summary-renamed = { $count } com o nome mudado
summary-extracted = { $count ->
    [one] { $count } ficheiro extraído, { $size }, para { $dest }
   *[other] { $count } ficheiros extraídos, { $size }, para { $dest }
}
summary-create-would = { $count ->
    [one] Adicionaria { $count } entrada
   *[other] Adicionaria { $count } entradas
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Escrito em { $what }: { $count } ficheiro, { $before } comprimido para { $after } ({ $ratio })
   *[other] Escritos em { $what }: { $count } ficheiros, { $before } comprimidos para { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } entrada sem erros ({ $size } lidos)
   *[other] Todas as { $count } entradas sem erros ({ $size } lidos)
}
summary-versions = { $count ->
    [one] { $count } versão
   *[other] { $count } versões
}
summary-versions-cut-short = { $count ->
    [one] { $count } versão; a última edição foi interrompida
   *[other] { $count } versões; a última edição foi interrompida
}
summary-compacted = { $count ->
    [one] { $name } compactado, mantendo { $count } versão
   *[other] { $name } compactado, mantendo { $count } versões
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Dados de recuperação adicionados a { $name }: { $mends }
summary-convert-would = { $count ->
    [one] Escreveria { $count } entrada
   *[other] Escreveria { $count } entradas
}
summary-converted = { $count ->
    [one] Escrito em { $what }: { $count } ficheiro, de { $before } para { $after }
   *[other] Escritos em { $what }: { $count } ficheiros, de { $before } para { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } entrada que o formato não suporta ficou de fora
   *[other] { $text }; { $count } entradas que o formato não suporta ficaram de fora
}
summary-opened = Aberto: { $path }
summary-wrote = Escrito: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } forma de acesso, pós-quântica
       *[other] { $count } formas de acesso, todas pós-quânticas
    }
    [some] { $count ->
        [one] { $count } forma de acesso, clássica
       *[other] { $count } formas de acesso, algumas clássicas
    }
   *[none] { $count ->
        [one] { $count } forma de acesso
       *[other] { $count } formas de acesso
    }
}
summary-signatures = { $count ->
    [0] Agora sem assinaturas
    [one] Agora com { $count } assinatura
   *[other] Agora com { $count } assinaturas
}
summary-folders = { $count ->
    [one] { $count } pasta aberta
   *[other] { $count } pastas abertas
}
summary-projfs-on = Windows Projected File System: ativado
summary-projfs-off = Windows Projected File System: desativado
summary-projfs-restart_needed = Windows Projected File System: ativado depois de o Windows reiniciar
summary-projfs-unsupported = Windows Projected File System: não disponível aqui
summary-enabled-on = Windows Projected File System ativado
summary-enabled-restart_needed = Windows Projected File System ativado: funciona depois de o Windows reiniciar
summary-enabled-declined = O Windows Projected File System não foi ativado: o Windows não obteve permissão
summary-key-made = Chave criada: { $name } ({ $fingerprint })
summary-key-added = Adicionado: { $name } ({ $fingerprint })
summary-key-deleted = Eliminado: { $name }
summary-key-exported = Chave exportada
summary-keys = { $count ->
    [one] { $count } chave
   *[other] { $count } chaves
}
summary-certificates = { $count ->
    [one] { $count } certificado
   *[other] { $count } certificados
}
job-no-clipboard = Não foi possível aceder à área de transferência
job-no-clipboard-body = Em vez disso, selecione o texto da tarefa e copie-o.
job-copy-hint = Copiar o título, o resultado e o registo da tarefa
job-copied = Copiado
job-progress-bytes = { $done } de { $total }
job-progress-entries = { $count ->
    [one] { $done } de { $count } entrada
   *[other] { $done } de { $count } entradas
}
job-progress-entries-done = { $count ->
    [one] { $count } entrada
   *[other] { $count } entradas
}
job-not-done = Não concluída
job-hide-log = Ocultar registo
job-log = Registo ({ $count })
job-show-report = Mostrar relatório
job-log-label = { $title }: registo
job-log-more = { $count ->
    [one] Mais { $count } linha: Copiar copia o registo completo.
   *[other] Mais { $count } linhas: Copiar copia o registo completo.
}
jobs-none = Sem tarefas
jobs-finished = { $count ->
    [one] { $count } tarefa concluída
   *[other] { $count } tarefas concluídas
}
jobs-running = { $count ->
    [one] { $count } tarefa em curso
   *[other] { $count } tarefas em curso
}
jobs = Tarefas
jobs-resize = Redimensionar as tarefas
jobs-clear = Limpar concluídas
jobs-hide = Ocultar
jobs-show = Mostrar
jobs-list = Lista de tarefas

## The report of an extraction that met unsafe entries.

report-title = Entradas que não foram extraídas tal como estavam guardadas
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Ignoradas ({ $count })
report-renamed = Com o nome mudado ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = passou a ser
report-empty = O relatório está vazio.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Não foi escrito nada. O que não for possível corrigir perde-se; extrair continua a retirar todos os ficheiros que os danos não atingem.
job-window-not-extracted = Não extraído: foi alterado depois de ser assinado.
job-window-changed-title = { $name } foi alterado depois de ser assinado
job-window-dont-extract = Não extrair
job-window-extract-anyway = Extrair mesmo assim
job-window-changed-warning = O que extrair pode não ser o que o signatário criou.
job-window-already-there = { $name } já existe
job-window-skip = Ignorar
job-window-keep-both = Manter ambos
job-window-replace = Substituir
job-window-add-to-it = Adicionar a este
job-window-add-to-it-hint = "Adicionar a este" adiciona-lhe os ficheiros, perguntando sobre os que já tiver.
job-window-keep-both-hint = "Manter ambos" escreve { $name } ao lado dele.
# How long a job has left: "2 min left".
job-time-left = Faltam { $time }
job-window-open-folder = Abrir pasta
job-window-skipped = Ignorado: o arquivo ficou como estava.
job-window-done = Concluído
job-window-cancelled = Cancelado
job-window-failed = { $title }: falhou
job-window-some-failed = { $failed ->
    [one] Concluído, mas falhou { $failed } de { $count }
   *[other] Concluído, mas falharam { $failed } de { $count }
}
# Which step runs: "2 of 3".
job-window-position = { $position } de { $count }
job-window-results = Resultados

## Password and overwrite prompts.

password-needed = Palavra-passe necessária
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: "{ $name }" está encriptado.
password-this-job = O BeeZip utiliza-a apenas para esta tarefa e nunca a guarda.
overwrite-Replace = Substituir
overwrite-ReplaceAll = Substituir tudo
overwrite-Skip = Ignorar
overwrite-SkipAll = Ignorar tudo
overwrite-Rename = Manter ambos
overwrite-already-in = { $name } já existe em { $archive }
overwrite-exists = Já existe um ficheiro com este nome
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = "Substituir" coloca o novo ficheiro no lugar dele; "Manter ambos" adiciona-o com um nome novo, como "nome (1).txt".
overwrite-extracting-hint = "Manter ambos" extrai-o com um nome novo, como "nome (1).txt".

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = todos
bench-cell-all-threads = { $cell }, todos os threads
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } thread
   *[other] { $cell }, { $count } threads
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Velocidade mostrada
bench-compression-speed = Velocidade de compressão
bench-decompression-speed = Velocidade de descompressão
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 thread · ■ alguns threads · ◆ todos os threads
bench-empty = Cada célula aparece aqui quando terminar.
bench-axis-compression = Velocidade de compressão, MB/s (escala logarítmica)
bench-axis-decompression = Velocidade de descompressão, MB/s (escala logarítmica)
bench-axis-size = Tamanho após a compressão (mais pequeno fica mais acima)
bench-tip-size = { $percent } do tamanho ({ $size })
bench-tip-compressing = Compressão: { $speed }, { $memory } de memória
bench-tip-decompressing = Descompressão: { $speed }, { $memory } de memória
bench-results = Resultados do teste de desempenho
bench-codec = Codec
bench-compressing = Compressão
bench-decompressing = Descompressão
bench-memory-compressing = Memória na compressão
bench-memory-decompressing = Memória na descompressão
bench-time = Tempo
# { $error } comes from the engine, in English.
bench-cell-failed = Falhou: { $error }
bench-grid-default = Os codecs e níveis comuns (cerca de 10 segundos)
bench-grid-full = Todos os codecs em todos os níveis (alguns minutos)
bench-grid-threads = zstd e xz com 1, 4 e todos os threads (64 MB, cerca de um minuto)
bench = Teste de desempenho
bench-pick-title = Teste de desempenho com um ficheiro
bench-description = Cada codec comprime e descomprime uma amostra na memória. Não é escrito nada.
bench-sample = Amostra
bench-sample-own = A do BeeZip: 8 MB de texto, JSON, código, tabelas binárias e bytes aleatórios
bench-sample-file = Um ficheiro, lido em 16 fatias ao longo dele
bench-file = Ficheiro
bench-cells-label = Células
bench-cancelled = { $cells ->
    [one] Cancelado após { $cells } célula, { $secs } s.
   *[other] Cancelado após { $cells } células, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } célula em { $secs } s, em { $cpus } processadores lógicos.
   *[other] { $cells } células em { $secs } s, em { $cpus } processadores lógicos.
}
bench-failed = { $count ->
    [one] { $count } falhou.
   *[other] { $count } falharam.
}
bench-cell-of = Célula { $cell } de { $count }: { $current }
bench-preparing = A preparar a amostra…

## About BeeZip, and the update banner.

about-notices-failed = Não foi possível carregar os avisos. O THIRD_PARTY_NOTICES.md está junto ao BeeZip.exe.
about-loading = A carregar…
about-checking = A verificar…
about-up-to-date = O BeeZip { $version } é a versão mais recente.
about-available-download = O BeeZip { $version } está disponível: a faixa por baixo dos separadores transfere-o.
about-available-install = O BeeZip { $version } está disponível: a faixa por baixo dos separadores instala-o.
about-store = A Microsoft Store mantém esta cópia do BeeZip atualizada.
about-check = Procurar atualizações
about-update-check = Procura de atualizações
about-title = Acerca do BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, compilação { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, compilação { $profile }, commit { $commit }.
about-license = Licenciado sob MIT ou Apache-2.0, à sua escolha.
about-formats = Formatos
about-read = Ler
about-encrypt = Encriptar
about-codecs = Codecs: { $codecs }. Todos os formatos podem ser divididos em volumes ("a.zip.001"…), e um arquivo dividido abre-se a partir de qualquer uma das suas partes.
about-notices = Avisos de terceiros
update-downloading-share = A transferir… { $share }
update-downloading = A transferir…
update-waiting = { $count ->
    [one] A aguardar que uma tarefa termine…
   *[other] A aguardar que { $count } tarefas terminem…
}
update-installing = A instalar; o BeeZip reinicia…
update-available = O BeeZip { $version } está disponível.
update-whats-new = Novidades
update-download = Transferir
update-when-jobs-finish = Atualizar quando as tarefas terminarem
update-and-restart = Atualizar e reiniciar

## Copy as CLI.

cli-no-clipboard = Não foi possível aceder à área de transferência. Selecione a linha acima e copie-a.
cli-copy-hint = Copiar o comando beezip que faz o mesmo
cli-copy = Copiar como CLI
cli-password-left-out = A palavra-passe fica de fora; o comando pede-a.

## The preview pane.

preview-too-big = Esta imagem tem mais de 16 MB, o que é demasiado grande para pré-visualizar. Extraia-a para a abrir.
preview-cancelled = A pré-visualização foi cancelada.
preview-first-64k = A mostrar os primeiros 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Alguns bytes não eram UTF-8 e aparecem como �.
preview-load-more = Carregar mais
preview-sha256-no-clipboard = Em vez disso, selecione o SHA-256 e copie-o.
preview-copy-sha256 = Copiar o SHA-256
preview-copy-sha256-hint = Copiar o SHA-256 do ficheiro
preview-select = Selecione um ficheiro para o pré-visualizar.
preview-solid = Este arquivo é sólido: pré-visualizar um ficheiro descodifica tudo o que está guardado antes dele no mesmo bloco, o que pode demorar.
preview-files = Pré-visualizar ficheiros

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Comandos
palette-placeholder = Escreva um comando ou uma ação…
palette-no-match = Nenhum comando corresponde.
# The list of what matches what was typed, for screen readers.
palette-matches = Sugestões
form-no-arguments = Este comando não aceita argumentos.
form-choose = Escolher…
form-default = Predefinição
form-one-per-line = Um por linha

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (faça duplo clique para repor a largura predefinida)
splitter-hint-height = { $label } (faça duplo clique para repor a altura predefinida)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Abre arquivos, pós-quântica (age1pq1…)
key-kind-classic = Abre arquivos, clássica (age1…), para ferramentas age mais antigas
key-kind-signing = Assina arquivos (bzsig1…)
key-kind-short-post-quantum = Abre arquivos, pós-quântica
key-kind-short-classic = Abre arquivos, clássica
key-kind-short-signing = Assina arquivos
key-kind-short-certificate = Certificado
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, emitido por { $issuer }
contact-certificate-self = { $who }, autoassinado
contact-certificate-until = { $text }, válido até { $day }
contact-certificate-expired = { $text }, expirou em { $day }
keys-sealed-windows = As chaves privadas são mantidas seladas pelo Windows para a sua conta e nunca saem deste PC, a menos que faça uma cópia de segurança.
keys-sealed-macos = As chaves privadas são mantidas no seu porta-chaves de início de sessão e nunca saem deste Mac, a menos que faça uma cópia de segurança.
keys-sealed-other = As chaves privadas são mantidas em ficheiros que só a sua conta pode ler, tal como o age e o ssh guardam as deles.
keys-no-clipboard-body = Clique na janela e tente novamente.
keys-backup-title = Cópia de segurança de { $name }
keys-backup-description = Quem tiver isto pode abrir o que a chave abre, ou assinar em seu nome. Guarde-a offline, num local seguro.
keys-private-copied = Chave privada copiada
keys-certificate-copied = Certificado de { $name } copiado
keys-public-copied = Chave pública de { $name } copiada
keys-show-private-question = Mostrar a chave privada de { $name }?
keys-show-private-body = { $signing ->
    [yes] Quem a tiver pode abrir o que ela abre, ou assinar em seu nome.
   *[no] Quem a tiver pode abrir o que ela abre.
}
keys-show-it = Mostrá-la
keys-delete-own-signing = Deixará de poder assinar com esta chave.
keys-delete-own = Os arquivos que só esta chave abre deixam de poder ser abertos.
keys-delete-contact = Os arquivos que criar deixarão de o oferecer.
keys-delete-question = Eliminar { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, desde { $date }
# { $reason } comes from the system, in English.
keys-refused = Reconhece as assinaturas deste contacto; não é possível encriptar arquivos para ele: { $reason }
keys-copy-certificate = Copiar o certificado de { $name }
keys-copy-public = Copiar a chave pública de { $name }
keys-copy-certificate-hint = Copiar o certificado (PEM)
keys-copy-public-hint = Copiar a chave pública, para a partilhar
keys-backup-hint = Mostrar a chave privada, para uma cópia de segurança
keys-backup = Cópia de segurança…
keys-delete-name = Eliminar { $name }
keys-ready = A chave { $name } está pronta
keys-ready-signing = Escolha-a em Assinar com.
keys-ready-share = Partilhe a chave pública para que outras pessoas possam encriptar para si.
keys-make = Criar uma chave
keys-name-placeholder = Um nome, como Trabalho
keys-what-for = Para que serve
keys-make-button = Criar
keys-add = Adicionar uma chave ou um certificado
filter-keys-certificates = Chaves e certificados
keys-one-of-yours = { $name } é uma das suas chaves
keys-add-hint = Uma chave pública (age1…, age1pq1…, bzsig1…) ou o certificado de alguém (.cer, .crt, .der, .pem) torna-se um contacto; uma chave privada passa a ser sua.
keys-whose = De quem é
keys-paste-instead = Colar em vez disso
keys-key = Chave
keys-paste-placeholder = Cole aqui a chave ou o certificado
keys-from-file = De um ficheiro…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Serve para encriptar e assinar
certificate-can-encrypt = Serve para encriptar
certificate-can-sign = Serve para assinar
certificate-cant = Não pode ser utilizado
certificate-key-software = a chave privada está aqui
certificate-key-smart-card = a chave privada está num cartão inteligente
certificate-key-tpm = a chave privada está no TPM
certificate-key-file = a chave privada está num ficheiro
certificate-no-key = sem chave privada aqui
certificate-untrusted = o sistema não confia nele
certificate-expired = expirado
certificates-list-failed = Não foi possível listar os certificados: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Nenhum certificado em Pessoal ou Outras Pessoas pode encriptar ou assinar.
certificates-none-macos = Nenhum certificado no seu porta-chaves pode encriptar ou assinar.
certificates-none-other = No Linux, os certificados vêm de ficheiros: escolha um em Pessoas e chaves.
certificates-title = Certificados
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Emitido por { $issuer }, { $algorithm }, válido até { $date }
certificate-line-store = Emitido por { $issuer }, { $algorithm }, válido até { $date }, em { $store }
certificate-store-other-people = Outras Pessoas
certificate-store-personal = Pessoal
certificate-cant-encrypt = Não pode encriptar: { $reason }
keys-yours = As suas chaves
# { $sealed } says where the private keys are kept.
keys-yours-description = Chaves para as quais é possível encriptar arquivos, e chaves que os assinam. { $sealed }
keys-list-failed = Não foi possível listar as suas chaves: { $error }
keys-none = Ainda não há chaves.
keys-contacts = Contactos
keys-contacts-description = As chaves públicas e os certificados de outras pessoas, por nome, para encriptar para elas e reconhecer as suas assinaturas.
keys-no-contacts = Ainda não há contactos.
certificates-description = Os certificados do sistema que podem encriptar ou assinar arquivos.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = o caminho sai do destino com ".."
skip-reason-outside-dest = o caminho leva para fora do destino
skip-reason-links-disabled = ligações desativadas
skip-reason-link-outside = a ligação aponta para fora do destino
skip-reason-link-target-missing = falta o destino da ligação
skip-reason-invalid-path = caminho inválido
skip-reason-unsupported = não suportado
skip-reason-unreadable = ilegível
skip-reason-exists = já existe
skip-reason-not-newer = não é mais recente
skip-reason-blocked = bloqueado
skip-reason-link-failed = não foi possível criar a ligação
