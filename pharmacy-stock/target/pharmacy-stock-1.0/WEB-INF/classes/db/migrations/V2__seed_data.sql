-- V2: Seed initial data
-- Default admin user  (password: admin123  → SHA-256 hex)
INSERT INTO users (username, password, role)
VALUES ('admin',
        '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9',
        'ADMIN')
ON CONFLICT (username) DO NOTHING;

-- Sample categories
INSERT INTO categories (name)
VALUES ('Antibiotics'), ('Analgesics'), ('Vitamins'), ('Antivirals')
ON CONFLICT DO NOTHING;

-- Sample suppliers
INSERT INTO suppliers (name, phone, email)
VALUES ('PharmaCo',   '0600000001', 'contact@pharmaco.ma'),
       ('MediSupply', '0600000002', 'info@medisupply.ma')
ON CONFLICT DO NOTHING;
