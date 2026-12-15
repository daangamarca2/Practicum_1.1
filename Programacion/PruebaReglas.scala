//> using dep org.typelevel::cats-effect:3.7.1

// Prácticum 1.1 · PFR-01. Pruebas de las reglas
// De cada regla se prueba una entrada válida y una inválida.

import cats.effect.{IO, IOApp}

object PruebaReglas extends IOApp.Simple:

  def run: IO[Unit] =
    IO.println(
      s"1. limpiarTexto     | ${Reglas.limpiarTexto("en    ")} | ${Reglas.limpiarTexto("      ")}\n" +
      s"2. validarId        | ${Reglas.validarId("100   ")} | ${Reglas.validarId("abc")}\n" +
      s"3. validarMonto     | ${Reglas.validarMonto("1350000")} | ${Reglas.validarMonto("0")}\n" +
      s"4. validarDuracion  | ${Reglas.validarDuracion("105")} | ${Reglas.validarDuracion("0")}\n" +
      s"5. validarFecha     | ${Reglas.validarFecha("1998-03-05")} | ${Reglas.validarFecha("")}\n" +
      s"6. normalizarEstado | ${Reglas.normalizarEstado("Post Pro")} | ${Reglas.normalizarEstado("")}\n" +
      s"7. validarPromedio  | ${Reglas.validarPromedio("7.5", "1671")} | ${Reglas.validarPromedio("0", "0")}\n" +
      s"8. validarJson      | ${Reglas.validarJson("[{'id': 35, 'name': 'Comedy'}]")} | ${Reglas.validarJson("[{'id': 35, 'na")}\n" +
      s"9. convertirEnLista | ${Reglas.convertirEnLista("{\"userId\": 1}")} | ${Reglas.convertirEnLista("")}"
    )
