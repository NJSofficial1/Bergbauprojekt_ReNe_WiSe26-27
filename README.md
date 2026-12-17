# Bergbauprojekt – Datenbankversionen (Rev1 und Rev2)

In diesem Repository sind zwei Versionen der Datenbankstruktur vorhanden: **Rev1** und **Rev2**.

> **Wichtig: Für die weitere Entwicklung und neue Datenbankeinrichtungen bitte ausschließlich Rev2 verwenden.** Rev1 ist die ältere Datenbankstruktur und wird nur noch aus Kompatibilitäts- beziehungsweise Referenzgründen im Repository behalten.

## Welche Version soll verwendet werden?

| Version | Verwendung | Beschreibung |
|---|---|---|
| **Rev1** | Altbestand | Frühere Datenbankstruktur mit getrennten Messwerttabellen für die einzelnen Sensortypen. |
| **Rev2** | **Aktuelle Version – verwenden** | Überarbeitete, zentralisierte Datenbankstruktur mit einer gemeinsamen Messwerttabelle. |

## Warum Rev2?

In Rev1 werden Messwerte in separaten Tabellen für die jeweiligen Sensortypen gespeichert. Rev2 verwendet stattdessen eine gemeinsame Tabelle `messwert`. Die Messgröße und ihre Einheit werden zusätzlich in eigenen Tabellen verwaltet.

Die Rev2-Datenbank besteht aus diesen fünf Tabellen:

- `standort` – Stammdaten der Messstandorte
- `sensor` – Stammdaten der Sensoren und Zuordnung zu einem Standort
- `einheit` – Einheiten der Messgrößen
- `messgroesse` – Messgrößen und Zuordnung zu einer Einheit
- `messwert` – Messwerte mit Zeitstempel sowie Zuordnung zu Sensor und Messgröße

Das Datenbankschema von Rev2 heißt:

```sql
sensor_monitoring_rev2
```

## Einrichtung: Bitte Rev2 verwenden

Für eine neue lokale Datenbankeinrichtung:

1. MySQL Server starten.
2. Eine Verbindung mit DataGrip oder MySQL Workbench herstellen.
3. Das Schema `sensor_monitoring_rev2` erstellen.
4. Die SQL-Dateien von Rev2 in der vorgesehenen Reihenfolge ausführen:
   1. `einheit.sql`
   2. `standort.sql`
   3. `sensor.sql`
   4. `messgroesse.sql`
   5. `messwert.sql`
5. Anschließend prüfen, ob alle fünf Tabellen angelegt wurden.

Die ausführliche Einrichtungsanleitung für Rev2 befindet sich in der zugehörigen README-Dokumentation.

## Wichtige Hinweise

- **Rev1 und Rev2 nicht miteinander vermischen.** Die SQL-Dateien der beiden Versionen gehören zu unterschiedlichen Datenbankstrukturen.
- Bei einer neuen Installation nicht die Rev1-Skripte ausführen.
- Bestehende Rev1-Datenbanken werden durch das Anlegen von Rev2 nicht automatisch migriert.
- Falls bereits Daten in Rev1 vorhanden sind und weiterverwendet werden sollen, ist dafür eine separate Datenmigration erforderlich.
- Vor Änderungen an bestehenden Datenbanken immer eine Sicherung erstellen.

## Kurzfassung

**Bitte für alle neuen Arbeiten und Datenbankeinrichtungen Rev2 verwenden.** Rev1 ist die ältere Version und dient nur noch als Referenz für bestehende Installationen.
