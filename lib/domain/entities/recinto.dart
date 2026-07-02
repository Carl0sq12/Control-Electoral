class Recinto {
  final String id;
  final String canton;
  final String parroquia;
  final String nombre;
  final String? coordinadorId;
  final String? coordinadorNombre;
  final int totalMesas;
  final int mesasCompletas;
  final bool activo;

  const Recinto({
    required this.id,
    required this.canton,
    required this.parroquia,
    required this.nombre,
    this.coordinadorId,
    this.coordinadorNombre,
    required this.totalMesas,
    required this.mesasCompletas,
    required this.activo,
  });

  bool get tieneCoordinador => coordinadorId != null;
  double get porcentajeAvance =>
      totalMesas == 0 ? 0.0 : mesasCompletas / totalMesas;
}