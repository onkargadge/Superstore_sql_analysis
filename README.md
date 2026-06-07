# Superstore Sales Performance — SQL Case Study

## Introduction

Dive into the Superstore sales data! Focusing on business performance, this project explores top revenue drivers, loss patterns, customer behaviour, and sales trends over time.

SQL queries? Check them out here: [sql_queries](https://github.com/onkargadge/superstore-sql-analysis/tree/main/sql_queries)

---

## The Questions I Wanted to Answer

1. Which categories, regions, and segments are most profitable?
2. What is causing losses?
3. Who are the top customers and what drives their value?
4. How have sales and profits trended over time?

---

## Tools I Used

- **SQL:** The backbone of the analysis — querying, aggregating, and deriving insights from raw data
- **SQLite / MySQL:** Database management system used to load and query the dataset
- **VS Code:** For writing and executing SQL queries
- **Git & GitHub:** Version control and project sharing
- **Excel:** Supporting analysis and result visualization

---

## The Analysis

Each query aimed at investigating a specific business problem within the Superstore dataset.

---

### 1. Business Overview — Which categories and regions drive the most profit?

To identify top performers, I aggregated sales, profit, and margin by category.

```sql
SELECT
    Category,
    ROUND(SUM(Sales), 2)                        AS Total_Sales,
    ROUND(SUM(Profit), 2)                       AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS Profit_Margin_Pct,
    COUNT(DISTINCT Order_ID)                    AS Total_Orders
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;
```

#### Key Findings

- **Technology** leads profitability with a **17.4% margin** despite not being the highest revenue category.
- **Furniture** generates $742K in revenue but only **2.49% margin**.
- **West region** contributes the highest profit ($108K), followed by East ($91K).
- **Central region** has the lowest profit margin despite strong sales volume.

---

### 2. Loss Analysis — What is causing losses?

To understand loss drivers, I analysed the impact of discounts on profitability.

```sql
SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.20 THEN 'Low (1-20%)'
        WHEN Discount <= 0.40 THEN 'Medium (21-40%)'
        ELSE 'High (40%+)'
    END AS Discount_Band,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Profit), 2) AS Avg_Profit,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Discount_Band
ORDER BY Avg_Profit DESC;
```

#### Key Findings

- **High discounts (40%+) lose an average of $106 per order**.
- Orders with **no discount** generate the highest average profit.
- **Binders, Tables, and Machines** are the top loss-making sub-categories.
- **Texas, Ohio, and Pennsylvania** are the most consistently loss-making states.

---

### 3. Customer Analysis — Who are the top customers?

To identify high-value customers, I used window functions to rank customers by profit contribution.

```sql
SELECT
    Customer_Name,
    Segment,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    RANK() OVER (ORDER BY SUM(Profit) DESC) AS Profit_Rank
FROM superstore
GROUP BY Customer_Name, Segment
ORDER BY Profit_Rank
LIMIT 10;
```

#### Key Findings

- **Tamara Chand** is the most profitable customer at approximately **$8,981 profit**.
- Consumer segment has the highest number of customers.
- Top customers contribute a significant share of total profit.

---

### 4. Sales Trend Analysis — How have sales grown over time?

To understand growth patterns, I used CTEs and window functions.

```sql
WITH Regional_Yearly AS (
    SELECT
        Region,
        SUBSTR(Order_Date, -4) AS Year,
        ROUND(SUM(Sales), 2) AS Yearly_Sales
    FROM superstore
    GROUP BY Region, Year
)
SELECT
    Region,
    Year,
    Yearly_Sales,
    ROUND(SUM(Yearly_Sales) OVER (
        PARTITION BY Region ORDER BY Year
    ), 2) AS Running_Total
FROM Regional_Yearly
ORDER BY Region, Year;
```

#### Key Findings

- **Sales grew 51.4%** from 2014 to 2017.
- **Profit grew 88.6%** during the same period.
- **November and December** consistently recorded the highest sales.
- **West region** maintained the strongest cumulative sales performance.

---

## What I Learned

- Applied SQL to solve real-world business problems using sales and profitability data.
- Performed data aggregation, filtering, and trend analysis using GROUP BY, HAVING, and aggregate functions.
- Used Window Functions such as RANK() and running totals to analyze customer rankings and sales performance.
- Leveraged CTEs to simplify complex analytical queries and improve readability.
- Developed the ability to transform raw transactional data into actionable business insights.

---

## Conclusions

### Key Insights

- Technology emerged as the most profitable category, while Furniture generated high revenue but comparatively low profit margins.
- Excessive discounting had a significant negative impact on profitability.
- The West and East regions consistently outperformed other regions in terms of profit contribution.
- Sales and profits showed a strong upward trend over the analyzed period.
- A small group of high-value customers contributed a significant share of total profit.

### Business Recommendations

1. Optimize discount strategies to protect profit margins while maintaining sales volume.
2. Review low-margin Furniture products and evaluate pricing improvements.
3. Focus marketing and retention efforts on high-performing regions and profitable customer segments.
4. Investigate recurring loss-making products and regions.
5. Implement customer loyalty initiatives targeting top-performing customers.
