-- 1
-- product_name qiymati Ch bilan boshlanadigan mahsulotlarni LIKE va % bilan toping.
select * from products p
where product_name LIKE 'Ch%';

-- 2
-- product_name qiymati s bilan tugaydigan mahsulotlarni LIKE va % bilan toping.
select * from products p
where product_name LIKE '%s';

-- 3
-- Nomining istalgan joyida on harflari qatnashgan mahsulotlarni LIKE va % bilan toping.
select * from products p
where product_name LIKE '%on%';

-- 4
-- Nomi Ch bilan boshlanib, jami 5 ta belgidan iborat mahsulotlarni LIKE va _ bilan toping.
select * from products p
where product_name LIKE 'Ch___';

-- 5
-- Germany, France va Brazil davlatlaridagi mijozlarni IN bilan tanlang.
select * from customers
where country in ('Germany', 'France', 'Brazil')

-- 6
-- Narxi 10 dan 30 gacha bo'lgan mahsulotlarni BETWEEN bilan tanlang. Ikkala chegarani ham kiriting.
select p.product_name, p.unit_price 
from products p
where p.unit_price between 10 and 30

-- 7
-- Ombordagi mahsulot birliklarining umumiy yig'indisini SUM bilan hisoblang.
select sum(units_in_stock) as "Yig'indi"
from products;

-- 8
-- Mahsulotlarning o'rtacha narxini AVG bilan hisoblang.
select avg(unit_price) as "O'rtacha narx:"
from products;

-- 9
-- products jadvalidagi barcha qatorlarni COUNT(*) bilan sanang.
select count(*) from products;

-- 10
-- Mahsulotlar jadvalidagi eng past va eng yuqori narxlarni MIN va MAX bilan bitta so'rovda ko'rsating.
select min(unit_price) as "Min", max(unit_price) as "Max" from products;

-- 11
-- Germany va Francedan boshqa davlatlardagi mijozlarni NOT IN yordamida toping. country qiymati NULL bo'lgan qatorlar qanday natija berishini izoh sifatida qayd eting.
select * from customers
where not country in ('Germany', 'France')

-- 12
-- Narxi 10 dan 30 gacha bo'lmagan mahsulotlarni NOT BETWEEN bilan toping. Narxi NULL bo'lgan mahsulotlar nima uchun chiqmasligini izohlang.
select p.product_name, p.unit_price 
from products p
where p.unit_price not between 10 and 30

-- 13
-- Nomi Ch bilan boshlanmaydigan mahsulotlarni NOT LIKE bilan toping.
select *
from products p
where p.product_name not like ('Ch%')

-- 14
-- Nomida chai bo'lgan mahsulotlarni harf kattaligidan qat'i nazar ILIKE bilan toping.
select *
from products p
where p.product_name ilike ('%chai%')

-- 15
-- 1997-yilda berilgan buyurtmalarni sana oralig'i bilan tanlang: 1997-01-01 sanasidan boshlab, 1998-01-01 dan oldingilar. 
-- Buyurtma raqami, mijoz ID'si va sanani ko'rsating.
select o.order_id, o.customer_id, o.order_date
from orders o
where order_date >= DATE '1997-01-01'
  AND order_date < DATE '1998-01-01'

-- 16
-- Narxi 1-kategoriyadagi kamida bitta mahsulot narxidan yuqori bo'lgan mahsulotlarni > ANY va ichki so'rov yordamida toping. 
-- NULL narxlarni tashqi va ichki so'rovdan chiqarib tashlang.
select *
from products p
order by p.unit_price desc

select p.product_name, p.unit_price
from products p
where p.unit_price > any (
	select p.unit_price
	from products p
	where p.category_id = 1
		and p.unit_price is not null
	)
-- 17
-- Narxi 1-kategoriyadagi barcha mahsulotlar narxidan yuqori bo'lgan mahsulotlarni > ALL va ichki so'rov yordamida toping. NULL narxlarni ikkala so'rovdan chiqarib tashlang. Shart ANY topshirig'idan qanday farq qilishini izohlang.

-- 18
-- EXISTS yordamida kamida bitta buyurtmasi bor mijozlarning ID'si va kompaniya nomini toping. Ichki so'rovni orders.customer_id bilan tashqi mijozga bog'lang.

-- 19
-- NOT EXISTS yordamida buyurtmasi yo'q mijozlarni toping. Natijada mijoz ID'si va kompaniya nomi bo'lsin.

-- 20
-- Narxi NULL bo'lmagan mahsulotlarni narx va product_id bo'yicha tartiblang. Dastlabki 5 ta qatorni o'tkazib yuborib, keyingi 10 tasini LIMIT va OFFSET yordamida ko'rsating.












