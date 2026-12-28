# Notas para analista de datos (AWS)

- Separar raw, parquet/curated y resultados de Athena evita mezclar salidas temporales con datos base.
- Particionar solo ahorra en Athena si el `WHERE` filtra por esa columna; en cargas futuras conviene usar `year=` / `month=` / `day=` o `dt=`.
- Revisar tipos y esquemas tras un Glue Crawler antes de conectar BI.
- Auditar nulos, duplicados y cruces (`JOIN`) antes de publicar KPIs.
- Aplicar minimo privilegio en IAM (evitar politicas amplias en produccion) y recortar IDs/correos en capturas.
