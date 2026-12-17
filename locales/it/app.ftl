# BeeZip's app, in Italian (it).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (it): the words this translation uses throughout.
# archive → archivio (masculine)
# entry → voce (feminine)
# item → elemento
# file → file (masculine, invariable)
# folder → cartella
# extract → estrarre (the command: Estrai)
# compress → comprimere (the command: Comprimi)
# add → aggiungere
# open → aprire
# test → verificare (the command: Verifica; job: Verifica di …)
# check → controllare (a signature: verificare)
# convert → convertire
# repair → riparare (the command: Ripara)
# mend → riparare
# recovery data → dati di ripristino (masculine plural)
# recovery key → chiave di ripristino (as BitLocker's)
# password → password (feminine, invariable)
# key → chiave
# public key → chiave pubblica
# private key → chiave privata
# signing key → chiave di firma
# contact → contatto
# certificate → certificato
# signature / sign → firma / firmare
# signer → firmatario
# fingerprint → impronta (Windows Hello's: impronta digitale)
# encrypt / encrypted → crittografare / crittografato
# unlock → sbloccare
# way in → metodo di accesso (masculine; plural metodi di accesso)
# overwrite → sostituire (as Windows' copy dialog: Sostituisci, Ignora)
# skip → ignorare
# job → operazione (feminine); job titles are nouns: "Estrazione di foto.zip"
# job window → finestra dell'operazione
# version → versione
# damaged → danneggiato
# damaged place → punto danneggiato
# settings → impostazioni (Windows' app: Impostazioni)
# preview → anteprima
# preview pane → riquadro di anteprima
# right-click menu → menu di scelta rapida
# Explorer → Esplora file
# open as a folder → aprire come cartella
# mark of the web → contrassegno del Web (the setting: Contrassegno di download)
# packed → compresso
# solid → solido
# split → suddiviso
# volume → volume
# compact → compattare
# level → livello
# thread → thread
# codec → codec
# benchmark → benchmark
# link → collegamento (hard link: collegamento reale)
# log → registro
# tab → scheda
# command palette → riquadro comandi
# drop → rilasciare
# This PC → Questo PC
# security key → chiave di sicurezza
# post-quantum / classic → post-quantistico / classico
# recipient → destinatario
# Projected File System → Projected File System di Windows (Windows' own name, untranslated)
# sizes → B, KiB, MiB, GiB, TiB, PiB, as English writes them
# keys → Ctrl, Canc (Del), Backspace, as Italian keyboards and Microsoft's docs name them
# The user is "tu", as in Windows 11; buttons and commands are imperatives (Apri, Estrai),
# questions in dialogs infinitives (Eliminare …?), "Couldn't …" is "Impossibile …".

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip non ha trovato l'elemento.
error-UnsupportedFormat = BeeZip non può aprire questo tipo di file.
error-UnsupportedOperation = BeeZip non può eseguire questa azione su questo archivio.
error-PasswordRequired = È necessaria una password.
error-WrongPassword = La password non è corretta.
error-Corrupt = L'archivio è danneggiato.
error-OutsideSandbox = Si trova fuori dalle cartelle in cui BeeZip può scrivere qui.
error-KeyRequired = È crittografato e niente qui permette di aprirlo.
error-SignatureRequired = Non è firmato dal firmatario richiesto.
error-Conflict = In questa posizione esiste già un elemento.
error-LimitExceeded = Supera uno dei limiti di BeeZip.
error-Cancelled = Annullato.
error-BackendUnavailable = Un componente necessario a BeeZip per questa azione non è disponibile.
error-Io = Lettura o scrittura di un file non riuscita.
error-Unsafe = Alcune voci sono state escluse: non era sicuro estrarle.
error-InvalidArgs = A BeeZip è stato chiesto qualcosa che non può fare.
error-Internal = Si è verificato un errore in BeeZip.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } voce danneggiata ({ $what })
   *[other] { $count } voci danneggiate ({ $what })
}
error-already-exists = `{ $path }` esiste già
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } voce non sicura è stata ignorata
   *[other] { $count } voci non sicure sono state ignorate
}; { $files ->
    [one] { $files } file estratto in { $dest }
   *[other] { $files } file estratti in { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = Voce `{ $entry }` non estratta: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. L'archivio contiene dati di ripristino, che potrebbero ripararlo: { $command }
error-recovery-mends = { $error }. È danneggiato in { $places ->
    [one] { $places } punto
   *[other] { $places } punti
} ({ $size }) e i dati di ripristino possono ripararlo: { $command }
error-recovery-mends-itself = { $error }. È danneggiato in { $places ->
    [one] { $places } punto
   *[other] { $places } punti
} dei dati di ripristino stessi, e i dati di ripristino possono ripararlo: { $command }
error-recovery-too-much = { $error }. È danneggiato in { $places ->
    [one] { $places } punto
   *[other] { $places } punti
} ({ $size }), più di quanto i dati di ripristino possano riparare (fino a { $most } punti, o { $run } consecutivi), quindi non possono ripararlo
error-recovery-too-much-itself = { $error }. È danneggiato in { $places ->
    [one] { $places } punto
   *[other] { $places } punti
} dei dati di ripristino stessi, più di quanto i dati di ripristino possano riparare (fino a { $most } punti, o { $run } consecutivi), quindi non possono ripararlo
error-recovery-no-damage = { $error }. I dati di ripristino non trovano danni nella parte che coprono, quindi non possono riparare questo danno

## The welcome screen, shown with no archive open.

welcome-drop-here = Rilascia qui i file
welcome-drop-to-open = Rilascia per aprire
welcome-intro = Rilascia un archivio per esplorarlo, oppure file e cartelle per comprimerli in un nuovo archivio. BeeZip legge zip, 7z, RAR, tar e file compressi, inclusi gli archivi suddivisi.
welcome-open = Apri archivio…
welcome-open-as-folder = Apri come cartella…
welcome-open-as-folder-title = Mostra un archivio come una cartella che qualsiasi programma può usare
welcome-new = Nuovo archivio…
welcome-settings = Impostazioni
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K elenca tutti i comandi.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Aprire gli archivi con BeeZip?
default-app-choose = Scegli BeeZip…
default-app-not-now = Non ora
default-app-close = Chiudi
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows ti consente di scegliere BeeZip per ogni tipo di file che usi, nella pagina di BeeZip in Impostazioni.
default-app-windows-settings = Windows ti consente di scegliere BeeZip per ogni tipo di file che usi, in Impostazioni → App → App predefinite.
default-app-other = BeeZip diventa l'app per zip, 7z, tar e gli altri archivi che legge.
default-app-macos = BeeZip diventa l'app per zip, 7z, tar e gli altri archivi che legge. macOS potrebbe chiederti di confermare.
default-app-choosing = Scelta di BeeZip
default-app-another = Un'altra app

opening-title = Apertura degli archivi
opening-description = { $platform ->
    [windows] L'app con cui Esplora file apre ogni tipo di archivio.
    [macos] L'app con cui il Finder apre ogni tipo di archivio.
   *[other] L'app con cui il tuo gestore file apre ogni tipo di archivio.
}
opening-now = Attualmente
opening-checking = Controllo in corso…
opening-check-failed = Impossibile controllare: { $error }
opening-unknown = Il sistema non indica quale app apre ogni tipo.
opening-windows-asks = Windows chiede
opening-no-app = Nessuna app
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip da Microsoft Store
opening-copy-in = BeeZip in { $folder }
opening-another-copy = Un'altra copia di BeeZip
opening-no-types = Ancora nessun tipo
opening-not-installed = Questa copia di BeeZip non è installata, quindi non modifica i tipi di file.
opening-default-apps = App predefinite
opening-default-apps-title = La pagina di BeeZip nelle Impostazioni di Windows, dove puoi sceglierlo per ogni tipo
opening-with-beezip = Apri gli archivi con BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Impostazioni
settings-description = Le modifiche vengono salvate mentre le apporti.
settings-created-later = (creato quando modifichi un'impostazione)
settings-open-config = Apri config.toml
settings-opening-config = Apertura di config.toml
settings-show-in-folder = Mostra nella cartella
settings-showing-config = Visualizzazione di config.toml
settings-done = Fine
settings-load-failed = Impossibile leggere le impostazioni: { $error }
settings-config-broken = Non è possibile usare config.toml, quindi BeeZip usa i valori predefiniti finché il file non viene corretto. Se modifichi un'impostazione qui, il file viene corretto, purché sia ancora TOML valido.
settings-paths-none = Nessuno

settings-appearance = Aspetto
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] Sistema segue la modalità chiara o scura di macOS.
    [linux] Sistema segue la modalità chiara o scura del sistema.
   *[windows] Sistema segue la modalità chiara o scura di Windows.
}
theme-system = Sistema
theme-light = Chiaro
theme-dark = Scuro

settings-language = Lingua
settings-language-system = { $platform ->
    [macos] Come macOS ({ $name })
    [linux] Come il sistema ({ $name })
   *[windows] Come Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] L'app, le finestre delle operazioni, il menu di Esplora file e il riquadro di anteprima. La riga di comando resta in inglese.
   *[other] L'app. La riga di comando resta in inglese.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Tradotto da Claude (IA).
settings-language-correct = Suggerisci una correzione
settings-language-pseudo = Pseudolingua, per i test

settings-extracting = Estrazione
settings-extract-overwrite = Se un file esiste già
overwrite-ask = Chiedi
overwrite-always = Sostituiscilo
overwrite-newer = Sostituiscilo se la copia dell'archivio è più recente
overwrite-rename = Mantieni entrambi, rinominando quello nuovo
overwrite-never = Mantieni il file esistente
settings-links = Collegamenti
settings-links-hint = Se l'opzione è disattivata, i collegamenti simbolici e reali di un archivio vengono ignorati.
settings-links-check = Crea i collegamenti contenuti in un archivio
settings-motw = Contrassegno di download
settings-motw-hint = { $platform ->
    [macos] macOS controlla un'app contrassegnata come scaricata da Internet prima di aprirla per la prima volta.
   *[other] Windows avvisa prima di aprire i file contrassegnati come scaricati da Internet.
}
settings-motw-all = { $platform ->
    [macos] Mantienilo sui file estratti, come fa Utility Archivio
   *[other] Mantienilo sui file estratti, come fa Esplora file
}
settings-motw-none = Non applicarlo
settings-names = Codifica dei nomi
settings-names-hint = Per i nomi che un archivio memorizza come byte: zip senza il flag UTF-8 e tar. Ogni scheda può sceglierne una propria.
settings-threads = Thread
settings-extract-threads-hint = Per zip e xz. 0 indica uno per core; 1 ne usa uno solo.

settings-editing = Modifica
settings-editing-description = Aggiunta di file a un archivio, dalla finestra Aggiungi o con beezip add.
settings-edit-overwrite = Se una voce esiste già

settings-creating = Creazione
settings-create-threads-hint = 0 indica uno per core.
settings-recovery = Dati di ripristino
settings-recovery-hint = Per i nuovi archivi .bhive, da Nuovo archivio e dalla riga di comando: consentono a Ripara di ricostruire byte per byte le parti danneggiate.
settings-codec = Codec per file singoli
settings-codec-hint = Il codec che usa beezip compress quando non ne viene indicato uno.

settings-levels = Livelli di compressione
settings-levels-description = { $platform ->
    [windows] Il livello a cui BeeZip comprime quando non ne scegli uno, ad esempio dal menu di Esplora file o dalla riga di comando. Anche Nuovo archivio e Aggiungi file partono da questo livello. Un livello più basso è più veloce; uno più alto crea file più piccoli. Finché non sposti un dispositivo di scorrimento, ogni formato mantiene il proprio valore predefinito.
   *[other] Il livello a cui BeeZip comprime quando non ne scegli uno, ad esempio dalla riga di comando. Anche Nuovo archivio e Aggiungi file partono da questo livello. Un livello più basso è più veloce; uno più alto crea file più piccoli. Finché non sposti un dispositivo di scorrimento, ogni formato mantiene il proprio valore predefinito.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Per { $what }.
settings-levels-and = { $first }, e { $second }
settings-levels-files = i file { $list }
settings-levels-streams = i flussi { $name }
settings-levels-archives = gli archivi { $list }
settings-levels-default-of = Il valore predefinito di { $name } è { $level }.
level-default = { $level } (predefinito)
level-reset = Ripristina il valore predefinito di { $name }
level-reset-all-title = Ripristina i valori predefiniti
level-reset-title = Ripristina il valore predefinito, { $level }

settings-limits = Limiti
settings-limits-description = Ciò che blocca le zip bomb e gli archivi fuori controllo. Un campo vuoto riporta il limite al valore predefinito.
settings-expansion = Espansione
settings-expansion-hint = Quanto può crescere al massimo un archivio: dimensione decompressa rispetto alla dimensione compressa.
settings-entries = Voci
settings-entries-hint = Il numero massimo di voci che un archivio può contenere.
settings-memory = Memoria del decodificatore
settings-memory-hint = In MiB, per ogni decodificatore.
settings-total = Dimensione totale
settings-total-hint = Quanto può decomprimere al massimo un'operazione, in byte.
settings-unlimited = Illimitato

settings-job-windows = Finestre delle operazioni
settings-job-windows-description = Il menu di Esplora file ne apre una per ogni clic: Estrai qui, Verifica archivio, Aggiungi a…
settings-when-done = Al termine
settings-close-when-done = Chiudi la finestra dopo un'operazione riuscita in cui nulla è stato ignorato o rinominato

settings-store = Microsoft Store
settings-store-description = Microsoft Store mantiene aggiornata questa copia di BeeZip.
settings-store-local-cache = Queste impostazioni si trovano nella cartella del pacchetto dello Store, che Windows rimuove quando BeeZip viene disinstallato.
settings-updates = Aggiornamenti
settings-updates-description = BeeZip chiede a GitHub la versione più recente. Un aggiornamento viene scaricato e installato solo quando fai clic su di esso.
settings-look-for-updates = Cerca aggiornamenti
settings-updates-check = All'avvio di BeeZip, al massimo una volta al giorno

settings-mcp = Server MCP
settings-mcp-description = Per beezip mcp, usato dagli assistenti di IA. I suoi flag --root e --read-only prevalgono su queste impostazioni.
settings-mcp-roots = Può scrivere in
settings-mcp-roots-hint = Una cartella per riga. Senza cartelle, gli assistenti possono leggere gli archivi ma non scrivere nulla.
settings-read-only = Sola lettura
settings-read-only-check = Offri solo i comandi che non scrivono

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Menu di Esplora file
explorer-description = Gli elementi di BeeZip nel menu di scelta rapida di Esplora file e il suo riquadro di anteprima, per il tuo account di Windows.
explorer-menu = Menu
explorer-checking = Controllo in corso…
explorer-only-windows = Il menu di Esplora file esiste solo in Windows.
explorer-check-failed = Impossibile controllare il menu: { $error }
explorer-installed-top = Installato: elementi al primo livello
explorer-installed-submenu = Installato: un sottomenu "BeeZip"
explorer-installed-modern-dev = Installato: il menu di Windows 11, come pacchetto di sviluppo
explorer-installed-modern = Installato: il menu di Windows 11
explorer-from-store = Fornito dal pacchetto di Microsoft Store
explorer-not-installed = Non installato
explorer-other-store = È installato anche BeeZip di Microsoft Store, quindi Esplora file mostra due menu di BeeZip. Disinstallane uno.
explorer-other-installer = Anche BeeZip installato con il programma di installazione o una sua copia portatile ha un menu, quindi Esplora file mostra due menu di BeeZip. Disinstallane uno o rimuovi il suo menu nelle sue Impostazioni.
explorer-install-question = Aggiungere BeeZip al menu di scelta rapida di Esplora file?
explorer-install = Installa
explorer-repair-question = Registrare di nuovo il menu di BeeZip in Esplora file? In questo modo si ripara un menu che ha smesso di funzionare.
explorer-repair = Ripara
explorer-remove-question = Rimuovere BeeZip dal menu di scelta rapida di Esplora file? Queste impostazioni restano, per quando lo installerai di nuovo.
explorer-remove = Rimuovi
explorer-cancel = Annulla
explorer-layout = Layout
explorer-layout-modern-hint = Il menu di Windows 11 mostra sempre un sottomenu.
explorer-layout-hint = Se l'opzione è disattivata, ogni elemento si trova al primo livello del menu.
explorer-layout-check = Mostra gli elementi in un sottomenu "BeeZip"
explorer-items = Elementi
explorer-items-hint = Gli elementi per gli archivi compaiono solo sugli archivi.
explorer-preview = Riquadro di anteprima
explorer-preview-store-hint = Il riquadro di anteprima di Esplora file (Alt+P) elenca il contenuto dell'archivio selezionato. Il pacchetto di Microsoft Store include sempre la sua anteprima, quindi con questa opzione disattivata il riquadro indica invece che le anteprime sono disattivate.
explorer-preview-hint = Il riquadro di anteprima di Esplora file (Alt+P) elenca il contenuto dell'archivio selezionato, anche quando un'altra app apre quel tipo di file.
explorer-preview-check = Mostra il contenuto degli archivi nel riquadro di anteprima
explorer-preview-skipped = { $count ->
    [one] { $types } mantiene l'anteprima di un'altra app.
   *[other] { $types } mantengono l'anteprima di un'altra app.
}
menu-item-open = Apri con BeeZip
menu-item-open-folder = Apri come cartella
menu-item-extract-here = Estrai qui
menu-item-extract-folder = Estrai in "a\"
menu-item-extract-to = Estrai in…
menu-item-test = Verifica archivio
menu-item-close-folder = Chiudi (su una cartella aperta)
menu-item-add-zip = Aggiungi a "a.zip"
menu-item-add-bhive = Aggiungi a "a.bhive"
menu-item-add-7z = Aggiungi a "a.7z"
menu-item-add-tar-zst = Aggiungi a "a.tar.zst"
menu-item-compress-to = Comprimi in…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Per aprire questo archivio con la sua password servono { $need } GiB di memoria, più della metà dei { $total } GiB di questo computer. Gli altri programmi potrebbero rallentare fino al termine.
memory-question-ask = Usare tutta questa memoria?
memory-use = Usala
memory-dont = Non aprirlo
update-store = Microsoft Store mantiene aggiornata questa copia di BeeZip.
update-not-built = Questa build di BeeZip non cerca aggiornamenti.
update-off = La ricerca degli aggiornamenti è disattivata nelle Impostazioni.
update-portable = Una copia portatile di BeeZip non installa aggiornamenti: scarica la nuova versione dal banner.
update-none = Non ci sono aggiornamenti da installare: cerca prima gli aggiornamenti.
# { $error } is the updater's own message, in English.
update-download-failed = Impossibile scaricare l'aggiornamento alla versione { $version }: { $error }
update-install-failed = Impossibile installare l'aggiornamento alla versione { $version }: { $error }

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
palette-current = attuale

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatica: UTF-8, altrimenti la tabella codici di Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, Stati Uniti (437)
encoding-cp850 = DOS, Europa occidentale (850)
encoding-cp852 = DOS, Europa centrale (852)
encoding-cp866 = DOS, cirillico (866)
encoding-cp932 = Giapponese, Shift-JIS (932)
encoding-euc-jp = Giapponese, EUC-JP
encoding-cp936 = Cinese semplificato, GBK (936)
encoding-gb18030 = Cinese semplificato, GB18030
encoding-cp950 = Cinese tradizionale, Big5 (950)
encoding-cp949 = Coreano (949)
encoding-cp874 = Thailandese (874)
encoding-cp1250 = Windows, Europa centrale (1250)
encoding-cp1251 = Windows, cirillico (1251)
encoding-cp1252 = Windows, Europa occidentale (1252)
encoding-cp1253 = Windows, greco (1253)
encoding-cp1254 = Windows, turco (1254)
encoding-cp1255 = Windows, ebraico (1255)
encoding-cp1256 = Windows, arabo (1256)
encoding-cp1257 = Windows, baltico (1257)
encoding-cp1258 = Windows, vietnamita (1258)
encoding-koi8-r = Cirillico, KOI8-R
encoding-koi8-u = Cirillico, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cirillico (ISO 8859-5)
encoding-iso-8859-7 = Greco (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = Impossibile leggere { $name }: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } operazione in corso. Annullarla e uscire?
   *[other] { $count } operazioni in corso. Annullarle e uscire?
}
close-guard-close-question = { $count ->
    [one] { $count } operazione in corso. Annullarla e chiudere?
   *[other] { $count } operazioni in corso. Annullarle e chiudere?
}
close-guard-quit = Annulla ed esci
close-guard-close = Annulla e chiudi
close-guard-keep-working = Continua a lavorare

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Lettura di { $name }
job-adding = Aggiunta di { $name }
job-deleting = Eliminazione di { $name }
job-exporting = Esportazione di { $name }
job-making = Creazione di { $name }

## Buttons many dialogs share.

dialog-done = Fine
dialog-cancel = Annulla
dialog-close = Chiudi
dialog-browse = Sfoglia…
dialog-dismiss = Ignora

## A tab's name encoding.

encoding-as-settings = Come nelle impostazioni
encoding-hint = Per i nomi che un archivio memorizza come byte: zip senza il flag UTF-8 e tar. Scegline un'altra se i nomi non sembrano corretti.
encoding-title = Codifica dei nomi per { $name }
encoding-read-as = Leggi i nomi come

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Disattivati
recovery-amount-suggested = { $amount } (consigliato)
# { $run } is a size: "31.2 MiB".
recovery-mends = riparano fino a { $places ->
    [one] { $places } punto danneggiato
   *[other] { $places } punti danneggiati
}, o { $run } consecutivi
recovery-mends-each-part = riparano fino a { $places ->
    [one] { $places } punto danneggiato
   *[other] { $places } punti danneggiati
}, o { $run } consecutivi, in ciascuna delle sue { $parts } parti
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = L'ultima modifica non è coperta: { $size } scritti da una versione di BeeZip senza dati di ripristino.
recovery-no-damage = Nessun danno nella parte coperta dai dati di ripristino.
recovery-damaged-own = Danneggiato in { $count ->
    [one] { $count } punto
   *[other] { $count } punti
} dei dati di ripristino stessi
recovery-damaged = Danneggiato in { $count ->
    [one] { $count } punto
   *[other] { $count } punti
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; i dati di ripristino possono ripararlo.
recovery-damage-too-much = { $where }: più di quanto i dati di ripristino possano riparare (fino a { $places ->
    [one] { $places } punto
   *[other] { $places } punti
}, o { $run } consecutivi).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } blocco
   *[other] { $count } blocchi
} dei dati di ripristino stessi
repair-places = { $count ->
    [one] { $count } punto danneggiato
   *[other] { $count } punti danneggiati
} ({ $size })
repair-places-and-own = { $places } e { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Riparato { $name } sul posto, ricostruendo { $rebuilt }
repair-mended-into = Riparato { $name } in { $out }, ricostruendo { $rebuilt }
repair-couldnt-mend = Impossibile riparare { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } parte con più danni di quanti i suoi dati di ripristino possano riparare è stata lasciata com'era
   *[other] { $count } parti con più danni di quanti i loro dati di ripristino possano riparare sono state lasciate com'erano
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Riportato { $name } alla versione { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = riportato { $name } alla versione { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } non aveva bisogno di riparazioni: i suoi dati di ripristino non trovano danni
repair-not-needed = { $name } non aveva bisogno di riparazioni

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Password
slot-recovery-key = Chiave di ripristino
slot-public-key = Chiave pubblica
slot-post-quantum-key = Chiave pubblica post-quantistica
slot-rsa-certificate = Certificato RSA
slot-ec-p256 = Certificato EC o Questo PC (P-256)
slot-ec-p384 = Certificato EC (P-384)
slot-security-key = Chiave di sicurezza o Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Questo PC
way-security-key = Chiave di sicurezza
way-ec-p256 = Certificato EC (P-256)

recipient-empty = Incolla una chiave pubblica o digita il nome di un contatto.
recipient-private-key = Questa è una chiave privata: chiunque la possieda può aprire ciò che apre. Incolla invece la chiave pubblica (age1…).
recipient-signing-key = Questa è una chiave di firma (bzsig1…): serve a verificare le firme e non è possibile crittografare archivi per essa.
recipient-unknown = Non è una chiave pubblica (age1… o age1pq1…) né il nome di un contatto.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (tua)

protection-only-here-this-pc = Questo PC lo apre solo su questo computer. Aggiungi anche una password, una chiave di ripristino, una chiave di sicurezza o la chiave di qualcuno, così da poterlo aprire altrove.
protection-only-here-hello = Windows Hello lo apre solo su questo computer. Aggiungi anche una password, una chiave di ripristino, una chiave di sicurezza o la chiave di qualcuno, così da poterlo aprire altrove.
protection-only-here-both = Questo PC e Windows Hello lo aprono solo su questo computer. Aggiungi anche una password, una chiave di ripristino, una chiave di sicurezza o la chiave di qualcuno, così da poterlo aprire altrove.
protection-others-could-forge = Chiunque possa aprirlo potrebbe anche creare un archivio che si apre con la tua password.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Resiste ai computer quantistici: tutti i metodi di accesso sono post-quantistici.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Non resiste ai computer quantistici: { $names } usa chiavi classiche.
   *[other] Non resiste ai computer quantistici: { $names } usano chiavi classiche.
}

recovery-key-length = Una chiave di ripristino ha 48 cifre; questa ne ha { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Il gruppo { $group } ({ $digits }) contiene un errore di battitura.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Circa { $bits } bit: molto debole, si indovina in pochi istanti.
strength-weak = Circa { $bits } bit: debole. Quattro o più parole casuali sono più sicure.
strength-good = Circa { $bits } bit: buona.
strength-strong = Circa { $bits } bit: forte.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Controllo del Projected File System di Windows
folders-turning-on-projfs = Attivazione del Projected File System di Windows
folders-extracting-into = Estrazione di { $name } in una cartella
folders-opening-as = Apertura di { $name } come cartella
folders-opening = Apertura di { $name }
folders-closing = Chiusura di { $name }
folders-pick-title = Apri come cartella
folders-left-out-links = { $count ->
    [one] { $count } collegamento
   *[other] { $count } collegamenti
}
folders-left-out-names = { $count ->
    [one] { $count } nome che Windows non supporta
   *[other] { $count } nomi che Windows non supporta
}
folders-left-out-unsafe = { $count ->
    [one] { $count } percorso non sicuro
   *[other] { $count } percorsi non sicuri
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } non viene mostrato
   *[other] { $list } non vengono mostrati
}
folders-open-already = Era già aperto, in { $path }
folders-opened-copy = Una copia, estratta in { $path }; viene rimossa con Chiudi
folders-opened-in = In { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } è aperto come copia
folders-open-as-folder = { $name } è aperto come cartella
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] il file che hai aggiunto
        [changed] il file che hai modificato
       *[both] il file che hai aggiunto o modificato
    }
   *[other] { $whose ->
        [added] i { $count } file che hai aggiunto
        [changed] i { $count } file che hai modificato
       *[both] i { $count } file che hai aggiunto o modificato
    }
}
# { $subject } is the phrase above.
folders-added-put = BeeZip ha inserito in { $archive } { $subject }
folders-added-moved = BeeZip ha spostato in { $folder } { $subject }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = BeeZip ha spostato in { $folder } { $subject } invece che in { $archive }: { $why }
folders-added-deleted = BeeZip ha eliminato { $subject }
folders-closed = { $name } chiuso
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } chiuso. { $line }
folders-closed-unchanged = { $name } chiuso, ma l'archivio non è cambiato
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Questa cartella contiene { $count } file che hai aggiunto. Alla chiusura la cartella viene rimossa.
        [changed] Questa cartella contiene { $count } file che hai modificato. Alla chiusura la cartella viene rimossa.
       *[both] Questa cartella contiene { $count } file che hai aggiunto o modificato. Alla chiusura la cartella viene rimossa.
    }
   *[other] { $whose ->
        [added] Questa cartella contiene { $count } file che hai aggiunto. Alla chiusura la cartella viene rimossa.
        [changed] Questa cartella contiene { $count } file che hai modificato. Alla chiusura la cartella viene rimossa.
       *[both] Questa cartella contiene { $count } file che hai aggiunto o modificato. Alla chiusura la cartella viene rimossa.
    }
}
folders-item-changed = { $name } (modificato)
folders-item-gone = { $name } (rimosso)
folders-close-title = Chiudi una cartella
folders-none-open = Nessun archivio è aperto come cartella.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } era rimasto aperto all'ultimo arresto di BeeZip o di Windows, e ora è chiuso. I file che hai aggiunto o modificato si trovano in { $where }.
folders-cleaned-several = { $count } cartelle erano rimaste aperte all'ultimo arresto di BeeZip o di Windows, e ora sono chiuse. I file che hai aggiunto o modificato si trovano in { $where }.
folders-cleaned-one = Una cartella era rimasta aperta all'ultimo arresto di BeeZip o di Windows, e ora è chiusa. I file che hai aggiunto o modificato si trovano in { $where }.
folders-kept-title = File aggiunti o modificati conservati

job-extracting = Estrazione di { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Estrazione di { $what } da { $name }
job-extracting-items-from = { $count ->
    [one] Estrazione di { $count } elemento da { $name }
   *[other] Estrazione di { $count } elementi da { $name }
}
job-measuring = Misurazione di { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Trascinamento all'esterno
drag-changed-since-signed = È stato modificato dopo la firma, quindi i suoi file non vengono trascinati all'esterno: estraili da qui se li vuoi comunque.
drag-too-big = La selezione occupa { $size }, più dei { $cap } consentiti da un trascinamento: Esplora file smetterebbe di rispondere fino al termine dell'estrazione. Estraila invece da qui.

## Unlocking an encrypted archive.

unlock-kept = BeeZip mantiene sbloccato questo archivio finché non ne chiudi la scheda e non salva mai ciò che digiti.

job-opening = Apertura di { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Aggiornamento di { $what } in { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = Chiave di firma BeeZip (ML-DSA-65 ed Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = un algoritmo che BeeZip non conosce
# Whom a signature is from, inside the lines below.
signer-you = { $name } (tu)
signer-expired = { $name }, il cui certificato è scaduto
signer-revoked = { $name }, il cui certificato è stato revocato
signer-unknown = un firmatario sconosciuto
signer-own-key = { $name } (la tua chiave di firma)
signer-certificate = { $subject } (certificato)
signatures-changed = Modificato dopo la firma
signatures-unchecked = { $count ->
    [one] Firmato, ma non è stato possibile verificare la firma
   *[other] Firmato, ma non è stato possibile verificare le firme
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Firmato da { $signers }
signatures-signed-by-unchecked = Firmato da { $signers }; { $count ->
    [one] { $count } altra firma non verificabile
   *[other] altre { $count } firme non verificabili
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Anche la sua firma viene rimossa. BeeZip si offre poi di firmarlo di nuovo con la tua chiave { $keys }.
   *[other] Anche le sue { $count } firme vengono rimosse. BeeZip si offre poi di firmarlo di nuovo con la tua chiave { $keys }.
}
signatures-dropped = { $count ->
    [one] Anche la sua firma viene rimossa: solo il suo firmatario può firmarlo di nuovo.
   *[other] Anche le sue { $count } firme vengono rimosse: solo i suoi firmatari possono firmarlo di nuovo.
}

keys-reading = Lettura delle tue chiavi
certificates-reading = Lettura dei tuoi certificati
certificate-expired-warning = il suo certificato è scaduto, ma questo non gli impedisce di aprire l'archivio
certificate-untrusted-warning = il sistema non considera attendibile il suo certificato, ma questo non gli impedisce di aprire l'archivio

## Changing an archive.

edit-earlier-version = Una versione precedente è di sola lettura.
edit-reading = Lettura dell'archivio…
delete-question-one = Eliminare { $name } da { $archive }?
delete-question = { $count ->
    [one] Eliminare { $count } elemento da { $archive }?
   *[other] Eliminare { $count } elementi da { $archive }?
}
rename-empty = Il nome non può essere vuoto.
rename-separator = Il nome non può contenere / o \.
rename-dots = Il nome non può essere { $name }.

## The Open dialog's file types.

filter-archives = Archivi
filter-all-files = Tutti i file

## The main window.

app-not-archive = { $name } non è un archivio
app-not-archive-pack = BeeZip può comprimerlo in un nuovo archivio: rilascialo sulla finestra.
app-open-title = Apri archivio
app-opening = Apertura
app-update-title = Aggiorna da una cartella
app-recovery-data-title = Aggiungi dati di ripristino
app-recovery-data-not-now = Al momento non è possibile aggiungere dati di ripristino a { $name }.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Solo un archivio .bhive può avere dati di ripristino; { $name } è un archivio { $format }.
app-still-reading = Lettura di { $name } ancora in corso.
app-protection-title = Chi può aprirlo
app-protection-earlier = { $name } è una versione precedente: modifica chi può aprire l'archivio dalla sua scheda.
app-protection-not-encrypted = { $name } non è un archivio .bhive crittografato: non ha metodi di accesso da modificare.
app-sign-title = Firma
app-sign-not-now = Al momento non è possibile firmare { $name }.
app-sign-only-bhive = Solo un archivio .bhive può essere firmato; { $name } è un archivio { $format }.
app-drop-cant-edit = Non è possibile modificare { $name }: rilascia per comprimere i file in un nuovo archivio
app-drop-add = Rilascia per aggiungere a { $name }
app-drop-open = Rilascia un archivio per aprirlo, o dei file per comprimerli

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Canc

## The command palette's actions. { $name } is the open archive's name.

palette-open = Apri archivio…
palette-open-as-folder = Apri un archivio come cartella…
palette-new = Nuovo archivio…
palette-extract = Estrai { $name }…
palette-test = Verifica { $name }
palette-open-folder = Apri { $name } come cartella
palette-add-files = Aggiungi file a { $name }…
palette-add-folder = Aggiungi una cartella a { $name }…
palette-update = Aggiorna { $name } da una cartella…
palette-rename = Rinomina un elemento di { $name }
palette-delete = Elimina gli elementi selezionati da { $name }
palette-convert = Converti { $name }…
palette-info = Informazioni su { $name }
palette-encoding = Codifica dei nomi per { $name }…
palette-protection = Chi può aprire { $name }…
palette-sign = Firma { $name }…
palette-recovery-data = Aggiungi dati di ripristino a { $name }…
palette-repair = Ripara { $name }…
palette-close = Chiudi { $name }
palette-bench = Esegui il benchmark dei codec…
palette-settings = Impostazioni…
palette-about = Informazioni su BeeZip

job-testing = Verifica di { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Aggiungi file a { $name }
browser-pick-folder-title = Aggiungi una cartella a { $name }
browser-test-damaged = { $name } è danneggiato
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Tutte le voci sono ancora leggibili.
browser-test-ok = { $name } è integro
browser-test-checked = { $count ->
    [one] Verificata { $count } voce, { $size }.
   *[other] Verificate { $count } voci, { $size }.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Percorso
browser-up = Cartella superiore
browser-up-title = Cartella superiore (Backspace)
browser-listing-cancelled = L'elenco del contenuto è stato annullato.
browser-couldnt-open = Impossibile aprire { $name }
browser-list-again = Elenca di nuovo
browser-open-left = Apri ciò che resta
browser-open-left-hint = Manca la fine di questo archivio. BeeZip può comunque elencare ed estrarre i file presenti.
browser-opening = Apertura di { $name }…
browser-extract-title = Estrai (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Estrai { $count } elemento
   *[other] Estrai { $count } elementi
}
browser-extract-all = Estrai tutto
browser-test-title = Verifica l'integrità dell'archivio
browser-test = Verifica
browser-open-folder = Apri come cartella
browser-open-folder-title = Apri come cartella: Esplora file mostra i file dell'archivio e qualsiasi programma può aprirli
browser-info = Informazioni sull'archivio
browser-add-files = Aggiungi file…
browser-add-folder = Aggiungi cartella…
browser-update = Aggiorna da cartella…
browser-rename = Rinomina
browser-rename-title = Rinomina (F2)
browser-delete = Elimina
browser-delete-title = Elimina (Canc)
browser-convert = Converti…
browser-convert-title = Converti in un altro formato…
browser-sign = Firma…
browser-sign-title = Firma o rimuovi le firme…
browser-resize-tree = Ridimensiona l'albero delle cartelle
browser-resize-preview = Ridimensiona l'anteprima
browser-items = { $count ->
    [one] { $count } elemento
   *[other] { $count } elementi
}
browser-selected = { $count ->
    [one] { $count } selezionato
   *[other] { $count } selezionati
}
browser-version-of = Versione { $version } di { $versions }, sola lettura
browser-version = Versione { $version }, sola lettura
browser-cut-short = L'ultima modifica è stata interrotta
browser-missing-volumes = Non ci sono tutti i volumi
browser-short-volumes = Non tutti i volumi sono completi
browser-incomplete = Incompleto: si vede ciò che resta
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Non modificabile: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } compressi in { $packed }{ $encrypted ->
    [yes] , crittografato
   *[no] { "" }
}{ $solid ->
    [yes] , solido
   *[no] { "" }
}

job-listing = Elenco del contenuto di { $name }
job-compacting = Compattazione di { $name }
job-repairing = Riparazione di { $name }
job-reading-versions = Lettura delle versioni di { $name }

## An archive's info.

info-reading = Lettura…
info-format = Formato
info-version = Versione
# After the version: "3 of 5, read-only".
info-read-only = , sola lettura
info-levels = Livelli
info-entries = Voci
info-entries-value = { $entries }: { $files ->
    [one] { $files } file
   *[other] { $files } file
}, { $dirs ->
    [one] { $dirs } cartella
   *[other] { $dirs } cartelle
}, { $links ->
    [one] { $links } collegamento
   *[other] { $links } collegamenti
}
info-size = Dimensione
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } compressi in { $packed } ({ $ratio })
info-methods = Metodi
info-encryption = Crittografia
# { $names } is yes when the names are encrypted too.
info-encryption-none = Nessuna
info-encryption-some = Alcune voci{ $names ->
    [yes] , nomi inclusi
   *[no] { "" }
}
info-encryption-all = Tutte le voci{ $names ->
    [yes] , nomi inclusi
   *[no] { "" }
}
info-solid = Solido
info-solid-blocks = { $solid ->
    [yes] Sì
   *[no] No
} ({ $count ->
    [one] { $count } blocco
   *[other] { $count } blocchi
})
info-yes = Sì
info-no = No
info-sfx = Autoestraente
info-volumes = Volumi
info-missing-volumes = Volumi mancanti
info-missing-volumes-hint = I file con anche solo una parte dei loro byte in questi volumi non si possono estrarre. Gli altri sì.
info-short-volumes = Volumi troncati
info-short-volumes-hint = I file con anche solo una parte dei loro byte oltre la fine di questi volumi non si possono estrarre. Gli altri sì.
info-locked = Bloccato
info-locked-value = Sì, contro le modifiche
info-recovery-record = Record di ripristino
info-comment = Commento
info-note = Nota

## A .bhive's versions, in its info.

versions-of = { $version } di { $versions }
versions-repair-question = Riparare { $name }?
versions-repair-body = Una sua modifica è stata interrotta. BeeZip lo riporta alla versione { $version }, l'ultima completa, com'era prima di quella modifica. Ciò che la modifica ha scritto va perso.
versions-repair-body-size = Una sua modifica è stata interrotta. BeeZip lo riporta alla versione { $version }, l'ultima completa, com'era prima di quella modifica. Ciò che la modifica ha scritto ({ $size }) va perso.
versions-repair = Ripara
versions-repair-button = Ripara…
versions-cut-short = Una modifica di { $name } è stata interrotta.
versions-cut-short-shown = BeeZip mostra la versione { $version }, l'ultima completa. I { $size } che la modifica ha lasciato dopo di essa possono essere rimossi.
versions-cut-short-shown-earlier = BeeZip mostra la versione { $version }, l'ultima completa. I { $size } che la modifica ha lasciato dopo di essa possono essere rimossi. Apri la scheda dell'archivio stesso per ripararlo.
versions-title = Versioni
versions-description = Ogni modifica si aggiunge al file e conserva la versione precedente, che può essere aperta in sola lettura finché l'archivio non viene compattato.
versions-written = Data
versions-signed = Firmata
versions-open = Apri
versions-current = (attuale)
versions-not-recorded = Non registrata
versions-shown-here = Visualizzata qui
versions-open-current = Apri la versione attuale
versions-open-version = Apri la versione { $version }
versions-open-version-title = Apri la versione { $version }, in sola lettura, in una scheda
versions-earlier-use = Spazio usato dalle versioni precedenti:
versions-compact = Compatta…
compact-title = Compattare { $name }?
compact-description = BeeZip lo riscrive senza ciò che usano solo le sue versioni precedenti. Le versioni che non conserva non potranno più essere aperte.
compact-description-size = BeeZip lo riscrive senza ciò che usano solo le sue versioni precedenti ({ $size } se non ne conserva nessuna). Le versioni che non conserva non potranno più essere aperte.
compact = Compatta
compact-keep = Versioni precedenti da conservare
compact-keep-none = Resta solo la versione attuale.
compact-keep-some = { $count ->
    [one] Resta la versione attuale, con quella precedente.
   *[other] Resta la versione attuale, con le { $count } precedenti.
}
compact-recovery-own = Mantieni quelli attuali: { $amount }
compact-recovery-none = Nessuno, come ora
compact-recovery-off = Disattivati: escludili
compact-recovery-off-hint = L'archivio compattato non ne avrà.
compact-recovery-own-hint = Un blocco per l'intero archivio compattato, nella stessa quantità.

## The tab strip.

tabs-label = Archivi aperti
tabs-open = Apri
tabs-open-title = Apri un archivio (Ctrl+O)
tabs-new = Nuovo archivio
tabs-new-title = Nuovo archivio (Ctrl+N)
tabs-commands = Comandi
tabs-commands-title = Tutti i comandi (Ctrl+K)

## The entry list's columns.

column-name = Nome
column-size = Dimensione
column-packed = Compresso
column-modified = Ultima modifica
column-method = Metodo
column-crc = CRC
column-encrypted = Crittografato
column-name-sort = Ordina per nome
column-size-sort = Ordina per dimensione
column-packed-sort = Ordina per dimensione compressa
column-modified-sort = Ordina per ultima modifica
column-method-sort = Ordina per metodo
column-crc-sort = Ordina per CRC
column-encrypted-sort = Ordina per crittografia
# { $share } is a percentage: "36%".
entries-packed-share = { $share } della dimensione
entries-loading = Caricamento

## The folder tree.

tree-label = Cartelle
tree-open = Espandi { $name }
tree-close = Chiudi { $name }
tree-failed = Impossibile elencare il contenuto di questa cartella.

job-planning = Pianificazione di { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Come nelle impostazioni: { $value }

## The extract dialog.

extract-title = Estrai { $name }
extract = Estrai
extract-to-title = Estrai in
extract-show-plan = Mostra il piano
extract-changed-since-signed = { $name } è stato modificato dopo la firma: ciò che estrai potrebbe non essere ciò che il firmatario ha creato.
extract-anyway = Estrai comunque
extract-destination = Destinazione
extract-smart = In una cartella con il nome dell'archivio, se contiene più di un elemento
extract-all-entries = Tutte le voci
extract-selected-none = Voci selezionate (nessuna selezionata)
extract-selected = Voci selezionate ({ $count })
extract-existing = File esistenti
extract-overwrite-ask = Chiedi ogni volta
extract-overwrite-always = Sostituisci
extract-overwrite-newer = Sostituisci se la copia dell'archivio è più recente
extract-overwrite-rename = Mantieni entrambi (rinomina quello nuovo)
extract-overwrite-never = Ignora
extract-password-hint = Solo per le voci crittografate.
extract-strip = Rimuovi cartelle
extract-strip-hint = Rimuove questo numero di cartelle iniziali da ogni percorso.
extract-links = Crea i collegamenti simbolici che restano all'interno della destinazione
extract-plan-empty = Non verrebbe estratto nulla.
extract-plan = { $count ->
    [one] Verrebbe scritta { $count } voce:
   *[other] Verrebbero scritte { $count } voci:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (ignorata: { $why })

job-converting = Conversione di { $name } in { $output }
job-creating = Creazione di { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Nessuno
level-name-fast = Veloce
level-name-balanced = Bilanciato
level-name-high = Alto
level-name-max = Massimo
level-note-none = Nessuna compressione
level-note-fast = zstd 3: il più veloce
level-note-balanced = zstd 6: veloce e compatto
level-note-high = LZMA2: più compatto, molto più lento
level-note-max = LZMA2: il più compatto, il più lento
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } è il più veloce, { $max } il più compatto
# { $value } is a level, or a level's name.
create-default = Predefinito: { $value }.
create-default-configured = Predefinito: { $value }, dalle impostazioni.
create-recovery-hint = Consentono a Ripara di ricostruire byte per byte le parti danneggiate dell'archivio.
create-recovery-hint-off = Consentono a Ripara di ricostruire byte per byte le parti danneggiate dell'archivio. Disattivati per impostazione predefinita.
create-recovery-hint-configured = Consentono a Ripara di ricostruire byte per byte le parti danneggiate dell'archivio. Predefinito: { $amount }, dalle impostazioni.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (versione { $version })
convert-keep-ways = Mantieni chi può aprirlo
convert-keep-ways-count = { $count ->
    [one] Mantieni chi può aprirlo: { $count } metodo di accesso
   *[other] Mantieni chi può aprirlo: { $count } metodi di accesso
}
create-no-inputs = Aggiungi file o cartelle da comprimere.
create-no-output = Scegli dove salvarlo.
convert-drops-encryption-password = { $name } è crittografato: assegna una password al nuovo archivio oppure scrivi le sue voci senza password.
convert-drops-encryption-way = { $name } è crittografato: assegna un metodo di accesso al nuovo archivio oppure scrivi le sue voci senza crittografia.
convert-drops-encryption-format = { $name } è crittografato e { $format } non può esserlo: scrivi le sue voci senza password o scegli un altro formato.
create-weaker-zip = La crittografia zip lascia leggibili nomi, dimensioni e date, e le sue password si possono indovinare in fretta. Un archivio .bhive nasconde tutto e rende lento ogni tentativo.
create-weaker-7z = La crittografia 7z non rileva i byte modificati e le sue password si possono indovinare più in fretta. Un archivio .bhive nasconde tutto e rende lento ogni tentativo.
create-use-bhive = Usa .bhive
inputs-add-files-title = Aggiungi file
inputs-add-folders-title = Aggiungi cartelle
inputs-label = File e cartelle
inputs-list = Elementi da includere
inputs-empty = Aggiungi file o cartelle, oppure rilasciali qui.
inputs-remove = Rimuovi { $name }
convert-title = Converti { $name }
convert = Converti
create = Crea
create-instead = I file vengono invece inseriti in un nuovo archivio.
convert-source = Origine
create-save-as = Salva come
create-level = Livello
create-solid = Comprimi i file insieme: archivio più piccolo, ma lettura di un singolo file più lenta
create-threads-hint = Se vuoto, usa l'impostazione della configurazione; 0 indica uno per core.
create-password-hint = Lascia vuoto per non crittografare.
create-zipcrypto = ZipCrypto (debole, per strumenti datati)
create-encrypt-names = Crittografa anche i nomi dei file
convert-who-can-open = Chi può aprirlo
convert-keeps-ways-hint = Il nuovo archivio si apre come { $name }. Puoi modificarlo in seguito con “Chi può aprirlo”.
convert-new-ways = Nuovi metodi di accesso, scelti qui sotto
convert-decrypt = Scrivi le voci crittografate di { $name } senza password
convert-or-password = Oppure assegna una password al nuovo archivio qui sopra.
convert-or-way = Oppure assegna un metodo di accesso al nuovo archivio qui sopra.
convert-cant-encrypt = { $format } non può essere crittografato.
create-volumes = Dividi in volumi
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Una dimensione come 100m, 4g o 700MB. Vuoto per un solo file.
create-volumes-none = Nessuno
create-exclude = Escludi
create-exclude-hint = Un modello per riga, come *.tmp o node_modules.

job-adding-to = Aggiunta a { $name }
job-checking = Controllo di { $name }
job-updating = Aggiornamento di { $name }

## Adding files to an archive.

edit-overwrite-ask = Chiedi ogni volta
edit-overwrite-always = Sostituisci la voce dell'archivio
edit-overwrite-newer = Sostituiscila se il file è più recente
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Mantieni entrambi, aggiungendo quello nuovo come “nome (1)”
edit-overwrite-never = Ignora il file
add-no-inputs = Aggiungi i file o le cartelle da inserire.
add-password-names = Digita la password dell'archivio: i suoi nomi sono crittografati.
add-password-new = Digita una password per i nuovi file oppure non crittografarli.
add-names-encrypted-hint = I nomi dell'archivio sono crittografati, quindi i nuovi file usano la sua password.
add-unencrypted-hint = I nuovi file vengono inseriti senza crittografia, accanto a quelli crittografati.
add-encrypt = Crittografa i nuovi file
add-title = Aggiungi a { $name }
add = Aggiungi
add-into = Nella cartella
add-into-hint = Una cartella all'interno dell'archivio; vuoto per il primo livello. Viene creata se non esiste.
add-into-top = Il primo livello dell'archivio
add-already-there = Già presente
add-already-there-hint = Quando l'archivio ha una voce con il percorso di un file.
add-method-hint = Per i nuovi file.
add-level-whole = L'intero archivio viene compresso di nuovo a questo livello.
add-level-own = Il livello dell'archivio, { $level }.
add-protection = Protezione
add-protection-hint = I nuovi file vengono crittografati come il resto e si aprono con gli stessi metodi di accesso. Per modificare chi può aprirlo, usa “Chi può aprirlo”.
add-drops-signatures = { $count ->
    [one] L'aggiunta modifica il contenuto, quindi la sua firma viene rimossa. Firmalo di nuovo qui.
   *[other] L'aggiunta modifica il contenuto, quindi le sue { $count } firme vengono rimosse. Firmalo di nuovo qui.
}
add-sign-hint = Firma l'archivio dopo l'inserimento dei file.

## Updating an archive from a folder.

update-title = Aggiorna { $name } da una cartella
update-no-folder = Scegli la cartella da cui aggiornarlo.
update-nothing = Niente da aggiornare: l'archivio corrisponde alla cartella.
update-new = Nuovo
update-changed = Modificato
update-unchanged = Invariato
update-gone = Rimosso
update-description = I nuovi file vengono inseriti e quelli modificati vengono sostituiti. Il resto dell'archivio non viene toccato.
update = Aggiorna
update-folder = Cartella
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = I suoi file si trovano nell'archivio in { $path }/, come li memorizza Aggiungi cartella.
update-folder-placeholder = La cartella sul disco
update-into-hint = La cartella all'interno dell'archivio in cui è stata aggiunta; vuoto per il primo livello.
update-changes = Modifiche
update-remove = Rimuovi i file non più presenti
update-content = Confronta il contenuto (più lento)
update-content-hint = Un file con byte diversi viene considerato modificato.
update-time-hint = Un file con dimensione o data di modifica diversa viene considerato modificato.
update-protection-hint = I nuovi file vengono crittografati come il resto e si aprono con gli stessi metodi di accesso.
update-drops-signatures = { $count ->
    [one] L'aggiornamento modifica il contenuto, quindi la sua firma viene rimossa. Firmalo di nuovo qui.
   *[other] L'aggiornamento modifica il contenuto, quindi le sue { $count } firme vengono rimosse. Firmalo di nuovo qui.
}
update-sign-hint = Firma l'archivio dopo l'aggiornamento.
update-plan = Cosa cambierebbe
update-checking = Controllo di { $name }…
update-more = { $count ->
    [one] { $count } altra modifica
   *[other] altre { $count } modifiche
}

job-deleting-from = Eliminazione da { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Ridenominazione di { $what } nell'archivio { $name }

sign-again-deleting = L'eliminazione ha rimosso le sue firme. Firmarlo di nuovo?
sign-again-renaming = La ridenominazione ha rimosso le sue firme. Firmarlo di nuovo?
delete-cant-undo = Non è possibile annullare questa azione.
rename-question = Rinominare { $from } in { $to }?
rename-new-name = Nuovo nome per { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } è stato modificato
changed-question = Aggiornarlo in { $name }?

## A program opened from an archive.

run-title = Eseguire { $name } da { $archive }?
run-description = I programmi provenienti da archivi possono danneggiare il computer. Windows lo controlla prima, come fa con un download.
run = Esegui

folders-list = Cartelle aperte
folders-heading = Archivi aperti come cartelle
folders-copy-of = Una copia di { $archive }
folders-open-name = Apri { $name }
folders-open-in-explorer = Apri { $path } in Esplora file
folders-open = Apri
folders-close-name = Chiudi { $name }
folders-close-hint = Chiudi: la cartella viene rimossa
folders-closing-busy = Chiusura…
folders-offer-title = Apri { $name } come cartella
folders-offer-description = Windows può mostrare gli archivi come cartelle con il suo Projected File System, una funzionalità facoltativa. Attivarlo? (Windows chiede l'autorizzazione.)
folders-extract-instead = Estrai una copia
folders-turn-on = Attiva
folders-offer-note = Con Estrai una copia, l'archivio viene estratto nella cartella: la copia occupa spazio su disco e viene rimossa con Chiudi.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Prima è necessario riavviare Windows
folders-no-projfs-restart = Il Projected File System di Windows è attivato e mostrerà gli archivi come cartelle dopo il riavvio di Windows. BeeZip può invece estrarre una copia di { $name } nella cartella.
folders-no-projfs-declined-title = Il Projected File System non è stato attivato
folders-no-projfs-declined = Windows non ha ottenuto l'autorizzazione per attivarlo. BeeZip può invece estrarre una copia di { $name } nella cartella.
folders-no-projfs-unsupported-title = Questa versione di Windows non può mostrare gli archivi come cartelle
folders-no-projfs-unsupported = Il Projected File System di Windows non è disponibile qui. BeeZip può invece estrarre una copia di { $name } nella cartella.
folders-no-projfs-failed-title = Impossibile usare il Projected File System
folders-no-projfs-failed = BeeZip può invece estrarre una copia di { $name } nella cartella.
folders-copy-note = La copia occupa spazio su disco e viene rimossa con Chiudi.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = questo archivio
folders-move-title = Sposta i file da { $name } in
folders-close-question = Chiudere { $name }?
folders-keep = Mantieni
folders-put = Inserisci nell'archivio
folders-move = Sposta…
folders-your-files = I tuoi file
folders-more = { $count ->
    [one] e { $count } altro
   *[other] e altri { $count }
}
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Con Mantieni, il file va in “{ $folder }”, accanto alla cartella. Con Sposta…, va in una cartella a tua scelta.
   *[other] Con Mantieni, i file vanno in “{ $folder }”, accanto alla cartella. Con Sposta…, vanno in una cartella a tua scelta.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Con Inserisci nell'archivio, il file viene inserito in { $archive } e ciò che non è più nella cartella viene rimosso dall'archivio.
       *[other] Con Inserisci nell'archivio, i file vengono inseriti in { $archive } e ciò che non è più nella cartella viene rimosso dall'archivio.
    }
   *[no] { $count ->
        [one] Con Inserisci nell'archivio, il file viene inserito in { $archive }.
       *[other] Con Inserisci nell'archivio, i file vengono inseriti in { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Lascia vuoto per non usare una password.
password-hide = Nascondi password
password-show = Mostra password
password-suggest = Suggerisci una password
password-suggest-hint = Sei parole casuali: circa 77 bit
password-cost = Costo dei tentativi
password-cost-standard = Standard: circa 0,3 s per aprirlo, richiede 1 GiB di memoria
password-cost-strong = Elevato: circa 1 s per aprirlo, richiede 2 GiB di memoria
filter-certificates = Certificati
filter-certificates-with-keys = Certificati con chiavi
recipients-pick-title = Crittografa per i certificati
recipients-label = Persone e chiavi
recipients-hint = Crittografa per la chiave pubblica o il certificato di qualcuno: potrà aprirlo con la sua chiave privata.
recipients-chips = Crittografato per
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… o age1pq1…, o il nome di un contatto
recipients-input = Chiave pubblica o contatto
recipients-add-contact = Aggiungi un contatto
recipients-add-contact-option = Aggiungi un contatto…
recipients-add-certificate = Aggiungi un certificato
recipients-add-certificate-option = Aggiungi un certificato…
certificate-file = File di certificato…
protection-recovery-key = Crea una chiave di ripristino: 48 cifre che lo aprono quando tutto il resto non funziona, mostrate una sola volta
protection-this-pc = Consenti a questo PC di aprirlo, con una chiave nel suo TPM che non lascia mai il PC
protection-pin = PIN per Questo PC
protection-pin-placeholder = Un PIN (facoltativo)
protection-pin-hint = Il TPM protegge il PIN dai tentativi di indovinarlo. Senza PIN, chiunque abbia eseguito l'accesso a questo PC con il tuo account può aprirlo.
protection-security-key = Consenti a una chiave di sicurezza di aprirlo: Windows chiede di toccarla
protection-windows-hello = Consenti a Windows Hello di aprirlo: con il tuo volto, un'impronta digitale o il PIN, solo su questo PC
sign-with-pick-title = Firma con un file di certificato
sign-with = Firma con
sign-with-hint = Una firma mostra chi lo ha creato e che da allora il suo contenuto non è cambiato.
sign-with-chips = Firmato con
sign-with-none = Nessuna chiave di firma: creane una in Impostazioni
sign-with-dont = Non firmare
sign-with-add = Aggiungi un firmatario…

job-reading-who-can-open = Lettura di chi può aprire { $name }
job-removing-way = Rimozione di un metodo di accesso a { $name }
job-adding-ways = Aggiunta di metodi di accesso a { $name }
job-new-key = Creazione di una nuova chiave per { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Crea una nuova chiave
new-key-description = Ogni file viene sigillato di nuovo con una nuova chiave e ogni metodo di accesso viene ricostruito, così chi ha conservato la vecchia chiave non può aprire le versioni successive.
new-key-recipients = Ricostruire i metodi di accesso di queste persone? L'archivio indica chi sono, ma chiunque avesse la sua chiave potrebbe averlo modificato: controlla ogni chiave o certificato.
new-key-recipients-list = Destinatari
new-key-recipient-own = { $way }, la tua chiave { $name }
new-key-recipient-contact = { $way }, il tuo contatto { $name }
new-key-certificate = Qui è noto solo il soggetto del certificato, come lo indica l'archivio: verificalo con il proprietario prima di ricostruirlo.
new-key-password-hint = { $count ->
    [one] Digita di nuovo la sua password o una nuova: quella vecchia non può essere riletta. Lascia vuoto per rimuovere la password.
   *[other] Digita di nuovo la sua password o una nuova: quella vecchia non può essere riletta. Ha { $count } password; la nuova chiave ne avrà una. Lascia vuoto per rimuovere la password.
}
new-key-recovery-key = La chiave di ripristino viene sostituita da una nuova, mostrata una sola volta: quella vecchia smette di funzionare.
new-key-security-key = Ogni chiave di sicurezza richiede un tocco.
new-key-windows-hello = Windows Hello chiede il tuo volto, un'impronta digitale o il PIN.
new-key-this-pc = Questo PC potrebbe chiedere il suo PIN.
new-key-keep-portable = Mantieni almeno un metodo di accesso che funzioni su un altro computer.
who-remove-question = Rimuovere { $way } da { $name }?
who-remove-body = Non aprirà più l'archivio. Chi lo ha aperto in precedenza potrebbe averne conservato la chiave: una nuova chiave lo esclude dalle versioni successive.
remove = Rimuovi
who-title = Chi può aprire { $name }
who-new-key-hint = Sigilla tutto con una nuova chiave
who-new-key = Nuova chiave…
who-add-to-archive = Aggiungi all'archivio
who-add-way = Aggiungi un metodo di accesso…
who-reading = Lettura…
who-ways = Metodi di accesso
who-your-key = (la tua chiave { $name })
who-contact = (contatto { $name })
who-this-pc-only = Solo su questo PC.
who-post-quantum = Post-quantistico.
who-classic = Classico: un computer quantistico potrebbe aprirlo.
who-last-stays = Resta l'ultimo metodo di accesso che funziona su un altro computer
who-resists-quantum = Resiste ai computer quantistici: tutti i metodi di accesso sono post-quantistici.
who-doesnt-resist-quantum = Non resiste ai computer quantistici: alcuni metodi di accesso usano chiavi classiche.
who-removing-note = Rimuovere un metodo di accesso non equivale a revocarlo: chi ha aperto l'archivio in precedenza potrebbe averne conservato la chiave. Una nuova chiave lo esclude dalle versioni successive.
who-add-password = Aggiungi una password
who-add-password-hint = Lascia vuoto per non aggiungere una password.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Usa una chiave di sicurezza o Windows Hello
unlock-use-this-pc = Usa Questo PC o il tuo certificato
unlock-use-certificate = Usa il tuo certificato
unlock-use-key = Usa la tua chiave
unlock-use-password = Usa la password
unlock-use-recovery-key = Usa la chiave di ripristino
unlock-note-security-key = Windows chiede un tocco, un PIN o il tuo volto.
unlock-note-pin = Windows potrebbe chiedere un PIN.
unlock-with-this-pc = Sblocca con Questo PC
unlock-pin-warning = Dopo diversi PIN errati, Windows blocca il TPM per alcune ore. Se non sei sicuro, aprilo in un altro modo.
unlock = Sblocca
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: l'archivio è crittografato.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Non è stato possibile aprirlo: { $reason }
unlock-failed = Non è stato possibile aprirlo. Riprova o usa un altro metodo di accesso.
unlock-recovery-key-hint = 48 cifre, in 8 gruppi da 6.
unlock-here = Su questo computer
unlock-elsewhere = Altri metodi di accesso
unlock-not-here = { $way }: non su questo computer
unlock-this-job = BeeZip usa ciò che digiti solo per questa operazione e non lo salva mai.

job-signing = Firma di { $name }
job-removing-signatures = Rimozione delle firme da { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = Chiave di ripristino BeeZip per { $name }
recovery-key-sheet-opens = Apre { $path } quando tutti gli altri metodi di accesso non funzionano.
recovery-key-sheet-keep-away = Chiunque la possieda può aprire l'archivio: conservala in un luogo sicuro, lontano dall'archivio.
recovery-key-sheet-keep = Chiunque la possieda può aprire l'archivio: conservala in un luogo sicuro.
recovery-key-copied = Copiata. Incollala in un luogo sicuro prima di copiare altro.
recovery-key-no-clipboard = Impossibile accedere agli Appunti. Seleziona la chiave e copiala.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } chiave di ripristino.txt
recovery-key-saved = Salvata in { $path }. Conserva il file in un posto diverso da quello dell'archivio.
recovery-key-saving = Salvataggio della chiave di ripristino
recovery-key-printed = Inviata alla stampante. Conserva il foglio in un luogo sicuro.
recovery-key-title = La tua chiave di ripristino
recovery-key-description = Apre { $name } quando tutti gli altri metodi di accesso non funzionano. BeeZip la mostra solo questa volta e non la conserva.
recovery-key-copy = Copia
recovery-key-save = Salva…
recovery-key-print = Stampa…
recovery-key-keep-hint = Chiunque la possieda può aprire l'archivio. Conservala lontano dall'archivio: su carta o in un gestore di password.
recovery-key-noted = L'ho annotata

## Signing a .bhive.

sign-title = Firma { $name }
sign-description = Una firma mostra chi ne ha creato il contenuto e che da allora nulla è cambiato. Modificare chi può aprirlo mantiene le firme; modificarne i file le rimuove.
sign = Firma
sign-its-signatures = Le sue firme
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Rimuovi la firma di { $signer } ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Le tue chiavi che lo hanno già firmato: { $names }.

job-adding-contact = Aggiunta di { $name } ai tuoi contatti

## A .bhive's signatures.

signature-status-valid = Valida
signature-status-changed = Non corrisponde: l'archivio è stato modificato dopo la firma
signature-status-unknown-algorithm = Non verificabile: un algoritmo che BeeZip non conosce
signature-status-not-checked = Non verificabile
contact-added = { $name } è un contatto
contact-added-body = D'ora in poi le sue firme mostrano il suo nome.
contact-adding = Aggiunta del contatto
contact-name = Nome del contatto
contact-name-placeholder = Il suo nome
contact-add = Aggiungi ai contatti
signature-check-certificate = Il sistema non considera attendibile questo certificato. Verifica la sua impronta, { $fingerprint }, con il firmatario, per telefono o di persona, prima di aggiungerlo.
signature-check-fingerprint = Verifica l'impronta con il firmatario, per telefono o di persona, prima di aggiungerlo.
signatures-title = Firme su { $name }
signature-signed-by = Firmato da
signature-certificate-for = Certificato per
signature-as-certificate-says = { $subject }, secondo il certificato
signature-status = Stato
signature-known = Noto
signature-not-known = No: non è una tua chiave, né la chiave di un contatto, né un certificato considerato attendibile dal sistema
signature-fingerprint = Impronta
signature-certificate-fingerprint = Impronta del certificato
signature-issued-by = Rilasciato da
signature-algorithm = Algoritmo
signature-algorithm-post-quantum = { $name }, post-quantistico
signature-signed-at = Data della firma
signature-claimed = { $time }, secondo il firmatario: non dimostrato
signature-note = Nota
# { $note } comes from the engine, in English.
signature-cant-add = Non può essere aggiunto ai tuoi contatti: { $note }.
signature-untrusted = Il sistema non considera attendibile questo certificato. Verifica l'impronta con il firmatario prima di fidarti di ciò che ha firmato.
signature = Firma
signature-line-certificate-for = certificato per { $subject }
signature-details = Dettagli…

job-adding-recovery-data = Aggiunta di dati di ripristino a { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } sembra danneggiato. I suoi dati di ripristino potrebbero ripararlo.
damage-looks-because = { $name } sembra danneggiato: { $message }. I suoi dati di ripristino potrebbero ripararlo.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Ciò che i dati di ripristino non possono riparare è perso: { $message }.
damage-reads-in-full = Tutte le voci sono ancora leggibili per intero.
damage-uncovered = { $name } è danneggiato in una parte non coperta dai suoi dati di ripristino.
damage-uncovered-because = { $name } è danneggiato in una parte non coperta dai suoi dati di ripristino: { $message }.
damage = Danni
repair-button = Ripara…
damage-has-recovery-data = Contiene dati di ripristino, che potrebbero ripararlo.
recovery-remove-question = Rimuovere i dati di ripristino da { $name }?
recovery-remove-body = BeeZip riscrive l'archivio senza di essi, come avviene con la compattazione. In seguito Ripara non potrà più ripararne i danni.
recovery-none = Nessuno
recovery-add-button = Aggiungi dati di ripristino…
recovery-remove-hint = Riscrivi l'archivio senza i suoi dati di ripristino
recovery-remove-button = Rimuovi…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = I dati di ripristino { $mends }; { $before } → { $after }.
recovery-added = Dati di ripristino aggiunti a { $name }
recovery-add-title = Aggiungi dati di ripristino a { $name }
recovery-add-description = I dati di ripristino consentono a Ripara di ricostruire byte per byte le parti danneggiate dell'archivio. Vengono aggiunti alla fine del file, quindi non richiedono password, mantengono le firme e non aggiungono versioni.
recovery-adding = Aggiunta…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Ora contiene dati di ripristino: { $line }. Quelli che aggiungi coprono l'intero archivio; quelli già presenti restano finché l'archivio non viene compattato.
recovery-amount = Quantità
recovery-amount-hint = Una percentuale della dimensione dell'archivio. Una quantità maggiore ripara più danni e fa crescere il file della stessa misura.

## Repairing a damaged .bhive.

repair-no-file = Scegli il file da scrivere.
repair-same-file = Scegli un altro file o riparalo sul posto.
repair-lost = { $count ->
    [one] { $count } parte aveva più danni di quanti i dati di ripristino possano riparare ed è stata lasciata com'era: i file con byte in quella parte non possono essere letti.
   *[other] { $count } parti avevano più danni di quanti i dati di ripristino possano riparare e sono state lasciate com'erano: i file con byte in quelle parti non possono essere letti.
}
repair-cut-short = Una sua modifica era stata interrotta: l'archivio riparato viene riportato alla versione { $version }, l'ultima completa ({ $before } → { $after }).
repair-nothing-mended = Non è stato possibile riparare nulla in { $name }.
repair-nothing-needed = Niente in { $name } aveva bisogno di riparazioni.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = BeeZip ha ricostruito byte per byte { $rebuilt }.
repair-mended-where-it-is = { $name } è stato riparato sul posto.
repair-title = Ripara { $name }
repair-showing = Visualizzazione dell'archivio riparato
repair-open-it = Aprilo
repair-mended-archive-label = L'archivio riparato:
repair-description = BeeZip confronta l'archivio con i suoi dati di ripristino e ricostruisce byte per byte ciò che è danneggiato.
repair-repairing = Riparazione…
repair = Ripara
repair-mended-archive = Archivio riparato
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Accanto all'originale, come { $name }
repair-to-file = In un altro file
repair-the-mended-archive = L'archivio riparato
repair-in-place = Al posto di { $name }, sovrascrivendolo
repair-failing-disk = Su un disco che si sta guastando, è più sicuro un nuovo file in un'altra posizione.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Annullata. I file che aveva iniziato a scrivere sono stati rimossi.
job-cancelled = Annullata.
# A line in a job's copied log.
job-log-warning = Avviso: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Verrebbe modificata { $count } voce in { $name }
   *[other] Verrebbero modificate { $count } voci in { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] aggiunto { $count } file
   *[other] aggiunti { $count } file
}
edit-replaced = { $count ->
    [one] sostituita { $count } voce
   *[other] sostituite { $count } voci
}
edit-removed = { $count ->
    [one] rimossa { $count } voce
   *[other] rimosse { $count } voci
}
edit-renamed = { $count ->
    [one] rinominata { $count } voce
   *[other] rinominate { $count } voci
}
# The last part was added files.
edit-done-to = { $parts } a { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } nell'archivio { $name }
# The last part was removed entries.
edit-done-from = { $parts } da { $name }
edit-nothing = Nessuna modifica in { $name }
edit-unchanged = { $count ->
    [one] { $count } file invariato
   *[other] { $count } file invariati
}
edit-in-place = salvato sul posto
edit-copied = { $count ->
    [one] { $count } voce copiata così com'era
   *[other] { $count } voci copiate così com'erano
}
edit-recompressed = { $count ->
    [one] { $count } voce ricompressa
   *[other] { $count } voci ricompresse
}
edit-skipped = { $count ->
    [one] { $count } file ignorato
   *[other] { $count } file ignorati
}
edit-unencrypted = { $count ->
    [one] { $count } nuovo file non crittografato
   *[other] { $count } nuovi file non crittografati
}
summary-volumes = { $count ->
    [one] { $count } volume
   *[other] { $count } volumi
}
summary-extract-would = { $count ->
    [one] Verrebbe estratta { $count } voce in { $dest }
   *[other] Verrebbero estratte { $count } voci in { $dest }
}
summary-skipped = { $count ->
    [one] { $count } ignorato
   *[other] { $count } ignorati
}
summary-renamed = { $count ->
    [one] { $count } rinominato
   *[other] { $count } rinominati
}
summary-extracted = { $count ->
    [one] Estratto { $count } file, { $size }, in { $dest }
   *[other] Estratti { $count } file, { $size }, in { $dest }
}
summary-create-would = { $count ->
    [one] Verrebbe aggiunta { $count } voce
   *[other] Verrebbero aggiunte { $count } voci
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Archivio scritto in { $what }: { $count } file, { $before } compressi in { $after } ({ $ratio })
   *[other] Archivio scritto in { $what }: { $count } file, { $before } compressi in { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] L'unica voce è integra ({ $size } letti)
   *[other] Tutte le { $count } voci sono integre ({ $size } letti)
}
summary-versions = { $count ->
    [one] { $count } versione
   *[other] { $count } versioni
}
summary-versions-cut-short = { $count ->
    [one] { $count } versione; l'ultima modifica è stata interrotta
   *[other] { $count } versioni; l'ultima modifica è stata interrotta
}
summary-compacted = { $count ->
    [one] Compattato { $name }, mantenendo { $count } versione
   *[other] Compattato { $name }, mantenendo { $count } versioni
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Dati di ripristino aggiunti a { $name }: { $mends }
summary-convert-would = { $count ->
    [one] Verrebbe scritta { $count } voce
   *[other] Verrebbero scritte { $count } voci
}
summary-converted = { $count ->
    [one] Archivio scritto in { $what }: { $count } file, da { $before } a { $after }
   *[other] Archivio scritto in { $what }: { $count } file, da { $before } a { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } voce non supportata dal formato è stata esclusa
   *[other] { $text }; { $count } voci non supportate dal formato sono state escluse
}
summary-opened = Aperto: { $path }
summary-wrote = Scritto: { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } metodo di accesso, post-quantistico
       *[other] { $count } metodi di accesso, tutti post-quantistici
    }
    [some] { $count ->
        [one] { $count } metodo di accesso, classico
       *[other] { $count } metodi di accesso, alcuni classici
    }
   *[none] { $count ->
        [one] { $count } metodo di accesso
       *[other] { $count } metodi di accesso
    }
}
summary-signatures = { $count ->
    [0] Ora non ci sono firme
    [one] Ora c'è { $count } firma
   *[other] Ora ci sono { $count } firme
}
summary-folders = { $count ->
    [one] { $count } cartella aperta
   *[other] { $count } cartelle aperte
}
summary-projfs-on = Projected File System di Windows: attivato
summary-projfs-off = Projected File System di Windows: disattivato
summary-projfs-restart_needed = Projected File System di Windows: attivo dopo il riavvio di Windows
summary-projfs-unsupported = Projected File System di Windows: non disponibile qui
summary-enabled-on = Projected File System di Windows attivato
summary-enabled-restart_needed = Projected File System di Windows attivato: funzionerà dopo il riavvio di Windows
summary-enabled-declined = Il Projected File System di Windows non è stato attivato: Windows non ha ottenuto l'autorizzazione
summary-key-made = Creata la chiave { $name } ({ $fingerprint })
summary-key-added = Aggiunto: { $name } ({ $fingerprint })
summary-key-deleted = Eliminato: { $name }
summary-key-exported = Chiave esportata
summary-keys = { $count ->
    [one] { $count } chiave
   *[other] { $count } chiavi
}
summary-certificates = { $count ->
    [one] { $count } certificato
   *[other] { $count } certificati
}
job-no-clipboard = Impossibile accedere agli Appunti
job-no-clipboard-body = Seleziona il testo dell'operazione e copialo.
job-copy-hint = Copia il titolo, il risultato e il registro dell'operazione
job-copied = Copiato
job-progress-bytes = { $done } di { $total }
job-progress-entries = { $count ->
    [one] { $done } di { $count } voce
   *[other] { $done } di { $count } voci
}
job-progress-entries-done = { $count ->
    [one] { $count } voce
   *[other] { $count } voci
}
job-not-done = Non completata
job-hide-log = Nascondi registro
job-log = Registro ({ $count })
job-show-report = Mostra rapporto
job-log-label = { $title }: registro
job-log-more = { $count ->
    [one] { $count } altra riga: Copia include l'intero registro.
   *[other] Altre { $count } righe: Copia include l'intero registro.
}
jobs-none = Nessuna operazione
jobs-finished = { $count ->
    [one] { $count } operazione completata
   *[other] { $count } operazioni completate
}
jobs-running = { $count ->
    [one] { $count } operazione in corso
   *[other] { $count } operazioni in corso
}
jobs = Operazioni
jobs-resize = Ridimensiona il pannello delle operazioni
jobs-clear = Rimuovi completate
jobs-hide = Nascondi
jobs-show = Mostra
jobs-list = Elenco delle operazioni

## The report of an extraction that met unsafe entries.

report-title = Voci non estratte come erano memorizzate
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Ignorate ({ $count })
report-renamed = Rinominate ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = rinominata in
report-empty = Il rapporto è vuoto.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Non è stato scritto nulla. Ciò che non può essere riparato è perso; l'estrazione recupera comunque tutti i file non raggiunti dal danno.
job-window-not-extracted = Non estratto: è stato modificato dopo la firma.
job-window-changed-title = { $name } è stato modificato dopo la firma
job-window-dont-extract = Non estrarre
job-window-extract-anyway = Estrai comunque
job-window-changed-warning = Ciò che estrai potrebbe non essere ciò che il firmatario ha creato.
job-window-already-there = { $name } esiste già
job-window-skip = Ignora
job-window-keep-both = Mantieni entrambi
job-window-replace = Sostituisci
job-window-add-to-it = Aggiungi
job-window-add-to-it-hint = “Aggiungi” vi inserisce i file, chiedendo cosa fare con quelli già presenti.
job-window-keep-both-hint = “Mantieni entrambi” scrive { $name } accanto all'esistente.
# How long a job has left: "2 min left".
job-time-left = { $time } rimanenti
job-window-open-folder = Apri cartella
job-window-skipped = Ignorato: l'archivio è stato lasciato com'era.
job-window-done = Completato
job-window-cancelled = Annullato
job-window-failed = { $title }: operazione non riuscita
job-window-some-failed = { $failed ->
    [one] Completato, ma { $failed } operazione su { $count } non è riuscita
   *[other] Completato, ma { $failed } operazioni su { $count } non sono riuscite
}
# Which step runs: "2 of 3".
job-window-position = { $position } di { $count }
job-window-results = Risultati

## Password and overwrite prompts.

password-needed = Password necessaria
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: la voce “{ $name }” è crittografata.
password-this-job = BeeZip la usa solo per questa operazione e non la salva mai.
overwrite-Replace = Sostituisci
overwrite-ReplaceAll = Sostituisci tutto
overwrite-Skip = Ignora
overwrite-SkipAll = Ignora tutto
overwrite-Rename = Mantieni entrambi
overwrite-already-in = { $name } è già presente in { $archive }
overwrite-exists = Esiste già un file con questo nome
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “Sostituisci” inserisce il nuovo file al suo posto; “Mantieni entrambi” lo aggiunge con un nuovo nome, ad esempio “nome (1).txt”.
overwrite-extracting-hint = “Mantieni entrambi” lo estrae con un nuovo nome, ad esempio “nome (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = tutti
bench-cell-all-threads = { $cell }, tutti i thread
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } thread
   *[other] { $cell }, { $count } thread
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Velocità mostrata
bench-compression-speed = Velocità di compressione
bench-decompression-speed = Velocità di decompressione
bench-codecs = Codec
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 thread · ■ alcuni thread · ◆ tutti i thread
bench-empty = Ogni cella compare qui non appena è completata.
bench-axis-compression = Velocità di compressione, MB/s (scala logaritmica)
bench-axis-decompression = Velocità di decompressione, MB/s (scala logaritmica)
bench-axis-size = Dimensione dopo la compressione (più piccola è più in alto)
bench-tip-size = { $percent } della dimensione ({ $size })
bench-tip-compressing = Compressione: { $speed }, { $memory } di memoria
bench-tip-decompressing = Decompressione: { $speed }, { $memory } di memoria
bench-results = Risultati del benchmark
bench-codec = Codec
bench-compressing = Compressione
bench-decompressing = Decompressione
bench-memory-compressing = Memoria in compressione
bench-memory-decompressing = Memoria in decompressione
bench-time = Tempo
# { $error } comes from the engine, in English.
bench-cell-failed = Non riuscita: { $error }
bench-grid-default = I codec e i livelli più comuni (circa 10 secondi)
bench-grid-full = Ogni codec a ogni livello (qualche minuto)
bench-grid-threads = zstd e xz con 1, 4 e tutti i thread (64 MiB, circa un minuto)
bench = Benchmark
bench-pick-title = Benchmark su un file
bench-description = Ogni codec comprime e decomprime un campione in memoria. Non viene scritto nulla.
bench-sample = Campione
bench-sample-own = Quello di BeeZip: 8 MiB di testo, JSON, codice, tabelle binarie e byte casuali
bench-sample-file = Un file, letto in 16 sezioni distribuite al suo interno
bench-file = File
bench-cells-label = Celle
bench-cancelled = { $cells ->
    [one] Annullato dopo { $cells } cella, { $secs } s.
   *[other] Annullato dopo { $cells } celle, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } cella in { $secs } s, su { $cpus } CPU logiche.
   *[other] { $cells } celle in { $secs } s, su { $cpus } CPU logiche.
}
bench-failed = { $count ->
    [one] { $count } non riuscita.
   *[other] { $count } non riuscite.
}
bench-cell-of = Cella { $cell } di { $count }: { $current }
bench-preparing = Preparazione del campione…

## About BeeZip, and the update banner.

about-notices-failed = Impossibile caricare gli avvisi. THIRD_PARTY_NOTICES.md si trova accanto a BeeZip.exe.
about-loading = Caricamento…
about-checking = Controllo in corso…
about-up-to-date = BeeZip { $version } è la versione più recente.
about-available-download = È disponibile BeeZip { $version }: il banner sotto le schede lo scarica.
about-available-install = È disponibile BeeZip { $version }: il banner sotto le schede lo installa.
about-store = Microsoft Store mantiene aggiornata questa copia di BeeZip.
about-check = Cerca aggiornamenti
about-update-check = Ricerca aggiornamenti
about-title = Informazioni su BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, build { $profile }.
about-version-commit = BeeZip { $version }, { $platform }, build { $profile }, commit { $commit }.
about-license = Concesso in licenza con MIT o Apache-2.0, a tua scelta.
about-formats = Formati
about-read = Legge
about-encrypt = Crittografa
about-codecs = Codec: { $codecs }. Ogni formato può essere diviso in volumi (“a.zip.001”…) e un archivio suddiviso si apre da una qualsiasi delle sue parti.
about-notices = Avvisi di terze parti
update-downloading-share = Download in corso… { $share }
update-downloading = Download in corso…
update-waiting = { $count ->
    [one] In attesa del termine di un'operazione…
   *[other] In attesa del termine di { $count } operazioni…
}
update-installing = Installazione in corso; BeeZip verrà riavviato…
update-available = È disponibile BeeZip { $version }.
update-whats-new = Novità
update-download = Scarica
update-when-jobs-finish = Aggiorna al termine delle operazioni
update-and-restart = Aggiorna e riavvia

## Copy as CLI.

cli-no-clipboard = Impossibile accedere agli Appunti. Seleziona la riga qui sopra e copiala.
cli-copy-hint = Copia il comando beezip che fa la stessa cosa
cli-copy = Copia come CLI
cli-password-left-out = La password è esclusa; il comando la chiederà.

## The preview pane.

preview-too-big = Questa immagine supera i 16 MiB, troppo grande per l'anteprima. Estraila per aprirla.
preview-cancelled = L'anteprima è stata annullata.
preview-first-64k = Vengono mostrati i primi 64 KiB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Alcuni byte non erano UTF-8 e vengono mostrati come �.
preview-load-more = Carica altro
preview-sha256-no-clipboard = Seleziona lo SHA-256 e copialo.
preview-copy-sha256 = Copia lo SHA-256
preview-copy-sha256-hint = Copia lo SHA-256 del file
preview-select = Seleziona un file per visualizzarne l'anteprima.
preview-solid = Questo archivio è solido: l'anteprima di un file decodifica tutto ciò che è memorizzato prima di esso nel suo blocco, il che può richiedere tempo.
preview-files = Mostra le anteprime dei file

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Comandi
palette-placeholder = Digita un comando o un'azione…
palette-no-match = Nessun comando corrispondente.
# The list of what matches what was typed, for screen readers.
palette-matches = Suggerimenti
form-no-arguments = Questo comando non accetta argomenti.
form-choose = Scegli…
form-default = Predefinito
form-one-per-line = Uno per riga

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (doppio clic per la larghezza predefinita)
splitter-hint-height = { $label } (doppio clic per l'altezza predefinita)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Apre archivi, post-quantistica (age1pq1…)
key-kind-classic = Apre archivi, classica (age1…), per strumenti age meno recenti
key-kind-signing = Firma archivi (bzsig1…)
key-kind-short-post-quantum = Apre archivi, post-quantistica
key-kind-short-classic = Apre archivi, classica
key-kind-short-signing = Firma archivi
key-kind-short-certificate = Certificato
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, rilasciato da { $issuer }
contact-certificate-self = { $who }, autofirmato
contact-certificate-until = { $text }, valido fino al { $day }
contact-certificate-expired = { $text }, scaduto il { $day }
keys-sealed-windows = Le chiavi private sono protette da Windows per il tuo account e non lasciano mai questo PC, a meno che tu non ne esegua il backup.
keys-sealed-macos = Le chiavi private sono conservate nel tuo portachiavi login e non lasciano mai questo Mac, a meno che tu non ne esegua il backup.
keys-sealed-other = Le chiavi private sono conservate in file che solo tu puoi leggere, come fanno age e ssh con le proprie.
keys-no-clipboard-body = Fai clic sulla finestra e riprova.
keys-backup-title = Backup di { $name }
keys-backup-description = Chiunque la possieda può aprire ciò che la chiave apre o firmare al posto tuo. Conservala offline, in un luogo sicuro.
keys-private-copied = Chiave privata copiata
keys-certificate-copied = Certificato di { $name } copiato
keys-public-copied = Chiave pubblica di { $name } copiata
keys-show-private-question = Mostrare la chiave privata di { $name }?
keys-show-private-body = { $signing ->
    [yes] Chiunque la possieda può aprire ciò che apre o firmare al posto tuo.
   *[no] Chiunque la possieda può aprire ciò che apre.
}
keys-show-it = Mostrala
keys-delete-own-signing = Non potrai più firmare con questa chiave.
keys-delete-own = Gli archivi che solo questa chiave apre non potranno più essere aperti.
keys-delete-contact = Gli archivi che crei non la proporranno più.
keys-delete-question = Eliminare { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, data di aggiunta: { $date }
# { $reason } comes from the system, in English.
keys-refused = Ne riconosce le firme; non è possibile crittografare archivi per questa chiave: { $reason }
keys-copy-certificate = Copia il certificato di { $name }
keys-copy-public = Copia la chiave pubblica di { $name }
keys-copy-certificate-hint = Copia il certificato (PEM)
keys-copy-public-hint = Copia la chiave pubblica, da condividere
keys-backup-hint = Mostra la chiave privata, per un backup
keys-backup = Backup…
keys-delete-name = Elimina { $name }
keys-ready = { $name } è pronta
keys-ready-signing = Sceglila in Firma con.
keys-ready-share = Condividi la sua chiave pubblica, così gli altri potranno crittografare per te.
keys-make = Crea una chiave
keys-name-placeholder = Un nome, ad esempio Lavoro
keys-what-for = A cosa serve
keys-make-button = Crea
keys-add = Aggiungi una chiave o un certificato
filter-keys-certificates = Chiavi e certificati
keys-one-of-yours = { $name } è una delle tue chiavi
keys-add-hint = Una chiave pubblica (age1…, age1pq1…, bzsig1…) o il certificato di qualcuno (.cer, .crt, .der, .pem) diventa un contatto; una chiave privata diventa tua.
keys-whose = Di chi è
keys-paste-instead = Incolla invece
keys-key = Chiave
keys-paste-placeholder = Incolla qui la chiave o il certificato
keys-from-file = Da un file…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Può crittografare e firmare
certificate-can-encrypt = Può crittografare
certificate-can-sign = Può firmare
certificate-cant = Non utilizzabile
certificate-key-software = la sua chiave privata è qui
certificate-key-smart-card = la sua chiave privata è su una smart card
certificate-key-tpm = la sua chiave privata è nel TPM
certificate-key-file = la sua chiave privata è in un file
certificate-no-key = nessuna chiave privata qui
certificate-untrusted = non considerato attendibile dal sistema
certificate-expired = scaduto
certificates-list-failed = Impossibile elencare i certificati: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Nessun certificato in Personale o Altre persone può crittografare o firmare.
certificates-none-macos = Nessun certificato nel tuo portachiavi può crittografare o firmare.
certificates-none-other = In Linux i certificati provengono da file: scegline uno in Persone e chiavi.
certificates-title = Certificati
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Rilasciato da { $issuer }, { $algorithm }, valido fino al { $date }
certificate-line-store = Rilasciato da { $issuer }, { $algorithm }, valido fino al { $date }, in { $store }
certificate-store-other-people = Altre persone
certificate-store-personal = Personale
certificate-cant-encrypt = Non può crittografare: { $reason }
keys-yours = Le tue chiavi
# { $sealed } says where the private keys are kept.
keys-yours-description = Chiavi per cui è possibile crittografare gli archivi e chiavi che li firmano. { $sealed }
keys-list-failed = Impossibile elencare le tue chiavi: { $error }
keys-none = Ancora nessuna chiave.
keys-contacts = Contatti
keys-contacts-description = Chiavi pubbliche e certificati di altre persone, per nome, per crittografare per loro e riconoscere le loro firme.
keys-no-contacts = Ancora nessun contatto.
certificates-description = I certificati del sistema che possono crittografare o firmare archivi.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = il percorso risale fuori con ..
skip-reason-outside-dest = porta fuori dalla destinazione
skip-reason-links-disabled = collegamenti disattivati
skip-reason-link-outside = il collegamento punta fuori dalla destinazione
skip-reason-link-target-missing = la destinazione del collegamento non esiste
skip-reason-invalid-path = percorso non valido
skip-reason-unsupported = non supportato
skip-reason-unreadable = non leggibile
skip-reason-exists = esiste già
skip-reason-not-newer = non più recente del file esistente
skip-reason-blocked = bloccato
skip-reason-link-failed = creazione del collegamento non riuscita
