import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/routes.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/providers/providers.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  final String? userId;
  final String? secret;

  const ResetPasswordScreen({
    super.key,
    required this.userId,
    required this.secret,
  });

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _linkFormKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  final _linkCtrl = TextEditingController();
  final _userIdCtrl = TextEditingController();
  final _secretCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  bool _isLoading = false;
  bool _obscure1 = true;
  bool _obscure2 = true;
  String? _linkError;
  String? _resultMessage;
  bool _hasError = false;
  bool _completado = false;

  // Si tenemos userId + secret (por query params o ya extraídos del
  // enlace), mostramos directamente el formulario de nueva contraseña.
  bool get _tieneCredenciales =>
      _userIdCtrl.text.trim().isNotEmpty && _secretCtrl.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    if ((widget.userId?.isNotEmpty ?? false) &&
        (widget.secret?.isNotEmpty ?? false)) {
      _userIdCtrl.text = widget.userId!;
      _secretCtrl.text = widget.secret!;
    }
  }

  @override
  void dispose() {
    _linkCtrl.dispose();
    _userIdCtrl.dispose();
    _secretCtrl.dispose();
    _newPassCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  /// Extrae userId y secret directamente del enlace completo copiado del
  /// correo de recuperación, igual que en la pantalla de verificación.
  void _extraerDeLink() {
    setState(() => _linkError = null);

    final raw = _linkCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() => _linkError = 'Pega el enlace del correo');
      return;
    }

    final uri = Uri.tryParse(raw);
    final userId = uri?.queryParameters['userId'];
    final secret = uri?.queryParameters['secret'];

    if (uri == null || userId == null || secret == null) {
      setState(() {
        _linkError =
            'No se encontraron los parámetros userId y secret en ese enlace.';
      });
      return;
    }

    setState(() {
      _userIdCtrl.text = userId;
      _secretCtrl.text = secret;
    });
  }

  Future<void> _confirmar() async {
    if (!_passwordFormKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _resultMessage = null;
      _hasError = false;
    });

    final repo = ref.read(authRepositoryProvider);

    try {
      await repo.confirmPasswordRecovery(
        userId: _userIdCtrl.text.trim(),
        secret: _secretCtrl.text.trim(),
        password: _newPassCtrl.text,
      );
      setState(() {
        _resultMessage = 'Contraseña restablecida correctamente.';
        _hasError = false;
        _completado = true;
      });
    } on Failure catch (f) {
      setState(() {
        _resultMessage = f.message;
        _hasError = true;
      });
    } catch (e) {
      setState(() {
        _resultMessage = 'No se pudo restablecer la contraseña: $e';
        _hasError = true;
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Restablecer contraseña')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _completado
                      ? Icons.verified_user_outlined
                      : _hasError
                          ? Icons.error_outline
                          : Icons.lock_reset_outlined,
                  size: 64,
                  color: _hasError ? AppTheme.errorColor : AppTheme.success,
                ),
                const Gap(16),
                if (_resultMessage != null)
                  Text(
                    _resultMessage!,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                const Gap(8),

                if (!_completado) ...[
                  if (!_tieneCredenciales) ...[
                    Text(
                      'Copia el enlace completo del correo de recuperación '
                      '(clic derecho sobre el botón → "Copiar dirección del '
                      'enlace") y pégalo abajo.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                    ),
                    const Gap(24),
                    Form(
                      key: _linkFormKey,
                      child: TextField(
                        controller: _linkCtrl,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'Pega aquí el enlace del correo',
                          hintText:
                              'https://example.com/recovery?userId=...&secret=...',
                          prefixIcon: const Icon(Icons.link_outlined),
                          errorText: _linkError,
                        ),
                      ),
                    ),
                    const Gap(12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _extraerDeLink,
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('Usar este enlace'),
                      ),
                    ),
                    const Gap(20),
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            'o ingresa los datos manualmente',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const Gap(20),
                    TextFormField(
                      controller: _userIdCtrl,
                      decoration: const InputDecoration(
                        labelText: 'userId',
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const Gap(12),
                    TextFormField(
                      controller: _secretCtrl,
                      decoration: const InputDecoration(
                        labelText: 'secret',
                        prefixIcon: Icon(Icons.key_outlined),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const Gap(20),
                  ] else ...[
                    // Ya tenemos userId + secret: mostrar formulario de
                    // nueva contraseña.
                    Text(
                      'Ingresa tu nueva contraseña.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                    ),
                    const Gap(20),
                    Form(
                      key: _passwordFormKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _newPassCtrl,
                            obscureText: _obscure1,
                            decoration: InputDecoration(
                              labelText: 'Nueva contraseña',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(_obscure1
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined),
                                onPressed: () =>
                                    setState(() => _obscure1 = !_obscure1),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'Campo requerido';
                              }
                              if (v.length < 8) return 'Mínimo 8 caracteres';
                              if (v == AppConstants.defaultPassword) {
                                return 'No puedes usar la contraseña inicial';
                              }
                              return null;
                            },
                          ),
                          const Gap(16),
                          TextFormField(
                            controller: _confirmPassCtrl,
                            obscureText: _obscure2,
                            decoration: InputDecoration(
                              labelText: 'Confirmar contraseña',
                              prefixIcon: const Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(_obscure2
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined),
                                onPressed: () =>
                                    setState(() => _obscure2 = !_obscure2),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'Campo requerido';
                              }
                              if (v != _newPassCtrl.text) {
                                return 'Las contraseñas no coinciden';
                              }
                              return null;
                            },
                          ),
                          const Gap(24),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _confirmar,
                              child: _isLoading
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5),
                                    )
                                  : const Text('Restablecer contraseña'),
                            ),
                          ),
                          const Gap(8),
                          TextButton(
                            onPressed: () => setState(() {
                              _userIdCtrl.clear();
                              _secretCtrl.clear();
                            }),
                            child: const Text('Usar otro enlace'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],

                if (_completado) ...[
                  const Gap(16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.go(AppRoutes.login),
                      child: const Text('Ir al login'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}