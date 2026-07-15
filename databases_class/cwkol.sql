use Northwind

/* 1 */
SELECT p.ProductName, c.CategoryName, p.UnitPrice
from Products p
JOIN Categories c ON p.CategoryID=c.CategoryID
JOIN [Order Details] od ON od.ProductID=p.ProductID
JOIN Orders o ON o.OrderID=od.OrderID
JOIN Customers ct ON ct.CustomerID = o.CustomerID
WHERE CategoryName LIKE 'seafood'
AND YEAR(o.OrderDate) = 1997 AND Country = 'France'
GROUP BY p.ProductName, c.CategoryName, p.UnitPrice
ORDER BY ProductName

/* 2 */
go
CREATE VIEW zad2 AS
SELECT e.EmployeeID, e.FirstName, e.LastName, t.TerritoryDescription
FROM Employees e
JOIN EmployeeTerritories et ON e.EmployeeID = et.EmployeeID
JOIN Territories t ON et.TerritoryID = t.TerritoryID
go

SELECT * FROM zad2
WHERE EmployeeID = 4

/* 3 */
SELECT c.CategoryName, mp.Price
FROM Categories c
JOIN (
	SELECT CategoryID, MAX(UnitPrice) AS Price
	FROM Products 
	GROUP BY CategoryID ) AS mp
ON c.CategoryID = mp.CategoryID

/* 4 */
go
CREATE PROC zad4
@Year INT
AS
BEGIN
    SELECT 
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS LacznaSprzedaz
    FROM Orders o
    JOIN [Order Details] od ON o.OrderID = od.OrderID
    WHERE YEAR(o.OrderDate) = @Year;
END;
go

EXEC zad4 @Year = 1997;

/* zad 5 */

SELECT 
    s.CompanyName AS NazwaPrzewoznika,
    SUM(o.Freight) AS LacznaWartoscOplat
FROM Shippers s
JOIN Orders o ON s.ShipperID = o.ShipVia
WHERE YEAR(o.OrderDate) BETWEEN 1996 AND 1997
GROUP BY s.CompanyName;

/* zad 1 */

SELECT p.ProductName, s.CompanyName, s.Address
FROM Products p
JOIN Categories c on p.CategoryID = p.CategoryID
JOIN Suppliers s on p.SupplierID = s.SupplierID
WHERE p.UnitPrice BETWEEN 10.0 AND 20.0
AND CategoryName LIKE 'Confections'

/* 2 */
SELECT CONCAT(e.FirstName,' ',e.LastName) as 'Imie i Naziwsko',
    YEAR(o.OrderDate) as 'Rok',
    MONTH(o.OrderDate) as 'Miesiac',
    COUNT(o.OrderDate) as 'Liczba zamowien'
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY 
    e.EmployeeID, 
    e.FirstName, 
    e.LastName, 
    YEAR(o.OrderDate), 
    MONTH(o.OrderDate)
ORDER BY 
    Rok DESC, 
    Miesiac DESC

/* 3 */
SELECT pq.ProductName
FROM (SELECT ProductName, od.Quantity
    FROM Products p
    JOIN [Order Details] od ON p.ProductID = od.ProductID
    WHERE od.Quantity > 50
    GROUP BY ProductName, od.Quantity ) AS pq

/* 4 */
go
CREATE VIEW vw_product_stock_value_1 AS
SELECT p.ProductID, p.UnitPrice, p.UnitsInStock
FROM Products p
go

SELECT * from vw_product_stock_value_1
WHERE UnitsInStock < 1000

/* 5 */
go
CREATE PROC emp5 
@lastname VARCHAR(20),
@firstname VARCHAR(20),
@title VARCHAR(30),
@birthdate DATE,
@hiredate DATE
AS 
BEGIN
INSERT INTO Employees(LastName,FirstName,Title,BirthDate,HireDate)
VALUES (@lastname, @firstname, @title, @birthdate, @hiredate)
PRINT 'Nowy pracownik zosta³ dodany'
END
go

EXEC emp5 
@lastname = Kaminska,
@firstname = Oliwia,
@title = Manager,
@birthdate = '2000-11-11',
@hiredate = '2026-01-21';

select * from Employees


