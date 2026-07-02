import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/mesas_provider.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/providers/sync_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';

class VeedorDashboard extends ConsumerWidget {
  const VeedorDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) return const LoadingScreen();

    final mesasAsync = ref.watch(mesasByVeedorProvider(user.id));
    final pendingAsync = ref.watch(pendingSyncCountProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.veedorColor,
        title: const Text('Mis Mesas'),
        actions: [
          pendingAsync.when(
            data: (count) => count > 0
                ? Badge(
                    label: Text('$count'),
                    child: IconButton(
                      icon: const Icon(Icons.sync),
                      tooltip: '$count actas pendientes de sync',
                      onPressed: () =>
                          ref.read(syncNotifierProvider.notifier).sync(),
                    ),
                  )
                : const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => ref.read(authProvider.notifier).logout()),
        ],
      ),
      body: Column(children: [
        Container(
          width: double.infinity,
          color: AppTheme.veedorColor,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${user.nombres} ${user.apellidos}',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            Text('Veedor de Mesa',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
          ]),
        ),
        Expanded(
          child: mesasAsync.when(
            loading: () => const ShimmerList(),
            error: (e, _) => ErrorView(
                message: e.toString(),
                onRetry: () => ref.invalidate(mesasByVeedorProvider(user.id))),
            data: (mesas) => mesas.isEmpty
                ? const EmptyView(
                    title: 'Sin mesas asignadas',
                    subtitle: 'Tu coordinador de recinto te asignará mesas',
                    icon: Icons.table_restaurant_outlined)
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: mesas.length,
                    itemBuilder: (_, i) => _VeedorMesaCard(mesa: mesas[i])),
          ),
        ),
      ]),
    );
  }
}

class _VeedorMesaCard extends ConsumerWidget {
  final Mesa mesa;
  const _VeedorMesaCard({required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actasAsync = ref.watch(actasByMesaProvider(mesa.id));

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('JRV ${mesa.numeroJrv}',
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Gap(12),
          actasAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox.shrink(),
            data: (actas) {
              final actaAlcalde =
                  actas.where((a) => a.tipo == TipoActa.alcalde).firstOrNull;
              final actaPrefecto =
                  actas.where((a) => a.tipo == TipoActa.prefecto).firstOrNull;
              return Column(children: [
                _ActaBoton(
                  label: 'Acta Alcalde',
                  acta: actaAlcalde,
                  onTap: () => context.go('/veedor/acta/${mesa.id}/alcalde'),
                ),
                const Gap(8),
                _ActaBoton(
                  label: 'Acta Prefecto',
                  acta: actaPrefecto,
                  onTap: () => context.go('/veedor/acta/${mesa.id}/prefecto'),
                ),
              ]);
            },
          ),
        ]),
      ),
    );
  }
}

/// Botón de acta para el veedor. SIEMPRE es tocable: si el acta ya está
/// registrada, permite entrar a corregirla (la pantalla de destino,
/// VeedorActaScreen, ya soporta modo edición precargando los datos).
/// Antes este botón se deshabilitaba (`onPressed: null`) apenas el acta
/// quedaba registrada, lo cual impedía cualquier corrección posterior.
class _ActaBoton extends StatelessWidget {
  final String label;
  final Acta? acta;
  final VoidCallback onTap;
  const _ActaBoton(
      {required this.label, required this.acta, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final registrada = acta != null;

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(
          registrada ? Icons.edit_outlined : Icons.add_circle_outline,
          color: registrada ? AppTheme.success : AppTheme.veedorColor,
        ),
        label: Text(registrada ? 'Corregir $label ✓' : 'Registrar $label'),
        style: OutlinedButton.styleFrom(
          foregroundColor:
              registrada ? AppTheme.success : AppTheme.veedorColor,
          side: BorderSide(
            color: registrada ? AppTheme.success : AppTheme.veedorColor,
            width: registrada ? 1.5 : 1,
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}