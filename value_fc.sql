-------------lag------- lấy giá trị từ dòng trước đó ( các dòng phía trước)

select
*,
totalSalesMonth-beforMonthSales as moM_change
from
(
	select
		MONTH(orderdate) orderMonth,
		sum(Sales) totalSalesMonth,
		Lag(sum(Sales)) over(order by MONTH(orderdate)) beforMonthSales
	from Sales.Orders
	group by MONTH(orderdate)
)t 



-------------lead------- lấy giá trị từ dòng sau đó ( các dòng phía sau)

select
	CustomerID,
	AVG(dayOrderNext)as avgOrder,
	rank()over(order by coalesce( AVG(dayOrderNext),999999))
from
(
	select
		OrderID,
		CustomerID,
		OrderDate,
		Lead(OrderDate) over(partition by CustomerID order by OrderDate) OrderDateNext,
		DATEDIFF(day,OrderDate,Lead(OrderDate) over(partition by CustomerID order by OrderDate)) dayOrderNext
	from Sales.Orders
)t 
group by CustomerID



select
	month(OrderDate) monthOrder,
	avg(DATEDIFF(day,OrderDate,ShipDate))day2Ship
from Sales.Orders
group by month(OrderDate)