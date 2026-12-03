--------- YEAR , MONTH , DAY -------
select
	OrderID,
	CreationTime,
	YEAR(CreationTime) as year,
	MONTH(CreationTime) as month,
	DAY(CreationTime) as day
from Sales.Orders

--------- DATEPART ----------------- TRÍCH XUẤT DỮ LIỆU THEO YÊU CẦU DỮ LIỆU DẠNG SỐ NGUYÊN
select
	OrderID,
	CreationTime,
	DATEPART(YEAR,CreationTime) as year,
	DATEPART(MONTH,CreationTime) as month,
	DATEPART(DAY,CreationTime) as day,
	DATEPART(HOUR,CreationTime) as HOUR,
	DATEPART(WEEK,CreationTime) as WEEK
from Sales.Orders

------------ DATEPART ----------------- TRÍCH XUẤT DỮ LIỆU THEO YÊU CẦU NHƯNG DỮ LIỆU LÀ STRING
select
	OrderID,
	CreationTime,
	DATENAME(YEAR,CreationTime) as year,
	DATENAME(MONTH,CreationTime) as month,
	DATENAME(DAY,CreationTime) as day,
	DATENAME(HOUR,CreationTime) as HOUR,
	DATENAME(WEEK,CreationTime) as WEEK
from Sales.Orders


------ EOMONTH thay đổi ngày thành ngày cuối cùng của tháng
select
	OrderID,
	CreationTime,
	EOMONTH(CreationTime) endOfMonth
from Sales.Orders

-- tính 1 năm bao nhiêu đơn hàng
select
	YEAR(OrderDate),
	count(*) srOrder
from Sales.Orders
group by YEAR(OrderDate)
--- TÍNH ĐƠN HÀNG THEO THÁNG
select
	DATENAME(MONTH,OrderDate),
	count(*) srOrder
from Sales.Orders
group by DATENAME(MONTH,OrderDate)


------ FORMAT ----- DÙNG ĐỂ ĐỊNH DẠNG LẠI NGÀY THÁNG NĂM
SELECT 
	OrderID,
	CreationTime,
	'DAY '+ FORMAT(CreationTime,'ddd mmm') +
	' Q'+DATENAME(QUARTER,CreationTime)+
	' '+FORMAT(CreationTime,'yyyy hh:mm:ss tt')
FROM Sales.Orders