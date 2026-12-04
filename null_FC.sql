
---- ISNULL------ KIỂM TRA DỮ LIỆU CÓ NULL HAY KHÔNG --- VÀ ĐỔI DỮ LIỆU NẾU NULL (1) FAST
select 
OrderID,
ShipAddress,
ISNULL(BillAddress,ShipAddress) AS BillAddress
from Sales.Orders


SELECT 
	CustomerID,
	Score,
	isnull(Score,0) as newScore,
	avg(isnull(Score,0)) over() as avgSoure
FROM Sales.Customers

-----COALESCE----KIỂM TRA DỮ LIỆU CÓ NULL HAY KHÔNG --- VÀ ĐỔI DỮ LIỆU NẾU NULL (N ) SLOW
select 
OrderID,
COALESCE(ShipAddress,BillAddress,'N/A') AS ShipAddress,
COALESCE(BillAddress,ShipAddress,'N/A') AS BillAddress
from Sales.Orders


SELECT 
	CustomerID,
	FirstName,
	LastName,
	FirstName+' '+COALESCE(LastName,'') as fullName,
	Score,
	10 + isnull(Score,0) as ScoreNew
FROM Sales.Customers

SELECT 
	CustomerID,
	Score,
	case when Score is null then  1 else 0 end flag
FROM Sales.Customers
order by case when Score is null then  1 else 0 end , Score 

---- NullIf ------------ dùng để kiếm tra dữ liệu xem bằng dữ liệu dã cho hay không nếu bằng thì giá trị trả về sẽ là null
select 
	OrderID,
	Sales,
	Quantity,
	Sales/ NULLIF(Quantity,0) AS Price
from Sales.Orders