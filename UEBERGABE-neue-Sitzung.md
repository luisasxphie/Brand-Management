# Übergabe für neue Sitzung (Brand Management, TH Köln)

Zum Einfügen als erste Nachricht in eine neue Sitzung in der Desktop-App (Claude darf dort den eingebauten Browser nutzen).

---

## Auftrag

Wir sind ein Dreierteam im Master "Marktorientierte Unternehmensführung" (TH Köln, Dozentin Prof. Dr. Linn Zaglauer). Das Gruppenprojekt Brand Management analysiert die Marke "TH Köln" im Vergleich zur Universität zu Köln, Methode nach Esch 2018. Es endet in einer Managementpräsentation (PowerPoint) vor dem "Vorstand" (Rollenspiel).

Team: Luisa Sophie Friker (GitHub `luisasxphie`, Repo-Besitzerin), Luisa Geis (`lugeis2`), Marcia Irmen (`Marcial1307`). Beide Einladungen ins Repo waren zuletzt noch offen.

Repo: `luisasxphie/Brand-Management` (privat). Jede arbeitet mit eigenem Claude-Pro-Account und Claude Code. Regeln stehen in `CLAUDE.md` im Repo (Branch + Pull Request, nie direkt auf `main`, PowerPoint nur eine Person gleichzeitig, eigene Dateien unter `Material/<name>/`).

## Wichtigstes Ziel

Die Claude-Instanzen aller drei sollen beim Prompten die Vorlesungsunterlagen, Notizen und das Projektwissen im Kontext haben, ohne dass jemand Dateien selbst öffnen muss. Dafür müssen die Unterlagen **vollständig** im Repo liegen, **nicht zusammengefasst**. Es darf nichts verloren gehen.

## Was jetzt zu tun ist (der Browser muss offen sein)

1. SharePoint öffnen: https://thkoelnde.sharepoint.com/sites/THKln-BrandManagement/SitePages/CollabHome.aspx . Ich logge mich ein.
2. Die beiden PDFs selbst herunterladen (nicht von mir verlangen): **Vorlesungsfolien (437 Seiten)** und **Vorlesungsnotizen (285 Seiten, eigene Mitschrift mit Anmerkungen)**.
3. Den Text seitenweise und vollständig herausziehen und mit Markierung `--- Seite N ---` ablegen unter `Material/gemeinsam/vorlesung/` (zwei Dateien oder mehrere Teile je Datei, jeweils unter 50 MB). Danach prüfen, dass die Seitenzahl stimmt (437 und 285).
4. In `CLAUDE.md` einen Abschnitt "Hintergrundwissen" ergänzen, der auf `Material/gemeinsam/Projekt-Hintergrund.md`, `Vorlesung-Zusammenfassung.md` und den Ordner `vorlesung/` verweist, damit sie automatisch geladen werden.
5. Weitere SharePoint-Inhalte lesen und ablegen, die noch fehlen: Ordner Controlling (nie geöffnet), Kommentare der Dozentin zum Fragebogen (nicht gelesen), übrige Dokumente.
6. Alles über einen Branch und Pull Request ins Repo bringen. Auf `main` nur, wenn ich es ausdrücklich sage.

## Stand im Repo (zuletzt geprüft)

Auf `main` liegen: `CLAUDE.md`, `README.md`, `Material/gemeinsam/Projekt-Hintergrund.md` (Zusammenfassung der SharePoint-Dokumente), `Material/gemeinsam/Vorlesung-Zusammenfassung.md` (verweist auf einen Ordner `vorlesung/`, den es noch nicht gibt). Die Ordner `Praesentation/` und `Material/<name>/` fehlen noch, weil Git keine leeren Ordner speichert. Die Volltexte der Vorlesungsunterlagen sind **nicht** im Repo, ein früherer Upload ist fehlgeschlagen.

## Projektwissen aus der früheren Sitzung

- Umfrage: N = 57 (Uni Köln 21, TH Köln 36). Nur H3 bestätigt (p = .039). H6 ein Trend (p = .059). H1, H2, H5 nicht bestätigt. H4 nicht testbar.
- Offene PowerPoint-Phasen: B (Innensicht), C (Situationsanalyse), D–F (Synthese, SOLL-Rad, Empfehlungen), G (die Präsentation selbst).
- Widerspruch klären, bevor die Methodik geschrieben wird: der bereinigte Datensatz (Skala 1–5, andere Fragen) passt nicht zu Fragebogen V2 (6-stufige Skala, Selbsteinschätzung der eigenen Hochschule).
- Offene Fragen an Prof. Zaglauer (stehen auf der ToDo-Liste): Gehören Schritt 4 und 5 (Positionierung, Umsetzung) in die Präsentation? Muss das SOLL-Rad vollständig sein? Länge und Vorlage der Präsentation? Bewertungskriterien?
- In der ToDo-Liste fehlen Zuständige und Fristen. Mit dem Team ausfüllen.
- Offen: Sollen die Umfragerohdaten in die gemeinsame Zusammenfassung? Ich habe das noch nicht entschieden.

## Zusätzliche Anforderung

Jede kann eigene Dateien hochladen, und alle arbeiten an einer gemeinsamen PowerPoint (`Praesentation/Brand-Management.pptx`). Dazu `Praesentation/` und `Material/luisa-s/`, `luisa-g/`, `marcia/` mit je einer `.gitkeep` anlegen.

## Hinweis zur Arbeitsweise

Antworten auf Deutsch, sachlich und kurz. Vor Aktionen, die nach außen wirken (Push auf `main`, Einladungen), nachfragen.
