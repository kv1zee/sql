-- пользователи
SELECT * 
FROM users
WHERE city = 'Одесса';

--товары больше 5к
SELECT * 
FROM products
WHERE price > 5000;

--заказы картой
SELECT * 
FROM orders
WHERE payment_method = 'card';

-- отзывы
SELECT * 
FROM reviews
WHERE rating >= 4;

--электроника
SELECT p.*
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE c.name = 'электроника';

-- id  1
SELECT * 
FROM orders
WHERE user_id = 1;

-- мин. ценна 
SELECT * 
FROM products
ORDER BY price ASC
LIMIT 1;

--последние 3 отзыва
SELECT top 3
FROM reviews
ORDER BY review_date DESC 

--Все позиции заказа №1
SELECT oi.*
FROM order_items oi
WHERE oi.order_id = 1;

-- еmail пользователей
SELECT email 
FROM users;

-- средний рейтинг
SELECT product_id, AVG(rating) AS avg_rating
FROM reviews
GROUP BY product_id;
