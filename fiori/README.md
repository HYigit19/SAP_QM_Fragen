# Kachel im SAP Fiori Launchpad

So hängt man QM Fragen als Kachel ins Launchpad. Die Kachel öffnet den HTTP-Dienst `/sap/bc/zqm_ask/` aus dem Ordner [`abap/`](../abap).

Voraussetzung: Die Klassen sind aktiv und der Dienst `zqm_ask` ist in SICF angelegt (siehe [README im Hauptordner](../README.md)).

## Stand im Testsystem (S4H, Mandant 500)

Angelegt, als lokale Objekte:

- Technischer Katalog `ZQM_ASK_TC` mit der URL-App `InspectionLot-askQuestions`, Ziel `/sap/bc/zqm_ask/`, Kachel „QM Fragen“ mit Untertitel „Fragen in normaler Sprache“.
- Business-Katalog `ZQM_ASK_BC` mit dem Verweis auf diese Kachel.

Der Dienst `/sap/bc/zqm_ask` ist seit dem 30.12.2026 angelegt und aktiv; über die Transaktion ist die Anwendung getestet.

Noch offen:

- Die Rolle, über die Benutzer den Katalog sehen (PFCG). Dem Testbenutzer fehlt die Berechtigung für PFCG. Die Kachel selbst ist deshalb noch nicht im Launchpad geöffnet worden.

## 1. Technischer Katalog

Transaktion `/UI2/FLPAM` (SAP Fiori Launchpad Application Manager), „New Standard Catalog“.

| Feld | Wert |
|---|---|
| Technical Catalog ID | `ZQM_ASK_TC` |
| Title | `QM Fragen` |
| Paket | `$TMP` (Local Object) oder ein eigenes Paket mit Transport |

Im Katalog „Add App“ → „URL App“:

| Feld | Wert |
|---|---|
| Semantic Object | `InspectionLot` |
| Action | `askQuestions` |
| Target URL | `/sap/bc/zqm_ask/` |
| System Alias | leer (die URL gilt für das System, auf dem das Launchpad läuft) |
| Target Application Title | `QM Fragen` |
| Desktop / Tablet | an |
| Phone | aus |

Register „Tiles“ (die Kachel wird automatisch angelegt): Typ Static, Titel `QM Fragen`, Untertitel `Fragen in normaler Sprache`. Speichern.

## 2. Fachkatalog

Transaktion `/UI2/FLPCM_CONF` (Launchpad Content Manager, mandantenübergreifend), „Create“: Katalog `ZQM_ASK_BC`, Titel `QM Fragen`, Paket `$TMP` oder ein eigenes Paket.

Katalog markieren → „Add Tiles/Target Mappings“ → „Add Tiles/TMs to Selected Catalog“, nach `askQuestions` suchen, Zeile markieren, „Add Tile/TM Reference“.

Die mandantenabhängige Variante `/UI2/FLPCM_CUST` verlangt einen Customizing-Auftrag.

## 3. Rolle

Transaktion `PFCG`, braucht die entsprechende Berechtigung.

1. Rolle anlegen, zum Beispiel `ZQM_ASK`.
2. Register „Menü“ → Einfügen → „SAP Fiori Launchpad“ → „Launchpad-Katalog“ → `ZQM_ASK_BC`.
3. Register „Benutzer“: Benutzer eintragen, Benutzerabgleich ausführen.

Danach steht die Kachel im App Finder des Launchpads. Die Rolle regelt nur, wer die Kachel sieht. Was ein Benutzer lesen darf, prüft der Dienst je Tabelle über die Anzeigeberechtigung (wie SE16).

## Prüfen

1. `/UI2/FLP` starten.
2. Nach „QM Fragen“ suchen oder den App Finder öffnen.
3. Kachel anklicken: Die Anwendung muss ohne weitere Anmeldung erscheinen.
