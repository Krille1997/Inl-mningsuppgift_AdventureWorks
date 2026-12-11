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

SELECT SUM(LineTotal) AS TotalSales
FROM Sales.SalesOrderDetail;


-- Fråga 2:

SELECT
SUM(s.LineTotal) AS TotalSales,
YEAR(OrderDate) AS År,
MONTH(OrderDate) AS Månad,
COUNT(DISTINCT s.SalesOrderID) AS AntalOrdrar

FROM Sales.SalesOrderDetail AS s
LEFT JOIN Sales.SalesOrderHeader AS o
ON s.SalesOrderID = o.SalesOrderID

GROUP BY YEAR(OrderDate), MONTH(OrderDate)

ORDER BY År, Månad;


-- Fråga 3:

SELECT
SUM(sd.LineTotal) AS TotalSales,
COALESCE(st.Name, 'Saknar region') AS Region,
COUNT(DISTINCT so.CustomerID) AS UniqeCustomers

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
COUNT(DISTINCT so.CustomerID) AS UniqeCustomers

FROM Sales.SalesOrderDetail AS sd
LEFT JOIN Sales.SalesOrderHeader AS so
ON sd.SalesOrderID = so.SalesOrderID

LEFT JOIN Sales.SalesTerritory AS st
ON so.TerritoryID = st.TerritoryID

WHERE st.TerritoryID = 4

GROUP BY st.Name;