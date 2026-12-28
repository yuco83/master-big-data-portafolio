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
