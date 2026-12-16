-- Prácticum 1.1 · PFR-02. Registros reales para la colección de prueba de Scala
-- Antes: tabla "peliculas" (BD01_BD02.sql).
-- Cada fila del resultado es una línea de código Scala lista para copiar en DatosPrueba.scala.
-- Elige registros correctos y registros con los problemas de BD-03.
-- En ratings se conservan solo los 2 primeros objetos de cada lista, para que la línea no sea enorme.

WITH base AS (
    SELECT trim(id) AS id, trim(title) AS t, trim(budget) AS b, trim(revenue) AS r, trim(runtime) AS d,
           trim(release_date) AS f, trim(status) AS s, trim(vote_average) AS p, trim(vote_count) AS v,
           trim(genres) AS g,
           CASE WHEN starts_with(trim(ratings), '[')
                THEN '[' || array_to_string(list_slice(regexp_extract_all(ratings, '\{[^{}]*\}'), 1, 2), ', ') || ']'
                ELSE trim(ratings) END AS ra
    FROM peliculas
    QUALIFY row_number() OVER (PARTITION BY trim(id)) = 1
),
ok AS (SELECT * FROM base WHERE length(g) < 500 AND length(t) < 80),
elegidas AS (
    (SELECT 1 AS orden, 'correcto' AS cat, * FROM ok
      WHERE TRY_CAST(b AS BIGINT) >= 1000 AND TRY_CAST(r AS BIGINT) >= 1000 AND TRY_CAST(d AS INT) > 0
        AND TRY_CAST(f AS DATE) IS NOT NULL AND s IN ('Released', 'Rumored') AND TRY_CAST(v AS INT) > 0
        AND ends_with(g, ']') AND g <> '[]' AND starts_with(ra, '[')
      ORDER BY TRY_CAST(id AS INT) LIMIT 4)
    UNION ALL (SELECT 2, 'monto en 0 o muy bajo', * FROM ok
      WHERE TRY_CAST(b AS BIGINT) < 1000 OR TRY_CAST(r AS BIGINT) < 1000 ORDER BY TRY_CAST(id AS INT) LIMIT 2)
    UNION ALL (SELECT 3, 'duracion 0', * FROM ok WHERE TRY_CAST(d AS INT) = 0 ORDER BY TRY_CAST(id AS INT) LIMIT 2)
    UNION ALL (SELECT 4, 'fecha vacia', * FROM ok WHERE f = '' ORDER BY TRY_CAST(id AS INT) LIMIT 2)
    UNION ALL (SELECT 5, 'estado cortado o vacio', * FROM ok WHERE s IN ('Post Pro', 'In Produ', '') ORDER BY TRY_CAST(id AS INT) LIMIT 3)
    UNION ALL (SELECT 6, 'sin votos', * FROM ok WHERE TRY_CAST(v AS INT) = 0 ORDER BY TRY_CAST(id AS INT) LIMIT 2)
    UNION ALL (SELECT 7, 'generos cortados', * FROM ok WHERE NOT ends_with(g, ']') ORDER BY TRY_CAST(id AS INT) LIMIT 2)
    UNION ALL (SELECT 8, 'generos vacios', * FROM ok WHERE g = '[]' ORDER BY TRY_CAST(id AS INT) LIMIT 1)
    UNION ALL (SELECT 9, 'ratings objeto suelto', * FROM ok WHERE starts_with(ra, '{') ORDER BY TRY_CAST(id AS INT) LIMIT 2)
)
SELECT '  Registro("' || replace(replace(id, '\', '\\'), '"', '\"') || '", "' || replace(replace(t, '\', '\\'), '"', '\"') || '", "'
       || b || '", "' || r || '", "' || d || '", "' || f || '", "' || s || '", "' || p || '", "' || v || '", "'
       || replace(replace(g, '\', '\\'), '"', '\"') || '", "' || replace(replace(ra, '\', '\\'), '"', '\"') || '"),  // ' || cat AS linea_scala
FROM elegidas
ORDER BY orden, TRY_CAST(id AS INT);
