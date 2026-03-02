use day1;
create table Product(
pid int,
pname varchar(20),
cost int,
manufacturer_name varchar(30),
manufactured_date date
);
insert into Product values(1,"lux",34,"HUL","2017-12-12");
insert into Product values(2,"locks",1200,"Godrej","2018-01-11");
insert into Product values(3,"soap",1300,"Mug","2000-02-10");
select* from Product 

create table Employee(
eid int primary key,
name varchar(20) not null,
salary int,
bg varchar(10) default "o+ve",
age int check(age between 18 and 60),
email varchar(40) unique
);
insert into Employee values(4,"ravi",36000,"o+ve",48,"ravi@gmail.com");
insert into Employee(eid,name,salary,bg,age) values(8,"suresh",38000,"o+ve",56);
select* from Employee;

CREATE TABLE employee1 (
    eid INT,
    fname VARCHAR(50),
    lname VARCHAR(50),
    age INT,
    salary INT NULL,
    dept VARCHAR(20),
    doj DATE
);
INSERT INTO employee1 (eid, fname, lname, age, salary, dept, doj) VALUES
(1, 'rajeev', 'sukla', 23, 12000, '.net', '2011-10-23'),
(2, 'sowmya', 'kumari', 23, 19000, 'db', '2010-11-13'),
(3, 'kishore', 'kumar', 27, 36000, 'android', '2011-10-16'),
(4, 'abimanyu', 'biswal', 22, NULL, 'android', '2010-02-20'),
(5, 'soni', 'kumar', 24, 21800, '.net', '2009-06-21'),
(6, 'anu', '_singh', 22, 12000, 'db', '2010-10-23'),
(7, '_dinesh', 'moh%anty', 23, 15000, '.net', '2009-08-26'),
(8, 'nishala', '_kumari', 22, 18000, 'db', '2008-07-19'),
(1, 'rajeev', 'sukla', 23, 12000, '.net', '2011-10-23');
select * from employee1 order by lname asc;
select distinct *from employee1;
select distinct fname from employee1;
select salary from employee1 limit3; 


CREATE TABLE patient (
    pid INT,
    fname VARCHAR(50),
    lname VARCHAR(50),
    age INT,
    bg VARCHAR(10)
);
INSERT INTO patient (pid, fname, lname, age, bg) VALUES
(1, 'madhava', 'reddy', 45, 'o+ve'),
(2, 'abhinav', 'bandra', 45, 'o-ve'),
(4, 'hari', 'kiran', 60, 'b-ve'),
(3, 'madhava', 'kiran', 52, 'o+ve'),
(5, 'veena', 'kumari', 42, NULL),
(6, 'k_iran', 'kumar', 39, 'b-ve'),
(2, 'abhinav', 'bandra', 45, 'o-ve'),
(7, 'mahes%h', 'nambootri', 36, 'b+ve'),
(8, 'rahul', 'kumar', 46, 'b-ve'),
(9, 'bharat', 'kumar', 56, 'b-ve');
select *from patient;
select *from employee1;

select age from patient group by age;
select age from patient group by age having age>60;
select bg,count(*)as 'count'from patient group by bg;

select dept from employee1 group by dept;
select max(age) as 'max age',bg from patient group by bg;
select lname,MIN(age) from patient group by bg,lname;
select bg,MAX(age) as 'max age'from patient group by bg having MAX(age)>40;
select p1.* from patient p1 where 3=( select 
count(distinct(p2.pid)) from patient p2 where 
p2.age>p1.age)
