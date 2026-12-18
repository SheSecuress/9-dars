create database transport_routes_db;

use transport_routes_db;

show tables;

create table routes (
    id int not null auto_increment primary key,
    route_number varchar(10) not null,
    start_point varchar(50) not null,
    end_point varchar(50) not null,
    duration_min int not null,
    distance_km decimal(5,1) not null,
    ticket_price decimal(5,2) not null,
    bus_type varchar(20) not null
);

desc routes;

insert into routes (route_number,start_point,end_point,duration_min,distance_km,ticket_price,bus_type) values 
("A1", "Central Station", "North Park", 30, 15.5, 2.50, "Standard"),
("B2", "East Side", "West End", 45, 25.0, 3.75, "Express"),
("C3", "Downtown", "Airport", 60, 40.0, 5.00, "Luxury"),
("D4", "University", "City Center", 20, 10.0, 1.50, "Standard"),
("E5", "Suburbia", "Industrial Area", 35, 18.0, 2.75, "Express"),
("F6", "Harbor", "Museum District", 50, 30.0, 4.00, "Luxury"),
("G7", "Old Town", "New City", 25, 12.5, 2.00, "Standard"),
("H8", "Tech Park", "Residential Area", 40, 22.0, 3.50, "Shahar"),
("I9", "Sports Complex", "Shopping Mall", 55, 35.0, 4.50, "Luxury"),
("J10", "Hospital", "Library", 15, 8.0, 1.25, "Standard");

select * from routes;
select * from routes order by ticket_price;
select * from routes order by distance_km desc limit 3;
select * from routes where duration_min > 30 and bus_type = "Shahar";
select avg(ticket_price) as ticket_price from routes group by bus_type;