-- Exploring the data first
SELECT * FROM sales LIMIT 10;

-- how many orders total
SELECT COUNT(*) AS total_orders FROM sales;

-- Calculating total revenue 
SELECT SUM(quantity * price) AS total_revenue FROM sales;

-- average value of an order
SELECT AVG(quantity * price) AS avg_order_value FROM sales;

-- revenue per category, highest first
SELECT
    category,
    SUM(quantity * price) AS revenue
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- how many orders came from each city
SELECT
    city,
    COUNT(*) AS orders
FROM sales
GROUP BY city
ORDER BY orders DESC;

-- top 5 products by how many units were sold
SELECT product,
SUM(quantity) AS units_sold
FROM sales
GROUP BY product
ORDER BY units_sold DESC
LIMIT 5;

-- top 5 products by revenue
SELECT product,
SUM(quantity * price) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC
LIMIT 5;

-- Orders from one city for example Mumbai
SELECT *
FROM sales
WHERE city = 'Mumbai';

-- orders where the price was above the overall average price
SELECT order_id, product, price
FROM sales
WHERE price > (SELECT AVG(price) FROM sales)
ORDER BY price DESC;

-- categories that have more than 100 orders
SELECT
category,
COUNT(*) AS order_count
FROM sales
GROUP BY category
HAVING COUNT(*) > 100;

-- Orders into low/medium/high value buckets
SELECT
order_id,
quantity * price AS order_value,
    CASE
        WHEN quantity * price < 2000 THEN 'Low'
        WHEN quantity * price BETWEEN 2000 AND 10000 THEN 'Medium'
        ELSE 'High'
    END AS value_bucket
FROM sales
ORDER BY order_value DESC;

-- revenue by month - pulling the month out of the date column
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
SUM(quantity * price) AS revenue
FROM sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- which city has the highest average order value (not just highest total revenue)
SELECT city,
AVG(quantity * price) AS avg_order_value
FROM sales
GROUP BY city
ORDER BY avg_order_value DESC
LIMIT 1;

-- cheapest and priciest order in each category
SELECT category,
MIN(price) AS cheapest,
MAX(price) AS priciest
FROM sales
GROUP BY category;
