-- TABLESAMPLE with WHERE clause
SELECT id, name, amount
FROM orders TABLESAMPLE SYSTEM (5 PERCENT)
WHERE status = 'completed'

-- TABLESAMPLE with JOIN
SELECT u.name, o.amount
FROM users u
JOIN orders o TABLESAMPLE SYSTEM (10 PERCENT) ON u.id = o.user_id
