-- A

SELECT 
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(quantity * unit_price) AS total_revenue
FROM ecommerce_dataset
WHERE unit_price > 2.00
GROUP BY category
HAVING SUM(quantity) > 5
ORDER BY total_revenue DESC;

-- B : JOINS

WITH CountrySales AS (
    SELECT country, SUM(quantity * unit_price) AS total_country_sales
    FROM ecommerce_dataset
    GROUP BY country
),
CategorySales AS (
    SELECT country, category, SUM(quantity * unit_price) AS total_category_sales
    FROM ecommerce_dataset
    GROUP BY country, category
)
SELECT 
    c.country,
    cat.category,
    c.total_country_sales,
    cat.total_category_sales
FROM CountrySales c
INNER JOIN CategorySales cat 
    ON c.country = cat.country
ORDER BY c.country, cat.total_category_sales DESC;

-- C : SUBQUERIES

SELECT 
    customer_id, 
    country,
    (SELECT SUM(quantity * unit_price) 
     FROM ecommerce_dataset 
     WHERE customer_id = main.customer_id) AS total_customer_spent
FROM (
    SELECT DISTINCT customer_id, country 
    FROM ecommerce_dataset
) main
WHERE (
    SELECT SUM(quantity * unit_price) 
    FROM ecommerce_dataset 
    WHERE customer_id = main.customer_id
) > (
    -- Main Subquery: Calculates global average order spend across all customers
    SELECT AVG(total_spent) 
    FROM (
        SELECT customer_id, SUM(quantity * unit_price) AS total_spent
        FROM ecommerce_dataset
        GROUP BY customer_id
    ) AS global_avg
)
ORDER BY total_customer_spent DESC;


-- D : AGGREGATE

SELECT 
    SUM(quantity * unit_price) AS Total_Revenue,
    AVG(quantity * unit_price) AS Average_Order_Value,
    SUM(quantity) AS Total_Items_Sold
FROM ecommerce_dataset;


-- E : VIEWS

CREATE VIEW Vw_Category_Performance AS
SELECT 
    category,
    SUM(quantity) AS Total_Units_Sold,
    SUM(quantity * unit_price) AS Total_Sales_Revenue,
    COUNT(DISTINCT order_id) AS Total_Unique_Orders
FROM ecommerce_dataset
GROUP BY category;
GO

-- To test and capture the output:
SELECT * FROM Vw_Category_Performance ORDER BY Total_Sales_Revenue DESC;


-- F : INDEX OPTIMIZATION

-- Objective: Optimize lookups for frequent country and date-range based analysis
CREATE NONCLUSTERED INDEX IX_Ecommerce_Country_Date
ON ecommerce_dataset (country, order_date);