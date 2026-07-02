import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/mesas_provider.dart';
import 'package:control_electoral/providers/providers.dart';
import 'package:control_electoral/providers/recintos_provider.dart';

class CrearRecintoScreen extends ConsumerStatefulWidget {
  final Recinto? recinto;
  const CrearRecintoScreen({super.key, this.recinto});

  @override
  ConsumerState<CrearRecintoScreen> createState() => _CrearRecintoScreenState();
}

class _CrearRecintoScreenState extends ConsumerState<CrearRecintoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _parroquiaCtrl = TextEditingController();
  final _mesasCtrl = TextEditingController();
  bool _isLoading = false;
  static const String _canton = 'Rumiñahui';

  bool get _modoEdicion => widget.recinto != null;

  @override
  void initState() {
    super.initState();
    final recinto = widget.recinto;
    if (recinto != null) {
      _nombreCtrl.text = recinto.nombre;
      _parroquiaCtrl.text = recinto.parroquia;
      _mesasCtrl.text = recinto.totalMesas.toString();
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _parroquiaCtrl.dispose();
    _mesasCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final totalMesas = int.parse(_mesasCtrl.text.trim());

    try {
      if (_modoEdicion) {
        await _actualizarRecinto(totalMesas);
      } else {
        await _crearRecinto(totalMesas);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error: $e'), backgroundColor: AppTheme.errorColor),
        );
      }
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _crearRecinto(int totalMesas) async {
    final recinto = Recinto(
      id: '',
      canton: _canton,
      parroquia: _parroquiaCtrl.text.trim(),
      nombre: _nombreCtrl.text.trim(),
      totalMesas: totalMesas,
      mesasCompletas: 0,
      activo: true,
    );

    final recintoCreado =
        await ref.read(recintosRepositoryProvider).createRecinto(recinto);

    // Crear las mesas del recinto automáticamente.
    for (int i = 1; i <= totalMesas; i++) {
      await ref.read(mesasDatasourceProvider).crearMesa(
            recintoId: recintoCreado.id,
            numeroJrv: i.toString().padLeft(3, '0'),
          );
    }

    ref.invalidate(recintosProvider);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Recinto creado con $totalMesas mesas'),
          backgroundColor: AppTheme.success,
        ),
      );
    }
  }

  Future<void> _actualizarRecinto(int nuevoTotalMesas) async {
    final recintoActual = widget.recinto!;

    await _ajustarMesas(recintoActual, nuevoTotalMesas);

    final recintoActualizado = Recinto(
      id: recintoActual.id,
      canton: recintoActual.canton,
      parroquia: _parroquiaCtrl.text.trim(),
      nombre: _nombreCtrl.text.trim(),
      coordinadorId: recintoActual.coordinadorId,
      coordinadorNombre: recintoActual.coordinadorNombre,
      totalMesas: nuevoTotalMesas,
      mesasCompletas: recintoActual.mesasCompletas,
      activo: recintoActual.activo,
    );

    await ref
        .read(recintosRepositoryProvider)
        .updateRecinto(recintoActualizado);

    ref.invalidate(recintosProvider);
    ref.invalidate(recintoDetalleProvider(recintoActual.id));
    ref.invalidate(mesasByRecintoProvider(recintoActual.id));
    ref.invalidate(mesasByRecintoDetalleProvider(recintoActual.id));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Recinto actualizado correctamente'),
          backgroundColor: AppTheme.success,
        ),
      );
    }
  }

  Future<void> _ajustarMesas(Recinto recinto, int nuevoTotalMesas) async {
    final totalActual = recinto.totalMesas;
    if (nuevoTotalMesas == totalActual) return;

    if (nuevoTotalMesas > totalActual) {
      for (int i = totalActual + 1; i <= nuevoTotalMesas; i++) {
        await ref.read(mesasDatasourceProvider).crearMesa(
              recintoId: recinto.id,
              numeroJrv: i.toString().padLeft(3, '0'),
            );
      }
      return;
    }

    final mesas =
        await ref.read(mesasRepositoryProvider).getMesasByRecinto(recinto.id);
    final sobrantes = mesas.where((mesa) {
      final numero = int.tryParse(mesa.numeroJrv);
      return numero != null && numero > nuevoTotalMesas;
    }).toList()
      ..sort((a, b) => _numeroMesa(a).compareTo(_numeroMesa(b)));

    for (final mesa in sobrantes) {
      if (mesa.tieneVeedor) {
        throw Exception(
          'No se puede reducir a $nuevoTotalMesas mesas porque la JRV '
          '${mesa.numeroJrv} ya tiene veedor asignado.',
        );
      }

      final actas =
          await ref.read(actasRepositoryProvider).getActasByMesa(mesa.id);
      if (actas.isNotEmpty) {
        throw Exception(
          'No se puede reducir a $nuevoTotalMesas mesas porque la JRV '
          '${mesa.numeroJrv} ya tiene información registrada.',
        );
      }
    }

    for (final mesa in sobrantes) {
      await ref.read(mesasDatasourceProvider).eliminarMesa(mesa.id);
    }
  }

  int _numeroMesa(Mesa mesa) {
    return int.tryParse(mesa.numeroJrv) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: Text(
          _modoEdicion ? 'Editar Recinto Electoral' : 'Nuevo Recinto Electoral',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TextFormField(
              initialValue: _canton,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Cantón',
                prefixIcon: Icon(Icons.map_outlined),
              ),
            ),
            const Gap(14),
            TextFormField(
              controller: _parroquiaCtrl,
              textCapitalization: TextCapitalization.words,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                ),
              ],
              decoration: const InputDecoration(
                labelText: 'Parroquia',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (v) => Validators.soloLetras(v, campo: 'Parroquia'),
            ),
            const Gap(14),
            TextFormField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre del recinto',
                prefixIcon: Icon(Icons.location_city_outlined),
                hintText: 'Ej: Unidad Educativa Municipal',
              ),
              validator: (v) =>
                  Validators.requerido(v, campo: 'Nombre del recinto'),
            ),
            const Gap(14),
            TextFormField(
              controller: _mesasCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(2),
              ],
              decoration: const InputDecoration(
                labelText: 'Número de JRV (mesas)',
                prefixIcon: Icon(Icons.table_restaurant_outlined),
                hintText: 'Ej: 5',
              ),
              validator: (v) {
                final err =
                    Validators.enteroPositivo(v, campo: 'Número de mesas');
                if (err != null) return err;
                final n = int.parse(v!);
                if (n < 1) return 'Debe tener al menos 1 mesa';
                if (n > 50) return 'Máximo 50 mesas por recinto';
                return null;
              },
            ),
            const Gap(28),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.provincialColor),
                onPressed: _isLoading ? null : _guardar,
                icon: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : Icon(_modoEdicion
                        ? Icons.save_outlined
                        : Icons.add_location_outlined),
                label: Text(_modoEdicion ? 'Guardar cambios' : 'Crear recinto'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
