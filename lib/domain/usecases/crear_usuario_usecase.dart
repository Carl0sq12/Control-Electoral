import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/users_repository.dart';

class CrearUsuarioUseCase {
  final UsersRepository _repository;
  CrearUsuarioUseCase(this._repository);

  Future<
      ({
        UserProfile? user,
        bool correoEnviado,
        String? errorCorreo,
        Failure? failure,
      })> call({
    required String cedula,
    required String nombres,
    required String apellidos,
    required String telefono,
    required String email,
    required UserRole rol,
    required String createdBy,
  }) async {
    if (!Validators.validarCedula(cedula)) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure: const ValidationFailure('Cédula inválida'),
      );
    }
    if (nombres.trim().isEmpty || apellidos.trim().isEmpty) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure:
            const ValidationFailure('Nombres y apellidos son obligatorios'),
      );
    }
    if (!Validators.validarEmail(email)) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure: const ValidationFailure('Correo electrónico inválido'),
      );
    }

    try {
      final result = await _repository.createUser(
        cedula: cedula.trim(),
        nombres: nombres.trim(),
        apellidos: apellidos.trim(),
        telefono: telefono.trim(),
        email: email.trim(),
        rol: rol,
        createdBy: createdBy,
      );
      return (
        user: result.user,
        correoEnviado: result.correoEnviado,
        errorCorreo: result.errorCorreo,
        failure: null,
      );
    } catch (e) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure: ServerFailure(e.toString()),
      );
    }
  }
}
