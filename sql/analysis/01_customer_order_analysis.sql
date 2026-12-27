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
GO


-- Customers that never placed an order
SELECT COUNT(*) AS CustomersWithoutOrders
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;
-- there are no customers in the database that have never placed an order