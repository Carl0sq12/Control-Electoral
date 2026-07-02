import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/users_repository.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UsersRepositoryImpl implements UsersRepository {
  final Databases _databases;

  UsersRepositoryImpl() : _databases = AppwriteClientProvider.databases;

  @override
  Future<({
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
  }) async {
    String? newUserId;
    bool profileCreated = false;
    bool lookupCreated = false;

    try {
      // La cuenta de Appwrite usa el correo REAL (no uno sintético) para
      // que la verificación nativa de Appwrite le llegue al usuario.
      final response = await http.post(
        Uri.parse('${AppConstants.appwriteEndpoint}/users'),
        headers: {
          'Content-Type': 'application/json',
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
        body: jsonEncode({
          'userId': 'unique()',
          'email': email,
          'password': AppConstants.defaultPassword,
          'name': '$nombres $apellidos',
        }),
      );

      if (response.statusCode != 201) {
        final body = jsonDecode(response.body);
        if (response.statusCode == 409) {
          throw const ServerFailure(
              'Ya existe un usuario con ese correo o cédula');
        }
        if (response.statusCode == 429) {
          throw const ServerFailure(
              'Se alcanzó el límite de creaciones de usuario. Espera unos minutos e inténtalo de nuevo.');
        }
        throw AppwriteServerException(body['message'] ??
            'Error al crear usuario (${response.statusCode})');
      }

      final userData = jsonDecode(response.body);
      newUserId = userData['\$id'] as String;

      // 1) Disparar el correo de confirmación. Es obligatorio: si falla,
      // se revierte el usuario para no dejar cuentas no confirmables.
      await _enviarCorreoVerificacion(newUserId);

      // 2) Perfil completo (protegido por reglas de acceso de Appwrite)
      final doc = await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: newUserId,
        data: {
          'cedula': cedula,
          'nombres': nombres,
          'apellidos': apellidos,
          'telefono': telefono,
          'email': email,
          'rol': rol.toAppwriteLabel(),
          'must_change_password': true,
          'created_by': createdBy,
        },
      );
      profileCreated = true;

      // 3) Documento público mínimo cédula -> email, para poder loguear
      //    por cédula (solo lectura para invitados en consola de Appwrite)
      await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colLoginLookup,
        documentId: newUserId,
        data: {'cedula': cedula, 'email': email},
      );
      lookupCreated = true;

      return (
        user: UserProfileModel.fromDocument(doc.data),
        correoEnviado: true,
        errorCorreo: null,
      );
    } on ServerFailure {
      if (newUserId != null) {
        await _rollbackUserCreation(
          newUserId,
          deleteProfile: profileCreated,
          deleteLookup: lookupCreated,
        );
      }
      rethrow;
    } on AppwriteServerException {
      if (newUserId != null) {
        await _rollbackUserCreation(
          newUserId,
          deleteProfile: profileCreated,
          deleteLookup: lookupCreated,
        );
      }
      rethrow;
    } catch (e) {
      if (newUserId != null) {
        await _rollbackUserCreation(
          newUserId,
          deleteProfile: profileCreated,
          deleteLookup: lookupCreated,
        );
      }
      throw AppwriteServerException('Error al crear usuario: $e');
    }
  }

  /// Envía el correo de verificación nativo de Appwrite.
  ///
  /// IMPORTANTE: en vez de loguear con la contraseña inicial (endpoint de
  /// CLIENTE, sujeto al límite de 10 peticiones de autenticación por hora
  /// de Appwrite Cloud en el plan Free), se crea la sesión directamente
  /// vía la API de SERVIDOR de Users:
  ///
  ///   POST /users/{userId}/sessions   (autenticado con X-Appwrite-Key)
  ///
  /// Los endpoints de servidor con API Key NO están sujetos al rate limit
  /// de clientes, así que este flujo funciona sin importar cuántos
  /// usuarios crees seguidos. Esa sesión se usa solo para disparar
  /// createVerification() y luego se borra inmediatamente.
  ///
  /// NOTA CRÍTICA: la llamada a account/verification se hace con HTTP
  /// crudo, NO con el SDK Client() de Appwrite. El SDK Flutter comparte
  /// un CookieJar persistente entre instancias de Client. Si en el
  /// dispositivo hay una sesión activa (ej. el Coordinador Provincial
  /// logueado en la app), un Client() nuevo con setSession() puede
  /// terminar arrastrando esa cookie real en vez de usar solo la sesión
  /// pasada por header, verificando la cuenta equivocada.
  ///
  /// Lanza AppwriteServerException si falla, porque la confirmación de cuenta
  /// es obligatoria para coordinadores y veedores.
  Future<void> _enviarCorreoVerificacion(
    String userId,
  ) async {
    final verificationUrl = AppConstants.accountVerificationUrl;
    if (!_isValidHttpUrl(verificationUrl)) {
      throw AppwriteServerException(
        'Configura APPWRITE_ACCOUNT_VERIFICATION_URL con una URL https válida '
        'y registra ese dominio como plataforma Web en Appwrite.',
      );
    }

    String? sessionId;
    try {
      // 1) Crear sesión del lado del servidor (exenta de rate limit)
      final sessionResponse = await http.post(
        Uri.parse('${AppConstants.appwriteEndpoint}/users/$userId/sessions'),
        headers: {
          'Content-Type': 'application/json',
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
      );

      if (sessionResponse.statusCode != 201) {
        final body = jsonDecode(sessionResponse.body);
        throw AppwriteServerException(
          body['message']?.toString() ??
              'Error al crear sesión (${sessionResponse.statusCode})',
        );
      }

      final sessionData = jsonDecode(sessionResponse.body);
      final sessionSecret = sessionData['secret'] as String;
      sessionId = sessionData['\$id'] as String;

      // 2) Usar esa sesión para pedir la verificación (scope: account),
      // con HTTP crudo para no tocar el CookieJar compartido del SDK.
      final verificationResponse = await http.post(
        Uri.parse('${AppConstants.appwriteEndpoint}/account/verification'),
        headers: {
          'Content-Type': 'application/json',
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Session': sessionSecret,
        },
        body: jsonEncode({'url': verificationUrl}),
      );

      if (verificationResponse.statusCode != 201) {
        final body = jsonDecode(verificationResponse.body);
        final type = body['type'] as String?;
        if (type == 'user_email_already_verified') {
          // No es un error real: el usuario ya puede iniciar sesión.
          return;
        }
        if (verificationResponse.statusCode == 429) {
          throw AppwriteServerException(
            'Límite de envío de correos alcanzado. Intenta nuevamente en unos minutos.',
            429,
          );
        }
        if (type == 'general_argument_invalid' ||
            (body['message']?.toString().contains('domain') ?? false)) {
          throw AppwriteServerException(
            'El dominio de la URL de verificación no está permitido en Appwrite. '
            'Regístralo en Appwrite Console → Overview → Integrations → Add platform.',
            verificationResponse.statusCode,
          );
        }
        throw AppwriteServerException(
          body['message']?.toString() ??
              'Error al enviar verificación (${verificationResponse.statusCode})',
          verificationResponse.statusCode,
        );
      }
    } catch (e) {
      if (e is AppwriteServerException) rethrow;
      throw AppwriteServerException(
          'No se pudo enviar el correo de confirmación: $e');
    } finally {
      if (sessionId != null) {
        await _deleteUserSessionSilently(userId, sessionId);
      }
    }
  }

  bool _isValidHttpUrl(String value) {
    final uri = Uri.tryParse(value);
    return uri != null &&
        uri.hasScheme &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty &&
        !uri.host.contains('tu-app.com');
  }

  Future<void> _rollbackUserCreation(
    String userId, {
    required bool deleteProfile,
    required bool deleteLookup,
  }) async {
    if (deleteLookup) {
      await _deleteDocumentSilently(AppConstants.colLoginLookup, userId);
    }
    if (deleteProfile) {
      await _deleteDocumentSilently(AppConstants.colUsersProfiles, userId);
    }
    await _deleteUserSilently(userId);
  }

  Future<void> _deleteDocumentSilently(
      String collectionId, String documentId) async {
    try {
      await _databases.deleteDocument(
        databaseId: AppConstants.databaseId,
        collectionId: collectionId,
        documentId: documentId,
      );
    } catch (_) {}
  }

  Future<void> _deleteUserSilently(String userId) async {
    try {
      await http.delete(
        Uri.parse('${AppConstants.appwriteEndpoint}/users/$userId'),
        headers: {
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
      );
    } catch (_) {}
  }

  Future<void> _deleteUserSessionSilently(
      String userId, String sessionId) async {
    try {
      await http.delete(
        Uri.parse(
          '${AppConstants.appwriteEndpoint}/users/$userId/sessions/$sessionId',
        ),
        headers: {
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
      );
    } catch (_) {}
  }

  @override
  Future<List<UserProfile>> getUsersByRol(UserRole rol) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        queries: [Query.equal('rol', rol.toAppwriteLabel()), Query.limit(100)],
      );
      return result.documents
          .map((d) => UserProfileModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener usuarios');
    }
  }

  @override
  Future<UserProfile> getUserById(String id) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: id,
      );
      return UserProfileModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener usuario');
    }
  }
}