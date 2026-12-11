create database shoppingdb;
use shoppingdb;
create table customers(
customer_id int primary key,
customer_name varchar(50),
email varchar(100),
city varchar(50),
phone varchar(15),
registraion_date date
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    total_amount DECIMAL(10,2)
);
CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2)
);
INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai', '9876543210', '2025-01-10'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Bangalore', '9876543211', '2025-02-15'),
(3, 'Rahul Raj', 'rahul@gmail.com', 'Chennai', '9876543212', '2025-03-20'),
(4, 'Sneha Devi', 'sneha@gmail.com', 'Madurai', '9876543213', '2025-04-05'),
(5, 'Karthik S', 'karthik@gmail.com', 'Coimbatore', '9876543214', '2025-05-12'),
(6, 'Meena R', 'meena@gmail.com', 'Chennai', '9876543215', '2025-06-18'),
(7, 'Vijay Kumar', 'vijay@gmail.com', 'Salem', '9876543216', '2025-07-22'),
(8, 'Divya S', 'divya@gmail.com', 'Bangalore', '9876543217', '2025-08-10');
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000, 10),
(102, 'Mouse', 'Accessories', 500, 50),
(103, 'Keyboard', 'Accessories', 1200, 30),
(104, 'Mobile', 'Electronics', 25000, 15),
(105, 'Headphones', 'Electronics', 2000, 25),
(106, 'Chair', 'Furniture', 4500, 12),
(107, 'Table', 'Furniture', 7000, 8),
(108, 'USB Cable', 'Accessories', 300, 100);
INSERT INTO Orders VALUES
(1001, 1, '2025-09-01', 'Delivered', 55500),
(1002, 2, '2025-09-03', 'Pending', 1200),
(1003, 3, '2025-09-05', 'Delivered', 25000),
(1004, 1, '2025-09-10', 'Shipped', 2000),
(1005, 4, '2025-09-12', 'Cancelled', 4500),
(1006, 5, '2025-09-15', 'Delivered', 7000),
(1007, 6, '2025-09-18', 'Pending', 300),
(1008, 2, '2025-09-20', 'Delivered', 55000);
INSERT INTO Order_Items VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 102, 1, 500),
(3, 1002, 103, 1, 1200),
(4, 1003, 104, 1, 25000),
(5, 1004, 105, 1, 2000),
(6, 1005, 106, 1, 4500),
(7, 1006, 107, 1, 7000),
(8, 1007, 108, 1, 300),
(9, 1008, 101, 1, 55000);
SELECT * FROM Customers;
SELECT DISTINCT city FROM Customers;
SELECT * FROM Customers WHERE customer_name LIKE 'A%';
SELECT * FROM Products WHERE price BETWEEN 1000 AND 10000;
SELECT * FROM Products
WHERE price BETWEEN 1000 AND 10000;





