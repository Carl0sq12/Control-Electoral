import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

abstract class RecintosRepository {
  Future<List<Recinto>> getAllRecintos();
  Future<Recinto> getRecintoById(String id);
  Future<Recinto> getRecintoByCordinador(String coordinadorId);
  Future<Recinto> createRecinto(Recinto recinto);
  Future<Recinto> updateRecinto(Recinto recinto);
  Future<void> asignarCoordinador(String recintoId, String coordinadorId);
  Future<List<UserProfile>> getCoordinadoresDisponibles();
}