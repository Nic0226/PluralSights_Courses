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
 SQ.TotalQuantitySold
 from Products P
 join(select ProductID, sum(Quantity) as TotalQuantitySold
	  from Sales
      group by ProductID
) as SQ on P.ProductID = SQ.ProductID;


select
 P.Category,
 sum(SQ.TotalQuantitySold) as TotalQuantitySold,
 sum(SQ.TotalRevenue) as TotalRevenue
 from Products P
 join(select S.ProductID, sum(S.Quantity) as TotalQuantitySold, sum(S.Quantity * P.Price) as TotalRevenue
	  from Sales S
      join Products P on S.ProductID = P.ProductID
      group by S.ProductID
) as SQ on P.ProductID = SQ.ProductID
group by P.Category;



select
 P.ProductID,
 P.ProductName,
 P.Category,
 P.Price,
 SA.TotalSales,
 SA.AverageSales
 from Products P
 join(select S.ProductID, sum(S.Quantity * P.Price) as TotalSales, AVG(S.Quantity * P.Price) as AverageSales
	  from Sales S
      join Products P on S.ProductID = P.ProductID
      group by S.ProductID
) as SA on P.ProductID = SA.ProductID;
 
 
 
 
 
 
 
 