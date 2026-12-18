

with CTE_totalSale as
(
	select
		CustomerID,
		sum(Sales) totalSale
	from Sales.Orders
	group by CustomerID
)
select
	*
from Sales.Customers c
left join CTE_totalSale o
on c.CustomerID = o.CustomerID

----------------------------------------------------

WITH CTE_totalSale AS
(
    SELECT
        CustomerID,
        SUM(Sales) AS totalSale
    FROM Sales.Orders
    GROUP BY CustomerID
),
CTE_lastOrder AS
(
    SELECT
        CustomerID,
        MAX(OrderDate) AS lastOrder
    FROM Sales.Orders
    GROUP BY CustomerID
),
CTE_rankTotalSale AS
(
    SELECT
        CustomerID,
        totalSale,
        RANK() OVER(ORDER BY totalSale DESC) AS rankOrder
    FROM CTE_totalSale
),
CTE_customerSegments as
(   
    select
        CustomerID,
        totalSale,
        case 
            when totalSale > 100 then 'hight'
            when totalSale > 80 then 'medium'
            else 'low'
        end Segments
    from CTE_totalSale
)

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.totalSale,
    ot.lastOrder,
    ro.rankOrder,
    cs.Segments
FROM Sales.Customers c
LEFT JOIN CTE_totalSale o
    ON c.CustomerID = o.CustomerID
LEFT JOIN CTE_lastOrder ot
    ON c.CustomerID = ot.CustomerID
LEFT JOIN CTE_rankTotalSale ro
    ON c.CustomerID = ro.CustomerID
LEFT JOIN CTE_customerSegments cs
    ON c.CustomerID = cs.CustomerID

-------------------------------------------------------------------
with CTE_Level as
(
    select
        EmployeeID,
        FirstName,
        ManagerID,
        1 as level
    from Sales.Employees
    where ManagerID is null

    union all

    select
    e.EmployeeID,
    e.FirstName,
    e.ManagerID,
    level+1
    from Sales.Employees as e
    INNER join CTE_Level
    on e.ManagerID= CTE_Level.EmployeeID   
)
select* from CTE_Level
