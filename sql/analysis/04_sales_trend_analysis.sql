/*
Analysing the sales trends
*/


USE WideWorldImporters;
GO

SELECT COLUMN_NAME,
	DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Sales' AND TABLE_NAME = 'Invoices'
ORDER BY ORDINAL_POSITION;


-- Annual revenue trend
SELECT YEAR(i.InvoiceDate) AS [Year],
	COUNT(i.InvoiceID) AS Invoices,
	SUM(il.Quantity) AS UnitsSold,
	ROUND(SUM(il.ExtendedPrice - il.TaxAmount) / 1000000.0, 2) AS [RevenueExclTax(m)],
	ROUND(SUM(il.LineProfit), 2) AS TotalProfit
FROM Sales.Invoices as i
LEFT JOIN Sales.InvoiceLines il
	ON i.InvoiceID = il.InvoiceID
GROUP BY YEAR(i.InvoiceDate)
ORDER BY [Year];


-- Understanding Credit Notes and including it in our calculation
SELECT IsCreditNote,
	COUNT(*) AS InvoiceCount
FROM Sales.Invoices
GROUP BY IsCreditNote;
-- There are no Credit Notes at all so we dont need to account that for this dataset calculations


-- Checking how many dates are included for each year
SELECT YEAR(InvoiceDate) AS Year,
	MIN(InvoiceDate) AS FirstInvoiceDate,
	MAX(InvoiceDate) AS LastInvoiceDate
FROM Sales.Invoices
GROUP BY YEAR(InvoiceDate);