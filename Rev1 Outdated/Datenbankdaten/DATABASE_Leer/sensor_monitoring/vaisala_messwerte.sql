create table if not exists vaisala_messwerte
(
    messwert_id                        bigint unsigned auto_increment
        primary key,
    sensor_id                          int unsigned default 3 not null,
    systemzeit                         datetime               not null,
    geraetezeit                        datetime               null,
    relative_luftfeuchtigkeit_prozent  decimal(9, 4)          null,
    temperatur_celsius                 decimal(9, 4)          null,
    taupunkttemperatur_celsius         decimal(9, 4)          null,
    absolute_luftfeuchtigkeit_g_m3     decimal(12, 5)         null,
    mischungsverhaeltnis_g_kg          decimal(12, 5)         null,
    feuchtkugeltemperatur_celsius      decimal(9, 4)          null,
    wasserkonzentration_ppmv           decimal(14, 5)         null,
    wasserdampfdruck_hpa               decimal(12, 5)         null,
    wasserdampf_saettigungsdruck_hpa   decimal(12, 5)         null,
    enthalpie_kj_kg                    decimal(12, 5)         null,
    wasseraktivitaet                   decimal(10, 5)         null,
    absolute_luftfeuchtigkeit_ntp_g_m3 decimal(12, 5)         null,
    constraint fk_vaisala_sensoren
        foreign key (sensor_id) references sensoren (sensor_id)
            on update cascade
)
    engine = InnoDB
    auto_increment = 19211;

create index if not exists idx_vaisala_sensor_systemzeit
    on vaisala_messwerte (sensor_id, systemzeit);

create index if not exists idx_vaisala_systemzeit
    on vaisala_messwerte (systemzeit);

temzeit);

