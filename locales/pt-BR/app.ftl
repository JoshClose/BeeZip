# BeeZip's app, in Brazilian Portuguese (pt-BR).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (pt-BR): the words this translation uses throughout.
# archive → arquivo compactado
# entry → item (plural itens)
# item → item
# file → arquivo
# folder → pasta
# extract → extrair (extract to → extrair para; Explorer's Extract all → Extrair Tudo)
# compress → compactar (compression → compactação; decompress → descompactar)
# compact (a .bhive, dropping earlier versions) → condensar
# add → adicionar
# open → abrir
# test → testar (a test → um teste)
# check → verificar
# convert → converter
# repair → reparar
# mend → corrigir
# recovery data → dados de recuperação
# recovery key → chave de recuperação
# password → senha
# key → chave (security key → chave de segurança)
# public key → chave pública (private key → chave privada; signing key → chave de assinatura)
# contact → contato
# certificate → certificado
# signature / sign → assinatura / assinar (signer → signatário)
# encrypt / encrypted → criptografar / criptografado
# unlock → desbloquear
# way in → forma de acesso
# overwrite → substituir
# replace → substituir
# skip → ignorar
# delete → excluir
# remove → remover
# rename → renomear
# job → tarefa (job window → janela de tarefa)
# version → versão
# damaged → danificado (damaged place → local danificado)
# settings → configurações (Windows' Settings → Configurações)
# preview → visualização
# preview pane → painel de visualização
# right-click menu → menu de contexto
# Explorer → Explorador de Arquivos
# open as a folder → abrir como pasta
# mark of the web → marca da Web (the Downloaded mark setting → marca de download)
# tab → guia
# drop / drag → soltar / arrastar
# This PC → Este Computador
# level → nível
# solid → sólido
# link → link (symbolic link → link simbólico; hard link → link físico)
# thread → thread
# benchmark → teste de desempenho
# fingerprint → impressão digital
# recipient → destinatário
# command palette → paleta de comandos
# sizes → B, KB, MB, GB, TB, PB, as Explorer shows them

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = O BeeZip não conseguiu encontrá-lo.
error-UnsupportedFormat = O BeeZip não consegue abrir este tipo de arquivo.
error-UnsupportedOperation = O BeeZip não consegue fazer isso com este arquivo compactado.
error-PasswordRequired = É necessária uma senha.
error-WrongPassword = A senha está incorreta.
error-Corrupt = O arquivo compactado está danificado.
error-OutsideSandbox = Isso está fora das pastas em que o BeeZip pode gravar aqui.
error-KeyRequired = Ele está criptografado, e nada aqui consegue abri-lo.
error-SignatureRequired = Ele não está assinado pelo signatário exigido.
error-Conflict = Já existe algo ali.
error-LimitExceeded = Isso ultrapassa um dos limites do BeeZip.
error-Cancelled = Cancelado.
error-BackendUnavailable = Algo de que o BeeZip precisa para isso não está disponível.
error-Io = Falha ao ler ou gravar um arquivo.
error-Unsafe = Alguns itens foram deixados de fora: extraí-los não era seguro.
error-InvalidArgs = Pediram ao BeeZip algo que ele não consegue fazer.
error-Internal = Algo deu errado no BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } item danificado ({ $what })
   *[other] { $count } itens danificados ({ $what })
}
error-already-exists = `{ $path }` já existe
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } item inseguro foi ignorado
   *[other] { $count } itens inseguros foram ignorados
}; { $files ->
    [0] { $files } arquivos extraídos para { $dest }
    [one] { $files } arquivo extraído para { $dest }
   *[other] { $files } arquivos extraídos para { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` não foi extraído: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. O arquivo compactado tem dados de recuperação, que podem corrigi-lo: { $command }
error-recovery-mends = { $error }. Ele está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} ({ $size }), e os dados de recuperação podem corrigi-lo: { $command }
error-recovery-mends-itself = { $error }. Ele está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} dos próprios dados de recuperação, e os dados de recuperação podem corrigi-lo: { $command }
error-recovery-too-much = { $error }. Ele está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} ({ $size }), e isso é mais do que os dados de recuperação corrigem (até { $most } locais, ou { $run } em sequência), então eles não podem corrigi-lo
error-recovery-too-much-itself = { $error }. Ele está danificado em { $places ->
    [one] { $places } local
   *[other] { $places } locais
} dos próprios dados de recuperação, e isso é mais do que os dados de recuperação corrigem (até { $most } locais, ou { $run } em sequência), então eles não podem corrigi-lo
error-recovery-no-damage = { $error }. Os dados de recuperação dele não encontram danos no que cobrem, então não podem corrigir isso

## The welcome screen, shown with no archive open.

welcome-drop-here = Solte os arquivos aqui
welcome-drop-to-open = Solte para abrir
welcome-intro = Solte um arquivo compactado para navegar nele, ou arquivos e pastas para colocá-los em um novo. O BeeZip lê zip, 7z, RAR, tar e arquivos compactados individualmente, inclusive quando divididos em partes.
welcome-open = Abrir arquivo compactado…
welcome-open-as-folder = Abrir como pasta…
welcome-open-as-folder-title = Mostrar um arquivo compactado como uma pasta que qualquer programa pode usar
welcome-new = Novo arquivo compactado…
welcome-settings = Configurações
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K lista todos os comandos.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Abrir arquivos compactados com o BeeZip?
default-app-choose = Escolher o BeeZip…
default-app-not-now = Agora não
default-app-close = Fechar
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = O Windows permite que você escolha o BeeZip para cada tipo que usa, na página do BeeZip em Configurações.
default-app-windows-settings = O Windows permite que você escolha o BeeZip para cada tipo que usa, em Configurações → Aplicativos → Aplicativos padrão.
default-app-other = O BeeZip passa a ser o aplicativo para zip, 7z, tar e os outros arquivos compactados que ele lê.
default-app-macos = O BeeZip passa a ser o aplicativo para zip, 7z, tar e os outros arquivos compactados que ele lê. O macOS pode pedir que você confirme.
default-app-choosing = Escolhendo o BeeZip
default-app-another = Outro aplicativo

opening-title = Abertura de arquivos compactados
opening-description = { $platform ->
    [windows] O aplicativo com que o Explorador de Arquivos abre cada tipo de arquivo compactado.
    [macos] O aplicativo com que o Finder abre cada tipo de arquivo compactado.
   *[other] O aplicativo com que seu gerenciador de arquivos abre cada tipo de arquivo compactado.
}
opening-now = Atual
opening-checking = Verificando…
opening-check-failed = Não foi possível verificar: { $error }
opening-unknown = O sistema não informa qual aplicativo abre cada tipo.
opening-windows-asks = O Windows pergunta
opening-no-app = Nenhum aplicativo
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip da Microsoft Store
opening-copy-in = BeeZip em { $folder }
opening-another-copy = Outra cópia do BeeZip
opening-no-types = Nenhum tipo ainda
opening-not-installed = Esta cópia do BeeZip não está instalada, por isso não altera os tipos de arquivo.
opening-default-apps = Aplicativos padrão
opening-default-apps-title = A página do BeeZip nas Configurações do Windows, onde você o escolhe para cada tipo
opening-with-beezip = Abrir arquivos compactados com o BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Configurações
settings-description = As alterações são salvas assim que você as faz.
settings-created-later = (criado quando você altera uma configuração)
settings-open-config = Abrir config.toml
settings-opening-config = Abrindo config.toml
settings-show-in-folder = Mostrar na pasta
settings-showing-config = Mostrando config.toml
settings-done = Concluído
settings-load-failed = Não foi possível ler as configurações: { $error }
settings-config-broken = Não é possível usar o config.toml, então o BeeZip usa os padrões até que ele seja corrigido. Alterar uma configuração aqui corrige o arquivo, se ele ainda for um TOML válido.
settings-paths-none = Nenhuma

settings-appearance = Aparência
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] A opção Sistema segue o modo claro ou escuro do macOS.
    [linux] A opção Sistema segue o modo claro ou escuro do sistema.
   *[windows] A opção Sistema segue o modo claro ou escuro do Windows.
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
    [windows] O aplicativo, suas janelas de tarefa, o menu do Explorador de Arquivos e o painel de visualização. A linha de comando continua em inglês.
   *[other] O aplicativo. A linha de comando continua em inglês.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Traduzido por Claude (IA).
settings-language-correct = Sugerir uma correção
settings-language-pseudo = Pseudoidioma, para testes

settings-extracting = Extração
settings-extract-overwrite = Quando o arquivo já existe
overwrite-ask = Perguntar
overwrite-always = Substituí-lo
overwrite-newer = Substituí-lo se a cópia do arquivo compactado for mais recente
overwrite-rename = Manter ambos, renomeando o novo
overwrite-never = Manter o arquivo existente
settings-links = Links
settings-links-hint = Quando desativado, os links simbólicos e físicos de um arquivo compactado são ignorados.
settings-links-check = Criar os links que um arquivo compactado contém
settings-motw = Marca de download
settings-motw-hint = { $platform ->
    [macos] O macOS verifica um aplicativo marcado como baixado da internet antes de abri-lo pela primeira vez.
   *[other] O Windows avisa antes de abrir arquivos marcados como baixados da internet.
}
settings-motw-all = { $platform ->
    [macos] Mantê-la nos arquivos extraídos, como faz o Utilitário de Compactação
   *[other] Mantê-la nos arquivos extraídos, como faz o Explorador de Arquivos
}
settings-motw-none = Não mantê-la
settings-names = Codificação dos nomes
settings-names-hint = Para nomes que um arquivo compactado armazena como bytes: zips sem o sinalizador UTF-8, e tars. Cada guia pode escolher a sua.
settings-threads = Threads
settings-extract-threads-hint = Para zips e xz. 0 é um por núcleo; 1 usa um só.

settings-editing = Edição
settings-editing-description = Adicionar arquivos a um arquivo compactado, pela caixa de diálogo Adicionar ou pelo beezip add.
settings-edit-overwrite = Quando o item já existe

settings-creating = Criação
settings-create-threads-hint = 0 é um por núcleo.
settings-recovery = Dados de recuperação
settings-recovery-hint = Para novos arquivos .bhive, criados em Novo arquivo compactado e pela linha de comando: permitem que Reparar reconstrua partes danificadas byte a byte.
settings-codec = Codec de arquivo único
settings-codec-hint = O que o beezip compress usa quando nenhum codec é informado.

settings-levels = Níveis de compactação
settings-levels-description = { $platform ->
    [windows] O nível em que o BeeZip compacta quando você não escolhe um, como pelo menu do Explorador de Arquivos ou pela linha de comando. Novo arquivo compactado e Adicionar arquivos também começam nele. Menor é mais rápido; maior gera arquivos menores. Até você mover um controle deslizante, cada formato mantém o próprio padrão.
   *[other] O nível em que o BeeZip compacta quando você não escolhe um, como pela linha de comando. Novo arquivo compactado e Adicionar arquivos também começam nele. Menor é mais rápido; maior gera arquivos menores. Até você mover um controle deslizante, cada formato mantém o próprio padrão.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Para { $what }.
settings-levels-and = { $first }, e { $second }
settings-levels-files = arquivos { $list }
settings-levels-streams = fluxos { $name }
settings-levels-archives = arquivos compactados { $list }
settings-levels-default-of = O padrão de { $name } é { $level }.
level-default = { $level } (padrão)
level-reset = Restaurar o padrão de { $name }
level-reset-all-title = Restaurar os padrões
level-reset-title = Restaurar o padrão, { $level }

settings-limits = Limites
settings-limits-description = O que barra bombas zip e arquivos compactados descontrolados. Deixar vazio restaura o padrão de um limite.
settings-expansion = Expansão
settings-expansion-hint = O máximo que um arquivo compactado pode crescer: tamanho descompactado dividido pelo tamanho compactado.
settings-entries = Itens
settings-entries-hint = O máximo de itens que um arquivo compactado pode conter.
settings-memory = Memória do decodificador
settings-memory-hint = Em MiB, para cada decodificador.
settings-total = Tamanho total
settings-total-hint = O máximo que uma tarefa pode descompactar, em bytes.
settings-unlimited = Ilimitado

settings-job-windows = Janelas de tarefa
settings-job-windows-description = O menu do Explorador de Arquivos abre uma a cada clique: Extrair aqui, Testar arquivo compactado, Adicionar a…
settings-when-done = Ao concluir
settings-close-when-done = Fechar a janela após uma conclusão bem-sucedida em que nada foi ignorado nem renomeado

settings-store = Microsoft Store
settings-store-description = A Microsoft Store mantém esta cópia do BeeZip atualizada.
settings-store-local-cache = Estas configurações ficam na pasta do próprio pacote da Microsoft Store, que o Windows remove quando o BeeZip é desinstalado.
settings-updates = Atualizações
settings-updates-description = O BeeZip consulta o GitHub em busca da versão mais recente. Uma atualização só é baixada e instalada quando você clica nela.
settings-look-for-updates = Procurar atualizações
settings-updates-check = Quando o BeeZip inicia, no máximo uma vez por dia

settings-mcp = Servidor MCP
settings-mcp-description = Para o beezip mcp, que os assistentes de IA usam. Os sinalizadores --root e --read-only dele têm prioridade sobre estas configurações.
settings-mcp-roots = Pode gravar em
settings-mcp-roots-hint = Uma pasta por linha. Sem nenhuma, os assistentes podem ler arquivos compactados, mas não gravam nada.
settings-read-only = Somente leitura
settings-read-only-check = Oferecer apenas os comandos que não gravam

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Menu do Explorador de Arquivos
explorer-description = Os itens do BeeZip no menu de contexto do Explorador de Arquivos, e o painel de visualização dele, para sua conta do Windows.
explorer-menu = Menu
explorer-checking = Verificando…
explorer-only-windows = O menu do Explorador de Arquivos só existe no Windows.
explorer-check-failed = Não foi possível verificar o menu: { $error }
explorer-installed-top = Instalado: itens no nível superior
explorer-installed-submenu = Instalado: um submenu "BeeZip"
explorer-installed-modern-dev = Instalado: menu do Windows 11, como pacote de desenvolvimento
explorer-installed-modern = Instalado: menu do Windows 11
explorer-from-store = Fornecido pelo pacote da Microsoft Store
explorer-not-installed = Não instalado
explorer-other-store = O BeeZip da Microsoft Store também está instalado, então o Explorador de Arquivos mostra dois menus do BeeZip. Desinstale um deles.
explorer-other-installer = O BeeZip do instalador ou uma cópia portátil também tem um menu, então o Explorador de Arquivos mostra dois menus do BeeZip. Desinstale um deles ou remova o menu nas Configurações do outro BeeZip.
explorer-install-question = Adicionar o BeeZip ao menu de contexto do Explorador de Arquivos?
explorer-install = Instalar
explorer-repair-question = Registrar novamente o menu do BeeZip no Explorador de Arquivos? Isso corrige um menu que parou de funcionar.
explorer-repair = Reparar
explorer-remove-question = Remover o BeeZip do menu de contexto do Explorador de Arquivos? Estas configurações permanecem, para quando você o instalar novamente.
explorer-remove = Remover
explorer-cancel = Cancelar
explorer-layout = Layout
explorer-layout-modern-hint = O próprio menu do Windows 11 sempre mostra um submenu.
explorer-layout-hint = Quando desativado, cada item fica no nível superior do menu.
explorer-layout-check = Mostrar os itens em um submenu "BeeZip"
explorer-items = Itens
explorer-items-hint = Os itens de arquivo compactado só aparecem para arquivos compactados.
explorer-preview = Painel de visualização
explorer-preview-store-hint = O painel de visualização do Explorador de Arquivos (Alt+P) lista o conteúdo de um arquivo compactado que você seleciona. O pacote da Microsoft Store sempre tem a visualização dele; com esta opção desativada, o painel informa que as visualizações estão desativadas.
explorer-preview-hint = O painel de visualização do Explorador de Arquivos (Alt+P) lista o conteúdo de um arquivo compactado que você seleciona, mesmo quando outro aplicativo abre esse tipo.
explorer-preview-check = Mostrar o conteúdo dos arquivos compactados no painel de visualização
explorer-preview-skipped = { $count ->
    [one] { $types } mantém a visualização de outro aplicativo.
   *[other] { $types } mantêm a visualização de outro aplicativo.
}
menu-item-open = Abrir com o BeeZip
menu-item-open-folder = Abrir como pasta
menu-item-extract-here = Extrair aqui
menu-item-extract-folder = Extrair para "a\"
menu-item-extract-to = Extrair para…
menu-item-test = Testar arquivo compactado
menu-item-close-folder = Fechar (em uma pasta aberta)
menu-item-add-zip = Adicionar a "a.zip"
menu-item-add-bhive = Adicionar a "a.bhive"
menu-item-add-7z = Adicionar a "a.7z"
menu-item-add-tar-zst = Adicionar a "a.tar.zst"
menu-item-compress-to = Compactar para…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Abrir este arquivo compactado com a senha dele requer { $need } GB de memória, mais da metade dos { $total } GB deste computador. Outros programas podem ficar lentos até que isso termine.
memory-question-ask = Usar tanta memória?
memory-use = Usar
memory-dont = Não abrir
update-store = A Microsoft Store mantém esta cópia do BeeZip atualizada.
update-not-built = Esta compilação do BeeZip não procura atualizações.
update-off = A procura de atualizações está desativada nas Configurações.
update-portable = Uma cópia portátil do BeeZip não instala atualizações: baixe a nova versão pelo banner.
update-none = Não há atualização para instalar: procure atualizações primeiro.
# { $error } is the updater's own message, in English.
update-download-failed = Não foi possível baixar a atualização para a versão { $version }: { $error }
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

encoding-auto = Automático: UTF-8 ou, se não for, a página de código do Windows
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
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cirílico (ISO 8859-5)
encoding-iso-8859-7 = Grego (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Não é possível ler { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } tarefa está em execução. Cancelá-la e sair?
   *[other] { $count } tarefas estão em execução. Cancelá-las e sair?
}
close-guard-close-question = { $count ->
    [one] { $count } tarefa está em execução. Cancelá-la e fechar?
   *[other] { $count } tarefas estão em execução. Cancelá-las e fechar?
}
close-guard-quit = Cancelar e sair
close-guard-close = Cancelar e fechar
close-guard-keep-working = Continuar trabalhando

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Lendo { $name }
job-adding = Adicionando { $name }
job-deleting = Excluindo { $name }
job-exporting = Exportando { $name }
job-making = Criando { $name }

## Buttons many dialogs share.

dialog-done = Concluído
dialog-cancel = Cancelar
dialog-close = Fechar
dialog-browse = Procurar…
dialog-dismiss = Dispensar

## A tab's name encoding.

encoding-as-settings = Como nas configurações
encoding-hint = Para nomes que um arquivo compactado armazena como bytes: zips sem o sinalizador UTF-8, e tars. Escolha outra se os nomes parecerem errados.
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
}, ou { $run } em sequência
recovery-mends-each-part = correção de até { $places ->
    [one] { $places } local danificado
   *[other] { $places } locais danificados
}, ou { $run } em sequência, em cada uma das { $parts } partes
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = A última edição não está coberta: { $size } gravados por um BeeZip sem dados de recuperação.
recovery-no-damage = Nenhum dano no que os dados de recuperação cobrem.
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
}, ou { $run } em sequência).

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
repair-mended-in-place = { $name } corrigido no próprio arquivo, com a reconstrução de { $rebuilt }
repair-mended-into = { $name } corrigido em { $out }, com a reconstrução de { $rebuilt }
repair-couldnt-mend = Não foi possível corrigir { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } parte com mais danos do que os dados de recuperação dela corrigem foi deixada como estava
   *[other] { $count } partes com mais danos do que os dados de recuperação delas corrigem foram deixadas como estavam
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } revertido para a versão { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } revertido para a versão { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } não precisou de reparo: os dados de recuperação dele não encontram danos
repair-not-needed = { $name } não precisou de reparo

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Senha
slot-recovery-key = Chave de recuperação
slot-public-key = Chave pública
slot-post-quantum-key = Chave pública pós-quântica
slot-rsa-certificate = Certificado RSA
slot-ec-p256 = Certificado EC ou Este Computador (P-256)
slot-ec-p384 = Certificado EC (P-384)
slot-security-key = Chave de segurança ou Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Este Computador
way-security-key = Chave de segurança
way-ec-p256 = Certificado EC (P-256)

recipient-empty = Cole uma chave pública ou digite o nome de um contato.
recipient-private-key = Essa é uma chave privada: qualquer pessoa que a tenha pode abrir o que ela abre. Cole a chave pública (age1…) no lugar dela.
recipient-signing-key = Essa é uma chave de assinatura (bzsig1…): ela verifica assinaturas, e não é possível criptografar arquivos compactados para ela.
recipient-unknown = Não é uma chave pública (age1… ou age1pq1…) nem o nome de um contato.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (sua)

protection-only-here-this-pc = Este Computador só o abre neste computador. Adicione também uma senha, uma chave de recuperação, uma chave de segurança ou a chave de alguém, para que ele possa ser aberto em outro lugar.
protection-only-here-hello = O Windows Hello só o abre neste computador. Adicione também uma senha, uma chave de recuperação, uma chave de segurança ou a chave de alguém, para que ele possa ser aberto em outro lugar.
protection-only-here-both = Este Computador e o Windows Hello só o abrem neste computador. Adicione também uma senha, uma chave de recuperação, uma chave de segurança ou a chave de alguém, para que ele possa ser aberto em outro lugar.
protection-others-could-forge = Qualquer pessoa que consiga abrir isto também poderia criar um arquivo compactado que a sua senha abre.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Resiste a computadores quânticos: todas as formas de acesso são pós-quânticas.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Não resiste a computadores quânticos: { $names } usa chaves clássicas.
   *[other] Não resiste a computadores quânticos: { $names } usam chaves clássicas.
}

recovery-key-length = Uma chave de recuperação tem 48 dígitos; esta tem { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = O grupo { $group } ({ $digits }) tem um erro de digitação.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Cerca de { $bits } bits: muito fraca, adivinhada em instantes.
strength-weak = Cerca de { $bits } bits: fraca. Quatro ou mais palavras aleatórias são mais seguras.
strength-good = Cerca de { $bits } bits: boa.
strength-strong = Cerca de { $bits } bits: forte.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Verificando o Projected File System do Windows
folders-turning-on-projfs = Ativando o Projected File System do Windows
folders-extracting-into = Extraindo { $name } para uma pasta
folders-opening-as = Abrindo { $name } como pasta
folders-opening = Abrindo { $name }
folders-closing = Fechando { $name }
folders-pick-title = Abrir como pasta
folders-left-out-links = { $count ->
    [one] { $count } link
   *[other] { $count } links
}
folders-left-out-names = { $count ->
    [one] { $count } nome que o Windows não aceita
   *[other] { $count } nomes que o Windows não aceita
}
folders-left-out-unsafe = { $count ->
    [one] { $count } caminho inseguro
   *[other] { $count } caminhos inseguros
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } não é mostrado
   *[other] { $list } não são mostrados
}
folders-open-already = Já estava aberto, em { $path }
folders-opened-copy = Uma cópia, extraída em { $path }; Fechar a remove
folders-opened-in = Em { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } está aberto como cópia
folders-open-as-folder = { $name } está aberto como pasta
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] o arquivo que você adicionou
        [changed] o arquivo que você alterou
       *[both] o arquivo que você adicionou ou alterou
    }
   *[other] { $whose ->
        [added] os { $count } arquivos que você adicionou
        [changed] os { $count } arquivos que você alterou
       *[both] os { $count } arquivos que você adicionou ou alterou
    }
}
# { $subject } is the phrase above.
folders-added-put = O BeeZip colocou { $subject } em { $archive }
folders-added-moved = O BeeZip moveu { $subject } para { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = O BeeZip moveu { $subject } para { $folder }, e não para { $archive }: { $why }
folders-added-deleted = O BeeZip excluiu { $subject }
folders-closed = { $name } fechado
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } fechado. { $line }
folders-closed-unchanged = { $name } fechado, mas o arquivo compactado não mudou
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Esta pasta tem { $count } arquivo que você adicionou. Fechar remove a pasta.
        [changed] Esta pasta tem { $count } arquivo que você alterou. Fechar remove a pasta.
       *[both] Esta pasta tem { $count } arquivo que você adicionou ou alterou. Fechar remove a pasta.
    }
   *[other] { $whose ->
        [added] Esta pasta tem { $count } arquivos que você adicionou. Fechar remove a pasta.
        [changed] Esta pasta tem { $count } arquivos que você alterou. Fechar remove a pasta.
       *[both] Esta pasta tem { $count } arquivos que você adicionou ou alterou. Fechar remove a pasta.
    }
}
folders-item-changed = { $name } (alterado)
folders-item-gone = { $name } (excluído)
folders-close-title = Fechar uma pasta
folders-none-open = Nenhum arquivo compactado está aberto como pasta.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } ficou aberto quando o BeeZip ou o Windows parou pela última vez, e agora está fechado. Os arquivos que você adicionou ou alterou estão em { $where }.
folders-cleaned-several = { $count } pastas ficaram abertas quando o BeeZip ou o Windows parou pela última vez, e agora estão fechadas. Os arquivos que você adicionou ou alterou estão em { $where }.
folders-cleaned-one = Uma pasta ficou aberta quando o BeeZip ou o Windows parou pela última vez, e agora está fechada. Os arquivos que você adicionou ou alterou estão em { $where }.
folders-kept-title = Os arquivos que você adicionou ou alterou foram mantidos

job-extracting = Extraindo { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extraindo { $what } de { $name }
job-extracting-items-from = { $count ->
    [one] Extraindo { $count } item de { $name }
   *[other] Extraindo { $count } itens de { $name }
}
job-measuring = Medindo { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Arrastar para fora
drag-changed-since-signed = Ele foi alterado depois de ser assinado, por isso os arquivos dele não são arrastados para fora: extraia-os daqui se ainda quiser.
drag-too-big = Isso tem { $size }, mais do que os { $cap } que um arrasto aceita: o Explorador de Arquivos pararia de responder até que tudo fosse extraído. Extraia daqui em vez disso.

## Unlocking an encrypted archive.

unlock-kept = O BeeZip mantém este arquivo compactado desbloqueado até você fechar a guia dele, e nunca salva o que você digita.

job-opening = Abrindo { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Atualizando { $what } em { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Chave de assinatura do BeeZip (ML-DSA-65 e Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = um algoritmo que o BeeZip não conhece
# Whom a signature is from, inside the lines below.
signer-you = { $name } (você)
signer-expired = { $name }, cujo certificado expirou
signer-revoked = { $name }, cujo certificado foi revogado
signer-unknown = um signatário desconhecido
signer-own-key = { $name } (sua chave de assinatura)
signer-certificate = { $subject } (certificado)
signatures-changed = Alterado depois de ser assinado
signatures-unchecked = { $count ->
    [one] Assinado, mas não foi possível verificar a assinatura
   *[other] Assinado, mas não foi possível verificar as assinaturas
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Assinado por { $signers }
signatures-signed-by-unchecked = Assinado por { $signers }; não foi possível verificar mais { $count ->
    [one] { $count } assinatura
   *[other] { $count } assinaturas
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] A assinatura dele também é descartada. Em seguida, o BeeZip oferece assiná-lo novamente com sua chave { $keys }.
   *[other] As { $count } assinaturas dele também são descartadas. Em seguida, o BeeZip oferece assiná-lo novamente com sua chave { $keys }.
}
signatures-dropped = { $count ->
    [one] A assinatura dele também é descartada: só o signatário pode assiná-lo novamente.
   *[other] As { $count } assinaturas dele também são descartadas: só os signatários podem assiná-lo novamente.
}

keys-reading = Lendo suas chaves
certificates-reading = Lendo seus certificados
certificate-expired-warning = o certificado expirou, o que não o impede de abrir o arquivo compactado
certificate-untrusted-warning = o sistema não confia no certificado, o que não o impede de abrir o arquivo compactado

## Changing an archive.

edit-earlier-version = Uma versão anterior é somente leitura.
edit-reading = Lendo o arquivo compactado…
delete-question-one = Excluir { $name } de { $archive }?
delete-question = { $count ->
    [one] Excluir { $count } item de { $archive }?
   *[other] Excluir { $count } itens de { $archive }?
}
rename-empty = Um nome não pode ficar vazio.
rename-separator = Um nome não pode conter / ou \.
rename-dots = Um nome não pode ser { $name }.

## The Open dialog's file types.

filter-archives = Arquivos compactados
filter-all-files = Todos os arquivos

## The main window.

app-not-archive = { $name } não é um arquivo compactado
app-not-archive-pack = O BeeZip pode colocá-lo em um novo: solte-o na janela.
app-open-title = Abrir arquivo compactado
app-opening = Abrindo
app-update-title = Atualizar a partir de uma pasta
app-recovery-data-title = Adicionar dados de recuperação
app-recovery-data-not-now = { $name } não pode receber dados de recuperação agora.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Só um .bhive tem dados de recuperação; { $name } é um { $format }.
app-still-reading = { $name } ainda está sendo lido.
app-protection-title = Quem pode abrir isto
app-protection-earlier = { $name } é uma versão anterior: altere quem pode abrir o arquivo compactado na guia dele.
app-protection-not-encrypted = { $name } não é um .bhive criptografado: não tem formas de acesso para alterar.
app-sign-title = Assinar
app-sign-not-now = { $name } não pode ser assinado agora.
app-sign-only-bhive = Só um .bhive pode ser assinado; { $name } é um { $format }.
app-drop-cant-edit = { $name } não pode ser editado: solte para colocar os arquivos em um novo arquivo compactado
app-drop-add = Solte para adicionar a { $name }
app-drop-open = Solte um arquivo compactado para abri-lo, ou arquivos para compactá-los

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Abrir arquivo compactado…
palette-open-as-folder = Abrir um arquivo compactado como pasta…
palette-new = Novo arquivo compactado…
palette-extract = Extrair { $name }…
palette-test = Testar { $name }
palette-open-folder = Abrir { $name } como pasta
palette-add-files = Adicionar arquivos a { $name }…
palette-add-folder = Adicionar uma pasta a { $name }…
palette-update = Atualizar { $name } a partir de uma pasta…
palette-rename = Renomear em { $name }
palette-delete = Excluir os itens selecionados de { $name }
palette-convert = Converter { $name }…
palette-info = Informações sobre { $name }
palette-encoding = Codificação dos nomes de { $name }…
palette-protection = Quem pode abrir { $name }…
palette-sign = Assinar { $name }…
palette-recovery-data = Adicionar dados de recuperação a { $name }…
palette-repair = Reparar { $name }…
palette-close = Fechar { $name }
palette-bench = Testar o desempenho dos codecs…
palette-settings = Configurações…
palette-about = Sobre o BeeZip

job-testing = Testando { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Adicionar arquivos a { $name }
browser-pick-folder-title = Adicionar uma pasta a { $name }
browser-test-damaged = { $name } está danificado
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Todos os itens ainda podem ser lidos.
browser-test-ok = { $name } está OK
browser-test-checked = { $count ->
    [0] Verificados: { $count } itens, { $size }.
    [one] Verificado: { $count } item, { $size }.
   *[other] Verificados: { $count } itens, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Caminho
browser-up = Subir um nível
browser-up-title = Subir um nível (Backspace)
browser-listing-cancelled = A listagem foi cancelada.
browser-couldnt-open = Não foi possível abrir { $name }
browser-list-again = Listar novamente
browser-open-left = Abrir o que restou
browser-open-left-hint = O final deste arquivo está faltando. O BeeZip ainda pode listar e extrair os arquivos do que existe.
browser-opening = Abrindo { $name }…
browser-extract-title = Extrair (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extrair { $count } item
   *[other] Extrair { $count } itens
}
browser-extract-all = Extrair Tudo
browser-test-title = Testar a integridade do arquivo compactado
browser-test = Testar
browser-open-folder = Abrir como pasta
browser-open-folder-title = Abrir como pasta: o Explorador de Arquivos mostra os arquivos do arquivo compactado, e qualquer programa pode abri-los
browser-info = Informações do arquivo compactado
browser-add-files = Adicionar arquivos…
browser-add-folder = Adicionar pasta…
browser-update = Atualizar a partir de pasta…
browser-rename = Renomear
browser-rename-title = Renomear (F2)
browser-delete = Excluir
browser-delete-title = Excluir (Del)
browser-convert = Converter…
browser-convert-title = Converter para outro formato…
browser-sign = Assinar…
browser-sign-title = Assinar ou remover assinaturas…
browser-resize-tree = Redimensionar a árvore de pastas
browser-resize-preview = Redimensionar a visualização
browser-items = { $count ->
    [0] { $count } itens
    [one] { $count } item
   *[other] { $count } itens
}
browser-selected = { $count ->
    [one] { $count } selecionado
   *[other] { $count } selecionados
}
browser-version-of = Versão { $version } de { $versions }, somente leitura
browser-version = Versão { $version }, somente leitura
browser-cut-short = A última edição foi interrompida
browser-missing-volumes = Nem todos os volumes estão aqui
browser-short-volumes = Nem todos os volumes estão completos
browser-incomplete = Incompleto: mostrando o que restou
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Não pode ser editado: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } em { $packed }{ $encrypted ->
    [yes] , criptografado
   *[no] { "" }
}{ $solid ->
    [yes] , sólido
   *[no] { "" }
}

job-listing = Listando { $name }
job-compacting = Condensando { $name }
job-repairing = Reparando { $name }
job-reading-versions = Lendo as versões de { $name }

## An archive's info.

info-reading = Lendo…
info-format = Formato
info-version = Versão
# After the version: "3 of 5, read-only".
info-read-only = , somente leitura
info-levels = Níveis
info-entries = Itens
info-entries-value = { $entries }: { $files ->
    [0] { $files } arquivos
    [one] { $files } arquivo
   *[other] { $files } arquivos
}, { $dirs ->
    [0] { $dirs } pastas
    [one] { $dirs } pasta
   *[other] { $dirs } pastas
}, { $links ->
    [0] { $links } links
    [one] { $links } link
   *[other] { $links } links
}
info-size = Tamanho
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } em { $packed } ({ $ratio })
info-methods = Métodos
info-encryption = Criptografia
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nenhuma
info-encryption-some = Alguns itens{ $names ->
    [yes] , inclusive os nomes
   *[no] { "" }
}
info-encryption-all = Todos os itens{ $names ->
    [yes] , inclusive os nomes
   *[no] { "" }
}
info-solid = Sólido
info-solid-blocks = { $solid ->
    [yes] Sim
   *[no] Não
} ({ $count ->
    [0] { $count } blocos
    [one] { $count } bloco
   *[other] { $count } blocos
})
info-yes = Sim
info-no = Não
info-sfx = Autoextraível
info-volumes = Volumes
info-missing-volumes = Volumes ausentes
info-missing-volumes-hint = Arquivos com qualquer parte de seus bytes neles não podem ser extraídos. O restante pode.
info-short-volumes = Volumes cortados
info-short-volumes-hint = Arquivos com qualquer parte de seus bytes depois do final destes volumes não podem ser extraídos. O restante pode.
info-locked = Bloqueado
info-locked-value = Sim, contra alterações
info-recovery-record = Registro de recuperação
info-comment = Comentário
info-note = Observação

## A .bhive's versions, in its info.

versions-of = { $version } de { $versions }
versions-repair-question = Reparar { $name }?
versions-repair-body = Uma edição dele foi interrompida. O BeeZip o reverte para a versão { $version }, a última completa, como estava antes dessa edição. O que a edição gravou é perdido.
versions-repair-body-size = Uma edição dele foi interrompida. O BeeZip o reverte para a versão { $version }, a última completa, como estava antes dessa edição. O que a edição gravou ({ $size }) é perdido.
versions-repair = Reparar
versions-repair-button = Reparar…
versions-cut-short = Uma edição de { $name } foi interrompida.
versions-cut-short-shown = O BeeZip mostra a versão { $version }, a última completa. Os { $size } que a edição deixou depois dela podem ser removidos.
versions-cut-short-shown-earlier = O BeeZip mostra a versão { $version }, a última completa. Os { $size } que a edição deixou depois dela podem ser removidos. Abra a guia do próprio arquivo compactado para repará-lo.
versions-title = Versões
versions-description = Cada edição acrescenta dados ao arquivo e mantém a versão anterior, que pode ser aberta como somente leitura até que o arquivo compactado seja condensado.
versions-written = Gravada em
versions-signed = Assinada
versions-open = Abrir
versions-current = (atual)
versions-not-recorded = Não registrado
versions-shown-here = Mostrada aqui
versions-open-current = Abrir a versão atual
versions-open-version = Abrir a versão { $version }
versions-open-version-title = Abrir a versão { $version }, somente leitura, em uma guia
versions-earlier-use = As versões anteriores usam
versions-compact = Condensar…
compact-title = Condensar { $name }?
compact-description = O BeeZip o grava novamente sem o que só as versões anteriores dele usam. As versões que ele não mantiver não poderão ser abertas depois.
compact-description-size = O BeeZip o grava novamente sem o que só as versões anteriores dele usam ({ $size } se não mantiver nenhuma). As versões que ele não mantiver não poderão ser abertas depois.
compact = Condensar
compact-keep = Versões anteriores a manter
compact-keep-none = Só a versão atual permanece.
compact-keep-some = { $count ->
    [one] A versão atual permanece, com a anterior a ela.
   *[other] A versão atual permanece, com as { $count } anteriores a ela.
}
compact-recovery-own = Manter os próprios dados: { $amount }
compact-recovery-none = Nenhum, como agora
compact-recovery-off = Desativado: deixar de fora
compact-recovery-off-hint = O arquivo compactado condensado não terá nenhum.
compact-recovery-own-hint = Um bloco para todo o arquivo compactado condensado, na mesma quantidade.

## The tab strip.

tabs-label = Arquivos compactados abertos
tabs-open = Abrir
tabs-open-title = Abrir um arquivo compactado (Ctrl+O)
tabs-new = Novo arquivo compactado
tabs-new-title = Novo arquivo compactado (Ctrl+N)
tabs-commands = Comandos
tabs-commands-title = Todos os comandos (Ctrl+K)

## The entry list's columns.

column-name = Nome
column-size = Tamanho
column-packed = Compactado
column-modified = Data de modificação
column-method = Método
column-crc = CRC
column-encrypted = Criptografado
column-name-sort = Classificar por nome
column-size-sort = Classificar por tamanho
column-packed-sort = Classificar por tamanho compactado
column-modified-sort = Classificar por data de modificação
column-method-sort = Classificar por método
column-crc-sort = Classificar por CRC
column-encrypted-sort = Classificar por criptografia
# { $share } is a percentage: "36%".
entries-packed-share = { $share } do tamanho
entries-loading = Carregando

## The folder tree.

tree-label = Pastas
tree-open = Expandir { $name }
tree-close = Recolher { $name }
tree-failed = Não foi possível listar esta pasta.

job-planning = Planejando { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Como nas configurações: { $value }

## The extract dialog.

extract-title = Extrair { $name }
extract = Extrair
extract-to-title = Extrair para
extract-show-plan = Mostrar plano
extract-changed-since-signed = { $name } foi alterado depois de ser assinado: o que você extrair pode não ser o que o signatário criou.
extract-anyway = Extrair mesmo assim
extract-destination = Destino
extract-smart = Em uma pasta com o nome do arquivo compactado, se ele contiver mais de um item
extract-all-entries = Todos os itens
extract-selected-none = Itens selecionados (nenhum selecionado)
extract-selected = Itens selecionados ({ $count })
extract-existing = Arquivos existentes
extract-overwrite-ask = Perguntar sempre
extract-overwrite-always = Substituir
extract-overwrite-newer = Substituir se a cópia do arquivo compactado for mais recente
extract-overwrite-rename = Manter ambos (renomear o novo)
extract-overwrite-never = Ignorar
extract-password-hint = Só para itens criptografados.
extract-strip = Remover pastas
extract-strip-hint = Remove este número de pastas do início de cada caminho.
extract-links = Criar links simbólicos que ficam dentro do destino
extract-plan-empty = Nada seria extraído.
extract-plan = { $count ->
    [one] { $count } item seria gravado:
   *[other] { $count } itens seriam gravados:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (ignorado: { $why })

job-converting = Convertendo { $name } para { $output }
job-creating = Criando { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Nenhum
level-name-fast = Rápido
level-name-balanced = Equilibrado
level-name-high = Alto
level-name-max = Máximo
level-note-none = Sem compactação
level-note-fast = zstd 3: o mais rápido
level-note-balanced = zstd 6: rápido e pequeno
level-note-high = LZMA2: menor, muito mais lento
level-note-max = LZMA2: o menor, o mais lento
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } é o mais rápido, { $max } o menor
# { $value } is a level, or a level's name.
create-default = Padrão: { $value }.
create-default-configured = Padrão: { $value }, das configurações.
create-recovery-hint = Permite que Reparar reconstrua partes danificadas do arquivo compactado byte a byte.
create-recovery-hint-off = Permite que Reparar reconstrua partes danificadas do arquivo compactado byte a byte. Padrão: desativado.
create-recovery-hint-configured = Permite que Reparar reconstrua partes danificadas do arquivo compactado byte a byte. Padrão: { $amount }, das configurações.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versão { $version })
convert-keep-ways = Manter quem pode abri-lo
convert-keep-ways-count = { $count ->
    [one] Manter quem pode abri-lo: { $count } forma de acesso
   *[other] Manter quem pode abri-lo: as { $count } formas de acesso
}
create-no-inputs = Adicione arquivos ou pastas para compactar.
create-no-output = Escolha onde salvá-lo.
convert-drops-encryption-password = { $name } está criptografado: dê uma senha ao novo arquivo compactado ou grave os itens dele sem senha.
convert-drops-encryption-way = { $name } está criptografado: dê uma forma de acesso ao novo arquivo compactado ou grave os itens dele sem nenhuma.
convert-drops-encryption-format = { $name } está criptografado e o { $format } não pode ser: grave os itens dele sem senha ou escolha outro formato.
create-weaker-zip = A criptografia do zip deixa nomes, tamanhos e datas legíveis, e as senhas dele são rápidas de adivinhar. Um .bhive oculta tudo e torna cada tentativa lenta.
create-weaker-7z = A criptografia do 7z não percebe bytes alterados, e as senhas dele são mais rápidas de adivinhar. Um .bhive oculta tudo e torna cada tentativa lenta.
create-use-bhive = Usar .bhive
inputs-add-files-title = Adicionar arquivos
inputs-add-folders-title = Adicionar pastas
inputs-label = Arquivos e pastas
inputs-list = Entradas
inputs-empty = Adicione arquivos ou pastas, ou solte-os aqui.
inputs-remove = Remover { $name }
convert-title = Converter { $name }
convert = Converter
create = Criar
create-instead = Em vez disso, os arquivos vão para um novo arquivo compactado.
convert-source = Origem
create-save-as = Salvar como
create-level = Nível
create-solid = Compactar os arquivos juntos: menor, mas mais lento para ler um único arquivo
create-threads-hint = Vazio usa o valor das configurações; 0 é um por núcleo.
create-password-hint = Deixe vazio para não criptografar.
create-zipcrypto = ZipCrypto (fraca, para ferramentas antigas)
create-encrypt-names = Criptografar também os nomes dos arquivos
convert-who-can-open = Quem pode abri-lo
convert-keeps-ways-hint = O novo arquivo compactado é aberto da mesma forma que { $name }. Depois, você pode alterar isso em Quem pode abrir isto.
convert-new-ways = Novas formas de acesso, escolhidas abaixo
convert-decrypt = Gravar os itens criptografados de { $name } sem senha
convert-or-password = Ou dê uma senha ao novo arquivo compactado acima.
convert-or-way = Ou dê uma forma de acesso ao novo arquivo compactado acima.
convert-cant-encrypt = O { $format } não pode ser criptografado.
create-volumes = Dividir em volumes
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Um tamanho como 100m, 4g ou 700MB. Vazio para um único arquivo.
create-volumes-none = Nenhum
create-exclude = Deixar de fora
create-exclude-hint = Um padrão por linha, como *.tmp ou node_modules.

job-adding-to = Adicionando a { $name }
job-checking = Verificando { $name }
job-updating = Atualizando { $name }

## Adding files to an archive.

edit-overwrite-ask = Perguntar sempre
edit-overwrite-always = Substituir o item do arquivo compactado
edit-overwrite-newer = Substituí-lo se o arquivo for mais recente
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Manter ambos, adicionando o novo como “nome (1)”
edit-overwrite-never = Ignorar o arquivo
add-no-inputs = Adicione arquivos ou pastas para colocar nele.
add-password-names = Digite a senha do arquivo compactado: os nomes dele estão criptografados.
add-password-new = Digite uma senha para os novos arquivos, ou não os criptografe.
add-names-encrypted-hint = Os nomes do arquivo compactado estão criptografados, então os novos arquivos recebem a senha dele.
add-unencrypted-hint = Os novos arquivos entram sem criptografia, ao lado dos criptografados.
add-encrypt = Criptografar os novos arquivos
add-title = Adicionar a { $name }
add = Adicionar
add-into = Na pasta
add-into-hint = Uma pasta dentro do arquivo compactado; vazio para o nível superior. Ela é criada se não existir.
add-into-top = O nível superior do arquivo compactado
add-already-there = Já existente
add-already-there-hint = Quando o arquivo compactado tem um item com o caminho de um arquivo.
add-method-hint = Para os novos arquivos.
add-level-whole = Todo o arquivo compactado é compactado novamente neste nível.
add-level-own = O nível do próprio arquivo compactado, { $level }.
add-protection = Proteção
add-protection-hint = Os novos arquivos são criptografados como o resto, e as mesmas formas de acesso os abrem. Para alterar quem pode abri-lo, use Quem pode abrir isto.
add-drops-signatures = { $count ->
    [one] Adicionar altera o conteúdo, então a assinatura dele é descartada. Assine-o novamente aqui.
   *[other] Adicionar altera o conteúdo, então as { $count } assinaturas dele são descartadas. Assine-o novamente aqui.
}
add-sign-hint = Assinar o arquivo compactado depois que os arquivos entrarem.

## Updating an archive from a folder.

update-title = Atualizar { $name } a partir de uma pasta
update-no-folder = Escolha a pasta a partir da qual atualizá-lo.
update-nothing = Nada a atualizar: o arquivo compactado corresponde à pasta.
update-new = Novo
update-changed = Alterado
update-unchanged = Inalterado
update-gone = Ausente
update-description = Os arquivos novos entram e os alterados são substituídos. O resto do arquivo compactado não é tocado.
update = Atualizar
update-folder = Pasta
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Os arquivos dela estão no arquivo compactado em { $path }/, como Adicionar pasta os armazena.
update-folder-placeholder = A pasta no disco
update-into-hint = A pasta dentro do arquivo compactado à qual ela foi adicionada; vazio para o nível superior.
update-changes = Alterações
update-remove = Remover os arquivos ausentes
update-content = Comparar o conteúdo (mais lento)
update-content-hint = Um arquivo cujos bytes diferem é considerado alterado.
update-time-hint = Um arquivo cujo tamanho ou data de modificação difere é considerado alterado.
update-protection-hint = Os novos arquivos são criptografados como o resto, e as mesmas formas de acesso os abrem.
update-drops-signatures = { $count ->
    [one] Atualizar altera o conteúdo, então a assinatura dele é descartada. Assine-o novamente aqui.
   *[other] Atualizar altera o conteúdo, então as { $count } assinaturas dele são descartadas. Assine-o novamente aqui.
}
update-sign-hint = Assinar o arquivo compactado depois de atualizado.
update-plan = O que mudaria
update-checking = Verificando { $name }…
update-more = { $count ->
    [one] Mais { $count } alteração
   *[other] Mais { $count } alterações
}

job-deleting-from = Excluindo de { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Renomeando { $what } em { $name }

sign-again-deleting = A exclusão descartou as assinaturas dele. Assiná-lo novamente?
sign-again-renaming = A renomeação descartou as assinaturas dele. Assiná-lo novamente?
delete-cant-undo = Isso não pode ser desfeito.
rename-question = Renomear { $from } para { $to }?
rename-new-name = Novo nome para { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } foi alterado
changed-question = Atualizá-lo em { $name }?

## A program opened from an archive.

run-title = Executar { $name } de { $archive }?
run-description = Programas de arquivos compactados podem prejudicar seu computador. O Windows o verifica primeiro, como faz com um download.
run = Executar

folders-list = Pastas abertas
folders-heading = Abertos como pastas
folders-copy-of = Uma cópia de { $archive }
folders-open-name = Abrir { $name }
folders-open-in-explorer = Abrir { $path } no Explorador de Arquivos
folders-open = Abrir
folders-close-name = Fechar { $name }
folders-close-hint = Fechar: a pasta é removida
folders-closing-busy = Fechando…
folders-offer-title = Abrir { $name } como pasta
folders-offer-description = O Windows pode mostrar arquivos compactados como pastas com o Projected File System, um recurso opcional. Ativá-lo? (O Windows pede permissão.)
folders-extract-instead = Extrair em vez disso
folders-turn-on = Ativar
folders-offer-note = Extrair em vez disso coloca uma cópia do arquivo compactado na pasta: ela ocupa espaço em disco, e Fechar a remove.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = O Windows precisa reiniciar primeiro
folders-no-projfs-restart = O Projected File System dele está ativado e mostra arquivos compactados como pastas depois que o Windows reiniciar. Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-no-projfs-declined-title = O Projected File System não foi ativado
folders-no-projfs-declined = O Windows não obteve permissão para ativá-lo. Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-no-projfs-unsupported-title = Este Windows não pode mostrar arquivos compactados como pastas
folders-no-projfs-unsupported = O Projected File System dele não está disponível aqui. Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-no-projfs-failed-title = Não foi possível usar o Projected File System
folders-no-projfs-failed = Em vez disso, o BeeZip pode extrair uma cópia de { $name } para a pasta.
folders-copy-note = A cópia ocupa espaço em disco, e Fechar a remove.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = o arquivo compactado
folders-move-title = Mover os arquivos de { $name } para
folders-close-question = Fechar { $name }?
folders-keep = Manter
folders-put = Colocar no arquivo compactado
folders-move = Mover…
folders-your-files = Seus arquivos
folders-more = e mais { $count }
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Manter põe o arquivo em “{ $folder }”, ao lado da pasta. Mover… põe o arquivo em uma pasta que você escolher.
   *[other] Manter põe os arquivos em “{ $folder }”, ao lado da pasta. Mover… põe os arquivos em uma pasta que você escolher.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Colocar no arquivo compactado põe o arquivo em { $archive } e remove dele o que não está mais na pasta.
       *[other] Colocar no arquivo compactado põe os arquivos em { $archive } e remove dele o que não está mais na pasta.
    }
   *[no] { $count ->
        [one] Colocar no arquivo compactado põe o arquivo em { $archive }.
       *[other] Colocar no arquivo compactado põe os arquivos em { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Deixe vazio para não usar senha.
password-hide = Ocultar senha
password-show = Mostrar senha
password-suggest = Sugerir uma
password-suggest-hint = Seis palavras aleatórias: cerca de 77 bits
password-cost = Custo de adivinhação
password-cost-standard = Padrão: cerca de 0,3 s para abrir, requer 1 GB de memória
password-cost-strong = Forte: cerca de 1 s para abrir, requer 2 GB de memória
filter-certificates = Certificados
filter-certificates-with-keys = Certificados com chaves
recipients-pick-title = Criptografar para certificados
recipients-label = Pessoas e chaves
recipients-hint = Criptografe para a chave pública ou o certificado de alguém: a pessoa o abre com a chave privada dela.
recipients-chips = Criptografado para
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… ou age1pq1…, ou o nome de um contato
recipients-input = Chave pública ou contato
recipients-add-contact = Adicionar um contato
recipients-add-contact-option = Adicionar um contato…
recipients-add-certificate = Adicionar um certificado
recipients-add-certificate-option = Adicionar um certificado…
certificate-file = Arquivo de certificado…
protection-recovery-key = Criar uma chave de recuperação: 48 dígitos que o abrem quando todo o resto falha, mostrados uma única vez
protection-this-pc = Permitir que este computador o abra, com uma chave no TPM dele que nunca sai de lá
protection-pin = PIN para Este Computador
protection-pin-placeholder = Um PIN (opcional)
protection-pin-hint = O TPM protege um PIN contra tentativas de adivinhação. Sem um, qualquer pessoa conectada a este computador com a sua conta pode abri-lo.
protection-security-key = Permitir que uma chave de segurança o abra: o Windows pede um toque
protection-windows-hello = Permitir que o Windows Hello o abra: seu rosto, uma impressão digital ou o PIN dele, somente neste computador
sign-with-pick-title = Assinar com um arquivo de certificado
sign-with = Assinar com
sign-with-hint = Uma assinatura mostra quem o criou e que nada nele mudou desde então.
sign-with-chips = Assinado com
sign-with-none = Nenhuma chave de assinatura: crie uma em Configurações
sign-with-dont = Não assinar
sign-with-add = Adicionar um signatário…

job-reading-who-can-open = Lendo quem pode abrir { $name }
job-removing-way = Removendo uma forma de acesso a { $name }
job-adding-ways = Adicionando formas de acesso a { $name }
job-new-key = Criando uma nova chave para { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Criar uma nova chave
new-key-description = Todos os arquivos são lacrados novamente com uma nova chave e todas as formas de acesso são refeitas, para que quem guardou a chave antiga não consiga abrir as versões posteriores.
new-key-recipients = Refazer as formas de acesso destas pessoas? O arquivo compactado diz quem elas são, mas qualquer pessoa que tinha a chave dele poderia ter alterado isso: verifique cada chave ou certificado.
new-key-recipients-list = Destinatários
new-key-recipient-own = { $way }, sua chave { $name }
new-key-recipient-contact = { $way }, seu contato { $name }
new-key-certificate = Aqui só se conhece o titular do certificado, conforme o arquivo compactado informa: confirme com o dono dele antes de refazer essa forma de acesso.
new-key-password-hint = { $count ->
    [one] Digite a senha dele novamente, ou uma nova: não é possível recuperar a antiga. Deixe vazio para remover a senha.
   *[other] Digite a senha dele novamente, ou uma nova: não é possível recuperar as antigas. Ele tem { $count } senhas; a nova chave tem uma. Deixe vazio para remover a senha.
}
new-key-recovery-key = A chave de recuperação é substituída por uma nova, mostrada uma única vez: a antiga deixa de funcionar.
new-key-security-key = Cada chave de segurança precisa de um toque.
new-key-windows-hello = O Windows Hello pede seu rosto, uma impressão digital ou o PIN dele.
new-key-this-pc = Este Computador pode pedir o PIN dele.
new-key-keep-portable = Mantenha pelo menos uma forma de acesso que funcione em outro computador.
who-remove-question = Remover { $way } de { $name }?
who-remove-body = Ela não abrirá mais o arquivo compactado. Alguém que o abriu antes pode ter guardado a chave dele: uma nova chave impede essa pessoa de abrir as versões posteriores.
remove = Remover
who-title = Quem pode abrir { $name }
who-new-key-hint = Lacrar tudo com uma nova chave
who-new-key = Nova chave…
who-add-to-archive = Adicionar ao arquivo compactado
who-add-way = Adicionar uma forma de acesso…
who-reading = Lendo…
who-ways = Formas de acesso
who-your-key = (sua chave { $name })
who-contact = (contato { $name })
who-this-pc-only = Somente neste computador.
who-post-quantum = Pós-quântica.
who-classic = Clássica: um computador quântico poderia abri-lo.
who-last-stays = A última forma de acesso que funciona em outro computador permanece
who-resists-quantum = Resiste a computadores quânticos: todas as formas de acesso são pós-quânticas.
who-doesnt-resist-quantum = Não resiste a computadores quânticos: algumas formas de acesso usam chaves clássicas.
who-removing-note = Remover uma forma de acesso não é o mesmo que tomá-la de volta: alguém que abriu o arquivo compactado antes pode ter guardado a chave dele. Uma nova chave impede essa pessoa de abrir as versões posteriores.
who-add-password = Adicionar uma senha
who-add-password-hint = Deixe vazio para não adicionar senha.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Usar uma chave de segurança ou o Windows Hello
unlock-use-this-pc = Usar Este Computador ou seu certificado
unlock-use-certificate = Usar seu certificado
unlock-use-key = Usar sua chave
unlock-use-password = Usar a senha
unlock-use-recovery-key = Usar a chave de recuperação
unlock-note-security-key = O Windows pede um toque, um PIN ou seu rosto.
unlock-note-pin = O Windows pode pedir um PIN.
unlock-with-this-pc = Desbloquear com Este Computador
unlock-pin-warning = O Windows bloqueia o TPM por algumas horas após vários PINs incorretos. Se não tiver certeza, abra-o de outra forma.
unlock = Desbloquear
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: o arquivo compactado está criptografado.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Isso não o abriu: { $reason }
unlock-failed = Isso não o abriu. Tente novamente ou use outra forma de acesso.
unlock-recovery-key-hint = 48 dígitos, em 8 grupos de 6.
unlock-here = Neste computador
unlock-elsewhere = Outras formas de acesso
unlock-not-here = { $way }: não disponível neste computador
unlock-this-job = O BeeZip usa o que você digitar apenas nesta tarefa, e nunca o salva.

job-signing = Assinando { $name }
job-removing-signatures = Removendo as assinaturas de { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Chave de recuperação do BeeZip para { $name }
recovery-key-sheet-opens = Ela abre { $path } quando todas as outras formas de acesso falham.
recovery-key-sheet-keep-away = Qualquer pessoa que a tenha pode abrir o arquivo compactado: guarde-a em um lugar seguro, longe do arquivo compactado.
recovery-key-sheet-keep = Qualquer pessoa que a tenha pode abrir o arquivo compactado: guarde-a em um lugar seguro.
recovery-key-copied = Copiada. Cole-a em um lugar seguro antes de copiar qualquer outra coisa.
recovery-key-no-clipboard = Não foi possível acessar a área de transferência. Selecione a chave e copie-a.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } - chave de recuperação.txt
recovery-key-saved = Salva em { $path }. Guarde o arquivo em outro lugar, não ao lado do arquivo compactado.
recovery-key-saving = Salvando a chave de recuperação
recovery-key-printed = Enviada para a impressora. Guarde a página em um lugar seguro.
recovery-key-title = Sua chave de recuperação
recovery-key-description = Ela abre { $name } quando todas as outras formas de acesso falham. O BeeZip a mostra só desta vez e não a guarda.
recovery-key-copy = Copiar
recovery-key-save = Salvar…
recovery-key-print = Imprimir…
recovery-key-keep-hint = Qualquer pessoa que a tenha pode abrir o arquivo compactado. Guarde-a longe do arquivo compactado: no papel ou em um gerenciador de senhas.
recovery-key-noted = Já anotei

## Signing a .bhive.

sign-title = Assinar { $name }
sign-description = Uma assinatura mostra quem criou o conteúdo e que nada mudou desde então. Alterar quem pode abri-lo mantém as assinaturas; alterar os arquivos dele as descarta.
sign = Assinar
sign-its-signatures = As assinaturas dele
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Remover a assinatura de { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Suas chaves que já o assinaram: { $names }.

job-adding-contact = Adicionando { $name } aos seus contatos

## A .bhive's signatures.

signature-status-valid = Válida
signature-status-changed = Não corresponde: o arquivo compactado foi alterado depois de ser assinado
signature-status-unknown-algorithm = Não foi possível verificar: um algoritmo que o BeeZip não conhece
signature-status-not-checked = Não foi possível verificar
contact-added = { $name } é um contato
contact-added-body = As assinaturas dessa pessoa mostram o nome dela a partir de agora.
contact-adding = Adicionando o contato
contact-name = Nome do contato
contact-name-placeholder = O nome da pessoa
contact-add = Adicionar aos contatos
signature-check-certificate = O sistema não confia neste certificado. Confirme a impressão digital dele, { $fingerprint }, com o signatário, por telefone ou pessoalmente, antes de adicioná-lo.
signature-check-fingerprint = Confirme a impressão digital com o signatário, por telefone ou pessoalmente, antes de adicioná-lo.
signatures-title = Assinaturas de { $name }
signature-signed-by = Assinado por
signature-certificate-for = Certificado para
signature-as-certificate-says = { $subject }, conforme o certificado informa
signature-status = Status
signature-known = Conhecido
signature-not-known = Não: não é sua chave, nem a de um contato, nem um certificado em que o sistema confia
signature-fingerprint = Impressão digital
signature-certificate-fingerprint = Impressão digital do certificado
signature-issued-by = Emitido por
signature-algorithm = Algoritmo
signature-algorithm-post-quantum = { $name }, pós-quântico
signature-signed-at = Assinado em
signature-claimed = { $time }, segundo o signatário: não comprovado
signature-note = Observação
# { $note } comes from the engine, in English.
signature-cant-add = Não é possível adicioná-lo aos seus contatos: { $note }.
signature-untrusted = O sistema não confia neste certificado. Confirme a impressão digital com o signatário antes de confiar no que ele assinou.
signature = Assinatura
signature-line-certificate-for = certificado para { $subject }
signature-details = Detalhes…

job-adding-recovery-data = Adicionando dados de recuperação a { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } parece danificado. Os dados de recuperação dele podem corrigi-lo.
damage-looks-because = { $name } parece danificado: { $message }. Os dados de recuperação dele podem corrigi-lo.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = O que não pode ser corrigido está perdido: { $message }.
damage-reads-in-full = Todos os itens ainda podem ser lidos por completo.
damage-uncovered = { $name } está danificado em uma parte que os dados de recuperação dele não cobrem.
damage-uncovered-because = { $name } está danificado em uma parte que os dados de recuperação dele não cobrem: { $message }.
damage = Danos
repair-button = Reparar…
damage-has-recovery-data = Ele tem dados de recuperação, que podem corrigi-lo.
recovery-remove-question = Remover os dados de recuperação de { $name }?
recovery-remove-body = O BeeZip grava o arquivo compactado novamente sem eles, como faz ao condensar. Depois disso, Reparar não pode corrigir danos nele.
recovery-none = Nenhum
recovery-add-button = Adicionar dados de recuperação…
recovery-remove-hint = Gravar o arquivo compactado novamente sem os dados de recuperação dele
recovery-remove-button = Remover…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Os dados de recuperação permitem a { $mends }; { $before } → { $after }.
recovery-added = Dados de recuperação adicionados a { $name }
recovery-add-title = Adicionar dados de recuperação a { $name }
recovery-add-description = Os dados de recuperação permitem que Reparar reconstrua partes danificadas do arquivo compactado byte a byte. Eles são adicionados ao final do arquivo, então não precisam de senha, mantêm as assinaturas e não acrescentam uma versão.
recovery-adding = Adicionando…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Ele já tem dados de recuperação: { $line }. O que você adicionar cobre todo o arquivo compactado; o que ele já tem permanece até que o arquivo compactado seja condensado.
recovery-amount = Quantidade
recovery-amount-hint = Uma porcentagem do tamanho do arquivo compactado. Mais corrige mais danos, e acrescenta o mesmo tanto ao arquivo.

## Repairing a damaged .bhive.

repair-no-file = Escolha o arquivo a gravar.
repair-same-file = Escolha outro arquivo ou corrija-o no próprio local.
repair-lost = { $count ->
    [one] { $count } parte tinha mais danos do que os dados de recuperação corrigem e foi deixada como estava: os arquivos com bytes ali não podem ser lidos.
   *[other] { $count } partes tinham mais danos do que os dados de recuperação corrigem e foram deixadas como estavam: os arquivos com bytes ali não podem ser lidos.
}
repair-cut-short = Uma edição dele tinha sido interrompida: o arquivo compactado corrigido é revertido para a versão { $version }, a última completa ({ $before } → { $after }).
repair-nothing-mended = Nada em { $name } pôde ser corrigido.
repair-nothing-needed = Nada em { $name } precisava de correção.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Reconstrução byte a byte: { $rebuilt }.
repair-mended-where-it-is = { $name } foi corrigido no próprio local.
repair-title = Reparar { $name }
repair-showing = Mostrando o arquivo compactado corrigido
repair-open-it = Abri-lo
repair-mended-archive-label = O arquivo compactado corrigido:
repair-description = O BeeZip confere o arquivo compactado com os dados de recuperação dele e reconstrói o que está danificado, byte a byte.
repair-repairing = Reparando…
repair = Reparar
repair-mended-archive = Arquivo compactado corrigido
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Ao lado dele, como { $name }
repair-to-file = Em outro arquivo
repair-the-mended-archive = O arquivo compactado corrigido
repair-in-place = Sobre { $name }, no próprio local
repair-failing-disk = Em um disco com falhas, um novo arquivo em outro lugar é mais seguro.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Cancelado. Os arquivos que a tarefa tinha começado a gravar foram removidos.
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
    [0] Alteraria { $count } itens em { $name }
    [one] Alteraria { $count } item em { $name }
   *[other] Alteraria { $count } itens em { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } arquivo adicionado
   *[other] { $count } arquivos adicionados
}
edit-replaced = { $count ->
    [one] { $count } item substituído
   *[other] { $count } itens substituídos
}
edit-removed = { $count ->
    [one] { $count } item removido
   *[other] { $count } itens removidos
}
edit-renamed = { $count ->
    [one] { $count } item renomeado
   *[other] { $count } itens renomeados
}
# The last part was added files.
edit-done-to = { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name }: { $parts }
# The last part was removed entries.
edit-done-from = { $name }: { $parts }
edit-nothing = Nada mudou em { $name }
edit-unchanged = { $count ->
    [one] { $count } arquivo inalterado
   *[other] { $count } arquivos inalterados
}
edit-in-place = salvo no próprio arquivo
edit-copied = { $count ->
    [one] { $count } item copiado como estava
   *[other] { $count } itens copiados como estavam
}
edit-recompressed = { $count ->
    [one] { $count } item compactado novamente
   *[other] { $count } itens compactados novamente
}
edit-skipped = { $count ->
    [one] { $count } arquivo ignorado
   *[other] { $count } arquivos ignorados
}
edit-unencrypted = { $count ->
    [one] { $count } arquivo novo não criptografado
   *[other] { $count } arquivos novos não criptografados
}
summary-volumes = { $count ->
    [one] { $count } volume
   *[other] { $count } volumes
}
summary-extract-would = { $count ->
    [0] Extrairia { $count } itens para { $dest }
    [one] Extrairia { $count } item para { $dest }
   *[other] Extrairia { $count } itens para { $dest }
}
summary-skipped = { $count ->
    [one] { $count } ignorado
   *[other] { $count } ignorados
}
summary-renamed = { $count ->
    [one] { $count } renomeado
   *[other] { $count } renomeados
}
summary-extracted = { $count ->
    [0] { $count } arquivos extraídos, { $size }, para { $dest }
    [one] { $count } arquivo extraído, { $size }, para { $dest }
   *[other] { $count } arquivos extraídos, { $size }, para { $dest }
}
summary-create-would = { $count ->
    [0] Adicionaria { $count } itens
    [one] Adicionaria { $count } item
   *[other] Adicionaria { $count } itens
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [0] Gravado em { $what }: { $count } arquivos, { $before } compactados em { $after } ({ $ratio })
    [one] Gravado em { $what }: { $count } arquivo, { $before } compactados em { $after } ({ $ratio })
   *[other] Gravado em { $what }: { $count } arquivos, { $before } compactados em { $after } ({ $ratio })
}
summary-tested = { $count ->
    [0] Todos os { $count } itens estão OK ({ $size } lidos)
    [one] { $count } item está OK ({ $size } lidos)
   *[other] Todos os { $count } itens estão OK ({ $size } lidos)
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
    [one] { $name } condensado, mantendo { $count } versão
   *[other] { $name } condensado, mantendo { $count } versões
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Dados de recuperação adicionados a { $name }: { $mends }
summary-convert-would = { $count ->
    [0] Gravaria { $count } itens
    [one] Gravaria { $count } item
   *[other] Gravaria { $count } itens
}
summary-converted = { $count ->
    [0] Gravado em { $what }: { $count } arquivos, de { $before } para { $after }
    [one] Gravado em { $what }: { $count } arquivo, de { $before } para { $after }
   *[other] Gravado em { $what }: { $count } arquivos, de { $before } para { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } item que ele não comporta ficou de fora
   *[other] { $text }; { $count } itens que ele não comporta ficaram de fora
}
summary-opened = Aberto: { $path }
summary-wrote = Gravado em { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } forma de acesso, pós-quântica
       *[other] { $count } formas de acesso, todas pós-quânticas
    }
    [some] { $count ->
        [one] { $count } forma de acesso, clássica
       *[other] { $count } formas de acesso, algumas delas clássicas
    }
   *[none] { $count ->
        [0] { $count } formas de acesso
        [one] { $count } forma de acesso
       *[other] { $count } formas de acesso
    }
}
summary-signatures = { $count ->
    [0] Nenhuma assinatura agora
    [one] { $count } assinatura agora
   *[other] { $count } assinaturas agora
}
summary-folders = { $count ->
    [0] { $count } pastas abertas
    [one] { $count } pasta aberta
   *[other] { $count } pastas abertas
}
summary-projfs-on = Projected File System do Windows: ativado
summary-projfs-off = Projected File System do Windows: desativado
summary-projfs-restart_needed = Projected File System do Windows: ativado depois que o Windows reiniciar
summary-projfs-unsupported = Projected File System do Windows: não disponível aqui
summary-enabled-on = O Projected File System do Windows foi ativado
summary-enabled-restart_needed = O Projected File System do Windows foi ativado: ele funciona depois que o Windows reiniciar
summary-enabled-declined = O Projected File System do Windows não foi ativado: o Windows não obteve permissão
summary-key-made = Chave criada: { $name } ({ $fingerprint })
summary-key-added = Chave adicionada: { $name } ({ $fingerprint })
summary-key-deleted = Chave excluída: { $name }
summary-key-exported = Chave exportada
summary-keys = { $count ->
    [0] { $count } chaves
    [one] { $count } chave
   *[other] { $count } chaves
}
summary-certificates = { $count ->
    [0] { $count } certificados
    [one] { $count } certificado
   *[other] { $count } certificados
}
job-no-clipboard = Não foi possível acessar a área de transferência
job-no-clipboard-body = Selecione o texto da tarefa e copie-o.
job-copy-hint = Copiar o título, o resultado e o log da tarefa
job-copied = Copiado
job-progress-bytes = { $done } de { $total }
job-progress-entries = { $count ->
    [one] { $done } de { $count } item
   *[other] { $done } de { $count } itens
}
job-progress-entries-done = { $count ->
    [one] { $count } item
   *[other] { $count } itens
}
job-not-done = Não concluída
job-hide-log = Ocultar log
job-log = Log ({ $count })
job-show-report = Mostrar relatório
job-log-label = { $title }: log
job-log-more = { $count ->
    [one] Mais { $count } linha: Copiar inclui o log inteiro.
   *[other] Mais { $count } linhas: Copiar inclui o log inteiro.
}
jobs-none = Nenhuma tarefa
jobs-finished = { $count ->
    [one] { $count } tarefa concluída
   *[other] { $count } tarefas concluídas
}
jobs-running = { $count ->
    [one] { $count } tarefa em execução
   *[other] { $count } tarefas em execução
}
jobs = Tarefas
jobs-resize = Redimensionar as tarefas
jobs-clear = Limpar concluídas
jobs-hide = Ocultar
jobs-show = Mostrar
jobs-list = Lista de tarefas

## The report of an extraction that met unsafe entries.

report-title = Itens que não foram extraídos como estavam armazenados
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Ignorados ({ $count })
report-renamed = Renomeados ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = tornou-se
report-empty = O relatório está vazio.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Nada foi gravado. O que não pode ser corrigido está perdido; extrair ainda retira todos os arquivos que o dano não atinge.
job-window-not-extracted = Não extraído: ele foi alterado depois de ser assinado.
job-window-changed-title = { $name } foi alterado depois de ser assinado
job-window-dont-extract = Não extrair
job-window-extract-anyway = Extrair mesmo assim
job-window-changed-warning = O que você extrair pode não ser o que o signatário criou.
job-window-already-there = { $name } já existe
job-window-skip = Ignorar
job-window-keep-both = Manter ambos
job-window-replace = Substituir
job-window-add-to-it = Adicionar a ele
job-window-add-to-it-hint = “Adicionar a ele” adiciona os arquivos a ele, perguntando sobre os que ele já tem.
job-window-keep-both-hint = “Manter ambos” grava { $name } ao lado dele.
# How long a job has left: "2 min left".
job-time-left = Tempo restante: { $time }
job-window-open-folder = Abrir pasta
job-window-skipped = Ignorado: o arquivo compactado ficou como estava.
job-window-done = Concluído
job-window-cancelled = Cancelado
job-window-failed = { $title }: falhou
job-window-some-failed = { $failed ->
    [one] Concluído, mas { $failed } de { $count } falhou
   *[other] Concluído, mas { $failed } de { $count } falharam
}
# Which step runs: "2 of 3".
job-window-position = { $position } de { $count }
job-window-results = Resultados

## Password and overwrite prompts.

password-needed = Senha necessária
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” está criptografado.
password-this-job = O BeeZip a usa apenas nesta tarefa, e nunca a salva.
overwrite-Replace = Substituir
overwrite-ReplaceAll = Substituir tudo
overwrite-Skip = Ignorar
overwrite-SkipAll = Ignorar tudo
overwrite-Rename = Manter ambos
overwrite-already-in = { $name } já está em { $archive }
overwrite-exists = Já existe um arquivo com este nome
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “Substituir” coloca o novo arquivo no lugar dele; “Manter ambos” o adiciona com um novo nome, como “nome (1).txt”.
overwrite-extracting-hint = “Manter ambos” o extrai com um novo nome, como “nome (1).txt”.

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
bench-compression-speed = Velocidade de compactação
bench-decompression-speed = Velocidade de descompactação
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 thread · ■ alguns threads · ◆ todos os threads
bench-empty = Cada célula aparece aqui assim que termina.
bench-axis-compression = Velocidade de compactação, MB/s (escala logarítmica)
bench-axis-decompression = Velocidade de descompactação, MB/s (escala logarítmica)
bench-axis-size = Tamanho após a compactação (menor fica mais alto)
bench-tip-size = { $percent } do tamanho ({ $size })
bench-tip-compressing = Compactação: { $speed }, { $memory } de memória
bench-tip-decompressing = Descompactação: { $speed }, { $memory } de memória
bench-results = Resultados do teste de desempenho
bench-codec = Codec
bench-compressing = Compactação
bench-decompressing = Descompactação
bench-memory-compressing = Memória na compactação
bench-memory-decompressing = Memória na descompactação
bench-time = Tempo
# { $error } comes from the engine, in English.
bench-cell-failed = Falha: { $error }
bench-grid-default = Os codecs e níveis comuns (cerca de 10 segundos)
bench-grid-full = Todos os codecs em todos os níveis (alguns minutos)
bench-grid-threads = zstd e xz com 1, 4 e todos os threads (64 MB, cerca de um minuto)
bench = Teste de desempenho
bench-pick-title = Teste de desempenho com um arquivo
bench-description = Cada codec compacta e descompacta uma amostra na memória. Nada é gravado.
bench-sample = Amostra
bench-sample-own = A do próprio BeeZip: 8 MB de texto, JSON, código, tabelas binárias e bytes aleatórios
bench-sample-file = Um arquivo, lido em 16 fatias ao longo dele
bench-file = Arquivo
bench-cells-label = Células
bench-cancelled = { $cells ->
    [0] Cancelado após { $cells } células, { $secs } s.
    [one] Cancelado após { $cells } célula, { $secs } s.
   *[other] Cancelado após { $cells } células, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } célula em { $secs } s, em { $cpus } processadores lógicos.
   *[other] { $cells } células em { $secs } s, em { $cpus } processadores lógicos.
}
bench-failed = { $count } com falha.
bench-cell-of = Célula { $cell } de { $count }: { $current }
bench-preparing = Preparando a amostra…

## About BeeZip, and the update banner.

about-notices-failed = Não foi possível carregar os avisos. O THIRD_PARTY_NOTICES.md está ao lado do BeeZip.exe.
about-loading = Carregando…
about-checking = Verificando…
about-up-to-date = O BeeZip { $version } é a versão mais recente.
about-available-download = O BeeZip { $version } está disponível: o banner abaixo das guias o baixa.
about-available-install = O BeeZip { $version } está disponível: o banner abaixo das guias o instala.
about-store = A Microsoft Store mantém esta cópia do BeeZip atualizada.
about-check = Procurar atualizações
about-update-check = Verificação de atualizações
about-title = Sobre o BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, compilação { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, compilação { $profile }, commit { $commit }.
about-license = Licenciado sob MIT ou Apache-2.0, à sua escolha.
about-formats = Formatos
about-read = Leitura
about-encrypt = Criptografia
about-codecs = Codecs: { $codecs }. Todos os formatos podem ser divididos em volumes (“a.zip.001”…), e um arquivo compactado dividido abre a partir de qualquer uma das partes.
about-notices = Avisos de terceiros
update-downloading-share = Baixando… { $share }
update-downloading = Baixando…
update-waiting = { $count ->
    [one] Aguardando uma tarefa terminar…
   *[other] Aguardando { $count } tarefas terminarem…
}
update-installing = Instalando; o BeeZip será reiniciado…
update-available = O BeeZip { $version } está disponível.
update-whats-new = Novidades
update-download = Baixar
update-when-jobs-finish = Atualizar quando as tarefas terminarem
update-and-restart = Atualizar e reiniciar

## Copy as CLI.

cli-no-clipboard = Não foi possível acessar a área de transferência. Selecione a linha acima e copie-a.
cli-copy-hint = Copiar o comando beezip que faz o mesmo
cli-copy = Copiar como CLI
cli-password-left-out = A senha fica de fora; o comando a pede.

## The preview pane.

preview-too-big = Esta imagem tem mais de 16 MB, grande demais para visualizar. Extraia-a para abri-la.
preview-cancelled = A visualização foi cancelada.
preview-first-64k = Mostrando os primeiros 64 KB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Alguns bytes não eram UTF-8 e aparecem como �.
preview-load-more = Carregar mais
preview-sha256-no-clipboard = Selecione o SHA-256 e copie-o.
preview-copy-sha256 = Copiar o SHA-256
preview-copy-sha256-hint = Copiar o SHA-256 do arquivo
preview-select = Selecione um arquivo para visualizá-lo.
preview-solid = Este arquivo compactado é sólido: visualizar um arquivo decodifica tudo o que está armazenado antes dele no bloco, o que pode levar algum tempo.
preview-files = Visualizar arquivos

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Comandos
palette-placeholder = Digite um comando ou ação…
palette-no-match = Nenhum comando corresponde.
# The list of what matches what was typed, for screen readers.
palette-matches = Sugestões
form-no-arguments = Este comando não aceita argumentos.
form-choose = Escolher…
form-default = Padrão
form-one-per-line = Um por linha

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (clique duas vezes para a largura padrão)
splitter-hint-height = { $label } (clique duas vezes para a altura padrão)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Abre arquivos compactados, pós-quântica (age1pq1…)
key-kind-classic = Abre arquivos compactados, clássica (age1…), para ferramentas age mais antigas
key-kind-signing = Assina arquivos compactados (bzsig1…)
key-kind-short-post-quantum = Abre arquivos compactados, pós-quântica
key-kind-short-classic = Abre arquivos compactados, clássica
key-kind-short-signing = Assina arquivos compactados
key-kind-short-certificate = Certificado
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, emitido por { $issuer }
contact-certificate-self = { $who }, autoassinado
contact-certificate-until = { $text }, válido até { $day }
contact-certificate-expired = { $text }, expirou em { $day }
keys-sealed-windows = As chaves privadas ficam lacradas pelo Windows para sua conta e nunca saem deste computador, a menos que você faça backup delas.
keys-sealed-macos = As chaves privadas ficam no seu chaveiro de início de sessão e nunca saem deste Mac, a menos que você faça backup delas.
keys-sealed-other = As chaves privadas ficam em arquivos que só você pode ler, como o age e o ssh fazem com as deles.
keys-no-clipboard-body = Clique na janela e tente novamente.
keys-backup-title = Fazer backup de { $name }
keys-backup-description = Qualquer pessoa que tenha isto pode abrir o que a chave abre, ou assinar como você. Guarde-a offline, em um lugar seguro.
keys-private-copied = Chave privada copiada
keys-certificate-copied = Certificado de { $name } copiado
keys-public-copied = Chave pública de { $name } copiada
keys-show-private-question = Mostrar a chave privada de { $name }?
keys-show-private-body = { $signing ->
    [yes] Qualquer pessoa que a tenha pode abrir o que ela abre, ou assinar como você.
   *[no] Qualquer pessoa que a tenha pode abrir o que ela abre.
}
keys-show-it = Mostrar
keys-delete-own-signing = Você não poderá mais assinar com esta chave.
keys-delete-own = Os arquivos compactados que só esta chave abre não poderão mais ser abertos.
keys-delete-contact = Os arquivos compactados que você criar não oferecerão mais esta chave.
keys-delete-question = Excluir { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, adicionada em { $date }
# { $reason } comes from the system, in English.
keys-refused = Reconhece as assinaturas; não é possível criptografar arquivos compactados para este contato: { $reason }
keys-copy-certificate = Copiar o certificado de { $name }
keys-copy-public = Copiar a chave pública de { $name }
keys-copy-certificate-hint = Copiar o certificado (PEM)
keys-copy-public-hint = Copiar a chave pública, para compartilhar
keys-backup-hint = Mostrar a chave privada, para backup
keys-backup = Fazer backup…
keys-delete-name = Excluir { $name }
keys-ready = A chave { $name } está pronta
keys-ready-signing = Escolha-a em Assinar com.
keys-ready-share = Compartilhe a chave pública dela para que outras pessoas possam criptografar para você.
keys-make = Criar uma chave
keys-name-placeholder = Um nome, como Trabalho
keys-what-for = Para que ela serve
keys-make-button = Criar
keys-add = Adicionar uma chave ou certificado
filter-keys-certificates = Chaves e certificados
keys-one-of-yours = { $name } é uma das suas chaves
keys-add-hint = Uma chave pública (age1…, age1pq1…, bzsig1…) ou o certificado de alguém (.cer, .crt, .der, .pem) passa a ser um contato; uma chave privada passa a ser sua.
keys-whose = De quem é
keys-paste-instead = Colar em vez disso
keys-key = Chave
keys-paste-placeholder = Cole a chave ou o certificado aqui
keys-from-file = De um arquivo…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Pode criptografar para ele e assinar com ele
certificate-can-encrypt = Pode criptografar para ele
certificate-can-sign = Pode assinar com ele
certificate-cant = Não pode ser usado
certificate-key-software = a chave privada dele está aqui
certificate-key-smart-card = a chave privada dele está em um cartão inteligente
certificate-key-tpm = a chave privada dele está no TPM
certificate-key-file = a chave privada dele está em um arquivo
certificate-no-key = nenhuma chave privada aqui
certificate-untrusted = o sistema não confia nele
certificate-expired = expirado
certificates-list-failed = Não foi possível listar os certificados: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Nenhum certificado em Pessoal ou Outras Pessoas pode criptografar ou assinar.
certificates-none-macos = Nenhum certificado no seu Chaveiro pode criptografar ou assinar.
certificates-none-other = No Linux, os certificados vêm de arquivos: escolha um em Pessoas e chaves.
certificates-title = Certificados
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Emitido por { $issuer }, { $algorithm }, válido até { $date }
certificate-line-store = Emitido por { $issuer }, { $algorithm }, válido até { $date }, em { $store }
certificate-store-other-people = Outras Pessoas
certificate-store-personal = Pessoal
certificate-cant-encrypt = Não pode criptografar: { $reason }
keys-yours = Suas chaves
# { $sealed } says where the private keys are kept.
keys-yours-description = Chaves para as quais é possível criptografar arquivos compactados, e chaves que os assinam. { $sealed }
keys-list-failed = Não foi possível listar suas chaves: { $error }
keys-none = Nenhuma chave ainda.
keys-contacts = Contatos
keys-contacts-description = Chaves públicas e certificados de outras pessoas, por nome, para criptografar para elas e reconhecer as assinaturas delas.
keys-no-contacts = Nenhum contato ainda.
certificates-description = Os certificados do sistema que podem criptografar ou assinar arquivos compactados.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = caminho que sai da pasta com ..
skip-reason-outside-dest = fora do destino
skip-reason-links-disabled = links desativados
skip-reason-link-outside = link para fora do destino
skip-reason-link-target-missing = destino do link ausente
skip-reason-invalid-path = caminho inválido
skip-reason-unsupported = sem suporte
skip-reason-unreadable = ilegível
skip-reason-exists = já existe
skip-reason-not-newer = não é mais recente
skip-reason-blocked = bloqueado
skip-reason-link-failed = falha ao criar o link
