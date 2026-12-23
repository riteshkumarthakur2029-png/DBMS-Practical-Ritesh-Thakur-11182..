-- ============================================================
-- Name: Ritesh Thakur
-- Roll Number: 11182
-- Unit Number: 5
-- Question Number: 5.2
-- Practical Title: Automated Audit Trail Using Triggers
-- ============================================================

DROP TABLE IF EXISTS Product_Audit, Product_5_2 CASCADE;

CREATE TABLE Product_5_2 (
    product_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE Product_Audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INT,
    operation VARCHAR(10),
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    old_stock INT,
    new_stock INT,
    changed_by TEXT DEFAULT CURRENT_USER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_product_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO Product_Audit (product_id, operation, old_price, new_price, old_stock, new_stock)
        VALUES (OLD.product_id, 'UPDATE', OLD.price, NEW.price, OLD.stock, NEW.stock);
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO Product_Audit (product_id, operation, old_price, old_stock)
        VALUES (OLD.product_id, 'DELETE', OLD.price, OLD.stock);
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_product_audit
AFTER UPDATE OR DELETE ON Product_5_2
FOR EACH ROW EXECUTE FUNCTION log_product_changes();

-- Test Trigger
INSERT INTO Product_5_2 VALUES (1, 'Keyboard', 1500.00, 20), (2, 'Mouse', 600.00, 35);
UPDATE Product_5_2 SET price = 1400.00, stock = 18 WHERE product_id = 1;
DELETE FROM Product_5_2 WHERE product_id = 2;

SELECT * FROM Product_Audit;

-- Role-Based Access Control (run as superuser)
/*
CREATE ROLE admin_role;
CREATE ROLE inventory_manager;
CREATE ROLE read_only_auditor;

GRANT ALL PRIVILEGES ON Product_5_2, Product_Audit TO admin_role;
GRANT SELECT, INSERT, UPDATE ON Product_5_2 TO inventory_manager;
GRANT SELECT ON Product_Audit TO read_only_auditor;
*/