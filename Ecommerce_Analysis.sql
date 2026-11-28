-- E-Commerce Sales & Customer Analysis
-- Database: MySQL 8+

CREATE DATABASE IF NOT EXISTS ecommerce_analysis;
USE ecommerce_analysis;

CREATE TABLE IF NOT EXISTS orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE,
    customer VARCHAR(100),
    city VARCHAR(60),
    category VARCHAR(60),
    product VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(12,2),
    discount_rate DECIMAL(5,2),
    sales DECIMAL(12,2),
    cost DECIMAL(12,2),
    profit DECIMAL(12,2),
    payment_method VARCHAR(60)
);

-- Import ecommerce_orders.csv into the orders table before running queries.

-- 1. Total sales, profit and order count
SELECT COUNT(*) AS total_orders, ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM orders;

-- 2. Category performance
SELECT category, COUNT(*) AS orders, SUM(sales) AS sales, SUM(profit) AS profit
FROM orders GROUP BY category ORDER BY sales DESC;

-- 3. City performance
SELECT city, COUNT(*) AS orders, SUM(sales) AS sales, SUM(profit) AS profit
FROM orders GROUP BY city ORDER BY sales DESC;

-- 4. Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(sales) AS monthly_sales, SUM(profit) AS monthly_profit
FROM orders GROUP BY DATE_FORMAT(order_date, '%Y-%m') ORDER BY month;

-- 5. Top 10 products by sales
SELECT product, SUM(quantity) AS units_sold, SUM(sales) AS revenue
FROM orders GROUP BY product ORDER BY revenue DESC LIMIT 10;

-- 6. Top 10 customers by sales
SELECT customer, COUNT(*) AS orders, SUM(sales) AS customer_sales
FROM orders GROUP BY customer ORDER BY customer_sales DESC LIMIT 10;

-- 7. Payment method analysis
SELECT payment_method, COUNT(*) AS orders, SUM(sales) AS sales
FROM orders GROUP BY payment_method ORDER BY sales DESC;

-- 8. Average order value
SELECT ROUND(SUM(sales)/COUNT(DISTINCT order_id),2) AS average_order_value
FROM orders;

-- 9. Discount impact
SELECT discount_rate, COUNT(*) AS orders, SUM(sales) AS sales, SUM(profit) AS profit
FROM orders GROUP BY discount_rate ORDER BY discount_rate;

-- 10. Profit margin by category
SELECT category, ROUND(100*SUM(profit)/NULLIF(SUM(sales),0),2) AS profit_margin_pct
FROM orders GROUP BY category ORDER BY profit_margin_pct DESC;
