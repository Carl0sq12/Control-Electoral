import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/providers.dart';

final recintosProvider = FutureProvider<List<Recinto>>(
  (ref) => ref.read(recintosRepositoryProvider).getAllRecintos(),
);

final miRecintoProvider = FutureProvider.family<Recinto, String>(
  (ref, coordinadorId) =>
      ref.read(recintosRepositoryProvider).getRecintoByCordinador(coordinadorId),
);

final recintoDetalleProvider = FutureProvider.family<Recinto, String>(
  (ref, recintoId) =>
      ref.read(recintosRepositoryProvider).getRecintoById(recintoId),
);