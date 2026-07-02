import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/data/datasources/organizaciones_datasource.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';
import 'package:control_electoral/domain/repositories/organizaciones_repository.dart';

class OrganizacionesRepositoryImpl implements OrganizacionesRepository {
  final OrganizacionesDatasource _datasource;
  final LocalDbDatasource _local;
  OrganizacionesRepositoryImpl(this._datasource, this._local);

  @override
  Future<List<OrganizacionPolitica>> getOrganizaciones() async {
    try {
      final organizaciones = await _datasource.getOrganizaciones();
      await _local.cacheOrganizaciones(organizaciones);
      return organizaciones;
    } catch (e) {
      final cached = await _local.getCachedOrganizaciones();
      if (cached.isNotEmpty) return cached;
      if (e is AppwriteServerException) throw ServerFailure(e.message);
      throw ServerFailure(e.toString());
    }
  }
}
