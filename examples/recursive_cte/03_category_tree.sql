-- Category tree: Find all subcategories
WITH RECURSIVE category_tree AS (
  -- Root categories
  SELECT id, name, parent_id, ARRAY[name] AS path
  FROM categories
  WHERE parent_id IS NULL

  UNION ALL

  -- Child categories
  SELECT c.id, c.name, c.parent_id, ARRAY_CONCAT(ct.path, [c.name])
  FROM categories c
  JOIN category_tree ct ON c.parent_id = ct.id
)
SELECT * FROM category_tree
