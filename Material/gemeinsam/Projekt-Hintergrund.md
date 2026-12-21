# Projekt-Hintergrund: Markenanalyse TH Köln (Brand Management)

Stand: 2026-12-21. Quelle: SharePoint "TH Köln - Brand Management" (ToDo, Agenda, Konzept, Auswertungsplan mit Ergebnissen, SPSS-Syntax, Fragebogen V2). Seit 2026-12-21 liegen alle Dokumente des Ordners "Brand Management" als Original (sharepoint/) und als extrahierter Text (sharepoint-text/, vorlesung/) im Repo; diese Zusammenfassung wurde dadurch nicht aktualisiert. Der Ordner "Controlling" gehört zu einem anderen Fach und wird nicht verwendet.

## Rahmen
- Kurs Brand Management, Prof. Dr. Linn Zaglauer, Master Marktorientierte Unternehmensführung (TH Köln). Gruppenprojekt: Luisa Sophie Friker, Luisa Silvia Geis, Marcia Anna Irmen.
- Rollenspiel: Wir sind die Marketingabteilung; das Präsidium (neuer Vorstand) beauftragt eine Markenanalyse der Dachmarke "TH Köln". Vergleichsmarke: Universität zu Köln (UzK), die 2026 Exzellenzuniversität wurde.
- Zu leisten: IST-Markenidentität erfassen, kleine empirische Erhebung mit statistischer Auswertung einbauen, SOLL-Markenidentität ableiten. Laut handschriftlicher Folien-Notiz umfasst die Präsentation die Schritte 1-3 des Esch-Prozesses (Esch 2018, S. 113): 1 Situationsanalyse, 2A IST-Innensicht, 2B IST-Außensicht, Synthese, 3 SOLL-Identität (4 Positionierung, 5 Umsetzung, 6 Controlling vermutlich nicht). Offen bei der Professorin: Schritte 4/5 nötig? SOLL-Steuerrad komplett oder nur ein Quadrant? Länge/Vorlage? Bewertung, schriftliche Abgabe?
- Markensteuerrad nach Esch: Markenkompetenz, Markenattribute, Markennutzen, Markentonalität, Markenbild. Unser untersuchter Quadrant: Markennutzen (funktional + psychosozial).

## Forschungsfrage und Hypothesen
FF: Wie bewerten aktuell Studierende den Markennutzen der TH Köln im Vergleich zur Uni Köln?
H1 Attraktivität unterscheidet sich (CHE/Zeit: TH 4,6 vs. UzK 4,3 Sterne, BWL Bachelor). H2 Arbeitsmarktchancen mit TH-Abschluss besser (Bittmann 2026; DZHW 2016). H3 Exzellenzstatus steigert Attraktivität der UzK (Uni Köln 2026; Guldner 2019; Bruggmeier/Fischer/Wigger 2017). H4 UzK hat höheres Prestige (Hazelkorn 2014). H5 TH hat besseres regionales Unternehmensnetzwerk. H6 TH bereitet besser auf den Berufsalltag vor.

## Erhebung
Online-Umfrage über Unipark, zwei Versionen (A: Nicht-TH bewertet TH; B: Nicht-UzK bewertet UzK; V2 mit 6er-Skala). Der bereinigte Datensatz (Daten BM BEREINIGT.sav) nutzt aber CHE-nahe Items (LEANG, LEHRENDE, ORGA, DIGITAL, BERUF, EX, AUSLAND) auf einer 1-5-Skala, jede Person bewertet die eigene Hochschule. Finaler Fragebogen weicht also von V2 ab.
N = 57 (UzK 21, TH 36), 1 Fall ausgeschlossen (lfdn 57). Daten sind bis 31.03.2027 zu löschen. KI-Nutzung dokumentieren.

## Ergebnisse (t-Tests, alpha .05, gerichtet TH > UzK)
- H1a Gesamturteil: TH 3.75 vs. UzK 3.62, t(55)=-0.65, p=.260 einseitig, d=0.18, nicht bestätigt.
- H1b Skala Studienqualität (21 Items, a=.86): UzK 3.78 vs. TH 3.66, p=.286, d=0.30, nicht bestätigt (Gegenrichtung).
- H2 Arbeitsmarkt: UzK 3.38 vs. TH 3.28, p=.630, nicht bestätigt.
- H3 Exzellenz (Test gegen 3): M=3.24, t(56)=1.80, p=.039, d=0.24, bestätigt (schwach). UzK 3.52, TH 3.07. Wer den Status kannte, stimmt deutlich stärker zu (d=0.77). Status bekannt: UzK 86 %, TH 36 %.
- H4 Prestige: kein Item, nur offene Antworten: UzK 2 von 10, TH 1 von 26 (Fisher p=.181), nur Hinweis.
- H5 Netzwerk: UzK 3.26 vs. TH 3.19, p=.740, nicht bestätigt (Items korrelieren nur r=.26).
- H6 Praxis (a=.84): TH 3.58 vs. UzK 3.25, t(54)=-1.59, p=.059, d=0.44, nicht bestätigt, aber Tendenz.
- Auslandsfragen (nur 59,6 % beantwortet): kein Unterschied.
- Offene Antworten: TH-Vorteil Praxisbezug (27 %), Lehre/Betreuung (27 %), Lage/Campus (19 %); UzK: Lage/Campus (40 %), Lehre (20 %), Studienangebot (20 %). Verbesserung TH: Gebäude/Ausstattung, Organisation/Kommunikation, Lehrangebot, Didaktik, Digitalisierung. Verbesserung UzK: mehr Praxisbezug (4x).
- Stichprobe: Alter TH 24.1 vs. UzK 21.5; TH 47 % Master vs. UzK 81 % Bachelor; TH 78 % Wirtschaftswissenschaften.
- Top-Items TH: Unterstützung durch Lehrende 4.17, Teilnehmerzahlen 4.14, Aktualität Lehrangebot 4.06. Flop TH: digitale Lehrelemente (3.14-3.19), Berufspraktikum-Unterstützung 3.18.
- Offener Hinweis: In SPSS bei BERUF3-6, AUSLAND1-6, GESCHL den Wert 0 zusätzlich als Missing definieren (steht in Code_Auswertung_BM.sps).

## Limitationen (aus Teil D des Auswertungsplans)
Kleine, nicht repräsentative Stichprobe; Eigenbild statt Fremdbild; ungleiche Gruppen; Items passen nur teilweise zu H2/H5; H3 suggestiv ohne Kontrollgruppe; H4 ohne Item; Ordinalskala als metrisch behandelt; keine Aufmerksamkeitsfrage; Selbstauskunft/Loyalität.

## To-do für die Präsentation (ToDo-Liste, Phasen A-G)
A Auswertung (fast fertig, Nachrechnen in SPSS offen); B IST-Innensicht (Leitbild, Strategie, Website, Social Media, Präsidentin, Corporate Design, Markensteuerrad innen); C Situationsanalyse (Kennzahlen, Zielgruppen, Persona optional, Wettbewerb UzK, Porter optional, Literatur zu Hochschulmarken); D Synthese Innen/Außen, TH vs. UzK, Stärken/Schwächen im Steuerrad, Points of Parity/Difference; E SOLL-Identität (beibehalten vs. stärken, begründet durch Befunde, Relevanz/Differenzierung/Glaubwürdigkeit/Tragfähigkeit; SOLL-Steuerrad; IST-vs-SOLL-Übersicht); F 3-5 Handlungsempfehlungen, Reflexion; G Präsentation (Rollenspiel-Einstieg, Theorie, Methodik, Ergebnisse in APA, Steuerräder, Fazit, Storyline, einheitliches Layout, wenig Text, Quellen, Rollen/Redeanteile, Probedurchlauf). Verantwortliche und Deadlines sind noch nicht eingetragen.

## Zielgruppe (Konzept)
Studierende 17-25, alle Geschlechter, Fokus Deutschland, Einkommen 800-2000 EUR, Abitur/Fachabitur, jung, motiviert. Porter-Hinweis: Kernprodukt ist die Lehre; Lieferanten: Dozenten (TH: Praxiserfahrung vorausgesetzt), Staat/Fördergelder.
