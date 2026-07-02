import 'package:flutter/material.dart';
import 'package:control_electoral/core/theme/app_theme.dart';

/// Diálogo bloqueante para errores críticos que impiden continuar el flujo
/// (GPS denegado, GPS desactivado, foto rechazada repetidamente, etc).
/// A diferencia de un SnackBar, exige interacción explícita del usuario
/// y puede ofrecer una acción secundaria (ej. abrir Configuración).
class BlockingAlert {
  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    IconData icon = Icons.warning_amber_rounded,
    Color color = AppTheme.errorColor,
    String confirmLabel = 'Entendido',
    VoidCallback? onConfirm,
    String? secondaryLabel,
    VoidCallback? onSecondary,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        icon: Icon(icon, color: color, size: 32),
        title: Text(title),
        content: Text(message),
        actions: [
          if (secondaryLabel != null)
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                onSecondary?.call();
              },
              child: Text(secondaryLabel),
            ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: color),
            onPressed: () {
              Navigator.of(ctx).pop();
              onConfirm?.call();
            },
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }
}