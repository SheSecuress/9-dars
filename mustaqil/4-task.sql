use n242;

create table income_stats (
    -> id int primary key auto_increment,
    -> employee varchar(50),
    -> department varchar(50),
    -> salary int );

insert into income_stats (employee, department, salary) values
    -> ("Ali", "IT", 1200),
    -> ("Vali", "IT", 1500),
    -> ("Ulugbek", "IT", 1100),
    -> ("Madina", "HR", 800),
    -> ("Gulnoza", "HR", 900),
    -> ("Sardor", "Finance", 1600);

select department, max(salary) from income_stats group by department;
SELECT department, AVG(salary) FROM income_stats GROUP BY department HAVING AVG(salary) > 1000;
select * from income_stats where department = 'IT';
select department, count(*) from income_stats group by department;
select sum(salary) from income_stats where department = 'HR';