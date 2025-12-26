create database using_clause_demo_db;
use using_clause_demo_db;

create table customers (
	customer_id int primary key,
    customer_name varchar(100)
);

insert into customers (customer_id, customer_name) values
(1, 'John Doe'),(2,'Jane Smith'),(3,'Michael Brown');

create table orders (
	order_id int primary key,
    customer_id int,
    order_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id) 
);

insert into orders (order_id, customer_id, order_amount) values
(1, 1, 150.00),(2, 1, 200.00),(3, 2, 350.00);

select  customers.customer_name, orders.order_id, orders.order_amount 
from customers
join orders on customers.customer_id = orders.customer_id;

select  customer_name, order_id, order_amount 
from customers
join orders using (customer_id);

create table products (
	product_id int primary key,
    product_name varchar(100),
    order_id int,
    foreign key (order_id) references orders(order_id) 
);

insert into products (product_id, product_name, order_id) values
(1,'Laptop', 1),(2, 'smartphone', 2),(3, 'Tablet', 3);

select  customer_name, order_id, product_name, order_amount 
from customers
join orders using (customer_id)
join products using (order_id);

drop table if exists products;
drop table if exists orders;
drop table if exists customers;

drop table if exists using_clause_demo_db;




