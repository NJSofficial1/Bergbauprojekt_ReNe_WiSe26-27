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

