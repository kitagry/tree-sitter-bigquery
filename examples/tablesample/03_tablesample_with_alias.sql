-- TABLESAMPLE with table alias
SELECT t.id, t.name
FROM large_dataset.users TABLESAMPLE SYSTEM (1 PERCENT) AS t

-- TABLESAMPLE with alias (no AS)
SELECT t.id, t.value
FROM dataset.measurements TABLESAMPLE SYSTEM (5000 ROWS) t
WHERE t.value > 100
