import 'package:control_electoral/domain/entities/organizacion_politica.dart';

abstract class OrganizacionesRepository {
  Future<List<OrganizacionPolitica>> getOrganizaciones();
}