create database collegedb;
use collegedb;
create table departments(
dep_id int,
dept_name varchar(50),
hod_name varchar (50),
location varchar (50)
);
create table students (
student_id int,
student_name varchar (50),
age int,
gender varchar(10),
city varchar(50),
dep_id int,
marks int,
admission_date date
);
INSERT INTO Departments VALUES
(101, 'Computer Science', 'Arun Kumar', 'Block A'),
(102, 'Information Technology', 'Priya', 'Block B'),
(103, 'Electronics', 'Karthik', 'Block C'),
(104, 'Mechanical', 'Ramesh', 'Block D'),
(105, 'Commerce', 'Divya', 'Block E');
INSERT INTO Students VALUES
(1, 'Arun', 21, 'Male', 'Chennai', 101, 92, '2025-06-10'),
(2, 'Priya', 22, 'Female', 'Bangalore', 102, 85, '2025-06-12'),
(3, 'Kavin', 20, 'Male', 'Chennai', 101, 76, '2025-06-15'),
(4, 'Divya', 21, 'Female', 'Madurai', 103, 89, '2025-06-18'),
(5, 'Rahul', 23, 'Male', 'Coimbatore', 104, 65, '2025-06-20'),
(6, 'Sneha', 20, 'Female', 'Chennai', 102, 95, '2025-06-22'),
(7, 'Vijay', 22, 'Male', 'Salem', 105, 55, '2025-06-25'),
(8, 'Meena', 21, 'Female', 'Bangalore', 103, 82, '2025-06-28'),
(9, 'Ajay', 23, 'Male', 'Madurai', 101, 45, '2025-07-01'),
(10, 'Nisha', 20, 'Female', 'Chennai', 105, 88, '2025-07-05');
select*from students;
select student_name, city, marks from students;
select distinct city from students;
select *from students where marks>80;
select *from students where marks between 60 and 90;
select *from students where city in ('chennai','bangalore');
select *from students where student_name like '%a';
select *from students where student_name like '%i%';
select*from students order by marks desc;
select count(*) as total_students from students;
select city, count(*)as total_students from students group by city;
select dep_id, count(*) as total_students from students group by dep_id having count(*)>1;
select upper(student_name)from students;
select students.student_name, departments. dept_name from students inner join departments on students.dep_id=departments.dep_id;

select student_name as student_name, marks as total_marks from students;






















