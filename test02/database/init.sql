CREATE DATABASE IF NOT EXISTS testdb;
USE testdb;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    description TEXT,
    category VARCHAR(50)
);

INSERT INTO users (username, password, email, full_name) VALUES 
('admin', 'admin123', 'admin@example.com', 'System Administrator'),
('john_doe', 'password123', 'john@example.com', 'John Doe'),
('jane_smith', 'secret456', 'jane@example.com', 'Jane Smith');

INSERT INTO products (name, price, description, category) VALUES
('Gaming Laptop', 1500.00, 'High performance gaming laptop', 'Electronics'),
('Wireless Mouse', 25.50, 'Ergonomic wireless mouse', 'Accessories'),
('Mechanical Keyboard', 75.00, 'RGB mechanical keyboard', 'Accessories'),
('Monitor 24inch', 300.00, 'Full HD monitor', 'Electronics'),
('Webcam', 45.00, '1080p webcam', 'Accessories');
