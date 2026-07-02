import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/appwrite_mesas_datasource.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/mesas_repository.dart';

class MesasRepositoryImpl implements MesasRepository {
  final AppwriteMesasDatasource _datasource;
  final LocalDbDatasource _local;
  MesasRepositoryImpl(this._datasource, this._local);

  @override
  Future<List<Mesa>> getMesasByRecinto(String recintoId) async {
    try {
      return await _datasource.getMesasByRecinto(recintoId);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<List<Mesa>> getMesasByVeedor(String veedorId) async {
    try {
      final mesas = await _datasource.getMesasByVeedor(veedorId);
      await _local.cacheMesas(mesas);
      return mesas;
    } catch (e) {
      final cached = await _local.getCachedMesasByVeedor(veedorId);
      if (cached.isNotEmpty) return cached;
      if (e is AppwriteServerException) throw ServerFailure(e.message);
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<Mesa> getMesaById(String id) async {
    try {
      final mesa = await _datasource.getMesaById(id);
      await _local.cacheMesas([mesa]);
      return mesa;
    } catch (e) {
      final cached = await _local.getCachedMesaById(id);
      if (cached != null) return cached;
      if (e is AppwriteServerException) throw ServerFailure(e.message);
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> asignarVeedor(String mesaId, String veedorId) async {
    try {
      final veedores = await _datasource.getVeedoresByRecinto('');
      final veedor = veedores.firstWhere((v) => v.id == veedorId,
          orElse: () => throw AppwriteServerException('Veedor no encontrado'));
      await _datasource.asignarVeedor(mesaId, veedorId, veedor.nombreCompleto);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<void> reasignarVeedor(String mesaId, String nuevoVeedorId) =>
      asignarVeedor(mesaId, nuevoVeedorId);

  @override
  Future<void> actualizarEstado(String mesaId, EstadoMesa estado) async {
    try {
      await _datasource.actualizarEstado(mesaId, estado);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<List<UserProfile>> getVeedoresByRecinto(String recintoId) async {
    try {
      return await _datasource.getVeedoresByRecinto(recintoId);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }
}
