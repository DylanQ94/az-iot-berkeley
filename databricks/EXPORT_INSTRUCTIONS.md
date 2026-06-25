# Export Instructions — Azure Databricks

This repository scaffold does not fabricate notebook code.

To complete the Databricks folder, export the actual notebooks from the Databricks workspace.

## Expected Notebooks

```text
00_setup_config.py
01_landing_to_bronze.py
02_bronze_to_silver.py
03_silver_to_gold_dimensions.py
04_silver_to_gold_facts.py
05_quality_checks.py
```

## Recommended Export Format

Use `.py` source format when possible because it is easier to review in GitHub.

## Notes

- Do not include secrets, tokens, or personal credentials.
- Confirm that workspace-specific paths and object names match the documentation.
- Keep the notebooks aligned with the project principle: no unnecessary columns, no persistent logs without clear value, and simple readable processing logic.
