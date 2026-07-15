Use Northwind

/* 1 */

SELECT c.Phone, c.CompanyName
FROM Customers AS c
WHERE EXISTS ( SELECT * FROM orders AS o
				JOIN Shippers AS s ON o.ShipVia = s.ShipperID 
				WHERE c.CustomerID = o.CustomerID AND YEAR(o.OrderDate) = 1997)


SELECT c.Phone, c.CompanyName
FROM Customers AS c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE YEAR(o.OrderDate) = 1997 AND s.CompanyName = 'United Package'

SELECT c.Phone, c.CompanyName
FROM Customers AS c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN [Order Details] od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Categories ct ON p.CategoryID = ct.CategoryID
WHERE ct.CategoryName = 'Seafood'

SELECT c.Phone, c.CompanyName
FROM Customers AS c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN [Order Details] od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Categories ct ON p.CategoryID = ct.CategoryID
WHERE ct.CategoryName != 'Seafood'

/* 2 */

SELECT p.ProductName, p.UnitPrice, CategoryAvg.AvgPrice
FROM Products AS p
JOIN (
    SELECT CategoryID, AVG(UnitPrice) AS AvgPrice
    FROM Products
    GROUP BY CategoryID
) AS CategoryAvg ON p.CategoryID = CategoryAvg.CategoryID
WHERE p.UnitPrice < CategoryAvg.AvgPrice;

/* 3 */
SELECT SUM(od.Quantity * od.UnitPrice * (1 - od.Discount)) + MAX(o.Freight) AS totalSum
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
WHERE o.OrderID = 10250
GROUP BY o.OrderID, o.Freight;

SELECT SUM(od.Quantity * od.UnitPrice * (1 - od.Discount)) + MAX(o.Freight) AS totalSum
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY o.OrderID;

SELECT c.CompanyName, c.Address /* WA¯NE */
FROM Customers c
WHERE NOT EXISTS (
    SELECT *
    FROM Orders o 
    WHERE o.CustomerID = c.CustomerID 
      AND YEAR(o.OrderDate) = 1997
);

/* 4 */
SELECT ProductName 
FROM Products
WHERE UnitPrice > ANY (SELECT UnitPrice 
                        from Products p 
                        INNER JOIN Categories c ON p.CategoryID=c.CategoryID
                        WHERE c.CategoryName = 'Beverages')

SELECT p.ProductName, 
    MAX(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS MaxPurchaseValue
FROM Products AS p
INNER JOIN [Order Details] AS od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;

/* 5 */
SELECT o.OrderID, o.OrderDate, SUM(od.Quantity) as 'Calkowita ilosc'
from Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID=od.OrderID
GROUP BY o.OrderID, o.OrderDate

SELECT CompanyName 
FROM Customers c
INNER JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE Year(o.OrderDate) = 1998
GROUP BY CompanyName

SELECT ProductName
FROM Products AS p
INNER JOIN [Order Details] AS od ON p.ProductID = od.ProductID
WHERE Quantity > 100
GROUP BY ProductName