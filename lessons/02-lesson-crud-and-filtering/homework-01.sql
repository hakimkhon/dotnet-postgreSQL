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
-- 6
select * from products
order