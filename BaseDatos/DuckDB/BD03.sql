-- Prácticum 1.1 · BD-03. Atributos JSON
-- Antes hay que cargar la tabla "peliculas" con BD01_BD02.sql

-- 1. Atributos JSON sin los espacios de relleno
CREATE OR REPLACE VIEW atributos_json AS
SELECT trim(coalesce(belongs_to_collection, '')) AS belongs_to_collection,
       trim(coalesce(genres, ''))                AS genres,
       trim(coalesce(production_companies, ''))  AS production_companies,
       trim(coalesce(production_countries, ''))  AS production_countries,
       trim(coalesce(spoken_languages, ''))      AS spoken_languages,
       trim(coalesce(keywords, ''))              AS keywords,
       trim(coalesce("cast", ''))                AS "cast",
       trim(coalesce(crew, ''))                  AS crew,
       trim(coalesce(ratings, ''))               AS ratings
FROM peliculas;

-- 2. Valores vacíos y cortados de cada atributo (Tabla 7)
--    Cortado = no termina con el corchete o la llave que lo cierra.
SELECT columna,
       COUNT(*) FILTER (WHERE valor IN ('', '[]')) AS vacios,
       COUNT(*) FILTER (WHERE valor NOT IN ('', '[]')
                          AND NOT ends_with(valor,
                              CASE WHEN starts_with(valor, '{') THEN '}' ELSE ']' END)
                       ) AS cortados
FROM (UNPIVOT atributos_json ON COLUMNS(*) INTO NAME columna VALUE valor)
GROUP BY columna
ORDER BY columna;

-- 3. ratings que llegan como objeto suelto y no como arreglo
SELECT COUNT(*) AS objetos_sueltos
FROM atributos_json
WHERE starts_with(ratings, '{');

-- 4. Un ejemplo de valor cortado, para la Tabla 7
SELECT genres
FROM atributos_json
WHERE genres <> '' AND NOT ends_with(genres, ']')
LIMIT 1;
