create database milliy_taomlar;

use milliy_taomlar;

show tables;

create table ovqat(
    id int not null auto_increment primary key,
    taom_nomi varchar(32) not null,
    taom_masaliqlari varchar(90) not null
);

select * from ovqat;

insert into ovqat (taom_nomi,taom_masaliqlari) values
("palov", "guruch, go'sht, sabzi, piyoz, yog'"),
("manti", "un, go'sht, piyoz, dumba yog'i, suv"),
("somsa", "un, margarin, go'sht, piyoz, zira"),
("lag'mon", "un, go'sht, bulg'or qalampiri, pomidor, piyoz, sarimsoq"),
("sho'rva", "go'sht, kartoshka, sabzi, piyoz, pomidor, ko'katlar"),
("chuchvara", "un, qiyma go'sht, piyoz, tuxum, smetana"),
("mastava", "guruch, go'sht, kartoshka, sabzi, piyoz, pomidor"),
("norin", "un, ot go'shti, piyoz, o'simlik yog'i, qora murch"),
("dimlama", "go'sht, kartoshka, karam, sabzi, piyoz, pomidor"),
("xalim", "bug'doy, mol go'shti, yog', piyoz, ziravorlar");

select * from ovqat;
select * from ovqat where taom_nomi like "%a";
select * from ovqat where taom_masaliqlari like 'guruch%';