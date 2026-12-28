# Modulo 2 - Snowflake, EC2 y DynamoDB (Arquitectura y ETL)

- Integracion S3 -> Snowflake: `STORAGE INTEGRATION` (IAM `AssumeRole` + `ExternalId`, sin claves estaticas), External Stage y `Snowpipe` (`AUTO_INGEST = TRUE` + notificaciones SQS).
- Modelado y optimizacion: clustering keys sobre micro-particiones y `TRANSIENT TABLES` para staging sin sobrecoste de Time Travel/Fail-safe.
- Automatizacion incremental: `STREAMS` (CDC) + `TASKS` (CRON o encadenadas) + `PROCEDURES`.
- Depuracion clave: comprobar `LS @stage`, validar formato `PARQUET` y revisar `COPY_HISTORY` / `SYSTEM$PIPE_STATUS`.
- Contexto complementario: EC2 (`t3.micro` + Remote-SSH) y DynamoDB (PK/SK, On-Demand vs. Provisioned).
- Seguridad: usar siempre placeholders (`<AWS_ACCOUNT_ID>`, `<ROL_CREADO>`) en el repositorio.
