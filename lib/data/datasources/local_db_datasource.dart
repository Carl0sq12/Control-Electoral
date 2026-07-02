import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/domain/entities/acta.dart';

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

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'electoral_offline.db');
    return openDatabase(path, version: 1,
        onCreate: (db, _) => db.execute(_createActasTable));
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
          'estado': 'borrador',
          'sync_pending': 1,
          'registrada_en': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw LocalDatabaseException('Error al guardar acta offline: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getPendingActas() async {
    try {
      final db = await database;
      return db.query('actas_offline', where: 'sync_pending = ?', whereArgs: [1]);
    } catch (e) {
      throw LocalDatabaseException('Error al leer actas pendientes: $e');
    }
  }

  Future<void> markAsSynced(String id) async {
    try {
      final db = await database;
      await db.delete('actas_offline', where: 'id = ?', whereArgs: [id]);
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
}