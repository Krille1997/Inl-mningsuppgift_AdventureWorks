USE AdventureWorks2025;

-- Försäljning per produktkategori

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


-- Försäljning per månad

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


-- Försäljning och kunder per region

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
COUNT(*) AS OrderRows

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

-- Försäljning inom två tidsperiod samtidigt

SELECT
COALESCE(pc.Name, 'Saknar kategori') AS CategoryNames,
SUM(c.LineTotal) AS Totalsales,

SUM(CASE
WHEN soh.OrderDate >= '2022-06-01'
AND soh.OrderDate < '2022-07-01'
THEN c.LineTotal
ELSE 0
END) AS Period_A,

SUM(CASE
WHEN soh.OrderDate >= '2024-05-01'
AND soh.OrderDate < '2024-06-01'
THEN c.LineTotal
ELSE 0
END) AS Period_B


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
OR
soh.OrderDate >= '2024-05-01'
AND soh.OrderDate < '2024-06-01'


GROUP BY COALESCE(pc.Name, 'Saknar kategori')
ORDER BY Totalsales DESC

-- Lokalisera om det finns NULL i någon katekori

SELECT
YEAR(o.OrderDate) AS År,
MONTH(o.OrderDate) AS Månad,

SUM(CASE WHEN pc.Name = 'Bikes'
THEN s.LineTotal END) AS Bikes,

SUM(CASE WHEN pc.Name = 'Components'
THEN s.LineTotal END) AS Components,

SUM(CASE WHEN pc.Name = 'Clothing'
THEN s.LineTotal END) AS Clothing,

SUM(CASE WHEN pc.Name = 'Accessories'
THEN s.LineTotal END) AS Accessories

FROM Sales.SalesOrderDetail AS s
LEFT JOIN Sales.SalesOrderHeader AS o
ON s.SalesOrderID = o.SalesOrderID

LEFT JOIN Production.Product AS p
ON s.ProductID = p.ProductID

LEFT JOIN Production.ProductSubcategory AS ps
ON p.ProductSubcategoryID = ps.ProductSubcategoryID

LEFT JOIN Production.ProductCategory AS pc
ON ps.ProductCategoryID = pc.ProductCategoryID

GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
ORDER BY År, Månad;