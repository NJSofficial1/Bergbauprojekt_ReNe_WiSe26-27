create table if not exists accutron_messwerte
(
    messwert_id                   bigint unsigned auto_increment
        primary key,
    sensor_id                     int unsigned default 2 not null,
    zeitstempel                   datetime               not null,
    luftstromwinkel_grad          decimal(9, 4)          null,
    stroemungsgeschwindigkeit_m_s decimal(12, 5)         null,
    constraint fk_accutron_sensoren
        foreign key (sensor_id) references sensoren (sensor_id)
            on update cascade
)
    engine = InnoDB
    auto_increment = 35071;

create index if not exists idx_accutron_sensor_zeit
    on accutron_messwerte (sensor_id, zeitstempel);

create index if not exists idx_accutron_zeit
    on accutron_messwerte (zeitstempel);


