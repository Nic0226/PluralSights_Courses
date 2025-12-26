drop database customer_order_db;
create database customer_order_db;
use customer_order_db;

create table customers (
	customer_id int primary key, customer_name varchar(100)
);

insert into customers (customer_id, customer_name) values
(1, 'John Doe'),
(2, 'Jane Smith'),
(3, 'Michael Brown'),
(4, 'Sarah Johnson');

create table orders(
	order_id int primary key,
    customer_id int,
    order_amount decimal(10, 2),
    foreign key (customer_id) references customers(customer_id)
);

insert into orders (order_id, customer_id, order_amount) values
(1, 1, 150.00),(2,1,200.00),(3,2, 350.00),(4, NULL, 500.00);

select c.customer_name as 'Customer', o.order_id as 'Order ID',o.order_amount as 'Order Amount'
from customers  c
left join orders o on c.customer_id = o.customer_id
union
select c.customer_name as 'Customer', o.order_id as 'Order ID',o.order_amount as 'Order Amount'
from customers  c
right join orders o on c.customer_id = o.customer_id;


drop table if exists orders;
drop table if exists customers;

drop database if exists customer_order_db;











