-- SQL init script for sample data (PostgreSQL syntax for bulk rows)
-- Creates tables and inserts sample rows (~200 expenses)

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL
);

CREATE TABLE expenses (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE RESTRICT,
  amount NUMERIC(12,2) NOT NULL,
  date DATE NOT NULL,
  description TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT now()
);

-- sample user and category
INSERT INTO users (name, email, password_hash) VALUES ('Demo User', 'demo@example.com', 'bcrypt$placeholder');
INSERT INTO categories (user_id, name) VALUES (1, 'Food'), (1, 'Transport'), (1, 'Subscriptions');

-- Insert ~200 sample expenses using generate_series
INSERT INTO expenses (user_id, category_id, amount, date, description, created_at)
SELECT 1,
       ((gs % 3) + 1)::int,
       round((random()*90 + 5)::numeric,2),
       (current_date - (gs % 365)),
       'Sample expense ' || gs,
       now() - (gs || ' minutes')::interval
FROM generate_series(1,200) gs;
