create database komputerlar;

use komputerlar;

show tables;

create table baza (
    brand varchar(30) not null,
    model varchar(30) not null,
    cpu varchar(30) not null,
    frequency decimal(3,1) not null,
    ram int not null,
    os varchar(30) not null,
    price decimal(10,2) not null
);

insert into baza (brand, model, cpu,frequency,ram,os,price) values 
("ASUS", "VivoBook 15", "Intel Core i5-13400", 2.5, 16, "Windows 11", 680.00),
("ASUS", "ROG Strix G16", "Intel Core i7-13700", 2.1, 32, "Windows 11", 1350.00),
("ASUS", "ExpertCenter D5", "AMD Ryzen 5 5600X", 3.7, 16, "Windows 11", 720.00),
("ASUS", "TUF Gaming A15", "AMD Ryzen 7 7700", 3.8, 16, "Windows 11", 1120.00),
("Lenovo", "ThinkPad E14", "Intel Core i5-13400", 2.5, 16, "Windows 11", 790.00),
("Lenovo", "IdeaPad Slim 5", "AMD Ryzen 5 5600X", 3.7, 8, "Windows 11", 590.00),
("Lenovo", "Legion 5 Pro", "Intel Core i7-13700", 2.1, 32, "Windows 11", 1420.00),
("Lenovo", "ThinkCentre M75q", "AMD Ryzen 7 7700", 3.8, 16, "Ubuntu Linux", 840.00),
("HP", "ProBook 450 G10", "Intel Core i5-12400F", 2.5, 16, "Windows 11", 710.00),
("HP", "Pavilion Aero 13", "AMD Ryzen 5 5600X", 3.7, 16, "Windows 11", 670.00),
("HP", "Victus 16", "Intel Core i7-13700", 2.1, 16, "Windows 11", 1180.00),
("HP", "Z2 Tower G9", "Intel Core i5-13400", 2.5, 32, "Windows 11", 1050.00),
("Dell", "Inspiron 15", "Intel Core i5-12400F", 2.5, 8, "Windows 11", 560.00),
("Dell", "Latitude 5440", "Intel Core i5-13400", 2.5, 16, "Windows 11", 890.00),
("Dell", "OptiPlex 7010", "AMD Ryzen 7 7700", 3.8, 16, "Ubuntu Linux", 780.00),
("Dell", "XPS 8960", "Intel Core i7-13700", 2.1, 32, "Windows 11", 1490.00),
("Acer", "Aspire 5", "Intel Core i5-12400F", 2.5, 16, "Windows 11", 610.00),
("Acer", "Nitro 5", "AMD Ryzen 7 7700", 3.8, 16, "Windows 11", 1090.00),
("Acer", "Swift Go 14", "AMD Ryzen 5 5600X", 3.7, 16, "Windows 11", 750.00),
("Acer", "Veriton X", "Intel Core i5-12400F", 2.5, 8, "Windows 11", 540.00);


select * from baza;
select * from baza where price = (select max(price) from baza);
select * from baza where price = (select min(price) from baza);
select frequency from baza where price between 400 and 1000 and cpu like "%intel%"; 
select count(brand) from baza where brand like "%Apple%";
select * from baza where os like "%Windows%" and ram = 8 and brand like "%ASUS%" order by price asc;