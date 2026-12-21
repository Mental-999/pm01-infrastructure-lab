-- S2-02: Вариант 2.5, LT-25
CREATE SCHEMA IF NOT EXISTS s2_lt;

CREATE TABLE IF NOT EXISTS s2_lt.shipments (
    tracking TEXT PRIMARY KEY,
    destination TEXT NOT NULL
);

INSERT INTO s2_lt.shipments (tracking, destination)
VALUES ('LT-25-TEST-001', 'Склад №5')
ON CONFLICT (tracking) DO NOTHING;

CREATE ROLE s2_lt_readonly NOLOGIN;
GRANT USAGE ON SCHEMA s2_lt TO s2_lt_readonly;
GRANT SELECT ON s2_lt.shipments TO s2_lt_readonly;

CREATE ROLE s2_lt_app NOLOGIN;
GRANT USAGE ON SCHEMA s2_lt TO s2_lt_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON s2_lt.shipments TO s2_lt_app;
