# Evidencias y arquitectura — Módulo 1 (AWS S3, Glue y Athena)

## Recursos documentados (región `eu-north-1`)
- **Datos particionados:** prefijo `parquet_files/` con carpetas `filesyear=2026/`, `filesmonth=11/` y `filesday=22/`.
- **Aislamiento de resultados:** bucket separado para consultas de Athena (`uev-modulo1-practica-athena-queries`), tras retirar el bucket previo de pruebas.
- **Catálogo y Crawler:** base `kaggle` y crawler `kaggle-pro` con ejecución correcta (`Succeeded`).

## Gobernanza y FinOps
- **IAM observado:** políticas administradas amplias (`AmazonS3FullAccess`, `AWSGlueConsoleFullAccess`, `AWSGlueServiceRole`). Pendiente acotar a prefijos concretos por principio de mínimo privilegio.
- **Convención de particiones:** en futuras cargas se prioriza `year=` / `month=` / `day=` (o `dt=YYYY-MM-DD`) para homogeneizar consultas y herramientas downstream.
