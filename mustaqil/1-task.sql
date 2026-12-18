use n242;

create table sales_basic (
    -> id int primary key auto_increment,
    -> product varchar(30),
    -> quantity int,
    -> price int);

insert into sales_basic(product, quantity, price) values
    -> ("Apple", 5, 3000),
    -> ("Apple", 2, 3000),
    -> ("Banana", 10, 2000),
    -> ("Banana", 3, 2000),
    -> ("Orange", 7, 2500),
    -> ("Orange", 4, 2500);

select * from sales_basic;
select product, sum(quantity) from sales_basic group by product;
select product, count(*) from sales_basic group by product;
select product, avg(price) from sales_basic group by product;
select * from sales_basic where quantity > 5;
select product, sum(quantity) from sales_basic group by product having sum(quantity) > 6;