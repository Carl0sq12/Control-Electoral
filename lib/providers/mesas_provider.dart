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
  (ref, veedorId) async {
    final mesas =
        await ref.read(mesasRepositoryProvider).getMesasByVeedor(veedorId);

    await Future.wait([
      ref
          .read(organizacionesRepositoryProvider)
          .getOrganizaciones()
          .then((_) {})
          .catchError((_) {}),
      ...mesas.map(
        (mesa) => ref
            .read(actasRepositoryProvider)
            .getActasByMesa(mesa.id)
            .then((_) {})
            .catchError((_) {}),
      ),
    ]);

    return mesas;
  },
);
