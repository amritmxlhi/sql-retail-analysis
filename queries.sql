-- SQL Retail Sales Analysis
-- Core queries used in this project

-- 1. Total revenue by country
SELECT Country, SUM(Revenue) AS TotalRevenue
FROM sales
GROUP BY Country
ORDER BY TotalRevenue DESC
LIMIT 10;

-- 2. Top 10 products by revenue
SELECT Description, SUM(Revenue) AS TotalRevenue
FROM sales
GROUP BY Description
ORDER BY TotalRevenue DESC
LIMIT 10;

-- 3. Monthly revenue trend
SELECT strftime('%Y-%m', InvoiceDate) AS Month, SUM(Revenue) AS TotalRevenue
FROM sales
GROUP BY Month
ORDER BY Month;

-- 4. Countries with total revenue above 100,000 (HAVING)
SELECT Country, SUM(Revenue) AS TotalRevenue
FROM sales
GROUP BY Country
HAVING SUM(Revenue) > 100000
ORDER BY TotalRevenue DESC;

-- 5. Join sales with a customer lookup table
SELECT s.Description, c.Country, s.Revenue
FROM sales s
JOIN customers c ON s.[Customer ID] = c.[Customer ID]
LIMIT 10;

-- 6. Top 10 customers ranked by revenue (window function)
SELECT Customer_ID, Revenue,
       RANK() OVER (ORDER BY Revenue DESC) AS RevenueRank
FROM (
    SELECT [Customer ID] AS Customer_ID, SUM(Revenue) AS Revenue
    FROM sales
    GROUP BY [Customer ID]
)
LIMIT 10;
