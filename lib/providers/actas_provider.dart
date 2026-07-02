import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';
import 'package:control_electoral/providers/providers.dart';

final actasByMesaProvider = FutureProvider.family<List<Acta>, String>(
  (ref, mesaId) => ref.read(actasRepositoryProvider).getActasByMesa(mesaId),
);

final actasByRecintoProvider = FutureProvider.family<List<Acta>, String>(
  (ref, recintoId) =>
      ref.read(actasRepositoryProvider).getActasByRecinto(recintoId),
);

// Exponer repositorio directamente para uso en pantallas
final actasRepositoryProvider2 = Provider<ActasRepository>(
  (ref) => ref.read(actasRepositoryProvider),
);