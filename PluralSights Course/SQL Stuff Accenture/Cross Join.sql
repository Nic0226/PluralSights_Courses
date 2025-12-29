-- Create a new database
create database ecommerce_db;
use ecommerce_db;

create table products (
	product_id int primary key,
    product_name varchar(100),
    price decimal(10,2)
);

insert into products (product_id, product_name, price) VALUES
(1, 'Laptop', 1000.00),
(2, 'Smartphone', 600.00),
(3, 'Tablet', 300.00);

create table promotions (
	promotion_id int primary key,
    promotion_description varchar(100),
    discount_percentage decimal(5,2)
);

insert into promotions (promotion_id, promotion_description, discount_percentage) values
(1, 'Back to school', 10.00),
(2, 'Holiday Sale', 20.00),
(3, 'Clearance', 50.00);

select p.product_name as 'Product', p.price as 'Price',
	   pr.promotion_description as 'Promotion',
       pr.discount_percentage as 'Discount (%)'
from products p 
cross join promotions pr;

select p.product_name as 'Product', p.price as 'Original Price',
	   pr.promotion_description as 'Promotion', pr.discount_percentage as 'Discount (%)',
       (p.price - (p.price*pr.discount_percentage / 100)) as 'Discounted Price'
from products p 
cross join promotions pr;

drop table if exists products;
drop table if exists promotions;

drop database if exists ecommerce_db;
	  


