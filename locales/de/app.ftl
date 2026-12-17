# BeeZip's app, in German (de).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (de): the words this translation uses throughout.
# archive → Archiv
# entry → Eintrag
# item (a file or folder, as Explorer counts them) → Element
# file → Datei
# folder → Ordner
# extract → extrahieren (as Explorer's "Alle extrahieren")
# compress → komprimieren
# add → hinzufügen
# open → öffnen
# test → testen
# convert → konvertieren
# repair → reparieren
# mend → beheben (damage: "Schäden beheben"); a mended archive is "repariert"
# rebuild (damaged parts) → wiederherstellen
# recovery data → Wiederherstellungsdaten
# recovery key → Wiederherstellungsschlüssel
# password → Kennwort
# key → Schlüssel
# public key → öffentlicher Schlüssel
# private key → privater Schlüssel
# signing key → Signaturschlüssel
# contact → Kontakt
# certificate → Zertifikat
# certificate's subject → Antragsteller
# fingerprint → Fingerabdruck
# signature / sign → Signatur / signieren
# signer → Signaturgeber (as Windows' Digital Signatures tab names it)
# encrypt / encrypted → verschlüsseln / verschlüsselt
# unlock → entsperren
# way in → Zugang (plural: Zugänge)
# post-quantum / classic → quantensicher / klassisch
# overwrite → überschreiben; replace → ersetzen
# skip → überspringen
# job → Vorgang (job window → Vorgangsfenster)
# version → Version
# compact → kompaktieren
# cut short (an edit) → unterbrochen
# cut back (to a version) → zurücksetzen
# in place → direkt
# damaged / damage → beschädigt / Schaden
# settings → Einstellungen
# preview → Vorschau
# preview pane → Vorschaufenster
# right-click menu → Kontextmenü
# Explorer → Datei-Explorer
# open as a folder → als Ordner öffnen
# put in archive → ins Archiv übernehmen
# mark of the web → Download-Kennzeichnung (Mark of the Web)
# volume (of a split archive) → Teilarchiv
# compression level → Komprimierungsstufe, Stufe
# solid → solid
# tab → Registerkarte
# This PC → Dieser PC
# security key → Sicherheitsschlüssel
# Projected File System → Windows Projected File System (as Windows Features lists it)
# split (archive) → mehrteilig (mehrteiliges Archiv); "geteilt" reads as "shared"
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB (as Explorer shows sizes)
# Ctrl, Del, Backspace → Strg, Entf, Rücktaste
# Address: "Sie". Quotation marks: „…“.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip konnte es nicht finden.
error-UnsupportedFormat = BeeZip kann diesen Dateityp nicht öffnen.
error-UnsupportedOperation = Das ist mit diesem Archiv in BeeZip nicht möglich.
error-PasswordRequired = Es ist ein Kennwort erforderlich.
error-WrongPassword = Das Kennwort ist falsch.
error-Corrupt = Das Archiv ist beschädigt.
error-OutsideSandbox = Das liegt außerhalb der Ordner, in die BeeZip hier schreiben darf.
error-KeyRequired = Es ist verschlüsselt, und hier ist kein Zugang dafür verfügbar.
error-SignatureRequired = Es ist nicht vom erforderlichen Signaturgeber signiert.
error-Conflict = Dort ist bereits etwas vorhanden.
error-LimitExceeded = Es überschreitet einen der Grenzwerte von BeeZip.
error-Cancelled = Abgebrochen.
error-BackendUnavailable = Etwas, das BeeZip dafür benötigt, ist nicht verfügbar.
error-Io = Das Lesen oder Schreiben einer Datei ist fehlgeschlagen.
error-Unsafe = Einige Einträge wurden ausgelassen, weil ihr Extrahieren nicht sicher war.
error-InvalidArgs = BeeZip wurde um etwas gebeten, das es nicht ausführen kann.
error-Internal = In BeeZip ist ein Fehler aufgetreten.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } beschädigter Eintrag ({ $what })
   *[other] { $count } beschädigte Einträge ({ $what })
}
error-already-exists = `{ $path }` ist bereits vorhanden
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } unsicherer Eintrag wurde übersprungen
   *[other] { $count } unsichere Einträge wurden übersprungen
}; { $files ->
    [one] { $files } Datei nach { $dest } extrahiert
   *[other] { $files } Dateien nach { $dest } extrahiert
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` wurde nicht extrahiert: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Das Archiv hat Wiederherstellungsdaten, die den Schaden möglicherweise beheben können: { $command }
error-recovery-mends = { $error }. Es ist an { $places ->
    [one] { $places } Stelle
   *[other] { $places } Stellen
} beschädigt ({ $size }), und die Wiederherstellungsdaten können das beheben: { $command }
error-recovery-mends-itself = { $error }. Es ist an { $places ->
    [one] { $places } Stelle
   *[other] { $places } Stellen
} der Wiederherstellungsdaten selbst beschädigt, und die Wiederherstellungsdaten können das beheben: { $command }
error-recovery-too-much = { $error }. Es ist an { $places ->
    [one] { $places } Stelle
   *[other] { $places } Stellen
} beschädigt ({ $size }), und das ist mehr, als die Wiederherstellungsdaten beheben (bis zu { $most } Stellen oder { $run } am Stück), daher kann es nicht behoben werden
error-recovery-too-much-itself = { $error }. Es ist an { $places ->
    [one] { $places } Stelle
   *[other] { $places } Stellen
} der Wiederherstellungsdaten selbst beschädigt, und das ist mehr, als die Wiederherstellungsdaten beheben (bis zu { $most } Stellen oder { $run } am Stück), daher kann es nicht behoben werden
error-recovery-no-damage = { $error }. Die Wiederherstellungsdaten des Archivs finden in dem, was sie abdecken, keinen Schaden und können dies daher nicht beheben

## The welcome screen, shown with no archive open.

welcome-drop-here = Dateien hier ablegen
welcome-drop-to-open = Zum Öffnen ablegen
welcome-intro = Legen Sie ein Archiv hier ab, um es zu durchsuchen, oder Dateien und Ordner, um sie in ein neues zu packen. BeeZip liest zip, 7z, RAR, tar und komprimierte Dateien, auch mehrteilige Archive.
welcome-open = Archiv öffnen…
welcome-open-as-folder = Als Ordner öffnen…
welcome-open-as-folder-title = Ein Archiv als Ordner anzeigen, den jedes Programm verwenden kann
welcome-new = Neues Archiv…
welcome-settings = Einstellungen
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Strg+K listet alle Befehle auf.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Archive mit BeeZip öffnen?
default-app-choose = BeeZip auswählen…
default-app-not-now = Nicht jetzt
default-app-close = Schließen
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = In Windows können Sie BeeZip für jeden Dateityp, den Sie verwenden, auf der BeeZip-Seite in den Einstellungen auswählen.
default-app-windows-settings = In Windows können Sie BeeZip für jeden Dateityp, den Sie verwenden, unter Einstellungen → Apps → Standard-Apps auswählen.
default-app-other = BeeZip wird zur App für zip, 7z, tar und die anderen Archive, die es liest.
default-app-macos = BeeZip wird zur App für zip, 7z, tar und die anderen Archive, die es liest. macOS fordert Sie möglicherweise zur Bestätigung auf.
default-app-choosing = BeeZip wird ausgewählt
default-app-another = Andere App

opening-title = Archive öffnen
opening-description = { $platform ->
    [windows] Die App, mit der der Datei-Explorer jeden Archivtyp öffnet.
    [macos] Die App, mit der der Finder jeden Archivtyp öffnet.
   *[other] Die App, mit der Ihr Dateimanager jeden Archivtyp öffnet.
}
opening-now = Aktuell
opening-checking = Wird geprüft…
opening-check-failed = Prüfung nicht möglich: { $error }
opening-unknown = Das System gibt nicht an, welche App welchen Typ öffnet.
opening-windows-asks = Windows fragt nach
opening-no-app = Keine App
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip aus dem Microsoft Store
opening-copy-in = BeeZip in { $folder }
opening-another-copy = Eine andere Kopie von BeeZip
opening-no-types = Noch keine Typen
opening-not-installed = Diese Kopie von BeeZip ist nicht installiert und ändert daher keine Dateitypen.
opening-default-apps = Standard-Apps
opening-default-apps-title = Die BeeZip-Seite in den Windows-Einstellungen, auf der Sie es für jeden Typ auswählen
opening-with-beezip = Archive mit BeeZip öffnen

## Settings. A `$platform` is windows, macos or linux.

settings-title = Einstellungen
settings-description = Änderungen werden sofort gespeichert.
settings-created-later = (wird erstellt, wenn Sie eine Einstellung ändern)
settings-open-config = config.toml öffnen
settings-opening-config = config.toml wird geöffnet
settings-show-in-folder = Im Ordner anzeigen
settings-showing-config = config.toml wird angezeigt
settings-done = Fertig
settings-load-failed = Die Einstellungen konnten nicht gelesen werden: { $error }
settings-config-broken = config.toml kann nicht verwendet werden, daher verwendet BeeZip die Standardwerte, bis die Datei korrigiert ist. Wenn Sie hier eine Einstellung ändern, wird die Datei korrigiert, sofern sie noch gültiges TOML ist.
settings-paths-none = Keine

settings-appearance = Darstellung
settings-theme = Design
settings-theme-hint = { $platform ->
    [macos] „System“ folgt dem hellen oder dunklen Modus von macOS.
    [linux] „System“ folgt dem hellen oder dunklen Modus des Systems.
   *[windows] „System“ folgt dem hellen oder dunklen Modus von Windows.
}
theme-system = System
theme-light = Hell
theme-dark = Dunkel

settings-language = Sprache
settings-language-system = { $platform ->
    [macos] Wie macOS ({ $name })
    [linux] Wie das System ({ $name })
   *[windows] Wie Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Die App, ihre Vorgangsfenster, das Kontextmenü des Datei-Explorers und das Vorschaufenster. Die Befehlszeile bleibt auf Englisch.
   *[other] Die App. Die Befehlszeile bleibt auf Englisch.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Übersetzt von Claude (KI).
settings-language-correct = Korrektur vorschlagen
settings-language-pseudo = Pseudosprache, zum Testen

settings-extracting = Extrahieren
settings-extract-overwrite = Eine Datei ist bereits vorhanden
overwrite-ask = Nachfragen
overwrite-always = Ersetzen
overwrite-newer = Ersetzen, wenn die Kopie im Archiv neuer ist
overwrite-rename = Beide behalten, die neue umbenennen
overwrite-never = Vorhandene Datei behalten
settings-links = Links
settings-links-hint = Aus: Symbolische Links und Hardlinks eines Archivs werden übersprungen.
settings-links-check = Die Links eines Archivs erstellen
settings-motw = Download-Kennzeichnung
settings-motw-hint = { $platform ->
    [macos] macOS prüft eine als aus dem Internet heruntergeladen gekennzeichnete App, bevor sie zum ersten Mal geöffnet wird.
   *[other] Windows warnt vor dem Öffnen von Dateien, die als aus dem Internet heruntergeladen gekennzeichnet sind.
}
settings-motw-all = { $platform ->
    [macos] Für die extrahierten Dateien beibehalten, wie das Archivierungsprogramm
   *[other] Für die extrahierten Dateien beibehalten, wie der Datei-Explorer
}
settings-motw-none = Weglassen
settings-names = Namenscodierung
settings-names-hint = Für Namen, die ein Archiv als Bytes speichert: ZIP-Archive ohne UTF-8-Flag und tar-Archive. Jede Registerkarte kann ihre eigene wählen.
settings-threads = Threads
settings-extract-threads-hint = Für zip und xz. 0 bedeutet einen pro Kern; 1 verwendet einen.

settings-editing = Bearbeiten
settings-editing-description = Hinzufügen von Dateien zu einem Archiv, über das Dialogfeld „Hinzufügen“ oder beezip add.
settings-edit-overwrite = Ein Eintrag ist bereits vorhanden

settings-creating = Erstellen
settings-create-threads-hint = 0 bedeutet einen pro Kern.
settings-recovery = Wiederherstellungsdaten
settings-recovery-hint = Für neue .bhive-Archive, über „Neues Archiv“ und die Befehlszeile: Damit kann „Reparieren“ beschädigte Teile Byte für Byte wiederherstellen.
settings-codec = Codec für einzelne Dateien
settings-codec-hint = Was beezip compress verwendet, wenn kein Codec angegeben ist.

settings-levels = Komprimierungsstufen
settings-levels-description = { $platform ->
    [windows] Die Stufe, mit der BeeZip komprimiert, wenn Sie keine auswählen, etwa über das Kontextmenü des Datei-Explorers oder die Befehlszeile. „Neues Archiv“ und „Dateien hinzufügen“ beginnen ebenfalls damit. Niedriger ist schneller, höher ergibt kleinere Dateien. Bis Sie einen Schieberegler bewegen, behält jedes Format seinen eigenen Standardwert.
   *[other] Die Stufe, mit der BeeZip komprimiert, wenn Sie keine auswählen, etwa über die Befehlszeile. „Neues Archiv“ und „Dateien hinzufügen“ beginnen ebenfalls damit. Niedriger ist schneller, höher ergibt kleinere Dateien. Bis Sie einen Schieberegler bewegen, behält jedes Format seinen eigenen Standardwert.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = Für { $what }.
settings-levels-and = { $first } sowie { $second }
settings-levels-files = Dateien vom Typ { $list }
settings-levels-streams = { $name }-Streams
settings-levels-archives = Archive vom Typ { $list }
settings-levels-default-of = Der Standardwert für { $name } ist { $level }.
level-default = { $level } (Standard)
level-reset = { $name } auf den Standardwert zurücksetzen
level-reset-all-title = Auf die Standardwerte zurücksetzen
level-reset-title = Auf den Standardwert ({ $level }) zurücksetzen

settings-limits = Grenzwerte
settings-limits-description = Was ZIP-Bomben und ausufernde Archive stoppt. Ein leeres Feld setzt einen Grenzwert auf seinen Standardwert zurück.
settings-expansion = Expansionsfaktor
settings-expansion-hint = Wie stark ein Archiv höchstens anwachsen darf: entpackte Größe geteilt durch gepackte Größe.
settings-entries = Einträge
settings-entries-hint = Die maximale Anzahl an Einträgen in einem Archiv.
settings-memory = Decoderspeicher
settings-memory-hint = In MB, pro Decoder.
settings-total = Gesamtgröße
settings-total-hint = Die maximale Datenmenge, die ein Vorgang entpacken darf, in Bytes.
settings-unlimited = Unbegrenzt

settings-job-windows = Vorgangsfenster
settings-job-windows-description = Das Kontextmenü des Datei-Explorers öffnet für jeden Klick eines: Hier extrahieren, Archiv testen, Zu „…“ hinzufügen
settings-when-done = Nach Abschluss
settings-close-when-done = Fenster schließen, wenn der Vorgang erfolgreich war und nichts übersprungen oder umbenannt wurde

settings-store = Microsoft Store
settings-store-description = Der Microsoft Store hält diese Kopie von BeeZip auf dem neuesten Stand.
settings-store-local-cache = Diese Einstellungen befinden sich im eigenen Ordner des Store-Pakets, den Windows beim Deinstallieren von BeeZip entfernt.
settings-updates = Updates
settings-updates-description = BeeZip fragt bei GitHub nach der neuesten Version. Ein Update wird nur heruntergeladen und installiert, wenn Sie darauf klicken.
settings-look-for-updates = Nach Updates suchen
settings-updates-check = Beim Start von BeeZip, höchstens einmal täglich

settings-mcp = MCP-Server
settings-mcp-description = Für beezip mcp, das KI-Assistenten verwenden. Die Optionen --root und --read-only haben Vorrang vor diesen Einstellungen.
settings-mcp-roots = Schreiben erlaubt in
settings-mcp-roots-hint = Ein Ordner pro Zeile. Ohne Ordner können Assistenten Archive lesen, aber nichts schreiben.
settings-read-only = Schreibgeschützt
settings-read-only-check = Nur die Befehle anbieten, die nichts schreiben

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Datei-Explorer-Menü
explorer-description = Die Elemente von BeeZip im Kontextmenü des Datei-Explorers und sein Vorschaufenster, für Ihr Windows-Konto.
explorer-menu = Menü
explorer-checking = Wird geprüft…
explorer-only-windows = Das Menü des Datei-Explorers gibt es nur unter Windows.
explorer-check-failed = Das Menü konnte nicht geprüft werden: { $error }
explorer-installed-top = Installiert: Elemente auf oberster Ebene
explorer-installed-submenu = Installiert: ein Untermenü „BeeZip“
explorer-installed-modern-dev = Installiert: Menü von Windows 11, als Entwicklungspaket
explorer-installed-modern = Installiert: Menü von Windows 11
explorer-from-store = Vom Microsoft Store-Paket bereitgestellt
explorer-not-installed = Nicht installiert
explorer-other-store = BeeZip aus dem Microsoft Store ist ebenfalls installiert, daher zeigt der Datei-Explorer zwei BeeZip-Menüs. Deinstallieren Sie eines davon.
explorer-other-installer = BeeZip aus dem Installationsprogramm oder eine portable Kopie hat ebenfalls ein Menü, daher zeigt der Datei-Explorer zwei BeeZip-Menüs. Deinstallieren Sie eines davon oder entfernen Sie sein Menü in dessen Einstellungen.
explorer-install-question = BeeZip zum Kontextmenü des Datei-Explorers hinzufügen?
explorer-install = Installieren
explorer-repair-question = Das Datei-Explorer-Menü von BeeZip erneut registrieren? Damit wird ein Menü repariert, das nicht mehr funktioniert.
explorer-repair = Reparieren
explorer-remove-question = BeeZip aus dem Kontextmenü des Datei-Explorers entfernen? Diese Einstellungen bleiben für eine erneute Installation erhalten.
explorer-remove = Entfernen
explorer-cancel = Abbrechen
explorer-layout = Layout
explorer-layout-modern-hint = Das Menü von Windows 11 zeigt immer ein Untermenü.
explorer-layout-hint = Aus: Jedes Element steht auf oberster Ebene des Menüs.
explorer-layout-check = Die Elemente in einem Untermenü „BeeZip“ anzeigen
explorer-items = Elemente
explorer-items-hint = Archivelemente werden nur für Archive angezeigt.
explorer-preview = Vorschaufenster
explorer-preview-store-hint = Das Vorschaufenster des Datei-Explorers (Alt+P) listet den Inhalt eines ausgewählten Archivs auf. Das Microsoft Store-Paket hat immer seine Vorschau; ist diese Option deaktiviert, meldet das Fenster stattdessen, dass Vorschauen deaktiviert sind.
explorer-preview-hint = Das Vorschaufenster des Datei-Explorers (Alt+P) listet den Inhalt eines ausgewählten Archivs auf, auch wenn eine andere App diesen Typ öffnet.
explorer-preview-check = Archivinhalt im Vorschaufenster anzeigen
explorer-preview-skipped = { $count ->
    [one] { $types } behält die Vorschau einer anderen App.
   *[other] { $types } behalten die Vorschau einer anderen App.
}
menu-item-open = Mit BeeZip öffnen
menu-item-open-folder = Als Ordner öffnen
menu-item-extract-here = Hier extrahieren
menu-item-extract-folder = Nach „a\“ extrahieren
menu-item-extract-to = Extrahieren nach…
menu-item-test = Archiv testen
menu-item-close-folder = Schließen (bei einem geöffneten Ordner)
menu-item-add-zip = Zu „a.zip“ hinzufügen
menu-item-add-bhive = Zu „a.bhive“ hinzufügen
menu-item-add-7z = Zu „a.7z“ hinzufügen
menu-item-add-tar-zst = Zu „a.tar.zst“ hinzufügen
menu-item-compress-to = Komprimieren in…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Das Öffnen dieses Archivs mit seinem Kennwort benötigt { $need } GB Arbeitsspeicher, mehr als die Hälfte der { $total } GB dieses Computers. Andere Programme werden möglicherweise langsamer, bis der Vorgang abgeschlossen ist.
memory-question-ask = So viel Arbeitsspeicher verwenden?
memory-use = Verwenden
memory-dont = Nicht öffnen
update-store = Der Microsoft Store hält diese Kopie von BeeZip auf dem neuesten Stand.
update-not-built = Dieser Build von BeeZip sucht nicht nach Updates.
update-off = Die Suche nach Updates ist in den Einstellungen deaktiviert.
update-portable = Eine portable Kopie von BeeZip installiert keine Updates: Laden Sie die neue Version über das Banner herunter.
update-none = Es gibt kein Update zum Installieren: Suchen Sie zuerst nach Updates.
# { $error } is the updater's own message, in English.
update-download-failed = Das Update auf { $version } konnte nicht heruntergeladen werden: { $error }
update-install-failed = Das Update auf { $version } konnte nicht installiert werden: { $error }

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
palette-theme = Design: { $theme }
# Beside the theme in use now.
palette-current = aktuell

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Automatisch: UTF-8, sonst die Codepage von Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, USA (437)
encoding-cp850 = DOS, Westeuropa (850)
encoding-cp852 = DOS, Mitteleuropa (852)
encoding-cp866 = DOS, Kyrillisch (866)
encoding-cp932 = Japanisch, Shift-JIS (932)
encoding-euc-jp = Japanisch, EUC-JP
encoding-cp936 = Chinesisch (vereinfacht), GBK (936)
encoding-gb18030 = Chinesisch (vereinfacht), GB18030
encoding-cp950 = Chinesisch (traditionell), Big5 (950)
encoding-cp949 = Koreanisch (949)
encoding-cp874 = Thailändisch (874)
encoding-cp1250 = Windows, Mitteleuropa (1250)
encoding-cp1251 = Windows, Kyrillisch (1251)
encoding-cp1252 = Windows, Westeuropa (1252)
encoding-cp1253 = Windows, Griechisch (1253)
encoding-cp1254 = Windows, Türkisch (1254)
encoding-cp1255 = Windows, Hebräisch (1255)
encoding-cp1256 = Windows, Arabisch (1256)
encoding-cp1257 = Windows, Baltisch (1257)
encoding-cp1258 = Windows, Vietnamesisch (1258)
encoding-koi8-r = Kyrillisch, KOI8-R
encoding-koi8-u = Kyrillisch, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Kyrillisch (ISO 8859-5)
encoding-iso-8859-7 = Griechisch (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } kann nicht gelesen werden: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } Vorgang wird ausgeführt. Abbrechen und beenden?
   *[other] { $count } Vorgänge werden ausgeführt. Abbrechen und beenden?
}
close-guard-close-question = { $count ->
    [one] { $count } Vorgang wird ausgeführt. Abbrechen und schließen?
   *[other] { $count } Vorgänge werden ausgeführt. Abbrechen und schließen?
}
close-guard-quit = Abbrechen und beenden
close-guard-close = Abbrechen und schließen
close-guard-keep-working = Weiterarbeiten

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Lesen von { $name }
job-adding = Hinzufügen von { $name }
job-deleting = Löschen von { $name }
job-exporting = Exportieren von { $name }
job-making = Erstellen von { $name }

## Buttons many dialogs share.

dialog-done = Fertig
dialog-cancel = Abbrechen
dialog-close = Schließen
dialog-browse = Durchsuchen…
dialog-dismiss = Ausblenden

## A tab's name encoding.

encoding-as-settings = Wie in den Einstellungen
encoding-hint = Für Namen, die ein Archiv als Bytes speichert: ZIP-Archive ohne UTF-8-Flag und tar-Archive. Wählen Sie eine andere, wenn die Namen falsch aussehen.
encoding-title = Namenscodierung für { $name }
encoding-read-as = Namen lesen als

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Aus
recovery-amount-suggested = { $amount } (empfohlen)
# { $run } is a size: "31.2 MiB".
recovery-mends = bis zu { $places ->
    [one] { $places } beschädigte Stelle
   *[other] { $places } beschädigte Stellen
} oder { $run } am Stück behebbar
recovery-mends-each-part = bis zu { $places ->
    [one] { $places } beschädigte Stelle
   *[other] { $places } beschädigte Stellen
} oder { $run } am Stück behebbar, in jedem seiner { $parts } Teile
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Die letzte Bearbeitung ist nicht abgedeckt: { $size }, geschrieben von einer BeeZip-Version ohne Wiederherstellungsdaten.
recovery-no-damage = Keine Schäden in dem Bereich, den die Wiederherstellungsdaten abdecken.
recovery-damaged-own = Beschädigt an { $count ->
    [one] { $count } Stelle
   *[other] { $count } Stellen
} der Wiederherstellungsdaten selbst
recovery-damaged = Beschädigt an { $count ->
    [one] { $count } Stelle
   *[other] { $count } Stellen
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; die Wiederherstellungsdaten können das beheben.
recovery-damage-too-much = { $where }: mehr, als die Wiederherstellungsdaten beheben (bis zu { $places ->
    [one] { $places } Stelle
   *[other] { $places } Stellen
} oder { $run } am Stück).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } Block
   *[other] { $count } Blöcke
} der Wiederherstellungsdaten selbst
repair-places = { $count ->
    [one] { $count } beschädigte Stelle
   *[other] { $count } beschädigte Stellen
} ({ $size })
repair-places-and-own = { $places } und { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } direkt repariert: { $rebuilt } wiederhergestellt
repair-mended-into = { $name } repariert und als { $out } gespeichert: { $rebuilt } wiederhergestellt
repair-couldnt-mend = { $name } konnte nicht repariert werden
repair-unmendable-parts = { $count ->
    [one] { $count } Teil mit mehr Schäden, als seine Wiederherstellungsdaten beheben, unverändert gelassen
   *[other] { $count } Teile mit mehr Schäden, als ihre Wiederherstellungsdaten beheben, unverändert gelassen
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } auf Version { $version } zurückgesetzt; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } auf Version { $version } zurückgesetzt; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } musste nicht repariert werden: Die Wiederherstellungsdaten finden keinen Schaden
repair-not-needed = { $name } musste nicht repariert werden

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Kennwort
slot-recovery-key = Wiederherstellungsschlüssel
slot-public-key = Öffentlicher Schlüssel
slot-post-quantum-key = Quantensicherer öffentlicher Schlüssel
slot-rsa-certificate = RSA-Zertifikat
slot-ec-p256 = EC-Zertifikat oder Dieser PC (P-256)
slot-ec-p384 = EC-Zertifikat (P-384)
slot-security-key = Sicherheitsschlüssel oder Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Dieser PC
way-security-key = Sicherheitsschlüssel
way-ec-p256 = EC-Zertifikat (P-256)

recipient-empty = Fügen Sie einen öffentlichen Schlüssel ein oder geben Sie den Namen eines Kontakts ein.
recipient-private-key = Das ist ein privater Schlüssel: Jeder, der ihn hat, kann öffnen, was er öffnet. Fügen Sie stattdessen den öffentlichen Schlüssel (age1…) ein.
recipient-signing-key = Das ist ein Signaturschlüssel (bzsig1…): Er prüft Signaturen, und Archive können nicht für ihn verschlüsselt werden.
recipient-unknown = Weder ein öffentlicher Schlüssel (age1… oder age1pq1…) noch der Name eines Kontakts.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (Ihr Schlüssel)

protection-only-here-this-pc = „Dieser PC“ öffnet es nur auf diesem Computer. Fügen Sie auch ein Kennwort, einen Wiederherstellungsschlüssel, einen Sicherheitsschlüssel oder den Schlüssel einer anderen Person hinzu, damit es auch anderswo geöffnet werden kann.
protection-only-here-hello = Windows Hello öffnet es nur auf diesem Computer. Fügen Sie auch ein Kennwort, einen Wiederherstellungsschlüssel, einen Sicherheitsschlüssel oder den Schlüssel einer anderen Person hinzu, damit es auch anderswo geöffnet werden kann.
protection-only-here-both = „Dieser PC“ und Windows Hello öffnen es nur auf diesem Computer. Fügen Sie auch ein Kennwort, einen Wiederherstellungsschlüssel, einen Sicherheitsschlüssel oder den Schlüssel einer anderen Person hinzu, damit es auch anderswo geöffnet werden kann.
protection-others-could-forge = Jeder, der dies öffnen kann, könnte auch ein Archiv erstellen, das Ihr Kennwort öffnet.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Widersteht Quantencomputern: Jeder Zugang ist quantensicher.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Widersteht Quantencomputern nicht: { $names } verwendet klassische Schlüssel.
   *[other] Widersteht Quantencomputern nicht: { $names } verwenden klassische Schlüssel.
}

recovery-key-length = Ein Wiederherstellungsschlüssel hat 48 Ziffern; dieser hat { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Gruppe { $group } ({ $digits }) enthält einen Tippfehler.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Etwa { $bits } Bit: sehr schwach, in Sekundenschnelle erraten.
strength-weak = Etwa { $bits } Bit: schwach. Vier oder mehr zufällige Wörter sind sicherer.
strength-good = Etwa { $bits } Bit: gut.
strength-strong = Etwa { $bits } Bit: stark.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Prüfen von Windows Projected File System
folders-turning-on-projfs = Aktivieren von Windows Projected File System
folders-extracting-into = Extrahieren von { $name } in einen Ordner
folders-opening-as = Öffnen von { $name } als Ordner
folders-opening = Öffnen von { $name }
folders-closing = Schließen von { $name }
folders-pick-title = Als Ordner öffnen
folders-left-out-links = { $count ->
    [one] { $count } Link
   *[other] { $count } Links
}
folders-left-out-names = { $count ->
    [one] { $count } Name, den Windows nicht unterstützt
   *[other] { $count } Namen, die Windows nicht unterstützt
}
folders-left-out-unsafe = { $count ->
    [one] { $count } unsicherer Pfad
   *[other] { $count } unsichere Pfade
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } wird nicht angezeigt
   *[other] { $list } werden nicht angezeigt
}
folders-open-already = Es war bereits in { $path } geöffnet
folders-opened-copy = Eine Kopie, extrahiert nach { $path }; „Schließen“ entfernt sie
folders-opened-in = In { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } ist als Kopie geöffnet
folders-open-as-folder = { $name } ist als Ordner geöffnet
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Die von Ihnen hinzugefügte Datei wurde
        [changed] Die von Ihnen geänderte Datei wurde
       *[both] Die von Ihnen hinzugefügte oder geänderte Datei wurde
    }
   *[other] { $whose ->
        [added] { $count } von Ihnen hinzugefügte Dateien wurden
        [changed] { $count } von Ihnen geänderte Dateien wurden
       *[both] { $count } von Ihnen hinzugefügte oder geänderte Dateien wurden
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } in { $archive } übernommen
folders-added-moved = { $subject } nach { $folder } verschoben
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } nach { $folder } verschoben, da die Übernahme in { $archive } nicht möglich war: { $why }
folders-added-deleted = { $subject } gelöscht
folders-closed = { $name } geschlossen
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } geschlossen. { $line }
folders-closed-unchanged = { $name } geschlossen, aber das Archiv wurde nicht geändert
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Dieser Ordner enthält { $count } Datei, die Sie hinzugefügt haben. Beim Schließen wird der Ordner entfernt.
        [changed] Dieser Ordner enthält { $count } Datei, die Sie geändert haben. Beim Schließen wird der Ordner entfernt.
       *[both] Dieser Ordner enthält { $count } Datei, die Sie hinzugefügt oder geändert haben. Beim Schließen wird der Ordner entfernt.
    }
   *[other] { $whose ->
        [added] Dieser Ordner enthält { $count } Dateien, die Sie hinzugefügt haben. Beim Schließen wird der Ordner entfernt.
        [changed] Dieser Ordner enthält { $count } Dateien, die Sie geändert haben. Beim Schließen wird der Ordner entfernt.
       *[both] Dieser Ordner enthält { $count } Dateien, die Sie hinzugefügt oder geändert haben. Beim Schließen wird der Ordner entfernt.
    }
}
folders-item-changed = { $name } (geändert)
folders-item-gone = { $name } (gelöscht)
folders-close-title = Ordner schließen
folders-none-open = Kein Archiv ist als Ordner geöffnet.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } war noch geöffnet, als BeeZip oder Windows zuletzt beendet wurde, und ist jetzt geschlossen. Die Dateien, die Sie hinzugefügt oder geändert haben, befinden sich in { $where }.
folders-cleaned-several = { $count } Ordner waren noch geöffnet, als BeeZip oder Windows zuletzt beendet wurde, und sind jetzt geschlossen. Die Dateien, die Sie hinzugefügt oder geändert haben, befinden sich in { $where }.
folders-cleaned-one = Ein Ordner war noch geöffnet, als BeeZip oder Windows zuletzt beendet wurde, und ist jetzt geschlossen. Die Dateien, die Sie hinzugefügt oder geändert haben, befinden sich in { $where }.
folders-kept-title = Die von Ihnen hinzugefügten oder geänderten Dateien wurden behalten

job-extracting = Extrahieren von { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extrahieren von { $what } aus { $name }
job-extracting-items-from = { $count ->
    [one] Extrahieren von { $count } Element aus { $name }
   *[other] Extrahieren von { $count } Elementen aus { $name }
}
job-measuring = Ermitteln der Größe von { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Herausziehen
drag-changed-since-signed = Es wurde nach dem Signieren geändert, daher werden seine Dateien nicht herausgezogen: Extrahieren Sie sie von hier aus, wenn Sie sie trotzdem möchten.
drag-too-big = Das sind { $size }, mehr als die { $cap }, die ein Ziehvorgang zulässt: Der Datei-Explorer würde nicht mehr reagieren, bis alles extrahiert ist. Extrahieren Sie es stattdessen von hier aus.

## Unlocking an encrypted archive.

unlock-kept = BeeZip hält dieses Archiv entsperrt, bis Sie seine Registerkarte schließen, und speichert nie, was Sie eingeben.

job-opening = Öffnen von { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Aktualisieren von { $what } in { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip-Signaturschlüssel (ML-DSA-65 und Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = ein Algorithmus, den BeeZip nicht kennt
# Whom a signature is from, inside the lines below.
signer-you = { $name } (Sie)
signer-expired = { $name } (Zertifikat abgelaufen)
signer-revoked = { $name } (Zertifikat widerrufen)
signer-unknown = einem unbekannten Signaturgeber
signer-own-key = { $name } (Ihr Signaturschlüssel)
signer-certificate = { $subject } (Zertifikat)
signatures-changed = Nach dem Signieren geändert
signatures-unchecked = { $count ->
    [one] Signiert, aber die Signatur konnte nicht geprüft werden
   *[other] Signiert, aber die Signaturen konnten nicht geprüft werden
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Signiert von { $signers }
signatures-signed-by-unchecked = Signiert von { $signers }; { $count ->
    [one] { $count } weitere konnte nicht geprüft werden
   *[other] { $count } weitere konnten nicht geprüft werden
}
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Seine Signatur wird ebenfalls entfernt. BeeZip bietet dann an, es erneut mit Ihrem Schlüssel { $keys } zu signieren.
   *[other] Seine { $count } Signaturen werden ebenfalls entfernt. BeeZip bietet dann an, es erneut mit Ihrem Schlüssel { $keys } zu signieren.
}
signatures-dropped = { $count ->
    [one] Seine Signatur wird ebenfalls entfernt: Nur der Signaturgeber kann es erneut signieren.
   *[other] Seine { $count } Signaturen werden ebenfalls entfernt: Nur die Signaturgeber können es erneut signieren.
}

keys-reading = Lesen Ihrer Schlüssel
certificates-reading = Lesen Ihrer Zertifikate
certificate-expired-warning = Das Zertifikat ist abgelaufen, was das Öffnen des Archivs aber nicht verhindert
certificate-untrusted-warning = Das System vertraut dem Zertifikat nicht, was das Öffnen des Archivs aber nicht verhindert

## Changing an archive.

edit-earlier-version = Eine frühere Version ist schreibgeschützt.
edit-reading = Archiv wird gelesen…
delete-question-one = { $name } aus { $archive } löschen?
delete-question = { $count ->
    [one] { $count } Element aus { $archive } löschen?
   *[other] { $count } Elemente aus { $archive } löschen?
}
rename-empty = Ein Name darf nicht leer sein.
rename-separator = Ein Name darf weder / noch \ enthalten.
rename-dots = „{ $name }“ ist als Name nicht zulässig.

## The Open dialog's file types.

filter-archives = Archive
filter-all-files = Alle Dateien

## The main window.

app-not-archive = { $name } ist kein Archiv
app-not-archive-pack = BeeZip kann es in ein neues Archiv packen: Legen Sie es im Fenster ab.
app-open-title = Archiv öffnen
app-opening = Öffnen
app-update-title = Aus einem Ordner aktualisieren
app-recovery-data-title = Wiederherstellungsdaten hinzufügen
app-recovery-data-not-now = { $name } kann gerade keine Wiederherstellungsdaten aufnehmen.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Nur ein .bhive-Archiv hat Wiederherstellungsdaten; { $name } ist ein { $format }-Archiv.
app-still-reading = { $name } wird noch gelesen.
app-protection-title = Wer es öffnen kann
app-protection-earlier = { $name } ist eine frühere Version: Ändern Sie auf der eigenen Registerkarte des Archivs, wer es öffnen kann.
app-protection-not-encrypted = { $name } ist kein verschlüsseltes .bhive-Archiv: Es hat keine Zugänge, die sich ändern ließen.
app-sign-title = Signieren
app-sign-not-now = { $name } kann gerade nicht signiert werden.
app-sign-only-bhive = Nur ein .bhive-Archiv kann signiert werden; { $name } ist ein { $format }-Archiv.
app-drop-cant-edit = { $name } kann nicht bearbeitet werden: Ablegen, um die Dateien in ein neues Archiv zu packen
app-drop-add = Ablegen, um zu { $name } hinzuzufügen
app-drop-open = Archiv ablegen, um es zu öffnen, oder Dateien, um sie zu packen

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Strg+O
key-ctrl-n = Strg+N
key-ctrl-e = Strg+E
key-ctrl-w = Strg+W
key-ctrl-comma = Strg+,
key-f2 = F2
key-del = Entf

## The command palette's actions. { $name } is the open archive's name.

palette-open = Archiv öffnen…
palette-open-as-folder = Archiv als Ordner öffnen…
palette-new = Neues Archiv…
palette-extract = { $name } extrahieren…
palette-test = { $name } testen
palette-open-folder = { $name } als Ordner öffnen
palette-add-files = Dateien zu { $name } hinzufügen…
palette-add-folder = Ordner zu { $name } hinzufügen…
palette-update = { $name } aus einem Ordner aktualisieren…
palette-rename = In { $name } umbenennen
palette-delete = Auswahl aus { $name } löschen
palette-convert = { $name } konvertieren…
palette-info = Informationen zu { $name }
palette-encoding = Namenscodierung für { $name }…
palette-protection = Wer { $name } öffnen kann…
palette-sign = { $name } signieren…
palette-recovery-data = Wiederherstellungsdaten zu { $name } hinzufügen…
palette-repair = { $name } reparieren…
palette-close = { $name } schließen
palette-bench = Benchmark der Codecs…
palette-settings = Einstellungen…
palette-about = Über BeeZip

job-testing = Testen von { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Dateien zu { $name } hinzufügen
browser-pick-folder-title = Ordner zu { $name } hinzufügen
browser-test-damaged = { $name } ist beschädigt
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Jeder Eintrag ist noch lesbar.
browser-test-ok = { $name } ist in Ordnung
browser-test-checked = { $count ->
    [one] { $count } Eintrag, { $size } geprüft.
   *[other] { $count } Einträge, { $size } geprüft.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Pfad
browser-up = Nach oben
browser-up-title = Nach oben (Rücktaste)
browser-listing-cancelled = Das Auflisten wurde abgebrochen.
browser-couldnt-open = { $name } konnte nicht geöffnet werden
browser-list-again = Erneut auflisten
browser-open-left = Öffnen, was übrig ist
browser-open-left-hint = Das Ende dieses Archivs fehlt. BeeZip kann die Dateien im vorhandenen Teil trotzdem auflisten und extrahieren.
browser-opening = { $name } wird geöffnet…
browser-extract-title = Extrahieren (Strg+E)
browser-extract-selected = { $count ->
    [one] { $count } Element extrahieren
   *[other] { $count } Elemente extrahieren
}
browser-extract-all = Alle extrahieren
browser-test-title = Die Integrität des Archivs testen
browser-test = Testen
browser-open-folder = Als Ordner öffnen
browser-open-folder-title = Als Ordner öffnen: Der Datei-Explorer zeigt die Dateien des Archivs, und jedes Programm kann sie öffnen
browser-info = Archivinformationen
browser-add-files = Dateien hinzufügen…
browser-add-folder = Ordner hinzufügen…
browser-update = Aus Ordner aktualisieren…
browser-rename = Umbenennen
browser-rename-title = Umbenennen (F2)
browser-delete = Löschen
browser-delete-title = Löschen (Entf)
browser-convert = Konvertieren…
browser-convert-title = In ein anderes Format konvertieren…
browser-sign = Signieren…
browser-sign-title = Signieren oder Signaturen entfernen…
browser-resize-tree = Größe der Ordnerstruktur ändern
browser-resize-preview = Größe der Vorschau ändern
browser-items = { $count ->
    [one] { $count } Element
   *[other] { $count } Elemente
}
browser-selected = { $count } ausgewählt
browser-version-of = Version { $version } von { $versions }, schreibgeschützt
browser-version = Version { $version }, schreibgeschützt
browser-cut-short = Die letzte Bearbeitung wurde unterbrochen
browser-missing-volumes = Nicht alle Teilarchive sind vorhanden
browser-short-volumes = Nicht alle Teilarchive sind vollständig
browser-incomplete = Unvollständig: gezeigt wird, was übrig ist
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Nicht bearbeitbar: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, gepackt { $packed }{ $encrypted ->
    [yes] , verschlüsselt
   *[no] { "" }
}{ $solid ->
    [yes] , solid
   *[no] { "" }
}

job-listing = Auflisten von { $name }
job-compacting = Kompaktieren von { $name }
job-repairing = Reparieren von { $name }
job-reading-versions = Lesen der Versionen von { $name }

## An archive's info.

info-reading = Wird gelesen…
info-format = Format
info-version = Version
# After the version: "3 of 5, read-only".
info-read-only = , schreibgeschützt
info-levels = Stufen
info-entries = Einträge
info-entries-value = { $entries }: { $files ->
    [one] { $files } Datei
   *[other] { $files } Dateien
}, { $dirs ->
    [one] { $dirs } Ordner
   *[other] { $dirs } Ordner
}, { $links ->
    [one] { $links } Link
   *[other] { $links } Links
}
info-size = Größe
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, gepackt { $packed } ({ $ratio })
info-methods = Methoden
info-encryption = Verschlüsselung
# { $names } is yes when the names are encrypted too.
info-encryption-none = Keine
info-encryption-some = Einige Einträge{ $names ->
    [yes] , einschließlich der Namen
   *[no] { "" }
}
info-encryption-all = Alle Einträge{ $names ->
    [yes] , einschließlich der Namen
   *[no] { "" }
}
info-solid = Solid
info-solid-blocks = { $solid ->
    [yes] Ja
   *[no] Nein
} ({ $count ->
    [one] { $count } Block
   *[other] { $count } Blöcke
})
info-yes = Ja
info-no = Nein
info-sfx = Selbstextrahierend
info-volumes = Teilarchive
info-missing-volumes = Fehlende Teilarchive
info-missing-volumes-hint = Dateien, von denen auch nur ein Byte darin liegt, lassen sich nicht extrahieren. Alle anderen schon.
info-short-volumes = Abgeschnittene Teilarchive
info-short-volumes-hint = Dateien, von denen auch nur ein Byte hinter deren Ende liegt, lassen sich nicht extrahieren. Alle anderen schon.
info-locked = Gesperrt
info-locked-value = Ja, gegen Änderungen
info-recovery-record = Wiederherstellungsinformationen
info-comment = Kommentar
info-note = Hinweis

## A .bhive's versions, in its info.

versions-of = { $version } von { $versions }
versions-repair-question = { $name } reparieren?
versions-repair-body = Eine Bearbeitung wurde unterbrochen. BeeZip setzt das Archiv auf Version { $version } zurück, die letzte vollständige, so wie es vor dieser Bearbeitung war. Was die Bearbeitung geschrieben hat, geht verloren.
versions-repair-body-size = Eine Bearbeitung wurde unterbrochen. BeeZip setzt das Archiv auf Version { $version } zurück, die letzte vollständige, so wie es vor dieser Bearbeitung war. Was die Bearbeitung geschrieben hat ({ $size }), geht verloren.
versions-repair = Reparieren
versions-repair-button = Reparieren…
versions-cut-short = Eine Bearbeitung von { $name } wurde unterbrochen.
versions-cut-short-shown = BeeZip zeigt Version { $version }, die letzte vollständige. Die { $size }, die die Bearbeitung danach hinterlassen hat, können entfernt werden.
versions-cut-short-shown-earlier = BeeZip zeigt Version { $version }, die letzte vollständige. Die { $size }, die die Bearbeitung danach hinterlassen hat, können entfernt werden. Öffnen Sie die eigene Registerkarte des Archivs, um es zu reparieren.
versions-title = Versionen
versions-description = Jede Bearbeitung wird an die Datei angehängt und behält die Version davor, die schreibgeschützt geöffnet werden kann, bis das Archiv kompaktiert wird.
versions-written = Geschrieben
versions-signed = Signiert
versions-open = Öffnen
versions-current = (aktuell)
versions-not-recorded = Nicht erfasst
versions-shown-here = Hier angezeigt
versions-open-current = Aktuelle Version öffnen
versions-open-version = Version { $version } öffnen
versions-open-version-title = Version { $version } schreibgeschützt in einer Registerkarte öffnen
versions-earlier-use = Von früheren Versionen belegt:
versions-compact = Kompaktieren…
compact-title = { $name } kompaktieren?
compact-description = BeeZip schreibt das Archiv neu, ohne das, was nur seine früheren Versionen verwenden. Die Versionen, die es nicht behält, können danach nicht mehr geöffnet werden.
compact-description-size = BeeZip schreibt das Archiv neu, ohne das, was nur seine früheren Versionen verwenden ({ $size }, wenn es keine behält). Die Versionen, die es nicht behält, können danach nicht mehr geöffnet werden.
compact = Kompaktieren
compact-keep = Zu behaltende frühere Versionen
compact-keep-none = Nur die aktuelle Version bleibt erhalten.
compact-keep-some = { $count ->
    [one] Die aktuelle Version und die Version davor bleiben erhalten.
   *[other] Die aktuelle Version und die { $count } Versionen davor bleiben erhalten.
}
compact-recovery-own = Eigene behalten: { $amount }
compact-recovery-none = Keine, wie bisher
compact-recovery-off = Aus: weglassen
compact-recovery-off-hint = Das kompaktierte Archiv hat keine.
compact-recovery-own-hint = Ein Block für das gesamte kompaktierte Archiv, mit derselben Menge.

## The tab strip.

tabs-label = Geöffnete Archive
tabs-open = Öffnen
tabs-open-title = Archiv öffnen (Strg+O)
tabs-new = Neues Archiv
tabs-new-title = Neues Archiv (Strg+N)
tabs-commands = Befehle
tabs-commands-title = Alle Befehle (Strg+K)

## The entry list's columns.

column-name = Name
column-size = Größe
column-packed = Gepackt
column-modified = Geändert
column-method = Methode
column-crc = CRC
column-encrypted = Verschlüsselt
column-name-sort = Nach Name sortieren
column-size-sort = Nach Größe sortieren
column-packed-sort = Nach gepackter Größe sortieren
column-modified-sort = Nach Änderungsdatum sortieren
column-method-sort = Nach Methode sortieren
column-crc-sort = Nach CRC sortieren
column-encrypted-sort = Nach Verschlüsselung sortieren
# { $share } is a percentage: "36%".
entries-packed-share = { $share } der Größe
entries-loading = Wird geladen

## The folder tree.

tree-label = Ordner
tree-open = { $name } öffnen
tree-close = { $name } schließen
tree-failed = Dieser Ordner konnte nicht aufgelistet werden.

job-planning = Planen von { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Wie in den Einstellungen: { $value }

## The extract dialog.

extract-title = { $name } extrahieren
extract = Extrahieren
extract-to-title = Extrahieren nach
extract-show-plan = Plan anzeigen
extract-changed-since-signed = { $name } wurde nach dem Signieren geändert: Was Sie extrahieren, ist möglicherweise nicht das, was der Signaturgeber erstellt hat.
extract-anyway = Trotzdem extrahieren
extract-destination = Ziel
extract-smart = In einen Ordner mit dem Namen des Archivs, wenn es mehr als ein Element enthält
extract-all-entries = Alle Einträge
extract-selected-none = Ausgewählte Einträge (keine ausgewählt)
extract-selected = Ausgewählte Einträge ({ $count })
extract-existing = Vorhandene Dateien
extract-overwrite-ask = Jedes Mal fragen
extract-overwrite-always = Ersetzen
extract-overwrite-newer = Ersetzen, wenn die Kopie im Archiv neuer ist
extract-overwrite-rename = Beide behalten (die neue umbenennen)
extract-overwrite-never = Überspringen
extract-password-hint = Nur für verschlüsselte Einträge.
extract-strip = Ordner entfernen
extract-strip-hint = So viele führende Ordner aus jedem Pfad entfernen.
extract-links = Symbolische Links erstellen, die innerhalb des Ziels bleiben
extract-plan-empty = Es würde nichts extrahiert.
extract-plan = { $count ->
    [one] { $count } Eintrag würde geschrieben:
   *[other] { $count } Einträge würden geschrieben:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (übersprungen: { $why })

job-converting = Konvertieren von { $name } in { $output }
job-creating = Erstellen von { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Keine
level-name-fast = Schnell
level-name-balanced = Ausgewogen
level-name-high = Hoch
level-name-max = Maximal
level-note-none = Keine Komprimierung
level-note-fast = zstd 3: am schnellsten
level-note-balanced = zstd 6: schnell und klein
level-note-high = LZMA2: kleiner, viel langsamer
level-note-max = LZMA2: am kleinsten, am langsamsten
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } ist am schnellsten, { $max } am kleinsten
# { $value } is a level, or a level's name.
create-default = Standard: { $value }.
create-default-configured = Standard: { $value }, aus den Einstellungen.
create-recovery-hint = Damit kann „Reparieren“ beschädigte Teile des Archivs Byte für Byte wiederherstellen.
create-recovery-hint-off = Damit kann „Reparieren“ beschädigte Teile des Archivs Byte für Byte wiederherstellen. Standardmäßig aus.
create-recovery-hint-configured = Damit kann „Reparieren“ beschädigte Teile des Archivs Byte für Byte wiederherstellen. Standard: { $amount }, aus den Einstellungen.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (Version { $version })
convert-keep-ways = Beibehalten, wer es öffnen kann
convert-keep-ways-count = { $count ->
    [one] Beibehalten, wer es öffnen kann: { $count } Zugang
   *[other] Beibehalten, wer es öffnen kann: { $count } Zugänge
}
create-no-inputs = Fügen Sie Dateien oder Ordner zum Packen hinzu.
create-no-output = Wählen Sie aus, wo es gespeichert werden soll.
convert-drops-encryption-password = { $name } ist verschlüsselt: Geben Sie dem neuen Archiv ein Kennwort oder schreiben Sie seine Einträge ohne Kennwort.
convert-drops-encryption-way = { $name } ist verschlüsselt: Geben Sie dem neuen Archiv einen Zugang oder schreiben Sie seine Einträge ohne Verschlüsselung.
convert-drops-encryption-format = { $name } ist verschlüsselt, und { $format } kann nicht verschlüsselt werden: Schreiben Sie seine Einträge ohne Kennwort oder wählen Sie ein anderes Format.
create-weaker-zip = Die Verschlüsselung von zip lässt Namen, Größen und Datumsangaben lesbar, und ihre Kennwörter lassen sich schnell durchprobieren. Ein .bhive-Archiv verbirgt alles und macht jeden Rateversuch langsam.
create-weaker-7z = Die Verschlüsselung von 7z bemerkt keine geänderten Bytes, und ihre Kennwörter lassen sich schneller durchprobieren. Ein .bhive-Archiv verbirgt alles und macht jeden Rateversuch langsam.
create-use-bhive = .bhive verwenden
inputs-add-files-title = Dateien hinzufügen
inputs-add-folders-title = Ordner hinzufügen
inputs-label = Dateien und Ordner
inputs-list = Eingaben
inputs-empty = Fügen Sie Dateien oder Ordner hinzu oder legen Sie sie hier ab.
inputs-remove = { $name } entfernen
convert-title = { $name } konvertieren
convert = Konvertieren
create = Erstellen
create-instead = Die Dateien werden stattdessen in ein neues Archiv gepackt.
convert-source = Quelle
create-save-as = Speichern unter
create-level = Stufe
create-solid = Dateien zusammen komprimieren: kleiner, aber einzelne Dateien lassen sich langsamer lesen
create-threads-hint = Leer: die Einstellung aus der Konfiguration; 0 bedeutet einen pro Kern.
create-password-hint = Leer lassen, um nicht zu verschlüsseln.
create-zipcrypto = ZipCrypto (schwach, für alte Programme)
create-encrypt-names = Auch Dateinamen verschlüsseln
convert-who-can-open = Wer es öffnen kann
convert-keeps-ways-hint = Das neue Archiv lässt sich so öffnen wie { $name }. „Wer es öffnen kann“ ändert das danach.
convert-new-ways = Neue Zugänge, unten ausgewählt
convert-decrypt = Die verschlüsselten Einträge von { $name } ohne Kennwort schreiben
convert-or-password = Oder geben Sie dem neuen Archiv oben ein Kennwort.
convert-or-way = Oder geben Sie dem neuen Archiv oben einen Zugang.
convert-cant-encrypt = { $format } kann nicht verschlüsselt werden.
create-volumes = In Teilarchive aufteilen
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = Eine Größe wie 100m, 4g oder 700MB. Leer für eine einzige Datei.
create-volumes-none = Keine
create-exclude = Ausschließen
create-exclude-hint = Ein Muster pro Zeile, etwa *.tmp oder node_modules.

job-adding-to = Hinzufügen zu { $name }
job-checking = Prüfen von { $name }
job-updating = Aktualisieren von { $name }

## Adding files to an archive.

edit-overwrite-ask = Jedes Mal fragen
edit-overwrite-always = Den Eintrag im Archiv ersetzen
edit-overwrite-newer = Ersetzen, wenn die Datei neuer ist
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Beide behalten, die neue als „name (1)“ hinzufügen
edit-overwrite-never = Die Datei überspringen
add-no-inputs = Fügen Sie die Dateien oder Ordner hinzu, die in das Archiv aufgenommen werden sollen.
add-password-names = Geben Sie das Kennwort des Archivs ein: Seine Namen sind verschlüsselt.
add-password-new = Geben Sie ein Kennwort für die neuen Dateien ein oder verschlüsseln Sie sie nicht.
add-names-encrypted-hint = Die Namen des Archivs sind verschlüsselt, daher erhalten neue Dateien sein Kennwort.
add-unencrypted-hint = Die neuen Dateien werden unverschlüsselt neben verschlüsselten gespeichert.
add-encrypt = Die neuen Dateien verschlüsseln
add-title = Zu { $name } hinzufügen
add = Hinzufügen
add-into = In den Ordner
add-into-hint = Ein Ordner im Archiv; leer für die oberste Ebene. Er wird erstellt, wenn er nicht vorhanden ist.
add-into-top = Oberste Ebene des Archivs
add-already-there = Bereits vorhanden
add-already-there-hint = Wenn das Archiv einen Eintrag mit dem Pfad einer Datei enthält.
add-method-hint = Für die neuen Dateien.
add-level-whole = Das gesamte Archiv wird mit dieser Stufe neu komprimiert.
add-level-own = Die eigene Stufe des Archivs, { $level }.
add-protection = Schutz
add-protection-hint = Die neuen Dateien werden wie die übrigen verschlüsselt, und dieselben Zugänge öffnen sie. Um zu ändern, wer es öffnen kann, verwenden Sie „Wer es öffnen kann“.
add-drops-signatures = { $count ->
    [one] Das Hinzufügen ändert den Inhalt, daher wird seine Signatur entfernt. Signieren Sie es hier erneut.
   *[other] Das Hinzufügen ändert den Inhalt, daher werden seine { $count } Signaturen entfernt. Signieren Sie es hier erneut.
}
add-sign-hint = Das Archiv signieren, sobald die Dateien hinzugefügt sind.

## Updating an archive from a folder.

update-title = { $name } aus einem Ordner aktualisieren
update-no-folder = Wählen Sie den Ordner aus, aus dem es aktualisiert werden soll.
update-nothing = Nichts zu aktualisieren: Das Archiv entspricht dem Ordner.
update-new = Neu
update-changed = Geändert
update-unchanged = Unverändert
update-gone = Gelöscht
update-description = Neue Dateien werden hinzugefügt und geänderte ersetzt. Der Rest des Archivs bleibt unberührt.
update = Aktualisieren
update-folder = Ordner
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Seine Dateien liegen im Archiv unter { $path }/, so wie „Ordner hinzufügen“ sie speichert.
update-folder-placeholder = Der Ordner auf dem Datenträger
update-into-hint = Der Ordner im Archiv, zu dem er hinzugefügt wurde; leer für die oberste Ebene.
update-changes = Änderungen
update-remove = Dateien herausnehmen, die nicht mehr vorhanden sind
update-content = Inhalte vergleichen (langsamer)
update-content-hint = Eine Datei, deren Bytes abweichen, gilt als geändert.
update-time-hint = Eine Datei, deren Größe oder Änderungszeit abweicht, gilt als geändert.
update-protection-hint = Die neuen Dateien werden wie die übrigen verschlüsselt, und dieselben Zugänge öffnen sie.
update-drops-signatures = { $count ->
    [one] Das Aktualisieren ändert den Inhalt, daher wird seine Signatur entfernt. Signieren Sie es hier erneut.
   *[other] Das Aktualisieren ändert den Inhalt, daher werden seine { $count } Signaturen entfernt. Signieren Sie es hier erneut.
}
update-sign-hint = Das Archiv signieren, sobald es aktualisiert ist.
update-plan = Was sich ändern würde
update-checking = { $name } wird geprüft…
update-more = { $count ->
    [one] { $count } weitere Änderung
   *[other] { $count } weitere Änderungen
}

job-deleting-from = Löschen aus { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Umbenennen von { $what } in { $name }

sign-again-deleting = Durch das Löschen wurden seine Signaturen entfernt. Erneut signieren?
sign-again-renaming = Durch das Umbenennen wurden seine Signaturen entfernt. Erneut signieren?
delete-cant-undo = Dies kann nicht rückgängig gemacht werden.
rename-question = { $from } in { $to } umbenennen?
rename-new-name = Neuer Name für { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } wurde geändert
changed-question = In { $name } aktualisieren?

## A program opened from an archive.

run-title = { $name } aus { $archive } ausführen?
run-description = Programme aus Archiven können Ihrem Computer schaden. Windows prüft es zuerst, wie bei einem Download.
run = Ausführen

folders-list = Geöffnete Ordner
folders-heading = Als Ordner geöffnet
folders-copy-of = Eine Kopie von { $archive }
folders-open-name = { $name } öffnen
folders-open-in-explorer = { $path } im Datei-Explorer öffnen
folders-open = Öffnen
folders-close-name = { $name } schließen
folders-close-hint = Schließen: Der Ordner wird entfernt
folders-closing-busy = Wird geschlossen…
folders-offer-title = { $name } als Ordner öffnen
folders-offer-description = Windows kann Archive mit dem optionalen Feature Windows Projected File System als Ordner anzeigen. Aktivieren? (Windows fragt nach der Berechtigung.)
folders-extract-instead = Stattdessen extrahieren
folders-turn-on = Aktivieren
folders-offer-note = „Stattdessen extrahieren“ legt eine Kopie des Archivs im Ordner ab: Sie belegt Speicherplatz, und „Schließen“ entfernt sie.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows muss zuerst neu gestartet werden
folders-no-projfs-restart = Windows Projected File System ist aktiviert und zeigt Archive als Ordner an, sobald Windows neu gestartet wurde. BeeZip kann stattdessen eine Kopie von { $name } in den Ordner extrahieren.
folders-no-projfs-declined-title = Windows Projected File System wurde nicht aktiviert
folders-no-projfs-declined = Windows hat keine Berechtigung zum Aktivieren erhalten. BeeZip kann stattdessen eine Kopie von { $name } in den Ordner extrahieren.
folders-no-projfs-unsupported-title = Diese Windows-Version kann Archive nicht als Ordner anzeigen
folders-no-projfs-unsupported = Windows Projected File System ist hier nicht verfügbar. BeeZip kann stattdessen eine Kopie von { $name } in den Ordner extrahieren.
folders-no-projfs-failed-title = Windows Projected File System konnte nicht verwendet werden
folders-no-projfs-failed = BeeZip kann stattdessen eine Kopie von { $name } in den Ordner extrahieren.
folders-copy-note = Die Kopie belegt Speicherplatz, und „Schließen“ entfernt sie.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = das Archiv
folders-move-title = Die Dateien aus { $name } verschieben nach
folders-close-question = { $name } schließen?
folders-keep = Behalten
folders-put = Ins Archiv übernehmen
folders-move = Verschieben…
folders-your-files = Ihre Dateien
folders-more = und { $count } weitere
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] „Behalten“ legt sie in „{ $folder }“ neben dem Ordner ab. „Verschieben…“ legt sie in einem Ordner Ihrer Wahl ab.
   *[other] „Behalten“ legt sie in „{ $folder }“ neben dem Ordner ab. „Verschieben…“ legt sie in einem Ordner Ihrer Wahl ab.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] „Ins Archiv übernehmen“ fügt sie in { $archive } ein und entfernt daraus, was im Ordner gelöscht wurde.
       *[other] „Ins Archiv übernehmen“ fügt sie in { $archive } ein und entfernt daraus, was im Ordner gelöscht wurde.
    }
   *[no] { $count ->
        [one] „Ins Archiv übernehmen“ fügt sie in { $archive } ein.
       *[other] „Ins Archiv übernehmen“ fügt sie in { $archive } ein.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Leer lassen, um kein Kennwort zu verwenden.
password-hide = Kennwort ausblenden
password-show = Kennwort anzeigen
password-suggest = Vorschlagen
password-suggest-hint = Sechs zufällige Wörter: etwa 77 Bit
password-cost = Aufwand zum Erraten
password-cost-standard = Standard: etwa 0,3 s zum Öffnen, benötigt 1 GB Arbeitsspeicher
password-cost-strong = Stark: etwa 1 s zum Öffnen, benötigt 2 GB Arbeitsspeicher
filter-certificates = Zertifikate
filter-certificates-with-keys = Zertifikate mit Schlüsseln
recipients-pick-title = Für Zertifikate verschlüsseln
recipients-label = Personen und Schlüssel
recipients-hint = Für den öffentlichen Schlüssel oder das Zertifikat einer Person verschlüsseln: Diese Person öffnet es dann mit ihrem privaten Schlüssel.
recipients-chips = Verschlüsselt für
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… oder age1pq1… oder der Name eines Kontakts
recipients-input = Öffentlicher Schlüssel oder Kontakt
recipients-add-contact = Kontakt hinzufügen
recipients-add-contact-option = Kontakt hinzufügen…
recipients-add-certificate = Zertifikat hinzufügen
recipients-add-certificate-option = Zertifikat hinzufügen…
certificate-file = Zertifikatdatei…
protection-recovery-key = Einen Wiederherstellungsschlüssel erstellen: 48 Ziffern, die es öffnen, wenn alles andere versagt; wird einmal angezeigt
protection-this-pc = Diesem PC das Öffnen erlauben, mit einem Schlüssel in seinem TPM, der es nie verlässt
protection-pin = PIN für „Dieser PC“
protection-pin-placeholder = Eine PIN (optional)
protection-pin-hint = Das TPM schützt eine PIN vor dem Erraten. Ohne PIN kann jeder, der auf diesem PC als Sie angemeldet ist, es öffnen.
protection-security-key = Einem Sicherheitsschlüssel das Öffnen erlauben: Windows fordert eine Berührung an
protection-windows-hello = Windows Hello das Öffnen erlauben: Ihr Gesicht, ein Fingerabdruck oder die PIN, nur auf diesem PC
sign-with-pick-title = Mit einer Zertifikatdatei signieren
sign-with = Signieren mit
sign-with-hint = Eine Signatur zeigt, wer es erstellt hat und dass seitdem nichts darin geändert wurde.
sign-with-chips = Signiert mit
sign-with-none = Keine Signaturschlüssel: Erstellen Sie einen in den Einstellungen
sign-with-dont = Nicht signieren
sign-with-add = Signaturgeber hinzufügen…

job-reading-who-can-open = Lesen der Zugänge zu { $name }
job-removing-way = Entfernen eines Zugangs zu { $name }
job-adding-ways = Hinzufügen von Zugängen zu { $name }
job-new-key = Erstellen eines neuen Schlüssels für { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Neuen Schlüssel erstellen
new-key-description = Jede Datei wird unter einem neuen Schlüssel neu versiegelt und jeder Zugang neu aufgebaut, sodass niemand, der den alten Schlüssel behalten hat, spätere Versionen öffnen kann.
new-key-recipients = Die Zugänge dieser Personen neu aufbauen? Das Archiv gibt an, wer sie sind, aber jeder, der seinen Schlüssel hatte, hätte das ändern können: Prüfen Sie jeden Schlüssel und jedes Zertifikat.
new-key-recipients-list = Empfänger
new-key-recipient-own = { $way }, Ihr Schlüssel { $name }
new-key-recipient-contact = { $way }, Ihr Kontakt { $name }
new-key-certificate = Hier ist nur der Antragsteller des Zertifikats bekannt, so wie das Archiv ihn angibt: Klären Sie das mit dem Besitzer, bevor Sie den Zugang neu aufbauen.
new-key-password-hint = { $count ->
    [one] Geben Sie das Kennwort erneut oder ein neues ein: Das alte kann nicht ausgelesen werden. Lassen Sie das Feld leer, um das Kennwort zu entfernen.
   *[other] Geben Sie das Kennwort erneut oder ein neues ein: Das alte kann nicht ausgelesen werden. Das Archiv hat { $count } Kennwörter; der neue Schlüssel hat eines. Lassen Sie das Feld leer, um das Kennwort zu entfernen.
}
new-key-recovery-key = Der Wiederherstellungsschlüssel wird durch einen neuen ersetzt, der einmal angezeigt wird: Der alte funktioniert dann nicht mehr.
new-key-security-key = Jeder Sicherheitsschlüssel erfordert eine Berührung.
new-key-windows-hello = Windows Hello fragt nach Ihrem Gesicht, einem Fingerabdruck oder der PIN.
new-key-this-pc = „Dieser PC“ fragt möglicherweise nach seiner PIN.
new-key-keep-portable = Behalten Sie mindestens einen Zugang, der auf einem anderen Gerät funktioniert.
who-remove-question = { $way } aus { $name } entfernen?
who-remove-body = Dieser Zugang öffnet das Archiv dann nicht mehr. Wer es zuvor geöffnet hat, könnte seinen Schlüssel behalten haben: Ein neuer Schlüssel schließt diese Person von späteren Versionen aus.
remove = Entfernen
who-title = Wer { $name } öffnen kann
who-new-key-hint = Alles unter einem neuen Schlüssel versiegeln
who-new-key = Neuer Schlüssel…
who-add-to-archive = Zum Archiv hinzufügen
who-add-way = Zugang hinzufügen…
who-reading = Wird gelesen…
who-ways = Zugänge
who-your-key = (Ihr Schlüssel { $name })
who-contact = (Kontakt { $name })
who-this-pc-only = Nur auf diesem PC.
who-post-quantum = Quantensicher.
who-classic = Klassisch: Ein Quantencomputer könnte es öffnen.
who-last-stays = Der letzte Zugang, der auf einem anderen Gerät funktioniert, bleibt erhalten
who-resists-quantum = Widersteht Quantencomputern: Jeder Zugang ist quantensicher.
who-doesnt-resist-quantum = Widersteht Quantencomputern nicht: Einige Zugänge verwenden klassische Schlüssel.
who-removing-note = Einen Zugang zu entfernen heißt nicht, ihn zurückzunehmen: Wer das Archiv zuvor geöffnet hat, könnte seinen Schlüssel behalten haben. Ein neuer Schlüssel schließt diese Person von späteren Versionen aus.
who-add-password = Kennwort hinzufügen
who-add-password-hint = Leer lassen, um kein Kennwort hinzuzufügen.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Sicherheitsschlüssel oder Windows Hello verwenden
unlock-use-this-pc = „Dieser PC“ oder Ihr Zertifikat verwenden
unlock-use-certificate = Ihr Zertifikat verwenden
unlock-use-key = Ihren Schlüssel verwenden
unlock-use-password = Das Kennwort verwenden
unlock-use-recovery-key = Den Wiederherstellungsschlüssel verwenden
unlock-note-security-key = Windows fragt nach einer Berührung, einer PIN oder Ihrem Gesicht.
unlock-note-pin = Windows fragt möglicherweise nach einer PIN.
unlock-with-this-pc = Mit „Dieser PC“ entsperren
unlock-pin-warning = Windows sperrt das TPM nach mehreren falschen PINs für einige Stunden. Wenn Sie unsicher sind, öffnen Sie es auf andere Weise.
unlock = Entsperren
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: Das Archiv ist verschlüsselt.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Damit ließ es sich nicht öffnen: { $reason }
unlock-failed = Damit ließ es sich nicht öffnen. Versuchen Sie es erneut oder mit einem anderen Zugang.
unlock-recovery-key-hint = 48 Ziffern in 8 Gruppen zu je 6.
unlock-here = Auf diesem Gerät
unlock-elsewhere = Andere Zugänge
unlock-not-here = { $way }: nicht auf diesem Gerät
unlock-this-job = BeeZip verwendet Ihre Eingabe nur für diesen Vorgang und speichert sie nie.

job-signing = Signieren von { $name }
job-removing-signatures = Entfernen der Signaturen von { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip-Wiederherstellungsschlüssel für { $name }
recovery-key-sheet-opens = Er öffnet { $path }, wenn alle anderen Zugänge versagen.
recovery-key-sheet-keep-away = Jeder, der ihn hat, kann das Archiv öffnen: Bewahren Sie ihn an einem sicheren Ort auf, getrennt vom Archiv.
recovery-key-sheet-keep = Jeder, der ihn hat, kann das Archiv öffnen: Bewahren Sie ihn an einem sicheren Ort auf.
recovery-key-copied = Kopiert. Fügen Sie ihn an einem sicheren Ort ein, bevor Sie etwas anderes kopieren.
recovery-key-no-clipboard = Kein Zugriff auf die Zwischenablage. Markieren Sie den Schlüssel und kopieren Sie ihn.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } Wiederherstellungsschlüssel.txt
recovery-key-saved = Gespeichert unter { $path }. Bewahren Sie die Datei an einem anderen Ort als das Archiv auf.
recovery-key-saving = Speichern des Wiederherstellungsschlüssels
recovery-key-printed = An den Drucker gesendet. Bewahren Sie die Seite an einem sicheren Ort auf.
recovery-key-title = Ihr Wiederherstellungsschlüssel
recovery-key-description = Er öffnet { $name }, wenn alle anderen Zugänge versagen. BeeZip zeigt ihn nur dieses eine Mal an und speichert ihn nicht.
recovery-key-copy = Kopieren
recovery-key-save = Speichern…
recovery-key-print = Drucken…
recovery-key-keep-hint = Jeder, der ihn hat, kann das Archiv öffnen. Bewahren Sie ihn getrennt vom Archiv auf: auf Papier oder in einem Kennwort-Manager.
recovery-key-noted = Ich habe ihn notiert

## Signing a .bhive.

sign-title = { $name } signieren
sign-description = Eine Signatur zeigt, wer den Inhalt erstellt hat und dass sich seitdem nichts geändert hat. Wenn Sie ändern, wer es öffnen kann, bleiben die Signaturen erhalten; wenn Sie seine Dateien ändern, werden sie entfernt.
sign = Signieren
sign-its-signatures = Seine Signaturen
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Signatur von { $signer } entfernen ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Ihre Schlüssel, mit denen es bereits signiert ist: { $names }.

job-adding-contact = Hinzufügen von { $name } zu Ihren Kontakten

## A .bhive's signatures.

signature-status-valid = Gültig
signature-status-changed = Stimmt nicht überein: Das Archiv wurde nach dem Signieren geändert
signature-status-unknown-algorithm = Konnte nicht geprüft werden: ein Algorithmus, den BeeZip nicht kennt
signature-status-not-checked = Konnte nicht geprüft werden
contact-added = { $name } ist ein Kontakt
contact-added-body = Die Signaturen dieser Person zeigen ab jetzt ihren Namen.
contact-adding = Kontakt wird hinzugefügt
contact-name = Name des Kontakts
contact-name-placeholder = Name der Person
contact-add = Zu Kontakten hinzufügen
signature-check-certificate = Das System vertraut diesem Zertifikat nicht. Gleichen Sie seinen Fingerabdruck, { $fingerprint }, telefonisch oder persönlich mit dem Signaturgeber ab, bevor Sie ihn hinzufügen.
signature-check-fingerprint = Gleichen Sie den Fingerabdruck telefonisch oder persönlich mit dem Signaturgeber ab, bevor Sie ihn hinzufügen.
signatures-title = Signaturen von { $name }
signature-signed-by = Signiert von
signature-certificate-for = Zertifikat für
signature-as-certificate-says = { $subject }, laut Zertifikat
signature-status = Status
signature-known = Bekannt
signature-not-known = Nein: weder Ihr Schlüssel noch der eines Kontakts noch ein Zertifikat, dem das System vertraut
signature-fingerprint = Fingerabdruck
signature-certificate-fingerprint = Fingerabdruck des Zertifikats
signature-issued-by = Ausgestellt von
signature-algorithm = Algorithmus
signature-algorithm-post-quantum = { $name }, quantensicher
signature-signed-at = Signiert am
signature-claimed = { $time }, laut Signaturgeber: nicht nachgewiesen
signature-note = Hinweis
# { $note } comes from the engine, in English.
signature-cant-add = Der Signaturgeber kann nicht zu Ihren Kontakten hinzugefügt werden: { $note }.
signature-untrusted = Das System vertraut diesem Zertifikat nicht. Gleichen Sie den Fingerabdruck mit dem Signaturgeber ab, bevor Sie dem vertrauen, was er signiert hat.
signature = Signatur
signature-line-certificate-for = Zertifikat für { $subject }
signature-details = Details…

job-adding-recovery-data = Hinzufügen von Wiederherstellungsdaten zu { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } scheint beschädigt zu sein. Seine Wiederherstellungsdaten können den Schaden möglicherweise beheben.
damage-looks-because = { $name } scheint beschädigt zu sein: { $message }. Seine Wiederherstellungsdaten können den Schaden möglicherweise beheben.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Was sie nicht beheben können, geht verloren: { $message }.
damage-reads-in-full = Jeder Eintrag ist noch vollständig lesbar.
damage-uncovered = { $name } ist an einer Stelle beschädigt, die seine Wiederherstellungsdaten nicht abdecken.
damage-uncovered-because = { $name } ist an einer Stelle beschädigt, die seine Wiederherstellungsdaten nicht abdecken: { $message }.
damage = Schaden
repair-button = Reparieren…
damage-has-recovery-data = Es hat Wiederherstellungsdaten, die den Schaden möglicherweise beheben können.
recovery-remove-question = Die Wiederherstellungsdaten aus { $name } entfernen?
recovery-remove-body = BeeZip schreibt das Archiv ohne sie neu, wie beim Kompaktieren. „Reparieren“ kann danach keine Schäden mehr daran beheben.
recovery-none = Keine
recovery-add-button = Wiederherstellungsdaten hinzufügen…
recovery-remove-hint = Das Archiv ohne seine Wiederherstellungsdaten neu schreiben
recovery-remove-button = Entfernen…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Damit sind { $mends }; { $before } → { $after }.
recovery-added = Wiederherstellungsdaten zu { $name } hinzugefügt
recovery-add-title = Wiederherstellungsdaten zu { $name } hinzufügen
recovery-add-description = Mit Wiederherstellungsdaten kann „Reparieren“ beschädigte Teile des Archivs Byte für Byte wiederherstellen. Sie werden am Ende der Datei angefügt, benötigen daher kein Kennwort, erhalten die Signaturen und fügen keine Version hinzu.
recovery-adding = Wird hinzugefügt…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Es hat jetzt Wiederherstellungsdaten: { $line }. Was Sie hinzufügen, deckt das ganze Archiv ab; die vorhandenen bleiben, bis das Archiv kompaktiert wird.
recovery-amount = Menge
recovery-amount-hint = Ein Anteil an der Größe des Archivs. Mehr behebt mehr Schäden und vergrößert die Datei entsprechend.

## Repairing a damaged .bhive.

repair-no-file = Wählen Sie die Datei aus, die geschrieben werden soll.
repair-same-file = Wählen Sie eine andere Datei aus oder reparieren Sie das Archiv direkt.
repair-lost = { $count ->
    [one] { $count } Teil hatte mehr Schäden, als die Wiederherstellungsdaten beheben, und wurde unverändert gelassen: Die Dateien mit Bytes an dieser Stelle können nicht gelesen werden.
   *[other] { $count } Teile hatten mehr Schäden, als die Wiederherstellungsdaten beheben, und wurden unverändert gelassen: Die Dateien mit Bytes an diesen Stellen können nicht gelesen werden.
}
repair-cut-short = Eine Bearbeitung war unterbrochen worden: Das reparierte Archiv wird auf Version { $version } zurückgesetzt, die letzte vollständige ({ $before } → { $after }).
repair-nothing-mended = In { $name } konnte nichts repariert werden.
repair-nothing-needed = In { $name } musste nichts repariert werden.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = { $rebuilt } Byte für Byte wiederhergestellt.
repair-mended-where-it-is = { $name } wurde direkt repariert.
repair-title = { $name } reparieren
repair-showing = Das reparierte Archiv wird angezeigt
repair-open-it = Öffnen
repair-mended-archive-label = Das reparierte Archiv:
repair-description = BeeZip prüft das Archiv anhand seiner Wiederherstellungsdaten und stellt Beschädigtes Byte für Byte wieder her.
repair-repairing = Wird repariert…
repair = Reparieren
repair-mended-archive = Repariertes Archiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Daneben, als { $name }
repair-to-file = In eine andere Datei
repair-the-mended-archive = Das reparierte Archiv
repair-in-place = { $name } direkt überschreiben
repair-failing-disk = Auf einem ausfallenden Datenträger ist eine neue Datei an einem anderen Ort sicherer.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Abgebrochen. Dateien, deren Schreiben bereits begonnen hatte, wurden entfernt.
job-cancelled = Abgebrochen.
# A line in a job's copied log.
job-log-warning = Warnung: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Würde { $count } Eintrag in { $name } ändern
   *[other] Würde { $count } Einträge in { $name } ändern
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } Datei hinzugefügt
   *[other] { $count } Dateien hinzugefügt
}
edit-replaced = { $count ->
    [one] { $count } Eintrag ersetzt
   *[other] { $count } Einträge ersetzt
}
edit-removed = { $count ->
    [one] { $count } Eintrag entfernt
   *[other] { $count } Einträge entfernt
}
edit-renamed = { $count ->
    [one] { $count } Eintrag umbenannt
   *[other] { $count } Einträge umbenannt
}
# The last part was added files.
edit-done-to = { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name }: { $parts }
# The last part was removed entries.
edit-done-from = { $name }: { $parts }
edit-nothing = In { $name } wurde nichts geändert
edit-unchanged = { $count ->
    [one] { $count } Datei unverändert
   *[other] { $count } Dateien unverändert
}
edit-in-place = direkt gespeichert
edit-copied = { $count ->
    [one] { $count } Eintrag unverändert übernommen
   *[other] { $count } Einträge unverändert übernommen
}
edit-recompressed = { $count ->
    [one] { $count } Eintrag neu komprimiert
   *[other] { $count } Einträge neu komprimiert
}
edit-skipped = { $count ->
    [one] { $count } Datei übersprungen
   *[other] { $count } Dateien übersprungen
}
edit-unencrypted = { $count ->
    [one] { $count } neue Datei nicht verschlüsselt
   *[other] { $count } neue Dateien nicht verschlüsselt
}
summary-volumes = { $count ->
    [one] { $count } Teilarchiv
   *[other] { $count } Teilarchive
}
summary-extract-would = { $count ->
    [one] Würde { $count } Eintrag nach { $dest } extrahieren
   *[other] Würde { $count } Einträge nach { $dest } extrahieren
}
summary-skipped = { $count } übersprungen
summary-renamed = { $count } umbenannt
summary-extracted = { $count ->
    [one] { $count } Datei, { $size }, nach { $dest } extrahiert
   *[other] { $count } Dateien, { $size }, nach { $dest } extrahiert
}
summary-create-would = { $count ->
    [one] Würde { $count } Eintrag hinzufügen
   *[other] Würde { $count } Einträge hinzufügen
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] { $what } geschrieben: { $count } Datei, { $before } gepackt auf { $after } ({ $ratio })
   *[other] { $what } geschrieben: { $count } Dateien, { $before } gepackt auf { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } Eintrag ist in Ordnung ({ $size } gelesen)
   *[other] Alle { $count } Einträge sind in Ordnung ({ $size } gelesen)
}
summary-versions = { $count ->
    [one] { $count } Version
   *[other] { $count } Versionen
}
summary-versions-cut-short = { $count ->
    [one] { $count } Version; die letzte Bearbeitung wurde unterbrochen
   *[other] { $count } Versionen; die letzte Bearbeitung wurde unterbrochen
}
summary-compacted = { $count ->
    [one] { $name } kompaktiert, { $count } Version behalten
   *[other] { $name } kompaktiert, { $count } Versionen behalten
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Wiederherstellungsdaten zu { $name } hinzugefügt: { $mends }
summary-convert-would = { $count ->
    [one] Würde { $count } Eintrag schreiben
   *[other] Würde { $count } Einträge schreiben
}
summary-converted = { $count ->
    [one] { $what } geschrieben: { $count } Datei, von { $before } auf { $after }
   *[other] { $what } geschrieben: { $count } Dateien, von { $before } auf { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } Eintrag, den das Format nicht aufnehmen kann, ausgelassen
   *[other] { $text }; { $count } Einträge, die das Format nicht aufnehmen kann, ausgelassen
}
summary-opened = { $path } geöffnet
summary-wrote = { $path } geschrieben
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } Zugang, quantensicher
       *[other] { $count } Zugänge, alle quantensicher
    }
    [some] { $count ->
        [one] { $count } Zugang, klassisch
       *[other] { $count } Zugänge, einige davon klassisch
    }
   *[none] { $count ->
        [one] { $count } Zugang
       *[other] { $count } Zugänge
    }
}
summary-signatures = { $count ->
    [0] Jetzt keine Signaturen
    [one] Jetzt { $count } Signatur
   *[other] Jetzt { $count } Signaturen
}
summary-folders = { $count ->
    [one] { $count } Ordner geöffnet
   *[other] { $count } Ordner geöffnet
}
summary-projfs-on = Windows Projected File System: aktiviert
summary-projfs-off = Windows Projected File System: deaktiviert
summary-projfs-restart_needed = Windows Projected File System: aktiviert, sobald Windows neu gestartet wurde
summary-projfs-unsupported = Windows Projected File System: hier nicht verfügbar
summary-enabled-on = Windows Projected File System aktiviert
summary-enabled-restart_needed = Windows Projected File System aktiviert: Es funktioniert, sobald Windows neu gestartet wurde
summary-enabled-declined = Windows Projected File System wurde nicht aktiviert: Windows hat keine Berechtigung erhalten
summary-key-made = { $name } erstellt ({ $fingerprint })
summary-key-added = { $name } hinzugefügt ({ $fingerprint })
summary-key-deleted = { $name } gelöscht
summary-key-exported = Schlüssel exportiert
summary-keys = { $count ->
    [one] { $count } Schlüssel
   *[other] { $count } Schlüssel
}
summary-certificates = { $count ->
    [one] { $count } Zertifikat
   *[other] { $count } Zertifikate
}
job-no-clipboard = Kein Zugriff auf die Zwischenablage
job-no-clipboard-body = Markieren Sie stattdessen den Text des Vorgangs und kopieren Sie ihn.
job-copy-hint = Titel, Ergebnis und Protokoll des Vorgangs kopieren
job-copied = Kopiert
job-progress-bytes = { $done } von { $total }
job-progress-entries = { $count ->
    [one] { $done } von { $count } Eintrag
   *[other] { $done } von { $count } Einträgen
}
job-progress-entries-done = { $count ->
    [one] { $count } Eintrag
   *[other] { $count } Einträge
}
job-not-done = Nicht ausgeführt
job-hide-log = Protokoll ausblenden
job-log = Protokoll ({ $count })
job-show-report = Bericht anzeigen
job-log-label = { $title }: Protokoll
job-log-more = { $count ->
    [one] { $count } weitere Zeile: „Kopieren“ übernimmt das ganze Protokoll.
   *[other] { $count } weitere Zeilen: „Kopieren“ übernimmt das ganze Protokoll.
}
jobs-none = Keine Vorgänge
jobs-finished = { $count ->
    [one] { $count } abgeschlossener Vorgang
   *[other] { $count } abgeschlossene Vorgänge
}
jobs-running = { $count ->
    [one] { $count } Vorgang läuft
   *[other] { $count } Vorgänge laufen
}
jobs = Vorgänge
jobs-resize = Größe der Vorgangsliste ändern
jobs-clear = Abgeschlossene entfernen
jobs-hide = Ausblenden
jobs-show = Anzeigen
jobs-list = Vorgangsliste

## The report of an extraction that met unsafe entries.

report-title = Einträge, die nicht wie gespeichert extrahiert wurden
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Übersprungen ({ $count })
report-renamed = Umbenannt ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = wurde zu
report-empty = Der Bericht ist leer.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Es wurde nichts geschrieben. Was sich nicht beheben lässt, geht verloren; beim Extrahieren werden trotzdem alle Dateien entnommen, die der Schaden nicht betrifft.
job-window-not-extracted = Nicht extrahiert: Es wurde nach dem Signieren geändert.
job-window-changed-title = { $name } wurde nach dem Signieren geändert
job-window-dont-extract = Nicht extrahieren
job-window-extract-anyway = Trotzdem extrahieren
job-window-changed-warning = Was Sie extrahieren, ist möglicherweise nicht das, was der Signaturgeber erstellt hat.
job-window-already-there = { $name } ist bereits vorhanden
job-window-skip = Überspringen
job-window-keep-both = Beide behalten
job-window-replace = Ersetzen
job-window-add-to-it = Ergänzen
job-window-add-to-it-hint = „Ergänzen“ fügt die Dateien hinzu und fragt bei jeder nach, die es bereits enthält.
job-window-keep-both-hint = „Beide behalten“ schreibt { $name } daneben.
# How long a job has left: "2 min left".
job-time-left = Noch { $time }
job-window-open-folder = Ordner öffnen
job-window-skipped = Übersprungen: Das Archiv wurde nicht geändert.
job-window-done = Fertig
job-window-cancelled = Abgebrochen
job-window-failed = { $title } fehlgeschlagen
job-window-some-failed = Fertig, { $failed } von { $count } fehlgeschlagen
# Which step runs: "2 of 3".
job-window-position = { $position } von { $count }
job-window-results = Ergebnisse

## Password and overwrite prompts.

password-needed = Kennwort erforderlich
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: „{ $name }“ ist verschlüsselt.
password-this-job = BeeZip verwendet es nur für diesen Vorgang und speichert es nie.
overwrite-Replace = Ersetzen
overwrite-ReplaceAll = Alle ersetzen
overwrite-Skip = Überspringen
overwrite-SkipAll = Alle überspringen
overwrite-Rename = Beide behalten
overwrite-already-in = { $name } ist bereits in { $archive } vorhanden
overwrite-exists = Eine Datei mit diesem Namen ist bereits vorhanden
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = „Ersetzen“ setzt die neue Datei an ihre Stelle; „Beide behalten“ fügt sie unter einem neuen Namen hinzu, etwa „name (1).txt“.
overwrite-extracting-hint = „Beide behalten“ extrahiert sie unter einem neuen Namen, etwa „name (1).txt“.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = alle
bench-cell-all-threads = { $cell }, alle Threads
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } Thread
   *[other] { $cell }, { $count } Threads
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Angezeigte Geschwindigkeit
bench-compression-speed = Komprimierungsgeschwindigkeit
bench-decompression-speed = Dekomprimierungsgeschwindigkeit
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 Thread · ■ einige Threads · ◆ alle Threads
bench-empty = Jede Zelle wird hier angezeigt, sobald sie fertig ist.
bench-axis-compression = Komprimierungsgeschwindigkeit, MB/s (logarithmisch)
bench-axis-decompression = Dekomprimierungsgeschwindigkeit, MB/s (logarithmisch)
bench-axis-size = Größe nach der Komprimierung (kleiner ist höher)
bench-tip-size = { $percent } der Größe ({ $size })
bench-tip-compressing = Komprimieren: { $speed }, { $memory } Arbeitsspeicher
bench-tip-decompressing = Dekomprimieren: { $speed }, { $memory } Arbeitsspeicher
bench-results = Benchmark-Ergebnisse
bench-codec = Codec
bench-compressing = Komprimieren
bench-decompressing = Dekomprimieren
bench-memory-compressing = Speicher beim Komprimieren
bench-memory-decompressing = Speicher beim Dekomprimieren
bench-time = Zeit
# { $error } comes from the engine, in English.
bench-cell-failed = Fehlgeschlagen: { $error }
bench-grid-default = Die gängigen Codecs und Stufen (etwa 10 Sekunden)
bench-grid-full = Jeder Codec auf jeder Stufe (einige Minuten)
bench-grid-threads = zstd und xz mit 1, 4 und allen Threads (64 MB, etwa eine Minute)
bench = Benchmark
bench-pick-title = Benchmark mit einer Datei
bench-description = Jeder Codec komprimiert und dekomprimiert Testdaten im Arbeitsspeicher. Es wird nichts geschrieben.
bench-sample = Testdaten
bench-sample-own = Von BeeZip: 8 MB Text, JSON, Code, Binärtabellen und Zufallsbytes
bench-sample-file = Eine Datei, gelesen als 16 über sie verteilte Abschnitte
bench-file = Datei
bench-cells-label = Zellen
bench-cancelled = { $cells ->
    [one] Nach { $cells } Zelle abgebrochen, { $secs } s.
   *[other] Nach { $cells } Zellen abgebrochen, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } Zelle in { $secs } s, auf { $cpus } logischen CPUs.
   *[other] { $cells } Zellen in { $secs } s, auf { $cpus } logischen CPUs.
}
bench-failed = { $count } fehlgeschlagen.
bench-cell-of = Zelle { $cell } von { $count }: { $current }
bench-preparing = Testdaten werden vorbereitet…

## About BeeZip, and the update banner.

about-notices-failed = Die Hinweise konnten nicht geladen werden. THIRD_PARTY_NOTICES.md befindet sich neben BeeZip.exe.
about-loading = Wird geladen…
about-checking = Wird geprüft…
about-up-to-date = BeeZip { $version } ist die neueste Version.
about-available-download = BeeZip { $version } ist verfügbar: Das Banner unter den Registerkarten lädt es herunter.
about-available-install = BeeZip { $version } ist verfügbar: Das Banner unter den Registerkarten installiert es.
about-store = Der Microsoft Store hält diese Kopie von BeeZip auf dem neuesten Stand.
about-check = Nach Updates suchen
about-update-check = Updatesuche
about-title = Über BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile }-Build.
about-version-commit = BeeZip { $version }, { $platform }, { $profile }-Build, Commit { $commit }.
about-license = Lizenziert unter MIT oder Apache-2.0, nach Ihrer Wahl.
about-formats = Formate
about-read = Lesen
about-encrypt = Verschlüsseln
about-codecs = Codecs: { $codecs }. Jedes Format kann in Teilarchive aufgeteilt werden („a.zip.001“…), und ein mehrteiliges Archiv lässt sich über jeden seiner Teile öffnen.
about-notices = Hinweise zu Drittanbietern
update-downloading-share = Wird heruntergeladen… { $share }
update-downloading = Wird heruntergeladen…
update-waiting = { $count ->
    [one] Warten auf den Abschluss eines Vorgangs…
   *[other] Warten auf den Abschluss von { $count } Vorgängen…
}
update-installing = Wird installiert; BeeZip wird neu gestartet…
update-available = BeeZip { $version } ist verfügbar.
update-whats-new = Neuigkeiten
update-download = Herunterladen
update-when-jobs-finish = Aktualisieren, wenn die Vorgänge abgeschlossen sind
update-and-restart = Aktualisieren und neu starten

## Copy as CLI.

cli-no-clipboard = Kein Zugriff auf die Zwischenablage. Markieren Sie die Zeile oben und kopieren Sie sie.
cli-copy-hint = Den beezip-Befehl kopieren, der dasselbe tut
cli-copy = Als CLI-Befehl kopieren
cli-password-left-out = Das Kennwort ist nicht enthalten; der Befehl fragt danach.

## The preview pane.

preview-too-big = Dieses Bild ist größer als 16 MB und damit zu groß für eine Vorschau. Extrahieren Sie es, um es zu öffnen.
preview-cancelled = Die Vorschau wurde abgebrochen.
preview-first-64k = Die ersten 64 KB werden angezeigt.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Einige Bytes waren kein UTF-8 und werden als � angezeigt.
preview-load-more = Mehr laden
preview-sha256-no-clipboard = Markieren Sie stattdessen den SHA-256-Wert und kopieren Sie ihn.
preview-copy-sha256 = SHA-256 kopieren
preview-copy-sha256-hint = Den SHA-256-Wert der Datei kopieren
preview-select = Wählen Sie eine Datei aus, um eine Vorschau anzuzeigen.
preview-solid = Dieses Archiv ist solid: Für die Vorschau einer Datei wird alles dekodiert, was in ihrem Block davor gespeichert ist, was eine Weile dauern kann.
preview-files = Vorschau anzeigen

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Befehle
palette-placeholder = Befehl oder Aktion eingeben…
palette-no-match = Kein passender Befehl.
# The list of what matches what was typed, for screen readers.
palette-matches = Vorschläge
form-no-arguments = Dieser Befehl hat keine Argumente.
form-choose = Auswählen…
form-default = Standard
form-one-per-line = Ein Wert pro Zeile

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (Doppelklick für die Standardbreite)
splitter-hint-height = { $label } (Doppelklick für die Standardhöhe)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Öffnet Archive, quantensicher (age1pq1…)
key-kind-classic = Öffnet Archive, klassisch (age1…), für ältere age-Programme
key-kind-signing = Signiert Archive (bzsig1…)
key-kind-short-post-quantum = Öffnet Archive, quantensicher
key-kind-short-classic = Öffnet Archive, klassisch
key-kind-short-signing = Signiert Archive
key-kind-short-certificate = Zertifikat
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, ausgestellt von { $issuer }
contact-certificate-self = { $who }, selbstsigniert
contact-certificate-until = { $text }, gültig bis { $day }
contact-certificate-expired = { $text }, abgelaufen am { $day }
keys-sealed-windows = Private Schlüssel werden von Windows für Ihr Konto versiegelt aufbewahrt und verlassen diesen PC nur, wenn Sie sie sichern.
keys-sealed-macos = Private Schlüssel werden in Ihrem Schlüsselbund „Anmeldung“ aufbewahrt und verlassen diesen Mac nur, wenn Sie sie sichern.
keys-sealed-other = Private Schlüssel werden in Dateien aufbewahrt, die nur Sie lesen können, so wie age und ssh ihre aufbewahren.
keys-no-clipboard-body = Klicken Sie auf das Fenster und versuchen Sie es erneut.
keys-backup-title = { $name } sichern
keys-backup-description = Jeder, der dies hat, kann öffnen, was der Schlüssel öffnet, oder in Ihrem Namen signieren. Bewahren Sie es offline an einem sicheren Ort auf.
keys-private-copied = Privater Schlüssel kopiert
keys-certificate-copied = Zertifikat von { $name } kopiert
keys-public-copied = Öffentlicher Schlüssel von { $name } kopiert
keys-show-private-question = Privaten Schlüssel von { $name } anzeigen?
keys-show-private-body = { $signing ->
    [yes] Jeder, der ihn hat, kann öffnen, was er öffnet, oder in Ihrem Namen signieren.
   *[no] Jeder, der ihn hat, kann öffnen, was er öffnet.
}
keys-show-it = Anzeigen
keys-delete-own-signing = Sie können danach nicht mehr mit diesem Schlüssel signieren.
keys-delete-own = Archive, die nur dieser Schlüssel öffnet, können dann nicht mehr geöffnet werden.
keys-delete-contact = Beim Erstellen von Archiven wird er nicht mehr angeboten.
keys-delete-question = { $name } löschen?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, hinzugefügt am { $date }
# { $reason } comes from the system, in English.
keys-refused = Erkennt die Signaturen der Person; Archive können nicht dafür verschlüsselt werden: { $reason }
keys-copy-certificate = Zertifikat von { $name } kopieren
keys-copy-public = Öffentlichen Schlüssel von { $name } kopieren
keys-copy-certificate-hint = Das Zertifikat kopieren (PEM)
keys-copy-public-hint = Den öffentlichen Schlüssel zum Weitergeben kopieren
keys-backup-hint = Den privaten Schlüssel für eine Sicherung anzeigen
keys-backup = Sichern…
keys-delete-name = { $name } löschen
keys-ready = { $name } ist bereit
keys-ready-signing = Wählen Sie ihn unter „Signieren mit“ aus.
keys-ready-share = Geben Sie seinen öffentlichen Schlüssel weiter, damit andere für Sie verschlüsseln können.
keys-make = Schlüssel erstellen
keys-name-placeholder = Ein Name, etwa Arbeit
keys-what-for = Verwendungszweck
keys-make-button = Erstellen
keys-add = Schlüssel oder Zertifikat hinzufügen
filter-keys-certificates = Schlüssel und Zertifikate
keys-one-of-yours = { $name } ist einer Ihrer Schlüssel
keys-add-hint = Ein öffentlicher Schlüssel (age1…, age1pq1…, bzsig1…) oder das Zertifikat einer Person (.cer, .crt, .der, .pem) wird zu einem Kontakt; ein privater Schlüssel wird zu Ihrem eigenen.
keys-whose = Wem er gehört
keys-paste-instead = Stattdessen einfügen
keys-key = Schlüssel
keys-paste-placeholder = Schlüssel oder Zertifikat hier einfügen
keys-from-file = Aus einer Datei…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Verschlüsseln und Signieren möglich
certificate-can-encrypt = Verschlüsseln möglich
certificate-can-sign = Signieren möglich
certificate-cant = Nicht verwendbar
certificate-key-software = privater Schlüssel auf diesem Gerät
certificate-key-smart-card = privater Schlüssel auf einer Smartcard
certificate-key-tpm = privater Schlüssel im TPM
certificate-key-file = privater Schlüssel in einer Datei
certificate-no-key = kein privater Schlüssel auf diesem Gerät
certificate-untrusted = vom System nicht als vertrauenswürdig eingestuft
certificate-expired = abgelaufen
certificates-list-failed = Die Zertifikate konnten nicht aufgelistet werden: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Kein Zertifikat unter „Eigene Zertifikate“ oder „Andere Personen“ kann verschlüsseln oder signieren.
certificates-none-macos = Kein Zertifikat in Ihrem Schlüsselbund kann verschlüsseln oder signieren.
certificates-none-other = Unter Linux stammen Zertifikate aus Dateien: Wählen Sie eines unter „Personen und Schlüssel“ aus.
certificates-title = Zertifikate
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Ausgestellt von { $issuer }, { $algorithm }, gültig bis { $date }
certificate-line-store = Ausgestellt von { $issuer }, { $algorithm }, gültig bis { $date }, in { $store }
certificate-store-other-people = Andere Personen
certificate-store-personal = Eigene Zertifikate
certificate-cant-encrypt = Verschlüsseln nicht möglich: { $reason }
keys-yours = Ihre Schlüssel
# { $sealed } says where the private keys are kept.
keys-yours-description = Schlüssel, für die Archive verschlüsselt werden können, und Schlüssel, die sie signieren. { $sealed }
keys-list-failed = Ihre Schlüssel konnten nicht aufgelistet werden: { $error }
keys-none = Noch keine Schlüssel.
keys-contacts = Kontakte
keys-contacts-description = Öffentliche Schlüssel und Zertifikate anderer Personen, nach Namen, um für sie zu verschlüsseln und ihre Signaturen zu erkennen.
keys-no-contacts = Noch keine Kontakte.
certificates-description = Die Zertifikate des Systems, die Archive verschlüsseln oder signieren können.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = Pfad steigt mit „..“ aus dem Ziel heraus
skip-reason-outside-dest = Pfad führt aus dem Ziel heraus
skip-reason-links-disabled = Links deaktiviert
skip-reason-link-outside = Link zeigt aus dem Ziel heraus
skip-reason-link-target-missing = Linkziel fehlt
skip-reason-invalid-path = ungültiger Pfad
skip-reason-unsupported = nicht unterstützt
skip-reason-unreadable = nicht lesbar
skip-reason-exists = bereits vorhanden
skip-reason-not-newer = nicht neuer
skip-reason-blocked = blockiert
skip-reason-link-failed = Link konnte nicht erstellt werden
