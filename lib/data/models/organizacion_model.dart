import 'package:control_electoral/domain/entities/organizacion_politica.dart';

class OrganizacionModel extends OrganizacionPolitica {
  const OrganizacionModel({
    required super.id,
    required super.nombre,
    required super.numeroLista,
    required super.candidatoAlcalde,
    required super.candidatoPrefecto,
  });

  factory OrganizacionModel.fromDocument(Map<String, dynamic> doc) {
    return OrganizacionModel(
      id: doc['\$id'] as String,
      nombre: doc['nombre'] as String,
      numeroLista: doc['numero_lista'] as int,
      candidatoAlcalde: doc['candidato_alcalde'] as String? ?? '',
      candidatoPrefecto: doc['candidato_prefecto'] as String? ?? '',
    );
  }

  Map<String, dynamic> toDocument() => {
        'nombre': nombre,
        'numero_lista': numeroLista,
        'candidato_alcalde': candidatoAlcalde,
        'candidato_prefecto': candidatoPrefecto,
      };
}