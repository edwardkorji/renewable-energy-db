-- drop the kids first or postgres complains
DROP TABLE IF EXISTS customer CASCADE;
DROP TABLE IF EXISTS energy_type CASCADE;

CREATE TABLE energy_type (
    type_id              SERIAL PRIMARY KEY,
    type_name            VARCHAR(30) NOT NULL UNIQUE,
    co2_saved_kg_per_mwh DECIMAL(8,2) DEFAULT 0
);

CREATE TABLE customer (
    customer_id   SERIAL PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    customer_type VARCHAR(20) DEFAULT 'residential',
    email         VARCHAR(100) UNIQUE,
    city          VARCHAR(50)
);
