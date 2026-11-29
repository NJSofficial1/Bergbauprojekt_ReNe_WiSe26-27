create table if not exists standorte
(
    standort_id  int unsigned auto_increment
        primary key,
    name         varchar(150)                          not null,
    beschreibung varchar(500)                          null,
    erstellt_am  timestamp default current_timestamp() not null,
    constraint uq_standorte_name
        unique (name)
)
    engine = InnoDB
    auto_increment = 3;

