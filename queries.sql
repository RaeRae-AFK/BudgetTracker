-- List everything
SELECT * FROM categories;
SELECT * FROM transactions;

-- Spending total (treats negative as spending, pos as income)
SELECT
  SUM(CASE WHEN amount < 0 THEN -amount ELSE 0 END) AS total_spent,
  SUM(CASE WHEN amount > 0 THEN amount ELSE 0 END) AS total_income
FROM transactions;

-- Balance
SELECT SUM(amount) AS balance
FROM transactions;

-- Spendings by category
SELECT
  c.name AS category,
  SUM(-t.amount) AS spent
FROM transactions t
JOIN categories c ON c.id = t.category_id
WHERE t.amount < 0
GROUP BY c.name
ORDER BY spent DESC;

