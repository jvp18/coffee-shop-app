-- Coffee Shop Database Schema

CREATE DATABASE coffee_shop_app;
USE coffee_shop_app;

-- Orders Table
CREATE TABLE orders (
	order_id INT AUTO_INCREMENT PRIMARY KEY,
	recipient_name VARCHAR(100) NOT NULL,
	address_line_1 VARCHAR(150) NOT NULL,
	address_line_2 VARCHAR(150) NULL,
	city VARCHAR(100) NOT NULL,
	post_code VARCHAR(15) NOT NULL,
	order_status ENUM('Processing','Shipped','Delivered','Cancelled') NOT NULL DEFAULT 'Processing',
	total_amount DECIMAL(10,2) NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products Table
CREATE TABLE products (
	product_id INT AUTO_INCREMENT PRIMARY KEY,
	product_name VARCHAR(100) NOT NULL,
	price DECIMAL(10,2) UNSIGNED NOT NULL CHECK (price > 0),
	stock_quantity INT UNSIGNED NOT NULL
);

-- Order Items Table
CREATE TABLE order_items (
	order_item_id INT AUTO_INCREMENT PRIMARY KEY,
	order_id INT NOT NULL,
	product_id INT NOT NULL,
	quantity INT UNSIGNED NOT NULL CHECK (quantity > 0),
	unit_price DECIMAL(10,2) UNSIGNED NOT NULL,
	FOREIGN KEY(order_id) REFERENCES orders(order_id),
	FOREIGN KEY(product_id) REFERENCES products(product_id)
);

-- Carts Table
CREATE TABLE carts (
	cart_id INT AUTO_INCREMENT PRIMARY KEY,
	session_id VARCHAR(250) NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Cart Items Table
CREATE TABLE cart_items (
	cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
	cart_id INT NOT NULL,
	product_id INT NOT NULL,
	quantity INT UNSIGNED NOT NULL CHECK (quantity > 0),
	FOREIGN KEY(cart_id) REFERENCES carts(cart_id),
	FOREIGN KEY(product_id) REFERENCES products(product_id),
	UNIQUE (cart_id, product_id)
);

