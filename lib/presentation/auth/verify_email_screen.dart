import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/routes.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String? userId;
  final String? secret;

  const VerifyEmailScreen({
    super.key,
    required this.userId,
    required this.secret,
  });

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userIdCtrl = TextEditingController();
  final _secretCtrl = TextEditingController();
  final _linkCtrl = TextEditingController();

  bool _isLoading = false;
  String? _resultMessage;
  bool _hasError = false;
  String? _linkError;

  @override
  void initState() {
    super.initState();
    // Si llegan por query params (caso ideal con URL real), se verifica
    // automáticamente. Si no, se muestra el formulario manual.
    if ((widget.userId?.isNotEmpty ?? false) &&
        (widget.secret?.isNotEmpty ?? false)) {
      _userIdCtrl.text = widget.userId!;
      _secretCtrl.text = widget.secret!;
      WidgetsBinding.instance.addPostFrameCallback((_) => _verificar());
    }
  }

  @override
  void dispose() {
    _userIdCtrl.dispose();
    _secretCtrl.dispose();
    _linkCtrl.dispose();
    super.dispose();
  }

  /// Extrae userId y secret directamente del enlace completo copiado del
  /// correo, para que el usuario no tenga que separar los parámetros a mano.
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

    _userIdCtrl.text = userId;
    _secretCtrl.text = secret;
    _verificar();
  }

  Future<void> _verificar() async {
    if (_formKey.currentState != null && !_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
      _resultMessage = null;
      _hasError = false;
    });

    try {
      final account = Account(AppwriteClientProvider.client);
      await account.updateVerification(
        userId: _userIdCtrl.text.trim(),
        secret: _secretCtrl.text.trim(),
      );
      setState(() {
        _resultMessage = 'Correo verificado correctamente.';
        _hasError = false;
      });
    } on AppwriteException catch (e) {
      setState(() {
        _resultMessage = _mensajeError(e);
        _hasError = true;
      });
    } catch (e) {
      setState(() {
        _resultMessage = 'No se pudo confirmar la cuenta: $e';
        _hasError = true;
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _mensajeError(AppwriteException e) {
    switch (e.code) {
      case 401:
        return 'El código de verificación es inválido o ya fue usado.';
      case 404:
        return 'No se encontró el usuario. Verifica el userId.';
      case 429:
        return 'Demasiados intentos. Espera unos minutos.';
      default:
        return e.message ?? 'No se pudo confirmar la cuenta.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar cuenta')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isLoading
                      ? Icons.mark_email_unread_outlined
                      : _hasError
                          ? Icons.error_outline
                          : _resultMessage != null
                              ? Icons.verified_user_outlined
                              : Icons.email_outlined,
                  size: 64,
                  color: _hasError ? AppTheme.errorColor : AppTheme.success,
                ),
                const Gap(16),
                Text(
                  _resultMessage ?? 'Confirma tu cuenta con el correo recibido',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Gap(8),
                if (_resultMessage == null)
                  Text(
                    'Copia el enlace completo del correo de confirmación '
                    '(clic derecho sobre el botón → "Copiar dirección del '
                    'enlace") y pégalo abajo.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                const Gap(24),
                if (_resultMessage == null || _hasError) ...[
                  // Opción rápida: pegar el enlace completo del correo.
                  TextField(
                    controller: _linkCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Pega aquí el enlace del correo',
                      hintText:
                          'https://example.com/verify?userId=...&secret=...',
                      prefixIcon: const Icon(Icons.link_outlined),
                      errorText: _linkError,
                    ),
                  ),
                  const Gap(12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _extraerDeLink,
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Confirmar con el enlace'),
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
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _userIdCtrl,
                          decoration: const InputDecoration(
                            labelText: 'userId',
                            prefixIcon: Icon(Icons.badge_outlined),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Requerido'
                              : null,
                        ),
                        const Gap(12),
                        TextFormField(
                          controller: _secretCtrl,
                          decoration: const InputDecoration(
                            labelText: 'secret',
                            prefixIcon: Icon(Icons.key_outlined),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Requerido'
                              : null,
                        ),
                        const Gap(20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _verificar,
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 2),
                                  )
                                : const Text('Confirmar cuenta'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (_resultMessage != null && !_hasError) ...[
                  const Gap(8),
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