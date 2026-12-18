create database mevalar;

use mevalar;

create table meva (
    -> product varchar(30),
    -> price int,
    -> quantity int);

insert into meva (product, price, quantity) values ("Nok",14000, 2),
    -> ("Nok",28000,4),
    -> ("Uzum",10000, 2),
    -> ("Shaftoli",15000, 3),
    -> ("Uzum",20000,4);

select * from meva;
select product as meva_nomi, sum(quantity) as quantity, sum(price) as summa from meva group by product;
