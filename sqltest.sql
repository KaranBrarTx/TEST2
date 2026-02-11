create database newtest;
use newtest;
create table employees(
emp_id int primary key,
e_name char(100),
department char(100));
create table salaries(
emp_id int primary key,
salary int,
foreign key (emp_id) references employees(emp_id)
);
create table performance(
emp_id int,
review_year year,
rating int,
foreign key (emp_id) references employees(emp_id) );


insert into employees values
(1,"Ankit","IT"),
(2,"Priya","IT"),
(3,"Suman","HR"),
(4,"Rakesh","HR");

insert into salaries values
(1,80000),
(2,60000),
(3,50000),
(4,55000);

insert into performance values
(1,2023,4),
(1,2024,5),
(2,2024,3),
(3,2024,4),
(4,2024,2);

-- Q1) 
select e.emp_id,e.e_name,avg(p.rating) as avg_rating
from employees as e join performance as p on e.emp_id=p.emp_id
group by e.emp_id,e.e_name;
 

-- Q2) 
select e.emp_id,e.e_name, e.department,s.salary, avg(p.rating) as avg_rating 
from employees as e join performance as p on e.emp_id=p.emp_id
join salaries as s on e.emp_id=s.emp_id
where p.rating>=4 and salary < (select avg(salary) from salaries as s join employees as e on s.emp_id=e.emp_id group by e.department limit 1)
group by e.emp_id,e.e_name,s.salary;


-- Q3) 
select e.department,e.e_name,avg(p.rating) as avg_rating
from employees as e join performance as p on e.emp_id=p.emp_id

group by e.department,e.e_name
order by e.department desc,avg(p.rating) desc;



 




