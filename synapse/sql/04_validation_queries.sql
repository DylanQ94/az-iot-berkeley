-- ============================================================
-- Az-IOT-Berkeley — Synapse Serverless SQL
-- Script: 04_validation_queries.sql
-- Purpose: Validate SQL views exposed by the Synapse serving layer.
-- ============================================================

USE iot_berkeley_lab_sql;
GO

-- 1. Confirm view existence
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME;
GO

-- 2. Row counts by view
SELECT 'vw_dim_mote' AS view_name, COUNT(*) AS row_count FROM dbo.vw_dim_mote
UNION ALL
SELECT 'vw_dim_date', COUNT(*) FROM dbo.vw_dim_date
UNION ALL
SELECT 'vw_dim_time', COUNT(*) FROM dbo.vw_dim_time
UNION ALL
SELECT 'vw_fact_sensor_reading', COUNT(*) FROM dbo.vw_fact_sensor_reading
UNION ALL
SELECT 'vw_fact_sensor_hourly', COUNT(*) FROM dbo.vw_fact_sensor_hourly
UNION ALL
SELECT 'vw_fact_sensor_daily', COUNT(*) FROM dbo.vw_fact_sensor_daily
UNION ALL
SELECT 'vw_fact_sensor_health', COUNT(*) FROM dbo.vw_fact_sensor_health;
GO

-- 3. Column metadata
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
ORDER BY TABLE_NAME, ORDINAL_POSITION;
GO

-- 4. Null checks on key columns
SELECT COUNT(*) AS null_mote_id_rows
FROM dbo.vw_dim_mote
WHERE mote_id IS NULL;
GO

SELECT COUNT(*) AS null_date_key_rows
FROM dbo.vw_dim_date
WHERE date_key IS NULL;
GO

SELECT COUNT(*) AS null_time_key_rows
FROM dbo.vw_dim_time
WHERE time_key IS NULL;
GO

SELECT COUNT(*) AS fact_sensor_reading_null_key_rows
FROM dbo.vw_fact_sensor_reading
WHERE reading_id IS NULL
   OR date_key IS NULL
   OR time_key IS NULL
   OR mote_id IS NULL;
GO

-- 5. Duplicate checks according to table grain
SELECT reading_id, COUNT(*) AS duplicate_count
FROM dbo.vw_fact_sensor_reading
GROUP BY reading_id
HAVING COUNT(*) > 1;
GO

SELECT date_key, event_hour, COUNT(*) AS duplicate_count
FROM dbo.vw_fact_sensor_hourly
GROUP BY date_key, event_hour
HAVING COUNT(*) > 1;
GO

SELECT date_key, COUNT(*) AS duplicate_count
FROM dbo.vw_fact_sensor_daily
GROUP BY date_key
HAVING COUNT(*) > 1;
GO

SELECT date_key, mote_id, COUNT(*) AS duplicate_count
FROM dbo.vw_fact_sensor_health
GROUP BY date_key, mote_id
HAVING COUNT(*) > 1;
GO

-- 6. Relationship checks between facts and dimensions
SELECT COUNT(*) AS fact_readings_without_date_dimension
FROM dbo.vw_fact_sensor_reading f
LEFT JOIN dbo.vw_dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;
GO

SELECT COUNT(*) AS fact_readings_without_time_dimension
FROM dbo.vw_fact_sensor_reading f
LEFT JOIN dbo.vw_dim_time t
    ON f.time_key = t.time_key
WHERE t.time_key IS NULL;
GO

SELECT COUNT(*) AS fact_readings_without_mote_dimension
FROM dbo.vw_fact_sensor_reading f
LEFT JOIN dbo.vw_dim_mote m
    ON f.mote_id = m.mote_id
WHERE m.mote_id IS NULL;
GO

-- 7. Basic analytical validations
SELECT
    d.full_date,
    AVG(f.temperature_celsius) AS avg_temperature_celsius
FROM dbo.vw_fact_sensor_reading f
JOIN dbo.vw_dim_date d
    ON f.date_key = d.date_key
GROUP BY d.full_date
ORDER BY d.full_date;
GO

SELECT
    d.full_date,
    COUNT(DISTINCT f.mote_id) AS active_sensor_count
FROM dbo.vw_fact_sensor_reading f
JOIN dbo.vw_dim_date d
    ON f.date_key = d.date_key
GROUP BY d.full_date
ORDER BY d.full_date;
GO

SELECT
    mote_id,
    MIN(voltage) AS min_voltage
FROM dbo.vw_fact_sensor_reading
GROUP BY mote_id
ORDER BY min_voltage;
GO

SELECT
    d.full_date,
    SUM(f.low_voltage_reading_count) AS low_voltage_readings
FROM dbo.vw_fact_sensor_daily f
JOIN dbo.vw_dim_date d
    ON f.date_key = d.date_key
GROUP BY d.full_date
ORDER BY d.full_date;
GO

SELECT
    event_hour,
    SUM(reading_count) AS reading_count,
    AVG(avg_temperature_celsius) AS avg_temperature_celsius,
    AVG(avg_voltage) AS avg_voltage
FROM dbo.vw_fact_sensor_hourly
GROUP BY event_hour
ORDER BY event_hour;
GO

SELECT *
FROM dbo.vw_dim_mote
WHERE metadata_available = 0;
GO
