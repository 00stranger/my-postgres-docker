-- ============================================================
-- init.sql  –  runs automatically on first `docker compose up`
-- ============================================================

-- 1. TABLES

CREATE TABLE IF NOT EXISTS customers (
    id         SERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(150) UNIQUE NOT NULL,
    country    VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS products (
    id         SERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    category   VARCHAR(50),
    price      NUMERIC(10, 2) NOT NULL,
    stock      INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS orders (
    id          SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    product_id  INT REFERENCES products(id),
    quantity    INT NOT NULL,
    ordered_at  TIMESTAMP DEFAULT NOW()
);


-- 2. SEED DATA

INSERT INTO customers (name, email, country) VALUES
    ('Alice Johnson',  'alice@example.com',  'USA'),
    ('Bob Smith',      'bob@example.com',    'Canada'),
    ('Clara Diaz',     'clara@example.com',  'Mexico'),
    ('David Lee',      'david@example.com',  'USA'),
    ('Eva Rossi',      'eva@example.com',    'Italy');

INSERT INTO products (name, category, price, stock) VALUES
    ('Wireless Mouse',    'Electronics',  29.99, 100),
    ('USB-C Hub',         'Electronics',  49.99,  60),
    ('Standing Desk',     'Furniture',   299.00,  15),
    ('Notebook (A5)',     'Stationery',    4.99, 500),
    ('Mechanical Keyboard','Electronics', 89.99,  40);

INSERT INTO orders (customer_id, product_id, quantity) VALUES
    (1, 1, 2),
    (1, 3, 1),
    (2, 2, 1),
    (3, 4, 10),
    (4, 5, 1),
    (5, 1, 3),
    (2, 5, 2);


-- 3. HANDY VIEW  –  joins all three tables for easy reporting

CREATE OR REPLACE VIEW order_summary AS
SELECT
    o.id           AS order_id,
    c.name         AS customer,
    c.country,
    p.name         AS product,
    p.category,
    o.quantity,
    (o.quantity * p.price) AS total_price,
    o.ordered_at
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN products  p ON p.id = o.product_id;