USE ecommerce;

SELECT * FROM superstore_cleaned;  -- View Dataset

-- Total Sales Analysis
-- Insight: The business generated a total sales revenue of 43,425.30, indicating strong customer purchasing activity across different product categories.
SELECT SUM(Sales) AS Total_Sales
FROM superstore_cleaned;

-- Total Profit Analysis
-- Insight: Despite generating high sales revenue, the business experienced an overall loss of 272.88, suggesting that discounts, operational costs, or low-profit products negatively affected profitability.
SELECT SUM(Profit) AS Total_Profit
FROM superstore_cleaned;

-- Sales by Category
-- Insight: Furniture category generated highest revenue.
SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore_cleaned
GROUP BY Category;

-- Profit by Region
-- Insight: Western region showed highest profitability.
SELECT Region,
SUM(Profit) AS Total_Profit
FROM superstore_cleaned
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Top 5 Customers by Sales
-- Insight: A small group of customers contributed significantly to overall sales revenue, highlighting the importance of retaining high-value customers.
SELECT `Customer Name`,
SUM(Sales) AS Total_Sales
FROM superstore_cleaned
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 5;

