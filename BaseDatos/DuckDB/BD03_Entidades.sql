-- Prácticum 1.1 · BD-03. Claves, entidades candidatas y calidad (Tablas 5, 6 y 7)
-- Antes: cargar "peliculas" (BD01_BD02.sql) y crear la vista "atributos_json" (BD03.sql, consulta 1)

-- 1. Separar cada atributo en sus objetos { ... } completos (puede tardar)
CREATE OR REPLACE TABLE objetos AS
SELECT columna, unnest(regexp_extract_all(valor, '\{[^{}]*\}')) AS objeto
FROM (UNPIVOT (SELECT * EXCLUDE (ratings) FROM atributos_json)
      ON COLUMNS(*) INTO NAME columna VALUE valor);

-- 2. Claves internas de cada atributo (Tabla 5)
SELECT columna, string_agg(DISTINCT clave, ', ' ORDER BY clave) AS claves
FROM (
    SELECT columna,
           unnest(regexp_extract_all(objeto, '[{,] ?''([a-z_0-9]+)'': ', 1)) AS clave
    FROM objetos
)
GROUP BY columna
ORDER BY columna;

-- 3. Entidades distintas (Tabla 6)
SELECT columna,
       COUNT(DISTINCT CASE
           WHEN columna = 'production_countries'
               THEN regexp_extract(objeto, '''iso_3166_1'': ''([^'']*)''', 1)
           WHEN columna = 'spoken_languages'
               THEN regexp_extract(objeto, '''iso_639_1'': ''([^'']*)''', 1)
           ELSE regexp_extract(objeto, '''id'': (\d+)', 1)
       END) AS distintos
FROM objetos
GROUP BY columna
ORDER BY columna;

-- 4. Personas: en total, en reparto y equipo a la vez, y directores
WITH personas AS (
    SELECT columna,
           regexp_extract(objeto, '''id'': (\d+)', 1) AS id_persona,
           objeto
    FROM objetos
    WHERE columna IN ('cast', 'crew')
)
SELECT COUNT(DISTINCT id_persona) AS personas,
       (SELECT COUNT(*) FROM (
            SELECT id_persona FROM personas WHERE columna = 'cast'
            INTERSECT
            SELECT id_persona FROM personas WHERE columna = 'crew'
       )) AS en_reparto_y_equipo,
       COUNT(DISTINCT id_persona) FILTER (
           WHERE columna = 'crew' AND contains(objeto, '''job'': ''Director''')
       ) AS directores
FROM personas;

-- 5. Departamentos y cargos distintos
SELECT COUNT(DISTINCT regexp_extract(objeto, '''department'': (''[^'']*''|"[^"]*")', 1)) AS departamentos,
       COUNT(DISTINCT regexp_extract(objeto, '''job'': (''[^'']*''|"[^"]*")', 1)) AS cargos
FROM objetos
WHERE columna = 'crew';

-- 6. Usuarios y calificaciones, contando cada película una sola vez
WITH una_por_pelicula AS (
    SELECT ratings
    FROM peliculas
    QUALIFY row_number() OVER (PARTITION BY trim(id)) = 1
)
SELECT COUNT(DISTINCT usuario) AS usuarios,
       COUNT(*) AS calificaciones
FROM (
    SELECT unnest(regexp_extract_all(ratings, '"userId": ?(\d+)', 1)) AS usuario
    FROM una_por_pelicula
);

-- 7. Otros problemas de calidad (Tabla 7)
SELECT COUNT(*) FILTER (WHERE TRY_CAST(budget AS BIGINT) BETWEEN 1 AND 999)  AS presupuesto_menor_1000,
       COUNT(*) FILTER (WHERE TRY_CAST(revenue AS BIGINT) BETWEEN 1 AND 999) AS ingresos_menor_1000,
       COUNT(*) FILTER (WHERE TRY_CAST(vote_count AS INTEGER) = 0)           AS sin_votos,
       COUNT(*) FILTER (WHERE TRY_CAST(vote_average AS DOUBLE) = 0)          AS promedio_cero,
       COUNT(*) FILTER (WHERE TRY_CAST(vote_average AS DOUBLE) = 0
                          AND TRY_CAST(vote_count AS INTEGER) > 0)           AS promedio_cero_con_votos
FROM peliculas;
