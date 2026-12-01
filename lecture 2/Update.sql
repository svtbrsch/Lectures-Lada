SELECT * FROM products WHERE product_id = 1;

UPDATE products	-- Базовый UPDATE
SET price = 90,
	stock_quanity = 25,
	is_active = true
WHERE product_id = 1;

SELECT * FROM products ORDER BY product_id ASC;

UPDATE products
SET stock_quanity = 20
WHERE sku = 'ART0001';

UPDATE products
SET price = ROUND(price * 0.95, 2)
WHERE sku = 'ART0001'
RETURNING product_id, product_name, price;

UPDATE products
SET is_active = false
WHERE sku = 'ART0001';