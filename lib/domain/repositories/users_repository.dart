import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

abstract class UsersRepository {
  /// Devuelve el perfil creado, si el correo de verificación se envió con
  /// éxito, y el mensaje de error real (si falló) para poder mostrarlo
  /// en la UI y diagnosticar el problema sin depender de logs de consola.
  Future<
      ({
        UserProfile user,
        bool correoEnviado,
        String? errorCorreo,
      })> createUser({
    required String cedula,
    required String nombres,
    required String apellidos,
    required String telefono,
    required String email,
    required UserRole rol,
    required String createdBy,
  });
  Future<List<UserProfile>> getUsersByRol(UserRole rol);
  Future<UserProfile> getUserById(String id);
}
