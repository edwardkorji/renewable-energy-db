
-- ============================================
-- RENEWABLE ENERGY MANAGEMENT SYSTEM
-- ============================================

-- 1. Update SITE
UPDATE site
SET region = 'Central Anatolia',
    address = 'Ankara, Turkey'
WHERE site_id = 1;

-- 2. Update ENERGY_SOURCE
UPDATE energy_source
SET description = 'Electricity generated using solar panels'
WHERE source_id = 1;

-- 3. Update POWER_PLANT
UPDATE power_plant
SET capacity_mw = 120.00
WHERE plant_id = 1;

-- 4. Update EQUIPMENT
UPDATE equipment
SET status = 'faulty'
WHERE equipment_id = 1;

-- 5. Update ENERGY_PRODUCTION
UPDATE energy_production
SET kwh_generated = 30000.00
WHERE production_id = 1;

-- 6. Update CUSTOMER
UPDATE customer
SET email = 'newemail@email.com',
    phone = '5550001111'
WHERE customer_id = 1;

-- 7. Update CONTRACT
UPDATE contract
SET price_per_kwh = 0.2000
WHERE contract_id = 1;

-- 8. Update INVOICE
UPDATE invoice
SET paid_status = 'paid'
WHERE invoice_id = 2;

-- 9. Update EMPLOYEE
UPDATE employee
SET salary = 55000.00
WHERE employee_id = 1;

-- 10. Update PLANT_ASSIGNMENT
UPDATE plant_assignment
SET assigned_date = '2026-02-01'
WHERE assignment_id = 1;

-- 11. Update MAINTENANCE
UPDATE maintenance
SET cost = 1800.00,
    description = 'Completed regular inspection'
WHERE maintenance_id = 1;

