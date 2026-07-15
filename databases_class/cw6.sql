Use Northwind

/* WIDOKI 1 */
go
CREATE OR ALTER VIEW Widok AS
SELECT c.CompanyName, o.OrderDate, o.ShippedDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;
go

SELECT * FROM Widok

go
CREATE OR ALTER VIEW PracownicyZamowienia AS
SELECT CONCAT(e.FirstName, ' ', e.LastName) AS "Imie i nazwisko", o.OrderID  
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
go

SELECT * FROM PracownicyZamowienia

go
CREATE OR ALTER VIEW SprzedazKategoria AS
SELECT c.CategoryName, SUM(o.Quantity) AS 'Ilosc'
FROM Categories c 
JOIN Products p on c.CategoryID = p.CategoryID
JOIN "Order Details" o on o.ProductID=p.ProductID 
GROUP BY c.CategoryName
go

SELECT * FROM SprzedazKategoria

/* Widoki 2 */

go
CREATE OR ALTER VIEW vw_products_ok AS
SELECT p.ProductName, p.UnitPrice, p.UnitsInStock
FROM Products p
WHERE p.Discontinued = 0
go

SELECT * FROM vw_products_ok

go
CREATE OR ALTER VIEW vw_products_stock AS
SELECT p.ProductName
FROM Products p
WHERE p.UnitsInStock > 0
go

SELECT COUNT(*) FROM vw_products_stock

/* PROCEDURY SK£ADOWANE 1 */
go
CREATE OR ALTER PROC p_AddNewOrder
@CustomerId NCHAR(5), @EmployeeID INT, @ShipVia INT
AS
BEGIN
/* DECLARE @OrderDate DATE
SET @OrderDate = GETDATE()
DECLARE @RequiredDate DATE
SET @RequiredDate = dateadd(day,7, @OrderDate) */
INSERT INTO Orders (CustomerId, EmployeeID, ShipVia, OrderDate, RequiredDate)
VALUES (@CustomerId, @EmployeeID, @ShipVia, getdate(), dateadd(day,7,getdate()))
END
go

EXEC p_AddNewOrder 
@CustomerID = 'ALFKI', 
@EmployeeId = 1, 
@ShipVia = 3;

SELECT TOP 1 *
FROM ORDERS
ORDER BY OrderID DESC

/* 2 */
go
CREATE OR ALTER PROC p_UnitsInStockUpdate
@ProductID INT,
@NowaIlosc SMALLINT
AS
BEGIN
UPDATE Products
SET UnitsInStock = @NowaIlosc
WHERE ProductID = @ProductID
END
go

EXEC p_UnitsInStockUpdate
@ProductID = 1,
@NowaIlosc = 10;

SELECT TOP 1 *
FROM Products
