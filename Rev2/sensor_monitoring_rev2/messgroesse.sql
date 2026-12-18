create table sensor_monitoring_rev2.messgroesse
(
    MessgroesseID int auto_increment
        primary key,
    EinheitID     int null,
    groesse       varchar(100) null, -- wenn ich das richtig verstanden habe, hat dieses Feld gefehlt
    constraint Einheit_FK
        foreign key (EinheitID) references sensor_monitoring_rev2.einheit (EinheitsID)
);

insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (0, 0, 'Trockentemperatur');
insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (1, 0, 'Feuchttemperatur');
insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (2, 1, 'Luftfeuchtigkeit');
insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (3, 4, 'Strömungsrichtung');
insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (4, 5, 'Luftdruck');
insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (5, 2, 'Wettergeschwindigkeit');
insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (6, 3, 'Wettervolumenstrom');
insert into sensor_monitoring_rev2.messgroesse (MessgroesseID, EinheitsID, groesse) values (7, 6, 'Massenstrom');
