import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';

// Singleton del cliente Appwrite.
// Se instancia una sola vez y se comparte en toda la app vía Riverpod.
class AppwriteClientProvider {
  static Client? _client;

  static Client get client {
    _client ??= Client()
      ..setEndpoint(AppConstants.appwriteEndpoint)
      ..setProject(AppConstants.appwriteProjectId)
      ..setSelfSigned(status: false); // true solo para Appwrite local sin SSL
    return _client!;
  }

  static Account get account => Account(client);
  static Databases get databases => Databases(client);
  static Storage get storage => Storage(client);
}