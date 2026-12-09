create database companny;
use companny;
create table employees(emp_id int primary key, emp_name varchar(50) not null,department varchar(30)not null,salary decimal(10,2)check (salary>=0),joining_date date,city varchar (30));
INSERT INTO employees (emp_id, emp_name, department, salary, joining_date, city)
VALUES
(106, 'Suresh Kumar', 'IT', 55000.00, '2024-02-12', 'Chennai'),
(107, 'Anitha Devi', 'HR', 37000.00, '2023-09-18', 'Madurai'),
(108, 'Vijay Raj', 'Finance', 62000.00, '2022-07-25', 'Coimbatore'),
(109, 'Meena K', 'Marketing', 45000.00, '2024-04-10', 'Salem'),
(110, 'Ramesh Babu', 'Operations', 40000.00, '2023-11-15', 'Trichy'),
(111, 'Lavanya S', 'IT', 58000.00, '2022-12-05', 'Erode'),
(112, 'Prakash M', 'Sales', 47000.00, '2024-01-20', 'Vellore'),
(113, 'Keerthana R', 'Finance', 53000.00, '2023-06-30', 'Tirunelveli'),
(114, 'Manoj Kumar', 'HR', 39000.00, '2024-05-08', 'Thoothukudi'),
(115, 'Deepika P', 'Marketing', 48000.00, '2023-10-22', 'Karur');
select upper(emp_name)as employee_name from employees;
select emp_name, year (joining_date)as joining_year from employees;
select *from employees where joining_date>('2023-12-31');
select department, sum(salary)as total_salary from employees group by department;
select department,avg(salary)as average_salary from employees group by department having avg (salary)>40000;
select department,sum(salary)as total_salary from employees group by department order by total_salary desc limit 1;
