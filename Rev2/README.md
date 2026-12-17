# Bergbauprojekt – Lokale MySQL-Datenbank einrichten

Diese Anleitung beschreibt, wie die Datenbank des Bergbauprojekts lokal eingerichtet werden kann. Dafür werden zwei alternative Vorgehensweisen gezeigt:

1. **JetBrains DataGrip**
2. **MySQL Workbench**

Beide Programme sind Datenbank-Clients. Sie verwalten die Verbindung zum MySQL-Server, führen SQL-Befehle aus und zeigen Tabellen sowie deren Inhalte an. **Der MySQL-Server muss separat installiert und gestartet sein.** Es reicht nicht aus, nur DataGrip oder MySQL Workbench zu installieren.

> **Hinweis:** Die beiden Anleitungen sind Alternativen. Es ist nicht notwendig, beide Programme zu installieren.

## Inhaltsverzeichnis

- [1. Voraussetzungen](#1-voraussetzungen)
- [2. Repository herunterladen](#2-repository-herunterladen)
- [3. Überblick über die Datenbank](#3-überblick-über-die-datenbank)
- [4. SQL-Dateien in der richtigen Reihenfolge ausführen](#4-sql-dateien-in-der-richtigen-reihenfolge-ausführen)
- [5. Variante A – Einrichtung mit DataGrip](#5-variante-a--einrichtung-mit-datagrip)
- [6. Variante B – Einrichtung mit MySQL Workbench](#6-variante-b--einrichtung-mit-mysql-workbench)
- [7. Daten eintragen und Messwerte abfragen](#7-daten-eintragen-und-messwerte-abfragen)
- [8. Einrichtung überprüfen](#8-einrichtung-überprüfen)
- [9. Fehlerbehebung](#9-fehlerbehebung)

## 1. Voraussetzungen

Benötigt werden:

| Software | Zweck |
|---|---|
| MySQL Server | Lokaler Datenbankserver |
| JetBrains DataGrip **oder** MySQL Workbench | Verbindung zum Server und Verwaltung der Datenbank |
| Git | Herunterladen des Projekt-Repositories |

Downloads:

- [MySQL Community Server](https://dev.mysql.com/downloads/mysql/)
- [MySQL Workbench](https://dev.mysql.com/downloads/workbench/)
- [JetBrains DataGrip](https://www.jetbrains.com/datagrip/)
- [Git](https://git-scm.com/downloads)

Bei der Installation von MySQL Server werden ein Benutzername und ein Passwort festgelegt. Diese Zugangsdaten werden später für die Verbindung benötigt. In den folgenden Beispielen wird der lokale Standardport `3306` verwendet.

## 2. Repository herunterladen

Das Repository kann mit Git heruntergeladen werden. Falls weiterhin der Branch `Datenbank` verwendet wird, lautet der Befehl:

```bash
git clone -b Datenbank https://github.com/NJSofficial1/Bergbauprojekt_ReNe_WiSe26-27.git
cd Bergbauprojekt_ReNe_WiSe26-27
```

Im Repository werden die SQL-Dateien für die neue Datenbankstruktur benötigt:

- `einheit.sql`
- `standort.sql`
- `sensor.sql`
- `messgroesse.sql`
- `messwert.sql`

Falls die Dateien in einem Unterordner liegen, muss beim Öffnen der entsprechende Pfad verwendet werden.

## 3. Überblick über die Datenbank

Die neue Datenbank heißt `sensor_monitoring_rev2`. Die bereitgestellten SQL-Dateien erstellen darin fünf Tabellen:

| Tabelle | Aufgabe |
|---|---|
| `einheit` | Enthält die Einheiten, in denen Messgrößen angegeben werden. |
| `messgroesse` | Beschreibt eine Messgröße und verweist auf eine Einheit. |
| `standort` | Enthält die Stammdaten der Messstandorte. |
| `sensor` | Enthält die Stammdaten der Sensoren. Jeder Sensor gehört zu einem Standort. |
| `messwert` | Speichert Messwerte mit Zeitstempel und Zuordnung zu einer Messgröße und einem Sensor. |

### 3.1 Beziehungen zwischen den Tabellen

Die Tabellen sind über Fremdschlüssel miteinander verbunden:

- **`standort` → `sensor`:** Ein Standort kann mehreren Sensoren zugeordnet sein. Jeder Sensor verweist über `standort_id` auf einen Standort.
- **`einheit` → `messgroesse`:** Eine Einheit kann von Messgrößen verwendet werden. Die Zuordnung erfolgt über `EinheitID` in `messgroesse`.
- **`messgroesse` → `messwert`:** Eine Messgröße kann in mehreren Messwertdatensätzen verwendet werden. Die Zuordnung erfolgt über `MessgroesseID`.
- **`sensor` → `messwert`:** Ein Sensor kann mehrere Messwerte liefern. Die Zuordnung erfolgt über `sensor_ID`.

Vereinfacht ergibt sich folgende Struktur:

```text
standort
   |
   | 1:n
   v
sensor ------------------+
                         |
                         | 1:n
                         v
                      messwert
                         ^
                         | n:1
                         |
einheit                  |
   |                     |
   | 1:n                 |
   v                     |
messgroesse -------------+
```
![Datenbankstruktur in DataGrip](images/img.png)

Jeder Datensatz in `messwert` verweist somit auf einen Sensor und eine Messgröße. Über die Messgröße ist außerdem die zugehörige Einheit erreichbar.

### 3.2 Aufbau der Tabellen

Die folgenden Angaben entsprechen den bereitgestellten SQL-Definitionen.

#### `einheit`

| Spalte | Datentyp | Bedeutung |
|---|---|---|
| `EinheitsID` | `INT`, AUTO_INCREMENT | Primärschlüssel |
| `einheit` | `VARCHAR(100)` | Bezeichnung der Einheit |

#### `messgroesse`

| Spalte | Datentyp | Bedeutung |
|---|---|---|
| `MessgroesseID` | `INT`, AUTO_INCREMENT | Primärschlüssel |
| `EinheitID` | `INT`, NULL erlaubt | Fremdschlüssel auf `einheit.EinheitsID` |

#### `standort`

| Spalte | Datentyp | Bedeutung |
|---|---|---|
| `standort_id` | `INT`, AUTO_INCREMENT | Primärschlüssel |
| `standort_name` | `VARCHAR(100)` | Name des Standorts |
| `beschreibung` | `VARCHAR(100)` | Beschreibung des Standorts |
| `erstellt_am` | `TIMESTAMP` | Erstellungszeitpunkt |

#### `sensor`

| Spalte | Datentyp | Bedeutung |
|---|---|---|
| `sensor_id` | `INT`, AUTO_INCREMENT | Primärschlüssel |
| `standort_id` | `INT`, NOT NULL, DEFAULT 1 | Fremdschlüssel auf `standort.standort_id` |
| `bezeichnung` | `VARCHAR(100)`, NOT NULL | Bezeichnung des Sensors |
| `hersteller` | `VARCHAR(100)` | Hersteller |
| `sensortyp` | `VARCHAR(100)` | Sensortyp |
| `beschreibung` | `VARCHAR(100)` | Beschreibung des Sensors |
| `erstellt_am` | `TIMESTAMP` | Erstellungszeitpunkt |

#### `messwert`

| Spalte | Datentyp | Bedeutung |
|---|---|---|
| `MesswertID` | `INT`, AUTO_INCREMENT | Primärschlüssel |
| `MessgroesseID` | `INT`, NULL erlaubt | Fremdschlüssel auf `messgroesse.MessgroesseID` |
| `wert` | `VARCHAR(100)` | Gespeicherter Messwert |
| `Zeit` | `DATETIME` | Zeitpunkt der Messung |
| `sensor_ID` | `INT`, NULL erlaubt | Fremdschlüssel auf `sensor.sensor_id` |

> **Wichtig:** Die Spalte `wert` ist laut SQL-Definition als `VARCHAR(100)` angelegt. Messwerte werden daher in dieser Struktur zunächst als Text gespeichert, nicht als numerischer Datentyp.

### 3.3 Datenbankdiagramm

Ein Datenbankdiagramm kann nach dem Anlegen der Tabellen direkt in DataGrip oder MySQL Workbench erstellt beziehungsweise angezeigt werden. Es sollte die fünf Tabellen und die oben beschriebenen Fremdschlüsselbeziehungen enthalten.

## 4. SQL-Dateien in der richtigen Reihenfolge ausführen

Die bereitgestellten Dateien enthalten jeweils eine `CREATE TABLE`-Anweisung. Sie legen die Tabellen an, erstellen aber nicht selbst die Datenbank.

### Schritt 1: Datenbank anlegen

Zuerst muss das Schema erstellt werden:

```sql
CREATE DATABASE sensor_monitoring_rev2;
```

Anschließend auswählen:

```sql
USE sensor_monitoring_rev2;
```

Die Tabellen-Definitionen verwenden den vollständigen Schema-Namen `sensor_monitoring_rev2`. Deshalb muss diese Datenbank vorhanden sein, bevor die Dateien ausgeführt werden.

### Schritt 2: Tabellen erstellen

Die SQL-Dateien müssen in dieser Reihenfolge ausgeführt werden:

| Reihenfolge | SQL-Datei | Grund |
|---:|---|---|
| 1 | `einheit.sql` | Wird von `messgroesse` referenziert. |
| 2 | `standort.sql` | Wird von `sensor` referenziert. |
| 3 | `sensor.sql` | Wird von `messwert` referenziert. |
| 4 | `messgroesse.sql` | Wird von `messwert` referenziert. |
| 5 | `messwert.sql` | Verweist auf `sensor` und `messgroesse`. |

Die Reihenfolge ist wichtig, weil MySQL die Fremdschlüssel nur auf bereits vorhandene Tabellen setzen kann.

> **Hinweis:** Die SQL-Dateien enthalten keine Beispieldatensätze. Nach dem Erstellen der Tabellen ist die Datenbankstruktur vorhanden, aber die Tabellen sind zunächst leer.

---

## 5. Variante A – Einrichtung mit DataGrip

### Schritt 1: MySQL Server starten

Stelle sicher, dass der lokale MySQL Server installiert ist und läuft. Je nach Betriebssystem kann der Server beispielsweise über die Diensteverwaltung gestartet beziehungsweise überprüft werden.

Die Standard-Verbindungsdaten lauten:

| Einstellung | Wert |
|---|---|
| Host | `localhost` |
| Port | `3306` |
| Benutzer | Dein bei der MySQL-Installation angelegter Benutzer |
| Passwort | Dein bei der MySQL-Installation festgelegtes Passwort |

Wenn bei der Installation andere Werte gewählt wurden, müssen diese stattdessen verwendet werden.

### Schritt 2: MySQL-Datenquelle in DataGrip anlegen

1. DataGrip öffnen.
2. Im Bereich **Database Explorer** auf `+` klicken.
3. **Data Source → MySQL** auswählen.
4. Die Verbindungsdaten aus der Tabelle oben eintragen.
5. Falls DataGrip zum Herunterladen des MySQL-Treibers auffordert, den Download bestätigen.
6. Auf **Test Connection** klicken.

Ist der Verbindungstest erfolgreich, kann die Datenquelle mit **OK** gespeichert werden.

### Schritt 3: Datenbank erstellen

1. Eine SQL-Konsole für die lokale MySQL-Verbindung öffnen.
2. Folgende Befehle ausführen:

```sql
CREATE DATABASE sensor_monitoring_rev2;
USE sensor_monitoring_rev2;
```

Falls die Datenbank bereits existiert, muss sie nicht erneut erstellt werden. In diesem Fall genügt `USE sensor_monitoring_rev2;`.

### Schritt 4: SQL-Dateien ausführen

1. Die Datei `einheit.sql` aus dem Repository in DataGrip öffnen.
2. Prüfen, ob die richtige MySQL-Datenquelle ausgewählt ist.
3. Die Datei vollständig ausführen.
4. Den Vorgang für `standort.sql`, `sensor.sql`, `messgroesse.sql` und `messwert.sql` in der angegebenen Reihenfolge wiederholen.
5. Nach jeder Ausführung das Ausgabefenster auf Fehlermeldungen prüfen.

### Schritt 5: Datenbank aktualisieren

1. Zum **Database Explorer** zurückkehren.
2. Die MySQL-Verbindung aktualisieren beziehungsweise synchronisieren.
3. Das Schema `sensor_monitoring_rev2` aufklappen.
4. Den Bereich **Tables** öffnen.

Nun sollten die Tabellen `einheit`, `messgroesse`, `standort`, `sensor` und `messwert` angezeigt werden.

---

## 6. Variante B – Einrichtung mit MySQL Workbench

### Schritt 1: MySQL Workbench öffnen und Verbindung anlegen

1. MySQL Workbench starten.
2. Auf der Startseite im Bereich **MySQL Connections** auf das `+`-Symbol klicken.
3. Eine neue Verbindung konfigurieren.

Beispielkonfiguration:

| Einstellung | Wert |
|---|---|
| Connection Name | `Bergbauprojekt Local` |
| Connection Method | `Standard (TCP/IP)` |
| Hostname | `127.0.0.1` |
| Port | `3306` |
| Username | Dein MySQL-Benutzer |

Das Passwort kann über **Store in Vault** gespeichert oder beim Verbindungsaufbau eingegeben werden.

Mit **Test Connection** die Verbindung prüfen. Bei erfolgreichem Test die Verbindung speichern und öffnen.

### Schritt 2: Datenbank erstellen

1. Einen neuen SQL-Tab öffnen.
2. Folgende Befehle ausführen:

```sql
CREATE DATABASE sensor_monitoring_rev2;
USE sensor_monitoring_rev2;
```

Falls die Datenbank bereits existiert, genügt der zweite Befehl.

### Schritt 3: SQL-Dateien ausführen

1. Über **File → Open SQL Script** die Datei `einheit.sql` öffnen.
2. Prüfen, ob die Verbindung zum lokalen MySQL Server aktiv ist.
3. Die Datei vollständig ausführen (Blitz-Symbol beziehungsweise **Execute**).
4. Die Ausführung auf Fehlermeldungen prüfen.
5. Die übrigen Dateien einzeln und in dieser Reihenfolge ausführen:
   - `standort.sql`
   - `sensor.sql`
   - `messgroesse.sql`
   - `messwert.sql`

### Schritt 4: Schema und Tabellen anzeigen

1. Links im Bereich **Navigator → Schemas** die Schemaliste aktualisieren.
2. Das Schema `sensor_monitoring_rev2` suchen.
3. Das Schema aufklappen.
4. Unter **Tables** sollten die fünf Tabellen sichtbar sein.

Damit ist die grundlegende Datenbankstruktur in MySQL Workbench eingerichtet.

---

## 7. Daten eintragen und Messwerte abfragen

Die bereitgestellten SQL-Dateien erstellen ausschließlich die Tabellenstruktur. Sie enthalten keine konkreten Messdaten oder CSV-Importanweisungen.

### 7.1 Zusammenhang beim Eintragen von Daten

Damit ein Messwert korrekt zugeordnet werden kann, müssen die referenzierten Stammdaten bereits existieren:

1. Eine Einheit in `einheit` eintragen.
2. Eine Messgröße in `messgroesse` anlegen und der Einheit zuordnen.
3. Einen Standort in `standort` anlegen.
4. Einen Sensor in `sensor` anlegen und einem Standort zuordnen.
5. Den Messwert in `messwert` speichern und sowohl Sensor als auch Messgröße referenzieren.

Die IDs der Datensätze werden durch `AUTO_INCREMENT` automatisch vergeben.

### 7.2 Beispiel: Verknüpfte Daten anzeigen

Die folgende Abfrage verbindet Messwerte mit dem zugehörigen Sensor, Standort, der Messgröße und der Einheit:

```sql
SELECT
    mw.MesswertID,
    mw.wert,
    mw.Zeit,
    s.bezeichnung AS Sensor,
    st.standort_name AS Standort,
    mg.MessgroesseID,
    e.einheit AS Einheit
FROM messwert mw
LEFT JOIN sensor s
    ON mw.sensor_ID = s.sensor_id
LEFT JOIN standort st
    ON s.standort_id = st.standort_id
LEFT JOIN messgroesse mg
    ON mw.MessgroesseID = mg.MessgroesseID
LEFT JOIN einheit e
    ON mg.EinheitID = e.EinheitsID;
```

Durch die `LEFT JOIN`-Verknüpfungen werden auch Messwertdatensätze angezeigt, bei denen optionale Fremdschlüssel noch keinen Wert enthalten.

---

## 8. Einrichtung überprüfen

Nach dem Ausführen der SQL-Dateien kann die Einrichtung mit folgenden SQL-Befehlen überprüft werden. Die Befehle können sowohl in DataGrip als auch in MySQL Workbench ausgeführt werden.

### Vorhandene Datenbanken anzeigen

```sql
SHOW DATABASES;
```

In der Ausgabe sollte `sensor_monitoring_rev2` erscheinen.

### Datenbank auswählen

```sql
USE sensor_monitoring_rev2;
```

### Tabellen anzeigen

```sql
SHOW TABLES;
```

Erwartet werden:

```text
einheit
messgroesse
messwert
sensor
standort
```

### Tabellenstruktur anzeigen

Beispielsweise:

```sql
DESCRIBE einheit;
DESCRIBE messgroesse;
DESCRIBE standort;
DESCRIBE sensor;
DESCRIBE messwert;
```

### Fremdschlüssel überprüfen

Die Fremdschlüssel können über folgende Abfrage angezeigt werden:

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'sensor_monitoring_rev2'
  AND REFERENCED_TABLE_NAME IS NOT NULL;
```

### Tabelleninhalte anzeigen

```sql
SELECT * FROM einheit;
SELECT * FROM messgroesse;
SELECT * FROM standort;
SELECT * FROM sensor;
SELECT * FROM messwert;
```

Da die bereitgestellten SQL-Dateien keine Beispieldaten einfügen, können die Tabellen nach der Einrichtung zunächst leer sein.

Wenn alle fünf Tabellen vorhanden sind und die Fremdschlüssel angezeigt werden, wurde die grundlegende Datenbankstruktur erfolgreich eingerichtet.

---

## 9. Fehlerbehebung

### Verbindung zum MySQL Server nicht möglich

**Mögliche Ursachen:**
- Der MySQL Server läuft nicht.
- Hostname oder Port sind falsch.
- Der Server verwendet einen anderen Port als `3306`.

**Lösung:**
- Prüfen, ob der MySQL-Dienst gestartet ist.
- Hostname und Port in der Verbindung kontrollieren.
- Den Verbindungstest in DataGrip beziehungsweise Workbench erneut ausführen.

### Zugriff verweigert („Access denied“)

**Mögliche Ursache:** Benutzername oder Passwort sind falsch oder der Benutzer besitzt nicht die erforderlichen Rechte.

**Lösung:**
- Zugangsdaten kontrollieren.
- Prüfen, ob der Benutzer sich lokal am MySQL Server anmelden und Datenbanken erstellen darf.

### Datenbank `sensor_monitoring_rev2` wird nicht angezeigt

**Mögliche Ursache:** Die Datenbank wurde nicht erstellt oder das Schema wurde in einer anderen Verbindung angelegt.

**Lösung:**
- `SHOW DATABASES;` ausführen.
- Prüfen, ob `CREATE DATABASE sensor_monitoring_rev2;` erfolgreich ausgeführt wurde.
- Sicherstellen, dass die richtige lokale MySQL-Verbindung ausgewählt ist.
- Die Schema-/Datenbankliste aktualisieren.

### Fehler beim Erstellen einer Tabelle wegen eines Fremdschlüssels

**Mögliche Ursache:** Eine Tabelle wurde vor der Tabelle erstellt, auf die sie verweist.

**Lösung:**
- Die SQL-Dateien in der vorgegebenen Reihenfolge ausführen.
- Prüfen, ob die referenzierte Tabelle bereits existiert.
- Prüfen, ob die Datenbank `sensor_monitoring_rev2` angelegt wurde.

### Tabelle ist bereits vorhanden

**Mögliche Ursache:** Die entsprechende SQL-Datei wurde bereits ausgeführt.

**Lösung:**
- Mit `SHOW TABLES;` prüfen, ob die Tabelle bereits existiert.
- Eine bereits korrekt angelegte Tabelle muss nicht erneut erstellt werden.
- Eine Tabelle nicht unüberlegt löschen, da dabei gespeicherte Daten verloren gehen können.

### Sensor kann nicht angelegt werden

**Mögliche Ursache:** `sensor.standort_id` ist als `NOT NULL` definiert und verweist auf `standort.standort_id`.

**Lösung:**
- Zuerst einen gültigen Standort in `standort` anlegen.
- Beim Einfügen des Sensors eine vorhandene `standort_id` verwenden.
- Beachten, dass der Standardwert `1` nur funktioniert, wenn ein Standort mit der ID `1` existiert.

### Messwert kann nicht angelegt werden

**Mögliche Ursache:** Die angegebene `sensor_ID` oder `MessgroesseID` verweist auf keinen vorhandenen Datensatz.

**Lösung:**
- Prüfen, ob der Sensor bereits in `sensor` existiert.
- Prüfen, ob die Messgröße bereits in `messgroesse` existiert.
- Sicherstellen, dass die verwendeten IDs korrekt sind.

---

## Zusammenfassung

Die lokale Datenbank wird in wenigen Schritten eingerichtet:

1. MySQL Server installieren und starten.
2. Repository mit Git herunterladen.
3. Mit DataGrip oder MySQL Workbench eine Verbindung zum lokalen MySQL Server herstellen.
4. Die Datenbank `sensor_monitoring_rev2` erstellen.
5. Die SQL-Dateien in der richtigen Reihenfolge ausführen:
   - `einheit.sql`
   - `standort.sql`
   - `sensor.sql`
   - `messgroesse.sql`
   - `messwert.sql`
6. Prüfen, ob alle fünf Tabellen und ihre Fremdschlüssel angelegt wurden.
7. Stammdaten und anschließend Messwerte eintragen.

Nach diesen Schritten steht die neue Datenbankstruktur lokal zur Verfügung.
