CREATE DATABASE IF NOT EXISTS pharmacy_db CHARACTER SET utf8mb4;
USE pharmacy_db;

CREATE TABLE categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE suppliers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  email VARCHAR(100),
  address VARCHAR(255)
);

CREATE TABLE medicines (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  description TEXT,
  price DECIMAL(10,2) NOT NULL DEFAULT 0,
  quantity INT NOT NULL DEFAULT 0,
  min_stock INT NOT NULL DEFAULT 10,
  expiry_date DATE,
  category_id INT,
  supplier_id INT,
  FOREIGN KEY (category_id) REFERENCES categories(id),
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(80) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('ADMIN','STAFF') NOT NULL DEFAULT 'STAFF',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stock_movements (
  id INT AUTO_INCREMENT PRIMARY KEY,
  medicine_id INT NOT NULL,
  type ENUM('IN','OUT') NOT NULL,
  quantity INT NOT NULL,
  note VARCHAR(255),
  moved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  user_id INT,
  FOREIGN KEY (medicine_id) REFERENCES medicines(id),
  FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Default admin user (password: admin123)
INSERT INTO users (username, password, role)
VALUES ('admin', SHA2('admin123', 256), 'ADMIN');

-- Sample data
INSERT INTO categories (name) VALUES ('Antibiotics'), ('Analgesics'), ('Vitamins'), ('Antivirals');
INSERT INTO suppliers (name, phone, email) VALUES
  ('PharmaCo', '0600000001', 'contact@pharmaco.ma'),
  ('MediSupply', '0600000002', 'info@medisupply.ma');
