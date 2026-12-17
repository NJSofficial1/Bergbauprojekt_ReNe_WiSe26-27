create table sensor_monitoring_rev2.messwert
(
    MesswertID    int auto_increment
        primary key,
    MessgroesseID int          null,
    wert          varchar(100) null,
    Zeit          datetime     null,
    sensor_ID     int          null,
    constraint Messgroesse_FK
        foreign key (MessgroesseID) references sensor_monitoring_rev2.messgroesse (MessgroesseID),
    constraint sensor_FK
        foreign key (sensor_ID) references sensor_monitoring_rev2.sensor (sensor_id)
);

