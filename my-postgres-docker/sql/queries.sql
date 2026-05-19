-- ============================================================
-- queries.sql  –  practice queries to run after the DB is up
-- Connect via:  psql -h localhost -U admin -d shopdb
-- Or open Adminer at:  http://localhost:8080
-- ============================================================


-- 1. All customers
SELECT * FROM customers;

-- 2. All products sorted by price (most expensive first)
SELECT * FROM products ORDER BY price DESC;

-- 3. Full order summary using the view
SELECT * FROM order_summary;

-- 4. Total revenue per customer
SELECT
    customer,
    country,
    SUM(total_price) AS total_spent
FROM order_summary
GROUP BY customer, country
ORDER BY total_spent DESC;

-- 5. Best-selling products (by quantity sold)
SELECT
    product,
    category,
    SUM(quantity) AS units_sold
FROM order_summary
GROUP BY product, category
ORDER BY units_sold DESC;

-- 6. Customers from the USA
SELECT name, email
FROM customers
WHERE country = 'USA';

-- 7. Products low on stock (less than 50 units)
SELECT name, stock
FROM products
WHERE stock < 50
ORDER BY stock ASC;

-- 8. Revenue by product category
SELECT
    category,
    SUM(total_price) AS revenue
FROM order_summary
GROUP BY category
ORDER BY revenue DESC;