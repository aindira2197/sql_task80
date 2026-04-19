CREATE TABLE Customers (
  CustomerID int,
  CustomerName varchar(255),
  ContactName varchar(255),
  Country varchar(255)
);

CREATE TABLE Orders (
  OrderID int,
  CustomerID int,
  OrderDate datetime
);

CREATE TABLE OrderDetails (
  OrderID int,
  ProductID int,
  Quantity int
);

CREATE TABLE Products (
  ProductID int,
  ProductName varchar(255),
  UnitPrice decimal(10, 2)
);

INSERT INTO Customers (CustomerID, CustomerName, ContactName, Country)
VALUES (1, 'John Doe', 'John Doe', 'USA'),
       (2, 'Jane Doe', 'Jane Doe', 'Canada'),
       (3, 'Bob Smith', 'Bob Smith', 'Mexico');

INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES (1, 1, '2020-01-01'),
       (2, 1, '2020-01-15'),
       (3, 2, '2020-02-01'),
       (4, 3, '2020-03-01');

INSERT INTO OrderDetails (OrderID, ProductID, Quantity)
VALUES (1, 1, 10),
       (1, 2, 20),
       (2, 3, 30),
       (3, 1, 40),
       (4, 2, 50);

INSERT INTO Products (ProductID, ProductName, UnitPrice)
VALUES (1, 'Product A', 10.99),
       (2, 'Product B', 20.99),
       (3, 'Product C', 30.99);

SELECT c.CustomerName, o.OrderID, od.ProductID, p.ProductName, od.Quantity, p.UnitPrice
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE c.Country = 'USA'
AND o.OrderDate >= '2020-01-01'
AND od.Quantity > 10
ORDER BY c.CustomerName, o.OrderID, p.ProductName;

CREATE VIEW CustomerOrders AS
SELECT c.CustomerName, o.OrderID, SUM(od.Quantity * p.UnitPrice) AS TotalOrderValue
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerName, o.OrderID;

SELECT * FROM CustomerOrders
WHERE TotalOrderValue > 100
ORDER BY CustomerName, OrderID;

CREATE INDEX idx_CustomerID ON Customers (CustomerID);
CREATE INDEX idx_OrderID ON Orders (OrderID);
CREATE INDEX idx_ProductID ON Products (ProductID);

SELECT c.CustomerName, o.OrderID, od.ProductID, p.ProductName, od.Quantity, p.UnitPrice
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE c.Country = 'USA'
AND o.OrderDate >= '2020-01-01'
AND od.Quantity > 10
ORDER BY c.CustomerName, o.OrderID, p.ProductName
OPTION (MAXDOP 4);

SELECT c.CustomerName, o.OrderID, od.ProductID, p.ProductName, od.Quantity, p.UnitPrice
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE c.Country = 'USA'
AND o.OrderDate >= '2020-01-01'
AND od.Quantity > 10
ORDER BY c.CustomerName, o.OrderID, p.ProductName
OPTION (FAST 10);

CREATE PROCEDURE sp_GetCustomerOrders
AS
BEGIN
  SELECT c.CustomerName, o.OrderID, od.ProductID, p.ProductName, od.Quantity, p.UnitPrice
  FROM Customers c
  JOIN Orders o ON c.CustomerID = o.CustomerID
  JOIN OrderDetails od ON o.OrderID = od.OrderID
  JOIN Products p ON od.ProductID = p.ProductID
  WHERE c.Country = 'USA'
  AND o.OrderDate >= '2020-01-01'
  AND od.Quantity > 10
  ORDER BY c.CustomerName, o.OrderID, p.ProductName;
END;

EXEC sp_GetCustomerOrders;