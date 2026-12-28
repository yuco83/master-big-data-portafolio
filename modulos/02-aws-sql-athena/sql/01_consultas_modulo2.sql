-- 1. Conteo total (sin columna de fecha original en cities)
SELECT
  COUNT(*) AS total_registros_cities,
  'Sin columna de fecha/timestamp original en cities' AS observacion_temporal
FROM "cities"."cities";

-- 2. Top 20 nombres de ciudad más frecuentes
SELECT
  TRIM(name) AS nombre_ciudad,
  COUNT(*) AS total_registros
FROM "cities"."cities"
WHERE name IS NOT NULL AND TRIM(name) != ''
GROUP BY TRIM(name)
ORDER BY total_registros DESC, nombre_ciudad ASC
LIMIT 20;

-- 3. Estados distintos por país
SELECT
  UPPER(TRIM(country_code)) AS codigo_pais,
  TRIM(country_name) AS nombre_pais,
  COUNT(DISTINCT state_id) AS estados_distintos_por_id,
  COUNT(DISTINCT LOWER(TRIM(state_name))) AS estados_distintos_por_nombre,
  COUNT(*) AS total_ciudades
FROM "cities"."cities"
WHERE country_code IS NOT NULL AND TRIM(country_code) != ''
  AND state_name IS NOT NULL AND TRIM(state_name) != ''
GROUP BY UPPER(TRIM(country_code)), TRIM(country_name)
ORDER BY estados_distintos_por_id DESC, nombre_pais ASC;

-- 4. Última ciudad por país (aproximación por ID máximo)
WITH ciudades_ordenadas AS (
  SELECT
    id,
    TRIM(name) AS ultima_ciudad,
    TRIM(country_name) AS country_name,
    ROW_NUMBER() OVER (
      PARTITION BY TRIM(country_name)
      ORDER BY id DESC
    ) AS rn
  FROM "cities"."cities"
  WHERE country_name IS NOT NULL AND TRIM(country_name) != ''
    AND name IS NOT NULL AND TRIM(name) != ''
)
SELECT country_name, ultima_ciudad, id AS ultimo_id_registrado
FROM ciudades_ordenadas
WHERE rn = 1
ORDER BY country_name ASC;

-- 5. Ciudades más al norte y al sur por país
WITH extremos_geograficos AS (
  SELECT
    UPPER(TRIM(country_code)) AS codigo_pais,
    TRIM(country_name) AS pais,
    TRIM(name) AS ciudad,
    latitude,
    longitude,
    ROW_NUMBER() OVER (PARTITION BY TRIM(country_name) ORDER BY latitude DESC, id ASC) AS rn_norte,
    ROW_NUMBER() OVER (PARTITION BY TRIM(country_name) ORDER BY latitude ASC, id ASC) AS rn_sur
  FROM "cities"."cities"
  WHERE latitude IS NOT NULL AND longitude IS NOT NULL
    AND latitude BETWEEN -90 AND 90 AND longitude BETWEEN -180 AND 180
    AND country_name IS NOT NULL AND TRIM(country_name) != ''
    AND name IS NOT NULL AND TRIM(name) != ''
)
SELECT
  pais,
  MAX(CASE WHEN rn_norte = 1 THEN ciudad END) AS ciudad_mas_al_norte,
  MAX(CASE WHEN rn_norte = 1 THEN latitude END) AS latitud_norte,
  MAX(CASE WHEN rn_sur = 1 THEN ciudad END) AS ciudad_mas_al_sur,
  MAX(CASE WHEN rn_sur = 1 THEN latitude END) AS latitud_sur
FROM extremos_geograficos
WHERE rn_norte = 1 OR rn_sur = 1
GROUP BY pais
ORDER BY pais ASC;

-- 6. JOIN ciudad, país y continente
SELECT
  TRIM(c.name) AS ciudad,
  TRIM(c.country_name) AS pais_cities,
  TRIM(co.col1) AS pais_countries,
  CASE WHEN TRIM(co.col2) = 'North Americ' THEN 'North America' ELSE TRIM(co.col2) END AS continente
FROM "cities"."cities" c
INNER JOIN "countries"."countries" co
  ON LOWER(TRIM(c.country_code)) = LOWER(TRIM(co.col0))
WHERE co.col0 IS NOT NULL AND LOWER(TRIM(co.col0)) != 'code'
  AND c.name IS NOT NULL AND TRIM(c.name) != ''
ORDER BY continente ASC, pais_countries ASC, ciudad ASC;

-- 7. JOIN ciudad e idiomas
SELECT
  TRIM(c.name) AS ciudad,
  TRIM(co.col3) AS lenguajes
FROM "cities"."cities" c
INNER JOIN "countries"."countries" co
  ON LOWER(TRIM(c.country_code)) = LOWER(TRIM(co.col0))
WHERE co.col0 IS NOT NULL AND LOWER(TRIM(co.col0)) != 'code'
  AND c.name IS NOT NULL AND TRIM(c.name) != ''
ORDER BY ciudad ASC, lenguajes ASC;
