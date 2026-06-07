-- ================================================================
-- FILE 3: LOSS ANALYSIS
-- ================================================================

-- Q1: Overall loss summary
SELECT
    COUNT(*)              AS Loss_Orders,
    ROUND(SUM(Profit), 2) AS Total_Loss
FROM superstore
WHERE Profit < 0;

-- Q2: Impact of discounts on profitability
SELECT
    CASE
        WHEN Discount = 0       THEN 'No Discount'
        WHEN Discount <= 0.20   THEN 'Low (1-20%)'
        WHEN Discount <= 0.40   THEN 'Medium (21-40%)'
        ELSE                         'High (40%+)'
    END                        AS Discount_Band,
    COUNT(*)                   AS Total_Orders,
    ROUND(AVG(Profit), 2)      AS Avg_Profit,
    ROUND(SUM(Profit), 2)      AS Total_Profit
FROM superstore
GROUP BY Discount_Band
ORDER BY Avg_Profit DESC;

-- Q3: Top 10 loss-making sub-categories
SELECT
    Sub_Category,
    COUNT(*)                AS Loss_Orders,
    ROUND(SUM(Profit), 2)   AS Total_Loss,
    ROUND(AVG(Discount), 2) AS Avg_Discount
FROM superstore
WHERE Profit < 0
GROUP BY Sub_Category
ORDER BY Total_Loss ASC
LIMIT 10;

-- Q4: States with consistent losses
SELECT
    State,
    COUNT(*)                AS Loss_Orders,
    ROUND(SUM(Profit), 2)   AS Total_Loss,
    ROUND(AVG(Discount), 2) AS Avg_Discount
FROM superstore
WHERE Profit < 0
GROUP BY State
HAVING COUNT(*) > 10
ORDER BY Total_Loss ASC;


-- Q5: High-selling products that are actually losing money
SELECT
    Product_Name,
    ROUND(SUM(Sales), 2)  AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(*)              AS Times_Ordered
FROM superstore
GROUP BY Product_Name
HAVING SUM(Profit) < 0
   AND COUNT(*) > 5
ORDER BY Total_Profit ASC
LIMIT 10;


-- Q6: Category-wise discount vs profit correlation
SELECT
    Category,
    ROUND(AVG(Discount) * 100, 1) AS Avg_Discount_Pct,
    ROUND(AVG(Profit), 2)         AS Avg_Profit,
    ROUND(SUM(Profit), 2)         AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Avg_Profit DESC;
