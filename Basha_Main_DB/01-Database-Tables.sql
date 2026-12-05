CREATE DATABASE Basha_Main_DB;
GO
USE Basha_Main_DB;
GO

CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  Name VARCHAR(50),
  City VARCHAR(50)
);

CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(50),
  Price INT
);

CREATE TABLE Sales (
  SaleID INT PRIMARY KEY,
  CustomerID INT,
  ProductID INT,
  Qty INT,
  SaleDate DATE
);
GO

INSERT INTO Customers VALUES (1, 'Basha', 'Hyderabad'), (2, 'Ramu', 'Bengaluru');
INSERT INTO Products VALUES (101, 'Laptop', 50000), (102, 'Mobile', 20000);
INSERT INTO Sales VALUES (1, 1, 101, 1, '2026-12-05'), (2, 2, 102, 2, '2026-12-05');
GO
