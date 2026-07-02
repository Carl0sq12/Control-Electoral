import 'dart:io';
import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/acta_model.dart';
import 'package:control_electoral/domain/entities/acta.dart';

class ActasDatasource {
  final Databases _databases;
  final Storage _storage;

  ActasDatasource()
      : _databases = AppwriteClientProvider.databases,
        _storage = AppwriteClientProvider.storage;

  Future<ActaModel> createActa(Acta acta, File fotoFile) async {
    try {
      final fileId = ID.unique();
      await _storage.createFile(
        bucketId: AppConstants.storageBucketFotos,
        fileId: fileId,
        file: InputFile.fromPath(
          path: fotoFile.path,
          filename: 'acta_${acta.mesaId}_${acta.tipo.name}_$fileId.jpg',
        ),
      );

      final doc = await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        documentId: ID.unique(),
        data: {
          'mesa_id': acta.mesaId,
          'tipo': acta.tipo == TipoActa.alcalde ? 'alcalde' : 'prefecto',
          'total_sufragantes': acta.totalSufragantes,
          'votos_nulos': acta.votosNulos,
          'votos_blancos': acta.votosBlancos,
          'foto_file_id': fileId,
          'latitud': acta.latitud,
          'longitud': acta.longitud,
          'registrada_por': acta.registradaPor,
          'estado': 'registrada',
          'sync_pendiente': false,
          'registrada_en': DateTime.now().toIso8601String(),
        },
      );

      for (final voto in acta.votosDetalle) {
        await _databases.createDocument(
          databaseId: AppConstants.databaseId,
          collectionId: AppConstants.colVotosDetalle,
          documentId: ID.unique(),
          data: {
            'acta_id': doc.$id,
            'organizacion_id': voto.organizacionId,
            'nombre_organizacion': voto.nombreOrganizacion,
            'votos': voto.votos,
          },
        );
      }

      return await _enriquecerActa(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al crear acta');
    }
  }

  Future<ActaModel> updateActa(Acta acta, {File? nuevaFoto}) async {
    try {
      String? fileId = acta.fotoFileId;

      if (nuevaFoto != null) {
        // Eliminar foto anterior si existe
        if (fileId != null && fileId.isNotEmpty) {
          try {
            await _storage.deleteFile(
              bucketId: AppConstants.storageBucketFotos,
              fileId: fileId,
            );
          } catch (_) {}
        }
        // Subir nueva foto
        fileId = ID.unique();
        await _storage.createFile(
          bucketId: AppConstants.storageBucketFotos,
          fileId: fileId,
          file: InputFile.fromPath(
            path: nuevaFoto.path,
            filename: 'acta_${acta.mesaId}_${acta.tipo.name}_$fileId.jpg',
          ),
        );
      }

      // Actualizar documento principal
      final doc = await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        documentId: acta.id,
        data: {
          'total_sufragantes': acta.totalSufragantes,
          'votos_nulos': acta.votosNulos,
          'votos_blancos': acta.votosBlancos,
          if (fileId != null) 'foto_file_id': fileId,
          if (acta.latitud != null) 'latitud': acta.latitud,
          if (acta.longitud != null) 'longitud': acta.longitud,
          'estado': 'corregida',
        },
      );

      // Borrar votos anteriores y recrear
      final votosAnteriores = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colVotosDetalle,
        queries: [Query.equal('acta_id', acta.id)],
      );
      for (final v in votosAnteriores.documents) {
        await _databases.deleteDocument(
          databaseId: AppConstants.databaseId,
          collectionId: AppConstants.colVotosDetalle,
          documentId: v.$id,
        );
      }
      for (final voto in acta.votosDetalle) {
        await _databases.createDocument(
          databaseId: AppConstants.databaseId,
          collectionId: AppConstants.colVotosDetalle,
          documentId: ID.unique(),
          data: {
            'acta_id': acta.id,
            'organizacion_id': voto.organizacionId,
            'nombre_organizacion': voto.nombreOrganizacion,
            'votos': voto.votos,
          },
        );
      }

      return await _enriquecerActa(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar acta');
    }
  }

  Future<List<ActaModel>> getActasByMesa(String mesaId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        queries: [Query.equal('mesa_id', mesaId)],
      );
      return await Future.wait(
        result.documents.map((doc) => _enriquecerActa(doc.data)),
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener actas');
    }
  }

  Future<List<ActaModel>> getActasByRecinto(String recintoId) async {
    try {
      // Primero obtener mesas del recinto
      final mesasResult = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        queries: [Query.equal('recinto_id', recintoId)],
      );
      final mesaIds = mesasResult.documents.map((d) => d.$id).toList();
      if (mesaIds.isEmpty) return [];

      final actasResult = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        queries: [Query.equal('mesa_id', mesaIds)],
      );

      return await Future.wait(
        actasResult.documents.map((doc) => _enriquecerActa(doc.data)),
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener actas del recinto');
    }
  }

  Future<ActaModel?> getActaByMesaTipo(String mesaId, TipoActa tipo) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        queries: [
          Query.equal('mesa_id', mesaId),
          Query.equal('tipo', tipo == TipoActa.alcalde ? 'alcalde' : 'prefecto'),
        ],
      );
      if (result.documents.isEmpty) return null;
      return _enriquecerActa(result.documents.first.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener acta');
    }
  }

  Future<ActaModel> _enriquecerActa(Map<String, dynamic> actaDoc) async {
    final id = actaDoc['\$id'] as String;
    final votosResult = await _databases.listDocuments(
      databaseId: AppConstants.databaseId,
      collectionId: AppConstants.colVotosDetalle,
      queries: [Query.equal('acta_id', id)],
    );
    final votos = votosResult.documents.map((d) => d.data).toList();
    return ActaModel.fromDocument(actaDoc, votos);
  }
}