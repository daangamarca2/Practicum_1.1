# Paso a paso

## 14/12/2026 · Semana 11
- Se analizó la plantilla nueva.
- Se revisó el informe anterior: se reutiliza la parte de Base de Datos y se rehace el código con un nivel más sencillo.
- Decisión: DuckDB y MySQL para Base de Datos; Scala para Programación Funcional y Reactiva.
- Carpetas en español con mayúscula inicial.
- Se revisó el Drive: contiene el CSV y la plantilla anterior. Se usa la plantilla de diciembre.
- Se escribieron las consultas de BD-01 y BD-02 en DuckDB (falta ejecutarlas con el dataset real).
- Primera ejecución: 3480 filas; faltaban 7 registros partidos en varias líneas. Se corrigió la carga (falta volver a ejecutar).
- Segunda ejecución: 3487 registros y 3409 identificadores. Los textos vienen rellenados con espacios; se corrigió el conteo de vacíos.
- Verificados los vacíos (2935, 1872, 75, 6). Los textos tienen ancho fijo, rellenado con espacios. Se escribió BD03.sql (ejecutado después).
- BD-03: verificados vacíos, 223 valores cortados y 505 objetos sueltos en ratings.
- Se pasaron BD-01 y BD-02 a la plantilla de diciembre (quedan datos por verificar).
- Verificadas las Tablas 3 y 4 (BD-02) con VerificarBD02.sql y PowerShell: archivo sin BOM.
- Se escribió BD03_Entidades.sql (claves, entidades y calidad; falta ejecutarlo).
- Verificadas las entidades y claves de BD-03; tablas 5, 6 y 7 pasadas al informe.
- Confirmadas las longitudes para BD-04 y las cifras de votos; se escribió BD04.sql (ejecutado después).
- Ejecutado BD04.sql en datos reales (15 medidas correctas) y llenado BD-04 (Tabla 8) en el informe.
- Se contrastó el modelo E/R anterior con BD-03 y se escribió BD05.sql para comprobar sus supuestos (ejecutado después).
- BD05.sql ejecutado (IDIOMA pasa a participación parcial); diagrama en Draw.io y BD-05 llenado en el informe.
- Verbos de las relaciones del diagrama actualizados.
- PFR-01: nueve reglas de limpieza en Programacion/Utilidades/Reglas.scala y sus pruebas en Programacion/PruebaReglas.scala.
- Reglas ejecutadas en el equipo (Scala 3.9.0): las nueve pruebas correctas. Captura agregada como Figura 8.
- Repositorio subido a GitHub (commit 5d22b6a). Agregados al informe el enlace, el commit, la Figura 9 y los permalinks.
- BD-07: modelo lógico de 17 tablas (BaseDatos/Diagramas/modelo_logico.png y .drawio); Tablas 13 y 14 y Figura 3 en el informe.
