-- 1
select * from products
-- 2
select DISTINCT customers.country 
from customers
-- 3
select 
	product_name as "ProductName",
	unit_price as "Price"
from products
-- 4
select 
	product_name as "ProductName",
	unit_price as "Price"
from products
where unit_price > 20
-- 5
select * from products
where units_in_stock <= 10
-- 6
select * from products
where unit_price is null
-- 7
select * from products p
order by p.product_name asc
-- 8
select * from products p
order by p.unit_price desc, p.product_name asc
-- 9
select * from customers c
where c.country = 'Germany'
-- 10
select product_name, unit_price 
from products p
order by p.unit_price asc
offset 0
limit 5
-- 11
select * from products p
where p.unit_price > 20 and p.units_in_stock > 10
-- 12
select c.company_name, c.country
from customers c
where c.country = 'Germany' or c.country = 'France'
-- 13
select * from customers c
where not c.country = 'Germany'
-- 14
SELECT product_name, unit_price 
FROM products p
WHERE p.unit_price BETWEEN 10 AND 50
-- 15
SELECT product_name, unit_price 
FROM products p
WHERE p.unit_price > 25
order by p.unit_price desc
limit 8














