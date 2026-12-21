# Brand-Management

Gemeinsames Teamprojekt (Luisa S., Luisa G., Marcia): Markenanalyse TH Köln vs. Universität zu Köln, Managementpräsentation im Master "Marktorientierte Unternehmensführung" (TH Köln, Prof. Dr. Linn Zaglauer).

## Schnellstart
1. Repo klonen: `git clone https://github.com/luisasxphie/Brand-Management.git` (Einladung vorher annehmen, Login z. B. mit `gh auth login`).
2. Stand holen: `git pull origin main`.
3. Claude Code im Repo-Ordner starten. `CLAUDE.md` wird automatisch gelesen und verweist auf Projekt-Hintergrund, Vorlesungs-Zusammenfassung, Volltexte und SharePoint-Unterlagen.
4. Jede Aufgabe auf eigenem Branch, Abgabe per Pull Request (Regeln in `CLAUDE.md`).

## Inhalt
- `Praesentation/` - gemeinsames HTML-Deck, eine Datei pro Folie in `folien/`. Ansehen: `python3 Praesentation/bauen.py`. Am Ende Umwandlung in PowerPoint.
- `Material/gemeinsam/` - Hintergrundwissen, Vorlesungs-Volltexte, SharePoint-Originale und extrahierter Text (Übersicht in `Material/gemeinsam/README.md`)
- `Material/luisa-s/`, `Material/luisa-g/`, `Material/marcia/` - persönliche Arbeitsordner

## So arbeiten alle gleichzeitig an der Präsentation
1. `git pull origin main`, Claude starten, normal prompten ("Mach Folie 3 zur Methodik mit N = 57 ...").
2. Claude ändert nur die betroffene Folien-Datei. Ansehen mit `python3 Praesentation/bauen.py`.
3. Zum Teilen sagen: "Für alle sichtbar machen". Claude holt den neuesten Stand, committet und pusht die Folien. Die anderen holen sich das mit `git pull origin main`.
Weil jede Folie eine eigene Textdatei ist, können mehrere Personen parallel an verschiedenen Folien arbeiten. Dasselbe Blatt nicht gleichzeitig bearbeiten.

## Link zum Deck (live, immer aktueller Stand von main)
https://luisasxphie.github.io/Brand-Management/Praesentation/
(nach einem Push dauert es ca. 1-2 Minuten, bis GitHub Pages aktualisiert.)
