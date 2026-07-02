import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/providers.dart';
import 'package:control_electoral/providers/recintos_provider.dart';

class CrearCoordinadorScreen extends ConsumerStatefulWidget {
  const CrearCoordinadorScreen({super.key});

  @override
  ConsumerState<CrearCoordinadorScreen> createState() =>
      _CrearCoordinadorScreenState();
}

class _CrearCoordinadorScreenState
    extends ConsumerState<CrearCoordinadorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cedulaCtrl = TextEditingController();
  final _nombresCtrl = TextEditingController();
  final _apellidosCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  Recinto? _recintoSeleccionado;
  bool _isLoading = false;

  @override
  void dispose() {
    _cedulaCtrl.dispose();
    _nombresCtrl.dispose();
    _apellidosCtrl.dispose();
    _telefonoCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _crear() async {
    if (!_formKey.currentState!.validate()) return;
    if (_recintoSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona un recinto'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final user = ref.read(currentUserProvider);
    final uc = ref.read(crearUsuarioUseCaseProvider);

    final result = await uc(
      cedula: _cedulaCtrl.text.trim(),
      nombres: _nombresCtrl.text.trim(),
      apellidos: _apellidosCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      rol: UserRole.coordinadorRecinto,
      createdBy: user?.id ?? '',
    );

    if (result.failure != null) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(result.failure!.message),
              backgroundColor: AppTheme.errorColor),
        );
      }
      return;
    }

    // Asignar al recinto
    try {
      await ref.read(recintosRepositoryProvider).asignarCoordinador(
            _recintoSeleccionado!.id,
            result.user!.id,
          );
      // También actualizar recinto_id en el perfil del coordinador
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Usuario creado pero error al asignar recinto: $e'),
              backgroundColor: AppTheme.warning),
        );
      }
      return;
    }

    setState(() => _isLoading = false);
    if (mounted) {
      ref.invalidate(recintosProvider);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.correoEnviado
                ? 'Coordinador creado y asignado. Se envió el correo de verificación.'
                : 'Coordinador creado, pero NO se pudo enviar el correo de '
                    'verificación. Revisa la configuración SMTP de Appwrite.',
          ),
          backgroundColor:
              result.correoEnviado ? AppTheme.success : AppTheme.warning,
          duration: const Duration(seconds: 5),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recintosAsync = ref.watch(recintosProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Nuevo Coordinador de Recinto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _buildField(
                _cedulaCtrl, 'Cédula de identidad', Icons.badge_outlined,
                keyboardType: TextInputType.number,
                maxLength: 10,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: Validators.cedulaValidator),
            const Gap(14),
            _buildField(_nombresCtrl, 'Nombres completos', Icons.person_outline,
                keyboardType: TextInputType.name,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                  ),
                ],
                validator: (v) => Validators.soloLetras(v, campo: 'Nombres')),
            const Gap(14),
            _buildField(
                _apellidosCtrl, 'Apellidos completos', Icons.person_outline,
                keyboardType: TextInputType.name,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                  ),
                ],
                validator: (v) => Validators.soloLetras(v, campo: 'Apellidos')),
            const Gap(14),
            _buildField(
                _telefonoCtrl, 'Teléfono de contacto', Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (v) => Validators.telefono(v)),
            const Gap(14),
            _buildField(_emailCtrl, 'Correo electrónico', Icons.email_outlined,
                keyboardType: TextInputType.emailAddress, validator: (v) {
              if (v == null || v.isEmpty) return 'El correo es obligatorio';
              if (!Validators.validarEmail(v)) return 'Correo inválido';
              return null;
            }),
            const Gap(20),
            Text('Recinto asignado',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const Gap(8),
            recintosAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (recintos) => DropdownButtonFormField<Recinto>(
                initialValue: _recintoSeleccionado,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.location_city_outlined),
                  hintText: 'Selecciona un recinto',
                ),
                items: recintos
                    .map((r) => DropdownMenuItem(
                          value: r,
                          child: Text('${r.nombre} — ${r.parroquia}',
                              overflow: TextOverflow.ellipsis),
                        ))
                    .toList(),
                onChanged: (r) => setState(() => _recintoSeleccionado = r),
                validator: (v) => v == null ? 'Selecciona un recinto' : null,
              ),
            ),
            const Gap(16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(children: [
                const Icon(Icons.info_outline, color: Colors.blue, size: 18),
                const Gap(8),
                Expanded(
                  child: Text(
                    'La contraseña inicial será ${AppConstants.defaultPassword}. El usuario deberá cambiarla en el primer inicio de sesión.',
                    style: const TextStyle(fontSize: 12, color: Colors.blue),
                  ),
                ),
              ]),
            ),
            const Gap(28),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.provincialColor),
                onPressed: _isLoading ? null : _crear,
                icon: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.person_add_outlined),
                label: const Text('Crear coordinador'),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    int? maxLength,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      maxLength: maxLength,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        counterText: maxLength != null ? null : '',
      ),
      validator: validator,
    );
  }
}
