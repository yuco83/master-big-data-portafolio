# master-big-data-portafolio
Portafolio de Big Data, AWS (S3, Glue, Athena), Gobernanza/FinOps y analítica predictiva - Master Big Data
# Módulo 1 (Repaso en entrega de Módulo 2) — Práctica SQL en entorno Cloud (AWS)

**Nota de contexto:** aunque el documento se entregó en el marco del Módulo 2 (Snowflake), esta práctica corresponde a un repaso/aplicación de **AWS** (Módulo 1).

**Integrantes:** Yulexi Colmenares, Karen Calas  
**Stack:** Amazon S3 (`eu-north-1`), AWS Glue Crawler / Data Catalog, Amazon Athena, SQL

## Arquitectura
`CSV -> Amazon S3 (cities/, countries/, resultados/) -> AWS Glue Crawlers/Catalog -> Amazon Athena`

## Hallazgos de calidad de datos
- Volumen: 148.061 registros en `cities` sin columna de fecha/timestamp original
- Coordenadas: 175 incompletas y 0 fuera de rango
- Normalización: corrección de `North Americ` y detección de comillas/listas irregulares en idiomas
- Cruce (`INNER JOIN`): 146.133 coincidencias y 1.928 registros sin correspondencia

## Siguientes mejoras (enfoque Gobernanza / FinOps)
- Sustituir permisos amplios del rol Glue por políticas de mínimo privilegio
- Estandarizar particionamiento y formato columnar (Parquet) para comparar costes A/B en el TFM
# Estado del portafolio: Material de clase vs. Práctica propia vs. Pendiente

- **Explicación / material del profesor (Módulo 2):**
  - Notas de referencia y arquitectura ETL AWS–Snowflake (`modulos/02-snowflake-aws-etl/notas/resumen_snowflake_aws.md`).
  - Lineamientos de diseño de clase (no confundir con ejecución propia).
- **Práctica ejecutada por mí (Módulo 1 y repaso en Módulo 2):**
  - Separación de buckets en AWS (`eu-north-1`), particionado en Parquet, base `kaggle` y crawler `kaggle-pro`.
  - Validaciones SQL, auditoría de calidad de datos y KPIs resumidos (`data/kpis_resumen.json`).
  - Panel en GitHub Pages (`docs/index.html`).
- **Pendiente / Roadmap:**
  - Tarea asignada del Módulo 2 (aún no realizada).
  - Endurecimiento IAM de mínimo privilegio, revisión de filtros en notificaciones S3 y comparativa real de escaneo CSV vs. Parquet para el TFM.
