-- Categories
INSERT INTO categories (name, type) VALUES
('Rent','expense'),
('Groceries','expense'),
('Eating Out','expense'),
('Transport','expense'),
('Fun','expense'),
('Paycheck','income');

-- Budgets for Jan 2026
INSERT INTO budgets (month, category_id, limit_amount)
SELECT DATE('2026-01-01'), id,
  CASE name
    WHEN 'Rent' THEN 1200
    WHEN 'Groceries' THEN 400
    WHEN 'Eating Out' THEN 150
    WHEN 'Transport' THEN 100
    WHEN 'Fun' THEN 120
  END
FROM categories
WHERE type = 'expense';

-- Transactions
INSERT INTO transactions (date, amount, category_id, merchant, note) VALUES
('2026-01-01', 1200, (SELECT id FROM categories WHERE name='Rent'), 'Landlord', 'January rent'),
('2026-01-02', 56.40, (SELECT id FROM categories WHERE name='Groceries'), 'Walmart', ''),
('2026-01-03', 19.80, (SELECT id FROM categories WHERE name='Eating Out'), 'Chipotle', ''),
('2026-01-05', 50.00, (SELECT id FROM categories WHERE name='Transport'), 'OC Transpo', 'Bus pass'),
('2026-01-06', 2000.00, (SELECT id FROM categories WHERE name='Paycheck'), 'Employer', 'Payday');
