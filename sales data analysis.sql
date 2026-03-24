-- sales data analysis


create database sales_customers_analysis;

use sales_customers_analysis;

create table customers (
    customer_id int,
    name varchar(50),
    city varchar(50)
);

insert into customers values
(1, 'Shivang Chavan', 'Pune'),
(2, 'Rahul Sharma', 'Mumbai'),
(3, 'Priya Patil', 'Pune'),
(4, 'Amit Joshi', 'Delhi'),
(5, 'Neha Singh', 'Bangalore'),
(6, 'Raj Mehta', 'Mumbai');

select * from
customers;


create table orders (
    order_id int,
    customer_id int,
    order_date date,
    product varchar(50),
    amount int
);


insert into orders values
(101, 1, '2023-01-10', 'Laptop', 60000),
(102, 2, '2023-01-15', 'Mobile', 20000),
(103, 1, '2023-02-20', 'Headphones', 2000),
(104, 3, '2023-02-25', 'Laptop', 55000),
(105, 4, '2023-03-05', 'Tablet', 15000),
(106, 2, '2023-03-15', 'Laptop', 62000),
(107, 5, '2023-04-10', 'Mobile', 18000),
(108, 6, '2023-04-18', 'Headphones', 2500),
(109, 3, '2023-05-01', 'Mobile', 22000),
(110, 1, '2023-05-10', 'Tablet', 12000);


select * from 
orders;

-- 1. total sales

select sum(amount) as total_sales
from orders;


-- 2. sales by product

select product, sum(amount) as total_sales
from orders
group by product;


-- 3. top 3 customers

select customer_id, sum(amount) as total_spent
from orders
group by customer_id
order by total_spent desc
limit 3;


-- 4. customer orders with details

select c.name, o.product, o.amount
from customers c
join orders o
on c.customer_id = o.customer_id;


-- 5. monthly sales trend

select month(order_date) as month, sum(amount) as total_sales
from orders
group by month(order_date)
order by month;


-- 6. average orders value

select avg(amount) as avg_order_value
from orders;


-- 7. number of orders per customer

select customer_id, count(*) as total_orders
from orders
group by customer_id;