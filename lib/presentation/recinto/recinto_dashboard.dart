import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/mesas_provider.dart';
import 'package:control_electoral/providers/recintos_provider.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/presentation/recinto/crear_veedor_screen.dart';
import 'package:control_electoral/presentation/veedor/veedor_acta_screen.dart';

/// Calcula el estado real de una mesa a partir de las actas que
/// efectivamente existen, en vez de depender del campo `estado` guardado
/// en el documento de la mesa. Ese campo se actualiza en un paso aparte
/// (`_actualizarProgresoMesa` en ActasRepositoryImpl) que puede fallar
/// silenciosamente (p. ej. si el veedor no tiene permiso de escritura
/// sobre la colección `mesas` en Appwrite) sin que el acta deje de estar
/// correctamente guardada. Calculándolo aquí, la UI siempre refleja la
/// realidad aunque ese campo quede desactualizado.
EstadoMesa _estadoDesdeActas(List<Acta> actas) {
  final tieneAlcalde = actas.any((a) => a.tipo == TipoActa.alcalde);
  final tienePrefecto = actas.any((a) => a.tipo == TipoActa.prefecto);
  if (tieneAlcalde && tienePrefecto) return EstadoMesa.completa;
  if (tieneAlcalde || tienePrefecto) return EstadoMesa.parcial;
  return EstadoMesa.pendiente;
}

class RecintoDashboard extends ConsumerWidget {
  const RecintoDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) return const LoadingScreen();

    final miRecintoAsync = ref.watch(miRecintoProvider(user.id));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.recintoColor,
        title: const Text('Mi Recinto'),
        actions: [
          IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => ref.read(authProvider.notifier).logout()),
        ],
      ),
      body: miRecintoAsync.when(
        loading: () => const ShimmerList(),
        error: (e, _) => ErrorView(
            message: e.toString(),
            onRetry: () => ref.invalidate(miRecintoProvider(user.id))),
        data: (recinto) {
          // Se consultan las actas del recinto completo en una sola
          // llamada (actasByRecintoProvider ya existe y se usa en el
          // dashboard de votos) y se reparten por mesa en el cliente.
          // Esto evita depender de mesa.estado / recinto.mesasCompletas.
          final mesasAsync = ref.watch(mesasByRecintoProvider(recinto.id));
          final actasAsync = ref.watch(actasByRecintoProvider(recinto.id));

          return Column(children: [
            Container(
              width: double.infinity,
              color: AppTheme.recintoColor,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(recinto.nombre,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    Text(recinto.parroquia,
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8))),
                    const Gap(8),
                    _HeaderProgreso(
                        mesasAsync: mesasAsync, actasAsync: actasAsync),
                  ]),
            ),
            Expanded(
              child: mesasAsync.when(
                loading: () => const ShimmerList(),
                error: (e, _) => ErrorView(message: e.toString()),
                data: (mesas) => actasAsync.when(
                  loading: () => const ShimmerList(),
                  error: (e, _) => ErrorView(message: e.toString()),
                  data: (actas) => mesas.isEmpty
                      ? const EmptyView(
                          title: 'Sin mesas',
                          subtitle: 'No hay mesas en este recinto',
                          icon: Icons.table_restaurant_outlined,
                        )
                      // más padding inferior para no quedar tapado por el FAB
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                          itemCount: mesas.length,
                          itemBuilder: (_, i) {
                            final mesa = mesas[i];
                            final actasMesa = actas
                                .where((a) => a.mesaId == mesa.id)
                                .toList();
                            return _MesaCard(
                              mesa: mesa,
                              actas: actasMesa,
                              recintoId: recinto.id,
                            );
                          },
                        ),
                ),
              ),
            ),
          ]);
        },
      ),
      floatingActionButton: miRecintoAsync.maybeWhen(
        data: (recinto) => FloatingActionButton.extended(
          backgroundColor: AppTheme.recintoColor,
          foregroundColor: Colors.white,
          elevation: 6,
          highlightElevation: 10,
          icon: const Icon(Icons.person_add_outlined, color: Colors.white),
          label: const Text(
            'Nuevo veedor',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => CrearVeedorScreen(recintoId: recinto.id)),
          ),
        ),
        orElse: () => null,
      ),
    );
  }
}

/// Barra de progreso del encabezado. Se calcula sumando las mesas cuyo
/// estado real (según las actas ya registradas) es "completa", en vez de
/// usar el contador `mesasCompletas` guardado en el documento del recinto.
class _HeaderProgreso extends StatelessWidget {
  final AsyncValue<List<Mesa>> mesasAsync;
  final AsyncValue<List<Acta>> actasAsync;

  const _HeaderProgreso({required this.mesasAsync, required this.actasAsync});

  @override
  Widget build(BuildContext context) {
    final mesas = mesasAsync.valueOrNull;
    final actas = actasAsync.valueOrNull;

    if (mesas == null || actas == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: LinearProgressIndicator(
          backgroundColor: Colors.white.withValues(alpha: 0.3),
          color: Colors.white,
          minHeight: 6,
        ),
      );
    }

    final total = mesas.length;
    final completas = mesas.where((m) {
      final actasMesa = actas.where((a) => a.mesaId == m.id).toList();
      return _estadoDesdeActas(actasMesa) == EstadoMesa.completa;
    }).length;
    final progreso = total == 0 ? 0.0 : completas / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: progreso,
          backgroundColor: Colors.white.withValues(alpha: 0.3),
          color: Colors.white,
          minHeight: 6,
          borderRadius: BorderRadius.circular(3),
        ),
        const Gap(4),
        Text(
          '$completas/$total mesas completadas',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _MesaCard extends ConsumerWidget {
  final Mesa mesa;
  final List<Acta> actas;
  final String recintoId;

  const _MesaCard({
    required this.mesa,
    required this.actas,
    required this.recintoId,
  });

  Color _color(EstadoMesa e) => switch (e) {
        EstadoMesa.completa => AppTheme.success,
        EstadoMesa.parcial => AppTheme.secondary,
        EstadoMesa.pendiente => Colors.grey,
      };

  String _label(EstadoMesa e) => switch (e) {
        EstadoMesa.completa => 'Completa',
        EstadoMesa.parcial => 'Parcial',
        EstadoMesa.pendiente => 'Pendiente',
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estadoReal = _estadoDesdeActas(actas);

    Future<void> abrirActa(String tipo) async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VeedorActaScreen(mesaId: mesa.id, tipo: tipo),
        ),
      );
      // Al volver de registrar/corregir, refrescar las actas y mesas del
      // recinto para que el badge de esta tarjeta y la barra de progreso
      // del encabezado se actualicen de inmediato.
      ref.invalidate(actasByRecintoProvider(recintoId));
      ref.invalidate(mesasByRecintoProvider(recintoId));
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: _color(estadoReal))),
        title: Text('JRV ${mesa.numeroJrv}',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
            mesa.tieneVeedor
                ? 'Veedor: ${mesa.veedorNombre}'
                : 'Sin veedor asignado',
            style: TextStyle(
                color:
                    mesa.tieneVeedor ? Colors.grey.shade600 : AppTheme.warning,
                fontSize: 12,
                fontWeight:
                    mesa.tieneVeedor ? FontWeight.normal : FontWeight.w600)),
        trailing: Chip(
          label:
              Text(_label(estadoReal), style: const TextStyle(fontSize: 11)),
          backgroundColor: _color(estadoReal).withValues(alpha: 0.1),
          side: BorderSide(color: _color(estadoReal)),
          padding: EdgeInsets.zero,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Column(children: [
              // Acta alcalde — el coordinador puede corregirla
              _ActaFilaCoord(
                label: 'Acta Alcalde',
                acta:
                    actas.where((a) => a.tipo == TipoActa.alcalde).firstOrNull,
                onTap: () => abrirActa('alcalde'),
              ),
              const Gap(6),
              _ActaFilaCoord(
                label: 'Acta Prefecto',
                acta: actas
                    .where((a) => a.tipo == TipoActa.prefecto)
                    .firstOrNull,
                onTap: () => abrirActa('prefecto'),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _ActaFilaCoord extends StatelessWidget {
  final String label;
  final Acta? acta;
  final VoidCallback onTap;
  const _ActaFilaCoord(
      {required this.label, required this.acta, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final registrada = acta != null;
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        registrada ? Icons.check_circle : Icons.radio_button_unchecked,
        color: registrada ? AppTheme.success : Colors.grey,
      ),
      title: Text(label),
      subtitle: registrada
          ? Text(
              'GPS: ${acta!.latitud?.toStringAsFixed(4) ?? "N/A"}, ${acta!.longitud?.toStringAsFixed(4) ?? "N/A"}',
              style: const TextStyle(fontSize: 10))
          : const Text('Sin registrar', style: TextStyle(fontSize: 11)),
      trailing: TextButton(
        onPressed: onTap,
        child: Text(registrada ? 'Corregir' : 'Registrar'),
      ),
    );
  }
}