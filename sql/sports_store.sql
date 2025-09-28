-- Tạo database
CREATE DATABASE IF NOT EXISTS sports_store CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sports_store;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Bảng products
CREATE TABLE products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  category VARCHAR(100) NOT NULL,
  price INT NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  image VARCHAR(255) DEFAULT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bảng orders (đơn giản)
CREATE TABLE orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(255),
  address TEXT,
  phone VARCHAR(50),
  total INT,
  status VARCHAR(50) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bảng order_items
CREATE TABLE order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price INT NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dữ liệu mẫu
INSERT INTO products (name, category, price, stock, image, description) VALUES
('Giày chạy Nike Air', 'running', 2500000, 10, 'nike_air.jpg', 'Giày nhẹ, thoáng, phù hợp chạy bộ.'),
('Bóng đá Adidas', 'football', 500000, 25, 'adidas_ball.jpg', 'Bóng đạt chuẩn thi đấu.'),
('Tạ tay 10kg', 'gym', 300000, 15, 'dumbbell.jpg', 'Tạ tay bọc cao su.'),
('Vợt cầu lông Yonex', 'badminton', 1200000, 20, 'yonex_racket.jpg', 'Vợt nhẹ cho trình độ trung-cao.'),
('Bóng bàn DHS 3 sao', 'table_tennis', 150000, 50, 'dhs_ball.jpg', 'Bóng tiêu chuẩn thi đấu.'),
('Vợt tennis Wilson', 'tennis', 2800000, 15, 'wilson_racket.jpg', 'Vợt carbon siêu bền.');

