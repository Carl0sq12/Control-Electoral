import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';

class LocalDbDatasource {
  static Database? _db;

  static const _createActasTable = '''
    CREATE TABLE IF NOT EXISTS actas_offline (
      id TEXT PRIMARY KEY,
      mesa_id TEXT NOT NULL,
      tipo TEXT NOT NULL,
      total_sufragantes INTEGER NOT NULL,
      votos_nulos INTEGER NOT NULL,
      votos_blancos INTEGER NOT NULL,
      votos_detalle TEXT NOT NULL,
      foto_path TEXT,
      latitud REAL,
      longitud REAL,
      registrada_por TEXT NOT NULL,
      estado TEXT NOT NULL DEFAULT 'borrador',
      sync_pending INTEGER NOT NULL DEFAULT 1,
      registrada_en TEXT
    )
  ''';

  static const _createOrganizacionesCacheTable = '''
    CREATE TABLE IF NOT EXISTS organizaciones_cache (
      id TEXT PRIMARY KEY,
      nombre TEXT NOT NULL,
      numero_lista INTEGER NOT NULL,
      candidato_alcalde TEXT NOT NULL DEFAULT '',
      candidato_prefecto TEXT NOT NULL DEFAULT '',
      updated_at TEXT NOT NULL
    )
  ''';

  static const _createMesasCacheTable = '''
    CREATE TABLE IF NOT EXISTS mesas_cache (
      id TEXT PRIMARY KEY,
      recinto_id TEXT NOT NULL,
      numero_jrv TEXT NOT NULL,
      veedor_id TEXT,
      veedor_nombre TEXT,
      estado TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )
  ''';

  static const _createActasCacheTable = '''
    CREATE TABLE IF NOT EXISTS actas_cache (
      id TEXT PRIMARY KEY,
      mesa_id TEXT NOT NULL,
      tipo TEXT NOT NULL,
      total_sufragantes INTEGER NOT NULL,
      votos_nulos INTEGER NOT NULL,
      votos_blancos INTEGER NOT NULL,
      votos_detalle TEXT NOT NULL,
      foto_file_id TEXT,
      latitud REAL,
      longitud REAL,
      registrada_por TEXT NOT NULL,
      estado TEXT NOT NULL,
      sync_pending INTEGER NOT NULL DEFAULT 0,
      registrada_en TEXT,
      updated_at TEXT NOT NULL,
      UNIQUE(mesa_id, tipo)
    )
  ''';

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'electoral_offline.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: (db, _) async {
        await db.execute(_createActasTable);
        await _createCacheTables(db);
      },
      onUpgrade: (db, oldVersion, _) async {
        if (oldVersion < 2) {
          await _createCacheTables(db);
        }
      },
    );
  }

  static Future<void> _createCacheTables(Database db) async {
    await db.execute(_createOrganizacionesCacheTable);
    await db.execute(_createMesasCacheTable);
    await db.execute(_createActasCacheTable);
  }

  Future<void> saveActa({
    required String id,
    required String mesaId,
    required TipoActa tipo,
    required int totalSufragantes,
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
    String? fotoPath,
    double? latitud,
    double? longitud,
    required String registradaPor,
    EstadoActa estado = EstadoActa.borrador,
  }) async {
    try {
      final db = await database;
      await db.insert(
        'actas_offline',
        {
          'id': id,
          'mesa_id': mesaId,
          'tipo': tipo.name,
          'total_sufragantes': totalSufragantes,
          'votos_nulos': votosNulos,
          'votos_blancos': votosBlancos,
          'votos_detalle': jsonEncode(votosDetalle
              .map((v) => {
                    'organizacion_id': v.organizacionId,
                    'nombre_organizacion': v.nombreOrganizacion,
                    'votos': v.votos,
                  })
              .toList()),
          'foto_path': fotoPath,
          'latitud': latitud,
          'longitud': longitud,
          'registrada_por': registradaPor,
          'estado': estado.name,
          'sync_pending': 1,
          'registrada_en': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      await _upsertActaCache(
        db,
        id: id,
        mesaId: mesaId,
        tipo: tipo,
        totalSufragantes: totalSufragantes,
        votosNulos: votosNulos,
        votosBlancos: votosBlancos,
        votosDetalle: votosDetalle,
        fotoFileId: null,
        latitud: latitud,
        longitud: longitud,
        registradaPor: registradaPor,
        estado: estado,
        syncPendiente: true,
        registradaEn: DateTime.now(),
      );
    } catch (e) {
      throw LocalDatabaseException('Error al guardar acta offline: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getPendingActas() async {
    try {
      final db = await database;
      return db
          .query('actas_offline', where: 'sync_pending = ?', whereArgs: [1]);
    } catch (e) {
      throw LocalDatabaseException('Error al leer actas pendientes: $e');
    }
  }

  Future<void> markAsSynced(String id) async {
    try {
      final db = await database;
      await db.delete('actas_offline', where: 'id = ?', whereArgs: [id]);
      await db.update(
        'actas_cache',
        {'sync_pending': 0, 'updated_at': DateTime.now().toIso8601String()},
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw LocalDatabaseException('Error al marcar como sincronizada: $e');
    }
  }

  Future<int> getPendingCount() async {
    final db = await database;
    final result = await db.rawQuery(
        'SELECT COUNT(*) as count FROM actas_offline WHERE sync_pending = 1');
    return result.first['count'] as int;
  }

  static List<VotoOrganizacion> parseVotosDetalle(String json) {
    final list = jsonDecode(json) as List<dynamic>;
    return list
        .map((v) => VotoOrganizacion(
              organizacionId: v['organizacion_id'] as String,
              nombreOrganizacion: v['nombre_organizacion'] as String,
              votos: v['votos'] as int,
            ))
        .toList();
  }

  Future<void> cacheOrganizaciones(
      List<OrganizacionPolitica> organizaciones) async {
    try {
      final db = await database;
      final batch = db.batch();
      final now = DateTime.now().toIso8601String();
      for (final org in organizaciones) {
        batch.insert(
          'organizaciones_cache',
          {
            'id': org.id,
            'nombre': org.nombre,
            'numero_lista': org.numeroLista,
            'candidato_alcalde': org.candidatoAlcalde,
            'candidato_prefecto': org.candidatoPrefecto,
            'updated_at': now,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit(noResult: true);
    } catch (e) {
      throw LocalDatabaseException(
          'Error al guardar organizaciones locales: $e');
    }
  }

  Future<List<OrganizacionPolitica>> getCachedOrganizaciones() async {
    try {
      final db = await database;
      final rows = await db.query(
        'organizaciones_cache',
        orderBy: 'numero_lista ASC',
      );
      return rows
          .map(
            (row) => OrganizacionPolitica(
              id: row['id'] as String,
              nombre: row['nombre'] as String,
              numeroLista: row['numero_lista'] as int,
              candidatoAlcalde: row['candidato_alcalde'] as String? ?? '',
              candidatoPrefecto: row['candidato_prefecto'] as String? ?? '',
            ),
          )
          .toList();
    } catch (e) {
      throw LocalDatabaseException('Error al leer organizaciones locales: $e');
    }
  }

  Future<void> cacheMesas(List<Mesa> mesas) async {
    try {
      final db = await database;
      final batch = db.batch();
      final now = DateTime.now().toIso8601String();
      for (final mesa in mesas) {
        batch.insert(
          'mesas_cache',
          {
            'id': mesa.id,
            'recinto_id': mesa.recintoId,
            'numero_jrv': mesa.numeroJrv,
            'veedor_id': mesa.veedorId,
            'veedor_nombre': mesa.veedorNombre,
            'estado': mesa.estado.name,
            'updated_at': now,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit(noResult: true);
    } catch (e) {
      throw LocalDatabaseException('Error al guardar mesas locales: $e');
    }
  }

  Future<List<Mesa>> getCachedMesasByVeedor(String veedorId) async {
    try {
      final db = await database;
      final rows = await db.query(
        'mesas_cache',
        where: 'veedor_id = ?',
        whereArgs: [veedorId],
        orderBy: 'CAST(numero_jrv AS INTEGER) ASC, numero_jrv ASC',
      );
      return rows.map(_mesaFromRow).toList();
    } catch (e) {
      throw LocalDatabaseException('Error al leer mesas locales: $e');
    }
  }

  Future<Mesa?> getCachedMesaById(String id) async {
    try {
      final db = await database;
      final rows = await db.query(
        'mesas_cache',
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      return _mesaFromRow(rows.first);
    } catch (e) {
      throw LocalDatabaseException('Error al leer mesa local: $e');
    }
  }

  Future<void> cacheActasForMesa(String mesaId, List<Acta> actas) async {
    try {
      final db = await database;
      final batch = db.batch();
      batch.delete(
        'actas_cache',
        where: 'mesa_id = ? AND sync_pending = 0',
        whereArgs: [mesaId],
      );
      for (final acta in actas) {
        batch.rawInsert(
          '''
          INSERT OR IGNORE INTO actas_cache (
            id, mesa_id, tipo, total_sufragantes, votos_nulos, votos_blancos,
            votos_detalle, foto_file_id, latitud, longitud, registrada_por,
            estado, sync_pending, registrada_en, updated_at
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
          ''',
          _actaValues(acta, syncPendiente: false),
        );
      }
      await batch.commit(noResult: true);
    } catch (e) {
      throw LocalDatabaseException('Error al guardar actas locales: $e');
    }
  }

  Future<void> cacheActa(Acta acta, {bool? syncPendiente}) async {
    try {
      final db = await database;
      await _upsertActaCache(
        db,
        id: acta.id,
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
        syncPendiente: syncPendiente ?? acta.syncPendiente,
        registradaEn: acta.registradaEn,
      );
    } catch (e) {
      throw LocalDatabaseException('Error al guardar acta local: $e');
    }
  }

  Future<List<Acta>> getCachedActasByMesa(String mesaId) async {
    try {
      final db = await database;
      final rows = await db.query(
        'actas_cache',
        where: 'mesa_id = ?',
        whereArgs: [mesaId],
        orderBy: 'tipo ASC',
      );
      return rows.map(_actaFromRow).toList();
    } catch (e) {
      throw LocalDatabaseException('Error al leer actas locales: $e');
    }
  }

  Future<Acta?> getCachedActaByMesaTipo(String mesaId, TipoActa tipo) async {
    try {
      final db = await database;
      final rows = await db.query(
        'actas_cache',
        where: 'mesa_id = ? AND tipo = ?',
        whereArgs: [mesaId, tipo.name],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      return _actaFromRow(rows.first);
    } catch (e) {
      throw LocalDatabaseException('Error al leer acta local: $e');
    }
  }

  static Future<void> _upsertActaCache(
    Database db, {
    required String id,
    required String mesaId,
    required TipoActa tipo,
    required int totalSufragantes,
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
    required String? fotoFileId,
    required double? latitud,
    required double? longitud,
    required String registradaPor,
    required EstadoActa estado,
    required bool syncPendiente,
    required DateTime? registradaEn,
  }) async {
    await db.insert(
      'actas_cache',
      {
        'id': id,
        'mesa_id': mesaId,
        'tipo': tipo.name,
        'total_sufragantes': totalSufragantes,
        'votos_nulos': votosNulos,
        'votos_blancos': votosBlancos,
        'votos_detalle': jsonEncode(votosDetalle
            .map((v) => {
                  'organizacion_id': v.organizacionId,
                  'nombre_organizacion': v.nombreOrganizacion,
                  'votos': v.votos,
                })
            .toList()),
        'foto_file_id': fotoFileId,
        'latitud': latitud,
        'longitud': longitud,
        'registrada_por': registradaPor,
        'estado': estado.name,
        'sync_pending': syncPendiente ? 1 : 0,
        'registrada_en': registradaEn?.toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static List<Object?> _actaValues(Acta acta, {required bool syncPendiente}) {
    return [
      acta.id,
      acta.mesaId,
      acta.tipo.name,
      acta.totalSufragantes,
      acta.votosNulos,
      acta.votosBlancos,
      jsonEncode(acta.votosDetalle
          .map((v) => {
                'organizacion_id': v.organizacionId,
                'nombre_organizacion': v.nombreOrganizacion,
                'votos': v.votos,
              })
          .toList()),
      acta.fotoFileId,
      acta.latitud,
      acta.longitud,
      acta.registradaPor,
      acta.estado.name,
      syncPendiente ? 1 : 0,
      acta.registradaEn?.toIso8601String(),
      DateTime.now().toIso8601String(),
    ];
  }

  static Mesa _mesaFromRow(Map<String, Object?> row) {
    return Mesa(
      id: row['id'] as String,
      recintoId: row['recinto_id'] as String,
      numeroJrv: row['numero_jrv'] as String,
      veedorId: row['veedor_id'] as String?,
      veedorNombre: row['veedor_nombre'] as String?,
      estado: _parseEstadoMesa(row['estado'] as String? ?? 'pendiente'),
    );
  }

  static Acta _actaFromRow(Map<String, Object?> row) {
    return Acta(
      id: row['id'] as String,
      mesaId: row['mesa_id'] as String,
      tipo: row['tipo'] == 'alcalde' ? TipoActa.alcalde : TipoActa.prefecto,
      totalSufragantes: row['total_sufragantes'] as int,
      votosNulos: row['votos_nulos'] as int,
      votosBlancos: row['votos_blancos'] as int,
      votosDetalle: parseVotosDetalle(row['votos_detalle'] as String),
      fotoFileId: row['foto_file_id'] as String?,
      latitud: (row['latitud'] as num?)?.toDouble(),
      longitud: (row['longitud'] as num?)?.toDouble(),
      registradaPor: row['registrada_por'] as String,
      estado: _parseEstadoActa(row['estado'] as String? ?? 'borrador'),
      syncPendiente: (row['sync_pending'] as int? ?? 0) == 1,
      registradaEn: row['registrada_en'] != null
          ? DateTime.parse(row['registrada_en'] as String)
          : null,
    );
  }

  static EstadoMesa _parseEstadoMesa(String value) => switch (value) {
        'parcial' => EstadoMesa.parcial,
        'completa' => EstadoMesa.completa,
        _ => EstadoMesa.pendiente,
      };

  static EstadoActa _parseEstadoActa(String value) => switch (value) {
        'registrada' => EstadoActa.registrada,
        'corregida' => EstadoActa.corregida,
        _ => EstadoActa.borrador,
      };
}
