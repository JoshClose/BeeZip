<!--
BeeZip's Microsoft Store listing in Italian (it), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Italiano

## ShortDescription

Apri, estrai e crea archivi dal menu di scelta rapida di Esplora file o da una veloce app desktop: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, dischi virtuali e decine di altri formati, oltre al formato .bhive di BeeZip, con crittografia, firme e dati di ripristino. In 33 lingue. Include la riga di comando `beezip` e un server MCP per gli assistenti di IA.

## Description

BeeZip è un gestore di archivi per Windows, sui PC con processore Intel, AMD o ARM. Fai clic con il pulsante destro del mouse sui file in Esplora file per estrarli o comprimerli, oppure apri gli archivi nella finestra di BeeZip per esplorarne il contenuto, visualizzarne l'anteprima, estrarli, modificarli e convertirli.

Il menu di scelta rapida di Esplora file, in Windows 10 e 11

Apri con BeeZip, Apri come cartella, Estrai qui, Estrai in "a\", Estrai in…, Verifica archivio, Aggiungi a "a.zip", Aggiungi a "a.bhive", Aggiungi a "a.7z", Aggiungi a "a.tar.zst" e Comprimi in…, su uno o più file e cartelle, oltre a Chiudi su un archivio che hai aperto come cartella. Estrai qui è intelligente: un archivio che contiene più di un elemento viene estratto in una cartella con il suo nome. Ogni operazione ha una piccola finestra con l'avanzamento, la password quando serve e la scelta su cosa fare con i file già presenti. Scegli quali elementi mostrare in Impostazioni. Con il riquadro di anteprima di Esplora file aperto, selezionando un archivio ne vedi il contenuto.

Un'app desktop per archivi di grandi dimensioni

Schede, una per archivio, con un albero delle cartelle, le voci e un'anteprima di testo, esadecimale o immagini. Un milione di voci elencate senza attese. Estrai tutto o solo ciò che selezioni, trascina le voci in Esplora file, apri una voce nella sua app e salva le modifiche nell'archivio. Modifica sul posto archivi zip, 7z, tar, cpio e ar, e aggiorna un archivio da una cartella sul disco: i file nuovi e modificati vengono inseriti. Verifica, Informazioni, Converti e Benchmark. Temi chiaro e scuro. Apri un archivio come cartella utilizzabile da qualsiasi programma e reinserisci le modifiche nell'archivio quando la chiudi.

Il formato di BeeZip: .bhive

Un archivio .bhive può essere crittografato, nomi compresi, con un numero qualsiasi di metodi di accesso: una password, una chiave di ripristino di 48 cifre, la chiave pubblica di qualcuno, un certificato o una chiave conservata nel TPM di questo PC. Può essere firmato, per mostrare chi l'ha creato. Può includere dati di ripristino che riparano i danni. Quando vi aggiungi dei file, viene scritto solo ciò che aggiungi e ogni modifica viene conservata come versione. Ogni file ha uno SHA-256 e un file già presente nell'archivio viene memorizzato una sola volta.

Formati

Legge e scrive .bhive, zip (con AES-256), 7z (con AES-256 che nasconde i nomi), tar, cpio, ar, CAB, ISO 9660, squashfs e DMG, e tar con gzip, bzip2, xz, Zstandard, LZ4, Brotli e altri. Legge RAR dalla 1.5 alla 7, pacchetti Debian, RPM, LHA, UDF e XAR, immagini WIM ed ESD di Windows, programmi di installazione MSI con le relative patch, trasformazioni e moduli di unione, programmi di installazione NSIS, file della Guida CHM, dischi virtuali (VHD, VHDX, VMDK, QCOW2, VDI) e i dischi e i file system al loro interno (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Gli archivi suddivisi e autoestraenti si aprono da qualsiasi parte. BeeZip legge tutti questi formati da solo e non esegue altri programmi.

Sicuro per impostazione predefinita

I percorsi che tentano di uscire dalla cartella di estrazione vengono rifiutati, i file scritti in parte vengono rimossi quando un'operazione viene annullata, i file scaricati mantengono il contrassegno del Web di Windows quando vengono estratti e limiti modificabili bloccano gli archivi che si espandono a dismisura.

Nella tua lingua

L'app, il menu di Esplora file e il riquadro di anteprima seguono la lingua di visualizzazione di Windows o quella che scegli in Impostazioni: bulgaro, ceco, cinese (semplificato e tradizionale), coreano, croato, danese, estone, finlandese, francese, giapponese, greco, inglese, italiano, lettone, lituano, norvegese, olandese, polacco, portoghese (Brasile e Portogallo), rumeno, russo, serbo, slovacco, sloveno, spagnolo, svedese, tedesco, thailandese, turco, ucraino e ungherese. La riga di comando resta in inglese.

Per la riga di comando e gli assistenti di IA

`beezip` funziona in qualsiasi terminale: elenca, estrai, crea, verifica e converti, con output JSON per gli script. `beezip mcp` offre gli stessi comandi agli assistenti di IA come Claude, scrivendo solo nelle cartelle che consenti.

BeeZip è open source, con la licenza MIT o la licenza Apache 2.0, a tua scelta.

## Features

1. Estrai e comprimi dal menu di scelta rapida di Esplora file, in Windows 10 e 11
2. Estrai qui intelligente: una cartella per archivio quando contiene più di un elemento
3. Apre zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, dischi virtuali e decine di altri formati
4. Crea archivi .bhive, zip e 7z con crittografia, e tar con gzip, xz, Zstandard e altri
5. Un'app desktop con schede, albero delle cartelle, anteprime e un milione di voci senza attese
6. Modifica archivi .bhive, zip, 7z e tar: aggiungi, elimina e rinomina voci sul posto
7. Trascina le voci in Esplora file, oppure apri una voce nella sua app e salva le modifiche nell'archivio
8. La riga di comando `beezip` in qualsiasi terminale, con output JSON per gli script
9. Un server MCP per gli assistenti di IA, limitato alle cartelle che consenti
10. Sicuro per impostazione predefinita: percorsi che escono dalla cartella rifiutati, contrassegno del Web mantenuto, operazioni annullate ripulite
11. Temi chiaro e scuro, un riquadro comandi e Copia come CLI in ogni finestra di dialogo
12. Open source, senza pubblicità, senza account e senza raccolta di dati
13. Crittografa un archivio .bhive con una password, chiavi pubbliche, certificati o il TPM di questo PC, e firmalo
14. Dati di ripristino che riparano un archivio .bhive danneggiato e una versione conservata per ogni modifica
15. Visualizza il contenuto di un archivio nel riquadro di anteprima di Esplora file
16. Apri un archivio come cartella utilizzabile da qualsiasi programma
17. In 33 lingue, secondo la lingua di visualizzazione di Windows o la tua scelta in Impostazioni

## SearchTerms

- zip
- 7z
- rar
- archivio
- estrarre
- comprimere
- decomprimere

## ReleaseNotes

BeeZip 1.0.0, la prima versione stabile. Ora in 33 lingue e sui PC con processore ARM. Gli archivi si aprono come cartelle utilizzabili da qualsiasi programma, il riquadro di anteprima di Esplora file mostra il contenuto di un archivio, e un archivio .bhive conserva ogni modifica come versione e può includere dati di ripristino che riparano i danni.

## AdditionalLicenseTerms

BeeZip è open source, concesso con la licenza MIT o la licenza Apache 2.0, a tua scelta. Codice sorgente e testi delle licenze: https://github.com/JoshClose/BeeZip
