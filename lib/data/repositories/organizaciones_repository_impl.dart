import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/organizaciones_datasource.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';
import 'package:control_electoral/domain/repositories/organizaciones_repository.dart';

class OrganizacionesRepositoryImpl implements OrganizacionesRepository {
  final OrganizacionesDatasource _datasource;
  OrganizacionesRepositoryImpl(this._datasource);

  @override
  Future<List<OrganizacionPolitica>> getOrganizaciones() async {
    try {
      return await _datasource.getOrganizaciones();
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }
}