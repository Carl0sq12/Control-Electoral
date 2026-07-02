import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gap/gap.dart';
import 'package:collection/collection.dart';
import 'package:control_electoral/providers/mesas_provider.dart';

import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/recintos_provider.dart';
import 'package:control_electoral/providers/sync_provider.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/presentation/provincial/crear_coordinador_screen.dart';
import 'package:control_electoral/presentation/provincial/crear_recinto_screen.dart';
import 'package:control_electoral/presentation/provincial/dashboard_votos_screen.dart';

class ProvincialDashboard extends ConsumerWidget {
  const ProvincialDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final recintosAsync = ref.watch(recintosProvider);
    final pendingAsync = ref.watch(pendingSyncCountProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Control Electoral'),
        actions: [
          pendingAsync.when(
            data: (count) => count > 0
                ? Badge(
                    label: Text('$count'),
                    child: IconButton(
                      icon: const Icon(Icons.sync),
                      onPressed: () =>
                          ref.read(syncNotifierProvider.notifier).sync(),
                    ),
                  )
                : const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Dashboard de votos',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DashboardVotosScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _AppFab(
            heroTag: 'fab_coordinador',
            backgroundColor: AppTheme.provincialColor,
            icon: Icons.person_add_outlined,
            label: 'Coordinador',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CrearCoordinadorScreen()),
            ),
          ),
          const Gap(12),
          _AppFab(
            heroTag: 'fab_recinto',
            backgroundColor: AppTheme.primaryDark,
            icon: Icons.add_location_outlined,
            label: 'Recinto',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CrearRecintoScreen()),
            ).then((_) => ref.invalidate(recintosProvider)),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppTheme.provincialColor,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bienvenido, ${user?.nombres ?? ''}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Coordinador Provincial · Pichincha',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
                ),
              ],
            ),
          ),
          recintosAsync.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (r) => _ResumenProgress(recintos: r),
          ),
          Expanded(
            child: recintosAsync.when(
              loading: () => const ShimmerList(),
              error: (e, _) => ErrorView(
                message: e.toString(),
                onRetry: () => ref.invalidate(recintosProvider),
              ),
              data: (recintos) => recintos.isEmpty
                  ? EmptyView(
                      title: 'Sin recintos',
                      subtitle: 'Crea el primer recinto con el botón +',
                      icon: Icons.location_city_outlined,
                      action: ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CrearRecintoScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.add),
                        label: const Text('Crear recinto'),
                      ),
                    )
                  // Padding inferior generoso para que el contenido nunca
                  // quede oculto detrás de los FAB.
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 160),
                      itemCount: recintos.length,
                      itemBuilder: (_, i) => _RecintoCard(recinto: recintos[i]),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

/// FAB con contraste explícito (texto blanco en negrita + sombra visible)
/// para que se distinga claramente sobre cualquier fondo, incluido el
/// contenido de la lista al hacer scroll debajo.
class _AppFab extends StatelessWidget {
  final String heroTag;
  final Color backgroundColor;
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _AppFab({
    required this.heroTag,
    required this.backgroundColor,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      heroTag: heroTag,
      backgroundColor: backgroundColor,
      foregroundColor: Colors.white,
      elevation: 6,
      highlightElevation: 10,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      onPressed: onPressed,
    );
  }
}

class _ResumenProgress extends StatelessWidget {
  final List<Recinto> recintos;
  const _ResumenProgress({required this.recintos});

  @override
  Widget build(BuildContext context) {
    final totalMesas = recintos.fold(0, (s, r) => s + r.totalMesas);
    final completas = recintos.fold(0, (s, r) => s + r.mesasCompletas);
    final progreso = totalMesas == 0 ? 0.0 : completas / totalMesas;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Avance general',
                  style: Theme.of(context).textTheme.titleMedium),
              Text(
                '${(progreso * 100).toStringAsFixed(1)}%',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.provincialColor,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const Gap(8),
          LinearProgressIndicator(
            value: progreso,
            backgroundColor: Colors.grey.shade200,
            color: AppTheme.provincialColor,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const Gap(4),
          Text(
            '$completas de $totalMesas mesas · ${recintos.length} recintos',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _RecintoCard extends ConsumerWidget {
  final Recinto recinto;
  const _RecintoCard({required this.recinto});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completo =
        recinto.mesasCompletas == recinto.totalMesas && recinto.totalMesas > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.go('/provincial/recinto/${recinto.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      recinto.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: (completo ? AppTheme.success : Colors.grey)
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color:
                            completo ? AppTheme.success : Colors.grey.shade300,
                      ),
                    ),
                    child: Text(
                      completo ? 'Completo' : 'En progreso',
                      style: TextStyle(
                        color:
                            completo ? AppTheme.success : Colors.grey.shade700,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: 'Editar recinto',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CrearRecintoScreen(recinto: recinto),
                      ),
                    ).then((_) {
                      ref.invalidate(recintosProvider);
                      ref.invalidate(recintoDetalleProvider(recinto.id));
                      ref.invalidate(mesasByRecintoProvider(recinto.id));
                      ref.invalidate(mesasByRecintoDetalleProvider(recinto.id));
                    }),
                  ),
                ],
              ),
              const Gap(4),
              Text(
                recinto.parroquia,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const Gap(8),
              // Chip con fondo para que "Coordinador asignado" / "Sin
              // coordinador" resalte tanto como el badge de estado de arriba.
              _CoordinadorChip(recinto: recinto),
              const Gap(10),
              LinearProgressIndicator(
                value: recinto.porcentajeAvance,
                backgroundColor: Colors.grey.shade200,
                color: recinto.porcentajeAvance >= 1.0
                    ? AppTheme.success
                    : recinto.porcentajeAvance >= 0.5
                        ? AppTheme.secondary
                        : AppTheme.errorColor,
                borderRadius: BorderRadius.circular(4),
                minHeight: 6,
              ),
              const Gap(4),
              Text(
                '${recinto.mesasCompletas}/${recinto.totalMesas} mesas',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoordinadorChip extends StatelessWidget {
  final Recinto recinto;
  const _CoordinadorChip({required this.recinto});

  @override
  Widget build(BuildContext context) {
    final tiene = recinto.tieneCoordinador;
    final color = tiene ? AppTheme.provincialColor : AppTheme.warning;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            tiene ? Icons.person : Icons.person_off_outlined,
            size: 14,
            color: color,
          ),
          const Gap(4),
          Flexible(
            child: Text(
              tiene ? recinto.coordinadorNombre! : 'Sin coordinador',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProvincialRecintoDetalle extends ConsumerWidget {
  final String recintoId;
  const ProvincialRecintoDetalle({super.key, required this.recintoId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(recintoDetalleProvider(recintoId));
    final mesasAsync = ref.watch(mesasByRecintoDetalleProvider(recintoId));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Detalle Recinto'),
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (recinto) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recinto.nombre,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Gap(4),
                    Text('Parroquia: ${recinto.parroquia}'),
                    const Gap(8),
                    _CoordinadorChip(recinto: recinto),
                    const Gap(12),
                    LinearProgressIndicator(
                      value: recinto.porcentajeAvance,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const Gap(4),
                    Text(
                      '${recinto.mesasCompletas}/${recinto.totalMesas} mesas completadas',
                    ),
                    const Gap(12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Editar recinto'),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                CrearRecintoScreen(recinto: recinto),
                          ),
                        ).then((_) {
                          ref.invalidate(recintosProvider);
                          ref.invalidate(recintoDetalleProvider(recinto.id));
                          ref.invalidate(
                              mesasByRecintoProvider(recinto.id));
                          ref.invalidate(
                              mesasByRecintoDetalleProvider(recinto.id));
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Gap(16),
            Text(
              'Mesas y Actas',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const Gap(8),
            mesasAsync.when(
              loading: () => const ShimmerList(itemCount: 3),
              error: (e, _) => ErrorView(message: e.toString()),
              data: (mesas) => Column(
                children: mesas.map((m) => _MesaDetalleCard(mesa: m)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MesaDetalleCard extends ConsumerWidget {
  final Mesa mesa;
  const _MesaDetalleCard({required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actasAsync = ref.watch(actasByMesaProvider(mesa.id));

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'JRV ${mesa.numeroJrv}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (mesa.tieneVeedor)
              Text(
                'Veedor: ${mesa.veedorNombre}',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            const Gap(8),
            actasAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const SizedBox.shrink(),
              data: (actas) {
                final alcalde =
                    actas.where((a) => a.tipo == TipoActa.alcalde).firstOrNull;

                final prefecto =
                    actas.where((a) => a.tipo == TipoActa.prefecto).firstOrNull;

                return Column(
                  children: [
                    _ActaInfoRow(label: 'Alcalde', acta: alcalde),
                    const Gap(4),
                    _ActaInfoRow(label: 'Prefecto', acta: prefecto),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ActaInfoRow extends StatelessWidget {
  final String label;
  final Acta? acta;

  const _ActaInfoRow({
    required this.label,
    required this.acta,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          acta != null ? Icons.check_circle : Icons.cancel_outlined,
          size: 16,
          color: acta != null ? AppTheme.success : Colors.grey,
        ),
        const Gap(6),
        Text(label, style: const TextStyle(fontSize: 13)),
        const Spacer(),
        if (acta?.tieneUbicacion == true)
          Row(
            children: [
              const Icon(
                Icons.location_on,
                size: 12,
                color: AppTheme.success,
              ),
              Text(
                '${acta!.latitud!.toStringAsFixed(4)}, ${acta!.longitud!.toStringAsFixed(4)}',
                style: const TextStyle(
                  fontSize: 10,
                  color: AppTheme.success,
                ),
              ),
            ],
          )
        else
          Text(
            acta != null ? 'Sin GPS' : 'Pendiente',
            style: TextStyle(
              color: acta != null ? AppTheme.warning : Colors.grey,
              fontSize: 11,
            ),
          ),
      ],
    );
  }
}
