CREATE DATABASE IF NOT EXISTS coffee_shop;
USE coffee_shop;
DROP TABLE IF EXISTS transactions, products, stores;

CREATE TABLE stores (
  store_id INT PRIMARY KEY,
  store_location VARCHAR(50) NOT NULL
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_category VARCHAR(50) NOT NULL,
  product_type VARCHAR(50) NOT NULL,
  product_detail VARCHAR(80) NOT NULL,
  size VARCHAR(20)
);
CREATE TABLE transactions (
  transaction_id INT PRIMARY KEY,
  transaction_date DATE NOT NULL,
  transaction_time TIME NOT NULL,
  store_id INT NOT NULL,
  product_id INT NOT NULL,
  transaction_qty INT NOT NULL CHECK (transaction_qty > 0),
  unit_price DECIMAL(8,2) NOT NULL CHECK (unit_price > 0),
  FOREIGN KEY (store_id) REFERENCES stores(store_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);