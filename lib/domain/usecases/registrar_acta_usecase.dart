import 'dart:io';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';

class RegistrarActaUseCase {
  final ActasRepository _repository;
  final LocalDbDatasource _localDb;

  RegistrarActaUseCase(this._repository, this._localDb);

  Future<({Acta? acta, Failure? failure})> call({
    required String mesaId,
    required TipoActa tipo,
    required int totalSufragantes,
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
    required File fotoFile,
    required double latitud,
    required double longitud,
    required String registradaPor,
  }) async {
    // ── Validación matemática (regla de negocio del dominio) ──────────────
    final totalCandidatos =
        votosDetalle.fold(0, (sum, v) => sum + v.votos);
    final totalRegistrado = totalCandidatos + votosNulos + votosBlancos;

    if (totalRegistrado > totalSufragantes) {
      return (
        acta: null,
        failure: ValidationFailure(
          'La suma de votos ($totalRegistrado) supera el total de '
          'sufragantes ($totalSufragantes). Verifica los datos.',
        ),
      );
    }

    if (totalSufragantes <= 0) {
      return (
        acta: null,
        failure: const ValidationFailure(
          'El total de sufragantes debe ser mayor a cero',
        ),
      );
    }

    // Todos los votos de candidatos deben ser >= 0
    for (final voto in votosDetalle) {
      if (voto.votos < 0) {
        return (
          acta: null,
          failure: ValidationFailure(
            'Los votos de ${voto.nombreOrganizacion} no pueden ser negativos',
          ),
        );
      }
    }

    final acta = Acta(
      id: '',            // Appwrite asigna el ID real
      mesaId: mesaId,
      tipo: tipo,
      totalSufragantes: totalSufragantes,
      votosNulos: votosNulos,
      votosBlancos: votosBlancos,
      votosDetalle: votosDetalle,
      latitud: latitud,
      longitud: longitud,
      registradaPor: registradaPor,
      estado: EstadoActa.registrada,
      syncPendiente: false,
      registradaEn: DateTime.now(),
    );

    try {
      final actaCreada = await _repository.createActa(acta, fotoFile);
      return (acta: actaCreada, failure: null);
    } catch (e) {
      // Sin conexión (o falla el backend): persistir en SQLite local con
      // sync_pending = 1. Este es el paso que antes faltaba: antes solo se
      // construía un objeto Acta en memoria y se perdía al cerrar la app.
      final offlineId = 'offline_${DateTime.now().millisecondsSinceEpoch}';

      try {
        await _localDb.saveActa(
          id: offlineId,
          mesaId: mesaId,
          tipo: tipo,
          totalSufragantes: totalSufragantes,
          votosNulos: votosNulos,
          votosBlancos: votosBlancos,
          votosDetalle: votosDetalle,
          fotoPath: fotoFile.path,
          latitud: latitud,
          longitud: longitud,
          registradaPor: registradaPor,
        );
      } catch (localError) {
        // Si ni siquiera se pudo guardar localmente (SQLite corrupto,
        // disco lleno, etc.), sí es un fallo real que hay que reportar.
        return (
          acta: null,
          failure: ServerFailure(
            'No se pudo registrar el acta en línea ni guardarla '
            'localmente: $localError',
          ),
        );
      }

      final actaOffline = Acta(
        id: offlineId,
        mesaId: mesaId,
        tipo: tipo,
        totalSufragantes: totalSufragantes,
        votosNulos: votosNulos,
        votosBlancos: votosBlancos,
        votosDetalle: votosDetalle,
        latitud: latitud,
        longitud: longitud,
        registradaPor: registradaPor,
        estado: EstadoActa.borrador,
        syncPendiente: true,
        registradaEn: DateTime.now(),
      );
      return (acta: actaOffline, failure: null);
    }
  }
}