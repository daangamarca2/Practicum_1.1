// Prácticum 1.1 · PFR-01. Reglas de limpieza y validación
// Cada regla es una función pura: recibe un texto y devuelve un resultado,
// sin leer ni imprimir nada.

import java.time.LocalDate
import scala.util.Try

object Reglas:

  // Regla 1: quitar los espacios de relleno. Un texto vacío es un dato ausente.
  def limpiarTexto(texto: String): Option[String] =
    val limpio = texto.trim
    if limpio.isEmpty then None
    else Some(limpio)

  // Regla 2: el id debe ser un número entero mayor que cero.
  def validarId(texto: String): Either[String, Int] =
    Try(texto.trim.toInt).toOption match
      case None => Left("El id no es un número entero")
      case Some(id) =>
        if id > 0 then Right(id)
        else Left("El id debe ser mayor que cero")

  // Regla 3: en budget y revenue, el 0 y los montos menores que 1000 no son confiables.
  def validarMonto(texto: String): Either[String, Long] =
    Try(texto.trim.toLong).toOption match
      case None => Left("El monto no es un número entero")
      case Some(monto) =>
        if monto >= 1000 then Right(monto)
        else Left("Monto desconocido o poco creíble")

  // Regla 4: una duración de 0 minutos es un dato desconocido.
  def validarDuracion(texto: String): Either[String, Int] =
    Try(texto.trim.toInt).toOption match
      case None => Left("La duración no es un número entero")
      case Some(minutos) =>
        if minutos > 0 then Right(minutos)
        else Left("Duración desconocida")

  // Regla 5: la fecha debe existir y tener el formato AAAA-MM-DD.
  def validarFecha(texto: String): Either[String, LocalDate] =
    Try(LocalDate.parse(texto.trim)).toOption match
      case None        => Left("Fecha vacía o con formato incorrecto")
      case Some(fecha) => Right(fecha)

  // Regla 6: completar los estados que llegan cortados.
  def normalizarEstado(texto: String): Option[String] =
    texto.trim match
      case ""         => None
      case "Post Pro" => Some("Post Production")
      case "In Produ" => Some("In Production")
      case estado     => Some(estado)

  // Regla 7: sin votos no hay promedio. El promedio debe estar entre 0 y 10.
  def validarPromedio(promedio: String, votos: String): Either[String, Double] =
    Try((promedio.trim.toDouble, votos.trim.toInt)).toOption match
      case None => Left("El promedio o los votos no son números")
      case Some((nota, cantidad)) =>
        if cantidad <= 0 then Left("Sin votos, no hay promedio")
        else if nota >= 0 && nota <= 10 then Right(nota)
        else Left("El promedio está fuera del rango 0 a 10")

  // Regla 8: una columna anidada no debe estar vacía ni cortada.
  def validarJson(texto: String): Either[String, String] =
    val limpio = texto.trim
    if limpio.isEmpty || limpio == "[]" then Left("Lista vacía")
    else if limpio.startsWith("[") && limpio.endsWith("]") then Right(limpio)
    else if limpio.startsWith("{") && limpio.endsWith("}") then Right(limpio)
    else Left("Texto JSON cortado")

  // Regla 9: en ratings, un objeto suelto se convierte en una lista de un elemento.
  def convertirEnLista(texto: String): Option[String] =
    val limpio = texto.trim
    if limpio.startsWith("[") then Some(limpio)
    else if limpio.startsWith("{") then Some("[" + limpio + "]")
    else None
