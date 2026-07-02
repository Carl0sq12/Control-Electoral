import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:control_electoral/core/router/app_router.dart';
import 'package:control_electoral/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cargar variables de entorno antes de iniciar la app
  await dotenv.load(fileName: '.env');

  runApp(
    // ProviderScope es el contenedor de todos los providers de Riverpod.
    // Debe envolver toda la app para que cualquier widget acceda a providers.
    const ProviderScope(
      child: ControlElectoralApp(),
    ),
  );
}

class ControlElectoralApp extends ConsumerWidget {
  const ControlElectoralApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // GoRouter se actualiza automáticamente cuando cambia el estado de auth
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Control Electoral',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}