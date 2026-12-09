CREATE DATABASE IF NOT EXISTS data_digger_project;

USE data_digger_project;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(100)
);

INSERT INTO Customers VALUES
(1, 'Alice', 'alice@gmail.com', 'Ahmedabad'),
(2, 'Rahul', 'rahul@gmail.com', 'Surat'),
(3, 'Priya', 'priya@gmail.com', 'Rajkot'),
(4, 'Amit', 'amit@gmail.com', 'Junagadh'),
(5, 'Neha', 'neha@gmail.com', 'Vadodara');

SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Mumbai'
WHERE CustomerID = 1;

SELECT * FROM Customers;

DELETE FROM Customers
WHERE CustomerID = 5;

SELECT * FROM Customers;

SELECT * FROM Customers
WHERE Name = 'Alice';

CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2026-12-05', 1500.00),
(102, 2, '2026-11-30', 2500.00),
(103, 3, '2026-11-25', 800.00),
(104, 4, '2026-11-15', 3200.00),
(105, 1, '2026-10-26', 1200.00);

select * from Orders;


SELECT * FROM Orders
WHERE CustomerID = 1;

UPDATE Orders
SET TotalAmount = 2000.00
WHERE OrderID = 101;

DELETE FROM Orders
WHERE OrderID = 105;

SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

SELECT
MAX(TotalAmount) AS Highest_Amount,
MIN(TotalAmount) AS Lowest_Amount,
AVG(TotalAmount) AS Average_Amount
FROM Orders;


CREATE TABLE IF NOT EXISTS Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products VALUES
(201, 'Laptop', 50000, 10),
(202, 'Mobile', 15000, 20),
(203, 'Keyboard', 800, 15),
(204, 'Mouse', 500, 0),
(205, 'Monitor', 12000, 8);

select * from Products;

SELECT * FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 55000
WHERE ProductID = 201;


DELETE FROM Products
WHERE Stock = 0;


SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;


SELECT
MAX(Price) AS Most_Expensive,
MIN(Price) AS Cheapest
FROM Products;


CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails VALUES
(1, 101, 201, 1, 55000.00),
(2, 101, 202, 2, 30000.00),
(3, 102, 203, 2, 1600.00),
(4, 103, 205, 1, 12000.00),
(5, 104, 201, 1, 55000.00);

SELECT * FROM OrderDetails;



SELECT *
FROM OrderDetails
WHERE OrderID = 101;

M()

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;



SELECT
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantity
FROM OrderDetails od
JOIN Products p
ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantity DESC
LIMIT 3;


SELECT
    ProductID,
    COUNT(*) AS TotalTimesSold
FROM OrderDetails
WHERE ProductID = 201
GROUP BY ProductID;