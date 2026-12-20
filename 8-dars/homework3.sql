create database universitet;

use universitet;

show tables;

create table talaba (
    id int not null auto_increment primary key,
    talaba_ismi varchar(32) not null,
    talaba_kursi int not null,
    talaba_stipendiyasi decimal(10,2) not null
);

insert into talaba (talaba_ismi,talaba_kursi,talaba_stipendiyasi) values
("Aliyev Sardor", 1, 517880.00),
("Karimova Madina", 2, 621456.00),
("Toshmatov Javohir", 3, 517880.00),
("Rustamova Vasila", 4, 725032.00),
("Qodirov Bekzod", 2, 517880.00),
("Xolmatova Sevara", 1, 621456.00),
("Nazarov Azizbek", 3, 725032.00),
("Saidova Mohina", 4, 517880.00),
("Abdullayev Doniyor", 2, 621456.00),
("Yusupova Dilafruz", 3, 517880.00);

select * from talaba;
update talaba set talaba_kursi = talaba_kursi + 1;
delete from talaba where talaba_kursi > 4;
select talaba_kursi, count(*) as talaba_soni from talaba group by talaba_kursi;