<div align="center">

# 💎 PR.1 DATA DIGGER

### MySQL Database Management Project

<p>
  <img src="https://img.shields.io/badge/Database-MySQL%208.0-00758F?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Project-SQL%20Practice-6C5CE7?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Status-Completed-16A085?style=for-the-badge" />
</p>

**A relational database project for managing customers, orders, products, and order details.**

</div>

---

## 📌 1. Project Overview

**Data Digger** is a MySQL-based database project. It demonstrates how to create and manage a relational database using SQL commands. The database contains four connected tables:

| No. | Table Name | Description |
|:---:|---|---|
| 🔹 01 | `Customers` | Stores customer information |
| 🔹 02 | `Orders` | Stores customer order information |
| 🔹 03 | `Products` | Stores product details, prices, and stock |
| 🔹 04 | `OrderDetails` | Stores products, quantities, and subtotals for each order |

## 🎯 2. Project Objectives

- Create a database using MySQL.
- Create tables with primary keys and foreign keys.
- Insert, update, delete, and retrieve records.
- Filter and sort records using SQL.
- Perform calculations using aggregate functions.
- Retrieve related information using `JOIN`.
- Analyze order and product data.

## 🧰 3. Technologies Used

| Technology | Purpose |
|---|---|
| 🐬 **MySQL 8.0** | Database management system |
| **SQL** | Creating tables and managing data |
| **Primary Key** | Uniquely identifies each record |
| **Foreign Key** | Connects related tables |
| **VS Code / MySQL Terminal** | Writing and executing SQL queries |

## 🗂️ 4. Database Structure

**Database Name:** `data_digger_project`

### Table 1 — Customers

| Column | Data Type | Key | Description |
|---|---|:---:|---|
| `CustomerID` | INT | 🔑 PK | Unique customer ID |
| `Name` | VARCHAR(50) | — | Customer name |
| `Email` | VARCHAR(100) | — | Customer email |
| `Address` | VARCHAR(100) | — | Customer address |

### Table 2 — Orders

| Column | Data Type | Key | Description |
|---|---|:---:|---|
| `OrderID` | INT | 🔑 PK | Unique order ID |
| `CustomerID` | INT | 🔗 FK | Customer who placed the order |
| `OrderDate` | DATE | — | Date of order |
| `TotalAmount` | DECIMAL(10,2) | — | Order amount |

### Table 3 — Products

| Column | Data Type | Key | Description |
|---|---|:---:|---|
| `ProductID` | INT | 🔑 PK | Unique product ID |
| `ProductName` | VARCHAR(50) | — | Product name |
| `Price` | DECIMAL(10,2) | — | Product price |
| `Stock` | INT | — | Available stock |

### Table 4 — OrderDetails

| Column | Data Type | Key | Description |
|---|---|:---:|---|
| `OrderDetailID` | INT | 🔑 PK | Unique order-detail ID |
| `OrderID` | INT | 🔗 FK | Related order |
| `ProductID` | INT | 🔗 FK | Related product |
| `Quantity` | INT | — | Quantity ordered |
| `SubTotal` | DECIMAL(10,2) | — | Subtotal for the order line |

## 🔗 5. Entity Relationship Diagram (ER Diagram)

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDERDETAILS : contains
    PRODUCTS ||--o{ ORDERDETAILS : included_in

    CUSTOMERS {
        INT CustomerID PK
        VARCHAR Name
        VARCHAR Email
        VARCHAR Address
    }
    ORDERS {
        INT OrderID PK
        INT CustomerID FK
        DATE OrderDate
        DECIMAL TotalAmount
    }
    PRODUCTS {
        INT ProductID PK
        VARCHAR ProductName
        DECIMAL Price
        INT Stock
    }
    ORDERDETAILS {
        INT OrderDetailID PK
        INT OrderID FK
        INT ProductID FK
        INT Quantity
        DECIMAL SubTotal
    }
```

## 💻 6. Complete SQL Source Code

> Run the following script in **MySQL 8.0 or later**. The invalid standalone `M()` text from the supplied code has been removed. Run the script once on a fresh project database; running the INSERT statements again will produce duplicate-primary-key errors.

<details>
<summary><b>📂 Click to expand — Full SQL Code</b></summary>

```sql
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

SELECT * FROM Orders;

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

SELECT * FROM Products;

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
```

</details>

## 📊 7. Query Results / Expected Outputs

The result tables below show the expected final data after the INSERT, UPDATE, and DELETE statements have been executed in sequence. The 30-day date-filter result assumes the system date is **8 December 2026**.

### 🟦 7.1 Customers — Final Records

| CustomerID | Name | Email | Address |
|:---:|---|---|---|
| 1 | Alice | alice@gmail.com | Mumbai |
| 2 | Rahul | rahul@gmail.com | Surat |
| 3 | Priya | priya@gmail.com | Rajkot |
| 4 | Amit | amit@gmail.com | Junagadh |

**Operations demonstrated:** `INSERT`, `SELECT`, `UPDATE`, `DELETE`, `WHERE`

### 🟪 7.2 Orders — Final Records

| OrderID | CustomerID | OrderDate | TotalAmount |
|:---:|:---:|---|---:|
| 101 | 1 | 2026-12-05 | 2000.00 |
| 102 | 2 | 2026-11-30 | 2500.00 |
| 103 | 3 | 2026-11-25 | 800.00 |
| 104 | 4 | 2026-11-15 | 3200.00 |

**Aggregate function output**

| Highest_Amount | Lowest_Amount | Average_Amount |
|---:|---:|---:|
| 3200.00 | 800.00 | 2125.00 |

**Operations demonstrated:** `WHERE`, `DATE_SUB()`, `CURDATE()`, `MAX()`, `MIN()`, `AVG()`

### 🟩 7.3 Products — Final Records

| ProductID | ProductName | Price | Stock |
|:---:|---|---:|---:|
| 201 | Laptop | 55000.00 | 10 |
| 202 | Mobile | 15000.00 | 20 |
| 203 | Keyboard | 800.00 | 15 |
| 205 | Monitor | 12000.00 | 8 |

**Price summary**

| Most_Expensive | Cheapest |
|---:|---:|
| 55000.00 | 800.00 |

**Operations demonstrated:** `ORDER BY`, `UPDATE`, `DELETE`, `BETWEEN`, `MAX()`, `MIN()`

### 🟨 7.4 OrderDetails — Inserted Records

| OrderDetailID | OrderID | ProductID | Quantity | SubTotal |
|:---:|:---:|:---:|---:|---:|
| 1 | 101 | 201 | 1 | 55000.00 |
| 2 | 101 | 202 | 2 | 30000.00 |
| 3 | 102 | 203 | 2 | 1600.00 |
| 4 | 103 | 205 | 1 | 12000.00 |
| 5 | 104 | 201 | 1 | 55000.00 |

**Specific order output — OrderID 101**

| OrderDetailID | OrderID | ProductID | Quantity | SubTotal |
|:---:|:---:|:---:|---:|---:|
| 1 | 101 | 201 | 1 | 55000.00 |
| 2 | 101 | 202 | 2 | 30000.00 |

**Total revenue output**

| TotalRevenue |
|---:|
| **153600.00** |

**Top 3 most ordered products output**

| ProductID | ProductName | TotalQuantity |
|:---:|---|---:|
| 201 | Laptop | 2 |
| 202 | Mobile | 2 |
| 203 | Keyboard | 2 |

**Product 201 count output**

| ProductID | TotalTimesSold |
|:---:|---:|
| 201 | 2 |

**Operations demonstrated:** `SUM()`, `JOIN`, `GROUP BY`, `ORDER BY`, `LIMIT`, `COUNT()`

## 🧠 8. SQL Concepts Covered

| SQL Concept | Use in This Project |
|---|---|
| `CREATE DATABASE` | Creates the project database |
| `CREATE TABLE` | Creates the four tables |
| `PRIMARY KEY` | Uniquely identifies table records |
| `FOREIGN KEY` | Creates relationships between tables |
| `INSERT INTO` | Adds sample records |
| `SELECT` | Displays records |
| `UPDATE` | Changes existing records |
| `DELETE` | Removes selected records |
| `WHERE` | Filters records |
| `ORDER BY` | Sorts records |
| `BETWEEN` | Filters a range of values |
| `SUM()` | Calculates total revenue |
| `MAX()` / `MIN()` | Finds highest and lowest values |
| `AVG()` | Calculates average amount |
| `COUNT()` | Counts matching detail rows |
| `JOIN` | Combines related table data |
| `GROUP BY` | Groups product records |
| `LIMIT` | Restricts the number of returned rows |

## ▶️ 9. How to Run the Project

1. Open the MySQL terminal.
2. Connect to your MySQL server.
3. Execute the complete SQL script from Section 6.
4. Verify the database and tables using:

```sql
USE data_digger_project;
SHOW TABLES;
```

5. View the final records:

```sql
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Products;
SELECT * FROM OrderDetails;
```

> **Note:** `mysql>` is the MySQL prompt. Run SQL commands inside MySQL, not directly in PowerShell.

## 🏁 10. Conclusion

The **PR.1 Data Digger** project demonstrates the practical use of MySQL for relational database creation and management. It includes four connected tables and applies SQL operations such as CRUD, filtering, sorting, aggregate functions, joins, and grouping.

Through this project, practical knowledge of database structure, relationships, and data retrieval is demonstrated.

---

<div align="center">

### ✨ PROJECT COMPLETED ✨

**PR.1 DATA DIGGER | MYSQL DATABASE PROJECT**

*Learn • Practice • Query • Analyze*

</div>
