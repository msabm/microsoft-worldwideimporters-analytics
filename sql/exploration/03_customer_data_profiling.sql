/*
Sales customer data profiling
*/


USE WideWorldImporters;
GO


SELECT COUNT(*) AS TotalCustomers,
	COUNT(DISTINCT CustomerID) AS UniqueCustomerIDs
FROM Sales.Customers;
GO


SELECT cc.CustomerCategoryName,
	COUNT(*) AS CustomerCount
FROM Sales.Customers AS c
INNER JOIN Sales.CustomerCategories AS cc
	ON c.CustomerCategoryID = cc.CustomerCategoryID
GROUP BY cc.CustomerCategoryName
ORDER BY CustomerCount DESC;
GO


SELECT COUNT(*) AS TotalCustomers,
	SUM(CASE WHEN CustomerName IS NULL THEN 1 ELSE 0 END) AS MissingNames,
	SUM(CASE WHEN CustomerCategoryID IS NULL THEN 1 ELSE 0 END) AS MissingCategory,
	SUM(CASE WHEN DeliveryCityID IS NULL THEN 1 ELSE 0 END) MissingDeliveryCities
FROM Sales.Customers;
GO

