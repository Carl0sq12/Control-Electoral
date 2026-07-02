import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/roles.dart';

class UserProfile {
  final String id;
  final String cedula;
  final String nombres;
  final String apellidos;
  final String telefono;
  final String email;
  final UserRole rol;
  final bool mustChangePassword;
  final String? recintoId;
  final String createdBy;
  final DateTime createdAt;

  const UserProfile({
    required this.id,
    required this.cedula,
    required this.nombres,
    required this.apellidos,
    required this.telefono,
    required this.email,
    required this.rol,
    required this.mustChangePassword,
    this.recintoId,
    required this.createdBy,
    required this.createdAt,
  });

  String get nombreCompleto => '$nombres $apellidos';
  String get loginEmail => '$cedula${AppConstants.emailSuffix}';

  static String emailFromCedula(String cedula) =>
      '$cedula${AppConstants.emailSuffix}';

  UserProfile copyWith({bool? mustChangePassword, String? recintoId}) {
    return UserProfile(
      id: id,
      cedula: cedula,
      nombres: nombres,
      apellidos: apellidos,
      telefono: telefono,
      email: email,
      rol: rol,
      mustChangePassword: mustChangePassword ?? this.mustChangePassword,
      recintoId: recintoId ?? this.recintoId,
      createdBy: createdBy,
      createdAt: createdAt,
    );
  }
}
