-- ============================================================
-- Az-IOT-Berkeley — Synapse Serverless SQL
-- Script: 02_create_external_access.sql
-- Purpose: Configure managed identity access metadata and ADLS data source.
-- ============================================================

USE iot_berkeley_lab_sql;
GO

CREATE DATABASE SCOPED CREDENTIAL synapse_managed_identity
WITH IDENTITY = 'Managed Identity';
GO

CREATE EXTERNAL DATA SOURCE iot_berkeley_lake
WITH (
    LOCATION = 'https://saiotberkeley.dfs.core.windows.net/iot-berkeley-lab',
    CREDENTIAL = synapse_managed_identity
);
GO
