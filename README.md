# Budget Tracker (SQL)

This is simple SQLite-based budget tracking project that stores income and expenses. It also categorizes transactions and generates monthly financial summaries using SQL.

## Files
- `schema.sql` – database structure and constraints
- `seed.sql` – sample data for testing
- `queries.sql` – SQL queries for analysis and reporting

## How to Run
```bash
sqlite3 budget.db < schema.sql
sqlite3 budget.db < seed.sql
sqlite3 budget.db < queries.sql
