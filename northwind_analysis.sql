-- ============================================================
-- Northwind Customer & Revenue Intelligence Report
-- Author: Guemada Achoute
-- Database: Northwind SQLite
-- Tool: SQLite Online
-- Description: 7 SQL queries analyzing customer behavior,
--              product performance, and employee sales using
--              JOINs, CASE WHEN, window functions, and date logic
-- ============================================================


-- ============================================================
-- QUERY 1: Top 10 Customers by Total Revenue
-- Business Question: Who are our highest value customers?
-- Skills: JOIN across 3 tables, GROUP BY, ORDER BY, ROUND
-- ============================================================

SELECT 
    c.CustomerID,
    c.CompanyName,
    c.Country,
    COUNT(o.OrderID) AS TotalOrders,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) AS TotalRevenue
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CompanyName, c.Country
ORDER BY TotalRevenue DESC
LIMIT 10;


-- ============================================================
-- QUERY 2: Sales Performance by Country
-- Business Question: Which countries generate the most revenue?
-- Skills: JOIN, GROUP BY, COUNT DISTINCT, calculated columns
-- ============================================================

SELECT 
    c.Country,
    COUNT(DISTINCT c.CustomerID) AS TotalCustomers,
    COUNT(o.OrderID) AS TotalOrders,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) AS TotalRevenue,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) / COUNT(DISTINCT c.CustomerID), 2) AS AvgRevenuePerCustomer
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY c.Country
ORDER BY TotalRevenue DESC;


-- ============================================================
-- QUERY 3: Customer Segmentation (High / Mid / Low Value)
-- Business Question: How do we classify customers by spend?
-- Skills: CASE WHEN, JOIN, GROUP BY, conditional aggregation
-- ============================================================

SELECT 
    c.CustomerID,
    c.CompanyName,
    c.Country,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) AS TotalRevenue,
    CASE 
        WHEN SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) >= 10000 THEN 'High Value'
        WHEN SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) >= 5000 THEN 'Mid Value'
        ELSE 'Low Value'
    END AS CustomerSegment
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CompanyName, c.Country
ORDER BY TotalRevenue DESC;


-- ============================================================
-- QUERY 4: Product Category Performance
-- Business Question: Which categories drive the most revenue?
-- Skills: JOIN across 4 tables, aggregation, avg order value
-- ============================================================

SELECT 
    cat.CategoryName,
    COUNT(DISTINCT p.ProductID) AS TotalProducts,
    SUM(od.Quantity) AS TotalUnitsSold,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) AS TotalRevenue,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) / COUNT(DISTINCT o.OrderID), 2) AS AvgOrderValue
FROM Categories cat
JOIN Products p ON cat.CategoryID = p.CategoryID
JOIN [Order Details] od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
GROUP BY cat.CategoryName
ORDER BY TotalRevenue DESC;


-- ============================================================
-- QUERY 5: Month over Month Revenue with Running Total
-- Business Question: How is revenue trending over time?
-- Skills: strftime date functions, window function (OVER), SUM
-- ============================================================

SELECT 
    strftime('%Y', o.OrderDate) AS Year,
    strftime('%m', o.OrderDate) AS Month,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) AS MonthlyRevenue,
    ROUND(SUM(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount))) 
        OVER (ORDER BY strftime('%Y', o.OrderDate), strftime('%m', o.OrderDate)), 2) AS RunningTotal
FROM Orders o
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY Year, Month
ORDER BY Year, Month;


-- ============================================================
-- QUERY 6: Churn Risk Analysis
-- Business Question: Which customers are at risk of leaving?
-- Skills: julianday date logic, CASE WHEN, MAX, GROUP BY
-- ============================================================

SELECT 
    c.CustomerID,
    c.CompanyName,
    c.Country,
    c.Phone,
    MAX(o.OrderDate) AS LastOrderDate,
    CAST(julianday('now') - julianday(MAX(o.OrderDate)) AS INTEGER) AS DaysSinceLastOrder,
    CASE
        WHEN julianday('now') - julianday(MAX(o.OrderDate)) > 365 THEN 'High Risk'
        WHEN julianday('now') - julianday(MAX(o.OrderDate)) > 180 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS ChurnRisk
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CompanyName, c.Country, c.Phone
ORDER BY DaysSinceLastOrder DESC;


-- ============================================================
-- QUERY 7: Employee Sales Performance with Revenue Ranking
-- Business Question: Who are our top performing employees?
-- Skills: RANK() window function, JOIN, string concatenation
-- ============================================================

SELECT 
    e.EmployeeID,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    e.Title,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    COUNT(DISTINCT o.CustomerID) AS UniqueCustomers,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) AS TotalRevenue,
    ROUND(SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) / COUNT(DISTINCT o.OrderID), 2) AS AvgOrderValue,
    RANK() OVER (ORDER BY SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) DESC) AS RevenueRank
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN [Order Details] od ON o.OrderID = od.OrderID
GROUP BY e.EmployeeID, e.FirstName, e.LastName, e.Title
ORDER BY TotalRevenue DESC;
