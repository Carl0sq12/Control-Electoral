import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/usecases/login_usecase.dart';
import 'package:control_electoral/providers/providers.dart';

// Estado de autenticación con todos los casos posibles
sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final UserProfile user;
  const AuthAuthenticated(this.user);
}

class AuthMustChangePassword extends AuthState {
  final UserProfile user;
  final String? currentPassword;
  const AuthMustChangePassword(this.user, {this.currentPassword});
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

// Notifier que gestiona todo el ciclo de autenticación
class AuthNotifier extends StateNotifier<AuthState> {
  final Ref _ref;

  AuthNotifier(this._ref) : super(const AuthInitial()) {
    _checkCurrentSession();
  }

  // Al iniciar la app, verificar si hay sesión activa
  Future<void> _checkCurrentSession() async {
    state = const AuthLoading();
    try {
      final repo = _ref.read(authRepositoryProvider);
      final user = await repo.getCurrentUser();
      if (user == null) {
        state = const AuthUnauthenticated();
      } else if (user.mustChangePassword) {
        state = AuthMustChangePassword(user);
      } else {
        state = AuthAuthenticated(user);
      }
    } catch (_) {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> login(String cedula, String password) async {
    state = const AuthLoading();

    final useCase = _ref.read(loginUseCaseProvider);
    final result = await useCase(cedula, password);

    switch (result) {
      case LoginSuccess(:final user):
        state = AuthAuthenticated(user);
      case LoginMustChangePassword(:final user):
        state = AuthMustChangePassword(user, currentPassword: password);
      case LoginError(:final failure):
        state = AuthError(failure.message);
    }
  }

  Future<void> logout() async {
    state = const AuthLoading();
    try {
      final repo = _ref.read(authRepositoryProvider);
      await repo.logout();
      state = const AuthUnauthenticated();
    } catch (_) {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> onPasswordChanged() async {
    // Después del cambio de contraseña, recargar el usuario actualizado
    final repo = _ref.read(authRepositoryProvider);
    final user = await repo.getCurrentUser();
    if (user != null) {
      state = AuthAuthenticated(user);
    } else {
      state = const AuthUnauthenticated();
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(ref),
);

// Provider del usuario actual (null si no autenticado)
final currentUserProvider = Provider<UserProfile?>((ref) {
  final authState = ref.watch(authProvider);
  return switch (authState) {
    AuthAuthenticated(:final user) => user,
    AuthMustChangePassword(:final user) => user,
    _ => null,
  };
});
