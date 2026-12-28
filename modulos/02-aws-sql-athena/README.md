# Modulo 2 - AWS S3, Glue y Athena

- Bucket: `practicas-sql-modulo2` (`eu-north-1`) con prefijos `cities/`, `countries/` y `resultados/`.
- Decision de catalogo: se crearon dos bases en Glue (`cities` y `countries`) en lugar de una sola como indicaba el enunciado.
- Limitacion temporal: `cities` no tiene fecha de origen; el conteo y el top 20 cubren los 148.061 registros (`ingesta_data` refleja carga).
- Cruces: 146.133 coincidencias en `INNER JOIN` y 1.928 registros sin correspondencia.
- Pendiente de seguridad: acotar `AWSGluePowerUserRole` al bucket `practicas-sql-modulo2`.
