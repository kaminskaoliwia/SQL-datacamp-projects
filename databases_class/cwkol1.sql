use Northwind
/* 1 */
SELECT e.Title, 
e.Country,
AVG(DATEDIFF(year, e.BirthDate,GETDATE())) as AvgAge,
MAX(DATEDIFF(year, e.BirthDate,GETDATE())) as 'MaxWiek',
MIN(DATEDIFF(year, e.BirthDate,GETDATE())) as 'MinWiek'
FROM Employees e
GROUP BY e.Title, e.Country

/* 2 */
SELECT ProductName, UnitPrice
FROM Products 
WHERE UnitPrice > ANY ( SELECT p.UnitPrice
		FROM Products p
		JOIN Categories c ON p.CategoryID = c.CategoryID
		WHERE c.CategoryName = 'Beverages')

/* 3 */
go
CREATE VIEW vw_order_details AS
SELECT od.OrderID, p.ProductID, p.UnitPrice, od.Discount, ROUND((p.UnitPrice * od.Quantity) * (1 - od.Discount), 2) AS Wartosc
FROM Products p
JOIN [Order Details] od ON od.ProductID = p.ProductID
go

SELECT * FROM vw_order_details
WHERE OrderID = 10251

/* 4 */
SELECT c.CustomerID, c.CompanyName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
EXCEPT (
SELECT c.CustomerID, c.CompanyName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE YEAR(o.OrderDate) = 1997 )


/* 5 */
go
CREATE PROC proc5 
@ProductID int,
@NewPrice money
AS
BEGIN
UPDATE Products
SET UnitPrice = @NewPrice
WHERE ProductID = @ProductID
PRINT 'Aktualizacja udana'
END
go

EXEC proc5
@ProductID = 1,
@NewPrice = 1.50