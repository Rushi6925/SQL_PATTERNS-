-- SQL Pattern Practice Dataset 

DROP TABLE IF EXISTS raw_customer_import, promotions, events, order_items, orders, products, customers, employees CASCADE;

CREATE TABLE employees (
  employee_id INTEGER PRIMARY KEY,
  employee_name VARCHAR(100) NOT NULL,
  department VARCHAR(50),
  job_title VARCHAR(50),
  manager_id INTEGER REFERENCES employees(employee_id),
  hire_date DATE
);

CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  email VARCHAR(150),
  city VARCHAR(60),
  state VARCHAR(60),
  signup_date DATE,
  acquisition_channel VARCHAR(40),
  referred_by_customer_id INTEGER REFERENCES customers(customer_id)
);

CREATE TABLE products (
  product_id INTEGER PRIMARY KEY,
  product_name VARCHAR(120),
  category VARCHAR(50),
  unit_price NUMERIC(12,2),
  active BOOLEAN
);

CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER REFERENCES customers(customer_id),
  order_timestamp TIMESTAMP,
  order_date DATE,
  order_status VARCHAR(30),
  payment_method VARCHAR(40),
  sales_channel VARCHAR(30),
  shipping_city VARCHAR(60),
  discount_amount NUMERIC(12,2)
);

CREATE TABLE order_items (
  order_item_id INTEGER PRIMARY KEY,
  order_id INTEGER REFERENCES orders(order_id),
  product_id INTEGER REFERENCES products(product_id),
  quantity INTEGER,
  unit_price NUMERIC(12,2),
  line_amount NUMERIC(12,2)
);

CREATE TABLE events (
  event_id INTEGER PRIMARY KEY,
  customer_id INTEGER REFERENCES customers(customer_id),
  event_timestamp TIMESTAMP,
  event_name VARCHAR(40),
  device VARCHAR(30),
  session_source VARCHAR(40)
);

CREATE TABLE promotions (
  promotion_id INTEGER PRIMARY KEY,
  promotion_name VARCHAR(100),
  category VARCHAR(50),
  start_date DATE,
  end_date DATE,
  discount_percent INTEGER
);

-- This is intentionally a staging table: customer_id is NOT unique.
CREATE TABLE raw_customer_import (
  source_row_id INTEGER PRIMARY KEY,
  customer_id INTEGER,
  customer_name VARCHAR(100),
  email VARCHAR(150),
  city VARCHAR(60),
  imported_at TIMESTAMP
);

-- indexes for practice queries
CREATE INDEX idx_orders_customer_date ON orders(customer_id, order_date);
CREATE INDEX idx_events_customer_time ON events(customer_id, event_timestamp);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_promotions_dates ON promotions(start_date, end_date);


