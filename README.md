# Shop Inventory & Sales Analysis (SQL)

A small SQL project for a phone accessories shop. It answers two questions a shop owner asks every week: **what do I need to reorder?** and **what makes me the most money?**

## Data
Two tables in a SQLite database (`shop.db`). The data is sample data made for practice.

- `products`: name, buy price, sell price, quantity left, reorder level, supplier (11 products)
- `sales`: date, product, quantity sold, sale price, seller (18 sales, 3 to 6 Dec 2026)

To rebuild the database, run `shop_setup.sql` in SQLite.

## Questions answered
1. Which products need to be reordered?
2. Which supplier should I call first?
3. Which products make the most revenue and profit?
4. Which products have the best profit margin?
5. How much did the shop sell each day?
6. How much did each seller sell?
7. Were any sales made below the normal price?
8. Are any seller names missing?
9. How much money is tied up in stock?

## Files
- `shop_setup.sql`: creates the tables and inserts the data
- `shop_query.sql`: my first queries (SELECT, WHERE, ORDER BY)
- `analysis_queries.sql`: 9 analysis queries with comments
- `shop.db`: the finished database

## Skills used
SELECT, WHERE, AND/OR/IN, ORDER BY, GROUP BY, JOIN, aggregate functions (SUM, COUNT), COALESCE, ROUND, calculated columns

## What I found
- **6 of 11 products are at or below their reorder level.** The most urgent is Memory Card 32GB (1 left, reorder level 5).
- **4 of those 6 come from one supplier, Abebe Trading**, so one order can cover most of the restock.
- **Total sales were 10,800 with a profit of 3,690** over the 4 days.
- **Power Bank 10000 made the most profit (850)**, even though only 3 units sold.
- **Type-C Charger 20W sold 9 units (second most) but has the lowest margin (28%).** It is also low on stock (4 left, reorder level 10), so reorder it early.
- **Screen Protector has the best margin (60%)** and sells in volume (13 units).
- **Money tied up in stock: 11,010** (at buy price).

## Data quality notes
- Sale 17 (Bluetooth Earphone) has no seller recorded.
- Sale 7 (Power Bank) was sold at 850 instead of the normal 900, so it was probably discounted.

## What I would do next
- Track stock changes automatically when a sale is made.
- Add a `purchases` table so I can see stock arriving.
- Build a simple dashboard of daily sales and low-stock products.
