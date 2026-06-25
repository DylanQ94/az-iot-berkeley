# Repository Upload Checklist

Use this checklist before publishing the repository to GitHub.

## Documentation

- [ ] Review `README.md`.
- [ ] Review `docs/01_project_overview.md`.
- [ ] Review `docs/02_architecture.md`.
- [ ] Review `docs/03_adf_ingestion.md`.
- [ ] Review `docs/04_databricks_processing.md`.
- [ ] Review `docs/05_synapse_serving_layer.md`.
- [ ] Review `docs/06_data_model.md`.
- [ ] Review `docs/07_results_and_conclusions.md`.
- [ ] Keep `docs/08_pending_powerbi.md` only while Power BI is not implemented.

## Azure Data Factory Exports

Export the real ADF JSON artifacts from Azure Data Factory Studio and place them in:

```text
adf/linked_services/
adf/datasets/
adf/pipelines/
```

Expected artifacts:

```text
linked_services/
  ls_http_intel_berkeley_lab.json
  ls_adls_iot_berkeley_lab.json

datasets/
  ds_http_binary_file_param.json
  ds_adls_binary_file_param.json

pipelines/
  pl_ingest_sensor_readings.json
  pl_ingest_sensor_metadata.json
  pl_validate_landing_files.json
  pl_master_ingestion.json
```

## Databricks Exports

Export the real notebooks from Databricks and place them in:

```text
databricks/notebooks/
```

Expected notebooks:

```text
00_setup_config.py
01_landing_to_bronze.py
02_bronze_to_silver.py
03_silver_to_gold_dimensions.py
04_silver_to_gold_facts.py
05_quality_checks.py
```

## Synapse Scripts

Review the SQL scripts in:

```text
synapse/sql/
```

Confirm that the scripts match the final Synapse workspace implementation before publishing.

## Pending Values to Confirm

- [ ] Final Synapse workspace name.
- [ ] Final Synapse workspace region.
- [ ] Exact Azure RBAC role assigned to the Synapse Managed Identity.
- [ ] Final numeric results from validation queries.
