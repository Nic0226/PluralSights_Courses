drop database sales_demo;
create database if not exists sales_demo;
use sales_demo;

create table Sales (
	id int auto_increment primary key,
    region varchar(50),
    salesperson varchar(100),
    product_category varchar(100),
    sales_amount decimal(10,2),
    sales_date date
);

insert into Sales (region, salesperson, product_category, sales_amount, sales_date) values
('North', 'Alice', 'Electronics', 5000, '2024-01-10'),
('North', 'Bob', 'Furniture', 3000, '2024-01-10'),
('South', 'Charlie', 'Electronics', 7000, '2024-01-10'),
('South', 'David', 'Furniture', 2000, '2024-01-10'),
('West', 'Eve', 'Electronics', 4500, '2024-01-10'),
('West', 'Frank', 'Furniture', 3500, '2024-01-10');


select
	salesperson,
    (select sum(sales_amount)
    from Sales s2
    where s2.salesperson = 'Electronics') as electronic_sales
from Sales s1
group by salesperson;

with ElectronicSales as (
select
	salesperson,
    sum(sales_amount) as electronic_sales
    from Sales
    where product_category = 'Electronics'
group by salesperson
)
select
	s.salesperson,
    es.electronic_sales
from Sales s 
left join ElectronicSales es
on s.salesperson = es.salesperson;


select 
	region,
    salesperson as top_salesperson
from (
	select
		region,
        salesperson,
        sum(sales_amount) as total_sales
	from Sales
    group by region, salesperson
) as regional_sales
order by total_sales desc;

with RegionalSales as (
	select
		region,
        salesperson,
        sum(sales_amount) as total_sales
	from Sales
    group by region, salesperson
)
select 
	region,
    salesperson as top_salesperson
from RegionalSales
order by total_sales desc;

select
	salesperson,
	sum(sales_amount) as total_sales
from Sales
group by salesperson
having sum(sales_amount) > (
	select avg(sales_amount) from Sales
);

with AvgSales as (
	select avg(sales_amount) as avg_sales from Sales
)


select
	s.salesperson,
	sum(sales_amount) as total_sales
from Sales s
group by s.salesperson
having total_sales > (
	select avg_sales from AvgSales
);

select 
	s.salesperson,
    s.total_sales,
    (select avg(total_sales)
    from (select salesperson, sum(sales_amount) as total_sales from Sales group by salesperson) as avg_sales_subquery) as avg_sales
from
	(select salesperson, sum(sales_amount) as total_sales from Sales group by salesperson) as s
where
	s.total_sales > (select avg(total_sales)
					from (select salesperson, sum(sales_amount) as total_sales from Sales group by salesperson) as avg_sales_subquery);


with SalesTotals as (
	select salesperson, 
			sum(sales_amount) as total_sales 
	from Sales 
    group by salesperson
),
AvgSales as (
	select avg(total_sales) as avg_sales from SalesTotals
)
select
	s.salesperson,
    s.total_sales,
    a.avg_sales
from SalesTotals s, AvgSales a
where 
	s.total_sales > a.avg_sales;
    



