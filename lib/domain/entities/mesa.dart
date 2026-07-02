enum EstadoMesa { pendiente, parcial, completa }

class Mesa {
  final String id;
  final String recintoId;
  final String numeroJrv;
  final String? veedorId;
  final String? veedorNombre;
  final EstadoMesa estado;

  const Mesa({
    required this.id,
    required this.recintoId,
    required this.numeroJrv,
    this.veedorId,
    this.veedorNombre,
    required this.estado,
  });

  bool get tieneVeedor => veedorId != null;
  bool get estaCompleta => estado == EstadoMesa.completa;
}