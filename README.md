# SAP QM Fragen

Fragen an SAP QM in normaler Sprache, zum Beispiel „Rückweisungen Werk 1010 im letzten Quartal nach Lieferant“ oder „Wie viele Prüflose gab es dieses Jahr?“. Die Antwort kommt als Zahl, Diagramm oder Liste direkt aus SAP. Über der Antwort steht immer, wie die Frage verstanden wurde.

Die Anwendung läuft direkt auf dem SAP-System: Ein eigener HTTP-Dienst in SAP liefert die Seite und die Daten. Es gibt keinen Zwischenserver und keine Datenkopie; gelesen wird immer der aktuelle Stand. Anmeldung und Berechtigungen kommen von SAP, der Dienst liest nur. Andere Entwicklungen braucht sie nicht.

| Ordner | Inhalt |
|---|---|
| [`web/`](web) | Die Webanwendung (`index.html`, ohne Build-Schritt) und Werkzeuge |
| [`abap/`](abap) | Die ABAP-Objekte im abapGit-Format (`abap/src`) |
| [`fiori/`](fiori) | Einrichtung der Kachel im SAP Fiori Launchpad |

## Funktionen

| Was | Beispiele |
|---|---|
| Themen | Prüflose, Verwendungsentscheide, Rückweisungen, Annahmen, Rückweisequote, Merkmalsergebnisse, Qualitätsmeldungen, Fehler, Maßnahmen, Prüfpläne, Planmerkmale, Stammprüfmerkmale |
| Einschränken | Werk 1010 · Material 4711 · Lieferant 100023 oder Lieferant Müller · Prüfart 01 · Charge · Meldungsart Q2 · Priorität 1 · offen, überfällig, abgeschlossen |
| Zeitraum | heute, gestern, diese Woche, letzter Monat, letztes Quartal, dieses Jahr, 2025, im März 2026, Q3 2026, letzte 30 Tage, seit Januar, vom 01.01.2026 bis 31.03.2026 |
| Gruppieren | nach Werk, Material, Lieferant, Prüfart, Bewertung, Meldungsart, Priorität, Fehlerart, Merkmal, Maßnahmengruppe, Status · pro Tag, Monat oder Jahr |
| Rangfolge | Top 10, die 5 häufigsten, die letzten 20 |
| Zählen oder Liste | „Wie viele …“ liefert eine Zahl, „Summe Losmenge …“ eine Summe, ohne beides kommt eine Liste |

Die Fragen übersetzt ein festes Regelwerk für QM-Begriffe, **kein KI-Dienst**. Wörter, die es nicht kennt, stehen unter der Antwort als „nicht berücksichtigt“. Die Funktion `interpret` in `web/index.html` nimmt die Frage und liefert die Abfrage; an dieser Stelle lässt sich später ein KI-Dienst anschließen.

Zwei Festlegungen: Verwendungsentscheide zählen nur zum ganzen Prüflos (`QAVE-KZART = L`, ohne Teillose). Meldungen sind nur Qualitätsmeldungen (Meldungstyp 02), keine Instandhaltungs- und Servicemeldungen.

## Aufbau in SAP

| Objekt | Zweck |
|---|---|
| `ZCL_QM_ASK_API` | HTTP-Dienst: liefert die Seite und beantwortet Abfragen |
| `ZCL_QM_ASK_UI` | Die Seite, erzeugt aus `web/index.html` |
| `ZQM_ASK` | Programm und Transaktion: öffnet die Anwendung im SAP GUI, angemeldet über das SAP-Anmeldeticket |

Einrichten:

1. Beide Klassen und das Programm ins System holen (abapGit oder in Eclipse anlegen und Quelltext einfügen) und aktivieren.
2. In SICF unter `/default_host/sap/bc` einen Dienst `zqm_ask` anlegen, als Handler `ZCL_QM_ASK_API` eintragen, Dienst aktivieren.
3. In SE93 die Transaktion `ZQM_ASK` als Reporttransaktion zum Programm `ZQM_ASK` anlegen.
4. Öffnen, auf einem von zwei Wegen:
   - **Im SAP GUI:** Transaktion `ZQM_ASK` starten. Die Seite erscheint im SAP-GUI-Fenster, ohne weitere Anmeldung.
   - **Im Browser:** `http(s)://<SAP-Host>:<Port>/sap/bc/zqm_ask/?sap-client=<Mandant>` öffnen und mit SAP-Benutzer und Kennwort anmelden.

**Stand:** Am 30.12.2026 im Testsystem (S4H, Mandant 500) eingespielt und über die Transaktion `ZQM_ASK` im SAP GUI getestet, über den eigenen Dienst `/sap/bc/zqm_ask`: „Wie viele Prüflose gab es dieses Jahr?“ und „Rückweisequote“ liefern dieselben Zahlen wie in der früheren Fassung, die gegen unabhängige SQL-Abfragen verglichen wurde; die Übergabe „In QM Dashboards öffnen“ funktioniert. Die Sprachregeln bestehen die Testfragen in `web/werkzeuge/sprachtest.mjs`. Nicht getestet: die Anmeldung im Browser mit Kennwort und Benutzer mit weniger Berechtigungen.

Sicherheit: Der Dienst liest nur. Er lässt nur die Tabellen zu, die diese Anwendung auswertet (QALS, QAVE, QAMR, QAMV, QMEL, QMFE, QMSM, TQ80, PLKO, PLMK, MAPL, QPMK, LFA1), prüft je Tabelle die Anzeigeberechtigung (wie SE16), prüft jeden Tabellen- und Feldnamen gegen das Dictionary und begrenzt das Ergebnis auf höchstens 5.000 Zeilen.

Läuft auf demselben System auch [SAP_QM_Dashboards](https://github.com/HYigit19/SAP_QM_Dashboards), zeigt die Anwendung zusätzlich den Knopf „In QM Dashboards öffnen“: Er übergibt die Abfrage an den Abfrage-Baukasten dort. Ohne die Dashboards fehlt nur dieser Knopf.

## Entwickeln ohne SAP

```
cd web
node werkzeuge/demo-server.mjs
```

Dann `http://localhost:8090/` öffnen. Der Demo-Server liefert dieselbe Schnittstelle mit erfundenen Beispieldaten.

Die Sprachregeln lassen sich ohne Browser prüfen: `node werkzeuge/sprachtest.mjs` läuft über 32 Beispielfragen, `node werkzeuge/sprachtest.mjs "Rückweisequote je Material"` zeigt, wie eine Frage verstanden wird.

Nach einer Änderung an `web/index.html`:

```
cd web
node werkzeuge/abap-seite-erzeugen.mjs
```

Das erzeugt `abap/src/zcl_qm_ask_ui.clas.abap` neu; die Klasse danach in SAP aktivieren.
