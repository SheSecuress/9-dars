use n242;

create table transactions (
    -> id int primary key auto_increment,
    -> user_name varchar(50),
    -> category varchar(50),
    -> amount int);

insert into transactions ( user_name, category, amount) values
    -> ("Aziz", "Food", 50),
    -> ("Aziz", "Food", 30),
    -> ("Aziz", "Tech", 400),
    -> ("Dilshod", "Food", 20),
    -> ("Dilshod", "Travel", 200),
    -> ("Shoxrux", "Tech", 900);

select user_name, sum(amount) from transactions group by user_name;
select * from transactions where category = 'Tech';
select user_name, max(amount) from transactions group by user_name;
select user_name, sum(amount) from transactions group by user_name having sum(amount) > 300;
select user_name, count(distinct category) from transactions group by user_name having count( distinct category) >= 2;