create table sensor_monitoring_rev2.einheit
(
    EinheitsID int auto_increment
        primary key,
    einheit    varchar(100) null
);

insert into sensor_monitoring_rev2.einheit (EinheitsID, einheit) values (0, '°C');
insert into sensor_monitoring_rev2.einheit (EinheitsID, einheit) values (1, '%');
insert into sensor_monitoring_rev2.einheit (EinheitsID, einheit) values (2, 'm/s');
insert into sensor_monitoring_rev2.einheit (EinheitsID, einheit) values (3, 'm³/s');
insert into sensor_monitoring_rev2.einheit (EinheitsID, einheit) values (4, '°');
insert into sensor_monitoring_rev2.einheit (EinheitsID, einheit) values (5, 'kPa');
insert into sensor_monitoring_rev2.einheit (EinheitsID, einheit) values (6, 'kg/s');
