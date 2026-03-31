SELECT * 
FROM users
WHERE city = 'Одесса';

SELECT * 
FROM products
WHERE price > 5000;

-- 3. Заказы, оплаченные картой
SELECT * 
FROM orders
WHERE payment_method = 'card';

-- 4. Все отзывы с рейтингом ≥ 4
SELECT * 
FROM reviews
WHERE rating >= 4;

-- 5. Товары категории "Электроника"
SELECT p.*
FROM products p
JOIN categories c ON p.category_id = c.id
WHERE c.name = 'Электроника';

-- 6. Заказы пользователя с id = 1
SELECT * 
FROM orders
WHERE user_id = 1;

-- 7. Товар с минимальной ценой
SELECT * 
FROM products
ORDER BY price ASC
LIMIT 1;

-- 8. Последние 3 отзыва
SELECT * 
FROM reviews
ORDER BY created_at DESC
LIMIT 3;

-- 9. Все позиции заказа №1
SELECT oi.*
FROM order_items oi
WHERE oi.order_id = 1;

-- 10. Email всех пользователей
SELECT email 
FROM users;

---------------------------------------- GROUP BY

-- 11. Количество товаров по категориям
SELECT c.name, COUNT(p.id) AS product_count
FROM products p
JOIN categories c ON p.category_id = c.id
GROUP BY c.name;

-- 12. Средняя цена товаров по категориям
SELECT c.name, AVG(p.price) AS avg_price
FROM products p
JOIN categories c ON p.category_id = c.id
GROUP BY c.name;

-- 13. Количество заказов по статусам
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status;

-- 14. Средний рейтинг по товарам
SELECT product_id, AVG(rating) AS avg_rating
FROM reviews
GROUP BY product_id;

-- 15. Сколько заказов сделал каждый пользователь
SELECT user_id, COUNT(*) AS order_count
FROM orders
GROUP BY user_id;