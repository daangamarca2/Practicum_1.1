-- Prácticum 1.1 · BD-01 y BD-02
-- Ejecutar una consulta a la vez, en orden, desde la carpeta principal del proyecto.

-- 1A. Leer el archivo línea por línea, sin separar columnas todavía
CREATE OR REPLACE TABLE lineas AS
SELECT row_number() OVER () AS n, linea
FROM read_csv('Datos/pi_movies_complete.csv',
    columns = {'linea': 'VARCHAR'},
    delim = chr(1),            -- un carácter que no existe en el archivo
    quote = '',
    escape = '',
    header = false,
    auto_detect = false,
    parallel = false,          -- conserva el orden de las líneas
    strict_mode = false,
    max_line_size = 10000000);

-- 1B. Unir los registros partidos: cada registro empieza con True; o False;
--     (la primera columna es adult). Lo demás es continuación de la línea anterior.
COPY (
    SELECT string_agg(linea, ' ' ORDER BY n)
    FROM (
        SELECT n, linea,
               COUNT(*) FILTER (WHERE starts_with(linea, 'True;')
                                   OR starts_with(linea, 'False;'))
                   OVER (ORDER BY n) AS registro
        FROM lineas
    )
    GROUP BY registro
    ORDER BY registro
) TO 'Datos/peliculas_unidas.csv' (header false, delimiter E'\x01', quote '');

-- 1C. Cargar el archivo ya unido (todo como texto, sin limpiar)
CREATE OR REPLACE TABLE peliculas AS
SELECT *
FROM read_csv('Datos/peliculas_unidas.csv',
    delim = ';',
    header = true,
    all_varchar = true,
    max_line_size = 10000000,
    strict_mode = false);

-- 2. Número de registros (BD-02, Tabla 3)
SELECT COUNT(*) AS registros FROM peliculas;
SELECT COUNT(*) AS lineas_del_archivo FROM lineas;

-- 3. Número y nombre de los atributos (Tablas 3 y 4)
DESCRIBE peliculas;

-- 4. Ver cómo vienen los valores vacíos de homepage
SELECT homepage, length(homepage) AS largo, COUNT(*) AS veces
FROM peliculas
GROUP BY homepage
ORDER BY veces DESC
LIMIT 5;

-- 5. Identificadores distintos y filas repetidas
SELECT COUNT(*) AS filas,
       COUNT(DISTINCT id) AS ids_distintos,
       COUNT(*) - COUNT(DISTINCT id) AS repetidas
FROM peliculas;

-- 6. Valores vacíos de algunos atributos (Tabla 4)
--    Los textos vienen rellenados con espacios, por eso se usa trim().
SELECT COUNT(*) FILTER (WHERE trim(coalesce(homepage, '')) = '') AS homepage_vacio,
       COUNT(*) FILTER (WHERE trim(coalesce(tagline, '')) = '') AS tagline_vacio,
       COUNT(*) FILTER (WHERE trim(coalesce(overview, '')) = '') AS overview_vacio,
       COUNT(*) FILTER (WHERE trim(coalesce(release_date, '')) = '') AS fecha_vacia
FROM peliculas;

-- 7. Ceros usados como dato desconocido
SELECT COUNT(*) FILTER (WHERE budget = '0') AS presupuesto_cero,
       COUNT(*) FILTER (WHERE revenue = '0') AS ingresos_cero,
       COUNT(*) FILTER (WHERE runtime = '0') AS duracion_cero
FROM peliculas;

-- 8. Longitud de cada atributo, con y sin los espacios de relleno (Tabla 8)
SELECT columna,
       MIN(length(valor)) AS largo_minimo,
       MAX(length(valor)) AS largo_maximo,
       MAX(length(trim(valor))) AS maximo_sin_espacios
FROM (UNPIVOT peliculas ON COLUMNS(*) INTO NAME columna VALUE valor)
GROUP BY columna
ORDER BY columna;
