select
*
from
(
	select
		ProductID,
		price,
		avg(price) over() avgPrice
	from Sales.Products
)t
where Price>avgPrice
-------------------------
select
*,
rank()over(order by totalSale desc) rankCustomer
from
(
	select
		CustomerID,
		sum(Sales) as totalSale
	from Sales.Orders
	group by CustomerID
)t

-------------------------------


select
	ProductID,
	Product,
	Price,
	(select count(*)from Sales.Orders)totalSale
from Sales.Products


--------------------------------------

select 
c.*,
o.totalOrder
from Sales.Customers c
left join
(
	select
		CustomerID,
		count(*) totalOrder
	from Sales.Orders
	group by CustomerID
)o
on c.CustomerID = o.CustomerID


-----------------------------------------

select
	ProductID,
	Price
from Sales.Products
where Price>(select avg(Price) from Sales.Products)

------------------------------------------------

select
	*
from Sales.Orders
where CustomerID in (select
						CustomerID
					from Sales.Customers
					where Country = 'Germany')


---------------------------------------------------------

select
	FirstName,
	Salary
from Sales.Employees
where Gender ='F' and Salary > any (select Salary from Sales.Employees where Gender ='M')


---------------------------------------------------

select
*,
(select COUNT(*) from Sales.Orders o
							where o.CustomerID = c.CustomerID) totalCustomer
from Sales.Customers c

