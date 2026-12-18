use n242;

create table orders (
    -> id int primary key auto_increment,
    -> product varchar(50),
    -> order_year int,
    -> price int );


insert into orders(product, order_year, price) values
    -> ("Laptop", 2023, 1200),
    -> ("Laptop", 2023, 950),
    -> ("Laptop", 2024, 1500),
    -> ("Phone", 2023, 800),
    -> ("Phone", 2024, 900),
    -> ("Tablet", 2024, 600);

select order_year, count(*) from orders group by order_year;
select product, avg(price) from orders group by product;
select * from orders where order_year = 2023;
select product, sum(price) from orders group by product having sum(price) > 2000;
select product, order_year, sum(price) from orders group by product, order_year;