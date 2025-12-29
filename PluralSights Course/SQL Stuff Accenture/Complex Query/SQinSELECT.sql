drop database SalesAnalytics;
create database SalesAnalytics;
use SalesAnalytics;

create table Products (
	ProductID int primary key,
    ProductName varchar(100),
    Category varchar(50),
    Price decimal(10, 2)
);

create table Sales (
	SaleID int primary key,
    ProductID int,
    SaleDate date,
    Quantity int,
    foreign key (ProductID) references Products(ProductID)
);

insert into Products (ProductID, ProductName, Category, Price) values
(1, 'Laptop', 'Electronics', 1200.00),
(2, 'Smartphone','Electronics',800.00),
(3, 'Desk Chair', 'Furniture', 150.00),
(4, 'Coffee Table','Furniture', 200.00),
(5, 'Headphones','Electronics', 150.00);

insert into Sales (SaleID, ProductID, SaleDate, Quantity) values
(1, 1,'2023-08-01',5),
(2, 2,'2023-08-03',10),
(3, 1,'2023-08-10',3),
(4, 3,'2023-09-01',7),
(5, 4,'2023-09-15',4),
(6, 2,'2023-09-20',6),
(7, 5,'2023-10-05',15),
(8, 5,'2023-10-10',10);


select
 P.ProductID,
 P.ProductName,
 P.Category,
 P.Price,
 (select sum(Quantity) 
 from Sales S 
 where S.ProductID = P.ProductID) as TotalQuantitySold
 from Products P;
 
 select
 P.ProductID,
 P.ProductName,
 P.Category,
 P.Price,
 (select sum(S.Quantity * P.Price) 
 from Sales S 
 where S.ProductID = P.ProductID) as TotalRevenue
 from Products P;

select
 P.ProductID,
 P.ProductName,
 P.Category,
 P.Price,
 (select sum(S.Quantity) 
 from Sales S 
 where S.ProductID = P.ProductID) as TotalQuantitySold,
 
 ((select sum(Quantity) 
 from Sales S 
 where S.ProductID = P.ProductID) * 100.00) / 
 ( (select sum(S2.Quantity) 
 from Sales S2)) as PercentageOfTotalSales
 from Products P;

select
 P.ProductID,
 P.ProductName,
 P.Category,
 P.Price,
 (select sum(S.Quantity * P.Price) 
 from Sales S 
 where S.ProductID = P.ProductID) as TotalRevenue,
 (select count(distinct P2.ProductID)
 from Products P2
 where (select sum(S2.Quantity * P2.Price)
		from Sales S2
        where S2.ProductID = P2.ProductID) >=
        (select sum(S.Quantity * P.Price)
		from Sales S
        where S.ProductID = P.ProductID)) as RevenueRank
 from Products P
 order by TotalRevenue desc;






