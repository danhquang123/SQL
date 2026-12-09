
select
*
from
(
	select
		orderID,
		count(*) over(partition by OrderID) as idPk
	from Sales.OrdersArchive
)t where idPk > 1

---------------------------------------------------------------------------
select
	OrderID,
	ProductID,
	OrderDate,
	sales,
	sum(Sales) over() totalSales,
	round(cast(sales as float)/sum(Sales) over()* 100,2) as perTotal
from Sales.Orders

---------------------------------------------------------------------------

select
*
from
(
	select
		OrderID,
		ProductID,
		OrderDate,
		sales,
		avg(Sales) over() totalSales
	from Sales.Orders
)t where Sales > totalSales