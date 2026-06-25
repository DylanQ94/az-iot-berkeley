# Azure Databricks Artifacts

This folder is reserved for the exported Databricks notebooks used by the processing layer.

Databricks was used for:

- Reading raw files from ADLS Gen2 landing.
- Creating Bronze Delta tables.
- Parsing and validating data into Silver Delta tables.
- Separating invalid records into rejected zones.
- Creating Gold dimensions and facts.
- Running quality checks without persistent operational log tables.

## Expected Notebooks

```text
notebooks/
  00_setup_config.py
  01_landing_to_bronze.py
  02_bronze_to_silver.py
  03_silver_to_gold_dimensions.py
  04_silver_to_gold_facts.py
  05_quality_checks.py
```

The actual notebooks should be exported from the Databricks workspace and placed under `databricks/notebooks/`.
