import 'package:control_electoral/domain/entities/mesa.dart';

class MesaModel extends Mesa {
  const MesaModel({
    required super.id,
    required super.recintoId,
    required super.numeroJrv,
    super.veedorId,
    super.veedorNombre,
    required super.estado,
  });

  factory MesaModel.fromDocument(Map<String, dynamic> doc) {
    return MesaModel(
      id: doc['\$id'] as String,
      recintoId: doc['recinto_id'] as String,
      numeroJrv: doc['numero_jrv'] as String,
      veedorId: doc['veedor_id'] as String?,
      veedorNombre: doc['veedor_nombre'] as String?,
      estado: _parseEstado(doc['estado'] as String? ?? 'pendiente'),
    );
  }

  Map<String, dynamic> toDocument() => {
        'recinto_id': recintoId,
        'numero_jrv': numeroJrv,
        if (veedorId != null) 'veedor_id': veedorId,
        if (veedorNombre != null) 'veedor_nombre': veedorNombre,
        'estado': estado.name,
      };

  static EstadoMesa _parseEstado(String s) => switch (s) {
        'parcial'  => EstadoMesa.parcial,
        'completa' => EstadoMesa.completa,
        _          => EstadoMesa.pendiente,
      };
}