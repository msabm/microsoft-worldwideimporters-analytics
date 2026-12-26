/*
Investigating whether orders have multiple or no invoices
*/


USE WideWorldImporters;
GO


-- Total Orders
SELECT COUNT(*) AS TotalOrders,
	COUNT(DISTINCT OrderId) AS UniqueOrders
FROM Sales.Invoices;
GO


-- Orders without invoices
SELECT o.OrderID,
	o.OrderDate,
	o.CustomerID
FROM Sales.Orders AS o
LEFT JOIN Sales.Invoices as i
	ON o.OrderID = i.OrderID
WHERE i.OrderID IS NULL
ORDER BY o.OrderDate DESC;


-- Orders with multiple inovies
SELECT OrderID,
	COUNT(*) AS InvoiceCount
FROM Sales.Invoices
GROUP BY OrderID
HAVING COUNT(*) > 1
ORDER BY InvoiceCount DESC;
-- based on the first query there should be no repeated invoices


-- Summarising
SELECT COUNT(*) AS TotalOrders,
	COUNT(i.OrderID) AS OrdersWithInvoices,
	COUNT(*) - COUNT(i.OrderID) AS OrderWithoutInvoices,
	CAST(COUNT(i.OrderID) * 100.00 / COUNT(*) AS DECIMAL(5, 2)) AS InvoicedOrderPercentage
FROM Sales.Orders AS o
LEFT JOIN Sales.Invoices AS i
	ON o.OrderID = i.OrderID;
-- inconsistent number of orders in Orders and Invoices tables


-- Checking for certain columns to exist
SELECT COLUMN_NAME,
	DATA_TYPE,
	IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Sales' AND TABLE_NAME = 'Orders'
ORDER BY ORDINAL_POSITION;
GO


-- Profiling unmatched orders
SELECT COUNT(*) AS UninvoicedOrders,
	SUM(CASE WHEN PickingCompletedWhen IS NULL THEN 1
		ELSE 0 END) AS NotPicked,
	SUM(CASE WHEN PickingCompletedWhen IS NOT NULL THEN 1
		ELSE 0 END) AS PickingCompleted
FROM Sales.Orders AS o
WHERE NOT EXISTS(
	SELECT 1
	FROM Sales.Invoices AS i
	WHERE i.OrderID = o.OrderID);
-- all these uninvoiced orders have not been picked yet


-- Investigating order dates to see if unmatched orders are from a particular time
SELECT YEAR(o.OrderDate) AS OrderYear,
	COUNT(*) AS UninvoicedOrders
FROM Sales.Orders AS o
WHERE NOT EXISTS(
	SELECT 1
	FROM Sales.Invoices AS i
	WHERE i.OrderID = o.OrderID
	)
GROUP BY YEAR(o.OrderDate)
ORDER BY OrderYear;
-- the uninvoiced orders are spread over 4 years


-- Percentage of uninvoiced orders as a whole dataset
SELECT COUNT(*) AS TotalOrders,
	SUM(CASE WHEN i.OrderID IS NULL THEN 1 
	ELSE 0 END) AS UninvoicedOrders,
	CAST(SUM(CASE WHEN i.OrderID IS NULL THEN 1.0 
	ELSE 0 END) * 100.00 / COUNT(*) AS DECIMAL(5, 2)) AS UninvoicedOrderPercentage
FROM Sales.Orders AS o
LEFT JOIN Sales.Invoices AS i
	ON o.OrderID = i.OrderID;


-- Percentage of uninvoiced orders per year
SELECT YEAR(o.OrderDate) AS OrderYear,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN i.OrderID IS NULL THEN 1
        ELSE 0 END) AS UninvoicedOrders,
    CAST(SUM(CASE
            WHEN i.OrderID IS NULL THEN 1.0
            ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5, 2)) AS UninvoicedPercentage
FROM Sales.Orders AS o
LEFT JOIN Sales.Invoices AS i
    ON o.OrderID = i.OrderID
GROUP BY YEAR(o.OrderDate)
ORDER BY OrderYear;