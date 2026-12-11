USE AdventureWorks2025;

-- Fråga 1:

SELECT
SUM(c.LineTotal) AS Totalsales,
COALESCE(pc.Name, 'Saknar kategori') AS CategoryNames

FROM Sales.SalesOrderDetail AS c
LEFT JOIN Production.Product AS p
ON c.ProductID = p.ProductID

LEFT JOIN Production.ProductSubcategory AS ps
ON p.ProductSubcategoryID = ps.ProductSubcategoryID

LEFT JOIN Production.ProductCategory AS pc
ON ps.ProductCategoryID = pc.ProductCategoryID

GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY Totalsales DESC;


-- Fråga 2:

SELECT
SUM(s.LineTotal) AS TotalSales,
YEAR(OrderDate) AS År,
MONTH(OrderDate) AS Månad,
COUNT(DISTINCT s.SalesOrderID) AS AntalOrdrar,
MIN(OrderDate) AS FirstOrderDate,
MAX(OrderDate) AS LastOrderDate

FROM Sales.SalesOrderDetail AS s
LEFT JOIN Sales.SalesOrderHeader AS o
ON s.SalesOrderID = o.SalesOrderID

GROUP BY YEAR(OrderDate), MONTH(OrderDate)

ORDER BY År, Månad;


-- Fråga 3:

SELECT
SUM(sd.LineTotal) AS TotalSales,
COALESCE(st.Name, 'Saknar region') AS Region,
COUNT(DISTINCT so.CustomerID) AS UniqueCustomers

FROM Sales.SalesOrderDetail AS sd
LEFT JOIN Sales.SalesOrderHeader AS so
ON sd.SalesOrderID = so.SalesOrderID

LEFT JOIN Sales.SalesTerritory AS st
ON so.TerritoryID = st.TerritoryID

GROUP BY st.Name
ORDER BY TotalSales DESC;

-- Kontrollera kundantalet i en av regionerna.

SELECT
COALESCE(st.Name, 'Saknar region') AS Region,
COUNT(DISTINCT so.CustomerID) AS UniqueCustomers,
COUNT(so.CustomerID) AS OrderRows

FROM Sales.SalesOrderDetail AS sd
LEFT JOIN Sales.SalesOrderHeader AS so
ON sd.SalesOrderID = so.SalesOrderID

LEFT JOIN Sales.SalesTerritory AS st
ON so.TerritoryID = st.TerritoryID

WHERE st.TerritoryID = 4

GROUP BY st.Name;

-- Total försäljningsbelopp

SELECT
    SUM(LineTotal) AS TotalSales
FROM Sales.SalesOrderDetail;

-- Försäljning kategori inom tidsperiod

SELECT
SUM(c.LineTotal) AS Totalsales,
COALESCE(pc.Name, 'Saknar kategori') AS CategoryNames

FROM Sales.SalesOrderDetail AS c
LEFT JOIN Production.Product AS p
ON c.ProductID = p.ProductID

LEFT JOIN Production.ProductSubcategory AS ps
ON p.ProductSubcategoryID = ps.ProductSubcategoryID

LEFT JOIN Production.ProductCategory AS pc
ON ps.ProductCategoryID = pc.ProductCategoryID

LEFT JOIN Sales.SalesOrderHeader AS soh
ON c.SalesOrderID = soh.SalesOrderID

WHERE soh.OrderDate >= '2022-06-01'
AND soh.OrderDate < '2022-07-01'

GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY Totalsales DESC;

-- Total försäljning inom tidsperiod
SELECT
CASE
WHEN SUM(c.LineTotal) IS NULL THEN 0
ELSE SUM(c.LineTotal)
END AS TotalSales

FROM Sales.SalesOrderDetail AS c
LEFT JOIN Sales.SalesOrderHeader AS soh
ON c.SalesOrderID = soh.SalesOrderID

WHERE soh.OrderDate >= '2023-05-01'
AND soh.OrderDate < '2023-05-30'

-- Tidsperiod 2

SELECT
CASE
WHEN SUM(c.LineTotal) IS NULL THEN 0
ELSE SUM(c.LineTotal)
END AS TotalSales

FROM Sales.SalesOrderDetail AS c
LEFT JOIN Sales.SalesOrderHeader AS soh
ON c.SalesOrderID = soh.SalesOrderID

WHERE soh.OrderDate >= '2024-05-01'
AND soh.OrderDate < '2024-05-30'

-- Tidsperiod 3

SELECT
CASE
WHEN SUM(c.LineTotal) IS NULL THEN 0
ELSE SUM(c.LineTotal)
END AS TotalSales

FROM Sales.SalesOrderDetail AS c
LEFT JOIN Sales.SalesOrderHeader AS soh
ON c.SalesOrderID = soh.SalesOrderID

WHERE soh.OrderDate >= '2025-05-01'
AND soh.OrderDate < '2025-05-30'
