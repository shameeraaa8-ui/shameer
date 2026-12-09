use companny;
create table orders (order_id int primary key, customer_name varchar(50),
product_name varchar(50),category varchar(30),quantity int,price decimal(10,2),order_date date);
INSERT INTO orders 
(order_id, customer_name, product_name, category, quantity, price, order_date)
VALUES
(1, 'Arun Kumar', 'Laptop', 'Electronics', 1, 55000.00, '2026-12-01'),
(2, 'Priya Sharma', 'Mobile Phone', 'Electronics', 2, 25000.00, '2026-12-02'),
(3, 'Rahul Verma', 'Office Chair', 'Furniture', 1, 7500.00, '2026-12-03'),
(4, 'Sneha Reddy', 'Mixer Grinder', 'Home Appliances', 1, 4500.00, '2026-12-04'),
(5, 'Vikram Singh', 'LED TV', 'Electronics', 1, 38000.00, '2026-12-05'),
(6, 'Anjali Mehta', 'Dining Table', 'Furniture', 1, 15000.00, '2026-12-06'),
(7, 'Karthik Raj', 'Refrigerator', 'Home Appliances', 1, 28000.00, '2026-12-07'),
(8, 'Divya Nair', 'Headphones', 'Electronics', 3, 2000.00, '2026-12-08'),
(9, 'Suresh Patel', 'Washing Machine', 'Home Appliances', 1, 22000.00, '2026-12-09'),
(10, 'Meera Joshi', 'Bookshelf', 'Furniture', 2, 5000.00, '2026-12-10');
select lower(customer_name) from orders;
select left(product_name,3) from orders;
select order_id,customer_name,(quantity*price)as totoal_amount from orders;
select category,sum(quantity*price)as total_sales from orders group by category;
select category,sum(quantity*price)as total_sales from orders group by category having sum(quantity*price)>50000;
select month(order_date)as order_month,count(order_id)as total_orders from orders group by month (order_date);
select product_name,price from orders order by price desc limit 1;