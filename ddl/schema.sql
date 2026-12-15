-- drop the kids first or postgres complains
DROP TABLE IF EXISTS invoice CASCADE;
DROP TABLE IF EXISTS performs CASCADE;
DROP TABLE IF EXISTS maintenance CASCADE;
DROP TABLE IF EXISTS contract CASCADE;
DROP TABLE IF EXISTS generation_unit CASCADE;
DROP TABLE IF EXISTS weather_log CASCADE;
DROP TABLE IF EXISTS production_log CASCADE;
DROP TABLE IF EXISTS employee CASCADE;
DROP TABLE IF EXISTS power_plant CASCADE;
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

CREATE TABLE power_plant (
    plant_id        SERIAL PRIMARY KEY,
    plant_name      VARCHAR(80) NOT NULL,
    capacity_mw     DECIMAL(8,2) NOT NULL CHECK (capacity_mw > 0),
    commission_date DATE,
    status          VARCHAR(20) DEFAULT 'active',
    city            VARCHAR(50),
    region          VARCHAR(50),
    type_id         INT NOT NULL,
    FOREIGN KEY (type_id) REFERENCES energy_type(type_id)
);

CREATE TABLE employee (
    employee_id   SERIAL PRIMARY KEY,
    first_name    VARCHAR(40) NOT NULL,
    last_name     VARCHAR(40) NOT NULL,
    position      VARCHAR(30),
    hire_date     DATE DEFAULT CURRENT_DATE,
    salary        DECIMAL(10,2) CHECK (salary > 0),
    plant_id      INT NOT NULL,
    supervisor_id INT,
    FOREIGN KEY (plant_id) REFERENCES power_plant(plant_id),
    -- points back at employee, boss has no supervisor so its null
    FOREIGN KEY (supervisor_id) REFERENCES employee(employee_id)
);

CREATE TABLE production_log (
    plant_id        INT NOT NULL,
    log_date        DATE NOT NULL,
    kwh_produced    DECIMAL(12,2) NOT NULL CHECK (kwh_produced >= 0),
    operating_hours DECIMAL(4,2) CHECK (operating_hours BETWEEN 0 AND 24),
    -- cant exist without a plant, one row per plant per day
    PRIMARY KEY (plant_id, log_date),
    FOREIGN KEY (plant_id) REFERENCES power_plant(plant_id) ON DELETE CASCADE
);

CREATE TABLE weather_log (
    plant_id         INT NOT NULL,
    record_date      DATE NOT NULL,
    wind_speed_ms    DECIMAL(5,2),
    solar_irradiance DECIMAL(7,2),
    avg_temp_c       DECIMAL(4,1),
    -- same deal as production_log
    PRIMARY KEY (plant_id, record_date),
    FOREIGN KEY (plant_id) REFERENCES power_plant(plant_id) ON DELETE CASCADE
);

CREATE TABLE generation_unit (
    unit_id      SERIAL PRIMARY KEY,
    plant_id     INT NOT NULL,
    serial_no    VARCHAR(30) NOT NULL UNIQUE,
    unit_type    VARCHAR(20),
    rated_kw     DECIMAL(8,2) NOT NULL CHECK (rated_kw > 0),
    install_date DATE,
    status       VARCHAR(20) DEFAULT 'operational',
    FOREIGN KEY (plant_id) REFERENCES power_plant(plant_id)
);

CREATE TABLE contract (
    contract_id   SERIAL PRIMARY KEY,
    customer_id   INT NOT NULL,
    plant_id      INT NOT NULL,
    start_date    DATE NOT NULL,
    -- no end date yet if its still running
    end_date      DATE,
    price_per_kwh DECIMAL(6,4) NOT NULL CHECK (price_per_kwh > 0),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    FOREIGN KEY (plant_id) REFERENCES power_plant(plant_id)
);

CREATE TABLE maintenance (
    maintenance_id SERIAL PRIMARY KEY,
    unit_id        INT NOT NULL,
    maint_type     VARCHAR(20),
    start_date     DATE NOT NULL,
    -- empty end_date = still being fixed
    end_date       DATE,
    cost           DECIMAL(10,2) DEFAULT 0 CHECK (cost >= 0),
    FOREIGN KEY (unit_id) REFERENCES generation_unit(unit_id)
);

CREATE TABLE performs (
    employee_id    INT NOT NULL,
    maintenance_id INT NOT NULL,
    hours_worked   DECIMAL(5,2) CHECK (hours_worked > 0),
    -- links employees to jobs, hours go here since its per person per job
    PRIMARY KEY (employee_id, maintenance_id),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
    FOREIGN KEY (maintenance_id) REFERENCES maintenance(maintenance_id)
);

CREATE TABLE invoice (
    invoice_id  SERIAL PRIMARY KEY,
    contract_id INT NOT NULL,
    issue_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date    DATE NOT NULL,
    -- empty paid_date = not paid yet
    paid_date   DATE,
    kwh_billed  DECIMAL(12,2) NOT NULL CHECK (kwh_billed >= 0),
    amount      DECIMAL(12,2) NOT NULL CHECK (amount >= 0),
    FOREIGN KEY (contract_id) REFERENCES contract(contract_id)
);
