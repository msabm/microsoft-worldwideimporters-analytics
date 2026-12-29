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
	ROUND(SUM(il.LineProfit) / NULLIF(SUM(ExtendedPrice), 0) * 100.0, 2) AS 'ProfitMargin %'
FROM Sales.InvoiceLines il
INNER JOIN Warehouse.StockItems si
	ON il.StockItemID = si.StockItemID
GROUP BY il.StockItemID, si.StockItemName
ORDER BY [ProfitMargin %] DESC;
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