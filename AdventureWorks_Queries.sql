USE AdventureWorks2012;
GO

SELECT *
FROM Person.Person;

-- Question 1
SELECT *
FROM Person.Person
WHERE FirstName = 'Michael'
AND LastName = 'Smith';

-- Question 2
SELECT *
FROM Person.Person
WHERE FirstName = 'John'
OR FirstName = 'David';

-- Question 3
SELECT *
FROM Person.Person
WHERE FirstName <> 'John';

SELECT
    P.*,
    E.EmailAddress,
    PP.PhoneNumber,
    PNT.Name AS PhoneNumberType
FROM Person.Person AS P

LEFT JOIN Person.EmailAddress AS E
    ON P.BusinessEntityID = E.BusinessEntityID

LEFT JOIN Person.PersonPhone AS PP
    ON P.BusinessEntityID = PP.BusinessEntityID

LEFT JOIN Person.PhoneNumberType AS PNT
    ON PP.PhoneNumberTypeID = PNT.PhoneNumberTypeID;

--- Question: Get the details of the Sales Header orders made in May 2011.

    SELECT *
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2011-05-01'
  AND OrderDate < '2011-06-01';


-- Question: Get the details of Sales Details orders made in May 2011.

SELECT
    H.SalesOrderID,
    H.OrderDate,
    D.ProductID,
    D.OrderQty,
    D.UnitPrice,
    D.LineTotal
FROM Sales.SalesOrderHeader AS H
INNER JOIN Sales.SalesOrderDetail AS D
    ON H.SalesOrderID = D.SalesOrderID
WHERE H.OrderDate >= '2011-05-01'
  AND H.OrderDate < '2011-06-01';


-- Question: Get the total sales made in May 2011.




SELECT
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2011-05-01'
  AND OrderDate < '2011-06-01';


  --- Get the total sales made in the year 2011 by month order by increasing sales.

   SELECT
    MONTH(OrderDate) AS SalesMonth,
    DATENAME(MONTH, OrderDate) AS MonthName,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
WHERE OrderDate >= '2011-01-01'
  AND OrderDate < '2012-01-01'
GROUP BY
    MONTH(OrderDate),
    DATENAME(MONTH, OrderDate)
ORDER BY TotalSales ASC;


-- Get the total sales made to the customer with FirstName='Gustavo' and LastName =' Achong'

SELECT
    P.FirstName,
    P.LastName,
    C.CustomerID,
    SUM(SOH.TotalDue) AS TotalSales
FROM Person.Person AS P
INNER JOIN Sales.Customer AS C
    ON P.BusinessEntityID = C.PersonID
INNER JOIN Sales.SalesOrderHeader AS SOH
    ON C.CustomerID = SOH.CustomerID
WHERE P.FirstName = 'Gustavo'
  AND P.LastName = 'Achong'
GROUP BY
    P.FirstName,
    P.LastName,
    C.CustomerID;

