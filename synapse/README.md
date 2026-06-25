# Azure Synapse Analytics Serverless SQL Artifacts

This folder contains SQL scripts for the Synapse Serverless SQL serving layer.

Synapse was used to expose the Databricks Gold Delta folders through SQL views without copying or materializing the data.

## SQL Scripts

```text
sql/
  01_create_database.sql
  02_create_external_access.sql
  03_create_gold_views.sql
  04_validation_queries.sql
```

## Implemented Objects

- Database: `iot_berkeley_lab_sql`
- Credential: `synapse_managed_identity`
- External data source: `iot_berkeley_lake`
- Views:
  - `dbo.vw_dim_mote`
  - `dbo.vw_dim_date`
  - `dbo.vw_dim_time`
  - `dbo.vw_fact_sensor_reading`
  - `dbo.vw_fact_sensor_hourly`
  - `dbo.vw_fact_sensor_daily`
  - `dbo.vw_fact_sensor_health`

No external tables, CETAS outputs, dedicated SQL pools, or Synapse Spark pools were created.
