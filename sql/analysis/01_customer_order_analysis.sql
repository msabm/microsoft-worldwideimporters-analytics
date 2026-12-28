/*
Identifying customers by order volume
*/


USE WideWorldImporters;
GO

SELECT c.CustomerID,
    c.CustomerName,
    COUNT(o.OrderID) AS TotalOrders
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalOrders DESC;


-- Customers that never placed an order
SELECT COUNT(*) AS CustomersWithoutOrders
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;
-- there are no customers in the database that have never placed an order


-- Extracting customers with over 100 orders
SELECT c.CustomerID,
    c.CustomerName,
    COUNT(*) AS TotalOrders
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(*) > 100
ORDER BY TotalOrders DESC;



SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE
    (TABLE_SCHEMA = 'Sales' AND TABLE_NAME = 'InvoiceLines')
    OR
    (TABLE_SCHEMA = 'Warehouse' AND TABLE_NAME = 'StockItems')
ORDER BY TABLE_SCHEMA, TABLE_NAME, ORDINAL_POSITION;