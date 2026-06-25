-- ============================================================
-- Az-IOT-Berkeley — Synapse Serverless SQL
-- Script: 03_create_gold_views.sql
-- Purpose: Create SQL views over the Gold Delta folders in ADLS Gen2.
-- ============================================================

USE iot_berkeley_lab_sql;
GO

CREATE OR ALTER VIEW dbo.vw_dim_mote AS
SELECT *
FROM OPENROWSET(
    BULK 'gold/dim_mote/',
    DATA_SOURCE = 'iot_berkeley_lake',
    FORMAT = 'DELTA'
) AS src;
GO

CREATE OR ALTER VIEW dbo.vw_dim_date AS
SELECT *
FROM OPENROWSET(
    BULK 'gold/dim_date/',
    DATA_SOURCE = 'iot_berkeley_lake',
    FORMAT = 'DELTA'
) AS src;
GO

CREATE OR ALTER VIEW dbo.vw_dim_time AS
SELECT *
FROM OPENROWSET(
    BULK 'gold/dim_time/',
    DATA_SOURCE = 'iot_berkeley_lake',
    FORMAT = 'DELTA'
) AS src;
GO

CREATE OR ALTER VIEW dbo.vw_fact_sensor_reading AS
SELECT *
FROM OPENROWSET(
    BULK 'gold/fact_sensor_reading/',
    DATA_SOURCE = 'iot_berkeley_lake',
    FORMAT = 'DELTA'
) AS src;
GO

CREATE OR ALTER VIEW dbo.vw_fact_sensor_hourly AS
SELECT *
FROM OPENROWSET(
    BULK 'gold/fact_sensor_hourly/',
    DATA_SOURCE = 'iot_berkeley_lake',
    FORMAT = 'DELTA'
) AS src;
GO

CREATE OR ALTER VIEW dbo.vw_fact_sensor_daily AS
SELECT *
FROM OPENROWSET(
    BULK 'gold/fact_sensor_daily/',
    DATA_SOURCE = 'iot_berkeley_lake',
    FORMAT = 'DELTA'
) AS src;
GO

CREATE OR ALTER VIEW dbo.vw_fact_sensor_health AS
SELECT *
FROM OPENROWSET(
    BULK 'gold/fact_sensor_health/',
    DATA_SOURCE = 'iot_berkeley_lake',
    FORMAT = 'DELTA'
) AS src;
GO
