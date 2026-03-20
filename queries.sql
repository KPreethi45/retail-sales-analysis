CREATE DATABASE superstore_project;
USE superstore_project;

-- Top Categories
SELECT Category, SUM(Sales) AS total_sales
FROM sales
GROUP BY Category
ORDER BY total_sales DESC;

-- Top Sub-Categories
SELECT `Sub-Category`, SUM(Sales) AS total_sales
FROM sales
GROUP BY `Sub-Category`
ORDER BY total_sales DESC
LIMIT 5;

set SQL_SAFE_UPDATES = 0; 
-- Monthly Sales Trend 
SELECT `Order Date` FROM sales LIMIT 5;
UPDATE sales
SET `Order Date` = STR_TO_DATE(`Order Date`, '%d/%m/%Y');
ALTER TABLE sales
MODIFY `Order Date` DATE;
SELECT MONTH(`Order Date`) AS month, SUM(Sales) AS total_sales
FROM sales
GROUP BY month
ORDER BY month;

-- Region-wise Sales
SELECT Region, SUM(Sales) AS total_sales
FROM sales
GROUP BY Region;

-- Top Cities
SELECT City, SUM(Sales) AS total_sales
FROM sales
GROUP BY City
ORDER BY total_sales DESC
LIMIT 5;

-- Category Distribution
SELECT Category, COUNT(*) AS total_orders
FROM sales
GROUP BY Category;