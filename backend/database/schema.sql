-- ============================================
-- Apple Backend - Database Schema & Sample Data
-- ============================================
-- Compatible with: MySQL, PostgreSQL, H2
-- ============================================

-- Drop table if exists (optional, for clean setup)
-- DROP TABLE IF EXISTS product;

-- Create product table
CREATE TABLE IF NOT EXISTS product (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    category VARCHAR(255),
    price DOUBLE PRECISION
);

-- For PostgreSQL, use this instead of above:
-- CREATE TABLE IF NOT EXISTS product (
--     id BIGSERIAL PRIMARY KEY,
--     name VARCHAR(255),
--     category VARCHAR(255),
--     price DOUBLE PRECISION
-- );

-- Sample data
INSERT INTO product (name, category, price) VALUES
    ('iPhone 14 Pro', 'iPhone', 129999.00),
    ('iPhone 14', 'iPhone', 79999.00),
    ('MacBook Pro 14"', 'Mac', 199999.00),
    ('iPad 10th Gen', 'iPad', 44999.00),
    ('Apple Watch Series 8', 'Watch', 45999.00);
