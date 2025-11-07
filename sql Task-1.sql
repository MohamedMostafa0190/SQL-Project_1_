use ecommercedb ;

select * from orders 
order by totalamount desc 
limit 5 ;
 --------------------------------------------------------------------------------------------------------------
select * from orders 
order by totalamount asc 
limit 5 ;
---------------------------------------------------------------------------------------------------------------
select CustomerID,FirstName,phone from customers ;
---------------------------------------------------------------------------------------------------------------
select ProductID, ProductName, Price, StockQuantity from products ;
---------------------------------------------------------------------------------------------------------------
select count(*) from customers ; 
---------------------------------------------------------------------------------------------------------------
SELECT  OrderID, OrderDate, TotalAmount 
FROM orders 
where CustomerID = 10 ;
--------------------------------------------------------------------------------------------------------------
select DISTINCT SubcategoryName from subcategories ;
--------------------------------------------------------------------------------------------------------------
SELECT  avg(totalamount) as AverageTotalAmount  
from orders ;
--------------------------------------------------------------------------------------------------------------
select  
max(Price) as Maximum ,
min(Price) as Minimum
from products ;
-------------------------------------------------------------------------------------------------------------
select OrderID, CustomerID, OrderDate  
from orders
where OrderDate>= curdate() - interval 30 DAY 
ORDER BY OrderDate desc ;
-------------------------------------------------------------------------------------------------------------
select customers.CustomerID , customers.FirstName, customers.LastName , count(orders.OrderID) as TotalOrders
from customers 
JOIN orders on customers.CustomerID = orders.CustomerID
group by customers.CustomerID , customers.FirstName, customers.LastName  
ORDER BY TotalOrders Desc ;
-------------------------------------------------------------------------------------------------------------
select ProductID, ProductName, Price
from products
WHERE Price>500 
ORDER BY Price asc ;
------------------------------------------------------------------------------------------------------------
select ProductID, ProductName, Price
from products
ORDER BY Price DESC 
LIMIT 3 ;
------------------------------------------------------------------------------------------------------------
select CustomerID ,FirstName,LastName ,Phone
from customers 
where Phone= 'null' ;
------------------------------------------------------------------------------------------------------------
