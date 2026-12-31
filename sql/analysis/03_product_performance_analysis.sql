/*
Understanding product revenue and profits
*/

USE WideWorldImporters;
GO


-- Finding revenue for each product
SELECT TOP(10) il.StockItemID AS ProductCode,
	si.StockItemName AS ProductName,
	SUM(il.Quantity) AS UnitsSold,
	SUM(il.ExtendedPrice) AS TotalRevenue
FROM Sales.InvoiceLines il
INNER JOIN Warehouse.StockItems si
	ON il.StockItemID = si.StockItemID
GROUP BY il.StockItemID, si.StockItemName
ORDER BY TotalRevenue DESC;


-- Finding profit for each product
SELECT TOP(10) il.StockItemID AS ProductCode,
	si.StockItemName AS ProductName,
	SUM(il.Quantity) AS UnitsSold,
	ROUND(SUM(il.ExtendedPrice) / 1000000.0, 2) AS 'TotalRevenue (m)',
	ROUND(SUM(il.LineProfit) / 1000000.0, 2) AS 'TotalProfit (m)'
FROM Sales.InvoiceLines il
INNER JOIN Warehouse.StockItems si
	ON il.StockItemID = si.StockItemID
GROUP BY il.StockItemID, si.StockItemName
ORDER BY SUM(il.LineProfit) DESC;


-- Adding profit margin
SELECT TOP(10) il.StockItemID AS ProductCode,
	si.StockItemName AS ProductName,
	SUM(il.Quantity) AS UnitsSold,
	ROUND(SUM(il.ExtendedPrice) / 1000000.0, 2) AS 'TotalRevenue (m)',
	ROUND(SUM(il.LineProfit) / 1000000.0, 2) AS 'TotalProfit (m)',
	ROUND(SUM(il.LineProfit) / NULLIF(SUM(ExtendedPrice), 0) * 100.0, 2) AS ProfitMargin
FROM Sales.InvoiceLines il
INNER JOIN Warehouse.StockItems si
	ON il.StockItemID = si.StockItemID
GROUP BY il.StockItemID, si.StockItemName
ORDER BY ProfitMargin DESC;
-- All items except the top 1 has same profit margin


-- Investigating the case
SELECT StockItemID,
	Quantity,
	UnitPrice,
	ExtendedPrice,
	LineProfit
FROM Sales.InvoiceLines
WHERE StockItemID IN (136, 120)
ORDER BY StockItemID;


-- Investigating pricing calculation
SELECT TOP(10) StockItemID,
	Quantity,
	UnitPrice,
	TaxRate,
	TaxAmount,
	ExtendedPrice,
	LineProfit
FROM Sales.InvoiceLines
WHERE StockItemID = 120;


-- calculating profit margin excluding tax
SELECT DISTINCT il.StockItemID AS ProductCode,
	si.StockItemName AS ProductName,
	SUM(il.Quantity) AS UnitsSold,
	ROUND(SUM(il.ExtendedPrice - il.TaxAmount) / 1000000.0, 2) AS 'RevenueExclTax (m)',
	ROUND(SUM(il.LineProfit) / SUM(il.ExtendedPrice - il.TaxAmount) * 100.0, 2) AS ProfitMarginExclTax
FROM Sales.InvoiceLines il
INNER JOIN Warehouse.StockItems si
	ON il.StockItemID = si.StockItemID
GROUP BY il.StockItemID, si.StockItemName
ORDER BY ProfitMarginExclTax DESC;


-- Investigating loss making products
SELECT il.StockItemID as ProductCode,
	si.StockItemName as ProductName,
	si.RecommendedRetailPrice,
	SUM(il.Quantity) AS UnitsSold,
	MIN(il.UnitPrice) AS MinUnitPrice,
	MAX(il.UnitPrice) AS MaxUnitPrice,
	ROUND(SUM(il.ExtendedPrice - il.TaxAmount) / 1000000.0, 2) AS 'RevenueExclTax (m)',
	ROUND(SUM(il.LineProfit), 2) AS 'TotalProfit',
	ROUND(SUM(il.LineProfit) / SUM(il.Quantity), 2) AS 'ProfitPerUnit'
FROM Sales.InvoiceLines il
INNER JOIN Warehouse.StockItems si
	ON il.StockItemID = si.StockItemID
WHERE il.StockItemID IN (142, 143, 144, 145, 146, 147, 148, 149)
GROUP BY il.StockItemID, si.StockItemName, si.RecommendedRetailPrice
ORDER BY il.StockItemID;


-- Checking the stock item records and suppliers
SELECT StockItemID,
	StockItemName,
	UnitPrice,
	RecommendedRetailPrice,
	TypicalWeightPerUnit,
	SupplierID,
	LeadTimeDays
FROM Warehouse.StockItems
WHERE StockItemID BETWEEN 142 AND 149
ORDER BY StockItemID;