create database banking;
use banking;
create table transactions(
transaction_id int primary key,
customer_name varchar(50),
account_type varchar(50),
transaction_type varchar(20),
amount decimal(10.2),
tansaction_date date,
branch varchar(30));
INSERT INTO transactions
(transaction_id, customer_name, account_type, transaction_type, amount, tansaction_date, branch)
VALUES
(101, 'Arun Kumar', 'Savings', 'Deposit', 15000.00, '2026-12-01', 'Chennai'),

(102, 'Priya Sharma', 'Current', 'Withdrawal', 5000.00, '2026-12-02', 'Coimbatore'),

(103, 'Rahul Verma', 'Savings', 'Deposit', 25000.00, '2026-12-03', 'Madurai'),

(104, 'Sneha Reddy', 'Current', 'Transfer', 12000.00, '2026-12-04', 'Salem'),

(105, 'Karthik Raj', 'Savings', 'Withdrawal', 8000.00, '2026-12-05', 'Trichy'),

(106, 'Meena Devi', 'Savings', 'Deposit', 18000.00, '2026-12-06', 'Vellore');
select upper(customer_name) from transactions;
select month(tansaction_date) from transactions;
select*from transactions where amount >10000;
select branch,sum(amount)as total_amount from transactions group by branch;
select branch, avg(amount)as average_amount from transactions group by branch having avg(amount)>15000;
select transaction_type,count(*)as total_transations from transactions  group by transaction_type;
select branch,sum(amount)as total_amount from transactions group by branch order by total_amount desc limit 1;
select*from transactions where customer_name like'%n';



