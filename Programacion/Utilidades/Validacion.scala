// Prácticum 1.1 · PFR-02. Aplicación de las reglas sobre una colección de registros
// Se usan funciones de orden superior (map, filter, count, forall), sin bucles.

object Validacion:

  val estadosCompletos: Set[String] =
    Set("Released", "Rumored", "Post Production", "In Production")

  // Cada regla es un par: nombre y función que dice si el registro cumple (true) o no (false).
  val reglas: List[(String, Registro => Boolean)] = List(
    ("Título no vacío",       registro => Reglas.limpiarTexto(registro.titulo).isDefined),
    ("Id entero positivo",    registro => Reglas.validarId(registro.id).isRight),
    ("Presupuesto confiable", registro => Reglas.validarMonto(registro.presupuesto).isRight),
    ("Ingresos confiables",   registro => Reglas.validarMonto(registro.ingresos).isRight),
    ("Duración mayor que 0",  registro => Reglas.validarDuracion(registro.duracion).isRight),
    ("Fecha válida",          registro => Reglas.validarFecha(registro.fecha).isRight),
    ("Estado completo",       registro => estadosCompletos.contains(registro.estado.trim)),
    ("Promedio con votos",    registro => Reglas.validarPromedio(registro.promedio, registro.votos).isRight),
    ("Géneros completos",     registro => Reglas.validarJson(registro.generos).isRight),
    ("Ratings en lista",      registro => registro.ratings.trim.startsWith("["))
  )

  // Por cada regla: nombre, registros válidos, registros inválidos y total.
  def resumen(registros: List[Registro]): List[(String, Int, Int, Int)] =
    reglas.map { (nombre, regla) =>
      val validos = registros.count(regla)
      (nombre, validos, registros.length - validos, registros.length)
    }

  // Ids de los registros que NO cumplen una regla.
  def idsInvalidos(registros: List[Registro], regla: Registro => Boolean): List[String] =
    registros.filterNot(regla).map(registro => registro.id.trim)

  // Registros que cumplen todas las reglas.
  def registrosCorrectos(registros: List[Registro]): List[Registro] =
    registros.filter(registro => reglas.forall((_, regla) => regla(registro)))
