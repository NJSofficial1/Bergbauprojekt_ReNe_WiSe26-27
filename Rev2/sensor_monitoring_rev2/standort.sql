create table sensor_monitoring_rev2.standort
(
    standort_id   int auto_increment
        primary key,
    standort_name varchar(100) null,
    beschreibung  varchar(100) null,
    erstellt_am   timestamp    null
);

insert sensor_monitoring_rev2.standort (standort_id, standort_name, beschreibung, erstellt_am) values (0, 'BHMZ', 'Standort BHMZ', '2026-12-18 21:57:23');
insert sensor_monitoring_rev2.standort (standort_id, standort_name, beschreibung, erstellt_am) values (1, 'Querschlag West', 'Standort Querschlag West', '2026-12-18 21:57:23');
insert sensor_monitoring_rev2.standort (standort_id, standort_name, beschreibung, erstellt_am) values (2, 'Richtstrecke Süd', 'Standort Richtstrecke Süd', '2026-12-18 21:57:23');
insert sensor_monitoring_rev2.standort (standort_id, standort_name, beschreibung, erstellt_am) values (3, 'HGL', 'Standort HGL', '2026-12-18 21:57:23');
