# Export Instructions — Azure Data Factory

This repository scaffold does not fabricate Azure Data Factory JSON definitions.

To complete the ADF folder, export the real artifacts from Azure Data Factory Studio.

## Recommended Export Scope

Export the following artifacts:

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

## Notes

- Do not include secrets or access keys.
- The ADLS linked service should use managed identity.
- Do not include a daily trigger unless it was later implemented intentionally.
- Keep ADF focused on ingestion and landing validation only.
