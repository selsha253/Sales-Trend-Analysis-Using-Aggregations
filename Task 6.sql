CREATE TABLE sales (order_id VARCHAR,order_date TEXT,product VARCHAR,product_ean VARCHAR categorie VARCHAR,purchase_address TEXT,quantity_ordered INTEGER,price_each NUMERIC(10,2), cost_price NUMERIC(10,2), turnover NUMERIC(14,2),margin NUMERIC(10,2));

-- Load the csv    
 COPY sales FROM 'C:\Users\selsha\Downloads\sales_data.csv'DELIMITER ','CSV HEADER;

--Convert only valid dates (YYYY-MM-DD)

--Add a cleaned DATE column
ALTER TABLE sales ADD COLUMN order_date_clean DATE

--Convert only valid dates (YYYY-MM-DD)
UPDATE sales
SET order_date_clean = to_date(order_date, 'YYYY-MM-DD')
WHERE order_date ~ '^\d{4}-\d{2}-\d{2}$';

-- Extract month and year
SELECT 
    EXTRACT(YEAR FROM order_date_clean)::INT AS YEAR,
    EXTRACT(MONTH FROM order_date_clean)::INT AS MONTH
FROM sales
WHERE order_date_clean IS NOT NULL
LIMIT 5;

--Group by year and month
SELECT 
    EXTRACT(YEAR FROM order_date_clean)::INT AS YEAR,
    EXTRACT(MONTH FROM order_date_clean)::INT AS MONTH,
    COUNT(*) AS total_orders
FROM sales
WHERE order_date_clean IS NOT NULL
GROUP BY YEAR, MONTH
ORDER BY YEAR, MONTH;

-- calculate revenue
SELECT  EXTRACT(YEAR FROM order_date_clean)::INT AS YEAR,EXTRACT(MONTH FROM order_date_clean)::INT AS MONTH, SUM(turnover) AS revenue FROM sales
WHERE order_date_clean IS NOT NULL GROUP BY YEAR, MONTH ORDER BY YEAR, MONTH;

-- Count distinct orders for volume
SELECT  EXTRACT(YEAR FROM order_date_clean)::INT AS YEAR, EXTRACT(MONTH FROM order_date_clean)::INT AS MONTH, SUM(turnover) AS revenue, COUNT(DISTINCT order_id) AS order_volume FROM sales WHERE order_date_clean IS NOT NULL GROUP BY YEAR, MONTH ORDER BY YEAR, MONTH;

--Limit to specific periods

SELECT EXTRACT(YEAR FROM order_date_clean)::INT AS YEAR,EXTRACT(MONTH FROM order_date_clean)::INT AS MONTH,SUM(turnover) AS revenue,COUNT(DISTINCT order_id) AS order_volume FROM sales WHERE order_date_clean IS NOT NULL GROUP BY YEAR, MONTH ORDER BY YEAR, MONTH;

