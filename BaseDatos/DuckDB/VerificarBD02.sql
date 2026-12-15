-- Prácticum 1.1 · Verificación de las Tablas 3 y 4 (BD-02)
-- Antes hay que cargar la tabla "peliculas" con BD01_BD02.sql

-- A. Valores vacíos de los 28 atributos
SELECT columna,
       COUNT(*) FILTER (WHERE valor IS NULL OR trim(valor) IN ('', '[]')) AS vacios
FROM (FROM peliculas UNPIVOT INCLUDE NULLS (valor FOR columna IN (COLUMNS(*))))
GROUP BY columna
ORDER BY vacios DESC, columna;

-- B. Ejemplos de valor: la película con id 100
SELECT trim(id) AS id,
       trim(title) AS title,
       trim(homepage) AS homepage,
       trim(imdb_id) AS imdb_id,
       trim(original_language) AS original_language,
       trim(poster_path) AS poster_path,
       trim(release_date) AS release_date,
       budget, revenue, runtime, popularity, vote_average, vote_count, status
FROM peliculas
WHERE trim(id) = '100';

-- C. Valores de status
SELECT trim(status) AS status, COUNT(*) AS veces
FROM peliculas
GROUP BY ALL
ORDER BY veces DESC;
