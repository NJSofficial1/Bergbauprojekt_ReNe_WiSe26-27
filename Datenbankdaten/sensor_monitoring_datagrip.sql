-- Sensor-Monitoring-Datenbank fuer MySQL / DataGrip
-- Erstellt Stammdaten und Messwerttabellen. CSV-Messwerte danach per DataGrip importieren.
-- Kompatibel mit MySQL 8.0+ und MariaDB 10.5+ (InnoDB).

CREATE DATABASE IF NOT EXISTS sensor_monitoring
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE sensor_monitoring;
SET NAMES utf8mb4;

-- Standort-Stammdaten
CREATE TABLE IF NOT EXISTS standorte (
  standort_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(150) NOT NULL,
  beschreibung VARCHAR(500) NULL,
  erstellt_am TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (standort_id),
  UNIQUE KEY uq_standorte_name (name)
) ENGINE=InnoDB;

-- Jeder Sensor gehoert genau einem Standort.
CREATE TABLE IF NOT EXISTS sensoren (
  sensor_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  standort_id INT UNSIGNED NOT NULL,
  bezeichnung VARCHAR(150) NOT NULL,
  hersteller VARCHAR(100) NOT NULL,
  sensortyp VARCHAR(100) NOT NULL,
  beschreibung VARCHAR(500) NULL,
  erstellt_am TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (sensor_id),
  UNIQUE KEY uq_sensoren_standort_bezeichnung (standort_id, bezeichnung),
  KEY idx_sensoren_standort (standort_id),
  CONSTRAINT fk_sensoren_standorte
    FOREIGN KEY (standort_id) REFERENCES standorte (standort_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Zephyr: Messwerte und Statusbits
CREATE TABLE IF NOT EXISTS zephyr_messwerte (
  messwert_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  sensor_id INT UNSIGNED DEFAULT 1 NOT NULL,
  systemzeit DATETIME NOT NULL,
  geraetezeit DATETIME NULL,
  luftfeuchtigkeit_prozent DECIMAL(8,3) NULL,
  temperatur_celsius DECIMAL(9,4) NULL,
  druck_kilopascal DECIMAL(10,4) NULL,
  feuchtkugeltemperatur_celsius DECIMAL(9,4) NULL,
  feuchtkugel_globethermometer_celsius DECIMAL(9,4) NULL,
  stroemungsgeschwindigkeit_m_s DECIMAL(12,5) NULL,
  volumenstrom_m3_s DECIMAL(14,6) NULL,
  massenstrom_kg_s DECIMAL(14,6) NULL,
  luftstrom_hoch_kritisch TINYINT UNSIGNED NULL,
  luftstrom_hoch_warnung TINYINT UNSIGNED NULL,
  luftstrom_niedrig_warnung TINYINT UNSIGNED NULL,
  luftstrom_niedrig_kritisch TINYINT UNSIGNED NULL,
  kritischer_alarm TINYINT UNSIGNED NULL,
  warnung TINYINT UNSIGNED NULL,
  sensorausfall TINYINT UNSIGNED NULL,
  sensor_blockiert TINYINT UNSIGNED NULL,
  PRIMARY KEY (messwert_id),
  KEY idx_zephyr_sensor_systemzeit (sensor_id, systemzeit),
  KEY idx_zephyr_systemzeit (systemzeit),
  CONSTRAINT fk_zephyr_sensoren
    FOREIGN KEY (sensor_id) REFERENCES sensoren (sensor_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Accutron: Winkel und Stroemungsgeschwindigkeit
CREATE TABLE IF NOT EXISTS accutron_messwerte (
  messwert_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  sensor_id INT UNSIGNED DEFAULT 2 NOT NULL,
  zeitstempel DATETIME NOT NULL,
  luftstromwinkel_grad DECIMAL(9,4) NULL,
  stroemungsgeschwindigkeit_m_s DECIMAL(12,5) NULL,
  PRIMARY KEY (messwert_id),
  KEY idx_accutron_sensor_zeit (sensor_id, zeitstempel),
  KEY idx_accutron_zeit (zeitstempel),
  CONSTRAINT fk_accutron_sensoren
    FOREIGN KEY (sensor_id) REFERENCES sensoren (sensor_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Vaisala: Feuchte-, Temperatur- und thermodynamische Messwerte
CREATE TABLE IF NOT EXISTS vaisala_messwerte (
  messwert_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  sensor_id INT UNSIGNED DEFAULT 3 NOT NULL,
  systemzeit DATETIME NOT NULL,
  geraetezeit DATETIME NULL,
  relative_luftfeuchtigkeit_prozent DECIMAL(9,4) NULL,
  temperatur_celsius DECIMAL(9,4) NULL,
  taupunkttemperatur_celsius DECIMAL(9,4) NULL,
  absolute_luftfeuchtigkeit_g_m3 DECIMAL(12,5) NULL,
  mischungsverhaeltnis_g_kg DECIMAL(12,5) NULL,
  feuchtkugeltemperatur_celsius DECIMAL(9,4) NULL,
  wasserkonzentration_ppmv DECIMAL(14,5) NULL,
  wasserdampfdruck_hpa DECIMAL(12,5) NULL,
  wasserdampf_saettigungsdruck_hpa DECIMAL(12,5) NULL,
  enthalpie_kj_kg DECIMAL(12,5) NULL,
  wasseraktivitaet DECIMAL(10,5) NULL,
  absolute_luftfeuchtigkeit_ntp_g_m3 DECIMAL(12,5) NULL,
  PRIMARY KEY (messwert_id),
  KEY idx_vaisala_sensor_systemzeit (sensor_id, systemzeit),
  KEY idx_vaisala_systemzeit (systemzeit),
  CONSTRAINT fk_vaisala_sensoren
    FOREIGN KEY (sensor_id) REFERENCES sensoren (sensor_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Stammdaten: ein Beispielstandort und die drei CSV-Sensoren.
-- INSERT IGNORE verhindert doppelte Stammdatensaetze bei erneutem Ausfuehren.
INSERT IGNORE INTO standorte (standort_id, name, beschreibung)
VALUES (1, 'Standort 1', 'Bitte den Beispielnamen durch den tatsaechlichen Standort ersetzen.');

INSERT IGNORE INTO sensoren (sensor_id, standort_id, bezeichnung, hersteller, sensortyp, beschreibung)
VALUES
  (1, 1, 'Zephyr', 'Zephyr', 'Umwelt- und Luftstromsensor', 'Quelle: zephyr_data_2026-01.csv'),
  (2, 1, 'Accutron', 'Accutron', 'Luftstromsensor', 'Quelle: accutron_2026-01.csv'),
  (3, 1, 'Vaisala', 'Vaisala', 'Feuchte- und Temperatursensor', 'Quelle: vaisala_2026_01.csv');

-- HINWEIS ZUM CSV-IMPORT IN DATAGRIP:
-- CSV-Trennzeichen: Semikolon (;), Textbegrenzer: doppelte Anfuehrungszeichen (").
-- Spaltenzuordnung anhand der Kopfzeile. messwert_id NICHT importieren (AUTO_INCREMENT).
-- sensor_id ist in den bereitgestellten CSV-Dateien enthalten und muss importiert werden.
-- Leere Felder als NULL importieren. Dezimaltrennzeichen ist Punkt.
