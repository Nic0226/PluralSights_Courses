
drop database SalesDemo;
create database SalesDemo;
use SalesDemo;

create table Customers(
	CustomerID int primary key,
    CustomerName varchar(100),
    City varchar(100)
);

create table Orders (
	OrderID int primary key,
    CustomerID int,
    OrderDate date,
    OrderTotal decimal(10,2),
    foreign key (CustomerID) references Customers(CustomerID)
);

insert into Customers (CustomerID, CustomerName, City)
values
(1, 'John Doe', 'New York'),(2, 'Jane Smith', 'Los Angeles'),
(3, 'Alice Johnson', 'Chicago'),(4, 'Mike Brown', 'Houston');

insert into Orders (OrderID, CustomerID, OrderDate, OrderTotal)
values
(1, 1,'2023-08-01',250.00),
(2, 1,'2023-08-10',150.00),
(3, 2,'2023-08-05',400.00),
(4, 2,'2023-09-12',350.00),
(5, 3,'2023-09-10',600.00),
(6, 4,'2023-09-15',700.00);

select 
	CustomerID,
    CustomerName,
    City,
    (select count(*) from Orders) as TotalNumberOfOrders
from Customers;

select 
	CustomerID,
    CustomerName,
    City,
    (select count(*) 
    from Orders O 
    where O.CustomerID = C.CustomerID) as NumberOfOrders
from Customers C;



