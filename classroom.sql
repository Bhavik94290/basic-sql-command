create database temp1;

CREATE DATABASE temp2;

create database college;

drop database temp1;
drop database temp2;

USE college;

create table student (
    id int primary key,
    name varchar(50),
    age int not null
);

insert into student values(1,"bhavik",26);
insert into student values(2,"brohit",26);
insert into student values(3,"virat",26);
insert into student values(4,"jigar",26);
insert into student values(5,"jay",26);

select * from student;

show databases;
show tables;

create database bhavikpvtltd;

use bhavikpvtltd;

create table employee(
  id int primary key ,
  name varchar(50),
  salary int not null
);

insert into employee 
(id,name,salary)
values
(1,"adam",25000),
(2,"bob",30000),
(3,"casey",40000);

select * from employee;

use college;

drop database college;

show databases;

create database college;
use college;

CREATE TABLE student (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

INSERT INTO student
(rollno, name, marks, grade, city)
VALUES
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "A", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Delhi");

select name, marks from student;

select * from student;

select distinct city from student;

select * from student where marks > 80;

select * from student where city = "Mumbai";

select * 
from student 
where marks > 80 and city = "Mumbai";

select * 
from student 
where marks > 80 or city = "Mumbai";

select * 
from student 
where marks between 80 and 90;

use college;

select * 
from student 
where city in ("Delhi", "Mumbai");

select * 
from student 
where city not in ("Delhi", "Mumbai");

select * 
from student
limit 3;

select *
from student
order by city asc;

select *
from student
order by marks asc;

select *
from student
order by name asc;

-- Aggregate Functions
select marks
from student;

select max(marks)
from student;

select min(marks)
from student;

select avg(marks)
from student;

select count(rollno)
from student;

-- Group By Clause
select city, count(rollno)
from student
group by city;

select city, avg(marks)
from student
group by city;

-- practice que
-- Write the Query to find avg marks in each city in ascending order.
select city, avg(marks)
from student
group by city order by city asc;

-- practice que

create database shop;
use shop;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer VARCHAR(50),
    mode VARCHAR(50),
    city VARCHAR(20)
);

INSERT INTO customer
(customer_id, customer, mode, city)
VALUES
(101, "Olivia Barrett", "Netbanking", "Portland"),
(102, "Ethan Sinclair", "Credit Card", "Miami"),
(103, "Maya Hernandez", "Credit Card", "Seattle"),
(104, "Liam Donovan", "Netbanking", "Denver"),
(105, "Sophia Nguyen", "Credit Card", "New Orleans"),
(106, "Caleb Foster", "Debit Card", "Minneapolis"),
(107, "Ava Patel", "Debit Card", "Phoenix"),
(108, "Lucas Carter", "Netbanking", "Boston"),
(109, "Isabella Martinez", "Netbanking", "Nashville"),
(110, "Jackson Brooks", "Credit Card", "Boston");

select * from customer;

select mode, count(mode)
from customer
group by mode;

use college;

select grade, count(rollno)
from student
group by grade
order by grade;

select city , count(rollno)
from student
group by city
having max(marks) > 90;

-- General Order
-- SELECT column(s)
-- FROM table_name
-- WHERE condition
-- GROUP BY column(s)
-- HAVING condition
-- ORDER BY column(s) ASC;

-- table related Query
set sql_safe_updates = 0;

update student 
set grade = "O"
where grade = "A";

select * from student;

update student 
set marks = 97
where rollno = 104;

select * from student;

update student 
set grade = "B"
where marks between 80 and 90; 

select * from student;

-- Delete query 
delete from student
where marks < 33;

select * from student;