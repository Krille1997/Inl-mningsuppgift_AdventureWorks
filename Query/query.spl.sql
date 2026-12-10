USE AdventureWorks2025;

SELECT TOP 10 *
FROM Sales.SalesOrderDetail;

SELECT TOP 10 ProductID, Name, ProductSubcategoryID
FROM Production.Product
WHERE ProductSubcategoryID IS NOT NULL;

SELECT TOP 10 *
FROM Production.Product;

SELECT TOP 10 *
FROM Production.ProductSubcategory;

SELECT *
FROM Production.ProductCategory;

SELECT TOP 10
c.SalesOrderDetailID,
c.ProductID,
p.Name,
SUM(c.LineTotal) AS Totalsales
p.ProductSubcategoryID,
ps.Name AS SubcategoryName,
COUNT(pc.ProductCategoryID),
pc.Name AS CategoryName

FROM Sales.SalesOrderDetail AS c
LEFT JOIN Production.Product AS p
ON c.ProductID = p.ProductID

LEFT JOIN Production.ProductSubcategory AS ps
ON p.ProductSubcategoryID = ps.ProductSubcategoryID

LEFT JOIN Production.ProductCategory AS pc
ON ps.ProductCategoryID = pc.ProductCategoryID

GROUP BY pc.ProductCategoryID;


'Fråga 1:'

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



'Fråga 2:'

SELECT TOP 5 *
FROM Sales.SalesOrderDetail;

SELECT TOP 5 *
FROM Sales.SalesOrderHeader;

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


'Fråga 3:'

SELECT TOP 5 *
FROM Sales.SalesOrderDetail

SELECT TOP 5 *
FROM Sales.SalesOrderHeader

SELECT TOP 5 *
FROM Sales.SalesTerritory