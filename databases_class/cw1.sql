USE  Northwind

/* KOLUMNY */
select CompanyName, Address from Customers
select LastName, HomePhone from Employees
select ProductName, UnitPrice from Products
select CategoryName, Description from Categories
select CompanyName, HomePage from Suppliers

/* WIERSZE */
select CompanyName, Address from Customers where  City = 'London'
select CompanyName, Address from Customers where  Country = 'France' or Country = 'Spain'
select ProductName, UnitPrice from Products where UnitPrice between 20 and 30
select ProductName from Products where UnitsInStock = 0

/* POROWNYWANIE NAPISOW */
select ProductName from Products where ProductName LIKE '%bottle%'
select Title, LastName from Employees where LastName LIKE '[B-L]%'
select Title, LastName from Employees where LastName LIKE '[BL]%'
select CategoryName from Categories where Description LIKE '%,%'
select CompanyName from Customers where CompanyName LIKE '%Store%'

/* ZAKRES WARTOŒCI */
select ProductName, UnitPrice from Products where UnitPrice <= 10 or UnitPrice >= 20
select OrderDate from Orders where YEAR(OrderDate) = 1997

/* ORDER BY */
select CompanyName, Country from Customers
order by Country, CompanyName

select CompanyName, Country from Customers
where Country = 'France' or Country = 'Spain'
order by Country, CompanyName

select OrderDate, Freight from Orders where YEAR(OrderDate) = 1997
order by  MONTH(OrderDate) desc, Freight

/* IS NULL */
select OrderID, OrderDate, CustomerID from Orders
where ShipCountry = 'Argentina' and ShippedDate is null

select OrderID, UnitPrice * Quantity as Wartosc from "Order Details" where OrderID= 10250