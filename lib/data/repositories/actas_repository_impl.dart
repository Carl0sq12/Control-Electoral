import 'dart:io';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/actas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_mesas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_recintos_datasource.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';

class ActasRepositoryImpl implements ActasRepository {
  final ActasDatasource _remote;
  final LocalDbDatasource _local;
  final AppwriteMesasDatasource _mesasDatasource;
  final AppwriteRecintosDatasource _recintosDatasource;

  ActasRepositoryImpl(
    this._remote,
    this._local,
    this._mesasDatasource,
    this._recintosDatasource,
  );

  @override
  Future<List<Acta>> getActasByMesa(String mesaId) async {
    try {
      final actas = await _remote.getActasByMesa(mesaId);
      await _local.cacheActasForMesa(mesaId, actas);
      return actas;
    } catch (e) {
      final cached = await _local.getCachedActasByMesa(mesaId);
      if (cached.isNotEmpty) return cached;
      if (e is AppwriteServerException) throw ServerFailure(e.message);
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<Acta>> getActasByRecinto(String recintoId) async {
    try {
      return await _remote.getActasByRecinto(recintoId);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<Acta?> getActaByMesaTipo(String mesaId, TipoActa tipo) async {
    try {
      final acta = await _remote.getActaByMesaTipo(mesaId, tipo);
      if (acta != null) {
        await _local.cacheActa(acta);
        return acta;
      }
      return await _local.getCachedActaByMesaTipo(mesaId, tipo);
    } catch (e) {
      final cached = await _local.getCachedActaByMesaTipo(mesaId, tipo);
      if (cached != null) return cached;
      if (e is AppwriteServerException) throw ServerFailure(e.message);
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<Acta> createActa(Acta acta, File fotoFile) async {
    try {
      final creada = await _remote.createActa(acta, fotoFile);
      await _local.cacheActa(creada);
      await _actualizarProgresoMesa(acta.mesaId);
      return creada;
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<Acta> updateActa(Acta acta, {File? nuevaFoto}) async {
    try {
      final actualizada = await _remote.updateActa(acta, nuevaFoto: nuevaFoto);
      await _local.cacheActa(actualizada);
      await _actualizarProgresoMesa(acta.mesaId);
      return actualizada;
    } catch (e) {
      final pendingId = acta.id.isNotEmpty
          ? acta.id
          : 'offline_${DateTime.now().millisecondsSinceEpoch}';
      final pendiente = Acta(
        id: pendingId,
        mesaId: acta.mesaId,
        tipo: acta.tipo,
        totalSufragantes: acta.totalSufragantes,
        votosNulos: acta.votosNulos,
        votosBlancos: acta.votosBlancos,
        votosDetalle: acta.votosDetalle,
        fotoFileId: acta.fotoFileId,
        latitud: acta.latitud,
        longitud: acta.longitud,
        registradaPor: acta.registradaPor,
        estado: acta.estado,
        syncPendiente: true,
        registradaEn: acta.registradaEn ?? DateTime.now(),
      );

      try {
        await _local.saveActa(
          id: pendingId,
          mesaId: acta.mesaId,
          tipo: acta.tipo,
          totalSufragantes: acta.totalSufragantes,
          votosNulos: acta.votosNulos,
          votosBlancos: acta.votosBlancos,
          votosDetalle: acta.votosDetalle,
          fotoPath: nuevaFoto?.path,
          latitud: acta.latitud,
          longitud: acta.longitud,
          registradaPor: acta.registradaPor,
          estado: acta.estado,
        );
        await _local.cacheActa(pendiente, syncPendiente: true);
        return pendiente;
      } catch (localError) {
        if (e is AppwriteServerException) throw ServerFailure(e.message);
        throw ServerFailure(
          'No se pudo corregir el acta en línea ni guardarla localmente: '
          '$localError',
        );
      }
    }
  }

  /// Recalcula el estado de la mesa (pendiente/parcial/completa) según
  /// cuántas de las dos actas (alcalde y prefecto) ya fueron registradas,
  /// y propaga el cambio al contador de mesas completas del recinto.
  /// Si esto falla, no se interrumpe el flujo del veedor: el acta ya
  /// quedó guardada correctamente, solo el indicador de avance podría
  /// quedar desactualizado hasta el próximo registro.
  Future<void> _actualizarProgresoMesa(String mesaId) async {
    try {
      final actas = await _remote.getActasByMesa(mesaId);
      final tieneAlcalde = actas.any((a) => a.tipo == TipoActa.alcalde);
      final tienePrefecto = actas.any((a) => a.tipo == TipoActa.prefecto);

      final EstadoMesa nuevoEstado = (tieneAlcalde && tienePrefecto)
          ? EstadoMesa.completa
          : (tieneAlcalde || tienePrefecto)
              ? EstadoMesa.parcial
              : EstadoMesa.pendiente;

      await _mesasDatasource.actualizarEstado(mesaId, nuevoEstado);

      final mesa = await _mesasDatasource.getMesaById(mesaId);
      await _recintosDatasource.recalcularMesasCompletas(mesa.recintoId);
    } catch (_) {
      // No interrumpir el flujo del veedor por un fallo en el cálculo
      // de avance; el acta ya está guardada.
    }
  }

  @override
  Future<void> syncActasPendientes() async {
    final pending = await _local.getPendingActas();
    for (final row in pending) {
      try {
        final votos =
            LocalDbDatasource.parseVotosDetalle(row['votos_detalle'] as String);
        final tipo =
            row['tipo'] == 'alcalde' ? TipoActa.alcalde : TipoActa.prefecto;
        final mesaId = row['mesa_id'] as String;

        final fotoPath = row['foto_path'] as String?;
        final fotoFile = fotoPath == null ? null : File(fotoPath);
        if (fotoPath != null && !fotoFile!.existsSync()) continue;

        // Manejo de conflicto: puede que otro dispositivo (ej. el
        // coordinador de recinto) haya registrado o corregido esta misma
        // acta (mesa_id + tipo) mientras este veedor estaba offline. Si
        // creáramos ciegamente, quedaría un acta duplicada para la misma
        // mesa. En su lugar, si ya existe, actualizamos esa acta con los
        // datos capturados offline (última escritura gana) en vez de
        // crear una nueva.
        final existente = await _remote.getActaByMesaTipo(mesaId, tipo);

        if (existente != null) {
          final actaActualizada = Acta(
            id: existente.id,
            mesaId: mesaId,
            tipo: tipo,
            totalSufragantes: row['total_sufragantes'] as int,
            votosNulos: row['votos_nulos'] as int,
            votosBlancos: row['votos_blancos'] as int,
            votosDetalle: votos,
            fotoFileId: existente.fotoFileId,
            latitud: row['latitud'] as double?,
            longitud: row['longitud'] as double?,
            registradaPor: row['registrada_por'] as String,
            estado: EstadoActa.corregida,
            syncPendiente: false,
          );
          final sincronizada =
              await _remote.updateActa(actaActualizada, nuevaFoto: fotoFile);
          await _local.cacheActa(sincronizada);
        } else {
          if (fotoFile == null) continue;
          final acta = Acta(
            id: '',
            mesaId: mesaId,
            tipo: tipo,
            totalSufragantes: row['total_sufragantes'] as int,
            votosNulos: row['votos_nulos'] as int,
            votosBlancos: row['votos_blancos'] as int,
            votosDetalle: votos,
            latitud: row['latitud'] as double?,
            longitud: row['longitud'] as double?,
            registradaPor: row['registrada_por'] as String,
            estado: EstadoActa.borrador,
            syncPendiente: true,
          );
          final sincronizada = await _remote.createActa(acta, fotoFile);
          await _local.cacheActa(sincronizada);
        }

        await _actualizarProgresoMesa(mesaId);
        await _local.markAsSynced(row['id'] as String);
      } catch (_) {
        continue;
      }
    }
  }
}
