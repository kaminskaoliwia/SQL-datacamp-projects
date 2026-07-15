use Northwind

/* 1 */

SELECT CompanyName
FROM Customers
UNION
SELECT CompanyName
FROM Suppliers

SELECT City
FROM Customers
UNION 
SELECT City
FROM Suppliers

SELECT City
FROM Customers
INTERSECT
SELECT City
FROM Suppliers

SELECT City
FROM Customers
EXCEPT 
SELECT City
FROM Suppliers

SELECT Country
FROM Customers WHERE Country LIKE 'U%'
UNION 
SELECT Country
FROM Suppliers WHERE Country LIKE 'U%'

SELECT DISTINCT Country 
FROM (SELECT Country FROM Customers UNION SELECT Country FROM Suppliers) AS AllCountries
WHERE Country LIKE 'U%';

