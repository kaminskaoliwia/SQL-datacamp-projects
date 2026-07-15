
USE Northwind

/*1*/
select count(UnitPrice) from Products where (UnitPrice < 10 OR UnitPrice > 20)
select max(UnitPrice) from Products where (UnitPrice < 20)
select * from Products where UnitPrice > (select avg(UnitPrice) from Products)
select sum(UnitPrice*Quantity) from "Order Details" where OrderID = 10250

/*2*/
select OrderID, max(UnitPrice) as 'cena max', min(UnitPrice) as 'cena min' 
from "Order Details" 
group by OrderID

select OrderID, max(UnitPrice) as 'cena max'
from "Order details" 
group by OrderID 
order by max(UnitPrice)

select ShipVia, count(OrderID) as 'liczba zamowien'
from Orders
group by ShipVia

/* 3 */
select OrderID, count(ProductID) as 'ilosc produktow'
from [Order Details]
group by OrderID
having count(ProductID) > 5 /* HAVING = filtruje dane po agregacji, WHERE = przed agregacj¹ */

select CustomerID, count(OrderID) as 'ilosc zamowien', sum(Freight)
from Orders
where year(OrderDate) = 1998 
group by CustomerID
having count(OrderID) > 8
order by sum(Freight) desc


/* 4 */
select OrderID, sum(UnitPrice*Quantity) as 'wartosc sprzedazy'
from [Order Details]
group by OrderID
order by sum(UnitPrice*Quantity) desc

select top 10 OrderID, sum(UnitPrice*Quantity) as 'wartosc sprzedazy'
from [Order Details]
group by OrderID
order by sum(UnitPrice*Quantity) desc


/* 5 */
select ProductID, sum(Quantity) as 'ilosc jednostek'
from [Order Details]
group by ProductID
having ProductID < 3

select ProductID, sum(Quantity) as 'ilosc jednostek'
from [Order Details]
group by ProductID
order by ProductID

select ProductID, sum(Quantity*UnitPrice) as 'cena'
from [Order Details]
group by ProductID
having sum(Quantity) > 250
order by ProductID

/* 6 */
select EmployeeID, count(OrderID) as 'liczba obslugiwanych zamowien'
from [Orders]
group by EmployeeID
order by EmployeeID

select EmployeeID, sum(Freight) as 'oplaty'
from [Orders]
group by EmployeeID
order by EmployeeId

select EmployeeID, sum(Freight) as 'oplaty'
from [Orders]
where year(OrderDate) = 1996 or year(OrderDate) = 1997
group by EmployeeID
order by EmployeeID

/* 7 */
select EmployeeID, count(OrderID) as 'ilosc zamowien', year(OrderDate) as 'rok zamownienia', month(OrderDate) as 'miesiac zamowienia'
from [Orders]
group by EmployeeID, year(OrderDate), month(OrderDate)
order by EmployeeID, year(OrderDate), month(OrderDate)

select CategoryID, min(UnitPrice) as 'minimalna cena', max(UnitPrice) as 'maksymalna cena'
from Products
group by CategoryID

select City, count(CustomerID) as 'ilosc klienta'
from Customers
where Country = 'Brazil'
group by City
having count(CustomerID) > 1

select Title, Country, count(EmployeeID) as 'liczba pracownikow'
from Employees
group by Title, Country
order by Title, Country

select Title, Country, avg(DATEDIFF(YEAR, BirthDate, GETDATE())) as 'sredni wiek pracownikow',
min(DATEDIFF(YEAR, BirthDate, GETDATE())) as 'najmlodszy pracownik',
max(DATEDIFF(YEAR, BirthDate, GETDATE())) as 'najstarszy pracownik'
from Employees
group by Title, Country
order by Title, Country 