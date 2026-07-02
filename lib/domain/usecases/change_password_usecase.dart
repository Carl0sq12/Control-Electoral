import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';

class ChangePasswordUseCase {
  final AuthRepository _repository;
  ChangePasswordUseCase(this._repository);

  Future<({bool success, Failure? failure})> call({
    required String userId,
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    // Validaciones en el dominio, sin tocar la UI
    if (oldPassword.trim().isEmpty) {
      return (
        success: false,
        failure: const ValidationFailure('Ingresa tu contraseña actual'),
      );
    }
    if (newPassword.length < 8) {
      return (
        success: false,
        failure: const ValidationFailure(
          'La contraseña debe tener al menos 8 caracteres',
        ),
      );
    }
    if (newPassword != confirmPassword) {
      return (
        success: false,
        failure: const ValidationFailure('Las contraseñas no coinciden'),
      );
    }
    if (newPassword == AppConstants.defaultPassword) {
      return (
        success: false,
        failure: const ValidationFailure(
          'La nueva contraseña no puede ser la contraseña inicial',
        ),
      );
    }

    try {
      await _repository.changePassword(
        newPassword,
        oldPassword: oldPassword,
      );
      await _repository.updateMustChangePassword(userId, false);
      return (success: true, failure: null);
    } on Failure catch (f) {
      return (success: false, failure: f);
    } catch (e) {
      return (
        success: false,
        failure: ServerFailure(e.toString()),
      );
    }
  }
}
