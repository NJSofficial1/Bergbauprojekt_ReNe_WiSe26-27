create table sensor_monitoring_rev2.sensor
(
    sensor_id    int auto_increment
        primary key,
    standort_id  int default 1 not null,
    bezeichnung  varchar(100)  not null,
    hersteller   varchar(100)  null,
    sensortyp    varchar(100)  null,
    beschreibung varchar(100)  null,
    erstellt_am  timestamp     null,
    constraint standort_fk
        foreign key (standort_id) references sensor_monitoring_rev2.standort (standort_id)
)
    comment 'Tabelle fuer sensoren';

insert into sensor_monitoring_rev2.sensor (sensor_id, standort_id, bezeichnung, hersteller, sensortyp, beschreibung, erstellt_am) values (0, 0, 'Zephyr AQS', 'Maestro', 'Umwelt- und Luftstromsensor', 'Quelle: zephyr_data_2026-01.csv', '2026-11-28 22:58:24');
insert into sensor_monitoring_rev2.sensor (sensor_id, standort_id, bezeichnung, hersteller, sensortyp, beschreibung, erstellt_am) values (1, 0, 'SP Ultra', 'Accutron', 'Luftstromsensor', 'Quelle: accutron_2026-01.csv', '2026-11-28 22:58:24');
insert into sensor_monitoring_rev2.sensor (sensor_id, standort_id, bezeichnung, hersteller, sensortyp, beschreibung, erstellt_am) values (2, 0, 'Indigo520', 'Vaisala', 'Feuchte- und Temperatorsensor', 'Quelle: vaisala_2026-01.csv', '2026-11-28 22:58:24');