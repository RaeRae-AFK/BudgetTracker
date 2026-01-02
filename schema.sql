CREATE TABLE categories (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    type TEXT NOT NULL CHECK (type IN ('expense','income'))
);

CREATE TABLE budgets (
  id INTEGER PRIMARY KEY,
  month DATE NOT NULL,
  category_id INTEGER NOT NULL,
  limit_amount REAL NOT NULL CHECK (limit_amount >= 0),
  UNIQUE (month, category_id),
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE transactions (
  id INTEGER PRIMARY KEY,
  date DATE NOT NULL,
  amount REAL NOT NULL CHECK (amount >= 0),
  category_id INTEGER NOT NULL,
  merchant TEXT,
  note TEXT,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE INDEX idx_transactions_date ON transactions(date);
CREATE INDEX idx_transactions_category ON transactions(category_id);