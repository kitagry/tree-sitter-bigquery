-- SELECT AS VALUE returns scalar values (single column)
SELECT AS VALUE 1

-- SELECT AS VALUE with expression
SELECT AS VALUE COUNT(*) FROM users

-- SELECT AS VALUE with WHERE clause
SELECT AS VALUE name FROM users WHERE id = 1

-- SELECT AS VALUE from subquery
SELECT AS VALUE total FROM (
  SELECT SUM(amount) AS total FROM orders
)
