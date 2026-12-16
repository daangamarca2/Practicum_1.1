//> using dep org.typelevel::cats-effect:3.7.1

// Prácticum 1.1 · PFR-02. Resultados de aplicar las reglas a la colección de prueba

import cats.effect.{IO, IOApp}

object PruebaValidacion extends IOApp.Simple:

  def run: IO[Unit] =
    val registros = DatosPrueba.registros

    val tabla = Validacion.resumen(registros).map { (nombre, validos, invalidos, total) =>
      f"$nombre%-24s | válidos: $validos%3d | inválidos: $invalidos%3d | total: $total%3d"
    }.mkString("\n")

    val detalle = Validacion.reglas.map { (nombre, regla) =>
      s"$nombre -> ids inválidos: ${Validacion.idsInvalidos(registros, regla).mkString(", ")}"
    }.mkString("\n")

    val correctos = Validacion.registrosCorrectos(registros).map(registro => registro.id.trim)

    IO.println(
      s"Registros de prueba: ${registros.length}\n\n" +
      tabla + "\n\n" +
      detalle + "\n\n" +
      s"Registros que cumplen todas las reglas: ${correctos.mkString(", ")}"
    )
