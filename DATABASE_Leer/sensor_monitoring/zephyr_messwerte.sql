create table if not exists zephyr_messwerte
(
    messwert_id                          bigint unsigned auto_increment
        primary key,
    sensor_id                            int unsigned default 1 not null,
    systemzeit                           datetime               not null,
    geraetezeit                          datetime               null,
    luftfeuchtigkeit_prozent             decimal(8, 3)          null,
    temperatur_celsius                   decimal(9, 4)          null,
    druck_kilopascal                     decimal(10, 4)         null,
    feuchtkugeltemperatur_celsius        decimal(9, 4)          null,
    feuchtkugel_globethermometer_celsius decimal(9, 4)          null,
    stroemungsgeschwindigkeit_m_s        decimal(12, 5)         null,
    volumenstrom_m3_s                    decimal(14, 6)         null,
    massenstrom_kg_s                     decimal(14, 6)         null,
    luftstrom_hoch_kritisch              tinyint unsigned       null,
    luftstrom_hoch_warnung               tinyint unsigned       null,
    luftstrom_niedrig_warnung            tinyint unsigned       null,
    luftstrom_niedrig_kritisch           tinyint unsigned       null,
    kritischer_alarm                     tinyint unsigned       null,
    warnung                              tinyint unsigned       null,
    sensorausfall                        tinyint unsigned       null,
    sensor_blockiert                     tinyint unsigned       null,
    constraint fk_zephyr_sensoren
        foreign key (sensor_id) references sensoren (sensor_id)
            on update cascade
)
    engine = InnoDB
    auto_increment = 10221;

create index if not exists idx_zephyr_sensor_systemzeit
    on zephyr_messwerte (sensor_id, systemzeit);

create index if not exists idx_zephyr_systemzeit
    on zephyr_messwerte (systemzeit);

(systemzeit);

