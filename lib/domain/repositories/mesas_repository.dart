import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

abstract class MesasRepository {
  Future<List<Mesa>> getMesasByRecinto(String recintoId);
  Future<List<Mesa>> getMesasByVeedor(String veedorId);
  Future<Mesa> getMesaById(String id);
  Future<void> asignarVeedor(String mesaId, String veedorId);
  Future<void> reasignarVeedor(String mesaId, String nuevoVeedorId);
  Future<void> actualizarEstado(String mesaId, EstadoMesa estado);
  Future<List<UserProfile>> getVeedoresByRecinto(String recintoId);
}