--my first queries on the shop database.
--the ful analysis is in 02_analysis_queries.sql
select*from products;

select product_name,quantity_left from products;

select product_name,quantity_left from products
where (product_name in('Type-C Charger 20W', 'iPhone Charger') and quantity_left<10 or
product_name not in ('Type-C Charger 20W', 'iPhone Charger')and quantity_left<=5)
order by quantity_left asc;

