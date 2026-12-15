# Análisis de la plantilla (vDiciembre2026)

## 1. Partes del informe
| Sección | Qué pide |
|---|---|
| Portada | Modalidad, facultad, carrera, número de prácticum, estudiante, tutor académico, organización, dependencia, tutor externo, fecha, periodo |
| Índice | Desde la introducción hasta los apéndices |
| Resumen ejecutivo | Máximo 1 página: objetivo, dataset, resultados de ambas materias, conclusiones |
| 1. Introducción | Contexto, dataset y dominio, objetivo, metodología y equipo, estructura. Sin marco teórico general |
| 2. Desarrollo | 11 entregables de BD y 6 de PFR |
| 3. Actividades | Tabla de los 17 entregables; la revisión la llena el docente |
| 4. Conclusiones y recomendaciones | Por componente: BD, PFR, integración y equipo |
| 5. Bibliografía | APA 7 |
| 6. Apéndices | Enlace al repositorio, scripts .sql, respaldo, diagramas editables; 3 fotos (opcional) |
| Firmas | Esfero azul o firma electrónica; no se aceptan fotos de firma |

## 2. Entregables
| Código | Sem. | Cierra | Qué se entrega |
|---|---|---|---|
| BD-01 | 5 | 08/11/2026 | Ficha del dataset (fuente, URL, licencia), archivos, mínimo 2 fuentes, 3 preguntas |
| BD-02 | 6 | 15/11/2026 | Inventario (formato, separador, codificación, registros) y atributos |
| BD-03 | 7 | 22/11/2026 | Estructura JSON, entidades candidatas, problemas de calidad |
| BD-04 | 8 | 29/11/2026 | Diccionario del dataset crudo, una tabla por archivo |
| BD-05 | 9 | 06/12/2026 | Modelo E/R, cardinalidades, supuestos, trazabilidad |
| PFR-01 | 9 | 06/12/2026 | Reglas de limpieza como funciones puras (Option/Either/Try), pruebas |
| BD-06 | 10 | 13/12/2026 | E/R validado por el docente, registro de cambios |
| PFR-02 | 10 | 13/12/2026 | Reglas aplicadas con funciones de orden superior |
| BD-07 | 11 | 20/12/2026 | Modelo lógico relacional y JSON convertido a tablas |
| BD-08 | 12 | 27/12/2026 | Dependencias funcionales y anomalías |
| PFR-03 | 12 | 27/12/2026 | Lectura de CSV y JSON con case class, limpieza del dataset completo |
| BD-09 | 13 | 10/01/2027 | 3FN, DDL en MySQL, diccionario final, índices |
| PFR-04 | 13 | 10/01/2027 | Estadística descriptiva, crudos contra depurados, atípicos |
| BD-10 | 14 | 17/01/2027 | Base cargada, verificación de conteos, respaldo |
| PFR-05 | 14 | 17/01/2027 | Script SQL de carga generado desde Scala |
| BD-11 | 15 | 24/01/2027 | Mínimo 10 consultas SQL y prueba de concepto NoSQL |
| PFR-06 | 15 | 24/01/2027 | Mínimo 5 consultas desde Scala |

## 3. Avances
| Avance | Fecha límite | Incluye |
|---|---|---|
| 1 | 13/12/2026 | BD-01 a BD-06, PFR-01, PFR-02 |
| 2 | 27/12/2026 | BD-07, BD-08, PFR-03 |
| 3 | 17/01/2027 | BD-09, BD-10, PFR-04, PFR-05 |
| Final y defensa | 25 a 30/01/2027 | Todo, incluidos BD-11 y PFR-06 |

## 4. Reglas generales
- Cada entregable lleva código, código de grupo y fecha.
- Tablas y figuras numeradas y tituladas en APA 7.
- Repositorio compartido con los docentes; commits constantes de todos los integrantes.
- Fragmentos de código con permalink de GitHub y rango de líneas.
- Diagramas en alta resolución, con archivo editable en el repositorio.
- Declarar el uso de IA en el README.
- En la defensa cada integrante explica cualquier parte.
- Borrar las indicaciones en cursiva antes de la entrega de la semana 16.

## 5. Criterios de PFR
C1 orden superior · C2 map/filter/foldLeft sin bucles · C3 Option/Either/Try · C4 nombres · C5 legibilidad · C6 SQL desde Scala · C7 creatividad · C8 carpetas · C9 historial de commits · C10 documentación · C11 declaración de IA.
Defensa: D1 lenguaje técnico, D2 explicación detallada.

## 6. Puntos a aclarar con el docente
- La numeración salta las Tablas 16, 21 y 24.
- BD-10 admite MySQL, Oracle o PostgreSQL, pero el resumen, BD-09 y las Figuras 6 y 14 piden MySQL.
- DuckDB no aparece en la plantilla. Sirve para explorar y verificar datos, no para reemplazar a MySQL.

## 7. Herramientas
| Parte | Herramienta |
|---|---|
| BD-01 a BD-04 | DuckDB |
| BD-05 a BD-08 | Diagramas y documento |
| BD-09 a BD-11 | MySQL y un motor NoSQL |
| PFR-01 a PFR-06 | Scala (en PFR-05 y PFR-06 se conecta con MySQL) |
| Repositorio | Git y GitHub |
