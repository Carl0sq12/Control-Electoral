import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/auth_datasource.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';

// El repositorio es el traductor entre datasource (Appwrite) y dominio.
// Convierte excepciones en Failures y tipos de Appwrite en entidades.
class AuthRepositoryImpl implements AuthRepository {
  final AuthDatasource _datasource;
  AuthRepositoryImpl(this._datasource);

  @override
  Future<UserProfile> login(String cedula, String password) async {
    try {
      return await _datasource.login(cedula, password);
    } on AppwriteAuthException catch (e) {
      throw AuthFailure(e.message);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _datasource.logout();
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<UserProfile?> getCurrentUser() async {
    try {
      return await _datasource.getCurrentUser();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> changePassword(String newPassword, {String? oldPassword}) async {
    try {
      await _datasource.changePassword(
        newPassword,
        oldPassword: oldPassword,
      );
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<void> sendPasswordRecovery(String email) async {
    try {
      await _datasource.sendPasswordRecovery(email);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<void> confirmPasswordRecovery({
    required String userId,
    required String secret,
    required String password,
  }) async {
    try {
      await _datasource.confirmPasswordRecovery(
        userId: userId,
        secret: secret,
        password: password,
      );
    } on AppwriteAuthException catch (e) {
      throw AuthFailure(e.message);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<void> updateMustChangePassword(String userId, bool value) async {
    try {
      await _datasource.updateMustChangePassword(userId, value);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }
}