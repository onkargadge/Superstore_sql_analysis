-- ================================================================
-- FILE 5: SALES TREND ANALYSIS
-- ================================================================

-- Q1: Yearly sales and profit trend
SELECT
    SUBSTR(Order_Date, -4)          AS Year,
    ROUND(SUM(Sales), 2)            AS Total_Sales,
    ROUND(SUM(Profit), 2)           AS Total_Profit,
    COUNT(DISTINCT Order_ID)        AS Total_Orders,
    ROUND(SUM(Profit)*100.0/SUM(Sales), 2) AS Margin_Pct
FROM superstore
GROUP BY Year
ORDER BY Year;


-- Q2: Year-over-year sales growth using LAG()
SELECT
    Year,
    Total_Sales,
    LAG(Total_Sales) OVER (ORDER BY Year) AS Prev_Year_Sales,
    ROUND(
        (Total_Sales - LAG(Total_Sales) OVER (ORDER BY Year)) * 100.0 /
        NULLIF(LAG(Total_Sales) OVER (ORDER BY Year), 0),
    2) AS YoY_Growth_Pct
FROM (
    SELECT
        SUBSTR(Order_Date, -4)   AS Year,
        ROUND(SUM(Sales), 2)     AS Total_Sales
    FROM superstore
    GROUP BY Year
)
ORDER BY Year;


-- Q3: Month-over-month sales trend
SELECT
    Year,
    Month,
    Monthly_Sales,
    LAG(Monthly_Sales) OVER (ORDER BY Year, CAST(Month AS INTEGER)) AS Prev_Month,
    ROUND(
        (Monthly_Sales - LAG(Monthly_Sales) OVER (ORDER BY Year, CAST(Month AS INTEGER))) * 100.0 /
        NULLIF(LAG(Monthly_Sales) OVER (ORDER BY Year, CAST(Month AS INTEGER)), 0),
    2) AS MoM_Growth_Pct
FROM (
    SELECT
        SUBSTR(Order_Date, -4)                            AS Year,
        SUBSTR(Order_Date, 1, INSTR(Order_Date,'/') - 1) AS Month,
        ROUND(SUM(Sales), 2)                              AS Monthly_Sales
    FROM superstore
    GROUP BY Year, Month
)
ORDER BY Year, CAST(Month AS INTEGER);


-- Q4: Best performing month each year using RANK()
SELECT Year, Month, Monthly_Sales
FROM (
    SELECT
        SUBSTR(Order_Date, -4)                            AS Year,
        SUBSTR(Order_Date, 1, INSTR(Order_Date,'/') - 1) AS Month,
        ROUND(SUM(Sales), 2)                              AS Monthly_Sales,
        RANK() OVER (
            PARTITION BY SUBSTR(Order_Date, -4)
            ORDER BY SUM(Sales) DESC
        ) AS rnk
    FROM superstore
    GROUP BY Year, Month
)
WHERE rnk = 1
ORDER BY Year;


-- Q5: Running total of sales by region using CTE
WITH Regional_Yearly AS (
    SELECT
        Region,
        SUBSTR(Order_Date, -4) AS Year,
        ROUND(SUM(Sales), 2)   AS Yearly_Sales
    FROM superstore
    GROUP BY Region, Year
)
SELECT
    Region,
    Year,
    Yearly_Sales,
    ROUND(SUM(Yearly_Sales) OVER (
        PARTITION BY Region
        ORDER BY Year
    ), 2) AS Running_Total
FROM Regional_Yearly
ORDER BY Region, Year;


-- Q6: Seasonality — average sales by month across all years
SELECT
    SUBSTR(Order_Date, 1, INSTR(Order_Date,'/') - 1) AS Month,
    ROUND(AVG(monthly_sales), 2)                      AS Avg_Monthly_Sales
FROM (
    SELECT
        SUBSTR(Order_Date, 1, INSTR(Order_Date,'/') - 1) AS Month,
        SUBSTR(Order_Date, -4)                            AS Year,
        SUM(Sales)                                        AS monthly_sales
    FROM superstore
    GROUP BY Month, Year
)
GROUP BY Month
ORDER BY CAST(Month AS INTEGER);
