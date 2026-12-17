create table sensor_monitoring_rev2.standort
(
    standort_id   int auto_increment
        primary key,
    standort_name varchar(100) null,
    beschreibung  varchar(100) null,
    erstellt_am   timestamp    null
);

