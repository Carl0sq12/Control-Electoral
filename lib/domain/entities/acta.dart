enum TipoActa { alcalde, prefecto }
enum EstadoActa { borrador, registrada, corregida }

class VotoOrganizacion {
  final String organizacionId;
  final String nombreOrganizacion;
  final int votos;

  const VotoOrganizacion({
    required this.organizacionId,
    required this.nombreOrganizacion,
    required this.votos,
  });
}

class Acta {
  final String id;
  final String mesaId;
  final TipoActa tipo;
  final int totalSufragantes;
  final int votosNulos;
  final int votosBlancos;
  final List<VotoOrganizacion> votosDetalle;
  final String? fotoFileId;
  final double? latitud;
  final double? longitud;
  final String registradaPor;
  final EstadoActa estado;
  final bool syncPendiente;
  final DateTime? registradaEn;

  const Acta({
    required this.id,
    required this.mesaId,
    required this.tipo,
    required this.totalSufragantes,
    required this.votosNulos,
    required this.votosBlancos,
    required this.votosDetalle,
    this.fotoFileId,
    this.latitud,
    this.longitud,
    required this.registradaPor,
    required this.estado,
    required this.syncPendiente,
    this.registradaEn,
  });

  int get totalVotosCandidatos =>
      votosDetalle.fold(0, (sum, v) => sum + v.votos);

  int get totalVotosRegistrados =>
      totalVotosCandidatos + votosNulos + votosBlancos;

  // Regla de negocio central: suma no puede superar total de sufragantes
  bool get validacionMatematica =>
      totalVotosRegistrados <= totalSufragantes;

  bool get tieneUbicacion => latitud != null && longitud != null;
  bool get tieneFoto => fotoFileId != null && fotoFileId!.isNotEmpty;
}