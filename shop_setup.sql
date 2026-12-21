CREATE TABLE products (
  product_name  TEXT PRIMARY KEY,
  buy_price     INTEGER NOT NULL,
  sell_price    INTEGER NOT NULL,
  quantity_left INTEGER NOT NULL,
  reorder_level INTEGER NOT NULL,
  supplier      TEXT
);

CREATE TABLE sales (
  sale_id       INTEGER PRIMARY KEY,
  sale_date     TEXT NOT NULL,
  product_name  TEXT NOT NULL,
  quantity_sold INTEGER NOT NULL,
  sale_price    INTEGER NOT NULL,
  sold_by       TEXT
);
INSERT INTO products (product_name, buy_price, sell_price, quantity_left, reorder_level, supplier) VALUES
 ('Type-C Charger 20W', 180, 250,  4, 10, 'Abebe Trading'),
 ('iPhone Charger',     200, 280,  9, 10, 'Abebe Trading'),
 ('Wired Earphone',      60, 100, 25,  5, 'Mekdes'),
 ('Bluetooth Earphone', 450, 650,  3,  5, 'Mekdes'),
 ('Samsung A14 Case',    70, 120,  8,  5, 'Zed Accessories'),
 ('iPhone 11 Case',      80, 140,  2,  5, 'Zed Accessories'),
 ('Screen Protector',    20,  50, 40,  5, 'Zed Accessories'),
 ('Power Bank 10000',   600, 900,  5,  5, 'Abebe Trading'),
 ('USB Cable Type-C',    40,  80,  9,  5, 'Mekdes'),
 ('Car Phone Holder',    90, 150,  6,  5, 'Mekdes'),
 ('Memory Card 32GB',   220, 320,  1,  5, 'Abebe Trading');

INSERT INTO sales (sale_date, product_name, quantity_sold, sale_price, sold_by) VALUES
 ('2026-12-03', 'Type-C Charger 20W', 2, 250, 'Tesfaye'),
 ('2026-12-03', 'Wired Earphone',     3, 100, 'Tesfaye'),
 ('2026-12-03', 'iPhone 11 Case',     1, 140, 'Dawit'),
 ('2026-12-03', 'Screen Protector',   5,  50, 'Tesfaye'),
 ('2026-12-04', 'Type-C Charger 20W', 3, 250, 'Dawit'),
 ('2026-12-04', 'Bluetooth Earphone', 2, 650, 'Tesfaye'),
 ('2026-12-04', 'Power Bank 10000',   1, 850, 'Tesfaye'),
 ('2026-12-04', 'USB Cable Type-C',   4,  80, 'Dawit'),
 ('2026-12-05', 'iPhone Charger',     2, 280, 'Tesfaye'),
 ('2026-12-05', 'Samsung A14 Case',   2, 120, 'Dawit'),
 ('2026-12-05', 'Memory Card 32GB',   3, 320, 'Tesfaye'),
 ('2026-12-05', 'Power Bank 10000',   2, 900, 'Tesfaye'),
 ('2026-12-06', 'Car Phone Holder',   2, 150, 'Dawit'),
 ('2026-12-06', 'Type-C Charger 20W', 4, 250, 'Dawit'),
 ('2026-12-06', 'Wired Earphone',     2, 100, 'Tesfaye'),
 ('2026-12-06', 'Screen Protector',   8,  50, 'Dawit'),
 ('2026-12-06', 'Bluetooth Earphone', 1, 650, NULL),
 ('2026-12-06', 'iPhone 11 Case',     2, 140, 'Tesfaye');
