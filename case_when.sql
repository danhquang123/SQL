
------- case when---------------

Select
	Category,
	sum(Sales) totalSale
from
(
	select 
		OrderID,
		Sales,
		Case 
			When Sales > 50 then 'high'
			When Sales > 20 then 'medium'
			Else 'low'
		End Category
	from Sales.Orders
)t
Group by Category
Order by totalSale desc


select 
	CustomerID,
	FirstName,
	Score,
	case
		When Score is null then 0
		else Score
	End scoreNew,
	avg(case
			When Score is null then 0
			else Score
	End) over() avgScore
from Sales.Customers




	select
		CustomerID,
		Sum(Case
			when Sales > 30 then 1
			else 0
		end) totalSaleHight,
		count(*) totalOrder
	from Sales.Orders
	group by CustomerID
