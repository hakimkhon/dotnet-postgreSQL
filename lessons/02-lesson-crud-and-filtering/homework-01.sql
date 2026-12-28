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


-- 17
-- Germaniyadan bo'lmagan va country qiymati mavjud mijozlarni toping. NOT, IS NOT NULL va AND dan foydalaning.
select * from customers c
where 
	not c.country = 'Germany' and
	c.country is not null
-- 18
-- Narxi 20 dan yuqori, ombordagi soni 0 dan ko'p va to'xtatilmagan mahsulotlarni tanlang. "ProductName", 
-- "Price" aliaslarini bering, narx bo'yicha kamayish tartibida saralang va eng yuqori 10 tasini ko'rsating.
select 
	p.product_name as "ProductName", 
	p.unit_price as "Price"
from products p
where p.unit_price > 20 
	and p.units_in_stock > 0
	and p.discontinued = 0
order by p.unit_price desc
limit 10
-- 19
-- Germany, France yoki Brazil davlatlaridagi mijozlarni qavslangan OR shartlari bilan tanlang. Kompaniya nomi va davlatini ko'rsating, 
-- davlat va kompaniya nomi bo'yicha tartiblang, natijaning dastlabki 12 qatorini oling.
select c.company_name, c.country
from customers c
where c.country = 'Germany' 
	or c.country = 'France'
	or c.country = 'Brazil'
order by c.country asc, c.company_name asc
limit 12
-- 20
-- Omborda 100 tadan ko'p mahsuloti bor yoki to'xtatilgan mahsulotlarni toping. Qavslar va OR dan foydalaning; nomi,
-- ombordagi soni va discontinued qiymatini ko'rsating.
select p.product_name, p.units_in_stock, p.discontinued 
from products p
where (p.units_in_stock > 100) or (p.discontinued = 1) 
