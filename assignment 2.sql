use companydb;
create table employee (employee_id int primary key, 
employee_name varchar(100) not null,
 salary decimal(10.2) check (salary>0),
 age int check (age>=18),
 department varchar (100) default 'not assigned', city varchar (100), joining_date date );
 drop table employee;
 insert into employee (employee_id,employee_name,salary,age,department,city,joining_date)
 values (1,'sameer',10000,23,'rrd','chennai','2024-08-11'),
 (106, 'Surya', 55000.00, 32, 'IT', 'Trichy', '2019-11-25'),
(107, 'Meena', 40000.00, 27, 'HR', 'Chennai', '2022-08-18'),
(108, 'Prakash', 47000.00, 29, 'Finance', 'Erode', '2021-12-05'),
(109, 'Anitha', 39000.00, 23, 'Marketing', 'Tirunelveli', '2023-04-14'),
(110, 'Saravanan', 60000.00, 35, 'IT', 'Chennai', '2018-06-30');
update employee set salary=40000 where employee_id=2;
delete from employee where employee_id =1;
select *from employee;
select *from employee where salary>30000;
select * from employee where city ='chennai' and department ='it';
select *from employee order by salary desc;
select count(department) from employee;
select max(salary) from employee;
select min(salary) from employee;
select *from employee where salary >35000;
select department,salary from employee where salary > 35000;
select *from employee order by salary desc;




 
 
 