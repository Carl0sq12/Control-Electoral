import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/providers/providers.dart';

final mesasByRecintoProvider = FutureProvider.family<List<Mesa>, String>(
  (ref, recintoId) =>
      ref.read(mesasRepositoryProvider).getMesasByRecinto(recintoId),
);

// Alias para uso en ProvincialRecintoDetalle
final mesasByRecintoDetalleProvider = FutureProvider.family<List<Mesa>, String>(
  (ref, recintoId) =>
      ref.read(mesasRepositoryProvider).getMesasByRecinto(recintoId),
);

final mesasByVeedorProvider = FutureProvider.family<List<Mesa>, String>(
  (ref, veedorId) =>
      ref.read(mesasRepositoryProvider).getMesasByVeedor(veedorId),
);