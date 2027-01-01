# Brand Management - Teamprojekt

Gemeinsames Repo von Luisa S., Luisa G. und Marcia. Jede arbeitet mit dem eigenen Claude-Pro-Account und eigenem Claude Code.

## Ziel
Gemeinsame Praesentation (HTML-Deck, am Ende PowerPoint) zum Thema Brand Management (Ordner Praesentation/) plus Recherche- und Arbeitsmaterial (Ordner Material/).

## Ordnerstruktur
- Praesentation/ - das gemeinsame HTML-Deck: folien/ (eine Datei je Folie), assets/ (Bilder), bauen.py (Ansicht). Die .pptx entsteht erst am Ende.
- Material/luisa-s/, Material/luisa-g/, Material/marcia/ - eigene Dateien (Recherche, Notizen, Bilder, Quellen). Jede legt nur im eigenen Unterordner ab.
- Material/gemeinsam/ - Dateien, die alle nutzen (Logos, Vorlagen, Quellenliste)
- Material/gemeinsam/sharepoint/ - unveränderte Originale aus dem SharePoint-Ordner "Brand Management" (PDF, Word, SPSS). Nie ändern oder umbenennen.
- Material/gemeinsam/sharepoint-text/ - extrahierter Text zu jedem Original (gleiche Ordnerstruktur, Endung .txt), inkl. Kommentare der Dozentin
- Material/gemeinsam/vorlesung/ - Volltext der Vorlesungsfolien (437 Seiten) und -notizen (285 Seiten)
- Material/gemeinsam/README.md - Übersicht aller Dateien

## Setup (einmalig pro Person)
1. GitHub-Einladung annehmen (E-Mail oder https://github.com/luisasxphie/Brand-Management/invitations)
2. Git installieren und anmelden (am einfachsten: GitHub Desktop oder gh auth login)
3. Repo klonen: git clone https://github.com/luisasxphie/Brand-Management.git
4. Claude Code im Repo-Ordner starten. Diese CLAUDE.md wird automatisch gelesen.
5. Einmalig: git config --global user.name "Dein Name" und git config --global user.email "deine@mail.de"

## Arbeitsablauf (Git)
- Nie direkt auf main arbeiten. Fuer jede Aufgabe einen eigenen Branch: git checkout -b vorname/kurze-beschreibung
- Vor dem Start immer: git pull origin main
- Kleine, oft gespeicherte Commits mit klarer Nachricht (z. B. "Recherche Markenpositionierung ergaenzt")
- Branch pushen und auf GitHub einen Pull Request nach main oeffnen. Mindestens eine andere Person schaut kurz drueber, dann mergen.
- Eigene Dateien in Material/<eigener-Ordner>/ koennen ohne Review direkt per Pull Request oder, wenn alle einverstanden sind, direkt gepusht werden.

## Gemeinsame Präsentation als HTML-Deck (wichtig)
Wir bauen die Präsentation als klickbare HTML-Folien. Erst ganz am Ende wandelt das Team sie selbst in eine PowerPoint um. Bis dahin geht es nur um Inhalt.
- Eine Folie = eine Datei `Praesentation/folien/NN-name.html` (NN = Reihenfolge, z. B. `03-methodik.html`). Inhalt ist genau ein `<section class="slide" data-titel="...">`. Beispiele: `01-titel.html`, `02-ausgangslage.html`.
- Stilregeln (Aufbau, Textarten mit Größe/Farbe, auf jeder inhaltlichen Folie Platzhalter Name und Quelle in APA 7): `Material/gemeinsam/folien-stil.md`. Vor neuen oder geänderten Folien lesen.
- Gemeinsames Design: `Praesentation/folien/_design.css`. Nur nach Absprache ändern. Keine eigenen Schriften/Farben pro Folie, kein JavaScript, keine Animationen, damit die spätere PowerPoint-Umwandlung sauber klappt.
- Bilder und Grafiken nach `Praesentation/assets/`, einbinden als `assets/name.png` (ohne `../`, weil die Folien in Seiten unter `Praesentation/` geladen werden). Pro Folie wenig Text (laut Vorlesung: Layout einheitlich, Quellen angeben).
- Ansehen: `python3 Praesentation/bauen.py` baut `Praesentation/deck.html` (nicht im Repo) und öffnet es. Pfeiltasten/Klick = blättern, O = Übersicht, F = Vollbild.
- Neue Folie dazwischen: Dateinamen so wählen, dass die Reihenfolge stimmt (bei Bedarf umnummerieren, nur nach Absprache).
- Wer eine Folie bearbeitet, ändert nur die Datei dieser Folie. Keine Folien anderer ohne Absprache umschreiben.
- Hat eine Person gesagt "für alle sichtbar machen" (o. ä.), darf Claude Änderungen in `Praesentation/folien/` und `Praesentation/assets/` so veröffentlichen: `git pull --rebase origin main`, committen, `git push origin main`. Das ist die ausdrückliche Erlaubnis für main nur für diese beiden Ordner. Bei einem Konflikt stoppen, nichts überschreiben, beide Fassungen zeigen und nachfragen.
- Alles andere (Material, CLAUDE.md, Skripte) weiter über Branch und Pull Request.

## Hintergrundwissen
Vor jeder inhaltlichen Aufgabe diese Dateien lesen bzw. laden:
- @Material/gemeinsam/Projekt-Hintergrund.md - Projektstand, Umfrage, offene Phasen und Fragen
- @Material/gemeinsam/Vorlesung-Zusammenfassung.md - Zusammenfassung der Vorlesung
- Material/gemeinsam/vorlesung/ - Volltexte der Vorlesungsfolien und -notizen, seitenweise mit `--- Seite N ---` markiert. Bei Detailfragen hier nachschlagen (Grep), nicht aus der Zusammenfassung raten. Die Dateien sind groß: nicht komplett laden, gezielt suchen.
- Material/gemeinsam/sharepoint-text/ - Text aller übrigen SharePoint-Dokumente: Fragebogen (V1, V2, final), Kommentare der Dozentin (`Studie/Fragebogen Kommentare LZ.pdf.txt`), Auswertungsplan, ToDo, Agenda, Konzept, Quellen-Paper, SPSS-Syntax. Übersicht: Material/gemeinsam/README.md
- Der SharePoint-Ordner "Controlling" gehört zu einem anderen Fach und wird nicht verwendet.

## Regeln fuer Claude Code
- Vor Aenderungen git status und git pull pruefen.
- Nicht auf main committen oder pushen, ausser die Nutzerin sagt es ausdruecklich. Ausnahme: Folien-Veroeffentlichung wie im Abschnitt HTML-Deck beschrieben.
- Keine Dateien anderer Personen in Material/ ueberschreiben oder loeschen.
- Keine Passwoerter, Tokens oder persoenliche Daten ins Repo schreiben.
- Grosse Dateien (ueber 50 MB) nicht committen, vorher nachfragen.
- Antworten und Texte auf Deutsch, sachlich und kurz.

## Stand holen (für alle drei)
Jede Person führt vor dem Arbeiten in ihrem Repo-Ordner aus: `git pull origin main`. Danach hat die eigene Claude-Instanz alle Unterlagen (CLAUDE.md, Zusammenfassungen, Volltexte, Originale) lokal im Kontext, ohne dass Dateien einzeln geöffnet werden müssen. Gilt, sobald der Pull Request gemergt ist; bis dahin: `git fetch && git checkout claude/brave-faraday-bfo3iz`.
Jede Person arbeitet mit dem eigenen Claude-Account und gibt Claude eigene Aufträge. Ergebnisse immer über Branch und Pull Request ins Repo.
