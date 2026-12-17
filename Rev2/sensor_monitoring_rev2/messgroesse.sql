create table sensor_monitoring_rev2.messgroesse
(
    MessgroesseID int auto_increment
        primary key,
    EinheitID     int null,
    constraint Einheit_FK
        foreign key (EinheitID) references sensor_monitoring_rev2.einheit (EinheitsID)
);

