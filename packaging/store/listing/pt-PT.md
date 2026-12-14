<!--
BeeZip's Microsoft Store listing in European Portuguese (pt-PT), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Português (Portugal)

## ShortDescription

Abra, extraia e crie arquivos a partir do menu de contexto do Explorador de Ficheiros ou de uma aplicação de ambiente de trabalho rápida: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, discos virtuais e dezenas de outros formatos, além do formato próprio do BeeZip, o .bhive, com encriptação, assinaturas e dados de recuperação. Em 33 idiomas. Inclui a linha de comandos `beezip` e um servidor MCP para assistentes de IA.

## Description

O BeeZip é um gestor de arquivos para Windows, em PCs com processador Intel, AMD ou ARM. Clique com o botão direito do rato em ficheiros no Explorador de Ficheiros para os extrair ou comprimir, ou abra arquivos na janela do próprio BeeZip para ver o que contêm, pré-visualizá-los, extraí-los, editá-los e convertê-los.

O menu de contexto do Explorador de Ficheiros, no Windows 10 e 11

Abrir com o BeeZip, Abrir como pasta, Extrair aqui, Extrair para "a\", Extrair para…, Testar arquivo, Adicionar a "a.zip", Adicionar a "a.bhive", Adicionar a "a.7z", Adicionar a "a.tar.zst" e Comprimir para…, em ficheiros e pastas, um ou vários, além de Fechar num arquivo que abriu como pasta. Extrair aqui é inteligente: um arquivo com mais de um item vai para uma pasta com o nome dele. Cada tarefa tem uma pequena janela com o progresso, a palavra-passe quando é necessária e o que fazer com os ficheiros que já existem. Escolha nas Definições os itens que aparecem. Com o painel de pré-visualização do Explorador de Ficheiros aberto, selecionar um arquivo mostra o que contém.

Uma aplicação de ambiente de trabalho para arquivos grandes

Separadores, um por arquivo, com uma árvore de pastas, as entradas e uma pré-visualização de texto, hexadecimal ou imagens. Um milhão de entradas aparecem na lista sem pausas. Extraia tudo ou o que selecionar, arraste entradas para o Explorador de Ficheiros, abra uma entrada na respetiva aplicação e coloque as alterações de volta no arquivo. Edite arquivos zip, 7z, tar, cpio e ar no próprio ficheiro e atualize um arquivo a partir de uma pasta no disco: os ficheiros novos e alterados são incluídos. Testar, Informações, Converter e Teste de desempenho. Temas claro e escuro. Abra um arquivo como uma pasta que qualquer programa pode utilizar e coloque as alterações de volta no arquivo quando a fechar.

O formato próprio do BeeZip: .bhive

Um .bhive pode ser encriptado, incluindo os nomes, com qualquer número de formas de acesso: uma palavra-passe, uma chave de recuperação de 48 dígitos, a chave pública de alguém, um certificado ou uma chave guardada no TPM deste PC. Pode ser assinado, para mostrar quem o criou. Pode incluir dados de recuperação que corrigem danos. Adicionar-lhe ficheiros escreve apenas o que adiciona, e cada edição é mantida como uma versão. Cada ficheiro tem um SHA-256, e um ficheiro que o arquivo já contém é guardado uma só vez.

Formatos

Lê e escreve .bhive, zip (com AES-256), 7z (com AES-256 que oculta os nomes), tar, cpio, ar, CAB, ISO 9660, squashfs e DMG, e tar com gzip, bzip2, xz, Zstandard, LZ4, Brotli e outros. Lê RAR 1.5 a 7, pacotes Debian, RPM, LHA, UDF e XAR, imagens WIM e ESD do Windows, instaladores MSI e os respetivos patches, transformações e módulos de intercalação, instaladores NSIS, ficheiros de ajuda CHM, discos virtuais (VHD, VHDX, VMDK, QCOW2, VDI) e os discos e sistemas de ficheiros que contêm (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Os arquivos divididos e autoextraíveis abrem-se a partir de qualquer parte. O BeeZip lê todos estes formatos sozinho e não executa nenhum outro programa.

Seguro por predefinição

Os caminhos que tentam sair da pasta para onde extrai são recusados, os ficheiros escritos em parte são removidos quando uma tarefa é cancelada, os ficheiros transferidos mantêm a marca da Web do Windows quando são extraídos, e limites que pode alterar travam arquivos que se expandem de forma desproporcionada.

No seu idioma

A aplicação, o menu do Explorador de Ficheiros e o painel de pré-visualização seguem o idioma de apresentação do Windows, ou o que escolher nas Definições: inglês, búlgaro, chinês (simplificado e tradicional), croata, checo, dinamarquês, neerlandês, estónio, finlandês, francês, alemão, grego, húngaro, italiano, japonês, coreano, letão, lituano, norueguês, polaco, português (Brasil e Portugal), romeno, russo, sérvio, eslovaco, esloveno, espanhol, sueco, tailandês, turco e ucraniano. A linha de comandos fica em inglês.

Para a linha de comandos e assistentes de IA

`beezip` funciona em qualquer terminal: listar, extrair, criar, testar e converter, com saída JSON para scripts. `beezip mcp` disponibiliza os mesmos comandos a assistentes de IA como o Claude, escrevendo apenas nas pastas que permitir.

O BeeZip é código aberto, sob a Licença MIT ou a Licença Apache 2.0, à sua escolha.

## Features

1. Extrair e comprimir a partir do menu de contexto do Explorador de Ficheiros, no Windows 10 e 11
2. Extrair aqui inteligente: uma pasta por arquivo quando este contém mais de um item
3. Abre zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, discos virtuais e dezenas de outros formatos
4. Cria .bhive, zip e 7z com encriptação, e tar com gzip, xz, Zstandard e outros
5. Uma aplicação de ambiente de trabalho com separadores, árvore de pastas, pré-visualizações e um milhão de entradas sem pausas
6. Editar arquivos .bhive, zip, 7z e tar: adicionar, eliminar e mudar o nome de entradas no próprio ficheiro
7. Arrastar entradas para o Explorador de Ficheiros, ou abrir uma na respetiva aplicação e colocar as alterações de volta no arquivo
8. A linha de comandos `beezip` em qualquer terminal, com saída JSON para scripts
9. Um servidor MCP para assistentes de IA, limitado às pastas que permitir
10. Seguro por predefinição: caminhos que tentam sair recusados, marca da Web mantida, tarefas canceladas limpas
11. Temas claro e escuro, uma paleta de comandos e Copiar como CLI em todas as caixas de diálogo
12. Código aberto, sem anúncios, sem contas e sem recolha de dados
13. Encriptar um .bhive com uma palavra-passe, chaves públicas, certificados ou o TPM deste PC, e assiná-lo
14. Dados de recuperação que corrigem um .bhive danificado, e uma versão guardada por cada edição
15. Ver o que um arquivo contém no painel de pré-visualização do Explorador de Ficheiros
16. Abrir um arquivo como uma pasta que qualquer programa pode utilizar
17. Em 33 idiomas, segundo o idioma de apresentação do Windows ou a sua escolha nas Definições

## SearchTerms

- zip
- 7z
- rar
- arquivo
- extrair
- comprimir
- descomprimir

## ReleaseNotes

O BeeZip 1.0.0, a primeira versão estável. Agora em 33 idiomas e em PCs com processador ARM. Os arquivos abrem-se como pastas que qualquer programa pode utilizar, o painel de pré-visualização do Explorador de Ficheiros mostra o que um arquivo contém, e um .bhive mantém cada edição como uma versão e pode incluir dados de recuperação que corrigem danos.

## AdditionalLicenseTerms

O BeeZip é código aberto, licenciado sob a Licença MIT ou a Licença Apache 2.0, à sua escolha. Código-fonte e textos das licenças: https://github.com/JoshClose/BeeZip
