DROP SCHEMA IF EXISTS s2_lt CASCADE;
DROP ROLE IF EXISTS s2_lt_readonly;
DROP ROLE IF EXISTS s2_lt_app;

CREATE SCHEMA s2_lt;
CREATE TABLE s2_lt.shipments (tracking TEXT PRIMARY KEY, destination TEXT NOT NULL);
INSERT INTO s2_lt.shipments (tracking, destination) VALUES ('LT-25-TEST-001', 'Склад №5');

CREATE ROLE s2_lt_readonly NOLOGIN;
GRANT USAGE ON SCHEMA s2_lt TO s2_lt_readonly;
GRANT SELECT ON s2_lt.shipments TO s2_lt_readonly;

CREATE ROLE s2_lt_app NOLOGIN;
GRANT USAGE ON SCHEMA s2_lt TO s2_lt_app;
GRANT SELECT, INSERT, UPDATE ON s2_lt.shipments TO s2_lt_app;
