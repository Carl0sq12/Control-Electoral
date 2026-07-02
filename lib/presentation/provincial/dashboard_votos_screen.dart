import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/recintos_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/providers/actas_provider.dart';

class DashboardVotosScreen extends ConsumerWidget {
  const DashboardVotosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recintosAsync = ref.watch(recintosProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Dashboard de Votos'),
      ),
      body: recintosAsync.when(
        loading: () => const ShimmerList(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (recintos) => _DashboardBody(recintos: recintos),
      ),
    );
  }
}

class _DashboardBody extends ConsumerStatefulWidget {
  final List<Recinto> recintos;
  const _DashboardBody({required this.recintos});

  @override
  ConsumerState<_DashboardBody> createState() => _DashboardBodyState();
}

class _DashboardBodyState extends ConsumerState<_DashboardBody>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        color: AppTheme.provincialColor,
        child: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: const [
            Tab(text: 'Alcalde'),
            Tab(text: 'Prefecto'),
          ],
        ),
      ),
      Expanded(
        child: TabBarView(
          controller: _tabController,
          children: [
            _VotosTab(recintos: widget.recintos, tipo: TipoActa.alcalde),
            _VotosTab(recintos: widget.recintos, tipo: TipoActa.prefecto),
          ],
        ),
      ),
    ]);
  }
}

class _VotosTab extends ConsumerWidget {
  final List<Recinto> recintos;
  final TipoActa tipo;
  const _VotosTab({required this.recintos, required this.tipo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final futures =
        recintos.map((r) => ref.watch(actasByRecintoProvider(r.id)));

    final allLoading = futures.any((f) => f.isLoading);
    if (allLoading) return const ShimmerList();

    final Map<String, _VotoConsolidado> consolidado = {};

    for (final actasAsync in futures) {
      actasAsync.whenData((actas) {
        for (final acta in actas.where((a) => a.tipo == tipo)) {
          for (final voto in acta.votosDetalle) {
            consolidado.update(
              voto.organizacionId,
              (existing) => _VotoConsolidado(
                organizacionId: voto.organizacionId,
                nombre: voto.nombreOrganizacion,
                totalVotos: existing.totalVotos + voto.votos,
              ),
              ifAbsent: () => _VotoConsolidado(
                organizacionId: voto.organizacionId,
                nombre: voto.nombreOrganizacion,
                totalVotos: voto.votos,
              ),
            );
          }
        }
      });
    }

    final sorted = consolidado.values.toList()
      ..sort((a, b) => b.totalVotos.compareTo(a.totalVotos));

    // FIX: fold<int> para evitar que infiera num
    final int totalVotos = sorted.fold<int>(0, (s, v) => s + v.totalVotos);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: AppTheme.provincialColor.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total votos contabilizados',
                    style: Theme.of(context).textTheme.titleSmall),
                Text(
                  '$totalVotos',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.provincialColor,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const Gap(12),
        if (sorted.isEmpty)
          const EmptyView(
            title: 'Sin datos aún',
            subtitle:
                'Los votos aparecerán conforme los veedores registren actas',
            icon: Icons.how_to_vote_outlined,
          )
        else
          ...sorted.asMap().entries.map((entry) {
            final i = entry.key;
            final v = entry.value;
            final double pct =
                totalVotos == 0 ? 0.0 : v.totalVotos / totalVotos;
            return _CandidatoCard(
              posicion: i + 1,
              nombre: v.nombre,
              votos: v.totalVotos,
              porcentaje: pct,
              color: _colorForPosition(i),
            );
          }),
        const Gap(20),
        Text(
          'Desglose por recinto',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const Gap(8),
        ...recintos.map((r) => _RecintoVotosCard(recinto: r, tipo: tipo)),
      ],
    );
  }

  Color _colorForPosition(int i) {
    const colors = [
      Color(0xFFFFD700),
      Color(0xFFC0C0C0),
      Color(0xFFCD7F32),
      AppTheme.primary,
      Colors.teal,
    ];
    return colors[i % colors.length];
  }
}

class _CandidatoCard extends StatelessWidget {
  final int posicion;
  final String nombre;
  final int votos;
  final double porcentaje;
  final Color color;

  const _CandidatoCard({
    required this.posicion,
    required this.nombre,
    required this.votos,
    required this.porcentaje,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Center(
                child: Text(
                  '$posicion',
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
              ),
            ),
            const Gap(10),
            Expanded(
              child: Text(nombre,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            Text(
              '$votos votos',
              style: const TextStyle(
                  color: AppTheme.provincialColor, fontWeight: FontWeight.bold),
            ),
          ]),
          const Gap(8),
          LinearProgressIndicator(
            value: porcentaje,
            color: color,
            backgroundColor: Colors.grey.shade200,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
          const Gap(2),
          Text(
            '${(porcentaje * 100).toStringAsFixed(1)}%',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
          ),
        ]),
      ),
    );
  }
}

class _RecintoVotosCard extends ConsumerWidget {
  final Recinto recinto;
  final TipoActa tipo;
  const _RecintoVotosCard({required this.recinto, required this.tipo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actasAsync = ref.watch(actasByRecintoProvider(recinto.id));
    return actasAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (actas) {
        final actasFiltradas = actas.where((a) => a.tipo == tipo).toList();
        if (actasFiltradas.isEmpty) return const SizedBox.shrink();

        final Map<String, int> votos = {};
        for (final acta in actasFiltradas) {
          for (final v in acta.votosDetalle) {
            // FIX: cast explícito para garantizar int
            votos.update(
              v.nombreOrganizacion,
              (e) => e + v.votos,
              ifAbsent: () => v.votos,
            );
          }
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ExpansionTile(
            title: Text(recinto.nombre,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('${actasFiltradas.length} actas registradas'),
            children: votos.entries
                .map(
                  (e) => ListTile(
                    dense: true,
                    title: Text(e.key),
                    trailing: Text(
                      '${e.value}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}

class _VotoConsolidado {
  final String organizacionId;
  final String nombre;
  final int totalVotos;

  const _VotoConsolidado({
    required this.organizacionId,
    required this.nombre,
    required this.totalVotos,
  });
}
