use Northwind

/* cw 1 
INNER JOIN - zwraca wiersze, które maj¹ dopasowanie w obu tabelach
LEFT JOIN - wszystkie z lewej i dopasowane z prawej
*/

select ProductName, Address
from Products INNER JOIN Suppliers
on Products.SupplierID = Suppliers.SupplierID
where UnitPrice >= 20 and UnitPrice <= 30

select ProductName, UnitsInStock
from Products INNER JOIN Suppliers
on Products.SupplierID = Suppliers.SupplierID
where CompanyName LIKE 'Tokyo Traders'

SELECT c.Address, o.OrderDate
FROM Customers c
LEFT JOIN Orders o ON YEAR(o.OrderDate) = 1997
WHERE o.OrderDate IS NULL;

select s.CompanyName, s.Phone
from Suppliers s
INNER JOIN Products p on s.SupplierID = p.SupplierID
where p.UnitsInStock = 0

/* cw 2 */

select p.ProductName, p.UnitPrice, s.Address
from Products p 
INNER JOIN Suppliers s on s.SupplierID = p.SupplierID
INNER JOIN Categories c on c.CategoryID = p.CategoryID
where p.UnitPrice >= 20 and p.UnitPrice <= 30 and c.CategoryName LIKE 'Meat/Poultry'

select p.ProductName, p.UnitPrice, s.CompanyName
from Products p
INNER JOIN Suppliers s on s.SupplierID = p.SupplierID
INNER JOIN Categories c on c.CategoryID = p.CategoryID
where c.CategoryName LIKE 'Confections'

select c.CompanyName, c.Phone
from Customers c
INNER JOIN Orders o on c.CustomerID = o.CustomerID
INNER JOIN Shippers s on o.ShipVia = s.ShipperID 
where s.CompanyName LIKE 'United Package' and YEAR(o.OrderDate) = 1997

select c.CompanyName, c.Phone
from Customers c
INNER JOIN Orders o on c.CustomerID = o.CustomerID
INNER JOIN "Order Details" od on o.OrderID = od.OrderID
INNER JOIN Products p on od.ProductID = p.ProductID
INNER JOIN Categories cat on cat.CategoryID = p.CategoryID
where CategoryName LIKE 'Confections'
group by c.CompanyName, c.Phone


/* cw 3 */ 
select c.CompanyName, SUM(od.Quantity) as Jednostki
from Customers c 
INNER JOIN Orders o on o.CustomerID = c.CustomerID
INNER JOIN "Order Details" od on od.OrderID = o.OrderID
group by c.CompanyName

select c.CompanyName, SUM(od.Quantity) as Jednostki
from Customers c 
INNER JOIN Orders o on o.CustomerID = c.CustomerID
INNER JOIN "Order Details" od on od.OrderID = o.OrderID
group by c.CompanyName
having SUM(od.Quantity) > 250

select c.CompanyName, SUM(od.Quantity*od.UnitPrice) as "Wartosc zamowienia"
from Customers c
INNER JOIN Orders o on o.CustomerID = c.CustomerID
INNER JOIN "Order Details" od on od.OrderID = o.OrderID
group by c.CompanyName, o.OrderID

select c.CompanyName, SUM(od.Quantity*od.UnitPrice) as "Wartosc zamowienia"
from Customers c
INNER JOIN Orders o on o.CustomerID = c.CustomerID
INNER JOIN "Order Details" od on od.OrderID = o.OrderID
group by c.CompanyName, o.OrderID
having  SUM(od.Quantity*od.UnitPrice) > 1000

select c.CompanyName, SUM(od.Quantity*od.UnitPrice) as "Wartosc zamowienia", concat(e.FirstName, ' ', e.LastName) as "Imie i nazwisko"
from Customers c
INNER JOIN Orders o on o.CustomerID = c.CustomerID
INNER JOIN "Order Details" od on od.OrderID = o.OrderID
INNER JOIN Employees e on e.EmployeeID = o.EmployeeID
group by c.CompanyName, o.OrderID, concat(e.FirstName, ' ', e.LastName)
having  SUM(od.Quantity*od.UnitPrice) > 1000

/* cw 4*/

select s.CompanyName, COUNT(s.CompanyName) as 'Ilosc zamowien'
from Shippers s
INNER JOIN Orders o on ShipperID=ShipVia
where YEAR(o.ShippedDate) = 1997
group by s.CompanyName

select CONCAT(e.FirstName, ' ', e.LastName) as 'Imie i nazwisko', COUNT(o.OrderID) as 'Ilosc zamowien'
from Employees e
INNER JOIN Orders o on o.EmployeeID = e.EmployeeID
group by e.FirstName, e.LastName

select TOP 1
CONCAT(e.FirstName, ' ', e.LastName) as 'Imie i nazwisko', COUNT(o.OrderID) as 'Ilosc zamowien'
from Employees e
INNER JOIN Orders o on o.EmployeeID = e.EmployeeID
INNER JOIN Shippers on ShipperID=ShipVia
where YEAR(o.ShippedDate) = 1997
group by e.FirstName, e.LastName
order by 'Ilosc zamowien' desc

/* cw 5 */
select CONCAT(m.FirstName, ' ', m.LastName) as Pracownik,
CONCAT(e.FirstName, ' ', e.LastName) as Podwladny
From Employees e
inner join Employees m on e.ReportsTo = m.EmployeeID
order by Pracownik

select CONCAT(m.FirstName, ' ', m.LastName) as Pracownik,
CONCAT(e.FirstName, ' ', e.LastName) as Podwladny
From Employees e
left join Employees m on e.EmployeeID = m.EmployeeID

select CONCAT(m.FirstName, ' ', m.LastName) as Pracownik,
CONCAT(e.FirstName, ' ', e.LastName) as Podwladny
From Employees e
Join Employees m on e.ReportsTo = m.EmployeeID