create database movie_db;
create table movie_bookings (booking_id int primary key,
customer_name varchar(50) not null,
movie_name varchar(50) not null,
thearte_name varchar(50)not null,
tickets int,
ticket_price decimal(10.2),
booking_date date);
INSERT INTO movie_bookings
(booking_id, customer_name, movie_name, thearte_name, tickets, ticket_price, booking_date)
VALUES
(1, 'Arun Kumar', 'Leo', 'PVR Cinemas', 2, 180.00, '2026-12-01'),
(2, 'Priya Sharma', 'Jailer', 'INOX', 4, 200.00, '2026-12-02'),
(3, 'Rahul Singh', 'Vikram', 'AGS Cinemas', 3, 220.00, '2026-12-03'),
(4, 'Sneha Patel', 'Master', 'SPI Palazzo', 2, 190.00, '2026-12-04'),
(5, 'Vikram Rao', 'Thunivu', 'Rohini Theatre', 5, 150.00, '2026-12-05'),
(6, 'Anjali Nair', 'Beast', 'Kamala Cinemas', 1, 170.00, '2026-12-06');
select upper(movie_name) from movie_bookings;
select year (booking_date) from movie_bookings;
select movie_name,sum(tickets*ticket_price)as total_revenue from movie_bookings group by movie_name;
select thearte_name,sum(tickets) as total_tickets from movie_bookings group by thearte_name;
select movie_name, sum(tickets)as total_tickets from movie_bookings group by movie_name having sum(tickets)>20;
select thearte_name,sum(tickets*ticket_price)as total_revenue from movie_bookings group by thearte_name order by total_revenue desc limit 1;
select* from movie_bookings where customer_name like '%a%';











