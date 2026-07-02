import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

// Model = Entity + lógica de serialización/deserialización.
// Solo esta capa sabe cómo se ve un documento de Appwrite.
class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.cedula,
    required super.nombres,
    required super.apellidos,
    required super.telefono,
    required super.email,
    required super.rol,
    required super.mustChangePassword,
    super.recintoId,
    required super.createdBy,
    required super.createdAt,
  });

  // Convierte un documento de Appwrite a la entidad del dominio
  factory UserProfileModel.fromDocument(Map<String, dynamic> doc) {
    return UserProfileModel(
      id: doc['\$id'] as String,
      cedula: doc['cedula'] as String,
      nombres: doc['nombres'] as String,
      apellidos: doc['apellidos'] as String,
      telefono: doc['telefono'] as String,
      email: doc['email'] as String,
      rol: UserRole.fromString(doc['rol'] as String),
      mustChangePassword: doc['must_change_password'] as bool? ?? true,
      recintoId: doc['recinto_id'] as String?,
      createdBy: doc['created_by'] as String? ?? '',
      createdAt: DateTime.parse(
        doc['\$createdAt'] as String? ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  // Convierte la entidad a Map para guardar en Appwrite
  Map<String, dynamic> toDocument() {
    return {
      'cedula': cedula,
      'nombres': nombres,
      'apellidos': apellidos,
      'telefono': telefono,
      'email': email,
      'rol': rol.toAppwriteLabel(),
      'must_change_password': mustChangePassword,
      if (recintoId != null) 'recinto_id': recintoId,
      'created_by': createdBy,
    };
  }
}