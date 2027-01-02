# Folien-Stil: so bleibt das Deck einheitlich

Stand: 01.01.2027. Gilt für alle Folien in `Praesentation/folien/`. Umgesetzt in `Praesentation/folien/_design.css` (Block „Aufbau nach Whitepaper-Vorbild“ und „Typografie-System“). Bitte keine eigenen Schriftgrößen, Farben oder Schriften in einzelne Folien schreiben (kein `style="font-size:…"`), sonst ist das Deck nicht mehr einheitlich.

## Aufbau (nach dem Whitepaper-Vorbild, Farben TH-Köln-CI)
- **Titelfolie** `01-titel.html`: TH-Verlauf oben, großer weißer Titel, Untertitel in weißer Box, darunter TH vs. Uni Köln.
- **Kapiteltrenner** (`class="slide trenner"`): Verlauf, der nach unten in Weiß ausläuft, große Kapitelnummer, optional Prozessschema.
- **Inhaltsfolie**: Kapitel-Band oben links (`<p class="kicker">06 Ergebnisse <span>· Thema</span></p>`, der Punkt am Ende kommt automatisch), TH-Logo oben rechts (`<img class="logo-kopf" src="assets/logo-th.png" alt="TH Köln">`), dann der Folientitel als `<h2>` in ganzen Sätzen (Kernaussage).
- **Besondere Seiten**: Forschungsfrage mit großem „”“, Hypothesen als „Was wir wissen wollten:“ mit „?“, Durchführung als „Das Studien-Set-up.“, „Das Wichtigste vorab“ direkt nach der Ausgangslage (Antwort zuerst), Ergebnisse als Diagramm mit Befundkennzeichnung (belegt, Hinweis, nicht belegt), Maßnahmenplan als Tabelle, Fazit mit „!“, Schlussfolie „Vielen Dank.“
- Die Reiterleiste `<nav class="reiter">` bleibt im HTML, wird aber ausgeblendet.

## Pflicht auf jeder inhaltlichen Folie
```html
<p class="quelle">Esch (2018, S. 113); Friker et al. (2026).</p>
<p class="name-platz">Name: <span>[Platzhalter]</span></p>
```
- `quelle` unten links, „Quelle:“ wird automatisch davor gesetzt. Zitierweise APA 7, Regeln und Beispiele: `Material/marcia/quellenverzeichnis.md`, Abschnitt „Kurzbelege auf den Folien“.
- `name-platz` unten rechts: Name der Sprecherin eintragen, sobald die Redeanteile feststehen (z. B. `Name: <span>Marcia Irmen</span>`).
- Titel- und Schlussfolie sowie Kapiteltrenner brauchen beides nicht.

## Textarten (Schrift überall Arial)
| Textart | HTML | Größe | Farbe |
|---|---|---|---|
| Titel Titel-/Schlussfolie | `h1` | 74 px fett | weiß |
| Titel Kapiteltrenner | `h1` | 60 px fett | weiß |
| Folientitel | `h2` | 30 px fett | Dunkelgrau (auf Verlaufsfolie weiß) |
| Leitaussage | `p.gross`, `.intro-text`, `.fazit-antwort` | 30 px fett | Dunkelgrau |
| Kennzahl | `.kpi b`, `.kf-zahl b`, `.setup-punkt b` | 44 px fett | Magenta |
| Zwischenüberschrift | `h3` | 18 px fett | Magenta |
| Fließtext | `p`, `li` | 18 px | Dunkelgrau |
| Kernaussage | `.kernaussage` | 18 px fett | dunkles Magenta auf Rosé |
| Kompakter Text | Karten, Tabellenzellen, `ul.klein`, Notizen | 16 px | Dunkelgrau |
| Beschriftung | Legenden, Texte unter Kennzahlen | 14 px | Grau |
| Literaturverzeichnis | `ul.quellen` | 14 px | Dunkelgrau |
| Kapitel-Band | `.kicker` | 13 px fett, Versalien | weiß auf Magenta |
| Tabellenkopf | `th` | 12 px fett | Magenta |
| Fußnote/Quelle | `.quelle` | 11 px | Grau |

## Farben (TH-Köln-CI)
Magenta `#b43092` als Leitfarbe, Rot `#c81e0f` nur für Negatives (Lücke, Schwäche), Orange `#ea5a00` im Verlauf. Flächen: Rosé `#f8e6f3`, warmes Grau `#f5f2f1`. Text Dunkelgrau `#332b2e`.

## Prüfen
`python3 Praesentation/bauen.py` und durchblättern. Text darf die Quellenzeile unten nicht berühren; wenn es eng wird, Text kürzen statt die Schrift zu verkleinern.
