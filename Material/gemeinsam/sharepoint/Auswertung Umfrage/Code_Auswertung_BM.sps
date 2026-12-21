* Encoding: UTF-8.
* ==========================================================================.
* Auswertung Brand Management: TH Koeln vs. Universitaet zu Koeln.
* Ausfuehren: Run -> All.  Am Ende wird der Output automatisch gespeichert als.
* /Users/luisafriker/Downloads/Ergebnisse BM.spv.
* Der bereinigte Datensatz wird NICHT ueberschrieben (kein SAVE-Befehl).
* ==========================================================================.

GET FILE='/Users/luisafriker/Downloads/Daten BM BEREINIGT.sav'.
DATASET NAME BM WINDOW=FRONT.

* --------------------------------------------------------------------------.
* Block 1G: Fehlende Werte. 0 ist auf der 1-5-Skala keine gueltige Antwort.
* --------------------------------------------------------------------------.
MISSING VALUES BERUF3 TO BERUF6 AUSLAND1 TO AUSLAND6 (-77, 0).
MISSING VALUES GESCHL (-77, 0, 99).
MISSING VALUES ALTER (-99).

* --------------------------------------------------------------------------.
* Block 2: Bearbeitungsdauer.
* --------------------------------------------------------------------------.
FREQUENCIES VARIABLES=duration
  /FORMAT=NOTABLE
  /STATISTICS=MEAN MEDIAN STDDEV MINIMUM MAXIMUM
  /HISTOGRAM.

* --------------------------------------------------------------------------.
* Block 3: Deskriptive Statistik (gesamt und je Hochschule).
* --------------------------------------------------------------------------.
FREQUENCIES VARIABLES=HOCHSCHULE.

SORT CASES BY HOCHSCHULE.
SPLIT FILE LAYERED BY HOCHSCHULE.
FREQUENCIES VARIABLES=GESCHL ABSCHL WOHNORT OFRG1 EX3 AUSLAND0.
DESCRIPTIVES VARIABLES=ALTER SEM duration
  /STATISTICS=MEAN STDDEV MIN MAX.
DESCRIPTIVES VARIABLES=GESAMT1 LEANG1 TO DIGITAL5 AUSLAND1 TO AUSLAND6 BERUF1 TO BERUF6 EX1 EX2
  /STATISTICS=MEAN STDDEV MIN MAX.
SPLIT FILE OFF.

* Gesamt (ohne Aufteilung).
FREQUENCIES VARIABLES=GESCHL ABSCHL WOHNORT OFRG1 EX3 AUSLAND0.
DESCRIPTIVES VARIABLES=ALTER SEM
  /STATISTICS=MEAN STDDEV MIN MAX.

* Faechergruppen (Mehrfachantworten) nach Hochschule.
MULT RESPONSE GROUPS=$FG 'Faechergruppe' (FG1 TO FG9 (1))
  /VARIABLES=HOCHSCHULE(1 2)
  /TABLES=$FG BY HOCHSCHULE
  /CELLS=COLUMN
  /BASE=CASES.

* Offene Frage "groesster Vorteil" (OFRG2) kategorisiert, Zuordnung nach lfdn.
* 1 Ruf/Prestige, 2 Praxisbezug, 3 Lehre/Betreuung, 4 Studienangebot,
* 5 Lage/Campus, 6 Sonstiges, -99 keine Antwort.
RECODE lfdn (55=1) (6,8,9,38,50,75,81=2) (60,78,10,23,44,45,61,76,85=3)
  (53,63,21,27,37,48=4) (24,33,74,83,20,25,47,64,79=5) (54,14,15,42=6) (ELSE=-99)
  INTO OFRG2_KAT.
VARIABLE LABELS OFRG2_KAT 'Groesster Vorteil (kategorisiert, erster Aspekt)'.
VALUE LABELS OFRG2_KAT 1 'Ruf/Prestige' 2 'Praxisbezug' 3 'Lehre/Betreuung'
  4 'Studienangebot' 5 'Lage/Campus' 6 'Sonstiges' -99 'keine Antwort'.
MISSING VALUES OFRG2_KAT (-99).
VARIABLE LEVEL OFRG2_KAT (NOMINAL).

CROSSTABS /TABLES=OFRG2_KAT BY HOCHSCHULE
  /CELLS=COUNT COLUMN.

* --------------------------------------------------------------------------.
* Block 4: Skalen bilden und Reliabilitaet.
* --------------------------------------------------------------------------.
COMPUTE H1_Gesamt = GESAMT1.
COMPUTE H1_Skala = MEAN(LEANG1 TO DIGITAL5).
COMPUTE H1_Ausland = MEAN(AUSLAND1 TO AUSLAND6).
COMPUTE H2_Arbeitsmarkt = MEAN(BERUF1, BERUF2).
COMPUTE H3_Exzellenz = MEAN(EX1, EX2).
COMPUTE H5_Netzwerk = MEAN(BERUF2, BERUF3).
COMPUTE H6_Praxis = MEAN(BERUF3 TO BERUF6).
EXECUTE.

RELIABILITY /VARIABLES=LEANG1 TO DIGITAL5
  /SCALE('H1_Skala') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=AUSLAND1 TO AUSLAND6
  /SCALE('H1_Ausland') ALL /MODEL=ALPHA /SUMMARY=TOTAL.
RELIABILITY /VARIABLES=BERUF3 TO BERUF6
  /SCALE('H6_Praxis') ALL /MODEL=ALPHA /SUMMARY=TOTAL.

* Zwei-Item-Skalen: Korrelation statt Alpha.
CORRELATIONS /VARIABLES=BERUF1 BERUF2 /PRINT=TWOTAIL.
CORRELATIONS /VARIABLES=EX1 EX2 /PRINT=TWOTAIL.
CORRELATIONS /VARIABLES=BERUF2 BERUF3 /PRINT=TWOTAIL.

* --------------------------------------------------------------------------.
* Block 5: Hypothesentests.
* Unabhaengige t-Tests (Gruppe 1 = UzK, Gruppe 2 = TH; Differenz = UzK - TH).
* --------------------------------------------------------------------------.
T-TEST GROUPS=HOCHSCHULE(1 2)
  /VARIABLES=H1_Gesamt H1_Skala H1_Ausland H2_Arbeitsmarkt H5_Netzwerk H6_Praxis
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

* H3 (a): alle gegen den Skalenmittelpunkt 3.
T-TEST /TESTVAL=3
  /VARIABLES=H3_Exzellenz EX1 EX2
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

* H3 (b): UzK vs. TH.
T-TEST GROUPS=HOCHSCHULE(1 2)
  /VARIABLES=H3_Exzellenz
  /ES DISPLAY(TRUE).

* H3 (c): Exzellenzstatus vorher bekannt (1 = ja) vs. nicht bekannt (2 = nein).
T-TEST GROUPS=EX3(1 2)
  /VARIABLES=H3_Exzellenz
  /ES DISPLAY(TRUE).

* H3 getrennt nach Hochschule gegen 3.
SORT CASES BY HOCHSCHULE.
SPLIT FILE LAYERED BY HOCHSCHULE.
T-TEST /TESTVAL=3 /VARIABLES=H3_Exzellenz /ES DISPLAY(TRUE).
SPLIT FILE OFF.

* H4: Ruf/Prestige irgendwo erwaehnt (lfdn 55, 60, 21), nur Personen mit Antwort.
COMPUTE PRESTIGE_ERW = ANY(lfdn, 55, 60, 21).
VARIABLE LABELS PRESTIGE_ERW 'Ruf/Prestige als Vorteil erwaehnt'.
VALUE LABELS PRESTIGE_ERW 0 'nein' 1 'ja'.
EXECUTE.
TEMPORARY.
SELECT IF (OFRG2_KAT > 0).
CROSSTABS /TABLES=PRESTIGE_ERW BY HOCHSCHULE
  /STATISTICS=CHISQ
  /CELLS=COUNT COLUMN.

* --------------------------------------------------------------------------.
* Output speichern.
* --------------------------------------------------------------------------.
OUTPUT SAVE OUTFILE='/Users/luisafriker/Downloads/Ergebnisse BM.spv'.
