-- V1: Create all tables for pharmacy_db
-- Run against an existing PostgreSQL database (pharmacy_db)

CREATE TABLE IF NOT EXISTS categories (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS suppliers (
    id      SERIAL PRIMARY KEY,
    name    VARCHAR(150) NOT NULL,
    phone   VARCHAR(20),
    email   VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS medicines (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    description TEXT,
    price       NUMERIC(10, 2) NOT NULL DEFAULT 0,
    quantity    INT            NOT NULL DEFAULT 0,
    min_stock   INT            NOT NULL DEFAULT 10,
    expiry_date DATE,
    category_id INT REFERENCES categories (id),
    supplier_id INT REFERENCES suppliers (id)
);

CREATE TABLE IF NOT EXISTS users (
    id         SERIAL PRIMARY KEY,
    username   VARCHAR(80)  NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,
    role       VARCHAR(10)  NOT NULL DEFAULT 'STAFF' CHECK (role IN ('ADMIN', 'STAFF')),
    created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS stock_movements (
    id          SERIAL PRIMARY KEY,
    medicine_id INT         NOT NULL REFERENCES medicines (id),
    type        VARCHAR(3)  NOT NULL CHECK (type IN ('IN', 'OUT')),
    quantity    INT         NOT NULL,
    note        VARCHAR(255),
    moved_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    user_id     INT         REFERENCES users (id)
);
