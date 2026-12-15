BEGIN;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0) -- Количество на складе
);

CREATE TABLE order_history (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products (product_id),
    quantity_changed INT NOT NULL,
    notes VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (product_id, name, quantity) VALUES
(1, 'Ноутбук', 20),
(2, 'Смартфон', 50);
COMMIT;



-- Задание 1
BEGIN;

UPDATE products
SET quantity = quantity - 5
WHERE product_id = 1;              -- 'Ноутбук'
INSERT INTO order_history (product_id, quantity_changed, notes)
VALUES (1, -5, 'Продажа 5 ноутбуков');

COMMIT;

-- Проверка
SELECT quantity FROM products WHERE product_id = 1;          -- 15
SELECT product_id, quantity_changed, notes FROM order_history; -- 1 строка: 1 | -5 | Продажа 5 ноутбуков


-- Задание 2
BEGIN;

INSERT INTO order_history (product_id, quantity_changed)
VALUES (2, -100);                  -- проходит успешно

UPDATE products
SET quantity = quantity - 100
WHERE product_id = 2;

ROLLBACK;

-- Проверка
SELECT quantity FROM products WHERE product_id = 2;          -- 50
SELECT * FROM order_history WHERE product_id = 2;            -- 0 строк
SELECT * FROM order_history WHERE product_id = 1;            -- запись о ноутбуках на месте

-- Задание 3
BEGIN;

UPDATE products
SET quantity = quantity - 2
WHERE product_id = 1;

-- Внутри транзакции изменение видно:
SELECT quantity FROM products WHERE product_id = 1;          -- 13


ROLLBACK;

-- Проверка
SELECT quantity FROM products WHERE product_id = 1;          -- 15

-- Задание 4

-- Сессия 1
BEGIN ISOLATION LEVEL READ COMMITTED;
UPDATE products SET quantity = quantity - 10 WHERE product_id = 2;
-- Сессия 2
BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT * FROM products WHERE product_id = 2; -> 50
-- Сессия 1
COMMIT;
-- Сессия 2
SELECT * FROM products WHERE product_id = 2; -> 40
COMMIT;