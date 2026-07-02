import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/constants/routes.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/presentation/auth/login_screen.dart';
import 'package:control_electoral/presentation/auth/change_password_screen.dart';
import 'package:control_electoral/presentation/auth/verify_email_screen.dart';
import 'package:control_electoral/presentation/auth/reset_password_screen.dart';
import 'package:control_electoral/presentation/provincial/provincial_dashboard.dart';
import 'package:control_electoral/presentation/recinto/recinto_dashboard.dart';
import 'package:control_electoral/presentation/veedor/veedor_dashboard.dart';
import 'package:control_electoral/presentation/veedor/veedor_acta_screen.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: AppRoutes.login,
    redirect: (context, state) {
      final isLogin = state.matchedLocation == AppRoutes.login;
      final isVerifyEmail = state.matchedLocation == AppRoutes.verifyEmail;
      final isResetPassword =
          state.matchedLocation == AppRoutes.resetPassword;
      final isChangePassword =
          state.matchedLocation == AppRoutes.changePassword;
      final isLoading = state.matchedLocation == AppRoutes.loading;

      // Estas rutas son accesibles sin sesión activa (llegan desde un
      // enlace de correo pegado manualmente por el usuario) y no deben
      // ser interceptadas por la lógica de auth.
      if (isVerifyEmail || isResetPassword) return null;

      return switch (authState) {
        AuthInitial() => isLoading ? null : AppRoutes.loading,
        AuthLoading() => (isLogin || isLoading) ? null : AppRoutes.loading,
        AuthUnauthenticated() => isLogin ? null : AppRoutes.login,
        AuthMustChangePassword() =>
          isChangePassword ? null : AppRoutes.changePassword,
        AuthAuthenticated(:final user) => switch (user.rol) {
            UserRole.coordinadorProvincial =>
              (isLogin || isChangePassword || isLoading)
                  ? AppRoutes.provincial
                  : null,
            UserRole.coordinadorRecinto =>
              (isLogin || isChangePassword || isLoading)
                  ? AppRoutes.recinto
                  : null,
            UserRole.veedor => (isLogin || isChangePassword || isLoading)
                ? AppRoutes.veedor
                : null,
          },
        AuthError() => isLogin ? null : AppRoutes.login,
      };
    },
    routes: [
      GoRoute(
          path: AppRoutes.loading, builder: (_, __) => const LoadingScreen()),
      GoRoute(path: AppRoutes.login, builder: (_, __) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (_, state) => VerifyEmailScreen(
          userId: state.uri.queryParameters['userId'],
          secret: state.uri.queryParameters['secret'],
        ),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (_, state) => ResetPasswordScreen(
          userId: state.uri.queryParameters['userId'],
          secret: state.uri.queryParameters['secret'],
        ),
      ),
      GoRoute(
          path: AppRoutes.changePassword,
          builder: (_, __) => const ChangePasswordScreen()),
      GoRoute(
        path: AppRoutes.provincial,
        builder: (_, __) => const ProvincialDashboard(),
        routes: [
          GoRoute(
            path: 'recinto/:id',
            builder: (_, state) => ProvincialRecintoDetalle(
                recintoId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
          path: AppRoutes.recinto,
          builder: (_, __) => const RecintoDashboard()),
      GoRoute(
        path: AppRoutes.veedor,
        builder: (_, __) => const VeedorDashboard(),
        routes: [
          GoRoute(
            path: 'acta/:mesaId/:tipo',
            builder: (_, state) => VeedorActaScreen(
              mesaId: state.pathParameters['mesaId']!,
              tipo: state.pathParameters['tipo']!,
            ),
          ),
        ],
      ),
    ],
    errorBuilder: (_, state) => Scaffold(
      body: Center(child: Text('Ruta no encontrada: ${state.error}')),
    ),
  );
});