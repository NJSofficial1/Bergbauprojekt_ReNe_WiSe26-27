create table if not exists sensoren
(
    sensor_id    int unsigned auto_increment
        primary key,
    standort_id  int unsigned                          not null,
    bezeichnung  varchar(150)                          not null,
    hersteller   varchar(100)                          not null,
    sensortyp    varchar(100)                          not null,
    beschreibung varchar(500)                          null,
    erstellt_am  timestamp default current_timestamp() not null,
    constraint uq_sensoren_standort_bezeichnung
        unique (standort_id, bezeichnung),
    constraint fk_sensoren_standorte
        foreign key (standort_id) references standorte (standort_id)
            on update cascade
)
    engine = InnoDB
    auto_increment = 4;

create index if not exists idx_sensoren_standort
    on sensoren (standort_id);



