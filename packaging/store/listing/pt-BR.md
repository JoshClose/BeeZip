<!--
BeeZip's Microsoft Store listing in Brazilian Portuguese (pt-BR), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Português (Brasil)

## ShortDescription

Abra, extraia e crie arquivos compactados pelo menu de contexto do Explorador de Arquivos ou por um aplicativo de área de trabalho rápido: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, discos virtuais e dezenas de outros, além do formato próprio do BeeZip, o .bhive, com criptografia, assinaturas e dados de recuperação. Em 33 idiomas. Inclui a linha de comando `beezip` e um servidor MCP para assistentes de IA.

## Description

O BeeZip é um gerenciador de arquivos compactados para Windows, em computadores com processador Intel, AMD ou ARM. Clique com o botão direito do mouse em arquivos no Explorador de Arquivos para extraí-los ou compactá-los, ou abra arquivos compactados na janela do próprio BeeZip para ver o conteúdo, visualizar, extrair, editar e converter.

O menu de contexto do Explorador de Arquivos, no Windows 10 e 11

Abrir com o BeeZip, Abrir como pasta, Extrair aqui, Extrair para "a\", Extrair para…, Testar arquivo compactado, Adicionar a "a.zip", Adicionar a "a.bhive", Adicionar a "a.7z", Adicionar a "a.tar.zst" e Compactar para…, em arquivos e pastas, um ou vários, além de Fechar em um arquivo compactado que você abriu como pasta. Extrair aqui é inteligente: um arquivo compactado com mais de um item vai para uma pasta com o nome dele. Cada tarefa ganha uma pequena janela com o progresso, a senha quando necessária e o que fazer com os arquivos que já existem. Escolha em Configurações quais itens aparecem. Com o painel de visualização do Explorador de Arquivos aberto, selecionar um arquivo compactado mostra o conteúdo dele.

Um aplicativo de área de trabalho para arquivos compactados grandes

Guias, uma por arquivo compactado, com uma árvore de pastas, os itens e uma visualização de texto, hexadecimal ou imagens. Um milhão de itens são listados sem pausa. Extraia tudo ou o que você selecionar, arraste itens para o Explorador de Arquivos, abra um item no aplicativo dele e coloque suas alterações de volta. Edite arquivos zip, 7z, tar, cpio e ar no próprio local e atualize um arquivo compactado a partir de uma pasta no disco: os arquivos novos e alterados são incluídos. Testar, Informações, Converter e Teste de desempenho. Temas claro e escuro. Abra um arquivo compactado como uma pasta que qualquer programa pode usar, e coloque suas alterações de volta nele ao fechá-la.

O formato próprio do BeeZip: .bhive

Um .bhive pode ser criptografado, inclusive os nomes, com quantas formas de acesso você quiser: uma senha, uma chave de recuperação de 48 dígitos, a chave pública de alguém, um certificado ou uma chave guardada no TPM deste computador. Ele pode ser assinado, para mostrar quem o criou. Pode levar dados de recuperação que corrigem danos. Adicionar a ele grava apenas o que você adiciona, e cada edição é mantida como uma versão. Cada arquivo tem um SHA-256, e um arquivo que o arquivo compactado já contém é armazenado uma única vez.

Formatos

Lê e grava .bhive, zip (com AES-256), 7z (com AES-256 que oculta os nomes), tar, cpio, ar, CAB, ISO 9660, squashfs e DMG, e tar com gzip, bzip2, xz, Zstandard, LZ4, Brotli e outros. Lê RAR 1.5 a 7, pacotes Debian, RPMs, LHA, UDF e XAR, imagens WIM e ESD do Windows, instaladores MSI e seus patches, transformações e módulos de mesclagem, instaladores NSIS, arquivos de ajuda CHM, discos virtuais (VHD, VHDX, VMDK, QCOW2, VDI) e os discos e sistemas de arquivos dentro deles (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Arquivos compactados divididos e autoextraíveis abrem a partir de qualquer parte. O BeeZip lê todos eles por conta própria e não executa nenhum outro programa.

Cuidadoso por padrão

Caminhos que tentam escapar da pasta de destino são recusados, arquivos gravados pela metade são removidos quando uma tarefa é cancelada, arquivos baixados mantêm a marca da Web do Windows ao serem extraídos, e limites que você pode alterar barram arquivos compactados que se expandem de forma desproporcional.

No seu idioma

O aplicativo, o menu do Explorador de Arquivos e o painel de visualização seguem o idioma de exibição do Windows, ou o que você escolher em Configurações: alemão, búlgaro, chinês (simplificado e tradicional), coreano, croata, dinamarquês, eslovaco, esloveno, espanhol, estoniano, finlandês, francês, grego, holandês, húngaro, inglês, italiano, japonês, letão, lituano, norueguês, polonês, português (Brasil e Portugal), romeno, russo, sérvio, sueco, tailandês, tcheco, turco e ucraniano. A linha de comando continua em inglês.

Para a linha de comando e assistentes de IA

O `beezip` funciona em qualquer terminal: listar, extrair, criar, testar e converter, com saída JSON para scripts. O `beezip mcp` oferece os mesmos comandos a assistentes de IA como o Claude, gravando apenas nas pastas que você permitir.

O BeeZip é de código aberto, sob a Licença MIT ou a Licença Apache 2.0, à sua escolha.

## Features

1. Extraia e compacte pelo menu de contexto do Explorador de Arquivos, no Windows 10 e 11
2. Extrair aqui inteligente: uma pasta por arquivo compactado quando ele contém mais de um item
3. Abre zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, discos virtuais e dezenas de outros
4. Cria .bhive, zip e 7z com criptografia, e tar com gzip, xz, Zstandard e outros
5. Um aplicativo de área de trabalho com guias, árvore de pastas, visualizações e um milhão de itens sem pausa
6. Edite arquivos .bhive, zip, 7z e tar: adicione, exclua e renomeie itens no próprio local
7. Arraste itens para o Explorador de Arquivos, ou abra um no aplicativo dele e coloque suas alterações de volta
8. A linha de comando `beezip` em qualquer terminal, com saída JSON para scripts
9. Um servidor MCP para assistentes de IA, restrito às pastas que você permitir
10. Seguro por padrão: caminhos que tentam escapar são recusados, a marca da Web é mantida e tarefas canceladas são limpas
11. Temas claro e escuro, uma paleta de comandos e Copiar como CLI em todas as caixas de diálogo
12. Código aberto, sem anúncios, sem contas e sem coleta de dados
13. Criptografe um .bhive com uma senha, chaves públicas, certificados ou o TPM deste computador, e assine-o
14. Dados de recuperação que corrigem um .bhive danificado, e uma versão mantida para cada edição
15. Veja o conteúdo de um arquivo compactado no painel de visualização do Explorador de Arquivos
16. Abra um arquivo compactado como uma pasta que qualquer programa pode usar
17. Em 33 idiomas, seguindo o idioma de exibição do Windows ou a sua escolha em Configurações

## SearchTerms

- zip
- 7z
- rar
- descompactar
- compactar
- extrair
- compactador

## ReleaseNotes

O BeeZip 1.0.0, a primeira versão estável. Agora em 33 idiomas e em computadores com processador ARM. Arquivos compactados abrem como pastas que qualquer programa pode usar, o painel de visualização do Explorador de Arquivos mostra o conteúdo de um arquivo compactado, e um .bhive mantém cada edição como uma versão e pode levar dados de recuperação que corrigem danos.

## AdditionalLicenseTerms

O BeeZip é de código aberto, licenciado sob a Licença MIT ou a Licença Apache 2.0, à sua escolha. Código-fonte e textos das licenças: https://github.com/JoshClose/BeeZip
