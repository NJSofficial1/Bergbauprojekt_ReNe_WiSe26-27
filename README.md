# Bergbauprojekt -- Lokale MySQL-Datenbank einrichten

Diese Anleitung beschreibt, wie die Datenbank des Bergbauprojekts lokal
eingerichtet werden kann. Dafür werden zwei alternative Vorgehensweisen
gezeigt:

1.  **JetBrains DataGrip**
2.  **MySQL Workbench**

Beide Programme sind Datenbank-Clients. Sie verwalten die Verbindung zum
MySQL-Server, führen SQL-Befehle aus und zeigen Tabellen sowie deren
Inhalte an. **Der MySQL-Server muss separat installiert und gestartet
sein.** Es reicht nicht aus, nur DataGrip oder MySQL Workbench zu
installieren.

> **Hinweis:** Die beiden Anleitungen sind Alternativen. Es ist nicht
> notwendig, beide Programme zu installieren.

## Inhaltsverzeichnis

-   [1. Voraussetzungen](#1-voraussetzungen)
-   [2. Repository herunterladen](#2-repository-herunterladen)
-   [3. Überblick über die Datenbank](#3-überblick-über-die-datenbank)
-   [4. Variante A -- Einrichtung mit
    DataGrip](#4-variante-a--einrichtung-mit-datagrip)
-   [5. Variante B -- Einrichtung mit MySQL
    Workbench](#5-variante-b--einrichtung-mit-mysql-workbench)
-   [6. CSV-Messdaten importieren](#6-csv-messdaten-importieren)
-   [7. Einrichtung überprüfen](#7-einrichtung-überprüfen)
-   [8. Fehlerbehebung](#8-fehlerbehebung)

## 1. Voraussetzungen

Benötigt werden:

  -----------------------------------------------------------------------
  Software                            Zweck
  ----------------------------------- -----------------------------------
  MySQL Server 8.0 oder neuer         Lokaler Datenbankserver

  JetBrains DataGrip **oder** MySQL   Verbindung zum Server und
  Workbench                           Verwaltung der Datenbank

  Git                                 Herunterladen des
                                      Projekt-Repositories
  -----------------------------------------------------------------------

Das SQL-Skript ist laut Kommentar im Skript mit **MySQL 8.0+** und
**MariaDB 10.5+** kompatibel und verwendet die InnoDB-Engine.

Downloads:

-   [MySQL Community Server](https://dev.mysql.com/downloads/mysql/)
-   [MySQL Workbench](https://dev.mysql.com/downloads/workbench/)
-   [JetBrains DataGrip](https://www.jetbrains.com/datagrip/)
-   [Git](https://git-scm.com/downloads)

Bei der Installation von MySQL Server werden ein Benutzername und ein
Passwort festgelegt. Diese Zugangsdaten werden später für die Verbindung
benötigt. In den folgenden Beispielen wird der lokale Standardport
`3306` verwendet.

## 2. Repository herunterladen

Das Repository kann direkt über Git mit dem Branch `Datenbank`
heruntergeladen werden:

``` bash
git clone -b Datenbank https://github.com/NJSofficial1/Bergbauprojekt_ReNe_WiSe26-27.git
cd Bergbauprojekt_ReNe_WiSe26-27
```

Im Repository wird das SQL-Skript **`sensor_monitoring_datagrip.sql`**
benötigt. Es erstellt die Datenbankstruktur und fügt Beispieldatensätze
für einen Standort und drei Sensoren ein.

Falls die Datei in einem Unterordner liegt, muss beim Öffnen
beziehungsweise Importieren der entsprechende Pfad verwendet werden.

## 3. Überblick über die Datenbank

Das SQL-Skript erstellt die Datenbank `sensor_monitoring` mit der
Zeichenkodierung `utf8mb4` und der Kollation `utf8mb4_unicode_ci`.

![SCRIPT HIER](Datenbankdaten/sensor_monitoring_datagrip.sql)

Die Datenbank besteht aus fünf Tabellen:

  -----------------------------------------------------------------------
  Tabelle                             Aufgabe
  ----------------------------------- -----------------------------------
  `standorte`                         Stammdaten der Messstandorte

  `sensoren`                          Stammdaten der Sensoren; jeder
                                      Sensor gehört zu einem Standort

  `zephyr_messwerte`                  Messwerte und Statusinformationen
                                      des Zephyr-Sensors

  `accutron_messwerte`                Messwerte des Accutron-Sensors

  `vaisala_messwerte`                 Feuchte-, Temperatur- und
                                      thermodynamische Messwerte des
                                      Vaisala-Sensors
  -----------------------------------------------------------------------

### 3.1 Beziehungen zwischen den Tabellen

-   **`standorte` → `sensoren`:** Ein Standort kann mehrere Sensoren
    besitzen. Jeder Sensor verweist über `standort_id` auf genau einen
    Standort.
-   **`sensoren` → `zephyr_messwerte`:** Ein Sensor kann mehrere
    Zephyr-Messdatensätze besitzen. Die Zuordnung erfolgt über
    `sensor_id`.
-   **`sensoren` → `accutron_messwerte`:** Ein Sensor kann mehrere
    Accutron-Messdatensätze besitzen. Die Zuordnung erfolgt über
    `sensor_id`.
-   **`sensoren` → `vaisala_messwerte`:** Ein Sensor kann mehrere
    Vaisala-Messdatensätze besitzen. Die Zuordnung erfolgt über
    `sensor_id`.

Die Primärschlüssel der Tabellen sind `standort_id`, `sensor_id`
beziehungsweise `messwert_id`. Die Messwerttabellen verwenden
`BIGINT UNSIGNED` für `messwert_id`; die Sensor- und Standort-IDs sind
`INT UNSIGNED`.

Die Fremdschlüssel sind mit `ON UPDATE CASCADE` und `ON DELETE RESTRICT`
definiert. Änderungen an referenzierten IDs werden somit weitergegeben.
Datensätze, auf die noch andere Datensätze verweisen, können nicht
einfach gelöscht werden.

### 3.2 Datenbankdiagramm

Die folgenden Abbildungen zeigen die Tabellen und ihre Beziehungen in
den bereitgestellten Diagrammen.

**Diagramm aus DataGrip**

![Datenbankstruktur in DataGrip](images/diagram.png)

**Diagramm aus MySQL Workbench**

![Datenbankstruktur in MySQL
Workbench](images/datenbankMySQL.png)

### 3.3 Beispieldaten

Das SQL-Skript legt beispielhaft einen Standort (`Standort 1`) und drei
Sensoren an:

    `sensor_id` Bezeichnung   Hersteller   Sensortyp
  ------------- ------------- ------------ -------------------------------
              1 Zephyr        Zephyr       Umwelt- und Luftstromsensor
              2 Accutron      Accutron     Luftstromsensor
              3 Vaisala       Vaisala      Feuchte- und Temperatursensor

Die Beispieldatensätze dienen als Stammdaten für den anschließenden
Import der Messdaten. `INSERT IGNORE` verhindert, dass diese
Beispieldatensätze bei einer erneuten Ausführung des Skripts aufgrund
bereits vorhandener eindeutiger Schlüssel erneut eingefügt werden.

------------------------------------------------------------------------

## 4. Variante A -- Einrichtung mit DataGrip

### Schritt 1: MySQL Server starten

Stelle sicher, dass der lokale MySQL Server installiert ist und läuft.
Je nach Betriebssystem kann der Server beispielsweise über die
Diensteverwaltung gestartet beziehungsweise überprüft werden.

Die Standard-Verbindungsdaten lauten:

  Einstellung   Wert
  ------------- -------------------------------------------------------
  Host          `localhost`
  Port          `3306`
  Benutzer      Dein bei der MySQL-Installation angelegter Benutzer
  Passwort      Dein bei der MySQL-Installation festgelegtes Passwort

Wenn bei der Installation andere Werte gewählt wurden, müssen diese
stattdessen verwendet werden.

### Schritt 2: MySQL-Datenquelle in DataGrip anlegen

1.  DataGrip öffnen.
2.  Im Bereich **Database Explorer** auf `+` klicken.
3.  **Data Source → MySQL** auswählen.
4.  Die Verbindungsdaten aus der Tabelle oben eintragen.
5.  Falls DataGrip zum Herunterladen des MySQL-Treibers auffordert, den
    Download bestätigen.
6.  Auf **Test Connection** klicken.

Ist der Verbindungstest erfolgreich, kann die Datenquelle mit **OK**
gespeichert werden.

### Schritt 3: SQL-Skript öffnen und ausführen

1.  Die Datei `sensor_monitoring_datagrip.sql` aus dem geklonten
    Repository in DataGrip öffnen.
2.  Prüfen, ob die neu angelegte MySQL-Datenquelle als Verbindung für
    das SQL-Skript ausgewählt ist.
3.  Das Skript vollständig ausführen (in DataGrip über die
    Ausführen-Funktion beziehungsweise das entsprechende Tastenkürzel).
4.  Warten, bis die Ausführung abgeschlossen ist.
5.  Im Ausgabefenster prüfen, ob Fehler gemeldet wurden.

Das Skript übernimmt die Erstellung der Datenbank selbst. Es legt
`sensor_monitoring` an, wählt diese Datenbank aus, erstellt die fünf
Tabellen und fügt die Beispieldaten ein. Eine separate manuelle Anlage
des Schemas ist daher bei Verwendung dieses Skripts nicht erforderlich.

### Schritt 4: Datenbank aktualisieren

1.  Zum **Database Explorer** zurückkehren.
2.  Die MySQL-Verbindung aktualisieren beziehungsweise synchronisieren.
3.  Das Schema `sensor_monitoring` aufklappen.
4.  Den Bereich **Tables** öffnen.

Nun sollten die Tabellen `standorte`, `sensoren`, `zephyr_messwerte`,
`accutron_messwerte` und `vaisala_messwerte` angezeigt werden.

------------------------------------------------------------------------

## 5. Variante B -- Einrichtung mit MySQL Workbench

### Schritt 1: MySQL Workbench öffnen und Verbindung anlegen

1.  MySQL Workbench starten.
2.  Auf der Startseite im Bereich **MySQL Connections** auf das
    `+`-Symbol klicken.
3.  Eine neue Verbindung konfigurieren.

Beispielkonfiguration:

  Einstellung         Wert
  ------------------- ------------------------
  Connection Name     `Bergbauprojekt Local`
  Connection Method   `Standard (TCP/IP)`
  Hostname            `127.0.0.1`
  Port                `3306`
  Username            Dein MySQL-Benutzer

Das Passwort kann über **Store in Vault** gespeichert oder beim
Verbindungsaufbau eingegeben werden.

Mit **Test Connection** die Verbindung prüfen. Bei erfolgreichem Test
die Verbindung speichern und öffnen.

### Schritt 2: SQL-Skript importieren

1.  Die Datei `sensor_monitoring_datagrip.sql` im Repository suchen.
2.  In MySQL Workbench über **File → Open SQL Script** öffnen.
3.  Prüfen, ob die Verbindung zum lokalen MySQL Server aktiv ist.
4.  Das gesamte Skript ausführen (Blitz-Symbol beziehungsweise
    **Execute**).
5.  Warten, bis alle Anweisungen ausgeführt wurden.
6.  Das Ausgabefenster auf Fehlermeldungen prüfen.

Auch hier erstellt das Skript die Datenbank `sensor_monitoring`
automatisch. Es ist nicht notwendig, das Schema vorher manuell
anzulegen.

### Schritt 3: Schema und Tabellen anzeigen

1.  Links im Bereich **Navigator → Schemas** die Schemaliste
    aktualisieren.
2.  Das Schema `sensor_monitoring` suchen.
3.  Das Schema aufklappen.
4.  Unter **Tables** sollten die fünf Tabellen sichtbar sein.

Damit ist die grundlegende Datenbankstruktur in MySQL Workbench
eingerichtet.

------------------------------------------------------------------------

## 6. CSV-Messdaten importieren

Das SQL-Skript erstellt die Tabellen und fügt die Stammdaten ein. **Die
eigentlichen Messwerte werden anschließend separat aus den CSV-Dateien
importiert.**

Im SQL-Skript sind dafür folgende CSV-Dateien als Beispiele genannt:

-   `zephyr_data_2026-01.csv`
-   `accutron_2026-01.csv`
-   `vaisala_2026_01.csv`

Die CSV-Dateien müssen im Projekt verfügbar sein. Die Dateinamen oben
stammen aus den Kommentaren der SQL-Datei.

### 6.1 Wichtige Einstellungen für den CSV-Import

Für die bereitgestellten CSV-Dateien nennt das SQL-Skript folgende
Importparameter:

  Einstellung           Wert
  --------------------- ----------------------------------
  Trennzeichen          Semikolon (`;`)
  Textbegrenzer         Doppelte Anführungszeichen (`"`)
  Dezimaltrennzeichen   Punkt (`.`)
  Leere Felder          Als `NULL` importieren
  Spaltenzuordnung      Anhand der CSV-Kopfzeile

**Wichtig bei der Spaltenzuordnung:**

-   `messwert_id` darf nicht aus der CSV importiert werden, da die
    Spalte automatisch über `AUTO_INCREMENT` vergeben wird.
-   `sensor_id` ist in den bereitgestellten CSV-Dateien enthalten und
    muss importiert werden.
-   Die CSV-Spalten müssen den Spalten der jeweiligen Messwerttabelle
    korrekt zugeordnet werden.

### 6.2 CSV-Import in DataGrip

Das SQL-Skript weist ausdrücklich auf den CSV-Import über DataGrip hin:

1.  In DataGrip die gewünschte Zieltabelle öffnen.
2.  Die Importfunktion für Tabellendaten beziehungsweise CSV verwenden.
3.  Die passende CSV-Datei auswählen.
4.  Das Trennzeichen auf `;` und den Textbegrenzer auf `"` einstellen.
5.  Die CSV-Kopfzeile für die Spaltenzuordnung verwenden.
6.  `messwert_id` von der Zuordnung ausschließen.
7.  `sensor_id` zuordnen und leere Felder als `NULL` behandeln.
8.  Die Zuordnung kontrollieren und den Import starten.
9.  Nach dem Import prüfen, ob die Datensätze in der richtigen Tabelle
    angekommen sind.

Die Zuordnung der Dateien zu den Tabellen lautet:

  CSV-Datei                   Zieltabelle
  --------------------------- ----------------------
  `zephyr_data_2026-01.csv`   `zephyr_messwerte`
  `accutron_2026-01.csv`      `accutron_messwerte`
  `vaisala_2026_01.csv`       `vaisala_messwerte`

### 6.3 CSV-Import in MySQL Workbench

Für einen CSV-Import über MySQL Workbench kann der **Table Data Import
Wizard** verwendet werden:

1.  Im Schema `sensor_monitoring` die jeweilige Zieltabelle auswählen.
2.  Den **Table Data Import Wizard** öffnen.
3.  Die passende CSV-Datei auswählen.
4.  Die Importoptionen entsprechend der CSV-Datei konfigurieren.
    Insbesondere muss das Semikolon als Feldtrennzeichen eingestellt
    werden, sofern die verwendete Workbench-Version diese Einstellung
    anbietet.
5.  Die Spaltenzuordnung prüfen: `messwert_id` nicht importieren,
    `sensor_id` importieren.
6.  Den Import ausführen und das Ergebnis kontrollieren.

> **Hinweis:** Die genaue Bezeichnung und Anordnung der Importoptionen
> kann sich je nach Workbench-Version unterscheiden. Vor dem Import
> unbedingt prüfen, dass Trennzeichen und Spaltenzuordnung korrekt
> erkannt wurden. Die konkreten CSV-Importparameter sind im SQL-Skript
> dokumentiert; die dort beschriebene Vorgehensweise bezieht sich
> ausdrücklich auf DataGrip.

------------------------------------------------------------------------

## 7. Einrichtung überprüfen

Nach dem Ausführen des SQL-Skripts kann die Einrichtung mit folgenden
SQL-Befehlen überprüft werden. Die Befehle können sowohl in DataGrip als
auch in MySQL Workbench ausgeführt werden.

### Vorhandene Datenbanken anzeigen

``` sql
SHOW DATABASES;
```

In der Ausgabe sollte `sensor_monitoring` erscheinen.

### Datenbank auswählen

``` sql
USE sensor_monitoring;
```

### Tabellen anzeigen

``` sql
SHOW TABLES;
```

Erwartet werden:

``` text
accutron_messwerte
sensoren
standorte
vaisala_messwerte
zephyr_messwerte
```

### Tabellenstruktur anzeigen

Beispiel für die Sensor-Stammdaten:

``` sql
DESCRIBE sensoren;
```

### Beispieldaten anzeigen

``` sql
SELECT * FROM standorte;
SELECT * FROM sensoren;
```

Nach erfolgreichem CSV-Import können zusätzlich die Messwerttabellen
geprüft werden, zum Beispiel:

``` sql
SELECT * FROM zephyr_messwerte LIMIT 10;
SELECT * FROM accutron_messwerte LIMIT 10;
SELECT * FROM vaisala_messwerte LIMIT 10;
```

Wenn die erwarteten Tabellen und Beispieldaten angezeigt werden, wurde
die grundlegende Datenbank erfolgreich eingerichtet.

------------------------------------------------------------------------

## 8. Fehlerbehebung

### Verbindung zum MySQL Server nicht möglich

**Mögliche Ursachen:** - Der MySQL Server läuft nicht. - Hostname oder
Port sind falsch. - Der Server verwendet einen anderen Port als `3306`.

**Lösung:** - Prüfen, ob der MySQL-Dienst gestartet ist. - Hostname und
Port in der Verbindung kontrollieren. - Den Verbindungstest in DataGrip
beziehungsweise Workbench erneut ausführen.

### Zugriff verweigert („Access denied")

**Mögliche Ursache:** Benutzername oder Passwort sind falsch oder der
Benutzer besitzt nicht die erforderlichen Rechte.

**Lösung:** - Zugangsdaten kontrollieren. - Prüfen, ob der Benutzer sich
lokal am MySQL Server anmelden und Datenbanken erstellen darf.

### Datenbank `sensor_monitoring` wird nicht angezeigt

**Mögliche Ursache:** Das SQL-Skript wurde nicht vollständig oder auf
einer anderen Verbindung ausgeführt.

**Lösung:** - Prüfen, ob das Skript ohne Fehler ausgeführt wurde. -
Sicherstellen, dass die richtige lokale MySQL-Verbindung ausgewählt
ist. - Die Schema-/Datenbankliste aktualisieren.

### Tabellen sind nicht sichtbar

**Mögliche Ursache:** Die Datenbankansicht wurde noch nicht aktualisiert
oder das Skript wurde nicht vollständig ausgeführt.

**Lösung:** - Verbindung beziehungsweise Schemaansicht aktualisieren. -
Mit `SHOW TABLES;` prüfen, ob die Tabellen tatsächlich angelegt
wurden. - Das Ausgabefenster auf SQL-Fehler prüfen.

### CSV-Import schlägt fehl

**Mögliche Ursachen:** - Falsches Trennzeichen. - Falsche
Spaltenzuordnung. - `messwert_id` wurde fälschlicherweise importiert. -
Leere Felder oder Dezimalwerte werden nicht passend interpretiert. -
`sensor_id` verweist auf keinen vorhandenen Sensor.

**Lösung:** - Semikolon (`;`) als Trennzeichen und doppelte
Anführungszeichen (`"`) als Textbegrenzer einstellen. - Dezimalwerte mit
Punkt (`.`) importieren. - `messwert_id` aus der Zuordnung entfernen. -
`sensor_id` importieren und sicherstellen, dass die zugehörigen
Sensor-Stammdaten vorhanden sind. - Leere CSV-Felder als `NULL`
behandeln.

------------------------------------------------------------------------

## Zusammenfassung

Die lokale Datenbank wird in wenigen Schritten eingerichtet:

1.  MySQL Server installieren und starten.
2.  Repository mit dem Branch `Datenbank` herunterladen.
3.  Mit DataGrip oder MySQL Workbench eine Verbindung zum lokalen MySQL
    Server herstellen.
4.  `sensor_monitoring_datagrip.sql` ausführen.
5.  Prüfen, ob das Schema `sensor_monitoring` und die fünf Tabellen
    angelegt wurden.
6.  Die CSV-Messdaten separat in die passenden Messwerttabellen
    importieren.

Nach diesen Schritten stehen die Datenbankstruktur und die importierten
Messdaten lokal zur Verfügung.
