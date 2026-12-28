-- 1. Exploración y limpieza de países (sin alterar el CSV original en S3)
SELECT
    LOWER(TRIM(col0)) AS country_code,
    TRIM(col1) AS country_name,
    CASE
        WHEN TRIM(col2) = 'North Americ' THEN 'North America'
        ELSE TRIM(col2)
    END AS continent,
    TRIM(col3) AS languages
FROM "countries"."countries"
WHERE col0 IS NOT NULL
  AND LOWER(TRIM(col0)) != 'code';

-- 2. Top 20 nombres de ciudades tras eliminar nulos, vacíos y espacios
SELECT
    TRIM(name) AS nombre_ciudad,
    COUNT(*) AS total_registros
FROM "cities"."cities"
WHERE name IS NOT NULL
  AND TRIM(name) != ''
GROUP BY TRIM(name)
ORDER BY total_registros DESC, nombre_ciudad ASC
LIMIT 20;

-- 3. Estados distintos por país (validación de IDs vs. nombres normalizados)
SELECT
    UPPER(TRIM(country_code)) AS codigo_pais,
    TRIM(country_name) AS nombre_pais,
    COUNT(DISTINCT state_id) AS estados_distintos_por_id,
    COUNT(DISTINCT LOWER(TRIM(state_name))) AS estados_distintos_por_nombre,
    COUNT(*) AS total_ciudades
FROM "cities"."cities"
WHERE country_code IS NOT NULL
  AND TRIM(country_code) != ''
  AND state_name IS NOT NULL
  AND TRIM(state_name) != ''
GROUP BY
    UPPER(TRIM(country_code)),
    TRIM(country_name)
ORDER BY estados_distintos_por_id DESC, nombre_pais ASC;

-- 4. Cruce limpio entre ciudades y países (auditoría de coincidencias vs. huérfanos)
SELECT
    TRIM(c.name) AS ciudad,
    TRIM(c.country_name) AS pais_cities,
    TRIM(co.col1) AS pais_countries,
    CASE
        WHEN TRIM(co.col2) = 'North Americ' THEN 'North America'
        ELSE TRIM(co.col2)
    END AS continente
FROM "cities"."cities" c
INNER JOIN "countries"."countries" co
    ON LOWER(TRIM(c.country_code)) = LOWER(TRIM(co.col0))
WHERE co.col0 IS NOT NULL
  AND LOWER(TRIM(co.col0)) != 'code'
  AND c.name IS NOT NULL
  AND TRIM(c.name) != ''
ORDER BY continente ASC, pais_countries ASC, ciudad ASC;
