# Portafolio de Big Data y AWS

Portafolio de analisis de datos construido durante un Master en Big Data Analytics. Reune practicas propias de SQL, almacenamiento cloud, catalogacion, calidad de datos y visualizacion orientada a decisiones.

**Stack:** Amazon S3 · AWS Glue · AWS Data Catalog · Amazon Athena · SQL · Python · GitHub Pages

## Objetivo

Demostrar como transformar datos operativos procedentes de archivos CSV en un conjunto consultable, auditable y util para el analisis empresarial, incluyendo validaciones de calidad y documentacion de la arquitectura.

## Proyecto principal: analisis AWS

### Contexto

Se trabajaron datos geograficos almacenados en Amazon S3 y publicados mediante AWS Glue para su consulta con Amazon Athena.

### Arquitectura

```text
CSV -> Amazon S3 (eu-north-1) -> AWS Glue Crawler -> Data Catalog -> SQL en Athena
```

### Responsabilidad individual

- Organizacion de datos de entrada y resultados en Amazon S3.
- Configuracion de la region, base de datos y crawler.
- Validacion del volumen y calidad de los registros.
- Particionado de datos y preparacion de formato columnar Parquet.
- Escritura de consultas SQL para conteo, cruce y auditoria.
- Documentacion de hallazgos y siguientes mejoras de gobernanza y FinOps.

## Resultados

- 148.061 registros procesados en la tabla `cities`.
- 175 coordenadas incompletas detectadas.
- 146.133 registros asociados mediante `INNER JOIN`.
- 1.928 registros sin correspondencia identificados y documentados.
- Se corrigieron valores atipicos como `North Americ` y formatos irregulares en idiomas.
- Se definieron mejoras de seguridad con minimo privilegio IAM y comparacion CSV frente a Parquet.

## Demo

**[Ver panel publicado](https://yuco83.github.io/master-big-data-portafolio/)**

## Estado del repositorio

Este repositorio distingue claramente entre:

- **Practica propia:** AWS, S3, Glue, Athena, SQL, calidad de datos y evidencias ejecutadas.
- **Material de referencia:** explicaciones y arquitectura usadas como apoyo academico.
- **Pendiente:** tareas de seguimiento, endurecimiento IAM y comparativa real de costes.

## Contenido

- `modulos/01-aws-repaso-sql-athena/` — practica de AWS, SQL y evidencias.
- `modulos/02-aws-sql-athena/` — consultas, particiones y calidad de datos.
- `modulos/02-snowflake-aws-etl/` — notas de arquitectura ETL como material de referencia.
- `data/kpis_resumen.json` — resumen de indicadores.
- `docs/` — contenido publicado en GitHub Pages.

## Proximos pasos

1. Completar la tarea asignada del modulo 2.
2. Medir escaneos y costes reales de Athena con CSV y Parquet.
3. Documentar politicas IAM de minimo privilegio.
4. Incorporar un notebook o script reproducible de validacion.
