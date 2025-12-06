-- Multiple recursive CTEs in one query
WITH RECURSIVE
  numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 5
  ),
  squares AS (
    SELECT 1 AS n, 1 AS square
    UNION ALL
    SELECT n + 1, (n + 1) * (n + 1) FROM squares WHERE n < 5
  )
SELECT n.n, s.square
FROM numbers n
JOIN squares s ON n.n = s.n
