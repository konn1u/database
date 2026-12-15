-- Задание 1

-- Сессия 1
BEGIN ISOLATION LEVEL READ COMMITTED; -- 1
SELECT * FROM accounts WHERE id = 1 FOR UPDATE; -- 2

-- Сессия 2
BEGIN ISOLATION LEVEL READ COMMITTED; -- 3
SELECT balance FROM accounts WHERE id = 1; -- 4
UPDATE accounts SET balance = balance - 200 WHERE id = 1;

-- Сессия 1
UPDATE accounts SET balance = 1100.00 WHERE id = 1; -- 5
COMMIT; -- 6

-- Сессия 2 
COMMIT;
SELECT balance FROM accounts WHERE id = 1; -- 7

-- Задание 2
 UPDATE accounts SET balance = CASE id WHEN 1 THEN 1000.00 WHEN 2 THEN 2500.00 END WHERE id IN (1, 2);

-- Сессия 1
BEGIN ISOLATION LEVEL READ COMMITTED; -- 1

-- Сессия 2
BEGIN ISOLATION LEVEL READ COMMITTED; -- 2

-- Сессия 1
UPDATE accounts SET balance = balance - 500 WHERE id = 1; -- 3

-- Сессия 2
UPDATE accounts SET balance = balance - 300 WHERE id = 2; -- 4

-- Сессия 1
UPDATE accounts SET balance = balance + 500 WHERE id = 2; -- 5

-- Сессия 2
UPDATE accounts SET balance = balance + 300 WHERE id = 1; -- 6

-- Сессия 1
ROLLBACK; -- 7

-- Сессия 2
COMMIT; -- 8
