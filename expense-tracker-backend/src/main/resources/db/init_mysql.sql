-- MySQL init script for sample data (MySQL 8+)
-- Creates tables and inserts sample rows (~200 expenses)

DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE categories (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  name VARCHAR(255) NOT NULL
)
ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE expenses (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT NOT NULL,
  category_id BIGINT NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  date DATE NOT NULL,
  description TEXT,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- foreign keys removed to simplify schema

-- sample user and categories
INSERT INTO users (name, email, password_hash) VALUES ('Demo User', 'demo@example.com', 'bcrypt$placeholder');
INSERT INTO categories (user_id, name) VALUES (1, 'Food'), (1, 'Transport'), (1, 'Subscriptions');

-- Insert ~200 sample expenses using a recursive CTE (MySQL 8+)
-- Insert ~200 sample expenses using a loop/procedure (compatible with older MySQL)
DELIMITER $$
DROP PROCEDURE IF EXISTS populate_expenses$$
CREATE PROCEDURE populate_expenses()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 200 DO
    INSERT INTO expenses (user_id, category_id, amount, date, description, created_at)
    VALUES (
      1,
      ((i % 3) + 1),
      ROUND((RAND() * 90 + 5), 2),
      DATE_SUB(CURDATE(), INTERVAL (i % 365) DAY),
      CONCAT('Sample expense ', i),
      DATE_SUB(NOW(), INTERVAL i MINUTE)
    );
    SET i = i + 1;
  END WHILE;
END$$
DELIMITER ;

CALL populate_expenses();
DROP PROCEDURE IF EXISTS populate_expenses;
