# Hallazgos de calidad y notas de auditoria (SQL / Athena)

- Almacenamiento y gobernanza: bucket `practicas-sql-modulo2` (`eu-north-1`), 6 etiquetas de coste, bloqueo de acceso publico activo, `AWSGluePowerUserRole` con politicas amplias pendiente de acotar.
- Catalogo y particiones: dos bases (`cities` y `countries`) frente a la base unica del enunciado; `ingesta_data=2026-12-13` no sustituye a una fecha de evento y no queda confirmada en capturas finales.
- Calidad de `cities` (12,7 MB): 148.061 filas, 0 IDs duplicados, 175 coordenadas incompletas, 0 fuera de rango (-75,0 a 73,50819 / -179,12198 a 179,466), sin timestamp original; tabla de nulos/vacios incompleta en la memoria.
- Distribuciones: top 5 EE. UU. (19.814), Italia (9.948), Mexico (9.145), Francia (8.894), Espana (6.689); nombres liderados por Santa Cruz (38) y San Miguel (35).
- Discrepancias en estados: Taiwan muestra 20 `state_id` distintos frente a 18 nombres normalizados en el extracto.
- Cruces (`INNER JOIN`): 146.133 coincidencias y 1.928 sin match; `North Americ` normalizado en consulta sin alterar el CSV; `col3` (idiomas) con comillas/listas irregulares.
- Revision pendiente en capturas del PDF: en extractos de ultima ciudad y extremos norte/sur aparecen codigos/IDs en columna de pais y signos truncados o invertidos que conviene contrastar contra el CSV/resultados de Athena.
