# Az-IOT-Berkeley — IoT Berkeley Lab Analytics Platform

End-to-end Azure Data Engineering portfolio project built around the Intel Berkeley Lab IoT sensor dataset.

The project implements a lakehouse-style analytics platform using Azure Data Factory, Azure Data Lake Storage Gen2, Azure Databricks, Delta Lake, Unity Catalog, and Azure Synapse Analytics Serverless SQL.

> Current scope: ingestion, lakehouse processing, Gold analytical model, and Synapse Serverless SQL serving layer. Power BI is intentionally documented as a future phase and is not included as completed work.

## Architecture Summary

```mermaid
flowchart LR
    A[Public HTTP Source\nIntel Berkeley Lab IoT files] --> B[Azure Data Factory\nIngestion and basic validation]
    B --> C[ADLS Gen2\nLanding Zone]
    C --> D[Azure Databricks\nPySpark + Delta Lake]
    D --> E[ADLS Gen2\nBronze / Silver / Gold]
    E --> F[Azure Synapse Analytics\nServerless SQL Views]
    F --> G[Future Analytical Consumption]
```

## Implemented Layers

| Layer | Technology | Status | Purpose |
| --- | --- | --- | --- |
| Ingestion | Azure Data Factory | Completed | Copy raw IoT files from public HTTP source into ADLS Gen2 landing. |
| Storage | ADLS Gen2 | Completed | Store raw, processed, curated, and rejected data zones. |
| Processing | Azure Databricks | Completed | Parse, validate, enrich, and model data using PySpark and Delta Lake. |
| Governance | Unity Catalog | Completed | Organize lakehouse tables into governed catalog and schemas. |
| Serving | Synapse Serverless SQL | Completed | Expose curated Gold Delta folders through SQL views. |
| Reporting | Power BI | Pending | Future reporting and dashboard layer. |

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
│   ├── 07_results_and_conclusions.md
│   ├── 08_pending_powerbi.md
│   └── 09_repository_upload_checklist.md
├── adf/
│   ├── README.md
│   ├── EXPORT_INSTRUCTIONS.md
│   ├── linked_services/
│   ├── datasets/
│   └── pipelines/
├── databricks/
│   ├── README.md
│   ├── EXPORT_INSTRUCTIONS.md
│   └── notebooks/
├── synapse/
│   ├── README.md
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

## What Was Intentionally Excluded

- Daily ADF trigger, because the source files are static.
- Heavy transformations in ADF.
- Persistent operational log tables without a clear purpose.
- Synapse external tables.
- Synapse CETAS outputs.
- Dedicated SQL pools.
- Synapse Spark pools.
- Completed Power BI dashboards.

## Pending Confirmation

- Final Synapse workspace name.
- Final Synapse workspace region.
- Exact Azure RBAC role assigned to the Synapse Managed Identity.
- Final numeric results from all Synapse validation queries.
- Actual exported ADF JSON artifacts from the Azure portal.
- Actual exported Databricks notebooks from the workspace.
