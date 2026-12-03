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


----convert giúp chuyển đổi dữ liệu 

select CONVERT(INT,'1234')

---- cast giúp chuyển đổi kiểu dữ liệu 
select
	CAST(CreationTime as DATE) AS [ DateTime to DATE ]
from Sales.Orders

---- DATEADD -------- giúp thay đổi giá trị như tăng và giảm
select 
	orderdate,
	DATEADD(YEAR,2,ORDERDATE) as twoYearLater,
	DATEADD(DAY,-5,OrderDate) as fiveDaybefor
FROM Sales.Orders

---- DATEDIFF------ giúp lấy khoảng trống để biết hai giá trị cách nhau bao nhiêu
select 
	EmployeeID,
	DATEdIFF(YEAR,BirthDate, GETDATE()) AS AGE
from Sales.Employees

------ ISDATE ----- kiểm tra dữ liệu xem thuộc kiểu date không
select 
	orderDate,
	ISDATE(orderDate),
	case 
		when ISDATE(orderDate) = 1 
			then cast (orderDate as date)
	end
		NewOrderDate
from
(
	select '2025-08-20' as orderDate union
	select '2025-08-21'  union
	select '2025-08-23'  union
	select '2025-08' 
)t
