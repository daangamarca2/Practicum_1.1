-- Prácticum 1.1 · BD-04. Dominios y rangos para el diccionario de datos (Tabla 8)
-- Antes hay que cargar la tabla "peliculas" con BD01_BD02.sql
-- Devuelve una sola tabla con todas las medidas.

WITH numeros AS (
    SELECT TRY_CAST(trim(id) AS BIGINT)           AS id,
           TRY_CAST(trim(budget) AS BIGINT)       AS budget,
           TRY_CAST(trim(revenue) AS BIGINT)      AS revenue,
           TRY_CAST(trim(runtime) AS DOUBLE)      AS runtime,
           TRY_CAST(trim(popularity) AS DOUBLE)   AS popularity,
           TRY_CAST(trim(vote_average) AS DOUBLE) AS vote_average,
           TRY_CAST(trim(vote_count) AS BIGINT)   AS vote_count
    FROM peliculas
),
calificaciones AS (
    SELECT CAST(unnest(regexp_extract_all(ratings, '"rating": ?([0-9.]+)', 1)) AS DOUBLE) AS rating
    FROM peliculas
)
SELECT '01 id (mín - máx)' AS medida, min(id) || ' - ' || max(id) AS valor FROM numeros
UNION ALL SELECT '02 budget', min(budget) || ' - ' || max(budget) FROM numeros
UNION ALL SELECT '03 revenue', min(revenue) || ' - ' || max(revenue) FROM numeros
UNION ALL SELECT '04 runtime', min(runtime) || ' - ' || max(runtime) FROM numeros
UNION ALL SELECT '05 popularity', min(popularity) || ' - ' || max(popularity) FROM numeros
UNION ALL SELECT '06 popularity (mediana)', CAST(round(median(popularity), 2) AS VARCHAR) FROM numeros
UNION ALL SELECT '07 vote_average', min(vote_average) || ' - ' || max(vote_average) FROM numeros
UNION ALL SELECT '08 vote_count', min(vote_count) || ' - ' || max(vote_count) FROM numeros
UNION ALL SELECT '09 release_date', min(trim(release_date)) || ' - ' || max(trim(release_date))
          FROM peliculas WHERE trim(release_date) <> ''
UNION ALL SELECT '10 adult = True', CAST(COUNT(*) FILTER (WHERE trim(adult) = 'True') AS VARCHAR) FROM peliculas
UNION ALL SELECT '11 video (valores)', string_agg(DISTINCT trim(video), ', ') FROM peliculas
UNION ALL SELECT '12 idiomas originales distintos',
          CAST(COUNT(DISTINCT trim(original_language)) FILTER (WHERE trim(original_language) <> '') AS VARCHAR) FROM peliculas
UNION ALL SELECT '13 idioma original = en',
          CAST(COUNT(*) FILTER (WHERE trim(original_language) = 'en') AS VARCHAR) FROM peliculas
UNION ALL SELECT '14 title distinto de original_title',
          CAST(COUNT(*) FILTER (WHERE trim(title) <> trim(original_title)) AS VARCHAR) FROM peliculas
UNION ALL SELECT '15 rating (mín - máx)', min(rating) || ' - ' || max(rating) FROM calificaciones
ORDER BY medida;
