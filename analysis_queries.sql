-- Shop Inventory & Sales Analysis (SQLite)
-- Tables:
--   products (product_name, buy_price, sell_price, quantity_left, reorder_level, supplier)
--   sales    (sale_id, sale_date, product_name, quantity_sold, sale_price, sold_by)
-- Sales period: 2026-12-03 to 2026-12-06

-- 1. Which products need to be reordered? (stock at or below reorder level)
SELECT product_name, quantity_left, reorder_level, supplier
FROM products
WHERE quantity_left <= reorder_level
ORDER BY quantity_left ASC;

-- 2. How many low-stock products does each supplier need to deliver?
SELECT supplier, COUNT(*) AS products_to_reorder
FROM products
WHERE quantity_left <= reorder_level
GROUP BY supplier
ORDER BY products_to_reorder DESC;

-- 3. Revenue and profit per product (JOIN sales with products for buy_price)
SELECT s.product_name,
       SUM(s.quantity_sold)                                AS units_sold,
       SUM(s.quantity_sold * s.sale_price)                 AS revenue,
       SUM(s.quantity_sold * (s.sale_price - p.buy_price)) AS profit
FROM sales s
JOIN products p ON p.product_name = s.product_name
GROUP BY s.product_name
ORDER BY profit DESC;

-- 4. Profit margin per product (profit as % of sell price, from price list)
SELECT product_name,
       sell_price - buy_price                                   AS profit_per_unit,
       ROUND(100.0 * (sell_price - buy_price) / sell_price, 1)  AS margin_percent
FROM products
ORDER BY margin_percent DESC;

-- 5. Total sales per day
SELECT sale_date, SUM(quantity_sold * sale_price) AS daily_revenue
FROM sales
GROUP BY sale_date
ORDER BY sale_date;

-- 6. Total sales per seller (COALESCE labels the missing seller name)
SELECT COALESCE(sold_by, 'Unknown') AS seller,
       SUM(quantity_sold * sale_price) AS revenue
FROM sales
GROUP BY COALESCE(sold_by, 'Unknown')
ORDER BY revenue DESC;

-- 7. Data check: sales made below the normal sell price (discounts)
SELECT s.sale_id, s.product_name, s.sale_price AS sold_at, p.sell_price AS list_price
FROM sales s
JOIN products p ON p.product_name = s.product_name
WHERE s.sale_price < p.sell_price;

-- 8. Data check: sales with no seller recorded
SELECT * FROM sales WHERE sold_by IS NULL;

-- 9. Money tied up in stock (at buy price)
SELECT SUM(quantity_left * buy_price) AS stock_value FROM products;
