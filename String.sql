--- concat giúp nối các chuỗi String
select
	CustomerID,
	CONCAT(FirstName,'-',Country) as nameCountry
from Sales.Customers

---- upper vs lower giúp chuyển đổi chuỗi thành in hoa hoặc in thường
select
	CustomerID,
	UPPER(firstname),
	LOWER(lastname)
from Sales.Customers

---- trim để cắt các ký tự trắng trong chuỗi
select
	CustomerID,
	firstname,
	len(firstname) as lenOld,
	len(trim(firstname)) lenNew
from Sales.Customers


------------ Replace giúp thay thế ký tự mình muốn
select 
	'123-456-789' as phoneOld,
	REPLACE('123-456-789','-','') phoneNew


------ len giúp để biết chuỗi ký tự đó dài bao nhiêu
select
	CustomerID,
	firstname,
	len(firstname) as lenName
from Sales.Customers

----- Left Vs Right là lấy tên từ bên trái hoặc bên phải khi theo bạn muốn
select
	CustomerID,
	firstname,
	LEFT(firstname,2) leftName,
	RIGHT(firstname,3) rightName
from Sales.Customers

--- SubString là lấy ký tự đã chọn bất kì trong chuỗi String
select
	CustomerID,
	firstname,
	SUBSTRING(FirstName,2,LEN(FirstName)) AS SubName
from Sales.Customers
