import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as appwrite_models;
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';

class AuthDatasource {
  final Account _account;
  final Databases _databases;

  AuthDatasource()
      : _account = AppwriteClientProvider.account,
        _databases = AppwriteClientProvider.databases;

  /// Resuelve la cédula al email REAL del usuario consultando la colección
  /// pública de solo lectura `login_lookup`. Esto permite seguir logueando
  /// por cédula aunque la cuenta de Appwrite use el correo real (necesario
  /// para que la verificación nativa de Appwrite le llegue al usuario).
  Future<String> _resolverEmailPorCedula(String cedula) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colLoginLookup,
        queries: [Query.equal('cedula', cedula), Query.limit(1)],
      );
      if (result.documents.isEmpty) {
        throw AppwriteAuthException('Cédula o contraseña incorrecta', 401);
      }
      return result.documents.first.data['email'] as String;
    } on AppwriteAuthException {
      rethrow;
    } on AppwriteException catch (e) {
      throw AppwriteServerException(
          e.message ?? 'Error al validar la cédula', e.code);
    }
  }

  Future<UserProfileModel> login(String cedula, String password) async {
    try {
      final email = await _resolverEmailPorCedula(cedula);

      await _account.createEmailPasswordSession(
        email: email,
        password: password,
      );

      try {
        final appwrite_models.User user = await _account.get();
        if (!user.emailVerification) {
          await _deleteCurrentSessionSilently();
          throw AppwriteAuthException(
            'Tu cuenta aún no ha sido verificada. Revisa tu correo.',
            403,
          );
        }
        return await _getUserProfile(user.$id);
      } catch (e) {
        await _deleteCurrentSessionSilently();
        rethrow;
      }
    } on AppwriteAuthException {
      rethrow;
    } on AppwriteException catch (e) {
      if (e.code == 401) {
        throw AppwriteAuthException('Cédula o contraseña incorrecta', 401);
      }
      throw AppwriteServerException(e.message ?? 'Error del servidor', e.code);
    }
  }

  Future<void> logout() async {
    try {
      await _account.deleteSession(sessionId: 'current');
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al cerrar sesión');
    }
  }

  Future<UserProfileModel?> getCurrentUser() async {
    try {
      final user = await _account.get();
      return await _getUserProfile(user.$id);
    } on AppwriteException {
      return null;
    }
  }

  Future<void> changePassword(String newPassword, {String? oldPassword}) async {
    try {
      await _account.updatePassword(
        password: newPassword,
        oldPassword: oldPassword,
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al cambiar contraseña');
    }
  }

  Future<void> sendPasswordRecovery(String email) async {
    try {
      final recoveryUrl = AppConstants.passwordRecoveryUrl;
      if (recoveryUrl.isEmpty) {
        throw AppwriteServerException(
          'Configura APPWRITE_PASSWORD_RECOVERY_URL en .env y registra ese dominio como plataforma Web en Appwrite.',
        );
      }
      await _account.createRecovery(
        email: email,
        url: recoveryUrl,
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(
          e.message ?? 'Error al enviar recuperación');
    }
  }

  /// Confirma la recuperación de contraseña usando el userId + secret que
  /// Appwrite envía en el enlace del correo (parámetros de query). Al igual
  /// que con la verificación de correo, no necesitamos una página web
  /// desplegada: el usuario copia el enlace completo del correo y lo pega
  /// en la app, que extrae userId/secret y llama a este método.
  ///
  /// Este es un endpoint público de Appwrite (account/recovery), no
  /// requiere sesión activa, así que solo está sujeto al rate limit
  /// general de Appwrite para este endpoint — la limitación que ya
  /// aceptamos como parte del flujo 100% nativo sin deploy.
  Future<void> confirmPasswordRecovery({
    required String userId,
    required String secret,
    required String password,
  }) async {
    try {
      await _account.updateRecovery(
        userId: userId,
        secret: secret,
        password: password,
      );
    } on AppwriteException catch (e) {
      if (e.code == 401) {
        throw AppwriteAuthException(
          'El enlace de recuperación es inválido o ya expiró. Solicita uno nuevo.',
          401,
        );
      }
      if (e.code == 429) {
        throw AppwriteServerException(
          'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.',
          429,
        );
      }
      throw AppwriteServerException(
          e.message ?? 'Error al restablecer la contraseña', e.code);
    }
  }

  Future<void> updateMustChangePassword(String userId, bool value) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: userId,
        data: {'must_change_password': value},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar perfil');
    }
  }

  Future<UserProfileModel> _getUserProfile(String userId) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: userId,
      );
      return UserProfileModel.fromDocument(doc.data);
    } on AppwriteException {
      rethrow;
    }
  }

  Future<void> _deleteCurrentSessionSilently() async {
    try {
      await _account.deleteSession(sessionId: 'current');
    } catch (_) {}
  }
}