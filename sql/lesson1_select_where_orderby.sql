-- ================================================
-- Superstore Sales Analysis
-- Lesson 1: SELECT, WHERE, ORDER BY
-- Finding: High discounts destroy profit margins
-- ================================================

USE superstore;

-- Query 1: Overview of orders
SELECT Order_ID, Customer_Name, Category, Sales, Profit
FROM orders
LIMIT 10;

-- Query 2: Most profitable orders
SELECT Order_ID, Customer_Name, Sales, Profit
FROM orders
WHERE Profit > 0
ORDER BY Profit DESC
LIMIT 10;

-- Query 3: Loss-making orders
SELECT Order_ID, Customer_Name, Category, Sales, Profit
FROM orders
WHERE Profit < 0
ORDER BY Profit ASC
LIMIT 10;

-- Query 4: Top Furniture sales
SELECT Order_ID, Customer_Name, Product_Name, Sales, Profit
FROM orders
WHERE Category = 'Furniture'
ORDER BY Sales DESC
LIMIT 10;

-- Query 5: Discount impact on profit margin
SELECT 
    CASE 
        WHEN Discount = 0 THEN '0% - No Discount'
        WHEN Discount <= 0.2 THEN '1% - 20% Discount'
        WHEN Discount <= 0.4 THEN '21% - 40% Discount'
        WHEN Discount <= 0.6 THEN '41% - 60% Discount'
        ELSE 'Over 60% Discount'
    END AS Discount_Band,
    COUNT(*) AS Number_of_Orders,
    ROUND(AVG(Profit), 2) AS Avg_Profit,
    ROUND(AVG(Sales), 2) AS Avg_Sales,
    ROUND(AVG((Profit / Sales) * 100), 1) AS Avg_Margin_Pct
FROM orders
WHERE Sales > 0
GROUP BY Discount_Band
ORDER BY Avg_Margin_Pct DESC;
