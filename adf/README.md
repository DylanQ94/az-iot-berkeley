# Azure Data Factory Artifacts

This folder is reserved for the exported Azure Data Factory artifacts used by the ingestion layer.

ADF was used only for:

- Copying raw files from the public HTTP source.
- Writing raw files into the ADLS Gen2 landing zone.
- Validating that the landing files exist and are greater than zero bytes.
- Orchestrating the ingestion workflow through the master pipeline.

No heavy transformations, schema parsing, data flows, custom ADLS logs, or daily trigger were implemented.

## Expected Structure

```text
adf/
├── linked_services/
├── datasets/
└── pipelines/
```

## Expected Artifacts

Linked services:

- `ls_http_intel_berkeley_lab.json`
- `ls_adls_iot_berkeley_lab.json`

Datasets:

- `ds_http_binary_file_param.json`
- `ds_adls_binary_file_param.json`

Pipelines:

- `pl_ingest_sensor_readings.json`
- `pl_ingest_sensor_metadata.json`
- `pl_validate_landing_files.json`
- `pl_master_ingestion.json`

The actual JSON exports must be downloaded from Azure Data Factory Studio and placed in the corresponding folders.
