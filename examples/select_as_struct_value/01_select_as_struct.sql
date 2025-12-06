-- SELECT AS STRUCT returns a single STRUCT with named fields
SELECT AS STRUCT 1 AS a, 2 AS b, 3 AS c

-- SELECT AS STRUCT with multiple rows creates array of structs
SELECT AS STRUCT id, name, email FROM users

-- SELECT AS STRUCT with expressions
SELECT AS STRUCT
  user_id,
  COUNT(*) AS order_count,
  SUM(amount) AS total_amount
FROM orders
GROUP BY user_id
