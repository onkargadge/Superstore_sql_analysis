-- ================================================================
-- FILE 2: BUSINESS OVERVIEW
-- ================================================================

-- Q1: Overall business performance snapshot
SELECT
    ROUND(SUM(Sales), 2)                        AS Total_Revenue,
    ROUND(SUM(Profit), 2)                       AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS Profit_Margin_Pct,
    COUNT(DISTINCT Order_ID)                    AS Total_Orders,
    COUNT(DISTINCT Customer_ID)                 AS Total_Customers,
    COUNT(DISTINCT Product_ID)                  AS Total_Products
FROM superstore;

-- Q2: Sales and profit by product category
SELECT
    Category,
    ROUND(SUM(Sales), 2)                        AS Total_Sales,
    ROUND(SUM(Profit), 2)                       AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS Profit_Margin_Pct,
    COUNT(DISTINCT Order_ID)                    AS Total_Orders
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Q3: Regional performance comparison
SELECT
    Region,
    ROUND(SUM(Sales), 2)                        AS Total_Sales,
    ROUND(SUM(Profit), 2)                       AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS Profit_Margin_Pct,
    COUNT(DISTINCT Customer_ID)                 AS Total_Customers
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Q4: Customer segment analysis
SELECT
    Segment,
    ROUND(SUM(Sales), 2)        AS Total_Sales,
    ROUND(SUM(Profit), 2)       AS Total_Profit,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    ROUND(AVG(Sales), 2)        AS Avg_Order_Value
FROM superstore
GROUP BY Segment
ORDER BY Total_Profit DESC;

-- Q5: Top 10 most ordered products
SELECT
    Product_Name,
    Category,
    COUNT(*)              AS Times_Ordered,
    ROUND(SUM(Sales), 2)  AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Product_Name, Category
ORDER BY Times_Ordered DESC
LIMIT 10;
