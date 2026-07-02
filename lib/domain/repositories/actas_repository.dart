import 'dart:io';
import 'package:control_electoral/domain/entities/acta.dart';

abstract class ActasRepository {
  Future<List<Acta>> getActasByMesa(String mesaId);
  Future<List<Acta>> getActasByRecinto(String recintoId);
  Future<Acta?> getActaByMesaTipo(String mesaId, TipoActa tipo);
  Future<Acta> createActa(Acta acta, File fotoFile);
  Future<Acta> updateActa(Acta acta, {File? nuevaFoto});
  Future<void> syncActasPendientes();
}