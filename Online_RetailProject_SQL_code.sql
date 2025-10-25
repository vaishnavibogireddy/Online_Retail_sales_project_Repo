-- DATABASE CREATION
CREATE DATABASE OnlineRetailDB;
USE OnlineRetailDB;

-- 1. CUSTOMERS TABLE
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(50),
    RegistrationDate DATE
);

-- 2. PRODUCTS TABLE
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2),
    StockQuantity INT CHECK (StockQuantity >= 0)
);

-- 3. ORDERS TABLE
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 4. ORDER_DETAILS TABLE (Many-to-Many bridge)
CREATE TABLE Order_Details (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 5. PAYMENTS TABLE
CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    PaymentDate DATE,
    PaymentMethod VARCHAR(30),
    Amount DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- SAMPLE DATA INSERTION
INSERT INTO Customers (CustomerName, Email, Phone, City, Country, RegistrationDate) VALUES
('Aarav Mehta', 'aarav@example.com', '9876543210', 'Mumbai', 'India', '2023-05-10'),
('Sana Patel', 'sana@example.com', '9823456789', 'Delhi', 'India', '2023-06-15'),
('Riya Sharma', 'riya@example.com', '9811122233', 'Bangalore', 'India', '2023-07-05');

INSERT INTO Products (ProductName, Category, UnitPrice, StockQuantity) VALUES
('Laptop', 'Electronics', 55000, 25),
('Headphones', 'Accessories', 2500, 80),
('Smartphone', 'Electronics', 35000, 40),
('Backpack', 'Travel', 1500, 60);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status) VALUES
(1, '2023-08-01', 57500, 'Completed'),
(2, '2023-08-03', 37500, 'Completed'),
(3, '2023-08-07', 2500, 'Pending');

INSERT INTO Order_Details (OrderID, ProductID, Quantity, Price) VALUES
(1, 1, 1, 55000),
(1, 2, 1, 2500),
(2, 3, 1, 35000),
(3, 2, 1, 2500);

INSERT INTO Payments (OrderID, PaymentDate, PaymentMethod, Amount) VALUES
(1, '2023-08-01', 'UPI', 57500),
(2, '2023-08-03', 'Credit Card', 37500);

-- QUERIES (Reports and Analytics)

-- 1️⃣ Total Sales by Category
SELECT p.Category, SUM(od.Price * od.Quantity) AS TotalSales
FROM Products p
JOIN Order_Details od ON p.ProductID = od.ProductID
GROUP BY p.Category;

-- 2️⃣ Top 3 Customers by Spending
SELECT c.CustomerName, SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 3;

-- 3️⃣ Best Selling Products
SELECT p.ProductName, SUM(od.Quantity) AS UnitsSold
FROM Products p
JOIN Order_Details od ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY UnitsSold DESC;

-- 4️⃣ Daily Order Summary
SELECT OrderDate, COUNT(OrderID) AS TotalOrders, SUM(TotalAmount) AS DailySales
FROM Orders
GROUP BY OrderDate;

-- 5️⃣ Trigger to Update Stock Automatically
DELIMITER //
CREATE TRIGGER update_stock_after_order
AFTER INSERT ON Order_Details
FOR EACH ROW
BEGIN
    UPDATE Products
    SET StockQuantity = StockQuantity - NEW.Quantity
    WHERE ProductID = NEW.ProductID;
END //
DELIMITER ;-- DATABASE CREATION
CREATE DATABASE OnlineRetailDB;
USE OnlineRetailDB;

-- 1. CUSTOMERS TABLE
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(50),
    RegistrationDate DATE
);

-- 2. PRODUCTS TABLE
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2),
    StockQuantity INT CHECK (StockQuantity >= 0)
);

-- 3. ORDERS TABLE
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 4. ORDER_DETAILS TABLE (Many-to-Many bridge)
CREATE TABLE Order_Details (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 5. PAYMENTS TABLE
CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    PaymentDate DATE,
    PaymentMethod VARCHAR(30),
    Amount DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- SAMPLE DATA INSERTION
INSERT INTO Customers (CustomerName, Email, Phone, City, Country, RegistrationDate) VALUES
('Aarav Mehta', 'aarav@example.com', '9876543210', 'Mumbai', 'India', '2023-05-10'),
('Sana Patel', 'sana@example.com', '9823456789', 'Delhi', 'India', '2023-06-15'),
('Riya Sharma', 'riya@example.com', '9811122233', 'Bangalore', 'India', '2023-07-05');

INSERT INTO Products (ProductName, Category, UnitPrice, StockQuantity) VALUES
('Laptop', 'Electronics', 55000, 25),
('Headphones', 'Accessories', 2500, 80),
('Smartphone', 'Electronics', 35000, 40),
('Backpack', 'Travel', 1500, 60);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount, Status) VALUES
(1, '2023-08-01', 57500, 'Completed'),
(2, '2023-08-03', 37500, 'Completed'),
(3, '2023-08-07', 2500, 'Pending');

INSERT INTO Order_Details (OrderID, ProductID, Quantity, Price) VALUES
(1, 1, 1, 55000),
(1, 2, 1, 2500),
(2, 3, 1, 35000),
(3, 2, 1, 2500);

INSERT INTO Payments (OrderID, PaymentDate, PaymentMethod, Amount) VALUES
(1, '2023-08-01', 'UPI', 57500),
(2, '2023-08-03', 'Credit Card', 37500);

-- QUERIES (Reports and Analytics)

-- 1️⃣ Total Sales by Category
SELECT p.Category, SUM(od.Price * od.Quantity) AS TotalSales
FROM Products p
JOIN Order_Details od ON p.ProductID = od.ProductID
GROUP BY p.Category;

-- 2️⃣ Top 3 Customers by Spending
SELECT c.CustomerName, SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 3;

-- 3️⃣ Best Selling Products
SELECT p.ProductName, SUM(od.Quantity) AS UnitsSold
FROM Products p
JOIN Order_Details od ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY UnitsSold DESC;

-- 4️⃣ Daily Order Summary
SELECT OrderDate, COUNT(OrderID) AS TotalOrders, SUM(TotalAmount) AS DailySales
FROM Orders
GROUP BY OrderDate;

-- 5️⃣ Trigger to Update Stock Automatically
DELIMITER //
CREATE TRIGGER update_stock_after_order
AFTER INSERT ON Order_Details
FOR EACH ROW
BEGIN
    UPDATE Products
    SET StockQuantity = StockQuantity - NEW.Quantity
    WHERE ProductID = NEW.ProductID;
END //
DELIMITER ;

-- 6️⃣ View for Completed Orders
CREATE VIEW CompletedOrders AS
SELECT o.OrderID, c.CustomerName, o.OrderDate, o.TotalAmount, p.PaymentMethod
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Payments p ON o.OrderID = p.OrderID
WHERE o.Status = 'Completed';


-- 6️⃣ View for Completed Orders
CREATE VIEW CompletedOrders AS
SELECT o.OrderID, c.CustomerName, o.OrderDate, o.TotalAmount, p.PaymentMethod
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Payments p ON o.OrderID = p.OrderID
WHERE o.Status = 'Completed';
