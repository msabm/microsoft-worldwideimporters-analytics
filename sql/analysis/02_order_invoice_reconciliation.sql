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