use companny;
 create table  patients(patient_id int primary key,
patient_name varchar(50),
gender varchar(10),
disease varchar(50),
doctor_name varchar(50),
treatment_cost decimal(10.2),
admission_date date);
INSERT INTO patients
(patient_id, patient_name, gender, disease, doctor_name, treatment_cost, admission_date)
VALUES
(1, 'Arun Kumar', 'Male', 'Fever', 'Dr. Ramesh', 2500.00, '2025-12-01'),
(2, 'Priya Sharma', 'Female', 'Diabetes', 'Dr. Anitha', 12000.50, '2026-12-02'),
(3, 'Rahul Singh', 'Male', 'Asthma', 'Dr. Karthik', 8500.00, '2026-12-03'),
(4, 'Sneha Patel', 'Female', 'Migraine', 'Dr. Meena', 4500.75, '2026-12-04'),
(5, 'Vikram Rao', 'Male', 'Hypertension', 'Dr. Ramesh', 9800.00, '2026-12-05'),
(6, 'Anjali Nair', 'Female', 'Pneumonia', 'Dr. Joseph', 15000.00, '2026-12-06'),
(7, 'Karthik R', 'Male', 'Dengue', 'Dr. Lakshmi', 18000.25, '2026-12-07'),
(8, 'Divya Mehta', 'Female', 'Typhoid', 'Dr. Kumar', 11000.00, '2026-12-08'),
(9, 'Suresh Babu', 'Male', 'Kidney Stone', 'Dr. Anitha', 22000.50, '2026-12-09'),
(10, 'Meena Das', 'Female', 'Arthritis', 'Dr. Joseph', 9500.00, '2026-12-10');
select upper(patient_name)from patients;
select patient_name,month (admission_date)as admission_month,year(admission_date)as admission_year from patients;
describe patients;
drop table patients;s
describe patients;
select *from patients where year (admission_date)=2025;
select patient_name,admission_date from patients;
update patients set admission_date=date_sub(admission_date, interval 1 year);
select disease,sum(treatment_cost)as total_cost from patients group by disease;
select doctor_name,avg(treatment_cost)as average_cost from patients group by doctor_name;
select *from patients where treatment_cost >5000;
select doctor_name,count(patient_id)as total_patients from patients group by doctor_name having count(patient_id)>2;
select max(treatment_cost)as highest_cost,min(treatment_cost)as lowest_cost from patients;