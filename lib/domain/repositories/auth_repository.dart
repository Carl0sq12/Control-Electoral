import 'package:control_electoral/domain/entities/user_profile.dart';

// Contrato abstracto. El dominio define QUÉ necesita,
// la capa de datos decide CÓMO lo implementa (Appwrite, mock, etc.).
abstract class AuthRepository {
  Future<UserProfile> login(String cedula, String password);
  Future<void> logout();
  Future<UserProfile?> getCurrentUser();
  Future<void> changePassword(String newPassword, {String? oldPassword});
  Future<void> sendPasswordRecovery(String email);
  Future<void> confirmPasswordRecovery({
    required String userId,
    required String secret,
    required String password,
  });
  Future<void> updateMustChangePassword(String userId, bool value);
}