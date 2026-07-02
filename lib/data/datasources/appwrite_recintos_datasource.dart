import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/recinto_model.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';

class AppwriteRecintosDatasource {
  final Databases _databases;
  AppwriteRecintosDatasource() : _databases = AppwriteClientProvider.databases;

  Future<List<RecintoModel>> getAllRecintos() async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        queries: [Query.equal('activo', true), Query.limit(100)],
      );
      return result.documents.map((d) => RecintoModel.fromDocument(d.data)).toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener recintos');
    }
  }

  Future<RecintoModel> getRecintoById(String id) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: id,
      );
      return RecintoModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener recinto');
    }
  }

  Future<RecintoModel> getRecintoByCoordinador(String coordinadorId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        queries: [Query.equal('coordinador_id', coordinadorId)],
      );
      if (result.documents.isEmpty) {
        throw AppwriteServerException('No tienes un recinto asignado', 404);
      }
      return RecintoModel.fromDocument(result.documents.first.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener recinto');
    }
  }

  Future<RecintoModel> createRecinto(Map<String, dynamic> data) async {
    try {
      final doc = await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: ID.unique(),
        data: data,
      );
      return RecintoModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al crear recinto');
    }
  }

  Future<RecintoModel> updateRecinto(String id, Map<String, dynamic> data) async {
    try {
      final doc = await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: id,
        data: data,
      );
      return RecintoModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar recinto');
    }
  }

  Future<void> asignarCoordinador(
      String recintoId, String coordinadorId, String coordinadorNombre) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: recintoId,
        data: {'coordinador_id': coordinadorId, 'coordinador_nombre': coordinadorNombre},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al asignar coordinador');
    }
  }

  Future<List<UserProfileModel>> getCoordinadoresDisponibles() async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        queries: [Query.equal('rol', 'coordinador_recinto')],
      );
      return result.documents
          .map((d) => UserProfileModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener coordinadores');
    }
  }

  Future<void> recalcularMesasCompletas(String recintoId) async {
  try {
    final result = await _databases.listDocuments(
      databaseId: AppConstants.databaseId,
      collectionId: AppConstants.colMesas,
      queries: [
        Query.equal('recinto_id', recintoId),
        Query.equal('estado', 'completa'),
        Query.limit(1),
      ],
    );
    await _databases.updateDocument(
      databaseId: AppConstants.databaseId,
      collectionId: AppConstants.colRecintos,
      documentId: recintoId,
      data: {'mesas_completas': result.total},
    );
  } on AppwriteException catch (e) {
    throw AppwriteServerException(
        e.message ?? 'Error al actualizar avance del recinto');
  }
}

}