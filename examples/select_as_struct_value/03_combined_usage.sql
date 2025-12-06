-- SELECT AS STRUCT with JOIN
SELECT AS STRUCT
  u.id,
  u.name,
  o.order_id,
  o.amount
FROM users u
JOIN orders o ON u.id = o.user_id

-- SELECT AS STRUCT in subquery
SELECT * FROM (
  SELECT AS STRUCT id, name FROM users WHERE active = TRUE
)

-- Nested SELECT AS STRUCT
SELECT AS STRUCT
  id,
  name,
  (SELECT AS STRUCT order_id, amount FROM orders WHERE user_id = users.id LIMIT 1) AS latest_order
FROM users
