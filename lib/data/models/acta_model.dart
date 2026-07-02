import 'package:control_electoral/domain/entities/acta.dart';

class ActaModel extends Acta {
  const ActaModel({
    required super.id,
    required super.mesaId,
    required super.tipo,
    required super.totalSufragantes,
    required super.votosNulos,
    required super.votosBlancos,
    required super.votosDetalle,
    super.fotoFileId,
    super.latitud,
    super.longitud,
    required super.registradaPor,
    required super.estado,
    required super.syncPendiente,
    super.registradaEn,
  });

  factory ActaModel.fromDocument(
    Map<String, dynamic> doc,
    List<Map<String, dynamic>> votosDoc,
  ) {
    return ActaModel(
      id: doc['\$id'] as String,
      mesaId: doc['mesa_id'] as String,
      tipo: doc['tipo'] == 'alcalde' ? TipoActa.alcalde : TipoActa.prefecto,
      totalSufragantes: doc['total_sufragantes'] as int,
      votosNulos: doc['votos_nulos'] as int,
      votosBlancos: doc['votos_blancos'] as int,
      fotoFileId: doc['foto_file_id'] as String?,
      latitud: (doc['latitud'] as num?)?.toDouble(),
      longitud: (doc['longitud'] as num?)?.toDouble(),
      registradaPor: doc['registrada_por'] as String,
      estado: _parseEstado(doc['estado'] as String),
      syncPendiente: doc['sync_pendiente'] as bool? ?? false,
      registradaEn: doc['registrada_en'] != null
          ? DateTime.parse(doc['registrada_en'] as String)
          : null,
      votosDetalle: votosDoc
          .map(
            (v) => VotoOrganizacion(
              organizacionId: v['organizacion_id'] as String,
              nombreOrganizacion: v['nombre_organizacion'] as String,
              votos: v['votos'] as int,
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toDocument() {
    return {
      'mesa_id': mesaId,
      'tipo': tipo == TipoActa.alcalde ? 'alcalde' : 'prefecto',
      'total_sufragantes': totalSufragantes,
      'votos_nulos': votosNulos,
      'votos_blancos': votosBlancos,
      if (fotoFileId != null) 'foto_file_id': fotoFileId,
      if (latitud != null) 'latitud': latitud,
      if (longitud != null) 'longitud': longitud,
      'registrada_por': registradaPor,
      'estado': estado.name,
      'sync_pendiente': syncPendiente,
      'registrada_en': registradaEn?.toIso8601String(),
    };
  }

  static EstadoActa _parseEstado(String s) {
    switch (s) {
      case 'registrada': return EstadoActa.registrada;
      case 'corregida':  return EstadoActa.corregida;
      default:           return EstadoActa.borrador;
    }
  }
}