-- 1) Tabla externa base sobre CSV sin particionar
CREATE EXTERNAL TABLE IF NOT EXISTS cities_raw (
  id INT,
  name STRING,
  state_id INT,
  state_code STRING,
  country_id INT,
  country_code STRING,
  latitude DOUBLE,
  longitude DOUBLE
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
  'separatorChar' = ',',
  'quoteChar'     = '"'
)
LOCATION 's3://<BUCKET_DATOS>/cities/'
TBLPROPERTIES ('skip.header.line.count'='1');

-- 2) Materializacion columnar + particionada (CTAS -> Parquet + Snappy)
CREATE TABLE IF NOT EXISTS cities_parquet_part
WITH (
  format = 'PARQUET',
  write_compression = 'SNAPPY',
  external_location = 's3://<BUCKET_DATOS>/curated/cities_parquet_part/',
  partitioned_by = ARRAY['country_code']
) AS
SELECT
  id,
  name,
  state_id,
  state_code,
  country_id,
  latitude,
  longitude,
  NULLIF(TRIM(country_code), '') AS country_code
FROM cities_raw
WHERE id IS NOT NULL;

-- 3) Sincronizar particiones si se anaden carpetas externas
MSCK REPAIR TABLE cities_parquet_part;

-- 4) Consulta con poda de particion
SELECT
  country_code,
  COUNT(*) AS total_ciudades
FROM cities_parquet_part
WHERE country_code IN ('ES', 'US', 'IT', 'MX', 'FR')
GROUP BY country_code
ORDER BY total_ciudades DESC;
