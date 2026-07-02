import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/appwrite_recintos_datasource.dart';
import 'package:control_electoral/data/models/recinto_model.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/recintos_repository.dart';

class RecintosRepositoryImpl implements RecintosRepository {
  final AppwriteRecintosDatasource _datasource;
  RecintosRepositoryImpl(this._datasource);

  @override
  Future<List<Recinto>> getAllRecintos() async {
    try { return await _datasource.getAllRecintos(); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> getRecintoById(String id) async {
    try { return await _datasource.getRecintoById(id); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> getRecintoByCordinador(String coordinadorId) async {
    try { return await _datasource.getRecintoByCoordinador(coordinadorId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> createRecinto(Recinto recinto) async {
    try {
      final model = RecintoModel(
        id: '', canton: recinto.canton, parroquia: recinto.parroquia,
        nombre: recinto.nombre, coordinadorId: recinto.coordinadorId,
        coordinadorNombre: recinto.coordinadorNombre,
        totalMesas: recinto.totalMesas, mesasCompletas: recinto.mesasCompletas,
        activo: recinto.activo,
      );
      return await _datasource.createRecinto(model.toDocument());
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> updateRecinto(Recinto recinto) async {
    try {
      final model = RecintoModel(
        id: recinto.id, canton: recinto.canton, parroquia: recinto.parroquia,
        nombre: recinto.nombre, coordinadorId: recinto.coordinadorId,
        coordinadorNombre: recinto.coordinadorNombre,
        totalMesas: recinto.totalMesas, mesasCompletas: recinto.mesasCompletas,
        activo: recinto.activo,
      );
      return await _datasource.updateRecinto(recinto.id, model.toDocument());
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<void> asignarCoordinador(String recintoId, String coordinadorId) async {
    try {
      final coords = await _datasource.getCoordinadoresDisponibles();
      final coord = coords.firstWhere((c) => c.id == coordinadorId,
          orElse: () => throw AppwriteServerException('Coordinador no encontrado'));
      await _datasource.asignarCoordinador(recintoId, coordinadorId, coord.nombreCompleto);
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<List<UserProfile>> getCoordinadoresDisponibles() async {
    try { return await _datasource.getCoordinadoresDisponibles(); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }
}