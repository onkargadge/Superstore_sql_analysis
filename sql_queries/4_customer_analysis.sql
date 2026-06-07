-- ================================================================
-- FILE 4: CUSTOMER ANALYSIS
-- ================================================================

-- Q1: Top 10 customers by total revenue
SELECT
    Customer_Name,
    Segment,
    ROUND(SUM(Sales), 2)        AS Total_Sales,
    ROUND(SUM(Profit), 2)       AS Total_Profit,
    COUNT(DISTINCT Order_ID)    AS Total_Orders
FROM superstore
GROUP BY Customer_Name, Segment
ORDER BY Total_Sales DESC
LIMIT 10;


-- Q2: Customer ranking by profit using RANK()
SELECT
    Customer_Name,
    Segment,
    ROUND(SUM(Profit), 2)                          AS Total_Profit,
    RANK() OVER (ORDER BY SUM(Profit) DESC)        AS Profit_Rank
FROM superstore
GROUP BY Customer_Name, Segment
ORDER BY Profit_Rank
LIMIT 10;

-- Q3: Top customer per segment using PARTITION BY
SELECT
    Customer_Name,
    Segment,
    Total_Sales,
    Segment_Rank
FROM (
    SELECT
        Customer_Name,
        Segment,
        ROUND(SUM(Sales), 2) AS Total_Sales,
        RANK() OVER (
            PARTITION BY Segment
            ORDER BY SUM(Sales) DESC
        ) AS Segment_Rank
    FROM superstore
    GROUP BY Customer_Name, Segment
) ranked
WHERE Segment_Rank = 1;


-- Q4: Average order value by segment
SELECT
    Segment,
    COUNT(DISTINCT Order_ID)    AS Total_Orders,
    ROUND(AVG(Sales), 2)        AS Avg_Order_Value,
    ROUND(AVG(Profit), 2)       AS Avg_Profit_Per_Order
FROM superstore
GROUP BY Segment
ORDER BY Avg_Order_Value DESC;


-- Q5: Repeat vs one-time customers
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        WHEN order_count <= 5 THEN 'Occasional (2-5 orders)'
        ELSE 'Loyal (6+ orders)'
    END                     AS Customer_Type,
    COUNT(*)                AS Customer_Count,
    ROUND(AVG(total_sales), 2) AS Avg_Revenue_Per_Customer
FROM (
    SELECT
        Customer_ID,
        COUNT(DISTINCT Order_ID) AS order_count,
        SUM(Sales)               AS total_sales
    FROM superstore
    GROUP BY Customer_ID
) customer_summary
GROUP BY Customer_Type
ORDER BY Avg_Revenue_Per_Customer DESC;