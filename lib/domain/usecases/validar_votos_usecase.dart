import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/domain/entities/acta.dart';

class ValidarVotosUseCase {
  const ValidarVotosUseCase();

  ValidationFailure? call({
    required int totalSufragantes,
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
  }) {
    if (totalSufragantes <= 0) {
      return const ValidationFailure('El total de sufragantes debe ser mayor a cero');
    }
    if (votosNulos < 0) return const ValidationFailure('Los votos nulos no pueden ser negativos');
    if (votosBlancos < 0) return const ValidationFailure('Los votos en blanco no pueden ser negativos');
    for (final voto in votosDetalle) {
      if (voto.votos < 0) {
        return ValidationFailure('Los votos de ${voto.nombreOrganizacion} no pueden ser negativos');
      }
    }
    final total = votosDetalle.fold(0, (s, v) => s + v.votos) + votosNulos + votosBlancos;
    if (total > totalSufragantes) {
      return ValidationFailure(
          'La suma de votos ($total) supera el total de sufragantes ($totalSufragantes).');
    }
    return null;
  }

  static int totalVotos({
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
  }) =>
      votosDetalle.fold(0, (s, v) => s + v.votos) + votosNulos + votosBlancos;
}