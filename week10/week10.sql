USE company;

# 1) Shows the customer locations.
SELECT CustomerID, CustomerName, Address, City, PostalCode, Country
FROM Customers;

# 2) Total quantity ordered for each product.
SELECT p.ProductID, p.ProductName, IFNULL(SUM(od.Quantity), 0) AS TotalQuantity
FROM Products p
LEFT JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantity DESC;

# 3) Countries With the Most Customers.
SELECT Country, COUNT(CustomerID) AS CustomerCount
FROM Customers
GROUP BY Country
ORDER BY CustomerCount DESC;

# 4) Orders with Shipper Information.
SELECT o.OrderID, o.CustomerID, o.EmployeeID, o.OrderDate, s.ShipperID, s.ShipperName, s.Phone
FROM Orders o
JOIN Shippers s ON o.ShipperID = s.ShipperID
ORDER BY o.OrderID;
