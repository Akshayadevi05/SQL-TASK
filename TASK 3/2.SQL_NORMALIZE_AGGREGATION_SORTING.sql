-- 1. CREATE SAMPLE TABLE
CREATE TABLE Orders (
    OrderID INT,
    CustomerName VARCHAR(50),
    ProductName VARCHAR(50),
    Amount DECIMAL(10,2)
);

-- 2. INSERT SAMPLE DATA
INSERT INTO Orders VALUES
(1, 'John', 'Laptop', 800),
(2, 'Sarah', 'Mouse', 20),
(3, 'John', 'Laptop', 700),
(4, 'Ali', 'Keyboard', 50),
(5, 'Sarah', 'Mouse', 30);

-- =========================================
-- TASK 1: Normalize table into 2NF
-- =========================================

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50)
);

-- Orders_Normalized Table
CREATE TABLE Orders_Normalized (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductName VARCHAR(50),
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert sample data
INSERT INTO Customers VALUES
(1, 'John'),
(2, 'Sarah'),
(3, 'Ali');

INSERT INTO Orders_Normalized VALUES
(1, 1, 'Laptop', 800),
(2, 2, 'Mouse', 20),
(3, 1, 'Laptop', 700),
(4, 3, 'Keyboard', 50),
(5, 2, 'Mouse', 30);


-- TASK 2: Example of 3NF


CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    HOD VARCHAR(50)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments VALUES
(1, 'IT', 'Mr. Khan'),
(2, 'HR', 'Ms. Ahmed');

INSERT INTO Students VALUES
(101, 'Ali', 1),
(102, 'Sara', 2);


-- TASK 3: Find AVG() order price


SELECT AVG(Amount) AS Average_Order_Price
FROM Orders;


-- TASK 4: Group orders by ProductName
-- and show total sales


SELECT ProductName,
       SUM(Amount) AS Total_Sales
FROM Orders
GROUP BY ProductName;


-- TASK 5: Sort grouped data
-- by total sales descending
SELECT ProductName,
       SUM(Amount) AS Total_Sales
FROM Orders
GROUP BY ProductName
ORDER BY Total_Sales DESC;