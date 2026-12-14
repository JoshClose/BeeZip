<!--
BeeZip's Microsoft Store listing in French (fr), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Français

## ShortDescription

Ouvrez, extrayez et créez des archives depuis le menu contextuel de l'Explorateur de fichiers ou une application de bureau rapide : zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, disques virtuels et des dizaines d'autres formats, ainsi que le format .bhive propre à BeeZip, avec chiffrement, signatures et données de récupération. En 33 langues. Une ligne de commande `beezip` et un serveur MCP pour les assistants IA sont inclus.

## Description

BeeZip est un gestionnaire d'archives pour Windows, sur les PC à processeur Intel, AMD ou ARM. Cliquez avec le bouton droit sur des fichiers dans l'Explorateur de fichiers pour les extraire ou les compresser, ou ouvrez des archives dans la fenêtre de BeeZip pour voir leur contenu, les prévisualiser, les extraire, les modifier et les convertir.

Le menu contextuel de l'Explorateur de fichiers, sous Windows 10 et 11

Ouvrir avec BeeZip, Ouvrir comme dossier, Extraire ici, Extraire vers « a\ », Extraire vers…, Tester l'archive, Ajouter à « a.zip », Ajouter à « a.bhive », Ajouter à « a.7z », Ajouter à « a.tar.zst » et Compresser vers…, sur des fichiers et des dossiers, un seul ou plusieurs, ainsi que Fermer sur une archive que vous avez ouverte comme dossier. Extraire ici est intelligent : une archive contenant plus d'un élément est extraite dans un dossier portant son nom. Chaque tâche a sa petite fenêtre, avec sa progression, le mot de passe quand il en faut un, et le choix à faire pour les fichiers déjà présents. Choisissez dans les paramètres les éléments à afficher. Quand le volet de visualisation de l'Explorateur de fichiers est ouvert, sélectionner une archive affiche son contenu.

Une application de bureau pour les grandes archives

Des onglets, un par archive, avec une arborescence de dossiers, les entrées et un aperçu du texte, en hexadécimal ou des images. Un million d'entrées s'affichent sans attente. Extrayez tout ou seulement la sélection, faites glisser des entrées vers l'Explorateur de fichiers, ouvrez une entrée dans son application et réintégrez vos modifications. Modifiez directement les archives zip, 7z, tar, cpio et ar, et mettez à jour une archive depuis un dossier sur le disque : les fichiers nouveaux et modifiés y sont intégrés. Test, Informations, Conversion et Banc d'essai. Thèmes clair et sombre. Ouvrez une archive comme un dossier utilisable par n'importe quel programme, et réintégrez-y vos modifications quand vous la fermez.

Le format propre à BeeZip : .bhive

Une archive .bhive peut être chiffrée, noms compris, avec autant d'accès que vous le souhaitez : un mot de passe, une clé de récupération de 48 chiffres, la clé publique de quelqu'un, un certificat ou une clé conservée dans le TPM de ce PC. Elle peut être signée, pour montrer qui l'a créée. Elle peut contenir des données de récupération qui réparent les dégâts. Un ajout n'écrit que ce que vous ajoutez, et chaque modification est conservée comme une version. Chaque fichier a un SHA-256, et un fichier que l'archive contient déjà n'est stocké qu'une fois.

Formats

Lit et écrit .bhive, zip (avec AES-256), 7z (avec un AES-256 qui masque les noms), tar, cpio, ar, CAB, ISO 9660, squashfs et DMG, ainsi que tar sous gzip, bzip2, xz, Zstandard, LZ4, Brotli et plus encore. Lit RAR 1.5 à 7, les paquets Debian, les RPM, LHA, UDF et XAR, les images WIM et ESD de Windows, les packages MSI et leurs correctifs, transformations et modules de fusion, les programmes d'installation NSIS, les fichiers d'aide CHM, les disques virtuels (VHD, VHDX, VMDK, QCOW2, VDI) et les disques et systèmes de fichiers qu'ils contiennent (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Les archives fractionnées et auto-extractibles s'ouvrent depuis n'importe laquelle de leurs parties. BeeZip lit lui-même chacun de ces formats et n'exécute aucun autre programme.

Prudent par défaut

Les chemins qui tentent de sortir du dossier d'extraction sont refusés, les fichiers partiellement écrits sont supprimés quand une tâche est annulée, les fichiers que vous téléchargez gardent la marque du Web de Windows une fois extraits, et des limites modifiables arrêtent les archives qui grossissent de façon démesurée.

Dans votre langue

L'application, le menu de l'Explorateur de fichiers et le volet de visualisation suivent la langue d'affichage de Windows, ou celle que vous choisissez dans les paramètres : allemand, anglais, bulgare, chinois (simplifié et traditionnel), coréen, croate, danois, espagnol, estonien, finnois, français, grec, hongrois, italien, japonais, letton, lituanien, néerlandais, norvégien, polonais, portugais (Brésil et Portugal), roumain, russe, serbe, slovaque, slovène, suédois, tchèque, thaï, turc et ukrainien. La ligne de commande reste en anglais.

Pour la ligne de commande et les assistants IA

`beezip` fonctionne dans n'importe quel terminal : lister, extraire, créer, tester et convertir, avec une sortie JSON pour les scripts. `beezip mcp` met les mêmes commandes à la disposition des assistants IA comme Claude, en n'écrivant que dans les dossiers que vous autorisez.

BeeZip est open source, sous la licence MIT ou la licence Apache 2.0, à votre choix.

## Features

1. Extrayez et compressez depuis le menu contextuel de l'Explorateur de fichiers, sous Windows 10 et 11
2. Extraire ici intelligent : un dossier par archive quand elle contient plus d'un élément
3. Ouvre zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, les disques virtuels et des dizaines d'autres formats
4. Crée des archives .bhive, zip et 7z avec chiffrement, et tar avec gzip, xz, Zstandard et plus encore
5. Une application de bureau avec onglets, arborescence de dossiers, aperçus et un million d'entrées sans attente
6. Modifiez les archives .bhive, zip, 7z et tar : ajoutez, supprimez et renommez des entrées directement
7. Faites glisser des entrées vers l'Explorateur de fichiers, ou ouvrez-en une dans son application et réintégrez vos modifications
8. La ligne de commande `beezip` dans n'importe quel terminal, avec une sortie JSON pour les scripts
9. Un serveur MCP pour les assistants IA, limité aux dossiers que vous autorisez
10. Sûr par défaut : chemins qui sortent du dossier refusés, marque du Web conservée, tâches annulées nettoyées
11. Thèmes clair et sombre, palette de commandes et « Copier en tant que commande » dans chaque boîte de dialogue
12. Open source, sans publicité, sans compte et sans collecte de données
13. Chiffrez une archive .bhive avec un mot de passe, des clés publiques, des certificats ou le TPM de ce PC, et signez-la
14. Des données de récupération qui réparent une archive .bhive endommagée, et une version conservée à chaque modification
15. Voyez le contenu d'une archive dans le volet de visualisation de l'Explorateur de fichiers
16. Ouvrez une archive comme un dossier utilisable par n'importe quel programme
17. En 33 langues, selon la langue d'affichage de Windows ou votre choix dans les paramètres

## SearchTerms

- zip
- 7z
- rar
- archive
- extraire
- compresser
- décompresser

## ReleaseNotes

BeeZip 1.0.0, la première version stable. Désormais en 33 langues et sur les PC à processeur ARM. Les archives s'ouvrent comme des dossiers utilisables par n'importe quel programme, le volet de visualisation de l'Explorateur de fichiers affiche le contenu d'une archive, et une archive .bhive conserve chaque modification comme une version et peut contenir des données de récupération qui réparent les dégâts.

## AdditionalLicenseTerms

BeeZip est open source, sous la licence MIT ou la licence Apache 2.0, à votre choix. Code source et textes des licences : https://github.com/JoshClose/BeeZip
