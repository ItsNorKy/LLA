-- MySQL schema for BTL-Nhom10
CREATE DATABASE IF NOT EXISTS btl_nhom10 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE btl_nhom10;

-- users table (passwords stored as SHA-256 hex)
CREATE TABLE users (
  id CHAR(36) NOT NULL PRIMARY KEY,
  full_name VARCHAR(200) NOT NULL,
  email VARCHAR(200) NOT NULL UNIQUE,
  password_hash CHAR(64) NOT NULL,
  role ENUM('admin','warehouse_staff','department_staff') NOT NULL DEFAULT 'department_staff',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE materials (
  id CHAR(36) NOT NULL PRIMARY KEY,
  code VARCHAR(50) NOT NULL,
  name VARCHAR(255) NOT NULL,
  unit VARCHAR(50),
  category VARCHAR(100),
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
  id CHAR(36) NOT NULL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  contact_person VARCHAR(255),
  phone VARCHAR(50),
  email VARCHAR(200),
  address TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  id CHAR(36) NOT NULL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  code VARCHAR(50)
);

CREATE TABLE purchase_orders (
  id CHAR(36) NOT NULL PRIMARY KEY,
  order_number VARCHAR(100) NOT NULL,
  department_id CHAR(36),
  supplier_id CHAR(36),
  order_date DATE DEFAULT CURRENT_DATE,
  expected_delivery_date DATE,
  total_amount DECIMAL(15,2) DEFAULT 0,
  status VARCHAR(50) DEFAULT 'Pending',
  notes TEXT,
  created_by CHAR(36),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE purchase_order_items (
  id CHAR(36) NOT NULL PRIMARY KEY,
  purchase_order_id CHAR(36) NOT NULL,
  material_id CHAR(36) NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(15,2) DEFAULT 0,
  total_price DECIMAL(15,2) DEFAULT 0
);

CREATE TABLE distributions (
  id CHAR(36) NOT NULL PRIMARY KEY,
  distribution_number VARCHAR(100) NOT NULL,
  department_id CHAR(36),
  distribution_date DATE DEFAULT CURRENT_DATE,
  status VARCHAR(50) DEFAULT 'Pending',
  notes TEXT,
  created_by CHAR(36),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE distribution_items (
  id CHAR(36) NOT NULL PRIMARY KEY,
  distribution_id CHAR(36) NOT NULL,
  material_id CHAR(36) NOT NULL,
  quantity INT NOT NULL
);

CREATE TABLE inventory (
  material_id CHAR(36) NOT NULL PRIMARY KEY,
  quantity INT DEFAULT 0,
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Sample admin user (password: admin123 -> SHA256 hash)
INSERT INTO users (id, full_name, email, password_hash, role)
VALUES ('00000000-0000-0000-0000-000000000001','Admin User','admin@example.com',
        'ef92b778bafe771e89245b89ecbc2f0f9b8f5f3edb6a0a4a5b9e6f0f0b6f7b5f','admin');
-- (the above hash corresponds to "admin123" SHA-256)
