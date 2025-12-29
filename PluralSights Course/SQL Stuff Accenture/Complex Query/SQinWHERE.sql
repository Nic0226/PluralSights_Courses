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
(3, 'Alice Johnson', 'Chicago'),(4, 'Mike Brown', 'Houston'),
(5, 'Emma Davis', 'Phoenix'),(6, 'David Wilson', 'New York');

insert into Orders (OrderID, CustomerID, OrderDate, OrderTotal)
values
(1, 1,'2023-08-01',2500.00),
(2, 1,'2023-08-10',1500.00),
(3, 2,'2023-08-05',4000.00),
(4, 2,'2023-09-12',3500.00),
(5, 3,'2023-09-10',6000.00),
(6, 4,'2023-09-15',7000.00),
(7, 5,'2023-10-01',2000.00),
(8, 5,'2023-10-05',3000.00),
(9, 6,'2023-08-15',4500.00);


select
	OrderID,
    CustomerID,
    OrderDate,
    OrderTotal
from 
	Orders
where 
	OrderTotal > (select avg(OrderTotal) from Orders);
    
    select
	O.OrderID,
    O.CustomerID,
    O.OrderDate,
    O.OrderTotal
from 
	Orders O
where 
	O.OrderTotal > (
		select avg(O2.OrderTotal) * 1.2 
        from Orders O2
        where O2.CustomerID = O.CustomerID);
        
select
	C.CustomerID,
    C.CustomerName,
    C.City
from
	Customers C
where 
	(select sum(O.OrderTotal)
     from Orders O 
     where O.CustomerID = C.CustomerID) > (
      select avg(TotalOrders) from (
		select CustomerID, sum(OrderTotal) as TotalOrders
        from Orders
        group by CustomerID
      ) as CutomerTotals
     );

    
    
    










