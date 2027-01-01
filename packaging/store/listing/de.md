<!--
BeeZip's Microsoft Store listing in German (de), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Deutsch

## ShortDescription

Archive über das Kontextmenü des Datei-Explorers oder eine schnelle Desktop-App öffnen, extrahieren und erstellen: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, virtuelle Festplatten und Dutzende weitere sowie das eigene Format von BeeZip, .bhive, mit Verschlüsselung, Signaturen und Wiederherstellungsdaten. In 33 Sprachen. Dazu gehören die Befehlszeile `beezip` und ein MCP-Server für KI-Assistenten.

## Description

BeeZip ist ein Archivmanager für Windows, auf PCs mit Intel-, AMD- oder ARM-Prozessor. Klicken Sie im Datei-Explorer mit der rechten Maustaste auf Dateien, um sie zu extrahieren oder zu komprimieren, oder öffnen Sie Archive im eigenen Fenster von BeeZip, um hineinzusehen, eine Vorschau anzuzeigen und sie zu extrahieren, zu bearbeiten und zu konvertieren.

Das Kontextmenü des Datei-Explorers, unter Windows 10 und 11

Mit BeeZip öffnen, Als Ordner öffnen, Hier extrahieren, Nach „a\“ extrahieren, Extrahieren nach…, Archiv testen, Zu „a.zip“ hinzufügen, Zu „a.bhive“ hinzufügen, Zu „a.7z“ hinzufügen, Zu „a.tar.zst“ hinzufügen und Komprimieren in…, für Dateien und Ordner, einzeln oder mehrere, sowie Schließen für ein Archiv, das Sie als Ordner geöffnet haben. „Hier extrahieren“ denkt mit: Ein Archiv mit mehr als einem Element landet in einem Ordner mit seinem Namen. Jeder Vorgang erhält ein kleines Fenster mit seinem Fortschritt, dem Kennwort, wenn eines nötig ist, und der Wahl, was mit bereits vorhandenen Dateien geschieht. In den Einstellungen wählen Sie, welche Elemente angezeigt werden. Ist das Vorschaufenster des Datei-Explorers geöffnet, zeigt ein ausgewähltes Archiv, was es enthält.

Eine Desktop-App für große Archive

Registerkarten, eine pro Archiv, mit Ordnerstruktur, den Einträgen und einer Vorschau von Text, Hex oder Bildern. Eine Million Einträge werden ohne Verzögerung aufgelistet. Extrahieren Sie alles oder Ihre Auswahl, ziehen Sie Einträge in den Datei-Explorer, öffnen Sie einen Eintrag in seiner App und übernehmen Sie Ihre Änderungen zurück ins Archiv. Bearbeiten Sie zip-, 7z-, tar-, cpio- und ar-Archive direkt und aktualisieren Sie ein Archiv aus einem Ordner auf dem Datenträger: Neue und geänderte Dateien werden übernommen. Testen, Informationen, Konvertieren und Benchmark. Helles und dunkles Design. Öffnen Sie ein Archiv als Ordner, den jedes Programm verwenden kann, und übernehmen Sie Ihre Änderungen beim Schließen ins Archiv.

Das eigene Format von BeeZip: .bhive

Ein .bhive-Archiv kann verschlüsselt werden, einschließlich der Namen, mit beliebig vielen Zugängen: einem Kennwort, einem 48-stelligen Wiederherstellungsschlüssel, dem öffentlichen Schlüssel einer Person, einem Zertifikat oder einem Schlüssel im TPM dieses PCs. Es kann signiert werden, um zu zeigen, wer es erstellt hat. Es kann Wiederherstellungsdaten enthalten, die Schäden beheben. Beim Hinzufügen wird nur geschrieben, was Sie hinzufügen, und jede Bearbeitung bleibt als Version erhalten. Jede Datei hat einen SHA-256-Wert, und eine Datei, die das Archiv bereits enthält, wird nur einmal gespeichert.

Formate

Liest und schreibt .bhive, zip (mit AES-256), 7z (mit AES-256, das auch die Namen verbirgt), tar, cpio, ar, CAB, ISO 9660, squashfs und DMG sowie tar mit gzip, bzip2, xz, Zstandard, LZ4, Brotli und mehr. Liest RAR 1.5 bis 7, Debian-Pakete, RPMs, LHA, UDF und XAR, die WIM- und ESD-Abbilder von Windows, MSI-Installationspakete samt ihren Patches, Transformationen und Mergemodulen, NSIS-Installationsprogramme, CHM-Hilfedateien, virtuelle Festplatten (VHD, VHDX, VMDK, QCOW2, VDI) sowie die Datenträger und Dateisysteme darin (GPT, MBR, FAT, NTFS, ext, HFS+, APFS). Mehrteilige und selbstextrahierende Archive lassen sich über jeden ihrer Teile öffnen. BeeZip liest all diese Formate selbst und führt kein anderes Programm aus.

Von Haus aus vorsichtig

Pfade, die aus dem Zielordner auszubrechen versuchen, werden abgelehnt, teilweise geschriebene Dateien werden entfernt, wenn ein Vorgang abgebrochen wird, heruntergeladene Dateien behalten beim Extrahieren die Download-Kennzeichnung von Windows (Mark of the Web), und anpassbare Grenzwerte stoppen Archive, die sich über jedes Maß hinaus ausdehnen.

In Ihrer Sprache

Die App, das Kontextmenü des Datei-Explorers und das Vorschaufenster folgen der Anzeigesprache von Windows oder der Sprache, die Sie in den Einstellungen wählen: Englisch, Bulgarisch, Chinesisch (vereinfacht und traditionell), Kroatisch, Tschechisch, Dänisch, Niederländisch, Estnisch, Finnisch, Französisch, Deutsch, Griechisch, Ungarisch, Italienisch, Japanisch, Koreanisch, Lettisch, Litauisch, Norwegisch, Polnisch, Portugiesisch (Brasilien und Portugal), Rumänisch, Russisch, Serbisch, Slowakisch, Slowenisch, Spanisch, Schwedisch, Thailändisch, Türkisch und Ukrainisch. Die Befehlszeile bleibt auf Englisch.

Für die Befehlszeile und KI-Assistenten

`beezip` funktioniert in jedem Terminal: auflisten, extrahieren, erstellen, testen und konvertieren, mit JSON-Ausgabe für Skripte. `beezip mcp` stellt dieselben Befehle KI-Assistenten wie Claude bereit und schreibt nur in die Ordner, die Sie zulassen.

BeeZip ist Open Source, nach Ihrer Wahl unter der MIT-Lizenz oder der Apache License 2.0.

## Features

1. Extrahieren und komprimieren über das Kontextmenü des Datei-Explorers, unter Windows 10 und 11
2. „Hier extrahieren“, das mitdenkt: ein Ordner pro Archiv, wenn es mehr als ein Element enthält
3. Öffnet zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, virtuelle Festplatten und Dutzende weitere
4. Erstellt .bhive, zip und 7z mit Verschlüsselung sowie tar mit gzip, xz, Zstandard und mehr
5. Eine Desktop-App mit Registerkarten, Ordnerstruktur, Vorschau und einer Million Einträge ohne Verzögerung
6. .bhive-, zip-, 7z- und tar-Archive bearbeiten: Einträge direkt hinzufügen, löschen und umbenennen
7. Einträge in den Datei-Explorer ziehen oder einen in seiner App öffnen und die Änderungen zurück ins Archiv übernehmen
8. Die Befehlszeile `beezip` in jedem Terminal, mit JSON-Ausgabe für Skripte
9. Ein MCP-Server für KI-Assistenten, beschränkt auf die Ordner, die Sie zulassen
10. Von Haus aus sicher: ausbrechende Pfade abgelehnt, Mark of the Web beibehalten, abgebrochene Vorgänge bereinigt
11. Helles und dunkles Design, eine Befehlspalette und „Als CLI-Befehl kopieren“ in jedem Dialogfeld
12. Open Source, ohne Werbung, ohne Konten und ohne Datenerfassung
13. Ein .bhive mit Kennwort, öffentlichen Schlüsseln, Zertifikaten oder dem TPM dieses PCs verschlüsseln und signieren
14. Wiederherstellungsdaten, die ein beschädigtes .bhive reparieren, und eine Version für jede Bearbeitung
15. Im Vorschaufenster des Datei-Explorers sehen, was ein Archiv enthält
16. Ein Archiv als Ordner öffnen, den jedes Programm verwenden kann
17. In 33 Sprachen, nach der Anzeigesprache von Windows oder Ihrer Wahl in den Einstellungen

## SearchTerms

- zip
- 7z
- rar
- archiv
- entpacken
- extrahieren
- komprimieren

## ReleaseNotes

BeeZip 1.0.1. Ein geteiltes .bhive lässt sich jetzt auch öffnen, wenn ein Teilarchiv fehlt oder unvollständig ist: BeeZip nennt es und extrahiert alle Dateien, von denen keine Daten darin liegen. Fehlt das Ende eines .bhive, zeigt „Öffnen, was übrig ist“ die Dateien, die noch da sind. Die Schaltfläche „Befehle“ hat jetzt ein Eingabeaufforderungssymbol statt einer Mac-Taste.

## AdditionalLicenseTerms

BeeZip ist Open Source und nach Ihrer Wahl unter der MIT-Lizenz oder der Apache License 2.0 lizenziert. Quellcode und Lizenztexte: https://github.com/JoshClose/BeeZip
