import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/appwrite_mesas_datasource.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/mesas_repository.dart';

class MesasRepositoryImpl implements MesasRepository {
  final AppwriteMesasDatasource _datasource;
  MesasRepositoryImpl(this._datasource);

  @override
  Future<List<Mesa>> getMesasByRecinto(String recintoId) async {
    try { return await _datasource.getMesasByRecinto(recintoId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<List<Mesa>> getMesasByVeedor(String veedorId) async {
    try { return await _datasource.getMesasByVeedor(veedorId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Mesa> getMesaById(String id) async {
    try { return await _datasource.getMesaById(id); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<void> asignarVeedor(String mesaId, String veedorId) async {
    try {
      final veedores = await _datasource.getVeedoresByRecinto('');
      final veedor = veedores.firstWhere((v) => v.id == veedorId,
          orElse: () => throw AppwriteServerException('Veedor no encontrado'));
      await _datasource.asignarVeedor(mesaId, veedorId, veedor.nombreCompleto);
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<void> reasignarVeedor(String mesaId, String nuevoVeedorId) =>
      asignarVeedor(mesaId, nuevoVeedorId);

  @override
  Future<void> actualizarEstado(String mesaId, EstadoMesa estado) async {
    try { await _datasource.actualizarEstado(mesaId, estado); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<List<UserProfile>> getVeedoresByRecinto(String recintoId) async {
    try { return await _datasource.getVeedoresByRecinto(recintoId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }
}