// Prácticum 1.1 · PFR-02. Un registro de película tal como viene del dataset
// Todos los campos son texto, igual que en el archivo CSV.

case class Registro(
  id: String,
  titulo: String,
  presupuesto: String,
  ingresos: String,
  duracion: String,
  fecha: String,
  estado: String,
  promedio: String,
  votos: String,
  generos: String,
  ratings: String
)
