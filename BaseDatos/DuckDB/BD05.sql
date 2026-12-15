-- Prácticum 1.1 · BD-05. Comprobación de los supuestos del modelo E/R
-- Antes hay que cargar la tabla "peliculas" con BD01_BD02.sql
-- Devuelve una sola tabla con todas las medidas (puede tardar un poco).

WITH una AS (   -- una sola fila por película
    SELECT trim(id) AS id_pelicula,
           trim(coalesce(original_language, '')) AS idioma_original,
           coalesce(spoken_languages, '') AS hablados,
           coalesce("cast", '') AS reparto,
           coalesce(crew, '')   AS equipo,
           coalesce(ratings, '') AS ratings
    FROM peliculas
    QUALIFY row_number() OVER (PARTITION BY trim(id)) = 1
),
idiomas AS (
    SELECT DISTINCT unnest(regexp_extract_all(hablados, '''iso_639_1'': ''([^'']*)''', 1)) AS codigo
    FROM una
),
solo_original AS (
    SELECT DISTINCT idioma_original AS codigo FROM una
    WHERE idioma_original <> '' AND idioma_original NOT IN (SELECT codigo FROM idiomas)
),
creditos AS (
    SELECT 'cast' AS grupo, id_pelicula, unnest(regexp_extract_all(reparto, '\{[^{}]*\}')) AS objeto FROM una
    UNION ALL
    SELECT 'crew', id_pelicula, unnest(regexp_extract_all(equipo, '\{[^{}]*\}')) FROM una
),
datos AS (
    SELECT grupo, id_pelicula,
           regexp_extract(objeto, '''id'': (\d+)', 1) AS id_persona,
           regexp_extract(objeto, '''credit_id'': ''([^'']*)''', 1) AS id_credito,
           regexp_extract(objeto, '''department'': (''[^'']*''|"[^"]*")', 1) AS departamento,
           regexp_extract(objeto, '''job'': (''[^'']*''|"[^"]*")', 1) AS cargo
    FROM creditos
),
varios AS (     -- misma persona, misma película, más de un crédito
    SELECT grupo, id_pelicula, id_persona
    FROM datos
    GROUP BY grupo, id_pelicula, id_persona
    HAVING COUNT(*) > 1
),
votos AS (
    SELECT id_pelicula, unnest(regexp_extract_all(ratings, '"userId": ?(\d+)', 1)) AS id_usuario
    FROM una
)
SELECT '01 idiomas originales que no están entre los hablados' AS medida,
       COUNT(*) || ' ' || coalesce('(' || string_agg(codigo, ', ' ORDER BY codigo) || ')', '') AS valor
FROM solo_original
UNION ALL SELECT '02 persona con varios papeles en una película', CAST(COUNT(*) AS VARCHAR) FROM varios WHERE grupo = 'cast'
UNION ALL SELECT '03 persona con varios cargos en una película', CAST(COUNT(*) AS VARCHAR) FROM varios WHERE grupo = 'crew'
UNION ALL SELECT '04 cargos que aparecen en varios departamentos', CAST(COUNT(*) AS VARCHAR)
          FROM (SELECT cargo FROM datos WHERE grupo = 'crew' GROUP BY cargo HAVING COUNT(DISTINCT departamento) > 1)
UNION ALL SELECT '05 id_credito repetidos en reparto', CAST(COUNT(*) - COUNT(DISTINCT id_credito) AS VARCHAR)
          FROM datos WHERE grupo = 'cast'
UNION ALL SELECT '06 id_credito repetidos en equipo', CAST(COUNT(*) - COUNT(DISTINCT id_credito) AS VARCHAR)
          FROM datos WHERE grupo = 'crew'
UNION ALL SELECT '07 usuario que califica dos veces la misma película', CAST(COUNT(*) AS VARCHAR)
          FROM (SELECT id_pelicula, id_usuario FROM votos GROUP BY id_pelicula, id_usuario HAVING COUNT(*) > 1)
UNION ALL SELECT '08 películas sin ninguna calificación', CAST(COUNT(*) AS VARCHAR)
          FROM una WHERE NOT contains(ratings, '"userId"')
UNION ALL SELECT '09 id repetidos con distinto título', CAST(COUNT(*) AS VARCHAR)
          FROM (SELECT trim(id) FROM peliculas GROUP BY trim(id) HAVING COUNT(DISTINCT trim(title)) > 1)
ORDER BY medida;
