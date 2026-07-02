import 'package:control_electoral/domain/entities/recinto.dart';

class RecintoModel extends Recinto {
  const RecintoModel({
    required super.id,
    required super.canton,
    required super.parroquia,
    required super.nombre,
    super.coordinadorId,
    super.coordinadorNombre,
    required super.totalMesas,
    required super.mesasCompletas,
    required super.activo,
  });

  factory RecintoModel.fromDocument(Map<String, dynamic> doc) {
    return RecintoModel(
      id: doc['\$id'] as String,
      canton: doc['canton'] as String,
      parroquia: doc['parroquia'] as String,
      nombre: doc['nombre'] as String,
      coordinadorId: doc['coordinador_id'] as String?,
      coordinadorNombre: doc['coordinador_nombre'] as String?,
      totalMesas: doc['total_mesas'] as int? ?? 0,
      mesasCompletas: doc['mesas_completas'] as int? ?? 0,
      activo: doc['activo'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toDocument() => {
        'canton': canton,
        'parroquia': parroquia,
        'nombre': nombre,
        if (coordinadorId != null) 'coordinador_id': coordinadorId,
        if (coordinadorNombre != null) 'coordinador_nombre': coordinadorNombre,
        'total_mesas': totalMesas,
        'mesas_completas': mesasCompletas,
        'activo': activo,
      };
}