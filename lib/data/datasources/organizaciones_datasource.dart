import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/organizacion_model.dart';

class OrganizacionesDatasource {
  final Databases _databases;
  OrganizacionesDatasource() : _databases = AppwriteClientProvider.databases;

  Future<List<OrganizacionModel>> getOrganizaciones() async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colOrganizaciones,
        queries: [Query.orderAsc('numero_lista'), Query.limit(20)],
      );
      return result.documents
          .map((d) => OrganizacionModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(
          e.message ?? 'Error al obtener organizaciones');
    }
  }
}