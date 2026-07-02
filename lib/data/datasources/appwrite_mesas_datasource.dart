import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/mesa_model.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';
import 'package:control_electoral/domain/entities/mesa.dart';

class AppwriteMesasDatasource {
  final Databases _databases;
  AppwriteMesasDatasource() : _databases = AppwriteClientProvider.databases;

  Future<List<MesaModel>> getMesasByRecinto(String recintoId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        queries: [Query.equal('recinto_id', recintoId), Query.limit(100)],
      );
      return result.documents.map((d) => MesaModel.fromDocument(d.data)).toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener mesas');
    }
  }

  Future<List<MesaModel>> getMesasByVeedor(String veedorId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        queries: [Query.equal('veedor_id', veedorId)],
      );
      return result.documents.map((d) => MesaModel.fromDocument(d.data)).toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener mesas del veedor');
    }
  }

  Future<MesaModel> getMesaById(String id) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: id,
      );
      return MesaModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener mesa');
    }
  }

  Future<void> asignarVeedor(String mesaId, String veedorId, String veedorNombre) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: mesaId,
        data: {'veedor_id': veedorId, 'veedor_nombre': veedorNombre},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al asignar veedor');
    }
  }

  Future<void> actualizarEstado(String mesaId, EstadoMesa estado) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: mesaId,
        data: {'estado': estado.name},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar estado');
    }
  }

  Future<List<UserProfileModel>> getVeedoresByRecinto(String recintoId) async {
    try {
      final queries = <String>[Query.equal('rol', 'veedor')];
      if (recintoId.isNotEmpty) queries.add(Query.equal('recinto_id', recintoId));

      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        queries: queries,
      );

      return result.documents
          .map((d) => UserProfileModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener veedores');
    }
  }

  Future<void> crearMesa({
    required String recintoId,
    required String numeroJrv,
  }) async {
    try {
      await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: ID.unique(),
        data: {
          'recinto_id': recintoId,
          'numero_jrv': numeroJrv,
          'estado': 'pendiente',
        },
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al crear mesa');
    }
  }

  Future<void> eliminarMesa(String mesaId) async {
    try {
      await _databases.deleteDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: mesaId,
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al eliminar mesa');
    }
  }
}
