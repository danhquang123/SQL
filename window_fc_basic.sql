select 
	count(*) as totalOrder,
	sum(Sales) as totalSales,
	max(Sales) as MaxSale,
	min(Sales) as MinSale,
	avg(Sales) as avgSale
from Sales.Orders

select
	productID,
	orderdate,
	orderStatus,
	sales,
	sum(Sales) over(PARTITION BY productID ) as totalSalesProduct,
	sum(Sales) over(PARTITION BY productID,orderStatus ) as SalesByProductAndStatus,
	sum(Sales) over() as totalSales
from Sales.Orders

select
	productID,
	orderdate,
	orderStatus,
	sales,
	rank() over(order by sales desc) rankSales
from Sales.Orders

select
	orderID,
	orderdate,
	orderStatus,
	sales,
	sum(Sales) over(partition by orderStatus order by orderdate 
					rows between current row and 2 following
	)totalSales
from Sales.Orders

select
	CustomerID,
	sum(Sales) totalSales,
	rank() over( order by sum(Sales) desc)rankCustomer
from Sales.Orders
group by CustomerID