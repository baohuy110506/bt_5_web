-- =====================================================
-- MySQL 8 Database Schema for bt5_web
-- Bảng trước mắt: roles (USER, ADMIN) & users
-- =====================================================

CREATE DATABASE IF NOT EXISTS bt5_web
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE bt5_web;

-- 1. Bảng phân quyền (roles)
CREATE TABLE IF NOT EXISTS roles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30) NOT NULL UNIQUE,
    description VARCHAR(150) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Bảng người dùng (users)
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role_id BIGINT NOT NULL,
    active TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES roles(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Bảng danh mục (categories)
CREATE TABLE IF NOT EXISTS categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    images VARCHAR(255) NULL,
    status INT NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed 2 role mặc định: ADMIN và USER
INSERT INTO roles (name, description) VALUES
    ('ADMIN', 'Quản trị viên hệ thống'),
    ('USER', 'Người dùng thông thường')
ON DUPLICATE KEY UPDATE description = VALUES(description);

-- Lưu ý: Tài khoản admin mặc định (username: admin / password: admin123, role: ADMIN)
-- sẽ được DataInitializer tự động tạo (với mật khẩu mã hóa PBKDF2) khi khởi chạy ứng dụng.
