import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';
import 'package:control_electoral/providers/providers.dart';

final organizacionesProvider = FutureProvider<List<OrganizacionPolitica>>(
  (ref) => ref.read(organizacionesRepositoryProvider).getOrganizaciones(),
);