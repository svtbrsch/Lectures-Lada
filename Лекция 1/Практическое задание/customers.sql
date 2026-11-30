CREATE TABLE customers (
	customer_id INTEGER PRIMARY KEY,
	full_name VARCHAR(100),
	city VARCHAR(50),
	registration_date DATE,
	total_spent NUMERIC(10,2),
	is_active BOOLEAN
);
INSERT INTO customers
	(customer_id, full_name, city, registration_date, total_spent, is_active) -- Вписать в таблицу клиенты, в соответствующие столбцы
VALUES
	(1, 'Анна Смирнова', 'Москва', '2026-01-15', 18500.50, true),
	(2, 'Иван Петров', 'Казань', '2026-01-20', 7200.60, true),			-- Валюес (значения), через запятую по соответствию со столбцами
	(3, 'Мария Волкова', 'Москва', '2026-02-03', 12000.20, false),		-- Можно внести сразу несколько строк в таблицу, главное что бы уникальный праймари айди не повторялись
	(4, 'Олег Соколов', 'Самара', '2026-03-26', 6900.50, true),
	(5, 'Елена Орлова', 'Казань', '2026-02-12', 32400.90, true);
	
SELECT full_name, city, total_spent
FROM customers
WHERE city = 'Казань'		-- Изменение города
AND total_spent >= 5000		-- Изменение порога суммы
ORDER BY total_spent ASC	-- Изменение порядка по возрастанию
LIMIT 3;					-- Лимит выводимых строк
