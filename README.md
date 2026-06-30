# Az-IOT-Berkeley — IoT Berkeley Lab Analytics Platform

> **Note:** This is a self-directed learning project created to practice and demonstrate Azure Data Engineering concepts using a public IoT dataset. It is not based on a real business implementation or production environment.


End-to-end Azure Data Engineering portfolio project built around the Intel Berkeley Lab IoT sensor dataset.

The project implements a lakehouse-style analytics platform using Azure Data Factory, Azure Data Lake Storage Gen2, Azure Databricks, Delta Lake, Unity Catalog, and Azure Synapse Analytics Serverless SQL.

> Current scope: ingestion, lakehouse processing, Gold analytical model, and Synapse Serverless SQL serving layer.

## Architecture Summary

![ADF pl_ingest_sensor_readings](assets/images/architecture_diagram_project.png)

For a detailed architecture diagram please check - [02 Architecture](docs/02_architecture.md).

## Implemented Layers

| Layer | Technology | Status | Purpose |
| --- | --- | --- | --- |
| Ingestion | Azure Data Factory | Completed | Copy raw IoT files from public HTTP source into ADLS Gen2 landing. |
| Storage | ADLS Gen2 | Completed | Store raw, processed, curated, and rejected data zones. |
| Processing | Azure Databricks | Completed | Parse, validate, enrich, and model data using PySpark and Delta Lake. |
| Governance | Unity Catalog | Completed | Organize lakehouse tables into governed catalog and schemas. |
| Serving | Synapse Serverless SQL | Completed | Expose curated Gold Delta folders through SQL views. |

## Data Sources

| File | Description |
| --- | --- |
| `data.txt.gz` | Main IoT sensor readings file from the Intel Berkeley Lab dataset. |
| `mote_locs.txt` | Sensor metadata file containing mote location information. |

## Lakehouse Flow

```text
Public HTTP source
  → Azure Data Factory
  → ADLS Gen2 landing
  → Databricks Bronze
  → Databricks Silver
  → Databricks Gold
  → Synapse Serverless SQL views
```

## Repository Structure

```text
az-iot-berkeley-repo/
├── README.md
├── docs/
│   ├── 01_project_overview.md
│   ├── 02_architecture.md
│   ├── 03_adf_ingestion.md
│   ├── 04_databricks_processing.md
│   ├── 05_synapse_serving_layer.md
│   ├── 06_data_model.md
│   └── 07_results_and_conclusions.md
├── adf/
│   ├── linked_services/
│   ├── datasets/
│   └── pipelines/
├── databricks/
│   ├── EXPORT_INSTRUCTIONS.md
│   └── notebooks/
├── synapse/
│   └── sql/
│       ├── 01_create_database.sql
│       ├── 02_create_external_access.sql
│       ├── 03_create_gold_views.sql
│       └── 04_validation_queries.sql
└── assets/
```

## Final Gold Model

Dimensions:

- `gold.dim_mote`
- `gold.dim_date`
- `gold.dim_time`

Facts:

- `gold.fact_sensor_reading`
- `gold.fact_sensor_hourly`
- `gold.fact_sensor_daily`
- `gold.fact_sensor_health`

## Synapse Serving Views

- `dbo.vw_dim_mote`
- `dbo.vw_dim_date`
- `dbo.vw_dim_time`
- `dbo.vw_fact_sensor_reading`
- `dbo.vw_fact_sensor_hourly`
- `dbo.vw_fact_sensor_daily`
- `dbo.vw_fact_sensor_health`