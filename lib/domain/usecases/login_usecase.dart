import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';

// Resultado tipado del login — evita excepciones sueltas
sealed class LoginResult {
  const LoginResult();
}

class LoginSuccess extends LoginResult {
  final UserProfile user;
  const LoginSuccess(this.user);
}

class LoginMustChangePassword extends LoginResult {
  final UserProfile user;
  const LoginMustChangePassword(this.user);
}

class LoginError extends LoginResult {
  final Failure failure;
  const LoginError(this.failure);
}

class LoginUseCase {
  final AuthRepository _repository;
  LoginUseCase(this._repository);

  Future<LoginResult> call(String cedula, String password) async {
    if (cedula.trim().isEmpty || password.trim().isEmpty) {
      return const LoginError(
        ValidationFailure('Cédula y contraseña son obligatorias'),
      );
    }
    if (!Validators.validarCedula(cedula)) {
      return const LoginError(ValidationFailure('Cédula inválida'));
    }

    try {
      final user = await _repository.login(cedula.trim(), password);

      // Si mustChangePassword es true, redirigimos a cambio obligatorio
      if (user.mustChangePassword) {
        return LoginMustChangePassword(user);
      }

      return LoginSuccess(user);
    } on AuthFailure catch (f) {
      return LoginError(f);
    } on Failure catch (f) {
      return LoginError(f);
    } catch (e) {
      return LoginError(ServerFailure(e.toString()));
    }
  }
}
