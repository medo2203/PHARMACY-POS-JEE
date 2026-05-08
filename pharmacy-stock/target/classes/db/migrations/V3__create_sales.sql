-- Sales header
CREATE TABLE IF NOT EXISTS sales (
    id          SERIAL PRIMARY KEY,
    total_amount NUMERIC(10,2) NOT NULL,
    cashier_id  INT REFERENCES users(id) ON DELETE SET NULL,
    sold_at     TIMESTAMPTZ DEFAULT NOW()
);

-- Sale line items
CREATE TABLE IF NOT EXISTS sale_items (
    id          SERIAL PRIMARY KEY,
    sale_id     INT NOT NULL REFERENCES sales(id) ON DELETE CASCADE,
    medicine_id INT REFERENCES medicines(id) ON DELETE SET NULL,
    medicine_name VARCHAR(200) NOT NULL,
    quantity    INT NOT NULL CHECK (quantity > 0),
    unit_price  NUMERIC(10,2) NOT NULL,
    line_total  NUMERIC(10,2) NOT NULL
);
