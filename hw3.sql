-- 1 --
SELECT * FROM mydb.products as p;
SELECT s.name, s.phone FROM mydb.shippers as s;

-- 2 --
SELECT ROUND(AVG(p.price), 2), 
	MAX(p.price), 
    MIN(p.price) 
FROM mydb.products as p;

-- 3 --
SELECT 
	DISTINST category_id, price
    FROM products
ORDER BY price desc
LIMIT 10;

-- 4 --
SELECT count(*)
	FROM products
WHERE price BETWEEN 20 AND 100;

-- 5 --
SELECT supplier_id, count(*), ROUND(AVG(price), 2) 
	FROM products
GROUP BY supplier_id